<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
    <xsl:param name="directory_name">bahr-website-static</xsl:param>
    <xsl:param name="project_title">Hermann Bahr – Österreichischer Kritiker europäischer Avantgarden</xsl:param>
    <xsl:param name="redmine_id">18716</xsl:param>
    <xsl:param name="project_short_title">Bahr-Website</xsl:param>
    <xsl:param name="default_lang">de</xsl:param>
    <xsl:param name="github_url">https://github.com/hermann-bahr/bahr-website-static</xsl:param>
    <xsl:param name="html_title">Bahr-Website</xsl:param>
    <xsl:param name="DATAHASH" select="''"/>
    <xsl:param name="base_url">https://bahr.acdh.oeaw.ac.at/</xsl:param>
    <!-- ersetzt das Drupal-Kontaktformular (/contact) in Footer und Text -->
    <xsl:param name="contact_email">martin.anton.mueller@oeaw.ac.at</xsl:param>
    <!-- Matomo-Site-ID auf matomo.acdh.oeaw.ac.at (html_head.xsl) -->
    <xsl:param name="matomo_id">319</xsl:param>
    <xsl:param name="data_repo">https://github.com/hermann-bahr/bahr-website-data</xsl:param>
</xsl:stylesheet>