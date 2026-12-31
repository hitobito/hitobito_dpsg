# Hitobito DPSG

This hitobito wagon defines the organization hierarchy with groups and roles
of the "Deutsche Pfadfinder*innenschaft Sankt Georg"


## DPSG Organization Hierarchy

<!-- roles:start -->
    * Bundesebene
      * Bundesebene
        * MV-Administrator*in: 2FA [:layer_and_below_full, :admin, :layer_and_below_finance, :impersonation, :assign_restricted_fee_kinds, :delete_efz]
        * Erfasser*in Führungszeugnis: 2FA [:layer_and_below_read_details, :layer_and_below_efz]
        * Kassenprüfer*in: []
        * Datenschutzbeauftragte*r: []
        * Bundesmitarbeiter*in: []
      * Bundesvorstand
        * Bundesvorsitzende*r: 2FA [:layer_and_below_full, :contact_data, :assign_restricted_fee_kinds]
        * Stv. Bundesvorsitzende*r: 2FA [:layer_and_below_full, :contact_data, :assign_restricted_fee_kinds]
        * Bundesschatzmeister*in: 2FA [:layer_and_below_full, :contact_data, :layer_and_below_finance, :assign_restricted_fee_kinds]
        * Stv. Bundesschatzmeister*in: 2FA [:layer_and_below_full, :contact_data, :layer_and_below_finance, :assign_restricted_fee_kinds]
        * Empfänger*in Aufnahmeantrag Über18: []
      * Bundesbüro
        * Bundesgeschäftsführer*in: 2FA [:layer_and_below_full, :admin, :contact_data, :layer_and_below_finance, :assign_restricted_fee_kinds]
        * Mitgliederverwalter*in Bund: 2FA [:layer_and_below_full, :admin, :contact_data, :layer_and_below_finance, :assign_restricted_fee_kinds]
        * Hauptamtliche Sachbearbeiter*in: 2FA [:layer_and_below_full, :contact_data, :assign_restricted_fee_kinds]
        * Hauptamtliche Referent*in: 2FA [:layer_and_below_read, :contact_data, :assign_restricted_fee_kinds]
        * Hauptamtliche*r: 2FA [:contact_data, :assign_restricted_fee_kinds]
        * Abteilungsleiter*in: 2FA [:contact_data]
      * Ombudsrat
        * Mitglied: [:group_read_contact_data]
      * Betrieb
        * Geschäftsführer*in: []
      * Bundesversammlung
        * Versammlungsleitung: []
        * Protokollführung: []
        * Technik: []
        * Moderation: []
        * Mitglied (stimmberechtigt): []
        * Mitglied (beratend): []
        * Gast: []
      * Arbeitsbereiche
      * Stufen
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Biber
      * Jungpfadfinder*innenstufe
      * Wölflingsstufe
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Pfadfinder*innenstufe
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Ranger/Rover-Stufe
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Erwachsenenarbeit
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Ausbildung
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Internationales
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - Prävention und Intervention
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - psychische Gesundheit
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - Macht und Miteinander
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Öffentlichkeitsarbeit/Medien
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Politische Bildung/Politik und Gesellschaft
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * IT
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Findungskommission
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Rainbow
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Inklusion
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Wachstum und Stämme
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Sonstiger Arbeitsbereich
        * Bundesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
    * Diözesanverband < Bundesebene
      * Diözesanverband
        * Diözesansmitgliederverwalter*in: 2FA [:layer_and_below_full, :layer_and_below_finance, :contact_data, :assign_restricted_fee_kinds]
        * Erfasser*in Führungszeugnis: 2FA [:layer_and_below_read_details, :layer_and_below_efz]
        * Kassenprüfer*in: []
        * Datenschutzbeauftragte*r: []
        * Stammeskompass-Moderator*in: []
        * Diözesansmitarbeiter*in: []
        * Materialwart*in: []
        * Bundesdelegierte*r: []
        * Ersatz-Bundesdelegierte*r: []
        * Bundeslager Unterlagerleiter*in: []
        * Bundeslager Unterlagerbereichsleiter*in: []
        * Bundeslager Mitarbeiter*in Unterlager: []
        * Diözesanswahlobmensch: []
        * Zuschussbeauftrage*r: []
      * Diözesansvorstand
        * Diözesansvorsitzende*r: 2FA [:layer_and_below_read, :contact_data]
        * Stv. Diözesansvorsitzende*r: 2FA [:layer_and_below_read, :contact_data]
        * Diözesansschatzmeister*in: 2FA [:layer_and_below_read, :contact_data, :layer_and_below_finance, :assign_restricted_fee_kinds]
        * Stv. Diözesansschatzmeister*in: 2FA [:layer_and_below_read, :contact_data, :layer_and_below_finance, :assign_restricted_fee_kinds]
        * Empfänger*in Aufnahmeantrag LV Unter18: []
        * Empfänger*in Aufnahmeantrag LV Über18: []
      * Diözesanbüro
        * Diözesansgeschäftsführer*in: 2FA [:layer_and_below_full, :contact_data, :layer_and_below_finance]
        * Hauptamtliche Sachbearbeiter*in: 2FA [:layer_and_below_read, :contact_data]
        * Hauptamtliche Referent*in: 2FA [:layer_and_below_read, :contact_data]
        * Hauptamtliche*r: 2FA [:contact_data]
      * Diözesansversammlung
        * Versammlungsleitung: []
        * Protokollführung: []
        * Technik: []
        * Moderation: []
        * Mitglied (stimmberechtigt): []
        * Mitglied (beratend): []
        * Gast: []
      * Arbeitsbereiche
      * Stufen
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Biber
      * Jungpfadfinder*innenstufe
      * Wölflingsstufe
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Pfadfinder*innenstufe
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Ranger/Rover-Stufe
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Erwachsenenarbeit
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Ausbildung
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Internationales
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - Prävention und Intervention
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - psychische Gesundheit
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - Macht und Miteinander
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Öffentlichkeitsarbeit/Medien
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Politische Bildung/Politik und Gesellschaft
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * IT
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Findungskommission
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Rainbow
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Inklusion
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Wachstum und Stämme
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Sonstiger Arbeitsbereich
        * Landesbeauftragte*r: [:layer_and_below_read, :contact_data]
        * AK Leiter*in: [:group_and_below_read, :contact_data]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
    * Bezirk < Diözesanverband
      * Bezirk
        * Bezirkssprecher*in: 2FA [:layer_and_below_read_details, :contact_data]
        * Stv. Bezirkssprecher*in: 2FA [:layer_and_below_read_details, :contact_data]
        * Bezirksschatzmeister*in: 2FA [:layer_and_below_read_details, :contact_data]
        * Stv. Bezirksschatzmeister*in: 2FA [:layer_and_below_read_details, :contact_data]
        * Bezirksbeautragte*r: []
        * Erfasser*in Führungszeugnis: 2FA [:layer_and_below_efz]
        * Kassenprüfer*in: []
      * Bezirksbüro
        * Hauptamtliche*r: 2FA [:group_read_contact_data]
      * Bezirksversammlung
        * Versammlungsleitung: []
        * Protokollführung: []
        * Technik: []
        * Moderation: []
        * Mitglied (stimmberechtigt): []
        * Mitglied (beratend): []
        * Gast: []
      * Arbeitsbereiche
      * Stufen
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Biber
      * Jungpfadfinder*innenstufe
      * Wölflingsstufe
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Pfadfinder*innenstufe
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Ranger/Rover-Stufe
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Erwachsenenarbeit
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Ausbildung
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Internationales
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - Prävention und Intervention
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - psychische Gesundheit
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * intakt - Macht und Miteinander
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Öffentlichkeitsarbeit/Medien
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Politische Bildung/Politik und Gesellschaft
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * IT
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Findungskommission
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Rainbow
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Inklusion
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Wachstum und Stämme
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
      * Sonstiger Arbeitsbereich
        * Bezirksbeauftragte*r: [:layer_and_below_read_details]
        * AK Leiter*in: [:group_and_below_read]
        * AK Mitarbeiter*in: [:group_read_contact_data]
        * AK Freie*r Mitarbeiter*in: []
    * Stamm < Bezirk, Diözesanverband
      * Stamm
        * Stammesführer*in: [:layer_and_below_read]
        * Stv. Stammesführer*in: [:layer_and_below_read]
        * Stammesschatzmeister*in: [:layer_and_below_read, :finance]
        * Stv. Stammesschatzmeister*in: [:layer_and_below_read, :finance]
        * Empfänger*in Aufnahmeantrag in Stammesführung: []
        * Stammesmitgliederverwalter*in: 2FA [:layer_full, :finance]
        * Erfasser*in Führungszeugnis: 2FA [:layer_and_below_read_details, :layer_and_below_efz]
        * Kassenprüfer*in: []
        * Zuschussbeauftrage*r: []
        * Ansprechperson Bundeslager: []
        * Stammeskämmerer*in: []
        * Materialwart*in: []
        * Ansprechperson Heimvermietung: []
        * Heimwart*in: []
        * Stammesbeauftragte*r: []
        * Diözesansdelegierte*r: []
        * Ersatz-Diözesansdelegierte*r: []
        * Bezirksdelegierte*r: []
        * Stammesgeschäftsstelle: []
      * Stammesversammlung
        * Versammlungsleitung: []
        * Protokollführung: []
        * Technik: []
        * Moderation: []
        * Mitglied (stimmberechtigt): []
        * Mitglied (beratend): []
        * Gast: []
      * Eltern
        * Adressverwaltung: [:group_and_below_full]
        * Elternteil: []
      * Gruppen
      * Biber
        * Leiter*in: [:group_read]
        * Hilfsleiter*in: [:group_read]
        * Mitglied: []
      * Jungpfadfinder*innen
        * Leiter*in: [:group_read]
        * Hilfsleiter*in: [:group_read]
        * Mitglied: []
      * Wölflinge
        * Leiter*in: [:group_read]
        * Hilfsleiter*in: [:group_read]
        * Mitglied: []
      * Pfadfinder*innen
        * Leiter*in: [:group_read]
        * Hilfsleiter*in: [:group_read]
        * Mitglied: []
      * Rover
        * Leiter*in: [:group_read]
        * Hilfsleiter*in: [:group_read]
        * Mitglied: []
    * Global
      * Mitglieder
        * Ordentliche Mitgliedschaft: []
        * Fördermitgliedschaft: []
        * Zweitmitgliedschaft: []
      * Projekt
        * Lagerleiter*in: [:group_read, :contact_data]
        * Stv. Lagerleiter*in: [:group_read, :contact_data]
        * Mitarbeiter*in: []
        * Beauftragte*r: []
        * Mitgliederverwalter*in Großprojekt: 2FA [:group_full]
        * Zugriffsberechtige*r Mitgliederverwaltung Großprojekt: 2FA [:layer_and_below_read_details]
      * Bereich
        * Bereichsleitung: [:group_read, :contact_data]
        * Mitarbeiter*in: []
      * Heim/Zeltplatz/Liegenschaft
        * Ansprechperson Vermietung: []
        * Heim-/Hauswart: []
        * Vorstandsmitglied Hausverein: []
      * Gruppierungsspezifisches Gremium
        * Leiter*in: [:group_and_below_read]
        * Mitglied: [:group_read_contact_data]
      * Förderverein
        * Vorsitzende*r: []
        * Stv. Vorsitzende*r: []
        * Schatzmeister*in: []
        * Geschäftsstelle: []
      * Kontakte
        * Adressverwaltung: [:group_and_below_full]
        * Kontakt: []

(Output of rake app:hitobito:roles)
<!-- roles:end -->
