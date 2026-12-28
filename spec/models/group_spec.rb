# frozen_string_literal: true

#  Copyright (c) 2012-2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg.

require "spec_helper"

describe Group do
  include_examples "group types"

  describe "Mitglieder and Projekte (hitobito/hitobito_dpsg#40)" do
    it "has Mitglieder in a Bezirk by default" do
      expect(Group::Bezirk.possible_children).to include(Group::Mitglieder)

      bezirk = Fabricate(Group::Bezirk.sti_name, parent: Fabricate(Group::Landesverband.sti_name,
        parent: groups(:root)))

      expect(bezirk.children.map(&:class)).to include(Group::Mitglieder)
    end

    [Group::Bundesebene, Group::Landesverband, Group::Bezirk, Group::Stamm].each do |layer|
      it "allows Projekte in #{layer.label}" do
        expect(layer.possible_children.count(Group::Projekte)).to eq 1
      end
    end

    it "has no Arbeitsbereiche in a Stamm" do
      expect(Group::Stamm.possible_children).not_to include(Group::StammArbeitsbereiche)
      expect(Group.all_types).not_to include(Group::StammArbeitsbereiche, Group::StammStufen)
    end
  end
end
