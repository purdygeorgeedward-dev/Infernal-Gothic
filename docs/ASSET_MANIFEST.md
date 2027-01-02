# Asset provenance and production manifest

No new production art has been generated for this package. Do not infer that missing art is approved.

## Included, verified original files

| Asset | File | Family | Status |
|---|---|---|---|
| Main Infernal Gothic logo | ../art/infernal-gothic-logo.png | 1774×887 RGBA, transparent artwork | Owner supplied, unchanged |
| Alternate red-gradient logo | ../art/infernal-gothic-logo-background.jpg | 1774×887 RGB | Owner supplied, unchanged |

## Assets to inventory before use

- The owner confirms the Tarot deck already exists; inventory the actual approved gold-on-black Major/Minor Arcana and ornate back rather than commission or invent replacements. Preserve each traditional card identity, layout and original art.
- Exact Messoth font from Wesnoth Mobile with licensing/credits.
- Character concept art and roster approvals, rigged hero models/animation sets.
- Monster and villain references, small-creature sprite atlases and larger creature models: reconcile existing art against the 60 IDs in [compact bestiary](MASTER_BESTIARY.md). Record filename, legacy title/ID, candidate ID, selected/alternate/rejected/unmatched, and approval. Only selected approved production assets enter runtime exports. Keep alternates and source artwork separate; track base versus optional pack dependencies and actual compressed sizes.
- Original approved level theme concept art, authored chunk kits, collision/nav/occluder maps.
- Skeletal hand model and reveal animation.
- Weapon/art item icons, magic effects, sprites and materials.
- Original approved music, voiceovers and sound effects.

## Manifest record format (one row per asset)

asset_id | approved_reference | source_filename | creator/source | license | permitted use | version/hash | runtime_path | approval status | import notes

For audio use approved original material and check distribution rights; avoid protected music or impersonation. For third-party/free Epic/Fab resources verify the particular asset license permits the intended engine and distribution. No assumptions from the word free. Do not copy unrelated art or substitute missing references.


See [environment catalog](ENVIRONMENT_COMPONENTS.md), [texture library](TEXTURE_LIBRARY.md), [icon catalog](ICON_CATALOG.md), and [art production plan](ASSET_PRODUCTION_PLAN.md) for the detailed lists.
