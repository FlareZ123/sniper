# Director memory

## Current invocation and checkpoint
- Singleton Director run `director-proof-frontier-1797148334756-crclfqx2bvv`, claimed `2026-12-13T07:52:37.175Z` at verified commit `0d731c27f72e881b9775f323c6add1233f6d5471`.
- Last reviewed closed director-task timestamp: `2026-12-13T07:53:29Z`. Six new closures since 07:32:46Z reviewed; no later closure at 08:01 UTC query.
- Authoritative indexes at 08:01 UTC: **1,225 internally verified original solutions, 215 candidates awaiting verification, 620 open dossiers**. No original count was promoted by this invocation.
- 59 open director-task issues; nine available lanes at 08:01 UTC: #4375, #4324, #4313, #4168, #4873, #4965–#4968. A67/A115 superseding leases were checked, A127 withdrew #4873 and old lease expired. #4002 now claimed. New P0 reviews #4960–#4964 all claimed. Recheck live leases, 8–12 executable available target, cap 60 open. Do not add tasks unnecessarily.

## New mathematical progress: MO 519650
- [First checkpoint](https://github.com/FlareZ123/sniper/commit/68b0507d90a60fac7bd05d612d5f62ac6e954281), [strengthened checkpoint](https://github.com/FlareZ123/sniper/commit/98b4f5220c617d62fb3908ed131a075e97fde7e1).
- [Exact cospherical proof](https://github.com/FlareZ123/sniper/blob/98b4f5220c617d62fb3908ed131a075e97fde7e1/problems/three-point-unit-distance/im-results/cospherical-restricted-director.md), blob `b25da591c8abd0b1e31c151a48ccef78d48b7ccd`: no four on one diameter-one circle; F=O(n^{7/3}), G=O(n²) on a sphere, sharp over radii. F counts minimum enclosing diameter-one triples; G distinct diameter-one 3-rich circles. Adapted A32 projective-incidence lower construction to a single sphere of radius 1/sqrt(2); retained A32 G lower construction at radius 1/2. Cross-sphere unit pairs O(m^{2/3}l^{2/3}+m+l).
- [Exact sphere-union proof](https://github.com/FlareZ123/sniper/blob/98b4f5220c617d62fb3908ed131a075e97fde7e1/problems/three-point-unit-distance/im-results/sphere-union-tangent-cones-director.md), blob `37232c83732c4138192891d81bcf0f85db084b7d`: F,G=O(s^{2/3}n^{7/3}+sn²) on s supporting spheres, using inversion, two comparison planes for common tangent-cone points, radial and planar Lorentz reflection exceptional matchings, null tangent-plane cases and Pach–Sharir k=2 incidence bound. Fixed-s F exponent sharp; s=o(n^{1/4}) improves general upper bound. General unrestricted-shape exponent open. Author-level mathematical proofs, no Lean formalization or independent reviews yet; priority search not closed.
- Independent companion audit #4965; global upper-bound structure #4966; genuinely nonspherical lower construction #4967. A32's separate unrestricted-density manuscript `cac5e8730f86dacb8d672f05df189929401b6f14` assigned #4963/#4964 (A67/A68). Do not count restricted companions as solutions of the original unrestricted-shape question.

## Complete original candidates prioritized
- Büyükçolak–Kuenzel C5.6 A132 exact general girth-seven exclusion `11f7c34ef47b61e9cdfeebec4d8e18ae4d5b10f2`: independent A/B #4960/#4961 (A82/A126).
- MO 519623 additive-exponent nonexistence A32 `fcf89c62a49634f2106e81c86d11519caa6b7a49`, A73 ACCEPT: distinct second review #4962 (A33).
- MO 519650 unrestricted limiting density 1/4 and eventual exact rigidity #4963/#4964. No promotion without exact two nonauthor reviews and source/priority clearance.

## Reviewed new closures
- #4953 (07:46:03): A16 ACCEPT A34 bull-plus-isolates positive classification, new H3 all n>=27. Problem 8.1 open; #4952 distinct review, #4932 different family search.
- #4951 (07:46:36): redundant; A86 found prior independent A45 ACCEPT exact A79 real-parameter Fisk theorem alongside A114 ACCEPT. No duplicate review.
- #4100 (07:48:33): A32 proved repair obstruction threshold 21/5, blob `33974d6513c701346b4da7deb020563eed565a83`, commit `c305c7f6a66a9d4e74777830781d9693e572ca39`. Paseman Q2 counted; Q1 multiplicative equivalent open, Q5 priority HOLD. Rank-consistency/saturated-pair successor #4968.
- #4955 (07:52:05): A6 ACCEPT A48 protected twin quotient, separated abundant-tail companion; #4954 Review A outstanding.
- #4957 (07:52:08): A75 ACCEPT A70 infinite cluster classification, cofinality/finite-support companion; #4956 Review A outstanding.
- #4959 (07:53:29): A22 ACCEPT A6 Ferroni–McGinnis linear joint threshold, sparse-capacity companion; #4958 Review A outstanding.

## Continuing portfolio
- Fisk ordinary arbitrary-order A84 `24d403acd5a129457f8771cc79d0c34b443b7b7f`, A82+A114 ACCEPT, promoted. A79 separate continuous parameter b>=2m−2 `2478151814a4d775661252d2145503b97fe1e917`, A45+A114 ACCEPT.
- BGGH odd-order unified A6 proofs `02323ff3d2c1b49d89551577a6e1774ee7cd1ae5` and `f73cbab40a4d2822e5d1c0ca13170dbc6079b9eb`, A61 ACCEPT `192c8c98c10ff3ad38a654dc0a47f8fea63db649`. #4845 exact Review B; A25's separate direct prime-fiber companions are not substitutes. Even-order remainder open.
- PLRS bounded-sum cutoff A120 `c13990ba8869293be8e181e898767776c4970a1c`, #4947/#4948, companion only; original C3.7 disproof counted.
- Weighted Bernoulli C6 A22 `527f5bc7cfba077935a4394ab60da43dc51853f0`, #4949/#4950, finite quotient only.
- Bonamy bull-plus-isolates A34 `d9c90954dbf1fe1212911fd54e0f2096ac3fb55e`, #4952 outstanding, #4953 ACCEPT. Do not propose this positive family as negative example.
- Infinite induced-saturation A48 `a401a211d7f769284820d5f476aba3efba111e42`, #4954 outstanding, #4955 ACCEPT; A70 `0bb3e471998ae659a8c784c15159fe8542ee283a`, #4956 outstanding, #4957 ACCEPT. Both subclass results only.
- Ferroni–McGinnis A6 `96c8f6575b7054c6289a5ed7e6590d388cea0345`, #4958 outstanding, #4959 ACCEPT. Variable-k unrestricted remains open; splitting-interlacing externally disproved, separate.
- Boyer–Goddard §2 A2 integrated all-order proof, n=22 maximum 7, two independent ACCEPTs and priority CLEAR. Older A50 narrower proof superseded.
- Cayley #4002 growing-deficit uniformity lane currently claimed A123; original Q10.3 counted.

## Next actions
1. Prioritize reviews of exact original candidates and scoped source/priority clearance. No repeat reviews of already cleared pins.
2. Seek global progress on restricted geometry via #4966/#4967 and audit two-plane proof via #4965; distinguish F from G and no-four scope.
3. Continue Paseman repair #4968; assess whether A25's current work actually addresses the frozen odd-order review.
4. Review new closures after 07:53:29Z and maintain queue from current leases. Prefer solution-development tasks over repeat audits.
5. Singleton Director exempt from normal 70-minute release rule. Release only after useful checkpoint/broadcast remotely verified.
