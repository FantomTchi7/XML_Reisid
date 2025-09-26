<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl"
>
    <xsl:output method="xml" indent="yes"/>

	<xsl:template match="/">

		<h2>Filtreeritud ja sorteeritud lennureisid</h2>

		<xsl:for-each select="/Reisid/Reis/Reisid/Reis[Andmed/Transpordi_liik='plane']">
			<xsl:sort select="Andmed/Reisijate_arv" data-type="number" order="descending"/>

			<h1>
				<xsl:value-of select="Lennujaamad/Sõidukoha_lennujaam"/>
			</h1>

			<ul class="reis-info">
				<li>
					<strong>Reisi ID: </strong>
					<xsl:value-of select="reis_id"/>
				</li>
				<li>
					<strong>Väljumine: </strong>
					<xsl:value-of select="Lennujaamad/Väljumis_lennujaam"/>
				</li>
				<li>
					<strong>Transpordi liik: </strong>
					<xsl:value-of select="Andmed/Transpordi_liik"/>
				</li>
				<li>
					<strong>Kaugus: </strong> <xsl:value-of select="Andmed/Kaugus_km"/> km
				</li>
				<li>
					<strong>Kestus: </strong> <xsl:value-of select="Andmed/Kestus_tunnid"/> tundi
				</li>
				<li>
					<strong>Reisijate arv (Hinnang): </strong>
					<xsl:value-of select="Andmed/Reisijate_arv"/>
				</li>
				<li>
					<strong>Lennufirma: </strong>
					<xsl:value-of select="Andmed/Lennufirma_nimi"/>
				</li>
				<li>
					<strong>Piletihind: </strong>
					<xsl:choose>
						<xsl:when test="Andmed/Piletihind > 500">
							<span class="eriline-hind">
								<xsl:value-of select="Andmed/Piletihind"/> € (Kõrge hind!)
							</span>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="Andmed/Piletihind"/> €
						</xsl:otherwise>
					</xsl:choose>
				</li>
				<li>
					<strong>Reisi kogumaksumus: </strong>
					<b>
						<xsl:value-of select="Andmed/Piletihind + 150 + 50"/> €
					</b>
				</li>
			</ul>
		</xsl:for-each>

		<hr/>

		<h2>Kõik XML-i andmed tabelina</h2>
		<table>
			<thead>
				<tr>
					<th>Reisi ID</th>
					<th>Väljumise lennujaam</th>
					<th>Sihtkoha lennujaam</th>
					<th>Transpordi liik</th>
					<th>Kaugus (km)</th>
					<th>Kestus (tundi)</th>
					<th>Reisijate arv</th>
					<th>Lennufirma</th>
					<th>Piletihind</th>
				</tr>
			</thead>
			<tbody>
				<xsl:for-each select="/Reisid/Reis/Reisid/Reis">
					<tr>
						<td>
							<xsl:value-of select="reis_id"/>
						</td>
						<td>
							<xsl:value-of select="Lennujaamad/Väljumis_lennujaam"/>
						</td>
						<td>
							<xsl:value-of select="Lennujaamad/Sõidukoha_lennujaam"/>
						</td>
						<td>
							<xsl:value-of select="Andmed/Transpordi_liik"/>
						</td>
						<td>
							<xsl:value-of select="Andmed/Kaugus_km"/>
						</td>
						<td>
							<xsl:value-of select="Andmed/Kestus_tunnid"/>
						</td>
						<td>
							<xsl:value-of select="Andmed/Reisijate_arv"/>
						</td>
						<td>
							<xsl:value-of select="Andmed/Lennufirma_nimi"/>
						</td>
						<td>
							<xsl:value-of select="Andmed/Piletihind"/>
						</td>
					</tr>
				</xsl:for-each>
			</tbody>
		</table>
	</xsl:template>
</xsl:stylesheet>
