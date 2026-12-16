# UPI Transaction Routing — Scene Design Brief

## Script and source
- Episode: Digital Payments
- Scene: 04
- Duration: 8 seconds
- Primary style: Cinematic Technology Documentary
- Supporting style: Minimal Dark Interface
- Hindi narration: "UPI भुगतान केवल पैसे का आदान-प्रदान नहीं है; भुगतान अनुरोध, बैंक सत्यापन और प्रतिक्रिया एक संगठित नेटवर्क से गुजरते हैं।"
- English terms: UPI, NPCI, Payer, Payee, Payer Bank, Payee Bank

## Communication
- Viewer takeaway: A UPI payment is a coordinated exchange of a payment instruction, participant responses and confirmation—not an unexplained transfer.
- Exact facts:
  - Payer initiates through a UPI application.
  - Payer and payee participate through their respective banks/payment participants.
  - NPCI operates the UPI central payment switch described in the official NPCI product role.
  - Final confirmation is presented to both sides.
- Unknown/omitted:
  - No exact transaction amount
  - No settlement timing
  - No unverified internal processing details

## Static visual
- Visual form: Five-node process flow
- Primary element: Payer request moving toward NPCI
- First focal point: Payer Application
- Reading direction: left-to-right
- Secondary information: Payer Bank, NPCI, Payee Bank, Payee
- Forbidden: fake metrics, fake latency, fabricated status codes

## Layout
- 1920×1080 master
- 96px horizontal safe margin
- 12-column logical grid
- Strong left-to-right process rail
- Navy background, cyan primary, amber active request, green response/complete

## Motion
- Establish stable nodes
- Reveal request route 0.0–3.2 s
- Reveal participant responses 3.2–6.2 s
- Hold confirmation 6.2–8.0 s
- Exit cleanly toward next scene

## Approval
- Still frame: designed as SVG in `index.html`
- Accuracy check: simplified role map only
- Static approval: Pending visual preview
- Open issues: Exact service-provider roles should be verified before episode-specific production
