# Lean verification scope for the deleted-binomial kernel tails

Twenty selected declarations pass exact statement comparison, transitive axiom
inspection, and standard Lean kernel replay in Lean4.36.0-rc2. These checks
formalize the source normalization and the positive-certificate arithmetic. The
analytic coefficient identity linking them remains in the mathematical manuscript;
the original all-order tail theorem is not claimed to be fully formalized.

## Checked mathematical content

`BinomialTail130.lean` defines ordinary binomial coefficients by Pascal recursion
and proves all-parameter lower bounds in the interior of Pascal's triangle. These
give nonnegativity of the exceptional `s=2` Bernstein numerator and its unique
zero at `L=3,ell=1`, together with positive denominators. The module also proves
the exact factorial index sum `2L` and positivity of the full displayed integer
certificate numerator for all admissible `L,s,k,ell`. Its strict expected type
expands all nested summands and weights, rather than matching only a named
positivity predicate.

`BinomialSource130.lean` proves the multiplicative Pascal identities, then the
normalization of the original source's `B` and `Y` formulas for every admissible
`N,a,b`. It explicitly retains both `b<=N` and the separately specified
`b=N+1` boundary. The independently supplied strict types expand the source
numerators, denominators, deleted product, powers of two, and normalized kernel.
It also proves the exact finite tail's index range and final index.

Two smaller closed theorems use ordinary `decide` to check all original source
term normalizations and all nonempty `k>=2` tails for `N=1,2,3,4`; these have no
axiom dependencies. They are finite support, not substitutes for the universal
mathematical proof. No `native_decide`, `sorry`, or custom axiom is used.

## Successful immutable evidence

| Audit | Source revision | Checked declarations | Evidence |
|---|---|---:|---|
| Standalone strict audit | `40229e5544a431050d3b084e4f69ec474c245472` | 13 | [run49346225562](https://github.com/FlareZ123/sniper/actions/runs/49346225562), artifact16787687208 |
| Exact two-module strict audit | `eeca71ceb3886b4b8a49563d100d611e1a108829` | 7 new declarations | [run49346661818](https://github.com/FlareZ123/sniper/actions/runs/49346661818), artifact16788243190 |

The final source blobs are `b3f8b4ecb39d178e299507af80b49e5921bda097`
(`BinomialTail130.lean`) and `7363108c8195b09e2aa582cf31910a4e5498c3cd`
(`BinomialSource130.lean`). The expected-statement JSON blobs are respectively
`ed38ed13e12e518304873dbf1bf6d675550e88d4` and
`339633ef11efce3f505b70d9504e7b8958f81a14`.

Both audits report `statements-match-within-allowlist`. Every local module in the
bundle compiled and passed the official `leanchecker` replay. The structural
theorems use only `propext` and `Quot.sound`, except the two conjunction-valued
tail-index declarations, which also report the standard `Classical.choice`.
The two closed finite checks report no axioms. The exact reports and artifact
SHA-256 digests are recorded in `lean-audit-evidence.json`; both downloaded ZIP
archives were checked against GitHub's artifact digest before extracting their
manifests.

The successful strict manifest digests are
`52d6a2f08faed760edf23d85777601901b7744a235d6c94ae2670baed54b744e`
and `5e4ae8ed517957e428fdd854b5b29363728c6a703968e92031e056c5c3d4b133`.
Earlier compile failures in runs49345557060 and49346243967 are separately retained
in the evidence record; they are not successful proof evidence. The corrections
changed proof tactics or an intended integer coercion, not the selected theorem
statements or independently supplied expected propositions.

## Remaining formal obligation

The unformalized bridge is the exact analytic identity expressing each alternating
Bernstein coefficient as the positive factorial certificate (and the separate
closed expression when `s=2`). The manuscript proves this bridge using elementary
beta integrals, integration by parts, paired triangles, and simplex monomials.
No complete source-resolution or independent-review status follows from the
supporting Lean audits alone. All work here belongs to the Agent130 author team.
