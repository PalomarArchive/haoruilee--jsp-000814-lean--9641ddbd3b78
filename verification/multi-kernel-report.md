# Independent Multi-Kernel Verification Report — JSP-000814

## Summary

At immutable Proof Commit A **`07fe69184e578dd34708b0a401f968349eb13534`** (`https://github.com/haoruilee/jsp-000814-lean`, release [`v1.0.0-proof`](https://github.com/haoruilee/jsp-000814-lean/releases/tag/v1.0.0-proof)), the exported transitive proof cone for `JSP000814.Main` was independently typechecked and accepted by **three distinct Lean 4 kernels** under the three standard Lean axioms `["propext", "Classical.choice", "Quot.sound"]` only:

1. **Lean 4 kernel (`leanprover/lean4:v4.36.0`)**: clean-source build + `lake env lean --trust=0 -DwarningAsError=true` + `lake exe axioms` + `skills/lean-verify/scripts/audit.py` (`exit 0`, `standard_axioms_only`).
2. **`con-ron --verified`** (independent formally verified Rust kernel bundled with Lean `v4.36.0` and used as Palomar Registry's mandatory second kernel): **`con-ron: accepted 79643 declarations (--verified)`** (`exit 0`, `31.1s`).
3. **`nanoda_bin 0.4.17`** (independent Rust kernel with `unpermitted_axiom_hard_error: true`, `permitted_axioms: ["propext", "Classical.choice", "Quot.sound"]`): **`Checked 82270 declarations with no typechecker errors, 1 pretty printer errors: [`** (`exit 0`, `47.6s`).

*(Note: this report is committed on `main` after Proof Commit A `07fe69184e578dd34708b0a401f968349eb13534`; zero proof, manifest, or build files have changed since `07fe69184e578dd34708b0a401f968349eb13534`.)*

## Audited Target Declarations

- `Erdos981.erdos_981.variants.first_time`
- `Erdos981.erdos_981`
- `JSP000814.erdos_981_first_time`
- `JSP000814.erdos_981`

## Export Provenance & Reproduction Commands

- **Proof Commit A**: `07fe69184e578dd34708b0a401f968349eb13534`
- **Export command**: `lake env leanexport JSP000814.Main -- Erdos981.erdos_981.variants.first_time Erdos981.erdos_981 JSP000814.erdos_981_first_time JSP000814.erdos_981 > /tmp/JSP-000814.ndjson`
- **Export size**: `646.5 MiB`
- **Export SHA-256**: `1c2eaac13dd64469ca04e1fb0ede26a912db949ecc469c2be28ec10a1a9964b9`
- **Verification date**: `2026-12-18` (UTC)

### `con-ron --verified`
```bash
con-ron --verified --jobs=8 /tmp/JSP-000814.ndjson
```
Output (`exit 0`, `31.1s`):
```text
con-ron: accepted 79643 declarations (--verified)

con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file)
```

### `nanoda_bin 0.4.17`
```bash
nanoda_bin nanoda_config.json
```
(`permitted_axioms: ["propext", "Classical.choice", "Quot.sound"]`, `unpermitted_axiom_hard_error: true`, `nat_extension: true`, `string_extension: true`)

Output (`exit 0`, `47.6s`):
```text
Checked 82270 declarations with no typechecker errors, 1 pretty printer errors: [
    "Unable to print axioms",
]
```
