# PlaceWell customer-centric storefront handoff

Date: December 7, 2026
Audience: Copilot agent working in the existing PlaceWell Shopify project
Status: Audit and proposed copy. Creation of this handoff is authorized; do not interpret it as approval to publish every proposal.

## Objective

Help a first-time visitor recognize a familiar problem, understand how PlaceWell helps, choose suitable labels, and order confidently. Preserve the existing system and approved assets. Understand the current theme, product configuration, and label-generation flow before editing.

The central audit finding: PlaceWell solves real problems, but the storefront asks visitors to understand “Smart Labels” before making the practical benefit concrete. Improve the explanation and shopping journey before adding features.

## Product context and boundaries

| Area | Authoritative context |
| --- | --- |
| Product/business model | Personalized printed spice and storage labels sold through Shopify, plus a free companion app without a subscription. |
| App architecture | Local-first; no required account. Optional digital records include useful item details. Do not introduce mandatory accounts, cloud synchronization, or a new architecture. Backend implementation was not inspected in this audit. |
| QR design | Current individual labels have no QR codes. One order-level QR imports the order's labels into the app. Do not imply scanning an individual jar/bin label to retrieve a record. |
| Compatibility | Printed URLs and already-issued physical labels are long-lived compatibility contracts. Do not change their behavior or routing as part of storefront work. |
| Physical formats | Round 1.5-inch; tall 1.25 × 2.125-inch; square 1.75 × 1.75-inch; storage 4 × 5-inch. Preserve exact dimensions, approved artwork, borders, and aspect ratios. |
| Fonts/assets | Use current approved PDFs and implemented font options. Josefin Sans was previously approved for square artwork, but current products expose additional selectable styles; inspect the current source rather than forcing one old font across all options. Do not invent label names or regenerate approved photographs casually. |
| Release state | Storefront publicly accessible during audit. User reported submitting new iOS and Android app versions December 6, 2026, with device testing/release still to follow. Current approval and release status requires App Store Connect/Play Console checks. |
| Excluded work | No app release, QR migration, pricing change, discount change, new product, checkout replacement, or production deployment implied by this handoff. |

## Evidence and limitations

Public pages inspected on December 7, 2026:

- https://shopplacewell.com/
- https://shopplacewell.com/products/1-5-round-labels
- https://shopplacewell.com/products/storage-labels-boxes-totes
- https://shopplacewell.com/pages/how-it-works
- https://shopplacewell.com/pages/faq

Browser observations establish visible copy and controls, not successful fulfillment or app behavior. No physical-device, printer, app-store, completed checkout, analytics, or production-code validation occurred. Mobile usability remains to be tested. Initial missing homepage images loaded on a later visit; do not report a confirmed persistent image failure.

### Existing visible behavior to retain

- Homepage carousel with label formats and storage scenarios.
- Product font/color options, predefined/custom names, preview controls, clear price/count, and printable actual-size template.
- Round page displayed $10.53 per sheet, 30 labels.
- Storage page displayed $10.53 per pack, 12 labels; Kids Room, Garage, Basement, and Custom choices.
- How It Works and FAQ explain optional app use, order-level QR, and no required account.
- FAQ states typical same-business-day preparation/shipping. This is published wording, not verified operational performance.

### Hypotheses, not established customer facts

- Visitors may find “Smart Labels” ambiguous or expect individual QR scanning.
- Storage may demonstrate the app's value more naturally than spices.
- Fewer early decisions and clearer reassurance may improve purchase completion.
- No evidence yet establishes the strongest customer segment or conversion lift from the proposed copy.

## Prioritized feedback

