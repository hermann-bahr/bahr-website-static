<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="#all"
    version="2.0">
    <!-- Variante des Footers von schnitzler-briefe: drei Spalten (Kontakt, FWF, ACDH/GitHub),
         darunter die Linkleiste (Impressum, Barrierefreiheit, Kontakt, Daten, GitHub) -->
    <xsl:template name="html_footer">
        <footer class="fuss">
            <div class="fuss-spalten">
                <!-- 1. Spalte: Kontakt -->
                <section class="fuss-spalte">
                    <h2 class="fuss-titel">Kontakt</h2>
                    <p>Bei Fragen, Anmerkungen, Kritik, aber gerne auch Lob, kontaktieren Sie
                        bitte Martin Anton Müller.</p>
                    <p>
                        <a href="mailto:{$contact_email}">E-Mail</a>
                    </p>
                </section>
                <!-- 2. Spalte: Förderung -->
                <section class="fuss-spalte">
                    <h2 class="fuss-titel">Förderinstitution</h2>
                    <a href="https://www.fwf.ac.at/" class="fuss-logo">
                        <img
                            src="https://www.fwf.ac.at/fileadmin/Website/Logos/FWF_Logo_Zusatz_Blau_RGB_DE.svg"
                            alt="FWF Österreichischer Wissenschaftsfonds" title="FWF Der Wissenschaftsfonds"
                            width="140" height="38"/>
                    </a>
                    <p>Gefördert aus Mitteln des Wissenschaftsfonds FWF,
                        <a href="https://www.fwf.ac.at/forschungsradar/10.55776/P21186">10.55776/P21186</a>
                        (2009–2013).</p>
                </section>
                <!-- 3. Spalte: ACDH und GitHub -->
                <section class="fuss-spalte fuss-acdh">
                    <a href="https://www.oeaw.ac.at/acdh/" class="fuss-logo">
                        <img
                            src="https://fundament.acdh.oeaw.ac.at/common-assets/images/acdh_logo.svg"
                            alt="ACDH Logo" title="ACDH" width="64" height="70"/>
                    </a>
                    <div>
                        <p>ACDH<br/>Austrian Centre for Digital Humanities<br/>Österreichische
                            Akademie der Wissenschaften</p>
                        <p>Bäckerstraße 13<br/>1010 Wien</p>
                        <p>
                            <a href="{$github_url}" class="fuss-github" title="GitHub">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                    viewBox="0 0 24 24" aria-hidden="true" focusable="false">
                                    <path fill="currentColor"
                                        d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-4.466 19.59c-.405.078-.534-.171-.534-.384v-2.195c0-.747-.262-1.233-.55-1.481 1.782-.198 3.654-.875 3.654-3.947 0-.874-.312-1.588-.823-2.147.082-.202.356-1.016-.079-2.117 0 0-.671-.215-2.198.82-.64-.18-1.324-.267-2.004-.271-.68.003-1.364.091-2.003.269-1.528-1.035-2.2-.82-2.2-.82-.434 1.102-.16 1.915-.077 2.118-.512.56-.824 1.273-.824 2.147 0 3.064 1.867 3.751 3.645 3.954-.229.2-.436.552-.508 1.07-.457.204-1.614.557-2.328-.666 0 0-.423-.768-1.227-.825 0 0-.78-.01-.055.487 0 0 .525.246.889 1.17 0 0 .463 1.428 2.688.944v1.489c0 .211-.129.459-.528.385-3.18-1.057-5.472-4.056-5.472-7.59 0-4.419 3.582-8 8-8s8 3.581 8 8c0 3.533-2.289 6.531-5.466 7.59z"/>
                                </svg>
                                <span>GitHub</span>
                            </a>
                        </p>
                    </div>
                </section>
            </div>
            <div class="fuss-leiste">
                <!-- ACDH-Impressum (imprint.xsl) statt „Impressum und Datenschutz“ der alten Website -->
                <a href="imprint.html">Impressum</a>
                <!-- übriges Footer-Menü der alten Website: Barrierefreiheit -->
                <xsl:for-each select="doc('../../data/menu.xml')/menus/menu[@name = 'footer']/item[@id != 'impressum-und-datenschutz']">
                    <a href="{@href}"><xsl:value-of select="label"/></a>
                </xsl:for-each>
                <!-- „Kontakt“ war ein Drupal-Formular ohne Datei, jetzt mailto -->
                <a href="mailto:{$contact_email}">Kontakt</a>
                <span class="fuss-rechts">
                    <xsl:if test="$DATAHASH">
                        <a href="{concat($data_repo, '/tree/', $DATAHASH)}">Daten (TEI)</a>
                    </xsl:if>
                    <a href="{$github_url}">GitHub</a>
                </span>
            </div>
        </footer>
        <script src="js/menu.js" defer="defer"></script>
    </xsl:template>
</xsl:stylesheet>
