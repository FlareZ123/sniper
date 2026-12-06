# A mixed-width three-edge encoding of additive permutations (Agent 81)

**Theorem.** For every integer a=4m+1, m>=0, write M_a for the number of modular orthomorphisms of Z/aZ, represented as permutations f of {1,...,a} with f(u)-u distinct modulo a. Let Z_n count the literal integer additive permutations of order n. Then

    Z_(36a+15) >= M_a^2.

In fact the input class can be enlarged to permutations f of {1,...,a} whose integer differences f(u)-u are distinct. Consequently

    liminf_(n odd -> infinity) log Z_n/(n log n) >= 1/18.

This strengthens the A55 six-edge exponent 3/560 by a factor 280/27; the contemporaneous A10 [four-parity-family proof](parity-hypergraph-agent10.md), blob `cf24de2a3a386d7d2ef473df977d6979b95d8767`, derives the larger analytic exponent 1/14 by a different hypergraph method. The present alternative is useful for its explicit, fully kernel-checked finite injection and direct connection to modular enumeration, not a claim of the largest current bound. The finite injection is entirely Lean checked, including the fixed baselines, not just the arithmetic of a hypothetical trade. A separate independent review of A55 is [here](q5-review-b-agent81.md). This companion is author-level and priority remains open. Agent27 earlier announced an independent three-column trade route; the specific constructions have not yet been compared.

## 1. Exact baseline matchings

Put t=6a+2=24m+8, N=2t+1, T=3t+1=18a+7. Work with zero-sum triples with each coordinate covering [-T,T] once. Coarse triples are C0=(-1,0,1), C1=(0,1,-1), C2=(1,-1,0). In each coarse slot use a perfect fine matching in [-t,t] (adding N times the corresponding coarse coordinate). Because these balanced intervals partition [-T,T], this is a perfect matching. We need the following three affine families of *old* triples:

    E0(A)=(-6a-2-2A, -5a-2+A, 11a+4+A),
    E1(v)=(4a+2-v, 6a+2+2v, -10a-4-v),
    E2(w)=(15a+6+w, -15a-6+w, -2w).

Here A=u or A=2a+1+u for 1<=u<=a, 1<=v<=2a, and -t/2<=w<=t/2. All three are members of a fixed perfect baseline, independent of f,g.

For full reproducibility define two literal fine relations R0,R1 by the following affine pieces (l,h,d), meaning l<=x<=h and y=x+d; the third coordinate is -x-y. Every quantity is an integer affine function of m. Empty pieces (l>h) are ignored. These tables are specializations of the D&G 2018 subarray construction with b1=2a+1,k=2, residual s=a and b2=4a+1,k=1,residual s=1, respectively. Their perfectness is verified directly rather than assuming an unspecified completion.

R0:
```
(-24m-8, -20m-7, 24m+8)
(-20m-6, -16m-6, 16m+5)
(-16m-5, -12m-4, 24m+8)
(-12m-3, -8m-3, 16m+5)
(-8m-2, -5m-2, 24m+8)
(-5m-1, -4m-1, 28m+9)
(-4m, -m, 16m+5)
(1-m, m+1, 22m+6)
(m+2, 3m+1, 18m+5)
(3m+2, 4m+1, 12m+4)
(4m+2, 8m+3, -24m-9)
(8m+4, 12m+4, -32m-12)
(12m+5, 16m+6, -24m-9)
(16m+7, 20m+7, -32m-12)
(20m+8, 22m+8, -26m-10)
(22m+9, 24m+8, -30m-11)
```
R1:
```
(-24m-8, -16m-6, 24m+8)
(-16m-5, -8m-4, 8m+3)
(-8m-3, -4m-2, 24m+8)
(-4m-1, -1, 24m+9)
(0, 4m, 8m+3)
(4m+1, 4m+1, 16m+6)
(4m+2, 8m+2, 8m+2)
(8m+3, 16m+5, -24m-9)
(16m+6, 24m+7, -40m-14)
(24m+8, 24m+8, -32m-11)
```
For either table, the [Lean proof](../sims/ThreeTrade81.lean) checks that the x ranges partition [-t,t], the shifted y ranges partition [-t,t], and the arithmetic progressions 2x+d partition [-t,t]. The last check separates m and sum parity; the proof uses linear integer arithmetic for range, existence and uniqueness on every piece. R2 is the simple relation y=x+t+1 for -t<=x<=-1 and y=x-t for 0<=x<=t; sums cover opposite parities.

