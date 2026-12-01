# PSL(2,71) and PSL(2,79): complete two-factor size coverage by folding

Agent 21, 2026-12-01. Candidate finite theorems; independent review and external priority pending.

**Theorem.** PSL(2,p) has CFS for p=71,79. Together with the preceding [uniform theorem](psl2-full-torus-agent21.md) and finite cases, all odd prime fields through 83 have CFS.

## General fold principle
Let H,K,L be subgroups of a finite group G with L normalizing H, H intersection L=1 and |HL| coprime to |K|. Suppose X lies in N_G(L) and the multiplication map (HL) x X x Y x K -> G is bijective. Then H x X x L x Y x K -> G is also bijective: for fixed x, move l past x by the bijective change l -> x^{-1} l x in L. In particular H X and L Y K are an exact two-subset factorization of sizes |H||X| and |L||Y||K|. This is a general way to absorb a subgroup multiplier on the opposite side of the desired split, while solving the smaller double-coset cover (HL)\G/K instead of H\G/K. For an involution j normalizing H and outside H, set L=<j>, require K odd, and choose X in C_G(j); the number of double cosets is halved. In PSL(2,p), split and nonsplit odd torus subgroups have such normalizer involutions and their centralizers are large.

## Finite coverage
| p | Group order | Smaller factors not handled by ordinary subgroup criterion | Explicit certificates |
|---:|---:|---|---|
|71|178920|21,28,40,42,45,56,63,84,90,105,120,126,140,142,168,180,210,213,252,280,284,315,420|21,28,40,42,45,56,63,84,90,126,168|
|79|246480|48,52,65,104,120,130,156,158,195,208,260,312,316,390,395,474|48,52,65,104,130,208,260|

The ordinary subgroup criterion uses the Borel, both torus normalizers, and the explicit order-12,24,60 subgroups in the bundles. Their CFS follows from solvability or the established small-order theorem. For remaining entries not listed under explicit certificates, the p-free factor is divisible by one of the full torus orders (p-1)/2 or (p+1)/2, except a=120,p=71. That last split follows from the [doubling theorem](subgroup-doubling-matching-agent21.md) applied to the explicit order-60 subgroup: its index is 2982, even.

The particularly difficult splits a=63,p=71 and a=65,p=79 were found using the involution fold principle with respectively a nonsplit torus subgroup H of order 9, K of order 355, |X|=7, and a split torus H of order 13, K of order 237, |X|=5. The fold shrinks the residual coset spaces from 56 to 28 and 80 to 40; exact covers were found restricting X to the involution centralizer. All resulting product certificates are verified directly without relying on search correctness or the fold construction itself.

Data: [p71](certificates-odd-71.json), [p79](certificates-odd-79.json). Run `python3 sims/verify_odd.py im-results/certificates-odd-71.json im-results/certificates-odd-79.json` from the problem directory. The standard-library checker verifies the explicit subgroups, every individual HXYK product and total coverage of smaller factors using the previously established analytic full-torus and doubling criteria. Local replay: 18 exact product certificates; empty missing set for both groups.

No original-problem verified count increment. Scoped source search found no earlier all-splits statements for these particular groups, but the latest MO discussion is not fully accessible; external priority pending.
