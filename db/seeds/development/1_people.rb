# frozen_string_literal: true

#  Copyright (c) 2012-2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg.


require Rails.root.join("db", "seeds", "support", "person_seeder")

class DpsgPersonSeeder < PersonSeeder
  ORDENTLICHE = Group::Mitglieder::OrdentlicheMitgliedschaft
  FOERDER = Group::Mitglieder::Foerdermitgliedschaft
  ZWEIT = Group::Mitglieder::Zweitmitgliedschaft

  def amount(role_type)
    case role_type.name.demodulize
    when "Mitglied" then 3
    else 1
    end
  end

  # Dependent roles require a membership (see HitobitoDpsg::Wagon). Roles are seeded without
  # validation, so the prerequisite memberships are added here.
  def seed_prerequisite_memberships
    roles_of(ZWEIT).each do |role|
      next if dpsg_member?(role.person)

      seed_membership(role.person, stamm_without_membership(role.person), ORDENTLICHE)
    end
    roles_of(*Dpsg::ActiveRoles.in_stamm).each do |role|
      seed_active_membership(role.person, role.group.layer_group)
    end
    roles_of(*Dpsg::ActiveRoles.above_stamm).each do |role|
      next if active_member?(role.person)

      seed_active_membership(role.person,
        stamm_without_membership(role.person, role.group.layer_group))
    end
  end

  private

  def roles_of(*role_types)
    Role.where(type: role_types.map(&:sti_name)).includes(:person, :group)
  end

  def seed_active_membership(person, stamm)
    # A Stamm allows only one membership per person.
    return if memberships(person, ORDENTLICHE, FOERDER, ZWEIT, stamm:).exists?

    seed_membership(person, stamm, dpsg_member?(person) ? ZWEIT : ORDENTLICHE)
  end

  def seed_membership(person, stamm, role_type)
    seed_role(person, Group::Mitglieder.find_by!(parent_id: stamm.id), role_type)
  end

  def active_member?(person)
    memberships(person, ORDENTLICHE, ZWEIT).exists?
  end

  def dpsg_member?(person)
    memberships(person, ORDENTLICHE, FOERDER).exists?
  end

  def memberships(person, *role_types, stamm: nil)
    scope = person.roles.where(type: role_types.map(&:sti_name))
    stamm ? scope.joins(:group).where(groups: {layer_group_id: stamm.id}) : scope
  end

  # Prefers a Stamm below the given layer.
  def stamm_without_membership(person, layer = Group.root)
    stamms = Group::Stamm.where.not(id: memberships(person, ORDENTLICHE, FOERDER, ZWEIT)
      .joins(:group).select("groups.layer_group_id"))
    stamms.where(id: layer.self_and_descendants.select(:id)).first || stamms.first
  end
end

puzzlers = [
  "Carlo Beltrame",
  "Olivier Brian",
  "Oliver Dietschi",
  "Thomas Ellenberger",
  "Daniel Illi",
  "Niklas Jäggi",
  "Andreas Maierhofer",
  "Nils Rauch",
  "Matthias Viehweger",
  "Pascal Zumkehr"
]

devs = {
  "Sebastian Köngeter" => "sebastian.koengeter@pfadfinden.de",
  "Julius Störrle" => "julius.stoerrle@pfadfinden.de",
  "Eric Schümann" => "Eric.Schuemann@dpsg.de",
  "Sandra Leusch" => "sandra.leusch@dpsg.de",
  "Daniel Götz" => "Daniel.Goetz@dpsg.de",
  "Dirk Schmedding" => "Dirk.Schmedding@dpsg.de"
}
puzzlers.each do |puz|
  devs[puz] = "#{puz.split.last.downcase.gsub("ü", "ue").gsub("ä", "ae")}@puzzle.ch"
end

seeder = DpsgPersonSeeder.new

seeder.seed_all_roles
seeder.seed_prerequisite_memberships

root = Group.root
devs.each do |name, email|
  seeder.seed_developer(name, email, root, Group::Bundesebene::MVAdmin)
end