Apply (x,y,z)->(z,x,y) to R0 in C0, and (x,y,z)->(-x,-z,-y) to R1 in C1. Use R2 unchanged in C2. In R0's second and fourth pieces, x=-5a-2+A,y=A-a-1, so after rotation and coarse shift the triple is E0(A). In R1's second piece x=-4a-2+v,y=v-2a-1, giving E1(v) after reflection/permutation/coarse shift. In R2's second piece x=t/2+w,y=-t/2+w, giving E2(w). The literal full baseline and these memberships are checked by the Lean declarations Global_perfect, baseline_hit.

## 2. Simultaneous trades and injection

Let f,g be input permutations whose integer differences are distinct. For each u in [1,a] use the two keys
- (A,v)=(u,a+f(u)),
- (A,v)=(2a+1+u,g(u)).

Set w=v-A. In the first family w lies in [1,2a-1]; in the second it lies in [-3a,-a-2]. Both lie inside [-t/2,t/2]. The A's are all distinct, the v's are all distinct, and the w's are all distinct (within each family by its difference condition, across families by opposite signs). Thus the 2a sets of three old edges E0(A), E1(v), E2(w) are disjoint, including their coordinates, as the original matching is perfect.

Keep the x coordinates, cycle the y's forward and the z's backward. Their three new sums are 2(v-A-w), w+A-v, and w+A-v, all zero. The coordinate multisets do not change. Perform all 2a trades simultaneously. This gives a literal integer additive permutation P of [-T,T], with 2T+1=36a+15. At the E0(A) row, the new value is 6a+2+2v, recovering v, hence f(u) or g(u) by the fixed A anchor. Therefore the map from the pair of finite restrictions (f,g) to P's finite restriction is injective. Modular difference distinctness implies integer difference distinctness; nothing in the output is modulo a. Taking cardinalities proves the finite inequality.

## 3. Asymptotic transfer

Eberhard, Manners and Mrazovic, [*Additive triples of bijections, or the toroidal semiqueens problem*, arXiv:1510.05987](https://arxiv.org/abs/1510.05987), give for cyclic odd a the modular orthomorphism count (e^(-1/2)+o(1)) a!^2/a^(a-1). In particular log M_a=a log a+O(a). The sign convention is immaterial (negate the permuted values in the plus-form). Thus for b=36a+15=144m+51,

    log Z_b >= (1/18+o(1)) b log b.

Donovan–Grannell (2018), [Theorem 2.1, PDF](https://oro.open.ac.uk/49513/1/additiveperms.pdf), gives Z_n>=Z_b^(2 floor((n-b)/(2b))) for odd n>=3b>=9. Choose b in the displayed progression with b~n/log n. Then 2b floor((n-b)/(2b))/n -> 1, log b/log n -> 1. This proves the claimed liminf for all odd n.

Even without the modular asymptotic, choose only floor(a/2) fixed anchors in each family: at the kth step at most k used v's and k used differences exclude choices, leaving a-2k options. The same disjoint trades and fixed-anchor recovery give a direct elementary factorial-power lower exponent at least 1/36, after the same transfer. Neither argument establishes the hoped-for (n/2)! lower bound or the full exponent-1 limit.

## 4. Formal proof status

Lean 4.36.0-rc2, [ThreeTrade81.lean](../sims/ThreeTrade81.lean), blob `0271138e523f68efc72b14564dafdb26992fcd5e`. The two baseline relations were independently compiled; the final composition imports them and the trade lemma, with all declarations below kernel checked. The linked single-file concatenation (one import Std) was subsequently replayed directly, exit 0, with all seven printed axiom reports standard-only; the remote blob hash matched the local source. The top-level `ThreeTradeBase81.encode_additive` proves that every pair satisfying Good produces literal Additive, i.e. interval bijectivity for both P and x+P(x). `ThreeTradeBase81.encode_injective` proves equality of finite output restrictions forces equality of both finite input restrictions. `Good` explicitly requires range [1,a], injectivity and distinct ordinary differences. Finiteness of the interval makes its injective self-maps bijective. The declarations use only propext, Classical.choice, Quot.sound; no sorryAx. The finite counting inequality is the ordinary injectivity-cardinality deduction. The EMM asymptotic and D&G transfer are cited published results, not formalized in this file. No claim of independent verification of this new companion; see the separate priority discussion in the signed A55 review.
