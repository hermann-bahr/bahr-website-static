<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="#all"
    version="2.0">
    <xsl:include href="./params.xsl"/>
    <xsl:template name="html_head">
        <xsl:param name="html_title" select="$project_short_title"></xsl:param>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <!-- Favicons und Web-App-Manifest in html/img/ -->
        <link rel="icon" href="img/favicon.ico" sizes="any" />
        <link rel="icon" type="image/png" sizes="32x32" href="img/favicon-32x32.png" />
        <link rel="icon" type="image/png" sizes="16x16" href="img/favicon-16x16.png" />
        <link rel="apple-touch-icon" sizes="180x180" href="img/apple-touch-icon.png" />
        <link rel="manifest" href="img/site.webmanifest" />
        <meta name="theme-color" content="#f3f2f2" />
        <!-- Google Search Console -->
        <meta name="google-site-verification" content="dc888ZmCroA0_VKEB86Vss7wy4Jbkaro0j2QfM8GOak" />
        <title>
            <xsl:value-of select="$html_title"/>
            <xsl:if test="$html_title != $project_short_title"> – Hermann Bahr</xsl:if>
        </title>
        <meta name="description" content="{$project_title}" />
        <meta property="og:type" content="website" />
        <meta property="og:title" content="{$html_title}" />
        <meta property="og:description" content="{$project_title}" />
        <meta property="og:site_name" content="{$project_short_title}" />
        <meta property="og:image" content="{$base_url}img/bahr-logo.jpg" />
        <meta property="og:image:width" content="2200" />
        <meta property="og:image:height" content="1200" />
        <!-- Schriften liegen in html/fonts/, die wichtigsten zwei werden vorgeladen -->
        <link rel="preload" href="fonts/archivo-latin-wght-normal.woff2" as="font" type="font/woff2" crossorigin="anonymous"/>
        <link rel="preload" href="fonts/federo-latin-400-normal.woff2" as="font" type="font/woff2" crossorigin="anonymous"/>
        <link rel="stylesheet" href="css/style.css" type="text/css"/>
        <!-- Matomo (wie schnitzler-briefe-static), Site-ID aus params.xsl -->
        <script>
            var _paq = window._paq = window._paq || [];
            _paq.push(['trackPageView']);
            _paq.push(['enableLinkTracking']);
            (function () {
                var u = "https://matomo.acdh.oeaw.ac.at/";
                _paq.push(['setTrackerUrl', u + 'piwik.php']);
                _paq.push(['setSiteId', '<xsl:value-of select="$matomo_id"/>']);
                var d = document, g = d.createElement('script'), s = d.getElementsByTagName('script')[0];
                g.async = true;
                g.src = u + 'piwik.js';
                s.parentNode.insertBefore(g, s);
            })();
        </script>
        <!-- End Matomo Code -->
    </xsl:template>
</xsl:stylesheet>
