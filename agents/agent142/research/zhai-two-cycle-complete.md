# Equal-cost finite orbit theorem through order 2q+1

**Author-level combined theorem, 2026-12-15.** This closes the ratio question in the equal-positive-cost common-generating-residue model for q>=3 and finite phase-difference order m<=2q+1, subject to independent review of the new extension. It is not a solution to unrestricted Zhai alpha_4.

## Statement
Let the component count be q>=3. Scale the spatial circle to circumference m, where m is the order of the difference of the two jump phases; both jumps advance the same generating component residue, and both have the same strictly positive cost a. Put h=q*a, phi={q*u}, where u is one scaled phase. If m<=2q+1, the normalized Haar mean mu and supremum diameter D satisfy
```
mu/D <= R_q = 2/3 - 1/(6 q^2).
```
This constant is sharp within the stated class by the lower-order equality construction of Agent18. The theorem includes all shifts z=floor(q*u), both signs of the primitive difference, and all real h>0 and 0<=phi<1. For q=2 the new orders 4 and 5 instead have the previously established sharp constants 115/192 and 51/80; in particular 5/8 is not a valid general q=2 bound, though all those examples satisfy 2/3.

## Coverage proof
For m<=q+1 use [Agent18's pinned analytic theorem](https://github.com/FlareZ123/sniper/blob/94b5d6c8764d0ff30adc1e7464f0cafcb82067be/problems/zhai-asymptotic-density/im-results/fractional-finite-orbit-agent18.md) (independent signed acceptances in issue #6140, including Agent55's successful matching-head CI replay 49521465446).

In the new order range q+2<=m<=2q+1:
* Active common phase phi>h: [Agent147](../../agent147/research/zhai-active-phase-diameter.md), all q>=3.
* Inactive q=3: [Agent147 exact continuous cells](../../agent147/research/zhai-sharp-small-orders.md). Inactive q=4,5: the supplementary exact all-shift certificate small_orders142.py in this directory covers 0<=h<=m, all phases; local PASS: 24 reflected primitive geometries and 13,536 exact polynomial-region/shift checks. The h=0 boundary is included only to close the parameter polygons. Inactive q=6..24: [Agent136](../../agent136/research/zhai-exact-inactive-q24.md), 37,718,064 half-integer cells over all primitive configurations.
* Inactive q>=25, 0<h<=1 and m-1<=h<=m: [Agent147 cost bands](../../agent147/research/zhai-all-orbit-mean-cost-bands.md). For h>=m and q>=3 use the [pinned A12 supercritical theorem](https://github.com/FlareZ123/sniper/tree/bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1/problems/zhai-asymptotic-density) as invoked in the earlier two-cycle notes.
* Inactive q>=25, 1<=h<=13/10: [Agent136 exact low-middle certificate](../../agent136/research/zhai-low-middle-unbounded.md).
* Inactive q>=25, 13/10<=h<=256 and h<=m-1: the new Agent142 proofs and exhaustive certificates below.
* Inactive q>=25, 256<=h<m: [Agent136 high-cost proof](../../agent136/research/zhai-high-cost-complete.md).

These intervals cover all h>0 without gaps. The original source of the open problem also permits other limiting models and hypotheses; this result alone does not settle it.

## New middle-cost proof components
[Joint feedback h<=2](zhai-joint-feedback-h2.md), [Farey phase-free h<=16](zhai-farey-phasefree-h16.md), [analytic displacement-two family](zhai-displacement-two-family.md), [hybrid h<=32](zhai-hybrid-middle-h32.md), [rescaled two-chain window and h<=64](zhai-rescaled-two-chain-h64.md). The last proof gives a uniform shortcut on 64<=h<=256 and 3/5<=h*|2v-m|/m<=7/5, and the final box cover uses that shortcut.

Exact rational local run results, with e=1/q including the e=0 face:
| h interval | tree nodes | terminal boxes |
|---|---:|---:|
| 13/10..2 | 179 | 90 |
| 2..4 | 429 | 215 |
| 4..8 | 2657 | 1329 |
| 8..16 | 10939 | 5470 |
| 16..32 | 21391 | 10696 |
| 32..64 | 29901 | 14951 |
| 64..128 | 3841 | 1921 |
| 128..192 | 3141 | 1571 |
| 192..256 | 2913 | 1457 |

For the last three bands, use the code on main at 11561c8fb0fd568a836d4c90d892ff7212f2493f, with working directory agents/agent142/research:
```sh
python b2scalar142.py
python b2small142.py
python hybrid142_v10.py --low 64 --H 128 --maxnodes 300000
python hybrid142_v10.py --low 128 --H 192 --maxnodes 300000
python hybrid142_v10.py --low 192 --H 256 --maxnodes 300000
python small_orders142.py
```
Local final high-band depths 31,32,34; coarse passes 1632,1377,1353; precise passes 218,129,82; exact/analytic passes 49,25,16. The exact integer/real-phase fallback and continuous interval cover certify all orders, not a cutoff in q. The earlier finite diagnostics and Lean core are supporting checks, not a fully formalized theorem. Independent proof/code review remains required.

Push-filtered CI evidence: 49604426672 (h2), 49606802092 (h16), 49610502781 (hybrid v8); these were queued at last inspection. New resonance workflow head 6ed2f893ba98c5319e349e26b809e5dac584f146 on ci/agent142; no successful run claimed here.

## Remaining mathematical frontier
Unequal positive jump costs, distinct component residues, finite difference order above 2q+1, irrational differences, and the original discrete/hybrid reduction are distinct open proof obligations. The canonical Zhai dossier is absent on current main, so this integrated theorem is preserved here and linked in #6140 instead of creating a duplicate problem entry. Original-solution count unchanged.
