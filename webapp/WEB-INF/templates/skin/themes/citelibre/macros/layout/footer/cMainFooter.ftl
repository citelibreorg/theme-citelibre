<#--
Macro: cMainFooter

Description: Generates the main site footer with navigation links, social media icons, and copyright information.

Parameters:
- title (string, required): Name of the digital service displayed in the footer. Default: mainSite.
- nested_pos (string, required): Position of nested content relative to the footer menu: 'before' or 'after'. Default: 'after'.
- params (map, optional): additional HTML attributes as name/value pairs, e.g. {'aria-label': label}. Default: {}.

Showcase:
- desc: "Pied de page principal - @cMainFooter"
- guide: navigation
- newFeature: false

Snippet:

    Basic usage:

    <@cMainFooter title='My City Portal' />

    Footer with additional links before the default menu:

    <@cMainFooter title='City Services' nested_pos='before'>
        <li class="list-inline-item"><a href="/faq">FAQ</a></li>
    </@cMainFooter>

-->
<#macro cMainFooter title=mainSite nested_pos='after'  params={} deprecated...>
<@deprecatedWarning args=deprecated />
<#local logoAltDS=dskey('portal.theme.site_property.layout.footer.logoFooter.alt')! />
<#if logoAltDS?has_content && !logoAltDS?starts_with('DS')><#local logoAlt=logoAltDS /><#else><#local logoAlt=mainSite /></#if>
<#if !dskey('portal.theme.site_property.layout.footer.logoFooterUrl')?starts_with('DS') && dskey('portal.theme.site_property.layout.footer.logoFooterUrl') != ''><#local logoUrl = dskey('portal.theme.site_property.layout.footer.logoFooterUrl')><#else><#local logoUrl = urlMainSite></#if>
<#if !dskey('portal.theme.site_property.menu.sidebarMenu.checkbox')?starts_with('DS') && dskey('portal.theme.site_property.menu.sidebarMenu.checkbox')?number == 1></div></div></#if>
<footer role="contentinfo"<@commonAttrs params=params />>
  <div class="container">
     <div class="foot__grid">
        <div>
          <a href="${safeUrl(logoUrl)}"><img alt="${logoAlt}" style="height:44px;margin-bottom:16px;filter:brightness(0) invert(1);" src="${logoFooter}" /></a>
          <p style="color:rgba(255,255,255,0.7);font-size:14px;line-height:1.6;max-width:320px;">Des services numériques open-source pensés avec et pour les collectivités. Propulsé par Lutèce.</p>
        </div>
        <div><h3 class="h4">Packs</h3><ul class="footer-menu list-unstyled" aria-label="#i18n{portal.theme.footerInfo}" ><li><a>Service'EZ</a></li><li><a>Rendez-vous</a></li><li><a>Ident'EZ</a></li><li><a>Contact'EZ</a></li></ul></div>
        <div><h3 class="h4">Ressources</h3><ul class="footer-menu list-unstyled" aria-label="#i18n{portal.theme.footerInfo}" ><li><a>Documentation</a></li><li><a>GitHub</a></li><li><a>Wiki Lutèce</a></li><li><a>Newsletter</a></li></ul></div>
        <div><h3 class="h4">Legal</h3><ul class="footer-menu list-unstyled" aria-label="#i18n{portal.theme.footerInfo}" ><@_footerMenu /></ul></div>
      </div>
      <div class="foot__legal"><div>© 2026 CiteLIbre · Sous licence EUPL v1.2</div><div>Propulsé par Lutèce · Ville de Paris</div></div>
    </div>
  </div>
  <#--
  <div class="container">
    <div class="row align-items-center border-bottom py-5">
      <div class="col-lg-8">
        <ul class="list-inline footer-menu text-center text-lg-start"  aria-label="#i18n{portal.theme.footerInfo}" >
            <#if nested_pos='before'><#nested></#if>
            <@_footerMenu />
            <#if nested_pos='after'>
                <#nested>
            </#if>  
        </ul>
      </div>
      <div class="col-lg-4">
        <ul class="list-inline social-icons text-lg-end text-center">
            <li class="list-inline-item">
                <a target="_blank" aria-label="#i18n{portal.theme.labelGoToSite} ${footerSocialTitleTw}" href="${footerSocialLinkTw}" class="hide-icon-target">        
                    <i class="ti ti-brand-x"></i>
                </a>
            </li>
            <li class="list-inline-item">
                <a target="_blank" href="#" aria-label="#i18n{portal.theme.labelGoToSite} ${footerSocialTitleGithub}" href="${footerSocialLinkGithub}" class="hide-icon-target">
                    <i class="ti ti-brand-github"></i>
                </a>
            </li>
        </ul>
      </div>
    </div>
    <div class="py-4 text-center">
      <small class="text-light">LUTECE - Copyright © 2025 Ville de Paris</small>
    </div>
  </div>
  -->
</footer>
</#macro>