# Project memory

## Product intent & audience

- E-commerce/T-shirt store site; customers browse products and can order via WhatsApp (wa.me) checkout messages.
- Homepage includes a "Customize your own" section where customers pick T-shirt colour and size, upload their own design image(s), and send a custom order via WhatsApp.
- Customers are anonymous (no sign-in); flow must work for guest visitors.

## Brand personality & voice

- Not yet specified; conversational, customer-facing tone observed in UI copy (e.g., "Send custom order on WhatsApp").

## Visual design & UX direction

- Upload field supports image files; messages built for WhatsApp include item type, colour, size, and clickable public image URLs.
- Uploaded filenames use unique timestamped naming to avoid collisions.

## Decisions, constraints & rationale

- Custom-order design uploads go to the `custom-orders` folder inside the Supabase `product-images` bucket (migrated away from a generic `customer-uploads` folder per user request).
- `product-images` bucket did not previously exist; created as public, images-only, 8 MB limit, with policies: public read (so WhatsApp links open) and anonymous upload restricted to the `custom-orders` folder.
- Order message composition: includes garment type, selected colour, size, and clickable link per uploaded image.
- Anonymous uploads accepted as inherent to a public order form; timestamped names mitigate overwrite risk.

## Open questions & assumptions

- "Customize by Own" and "Customize your own" assumed to be the same section.
- No auth-based rate limiting on uploads; open upload policy may need abuse mitigation later.
- Exact WhatsApp message format/formatting not yet user-confirmed beyond including colour, size, and image link.