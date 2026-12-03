class LegalDocument {
  const LegalDocument({
    required this.appName,
    required this.title,
    required this.stand,
    required this.controller,
    required this.sections,
    required this.footerCompany,
    required this.footerAddress,
    required this.footerEmail,
  });

  final String appName;
  final String title;
  final String stand;
  final String controller;
  final List<LegalSection> sections;
  final String footerCompany;
  final String footerAddress;
  final String footerEmail;
}

class LegalSection {
  const LegalSection({required this.title, this.blocks = const []});

  final String title;
  final List<LegalBlock> blocks;
}

sealed class LegalBlock {
  const LegalBlock();
}

class LegalParagraph extends LegalBlock {
  const LegalParagraph(this.text);

  final String text;
}

class LegalBullets extends LegalBlock {
  const LegalBullets(this.items);

  final List<String> items;
}

const taybGoDriverLegalDocument = LegalDocument(
  appName: 'TaybGo Driver App',
  title: 'Datenschutzerklärung',
  stand: 'Stand: 26. November 2026',
  controller: 'Verantwortlicher: Aba Personal GmbH, Wien',
  sections: [
    LegalSection(
      title: '1. Verantwortlicher',
      blocks: [
        LegalParagraph(
          'Verantwortlicher im Sinne der Datenschutz-Grundverordnung (DSGVO) ist:',
        ),
        LegalBullets([
          'Aba Personal GmbH',
          'Firmenbuchnummer: FN 646858 m',
          'UID: ATU83409214',
          'Favoritenstraße 161/1, 1100 Wien, Österreich',
          'E-Mail: Aba.personal.gmbh@Gmail.com',
        ]),
        LegalParagraph(
          'Aba Personal GmbH betreibt die TaybGo-Plattform und entscheidet über die Zwecke und wesentlichen Mittel der Verarbeitung personenbezogener Daten im Zusammenhang mit der TaybGo Driver App.',
        ),
      ],
    ),
    LegalSection(
      title: '2. Geltungsbereich',
      blocks: [
        LegalParagraph(
          'Diese Datenschutzerklärung gilt für Personen, die sich als Fahrer bei TaybGo registrieren oder die TaybGo Driver App verwenden.',
        ),
        LegalParagraph(
          'Sie informiert über die Verarbeitung personenbezogener Daten im Rahmen der Registrierung, Identitätsprüfung, Standortermittlung, Auftragsabwicklung, Kommunikation und Abrechnung.',
        ),
      ],
    ),
    LegalSection(
      title: '3. Kategorien personenbezogener Daten',
      blocks: [
        LegalParagraph(
          'Je nach Nutzung der App werden insbesondere folgende Daten verarbeitet:',
        ),
      ],
    ),
    LegalSection(
      title: '3.1 Registrierungs- und Kontaktdaten',
      blocks: [
        LegalBullets([
          'Vor- und Nachname',
          'Telefonnummer',
          'E-Mail-Adresse',
          'Fahrer-Konto-ID',
          'Zugangsdaten und Kontostatus',
          'Adresse, sofern für Registrierung oder Abrechnung erforderlich',
        ]),
      ],
    ),
    LegalSection(
      title: '3.2 Profil- und Identitätsdaten',
      blocks: [
        LegalBullets([
          'Profilfoto',
          'Hochgeladene Identitätsdokumente, beispielsweise Reisepass oder Personalausweis',
          'Angaben zur Identitätsprüfung',
          'Prüfstatus und Ergebnis der Verifizierung',
        ]),
        LegalParagraph(
          'Die Profilfotos und Identitätsdokumente werden auf dem Server der TaybGo-Plattform gespeichert. Der Zugriff ist auf dazu berechtigte Personen und Dienstleister zu beschränken.',
        ),
      ],
    ),
    LegalSection(
      title: '3.3 Standort- und GPS-Daten',
      blocks: [
        LegalParagraph(
          'Die TaybGo Driver App verwendet die Standortfunktion des mobilen Endgeräts.',
        ),
        LegalParagraph(
          'Wenn der Fahrer den Status „Online“ aktiviert und die erforderlichen Geräteberechtigungen erteilt hat, kann die App Standortdaten erfassen und an die TaybGo-Plattform übermitteln.',
        ),
        LegalParagraph(
          'Dies kann auch Zeiträume betreffen, in denen der Fahrer online ist, aber gerade keinen konkreten Lieferauftrag ausführt.',
        ),
        LegalParagraph('Die Standortdaten dienen insbesondere:'),
        LegalBullets([
          'der Anzeige der Verfügbarkeit des Fahrers;',
          'der Koordination und möglichen Zuweisung von Lieferaufträgen;',
          'der Ermittlung der geografischen Nähe zu Abhol- und Lieferorten;',
          'der Koordination angenommener Lieferaufträge;',
          'der Aktualisierung des Lieferstatus;',
          'der Bearbeitung konkreter Lieferprobleme und Sicherheitsvorfälle.',
        ]),
        LegalParagraph(
          'Während einer aktiven Lieferung kann der Standort dem betreffenden Kunden angezeigt werden, soweit dies für die Durchführung der Lieferung erforderlich ist.',
        ),
        LegalParagraph(
          'Nach dem Wechsel des Fahrers auf den Status „Offline“ wird die Standorterfassung durch die TaybGo Driver App beendet. Eine weitere Erfassung für die Online-Funktionen findet dann nicht statt.',
        ),
      ],
    ),
    LegalSection(
      title: '3.4 Liefer- und Auftragsdaten',
      blocks: [
        LegalBullets([
          'angenommene und abgeschlossene Lieferaufträge',
          'Bestell- und Auftragsnummern',
          'Abhol- und Lieferadressen',
          'Zeitpunkte der Auftragsannahme, Abholung und Zustellung',
          'Lieferstatus und Zustellnachweise, sofern vorhanden',
          'Kommunikation im Zusammenhang mit einer Lieferung',
        ]),
      ],
    ),
    LegalSection(
      title: '3.5 Geräte- und technische Daten',
      blocks: [
        LegalBullets([
          'Gerätetyp und Betriebssystem',
          'App-Version',
          'IP-Adresse und technische Verbindungsdaten',
          'Anmeldezeitpunkte',
          'Fehler- und Sicherheitsprotokolle',
          'technische Informationen zur Nutzung der App',
        ]),
      ],
    ),
    LegalSection(
      title: '3.6 Zahlungs- und Abrechnungsdaten',
      blocks: [
        LegalParagraph(
          'Die Auszahlung der Fahrervergütung erfolgt durch Aba Personal GmbH. Hierfür können insbesondere folgende Daten verarbeitet werden:',
        ),
        LegalBullets([
          'Name des Kontoinhabers',
          'IBAN und gegebenenfalls BIC',
          'abgeschlossene Lieferungen',
          'Abrechnungsbeträge und Vergütungen',
          'Zahlungszeitpunkte und Zahlungsstatus',
          'steuerlich und buchhalterisch erforderliche Angaben',
        ]),
        LegalParagraph(
          'Die Bankverbindung wird zur Durchführung der Auszahlung und zur Erfüllung gesetzlicher Pflichten verwendet.',
        ),
      ],
    ),
    LegalSection(
      title: '4. Zwecke und Rechtsgrundlagen',
      blocks: [
        LegalParagraph(
          'Die Verarbeitung erfolgt auf Grundlage der jeweils anwendbaren Rechtsgrundlage der DSGVO.',
        ),
      ],
    ),
    LegalSection(
      title: '4.1 Vertragliche Durchführung – Art. 6 Abs. 1 lit. b DSGVO',
      blocks: [
        LegalParagraph(
          'Soweit die Verarbeitung für die Durchführung der Vereinbarung mit dem Fahrer erforderlich ist:',
        ),
        LegalBullets([
          'Registrierung und Verwaltung des Fahrerkontos;',
          'Bereitstellung der App-Funktionen;',
          'Verwaltung und Durchführung angenommener Lieferaufträge;',
          'Kommunikation im Zusammenhang mit Lieferungen;',
          'Abrechnung und Auszahlung der Fahrervergütung.',
        ]),
      ],
    ),
    LegalSection(
      title: '4.2 Rechtliche Verpflichtungen – Art. 6 Abs. 1 lit. c DSGVO',
      blocks: [
        LegalParagraph('Soweit gesetzlich erforderlich:'),
        LegalBullets([
          'steuerliche und buchhalterische Pflichten;',
          'gesetzliche Aufbewahrungspflichten;',
          'Erfüllung rechtmäßiger behördlicher Anfragen.',
        ]),
      ],
    ),
    LegalSection(
      title: '4.3 Berechtigte Interessen – Art. 6 Abs. 1 lit. f DSGVO',
      blocks: [
        LegalParagraph(
          'Soweit nach einer dokumentierten Interessenabwägung zulässig:',
        ),
        LegalBullets([
          'Schutz der Plattform vor Missbrauch;',
          'IT- und Kontosicherheit;',
          'Koordination verfügbarer Fahrer;',
          'Verhinderung und Aufklärung von Betrugsfällen;',
          'Bearbeitung von Beschwerden und Lieferproblemen;',
          'Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen.',
        ]),
        LegalParagraph(
          'Bei der Verarbeitung von GPS-Daten wird insbesondere geprüft, ob die jeweilige Standortverarbeitung erforderlich und verhältnismäßig ist und ob die Interessen und Grundrechte des Fahrers entgegenstehen. Die bloße wirtschaftliche Zweckmäßigkeit einer umfassenden Standorterfassung reicht für sich allein nicht aus.',
        ),
      ],
    ),
    LegalSection(
      title: '4.4 Einwilligung – Art. 6 Abs. 1 lit. a DSGVO',
      blocks: [
        LegalParagraph(
          'Soweit einzelne optionale Funktionen auf einer Einwilligung beruhen, wird diese gesondert eingeholt. Eine erteilte Einwilligung kann jederzeit mit Wirkung für die Zukunft widerrufen werden.',
        ),
      ],
    ),
    LegalSection(
      title: '5. Besondere Informationen zur GPS-Ortung',
      blocks: [
        LegalParagraph(
          'Die Standortfunktion ist Bestandteil der TaybGo Driver App.',
        ),
        LegalParagraph(
          'Während der Fahrer den Status „Online“ aktiviert hat, kann sein Standort erfasst werden. Dies dient der Anzeige der Verfügbarkeit und der Koordination möglicher Lieferaufträge.',
        ),
        LegalParagraph(
          'Der Fahrer kann die Standorterfassung für diese Funktionen durch Wechsel auf „Offline“ beenden.',
        ),
        LegalParagraph(
          'Während einer aktiven Lieferung kann der Standort zur Durchführung der Zustellung verwendet und dem betreffenden Kunden angezeigt werden, soweit dies erforderlich ist.',
        ),
        LegalParagraph(
          'Die Standortdaten dürfen nicht ohne gesonderte Rechtsgrundlage für sachfremde Zwecke verwendet werden.',
        ),
        LegalParagraph(
          'Die Zulässigkeit der Standorterfassung während der gesamten Online-Zeit wird von Aba Personal GmbH gesondert auf Erforderlichkeit, Verhältnismäßigkeit und Rechtsgrundlage geprüft.',
        ),
      ],
    ),
    LegalSection(
      title: '6. Speicherung und Hosting',
      blocks: [
        LegalParagraph(
          'Profilfotos und Identitätsdokumente werden auf dem Server der TaybGo-Plattform gespeichert.',
        ),
        LegalParagraph(
          'Weitere personenbezogene Daten, insbesondere Kontodaten, Auftragsdaten, Standortdaten und Abrechnungsdaten, können ebenfalls auf den für den Betrieb der Plattform verwendeten Systemen gespeichert werden.',
        ),
        LegalParagraph(
          'Die konkreten Serverstandorte, Hosting-Anbieter und möglichen Unterauftragnehmer werden in der internen Datenschutz- und Dienstleisterdokumentation festgehalten.',
        ),
      ],
    ),
    LegalSection(
      title: '7. Externe Entwickler und technische Dienstleister',
      blocks: [
        LegalParagraph(
          'Aba Personal GmbH beauftragt externe Entwickler mit der technischen Entwicklung, Wartung und Betreuung der TaybGo-Anwendung.',
        ),
        LegalParagraph(
          'Soweit ein externer Entwickler personenbezogene Daten im Auftrag von Aba Personal GmbH verarbeitet oder darauf zugreifen kann, wird er als Auftragsverarbeiter gemäß Art. 28 DSGVO eingebunden.',
        ),
        LegalParagraph(
          'In diesem Fall wird vor Beginn der Verarbeitung ein schriftlicher Auftragsverarbeitungsvertrag abgeschlossen. Dieser regelt insbesondere:',
        ),
        LegalBullets([
          'Gegenstand und Dauer der Verarbeitung;',
          'Art und Zweck der Verarbeitung;',
          'Kategorien personenbezogener Daten und betroffener Personen;',
          'Vertraulichkeit und Zugriffsbeschränkungen;',
          'technische und organisatorische Sicherheitsmaßnahmen;',
          'Umgang mit Datenschutzverletzungen;',
          'Rückgabe oder Löschung von Daten nach Vertragsende;',
          'Unterauftragsverarbeiter und deren Einsatz.',
        ]),
        LegalParagraph(
          'Ein technischer Zugriff des Entwicklers auf personenbezogene Daten wird auf das notwendige Maß beschränkt.',
        ),
      ],
    ),
    LegalSection(
      title: '8. Weitere Empfänger',
      blocks: [
        LegalParagraph(
          'Daten können, soweit erforderlich und rechtlich zulässig, an folgende Empfänger weitergegeben werden:',
        ),
        LegalBullets([
          'Kunden, soweit sie Informationen über ihre konkrete Lieferung benötigen;',
          'Restaurants, soweit Informationen zur Abholung und Übergabe einer Bestellung erforderlich sind;',
          'Hosting- und IT-Dienstleister;',
          'Anbieter von Karten-, Navigations- und Standortdiensten;',
          'Anbieter von Push-Benachrichtigungen;',
          'Banken und Zahlungsdienstleister, soweit sie an der Auszahlung beteiligt sind;',
          'Steuerberater, Buchhalter und Rechtsberater;',
          'Behörden und Gerichte, soweit eine gesetzliche Verpflichtung besteht.',
        ]),
      ],
    ),
    LegalSection(
      title: '9. Übermittlung in Drittländer',
      blocks: [
        LegalParagraph(
          'Eine Übermittlung personenbezogener Daten außerhalb des Europäischen Wirtschaftsraums erfolgt nur, wenn hierfür eine gültige datenschutzrechtliche Grundlage besteht.',
        ),
        LegalParagraph(
          'Dazu können insbesondere ein Angemessenheitsbeschluss der Europäischen Kommission oder geeignete Garantien gemäß Art. 46 DSGVO, beispielsweise Standardvertragsklauseln, gehören.',
        ),
      ],
    ),
    LegalSection(
      title: '10. Speicherdauer',
      blocks: [
        LegalParagraph(
          'Personenbezogene Daten werden nur so lange gespeichert, wie dies für die jeweiligen Zwecke erforderlich ist oder gesetzliche Aufbewahrungspflichten bestehen.',
        ),
        LegalParagraph('Es gelten folgende Grundsätze:'),
        LegalBullets([
          'Registrierungsdaten: für die Dauer des Fahrerkontos und darüber hinaus, soweit zur Abwicklung offener Ansprüche erforderlich;',
          'Profilfotos und Identitätsdokumente: nur so lange, wie sie für die Identitätsprüfung, Sicherheit oder gesetzliche Verpflichtungen erforderlich sind;',
          'GPS-Daten: nur so lange, wie sie für die Online-Verfügbarkeit, die Durchführung und Dokumentation von Lieferungen oder die Klärung konkreter Vorfälle erforderlich sind;',
          'Liefer- und Auftragsdaten: entsprechend den betrieblichen und gesetzlichen Erfordernissen;',
          'Abrechnungs- und Zahlungsdaten: entsprechend den jeweils geltenden steuerlichen und buchhalterischen Aufbewahrungspflichten;',
          'technische Protokolle: entsprechend dem jeweiligen Sicherheits- und Fehlerbehebungszweck.',
        ]),
        LegalParagraph(
          'Nach Wegfall des jeweiligen Zwecks werden Daten gelöscht oder anonymisiert, sofern keine gesetzlichen Aufbewahrungspflichten oder sonstigen rechtmäßigen Gründe für eine weitere Speicherung bestehen.',
        ),
      ],
    ),
    LegalSection(
      title: '11. Datensicherheit',
      blocks: [
        LegalParagraph(
          'Aba Personal GmbH trifft angemessene technische und organisatorische Maßnahmen, um personenbezogene Daten vor Verlust, Missbrauch, unbefugtem Zugriff, Veränderung oder unzulässiger Offenlegung zu schützen.',
        ),
        LegalParagraph('Dazu gehören insbesondere:'),
        LegalBullets([
          'Zugriffsbeschränkungen und Berechtigungskonzepte;',
          'sichere Authentifizierung;',
          'Schutz der Datenübertragung;',
          'Beschränkung des Zugriffs auf berechtigte Personen;',
          'angemessene Sicherheits- und Systemprüfungen;',
          'sichere Speicherung von Profilfotos und Identitätsdokumenten.',
        ]),
      ],
    ),
    LegalSection(
      title: '12. Automatisierte Entscheidungen',
      blocks: [
        LegalParagraph(
          'Soweit keine gesonderte Information erfolgt, werden Fahrer nicht ausschließlich einer automatisierten Entscheidung unterworfen, die ihnen gegenüber rechtliche Wirkung entfaltet oder sie in ähnlicher Weise erheblich beeinträchtigt.',
        ),
        LegalParagraph(
          'Sollte künftig eine solche automatisierte Entscheidungsfindung oder Profiling eingesetzt werden, werden die Fahrer darüber gesondert gemäß den gesetzlichen Anforderungen informiert.',
        ),
      ],
    ),
    LegalSection(
      title: '13. Rechte der Fahrer',
      blocks: [
        LegalParagraph(
          'Fahrer haben nach Maßgabe der DSGVO insbesondere folgende Rechte:',
        ),
        LegalBullets([
          'Recht auf Auskunft gemäß Art. 15 DSGVO;',
          'Recht auf Berichtigung gemäß Art. 16 DSGVO;',
          'Recht auf Löschung gemäß Art. 17 DSGVO;',
          'Recht auf Einschränkung der Verarbeitung gemäß Art. 18 DSGVO;',
          'Recht auf Datenübertragbarkeit gemäß Art. 20 DSGVO;',
          'Recht auf Widerspruch gemäß Art. 21 DSGVO.',
        ]),
        LegalParagraph(
          'Soweit eine Verarbeitung auf einer Einwilligung beruht, kann diese jederzeit mit Wirkung für die Zukunft widerrufen werden.',
        ),
        LegalParagraph('Anfragen können an folgende Adresse gerichtet werden:'),
        LegalBullets([
          'Aba Personal GmbH',
          'Favoritenstraße 161/1, 1100 Wien, Österreich',
          'E-Mail: Aba.personal.gmbh@Gmail.com',
        ]),
        LegalParagraph(
          'Anfragen werden grundsätzlich innerhalb eines Monats beantwortet. In gesetzlich vorgesehenen Fällen kann diese Frist verlängert werden.',
        ),
      ],
    ),
    LegalSection(
      title: '14. Beschwerderecht',
      blocks: [
        LegalParagraph(
          'Fahrer haben das Recht, eine Beschwerde bei der zuständigen Datenschutzaufsichtsbehörde einzubringen:',
        ),
        LegalBullets([
          'Österreichische Datenschutzbehörde',
          'Barichgasse 40–42, 1030 Wien, Österreich',
          'Website: https://www.dsb.gv.at/',
        ]),
      ],
    ),
    LegalSection(
      title: '15. Änderungen dieser Datenschutzerklärung',
      blocks: [
        LegalParagraph(
          'Aba Personal GmbH kann diese Datenschutzerklärung anpassen, wenn sich die App-Funktionen, die Datenverarbeitung oder die rechtlichen Anforderungen ändern.',
        ),
        LegalParagraph(
          'Die jeweils aktuelle Fassung wird in der TaybGo Driver App oder an einer geeigneten Stelle auf der TaybGo-Website veröffentlicht.',
        ),
      ],
    ),
  ],
  footerCompany: 'Aba Personal GmbH',
  footerAddress: 'Favoritenstraße 161/1, 1100 Wien, Österreich',
  footerEmail: 'E-Mail: Aba.personal.gmbh@Gmail.com',
);
