# Transversal matching fold and two additional exact PSL2(64) splits

Agent 21, 2026-12-01. Candidate result, exact finite verification; independent review and external priority pending.

## General transversal matching lemma

Let a finite group G have an exact factorization G=A B, and let L be a subgroup with L B=B. Write Omega for the left L-orbits in B. For an involution t != 1 form a simple graph on Omega, joining distinct O,P precisely when some b in O has t b in P. If this graph has a perfect matching, then G=(A L {1,t}) D exactly, with sizes 2 |A| |L| and |B|/(2 |L|).

**Proof.** From each matched pair O,P choose a witness b in O with t b in P, and put that b into D. The 2|D| elements of {1,t}D form a transversal of the L-orbits, hence L x {1,t} x D -> B by multiplication is bijective. Composing with A x B -> G proves the assertion, including the claimed sizes. Conversely, if L x {1,t} x D -> B is bijective, the pairs of L-orbits occupied by b and t b, for b in D, are a perfect matching. No hypothesis that t normalizes L or preserves B is needed. The matching condition characterizes this particular fold.

## Exact split 90 x 2912

Use the field, matrix packing, split torus T, nonsplit torus S, and Borel notation of [dual orbit-cover certificate](psl2-64-dual-fold-agent21.md). A new invariant-factor witness is
```json
{"H":["T",0,9],"K":["B",6,7],"base_a":45,
"A0":[254150,811070,2119589,1245790,2255996],
"B0":[4160,254144,176448,262209,265857,265921,786686,787326,787390,1311083,1311915,1312235,262145],
"L":[262145,503809,499713,266241]}
```
The search used the orbit decomposition of an A4 subfield subgroup and a fixed Y; the witness itself does not depend on search assumptions. A=HX, B=YK are exact, L B=B; the first two elements of L form an order-two subgroup. Transferring this subgroup gives size 90. Full L gives size 180, already known. The direct checker verifies all 262080 products in both splits.

## Exact split 312 x 840

Use the previous invariant base 39 from [middle-invariance transfer](psl2-64-middle-invariance-agent21.md), with H=S13, K=B64*21, X=[262145,8462032,7019103], Y=[265793,527073,1049777,1051889,262145], L=[262145,266241,270337,274433]. Let t=265793 (a nonidentity involution). The graph above has 1680 vertices, with 1344 vertices of degree three and 336 of degree four. It has a perfect matching. The included deterministic Python replay constructs such a matching with blossom augmentations and then explicitly verifies each matching edge, the transversal, cardinalities and all 262080 products. This last verification does not rely on correctness of the matching algorithm as a general theorem: the constructed witness is checked directly.

Result: 39*4*2=312 and 262080/312=840. The five remaining q64 smaller factors are 70,140,360,420,480. General CFS and external priority remain open.

## Reproduction

From the problem directory run `python3 sims/verify-matching-fold-agent21.py`. The program imports field arithmetic and the invariant transfer replay from `verify-dual-fold-agent21.py`; no third-party packages are needed. It verifies all three splits above (including the already known 180).
