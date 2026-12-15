{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License version 3.0
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License version 3.0
 *}
<div class="panel">
	<div class="panel-heading"><i class="icon-link"></i> {l s='Webhook for updating contacts' mod='ecomailemailmarketing'}</div>
	<div class="alert alert-warning">
		{l s='After updating the module, paste the new URL into Ecomail, otherwise unsubscribes from Ecomail will not be synced to your shop.' mod='ecomailemailmarketing'}
	</div>
	<p>{l s='Paste this URL into Ecomail (List settings → Webhook).' mod='ecomailemailmarketing'}</p>
	<div class="input-group">
		<input type="text" class="form-control" id="ecomail_webhook_url" value="{$webhook_url|escape:'html':'UTF-8'}" readonly>
		<span class="input-group-btn">
			<button type="button" class="btn btn-default" id="ecomail_webhook_copy">{l s='Copy' mod='ecomailemailmarketing'}</button>
		</span>
	</div>
	<form method="post" action="{$regenerate_action|escape:'html':'UTF-8'}" style="margin-top:12px;" onsubmit="return confirm('{l s='The current URL will stop working immediately. Regenerate the token?' mod='ecomailemailmarketing' js=1}');">
		<button type="submit" name="submitRegenerateWebhookToken" class="btn btn-default">{l s='Regenerate token' mod='ecomailemailmarketing'}</button>
	</form>
</div>

<script>
  document.getElementById('ecomail_webhook_copy').addEventListener('click', function () {
    var input = document.getElementById('ecomail_webhook_url');
    input.select();
    if (navigator.clipboard) {
      navigator.clipboard.writeText(input.value);
    } else {
      document.execCommand('copy');
    }
  });
</script>
