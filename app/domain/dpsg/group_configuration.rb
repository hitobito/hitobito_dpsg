# frozen_string_literal: true

#  Copyright (c) 2026, Deutsche Pfadfinder*innenschaft Sankt Georg. This file is part of
#  hitobito_dpsg and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_dpsg.

# Gruppentypen und Rollen der DPSG. Erweitert die mit dem BdP gemeinsamen Gruppentypen um die
# DPSG-spezifischen und blendet Rollen und Gruppentypen aus, die es in der DPSG nicht gibt.
#
# rubocop:disable Metrics/ModuleLength, Metrics/MethodLength, Metrics/AbcSize -- plain lists of types
module Dpsg::GroupConfiguration
  module_function

  def configure
    configure_bund
    configure_dioezese
    configure_bezirk
    configure_stamm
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
    Group::Stamm.children Group::Projekte
    Group::Stamm.possible_children -= [Group::StammArbeitsbereiche]
    Group::Gruppen.children Group::StammGruppeBiber, Group::StammGruppeJungpfadfinder
  end
end
# rubocop:enable Metrics/ModuleLength, Metrics/MethodLength, Metrics/AbcSize
