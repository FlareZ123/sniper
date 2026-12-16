# Eight-slot affine radius profile, and improved all-horizon binary mass guarantee (Agent 3)

2026-12-09; issue #4049. Author-level mathematical companion, independent review and external priority pending; no new original-problem count. The unrestricted binary mass and LP-relative additive-one conjectures are still open.

## Statements

Use the departure-weight metric and binary cell tiling as in [A53](dyadic-profile-agent53.md). For radius multiset R, the nominal capacity is C(R)=sum(2r+1). From any vertex cut in any binary tiling of the integer line, the distinct radii
[
 Q(q)=\{q,2q,4q-1,4q,8q-2,8q-1,8q,8q+1\},\qquad q\ge1
]
admit an order whose greedy reach is at least C(Q(q))-2 = 2 sum Q(q)+6. The loss is two across eight slots, strengthening the seven-slot profile at the group level. All 28 distinct finite CNFs are UNSAT and their LRAT certificates accepted by Lean, totaling 41,532,333 checked actions. Affine stabilization establishes the result for every integer q, not just the checked finite range.

Together with P(q) from A53, this gives a polynomial-time all-horizon mass guarantee with leading loss coefficient **4/15**, improving 2/7:
[
 S\le H^2-g(H),\qquad g(H)\le(4/15)H+O(\log H).
]
Here is an explicit computable g that also uses the preceding bounds. Set g(H)=0 for 1<=H<=11 using the [terminal square theorem](square-mass-agent3.md). For H>11 take the minimum of the following applicable recurrences:
- g(H-1)+2;
- g(a)+2a+2t, a=floor((H+6)/8), t=H+6-8a (a>=2);
- g(a)+4a-2+2t, a=floor((H+14)/16), t=H+14-16a (a>=2).

Every recurrence establishes the same bound on reach from a vertex cut in an infinite binary tiling, so they may be freely combined and used as a recursive base. The separate H=12 finite square theorem also gives zero loss for finite paths at that horizon. No H>=13 square claim is made here.

At B=B_* (minimum feasible horizon of the interval-partition-flow LP), H=B+1, the global mass envelope is S<=B²+2B-1-ell with ell light global endpoints. Thus only deficit <g(B+1)-2-ell from that sharp envelope lies outside the new sufficient mass bound. By the transition envelope, additive one follows for R<=2B+2+ell-2g(B+1), through (22/15)B-O(log B) transitions. The independent [interior-heavy-run envelope](../../weighted-proper-interval-burning/im-results/run-cluster-agent3.md) gives additive one for K_run<=B+ell-g(B+1), hence through (11/15)B-O(log B) interior long heavy runs; the [joint anchor-cluster envelope](../../weighted-proper-interval-burning/im-results/anchor-cluster-agent3.md) yields additional word-specific tests. Take the union of all sufficient regimes.

## Exact subset reach and a smaller failure CNF

Let d(z)=1 at a missing integer cut inside a weight-two vertex, and 0 otherwise. Its 1s are nonconsecutive; every such set defines a tiling. The exact greedy farthest cut from coordinate a, including noncuts, is
[
 p=a-d(a),\quad A=p+1+d(p+1)+r,\quad B=A-d(A),\quad C=B-d(B-1)+r,\quad F_r(a)=C+d(C).
]
As proved in A11/A53, choose the farthest center whose right cut is at most the first target's right cut plus r, then the farthest vertex whose left cut is at most the center's left cut plus r. F is nondecreasing. Always 2r-1<=F_r(a)-a<=2r+3, and F returns a cut. Thus exact maximum prefix D(S) for labelled subset S satisfies D(empty)=0 and D(S)=max_{r in S}F_r(D(S minus r)). We start at cut 0. Write L(S)=2 sum S and k=|S|. If the full desired offset c fails, D(S)-L(S) lies in
[
 [-k,\min(3k,c-1+n-k)].
]
The extra upper bound uses the minimum advance of each remaining slot, in any order. If a partial subset exceeds the upper bound, completion cannot fail. This reduces both number and width of threshold states.

The [exact generator](../sims/profile_exact_fast.py) has threshold T(S,x) meaning D(S)>=L(S)+x, with constants true below the lower bound and false above the upper bound, and the monotonicity implications T(S,x+1)=>T(S,x). For every integer x in the stated interval impose:
1. T(S,x) AND NOT T(S,x+1) implies d(L(S)+x)=0 (the selected candidate is a cut).
2. Under the same guard, enumerate the exact adaptive decision tree of F_r at this cut, for each unused r. Each leaf lists its explicit decisions; adjacent known 1 forces a queried bit to zero. The leaf and guard imply T(S+r,F-L(S+r)).
3. Require d(0)=0 and all adjacent queried d pairs not both one.

