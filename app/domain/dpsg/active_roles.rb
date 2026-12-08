# frozen_string_literal: true

#  Copyright (c) 2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg

# Rollentypen, die gemäss Satzung eine aktive Mitgliedschaft voraussetzen: Ämter und Mitarbeit
# setzen eine aktive Mitgliedschaft voraus, technische Funktionen, externe Stellen und Gremien
# nicht.
module Dpsg::ActiveRoles
  ARBEITSBEREICH_ROLES = %w[Beauftragt AKLeitung AKMitarbeiter].freeze

  STAMM_ROLES = [
    Group::Stamm::Stammesfuehrung,
    Group::Stamm::StammesfuehrungStv,
    Group::Stamm::Stammesschatzmeister,
    Group::Stamm::StammesschatzmeisterStv,
    Group::Stamm::Stammeskaemmerer,
    Group::Stamm::Stammesmitgliederverwaltung,
    Group::Stamm::Stammesbeauftragt,
    Group::Stamm::Stammesgeschaeftsstelle,
    Group::Stamm::Zuschussbeauftragt,
    Group::Stamm::AnsprechpersonBundeslager,
    Group::Stamm::Materialwartung,
    Group::Stamm::AnsprechpersonHeimvermietung,
    Group::Stamm::Heimwartung,
    Group::Stamm::Landesdelegiert,
    Group::Stamm::LandesdelegiertErsatz,
    Group::Stamm::Bezirksdelegiert
  ].freeze

  BEZIRK_ROLES = [
    Group::Bezirk::Bezirkssprecher,
    Group::Bezirk::BezirkssprecherStv,
    Group::Bezirk::Bezirksschatzmeister,
    Group::Bezirk::BezirksschatzmeisterStv,
    Group::Bezirk::Bezirksbeauftragt
  ].freeze

  DIOEZESE_ROLES = [
    Group::Landesvorstand::Landesvorsitz,
    Group::Landesvorstand::LandesvorsitzStv,
    Group::Landesvorstand::Landesschatzmeister,
    Group::Landesvorstand::LandesschatzmeisterStv,
    Group::Landesverband::Landesmitarbeiter,
    Group::Landesverband::Bundesdelegiert,
    Group::Landesverband::BundesdelegiertErsatz,
    # Vorläufig, bis DPSG über die Mitarbeit und die Lagerleitungen auf Diözesanebene
    # entschieden hat.
    Group::Landesverband::Landesmitgliederverwaltung,
    Group::Landesverband::StammeskompassModeration,
    Group::Landesverband::Materialwartung,
    Group::Landesverband::Zuschussbeauftragt,
    Group::Landesverband::Landeswahlobmensch,
    Group::Landesverband::BundeslagerUnterlagerleitung,
    Group::Landesverband::BundeslagerUnterlagerbereichsleitung
  ].freeze

  BUND_ROLES = [
    Group::Bundesvorstand::Bundesvorsitz,
    Group::Bundesvorstand::BundesvorsitzStv,
    Group::Bundesvorstand::Bundesschatzmeister,
    Group::Bundesvorstand::BundesschatzmeisterStv,
    Group::Bundesebene::Bundesmitarbeiter
  ].freeze

  PROJEKT_ROLES = [
    Group::Projekt::Lagerleitung,
    Group::Projekt::LagerleitungStv,
    Group::Projekt::Mitarbeiter,
    Group::Projekt::Beauftragt,
    Group::Bereich::Bereichsleitung,
    Group::Bereich::Mitarbeiter
  ].freeze

  class << self
    # Aktive Rollen im Stamm. Sie setzen eine aktive Mitgliedschaft im selben Stamm voraus.
    def in_stamm
      [
        *Group::Gruppen.possible_children.flat_map(&:role_types),
        *STAMM_ROLES,
        *arbeitsbereich_roles(Group::StammArbeitsbereiche)
      ]
    end

    # Aktive Rollen auf Bezirks-, Diözesan- und Bundesebene. Sie setzen eine beliebige aktive
    # Mitgliedschaft voraus.
    def above_stamm
      [
        *BEZIRK_ROLES,
        *DIOEZESE_ROLES,
        *BUND_ROLES,
        *arbeitsbereich_roles(Group::BezirkArbeitsbereiche, Group::LandArbeitsbereiche,
          Group::BundArbeitsbereiche),
        *PROJEKT_ROLES
      ]
    end

    private

    def arbeitsbereich_roles(*arbeitsbereiche)
      arbeitsbereiche.flat_map { |group_type| group_types_below(group_type) }.uniq
        .flat_map(&:role_types)
        .select { |role_type| ARBEITSBEREICH_ROLES.include?(role_type.name.demodulize) }
    end

    def group_types_below(group_type)
      group_type.possible_children.flat_map { |child| [child, *group_types_below(child)] }
    end
  end
end
