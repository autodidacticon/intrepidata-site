# Intrepidata website

This repository serves the static files in `dist/`; no build step is required.

Preview the site locally:

```sh
python3 -m http.server 8080 --directory dist
```

The homepage links to `/privacy-policy/`, served from
`dist/privacy-policy/index.html`. The policy is accessible without signing in
and describes Intrepidata's own identity checks through Sumsub. It identifies
the business as MAR Consulting LLC DBA Intrepidata.io and uses
`info@intrepidata.io` as the privacy contact. Retention is described by purpose
and legal requirements; the page does not invent a fixed period for
verification records.

## Using the policy with Sumsub

After the site is deployed, use `https://intrepidata.io/privacy-policy/` as the
public policy URL. In each relevant Sumsub WebSDK verification level, go to
**Advanced settings → Custom consent for data processing** and add this URL.
Keep Sumsub's required processing notice and applicable biometric consent in
the verification flow. The policy links to the current Sumsub documents.

This repository contains no applicant submission code or consent storage.
Publishing the page does not collect or record consent. The application or
hosted verification flow must show the relevant disclosures and collect any
required acceptance before transferring personal data to Sumsub, including an
email address sent when creating an applicant. Required acceptance records
include the time and applicant identifier or IP address. Collect any consent
needed for Intrepidata's own processing as well as the Sumsub acknowledgments.

For API-based acceptance, send the acceptance record through Sumsub's accepted
agreements API. Recording those agreements through the API skips the later SDK
consent screen, including custom consent, so any Intrepidata-specific acceptance
must be collected and stored in the application itself.

When configuring checks, match the notice to the selected verification steps,
actual retention/deletion settings, and applicant jurisdictions. In particular,
biometric retention can differ from retention of a verification result.

References:

- [Sumsub disclosure and consent requirements](https://docs.sumsub.com/docs/applicant-privacy-disclosures-and-consent-requirements)
- [Sumsub consent screen configuration](https://docs.sumsub.com/docs/consent-screen)
- [Sumsub processing notice](https://sumsub.com/notification-to-processing-of-personal-data/)
- [Sumsub biometric consent for U.S. residents](https://sumsub.com/privacy-user-acknowledgement-and-consent/)
