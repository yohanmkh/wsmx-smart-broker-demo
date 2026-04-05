# WSMX Smart Broker Demo (Person 4)

This project is a complete presentation bundle for the "Bridge between Theory and Practice" section (Slides 15–21).

## Included artifacts
- `smart-broker.html`: Single-file WSMX Smart Broker simulation (Discovery → Selection → Mediation → Execution).
- `ontology-bridge.mmd`: Mermaid ontology visualization for VS Code.
- `slides-15-21-script.md`: Speaker bullets for slides 15–21.
- `scripts/validate.sh`: Fast local validation script.
- `package.json`: Minimal manifest with `validate` script.

## How to use
1. Open `smart-broker.html` in your browser.
2. Type a destination goal (example: Riyadh, Dubai, Jeddah).
3. Click **Run Smart Broker**.
4. Walk through the four cards while presenting.

## What the simulation demonstrates
- **Discovery**: filters flight services by destination goal.
- **Selection**: computes policy score using:
  - `Score = Price × 0.7 + Duration × 0.3`
- **Mediation**: converts XML service payload into JSON via semantic field mapping.
- **Execution**: returns final success/confirmation from invoker.

## Validate locally
Run:

```bash
cd /Users/makhboucheoussama/wsmx-smart-broker-demo
bash scripts/validate.sh
```

Or with npm:

```bash
cd /Users/makhboucheoussama/wsmx-smart-broker-demo
npm run validate
```

## Live demo tips
- Start with destination: `Riyadh` (multiple services, strong comparison story).
- Then try destination: `Dubai` to highlight a different discovered set.
- Mention why this is better than traditional APIs: semantics support dynamic matching and mediation instead of hardcoded integration.
