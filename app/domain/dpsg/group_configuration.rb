# frozen_string_literal: true

#  Copyright (c) 2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg.

# Passt die mit dem BdP geteilte Gruppenstruktur an die DPSG an.
#
# rubocop:disable Metrics/MethodLength -- plain lists of types
module Dpsg::GroupConfiguration
  module_function

  def configure
    configure_bund
    configure_dioezese
    configure_bezirk
    configure_stamm
    configure_versammlungen
  end

  def configure_bund
    Group::BundArbeitsbereiche.children Group::BundBiber, Group::BundJungpfadfinderstufe
    Group::BundStufen.children Group::BundBiber, Group::BundJungpfadfinderstufe
  end

  def configure_dioezese
    Group::LandArbeitsbereiche.children Group::LandBiber, Group::LandJungpfadfinderstufe
    Group::LandStufen.children Group::LandBiber, Group::LandJungpfadfinderstufe
  end

  def configure_bezirk
    Group::Bezirk.children Group::Mitglieder, Group::Projekte
    Group::Bezirk.default_children += [Group::Mitglieder]
    Group::BezirkArbeitsbereiche.children Group::BezirkBiber, Group::BezirkJungpfadfinderstufe
    Group::BezirkStufen.children Group::BezirkBiber, Group::BezirkJungpfadfinderstufe
  end

  def configure_stamm
    Group::Stamm.children Group::Projekte, Group::Stammesversammlung
    Group::Stamm.possible_children -= [Group::StammArbeitsbereiche]
    Group::Gruppen.children Group::StammGruppeBiber, Group::StammGruppeJungpfadfinder
  end

  def configure_versammlungen
    Group::Bundesversammlung.role_types = [
      Group::Bundesversammlung::Versammlungsleitung,
      Group::Bundesversammlung::Protokollfuehrung,
      Group::Bundesversammlung::Technik,
      Group::Bundesversammlung::Moderation,
      Group::Bundesversammlung::MitgliedStimmberechtigt,
      Group::Bundesversammlung::MitgliedBeratend,
      Group::Bundesversammlung::Gast
    ]
    Group::Landesversammlung.role_types = [
      Group::Landesversammlung::Versammlungsleitung,
      Group::Landesversammlung::Protokollfuehrung,
      Group::Landesversammlung::Technik,
      Group::Landesversammlung::Moderation,
      Group::Landesversammlung::MitgliedStimmberechtigt,
      Group::Landesversammlung::MitgliedBeratend,
      Group::Landesversammlung::Gast
    ]
    Group::Bezirksversammlung.role_types = [
      Group::Bezirksversammlung::Versammlungsleiter,
      Group::Bezirksversammlung::Protokollführer,
      Group::Bezirksversammlung::Techniker,
      Group::Bezirksversammlung::Moderation,
      Group::Bezirksversammlung::MitgliedStimmberechtigt,
      Group::Bezirksversammlung::MitgliedBeratend,
      Group::Bezirksversammlung::Gast
    ]
    Group::Stammesversammlung.role_types = [
      Group::Stammesversammlung::Versammlungsleitung,
      Group::Stammesversammlung::Protokollfuehrung,
      Group::Stammesversammlung::Technik,
      Group::Stammesversammlung::Moderation,
      Group::Stammesversammlung::MitgliedStimmberechtigt,
      Group::Stammesversammlung::MitgliedBeratend,
      Group::Stammesversammlung::Gast
    ]
  end
end
# rubocop:enable Metrics/MethodLength
