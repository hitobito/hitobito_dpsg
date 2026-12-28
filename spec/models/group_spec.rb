# frozen_string_literal: true

#  Copyright (c) 2012-2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg.

require "spec_helper"

describe Group do
  include_examples "group types"

  describe Group::Bundesebene do
    it "has the expected child group types" do
      expect(described_class.possible_children).to eq [
        Group::Landesverband,
        Group::Bundesvorstand,
        Group::Bundesgeschaeftsstelle,
        Group::Ombudsrat,
        Group::Betrieb,
        Group::Bundesversammlung,
        Group::Projekte,
        Group::Kontakte,
        Group::Mitglieder,
        Group::BundArbeitsbereiche,
        Group::GruppierungsspezifischesGremium,
        Group::HeimZeltplatzLiegenschaft,
        Group::Foerderverein
      ]
    end

    it "has the expected default child group types" do
      expect(described_class.default_children).to eq [
        Group::Bundesvorstand,
        Group::Ombudsrat,
        Group::BundArbeitsbereiche,
        Group::Projekte,
        Group::Mitglieder
      ]
    end
  end

  describe Group::Landesverband do
    it "has the expected child group types" do
      expect(described_class.possible_children).to eq [
        Group::Bezirk,
        Group::Stamm,
        Group::Landesvorstand,
        Group::Landesgeschaeftsstelle,
        Group::Landesversammlung,
        Group::Mitglieder,
        Group::Projekte,
        Group::Kontakte,
        Group::LandArbeitsbereiche,
        Group::GruppierungsspezifischesGremium,
        Group::HeimZeltplatzLiegenschaft,
        Group::Foerderverein
      ]
    end

    it "has the expected default child group types" do
      expect(described_class.default_children).to eq [
        Group::Landesvorstand,
        Group::LandArbeitsbereiche,
        Group::Mitglieder
      ]
    end
  end

  describe Group::Bezirk do
    it "has the expected child group types" do
      expect(described_class.possible_children).to eq [
        Group::Mitglieder,
        Group::Projekte,
        Group::Stamm,
        Group::Bezirksgeschaeftsstelle,
        Group::GruppierungsspezifischesGremium,
        Group::Bezirksversammlung,
        Group::HeimZeltplatzLiegenschaft,
        Group::Kontakte,
        Group::BezirkArbeitsbereiche,
        Group::Foerderverein
      ]
    end

    it "has the expected default child group types" do
      expect(described_class.default_children).to eq [Group::Mitglieder]
    end

    it "creates the Mitglieder with a new Bezirk" do
      bezirk = Fabricate(Group::Bezirk.sti_name, parent: groups(:dioezese))

      expect(bezirk.children.map(&:class)).to eq [Group::Mitglieder]
    end
  end

  describe Group::Stamm do
    it "has the expected child group types" do
      expect(described_class.possible_children).to eq [
        Group::Projekte,
        Group::Stammesversammlung,
        Group::Mitglieder,
        Group::HeimZeltplatzLiegenschaft,
        Group::GruppierungsspezifischesGremium,
        Group::Foerderverein,
        Group::Kontakte,
        Group::PeopleManagers,
        Group::Gruppen
      ]
    end

    it "has the expected default child group types" do
      expect(described_class.default_children).to eq [Group::Mitglieder, Group::Gruppen]
    end

    it "has no Arbeitsbereiche anywhere in the group structure" do
      expect(Group.all_types).not_to include(Group::StammArbeitsbereiche, Group::StammStufen)
    end
  end

  {
    Group::BundStufen => [Group::BundBiber, Group::BundJungpfadfinderstufe,
      Group::BundWoelflingsstufe, Group::BundPfadfinderstufe, Group::BundRangerRoverstufe],
    Group::LandStufen => [Group::LandBiber, Group::LandJungpfadfinderstufe,
      Group::LandWoelflingsstufe, Group::LandPfadfinderstufe, Group::LandRangerRoverstufe],
    Group::BezirkStufen => [Group::BezirkBiber, Group::BezirkJungpfadfinderstufe,
      Group::BezirkWoelflingsstufe, Group::BezirkPfadfinderstufe, Group::BezirkRangerRoverstufe],
    Group::Gruppen => [Group::StammGruppeBiber, Group::StammGruppeJungpfadfinder,
      Group::StammGruppeWoelflinge, Group::StammGruppePfadfinder, Group::StammGruppeRover]
  }.each do |group_type, stufen|
    describe group_type do
      it "has all Stufen including Biber and Jungpfadfinder*innen" do
        expect(described_class.possible_children).to eq stufen
      end
    end
  end

  {
    Group::BundArbeitsbereiche => [Group::BundBiber, Group::BundJungpfadfinderstufe],
    Group::LandArbeitsbereiche => [Group::LandBiber, Group::LandJungpfadfinderstufe],
    Group::BezirkArbeitsbereiche => [Group::BezirkBiber, Group::BezirkJungpfadfinderstufe]
  }.each do |group_type, dpsg_stufen|
    describe group_type do
      it "has the Arbeitsbereiche Biber and Jungpfadfinder*innen" do
        expect(described_class.possible_children).to include(*dpsg_stufen)
      end
    end
  end

  describe "Versammlungen (hitobito/hitobito_dpsg#41)" do
    [Group::Bundesversammlung, Group::Landesversammlung, Group::Bezirksversammlung,
      Group::Stammesversammlung].each do |versammlung|
      it "has the same roles without permissions in #{versammlung.name}" do
        expect(versammlung.role_types.map(&:label)).to eq ["Versammlungsleitung",
          "Protokollführung", "Technik", "Moderation", "Mitglied (stimmberechtigt)",
          "Mitglied (beratend)", "Gast"]
        expect(versammlung.role_types.flat_map(&:permissions)).to be_empty
      end
    end
  end
end