| Priority | Observed issue | Customer consequence | Proposed action |
| --- | --- | --- | --- |
| P0 | Round copy says “Each label connects to your PlaceWell digital record.” | Could imply per-label scanning and conflict with the documented QR design. | Replace with accurate optional order-import explanation; search related copy for the same ambiguity. |
| P1 | Homepage leads with “Organize Your Home, Smarter” and “Smart Labels.” | Broad aspiration; visitor must infer the practical benefit. | Lead with a concrete outcome and explain printed labels immediately. |
| P1 | Opening choices emphasize Round/Tall/Square alongside storage scenarios. | Visitor must choose a format before understanding fit and use. | Add stable Spice Labels and Storage Labels paths; retain carousel as inspiration. |
| P1 | App benefits are largely abstract tracking/remembering statements. | Benefits can sound like extra data-entry work. | Demonstrate one realistic saved-contents/location example, explicitly showing user entry. |
| P1 | Purchase reassurance is distributed across template links and accordions/FAQ. | Customer must hunt for fit, contents, care, and shipping answers. | Surface a short, accurate reassurance block near purchase controls. |
| P2 | Product setup spans multiple stages. | May feel like work before value is clear. | Preserve functionality; make the ready-made route obvious, then evaluate progressive disclosure after observation. |
| P2 | Homepage promises “Less Food Waste” and “A More Sustainable You.” | Broad outcomes depend on customer habits and lack demonstrated support here. | Prefer specific, demonstrable benefits unless evidence supports stronger claims. |
| P2 | Overlapping desktop carousel cards clipped some captions in the observed view. | Labels and navigation become harder to read. | Check responsive layout and prevent clipped essential text; keep primary shopping paths outside moving cards. |

## Proposed copy for review

These are drafts, not approved published text. Adapt to the existing components without changing product behavior.

### Homepage introduction

**Find what you need. Know where it belongs.**

Give your spice jars and storage bins clear, personalized labels. Keep extra details in the free PlaceWell app whenever you need them.

Primary buttons: **Shop Spice Labels** / **Shop Storage Labels**

Reassurance: **Printed labels delivered to you. Optional app. No account or subscription required.**

Use actual existing destinations. Do not invent collection URLs; inspect current navigation and choose the appropriate existing page or propose any new destination for review.

### Spice shopping section

**Find the right spice at a glance.**

Make your jars easier to identify with coordinated, readable labels. Choose a ready-made set or enter your own names, then select your shape, font, and color.

Button: **Choose My Spice Labels**

Help visitors compare lid/drawer and front-of-jar placement using accurate photos and dimensions. Do not imply that every shape fits every jar.

### Storage shopping section

**Remember what you packed—and where you put it.**

Give boxes and bins clear names. Use the optional app to record their contents and locations, so you can search your saved details before opening another bin.

Button: **Choose My Storage Labels**

### App demonstration section

**A label for the outside. A little help remembering the inside.**

Your “Winter Clothes” label tells you which bin to reach for. In PlaceWell, you can also record that it holds gloves and scarves and is stored in the garage.

Later, search your saved records for “gloves” to find the location you entered.

Add the details that help you. Use your labels on their own whenever that’s all you need.

Button: **See How It Works**

Reassurance: **Free app. No account or subscription required.**

Before showing this exact example, verify that the relevant released app supports searching the contents field as described. If not, adjust the example to verified behavior and flag the discrepancy. Do not invent automatic content detection, location detection, reminders, sharing, or backup.

### Round spice product introduction

**Personalized Round Spice Jar Labels — 1.5″**

**$10.53 per sheet · 30 labels**

Find the right spice at a glance and give your jars a coordinated look. Choose our predefined set or create up to 30 names per sheet, then select your font and color.

Receive printed labels ready to apply to clean, dry, smooth containers.

**Want to save extra details?** Import your labels into the free PlaceWell app using the QR included with your order. Add locations, best-by dates, photos, and notes whenever useful.

Fit prompt beside existing template: **Will these fit your jars? Print our actual-size template and try it on your container before ordering.**

Apply the same structure to tall and square products only after checking their current exact sizes, counts, pricing, and naming limits. Use existing product data rather than hardcoding these values in multiple places.