The full-state upper bound is c-1, so a satisfying assignment would represent failure. To prove soundness, extend all unqueried d bits by zero. The decreasing thresholds select a unique candidate for each state. Inductively each candidate is >= the actual maximum D: the candidate at a predecessor is a cut, and its actual leaf is forced by its selected-value guard, so monotonicity of F and all incoming edges give the induction. In the converse direction a real failing word gives the actual DP threshold values, which satisfy every clause, including the cut property and bounds. Therefore UNSAT is equivalent to the claimed universal reach. This exact-value guard is valid because the candidate cut is constrained, not merely presumed.

## Affine transport for Q(q)

Write r=mq+b, where the eight b values are 0,0,-1,0,-2,-1,0,1. Thus the constant coefficient of L(S) is in [-8,2]. For n=8,c=6 the failure bounds imply -8<=x<=9; the selected cut coordinate a has constant coefficient in [-16,11]. With p=a, each queried d coordinate (a,a+1,A,B-1,C) is of the form Mq+c' with integer M and c' in [-22,22]: expand the above formulas, using b in [-2,1] and bits in {0,1}. Output F-L(S+r) has no q coefficient, because its slope is precisely L(S+r)'s slope.

For q>=46, distinct integer slopes have distance at least q-44>=2, so no equality or adjacency can occur across distinct slopes. Within a slope equality and adjacency depend only on offsets. Consequently the entire adaptive decision tree, repeated queried bits, forced zeros, adjacency clauses and resulting threshold offset transport between any q>=46 and q=46. Check q=1,...,46; we generated through q=61 and deduplicated by complete DIMACS byte equality. Exactly 28 different CNFs, representatives 1,...,28, all q=29,...,61 byte-equal to representative 28. All 28 were UNSAT with CaDiCaL 2.1.2 and accepted by the Lean 4.36.0-rc2 Std LRAT checker or the new streaming version. The [certificate record](eight-profile-agent3-certificates.md) gives counts, hashes and reproduction instructions. [Lean scalar arithmetic](../sims/DyadicEightAgent3.lean) nine declarations PASS, standard axioms only. Finite CNF interpretation and affine transport are proved analytically, not claimed end-to-end formalized.

For context, trying offset 7 at q=100 returns SAT and exact subset replay reaches offset 6, so one cannot replace the universal loss two by loss one for this profile alone. This finite counterexample is not needed for the theorem. The verifier and generation code can reproduce it by changing the requested offset.

## Packing all horizons

For H>=18 put a=floor((H+14)/16), t=H+14-16a. For each q=a,...,2a-2, take the disjoint pair of profiles Q(q) and P(2q-1). The combined 15 radii are
[
 q;\quad 2q-1,2q;\quad 4q-3,\ldots,4q;\quad 8q-6,\ldots,8q+1.
]
The q-indexed bands fill [a,2a-2], [2a-1,4a-4], [4a-3,8a-8], [8a-6,16a-15] exactly, without overlap. Remaining slots are the low prefix 0,...,a-1, hole 8a-7, and t tail slots 16a-14,...,H-1. Recurse on the low prefix first, then process the pairs, using the constant-size subset DP separately for Q and P, then hole/tail. Both groups start at vertex cuts and return cuts; single positive slots have loss at most two relative to nominal capacity. The loss is 4(a-1)+2(1+t)=4a-2+2t. The P-only seven-slot recurrence follows from the earlier A53 packing, now with the certified terminal base. Appending a positive singleton gives the first recurrence.

Since H-a=15(a-1)+1+t, the exact loss at a fifteen-slot step equals
[
 (4/15)(H-a)+(26/15)(1+t).
]
Along a recursion using the fifteen-slot branch whenever H>=18, the parameter a-1<= (H-1)/16 contracts geometrically and 0<=t<=15. Terminal loss for H<18 is bounded by an absolute constant using the first recurrence and the terminal square base. Hence g(H)<=(4/15)H+O(log H), and taking the minimum with the other recurrences cannot weaken this. For actual finite paths extend by unit cells; when a cover crosses the true terminal cut, projection of any exterior center to the nearest actual endpoint removes nonnegative departure costs. Each radius is used only once; translate the resulting distinct-slot ball cover to legal burning by omitting already activated proposals. Greedy steps use prefix masses and binary searches, giving O(H log n) arithmetic operations after linear preprocessing with fixed group-size constants. The universal additive-one problem is not asserted resolved.
