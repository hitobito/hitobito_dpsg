# frozen_string_literal: true

#  Copyright (c) 2012-2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg.

Fabrication.configure do |config|
  config.fabricator_path = ["spec/fabricators",
    "../hitobito_dpsg/spec/fabricators"]
  config.path_prefix = Rails.root
end

require HitobitoPfadiDe::Wagon.root.join("spec", "support", "group_pflichtfelder").to_s

Fabrication.manager.load_definitions if Fabrication.manager.empty?

Fabrication.manager[Group::Landesverband.name.to_sym].process_block do
  street { GroupPflichtfelder::SITZANSCHRIFT[:street] }
  housenumber { GroupPflichtfelder::SITZANSCHRIFT[:housenumber] }
  zip_code { GroupPflichtfelder::SITZANSCHRIFT[:zip_code] }
  town { GroupPflichtfelder::SITZANSCHRIFT[:town] }
end

Fabrication.manager[Group::Stamm.name.to_sym].process_block do
  street { GroupPflichtfelder::STAMM[:street] }
  housenumber { GroupPflichtfelder::STAMM[:housenumber] }
  zip_code { GroupPflichtfelder::STAMM[:zip_code] }
  town { GroupPflichtfelder::STAMM[:town] }
  stamm_typ { GroupPflichtfelder::STAMM[:stamm_typ] }
end