### Storage product introduction

**Personalized Storage Labels — 4″ × 5″**

**$10.53 per pack · 12 labels**

Know which bin to reach for with large, readable labels for boxes, bins, and totes. Start with Kids Room, Garage, or Basement—or enter your own names.

**Need to remember what’s inside?** Use the free PlaceWell app to save contents, photos, and storage locations. Search those saved details when you need something later.

Your printed labels work independently. App use is optional.

### Ordering explanation

**Choose. Personalize. Preview.**

1. Choose labels that fit your jars or bins.
2. Select your names, font, and color.
3. Preview your labels before adding them to your cart.

We print and ship your selections. Apply your labels when they arrive.

Want to use the app? Scan the single QR included with your order to import your labels. Individual labels do not have QR codes.

### Reassurance beside Add to Cart

- Printed labels only; jars and bins are not included. Confirm this against the actual offer before publishing.
- Exact size and label count from the current product.
- Water-resistant material, with current care instructions. Do not expand this to dishwasher-safe, waterproof, residue-free, or removable without evidence.
- Verified shipping charge or free-shipping threshold.
- Preparation estimate and delivery estimate stated separately.

User context previously indicated free shipping above $20, but the current rule, geography, and strict threshold must be checked before publication. Do not change shipping settings as part of this task.

## Implementation workflow

1. Read repository AGENTS.md and inspect existing theme sections, templates, product data, links, and preview/cart behavior. Locate the actual source of each copy string; avoid duplicate overrides.
2. Report any conflict between the repository, current live storefront, and this dated handoff. Ask one focused question at a time when a decision is needed.
3. Present a concrete file/component-level plan for approval. Start with copy, QR accuracy, stable shopping paths, and reassurance. Keep form restructuring separate unless approved.
4. After approval, implement in the normal development/preview workflow. Preserve existing approved imagery, design language, label algorithm, pricing, customization, and app contracts.
5. Review the rendered desktop/mobile preview and relevant purchase interactions. Provide a reviewable diff, preview evidence, and unresolved verification items.
6. Obtain approval before production publication unless explicitly authorized in that session. Do not imply this handoff authorizes deployment.

Never request, reproduce, or invent credentials, signing keys, HMAC values, tokens, service-account files, customer data, or financial data.

## Acceptance checks

- [ ] Above the fold, a visitor can identify that PlaceWell sells printed labels and see separate spice/storage shopping paths.
- [ ] Essential navigation does not depend on carousel timing; captions are readable at desktop and mobile widths.
- [ ] No wording implies individual current labels have QR codes or can be scanned to open records.
- [ ] Optional app, no required account, and no subscription remain clear and accurate.
- [ ] Customer-entered information is distinguished from any automated behavior.
- [ ] Existing product sizes, label counts, prices, and custom-name limits remain correct.
- [ ] Template download remains accessible with 100%/Actual Size and calibration guidance.
- [ ] Font/color selection, predefined/custom names, quantity, preview, and cart configuration retain their current working behavior.
- [ ] Shipping, included items, and material claims match verified policies and actual fulfillment.
- [ ] Keyboard navigation, focus visibility, heading structure, readable contrast, and touch targets are checked for changed components.
- [ ] No app, printed URL, legacy-label compatibility, or release behavior changes are introduced.
- [ ] Report exactly what was tested in preview and what still requires owner/device/production confirmation.

## Follow-up customer experiment — separate from implementation

Ask five prospective customers to view the page without coaching. Ask what is sold, what problem it would solve for them, whether the app is required, and which product they would choose. Observe fit questions and hesitation during selection. Use anonymized observations; do not collect or expose customer data in implementation artifacts.

Use the findings to decide whether storage deserves stronger emphasis and whether form simplification is needed. Improved messaging is a hypothesis; do not claim a conversion increase without evidence. Insurance inventory, new app features, automated tracking, and broader product ideas remain future work outside this handoff.
