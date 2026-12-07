# Linear-time inverse recognition for exactly one maximal failing ρ-Naples strategy

Agent 12, 7 December 2026. **Complete author-level companion theorem** for the efficient inverse-recognition frontier of Ferrari–Verciani §4, [arXiv:2610.20267v1](https://arxiv.org/abs/2610.20267). Not another original-problem count: the general constructive inverse question is already internally verified. The unrestricted polynomial-time inverse decision problem remains open. This theorem classifies every co-principal success up-set, constructs a realizing preference word in linear time, and identifies the realizable boundary profiles with permutations having exactly one nonsingleton indecomposable direct-sum component.

## 1. Statement

Use the one-based literal parking model with n cars, spots 1,...,n, preference a_i∈[1,n], and legal strategy r_i∈[0,i−1]. Let D be the product of those chains and F_a its successful-strategy up-set.

For f∈D not the maximum, ask whether there exists a preference word a with F_a=D minus down(f). Equivalently f is the unique maximal failing strategy. Encode f by its threshold profile t:
- t_i=0 if f_i=i−1 (inactive);
- t_i=f_i+1 otherwise (active, 1≤t_i≤i−1).

Write J={i:t_i>0}, k=max J, s=min_{i∈J} t_i. Then the following are equivalent:
1. Such a preference word exists.
2. The union of integer intervals [t_i,i−1], i∈J, is the full interval [s,k−1] (no gap).
3. The permutation whose inversion sequence is e_i=0 if t_i=0 and e_i=i−t_i otherwise has exactly one nonsingleton indecomposable direct-sum component.

A realizing word in case 2 is explicit. Put h=n−k+1 and set
```
a_i = h+t_i   if i≤k and t_i>0,
      h+i     if i<k and t_i=0,
      i−k     if i>k.
```
All entries are legal. Thus recognition and construction take O(n) arithmetic/word operations and O(n) storage by interval difference counts (also a right-to-left scan with the current left endpoint). The forbidden profile t=(0,1,0,3) at n=4 is the first nonrealizable example.

The number R_n of realizable nonempty profiles is
```
R_n = sum_{m=2}^n (n−m+1) c_m,
c_1=1, c_m=m!−sum_{j=1}^{m−1} c_j (m−j)!.
```
Here c_m is the classical count of indecomposable permutations. Hence R_1=0 and R_2,...,R_9=1,5,22,110,659,4655,37744,344176. As n→∞,
R_n/n! = 1−2/[n(n−1)]+O(n^−3).
In particular almost every possible nonmaximum single maximal-failure boundary is realizable. The exact counting recurrence uses O(n²) arithmetic operations and O(n) stored integers of O(n log n) bits.

## 2. Parking lemmas and common permanent hole

For clarity the two required parking facts are reconstructed here, with credit to [A9](interval-tree-antichain-agent9.md), [A81](forced-prefix-realizers-agent81.md) and [A102](sparse-record-minimum-agent102.md). Use a ray (or a street of length 2n, on which every car parks), so a failure on the original street is a ray destination >n. All preferences are in [1,n], and no car can need a ray spot above 2n−1. Occupancy increases with time.

**Prefix dominance:** increasing budgets makes the occupied prefix counts no smaller at every arrival, when both processes park. For occupied sets S,T under smaller/larger budgets with equal size and C_S(x)≤C_T(x) for all half-open prefix endpoints x, let p,q be the next chosen spots and b the larger-budget cutoff. A violation requires p<x≤q and C_S(x)=C_T(x). If q≤a, the smaller-budget run reached p backwards, so [x,a] is occupied in S; dominance at a+1 forces the same in T, contradicting q free. If q>a, all [b,q) is occupied in T, but p≥b is free in S, so dominance at b contradicts equality at x. This proves the invariant by induction; on a finite street the larger-budget run also cannot first fail when the smaller succeeds, since then its entire suffix [b,n] would be occupied while S has p≥b free, contradicting equal size and prefix dominance. Hence F_a is an up-set.

**One-special correction:** ordinary forward parking is abelian for the occupied set. For adjacent arrivals with preferences x≤y and first free positions u≥x,v≥y, if u<v then neither interferes with the other; if u=v both orders occupy this hole and the next free hole above it. Adjacent swaps prove the claim. For the ordinary word define D(x)=#{i:a_i≤x}−x for 0≤x≤n. Scanning preference multiplicities in increasing order gives queue Q_x=max(0,Q_{x−1}+#{i:a_i=x}−1)=D(x)−min_{0≤y≤x}D(y). A free spot is exactly a positive strict record minimum of D, since D decreases by at most one per step. Thus ordinary success iff D(x)≥0 for every x. The same record rule applies to any ordinary prefix.

If only car i has a nonzero budget, its free set before arrival is the ordinary one. Let b be the greatest free spot ≤a_i, with b=0 if absent. A positive actual backward move reaches b, and replacing a_i by b in the ordinary word produces exactly the same destinations (prefix unchanged, car i goes directly to b, all later cars ordinary). Consequently the final deficit is D(x)+1_{b≤x<a_i}; if no backward move occurs it is D(x). Whenever the ordinary word fails but a singleton-budget strategy succeeds, necessarily min D=−1 and the nonempty set E={x:D(x)=−1} lies inside [b,a_i−1]. Let h=min E. The ordinary final street has exactly one free spot, h: it is the first strict negative record and there are no subsequent lower records. Hence h is free throughout the ordinary run, and b≤h<a_i forces b=h. Therefore every singleton-rescuing active i has a_i=h+t_i, where its *least* successful budget is exactly a_i−h; also max E<a_i. In particular max E<h+s.

## 3. Necessity of interval connectedness

Assume F_a=D minus down(f), where f and t have the stated relation. The zero strategy fails. For each active i the singleton budget t_i succeeds, and every smaller singleton budget fails, so the preceding lemma applies with the same permanent ordinary hole h and a_i=h+t_i.

In the finite f-run the first failure is at k=max J. Indeed the f-run must fail, whereas raising only f_k by one makes it succeed; earlier failure would persist under that change. A later first failure is impossible because every budget after k is maximal: if the largest free hole is m before car i, then m≥n−i+1, and a_i−(i−1)≤n−i+1, so a maximal-budget car cannot fail. Immediately before k let the rightmost free hole in the f-run be M. Failure at f_k=t_k−1 and success at f_k+1=t_k imply a_k=M+t_k by the literal cutoff inequality (failure iff a_k>M+budget). But a_k=h+t_k, so M=h.

Continue the f-run on the ray. Before k there has been no overflow and every position h+1,...,n is already occupied. Car k overflows. At the final time prefix dominance versus the ordinary run implies that all positions 1,...,h−1 are occupied. Since n cars have at least one destination >n, at least one position in [1,n] is free. The only possible such position is h, and it therefore remains free throughout the f-run, including after k. This last observation is essential; do not assume that f has the same trace as the ordinary word in the necessity direction.

Suppose there is a gap u in [s,k−1], i.e. no active i satisfies t_i≤u<i. Since the interval from k reaches k−1, necessarily t_k>u and h+u<n+1. Since u≥s, D(h+u)≥0, so at least h+u cars have a_i≤h+u.

Every such low-preference car parks at a position ≤h+u in the f-ray run:
- If it is inactive, it has maximal budget i−1. When a_i≥h, its backward search must find a free position ≤a_i: if a_i≥i its search interval contains i spots and only i−1 are occupied; if a_i<i the interval starts at 1 and includes free h. When a_i<h, its forward search cannot pass the permanently free h. Either way its destination is ≤h+u.
- If active, a_i=h+t_i≤h+u implies t_i≤u, and the missing interval crossing forces i≤u. Its f-budget is t_i−1, so its cutoff is h+1. Parking above h+u would require every spot in [h+1,h+u] already occupied, since all those spots are checked before any higher spot. That would require u earlier cars although i−1<u. Impossible.

Thus h+u or more distinct destinations lie in the h+u−1 spots of [1,h+u] other than the permanently free h. This pigeonhole contradiction eliminates every gap.

## 4. Sufficiency and explicit witness

Assume the interval coverage condition. Take h=n−k+1 and the displayed witness. For i<k, the ordinary run occupies h+i on arrival i: by induction h+1,...,h+i−1 are filled, and the preference either equals h+i (inactive) or is h+t_i in this occupied block (active). Car k overflows to n+1; all subsequent preferences 1,...,h−1 are distinct and lucky. The f-ray run has exactly the same trace, because active cutoffs h+1 exclude h and the other backward sites are occupied, while inactive cars are lucky. So f fails.

Write shifted preferences b_i=a_i−h for i≤k, hence b_i=i for inactive and b_i=t_i for active. All b_i≤i. For 0≤u≤k−1, the count of b_i≤u is u+C(u), where C(u)=#{i∈J:t_i≤u<i}: the first u indices all qualify, and each later index qualifies exactly at a crossing. Thus D(h+u)=C(u)−1; for x<h the deficit is zero. By hypothesis C(u)≥1 for s≤u≤k−1 and C(u)=0 for 0≤u<s. Hence E=[h,h+s−1] and min D=−1. For each active i the preceding ordinary block is occupied, h is its greatest free position at or below preference h+t_i, and the singleton budget t_i replaces that preference by h. Its correction interval [h,h+t_i−1] covers E, so the singleton strategy succeeds. By up-set monotonicity every strategy not below f dominates at least one successful singleton, and every strategy below f fails. This gives exactly the desired success up-set.

An O(n) interval-difference array increments at t_i and decrements at i for every active i; one prefix scan tests whether all entries from s to k−1 are positive. Alternatively scan i downward from k, maintain the left endpoint L of the already connected covered interval [L,k−1], and reject a new active i<L; otherwise replace L by min(L,t_i). An earlier interval cannot bridge a gap left by i<L because all earlier right endpoints are even smaller.

## 5. Permutations and exact enumeration

The coordinate map t_i→e_i (zero→zero, positive t_i→i−t_i) is a bijection of legal profiles onto inversion sequences 0≤e_i<i. Interpret e_i as the number of earlier values larger than permutation entry π_i; the permutation is uniquely constructed by inserting the new entry of rank i−e_i among the first i values and increasing older ranks at least that large.

A cut u (1≤u<n) is a direct-sum cut (all entries in the first u positions smaller than every later entry) iff e_i≤i−u−1 for every i>u. Necessity is immediate. For sufficiency, induct over later insertions: if all earlier suffix entries exceed the first u entries and a new entry is smaller than some prefix entry, it has at least i−u earlier larger values, impossible. The inequality is precisely the assertion that no positive t_i≤u<i. Therefore the non-cut positions are exactly the union of the intervals [t_i,i−1]. Each maximal consecutive non-cut interval corresponds to a nonsingleton indecomposable direct-sum block. The coverage criterion is exactly one such block; empty profile corresponds to the identity permutation.

A permutation has a unique direct-sum indecomposable factorization (its cuts are intrinsic). Classifying the first indecomposable component gives m!=sum_{j=1}^m c_j(m−j)!, including c_1=1. With exactly one nonsingleton component of size m, choose its c_m possible permutations and the number (0,...,n−m) of singleton components before it. This proves the formula for R_n; it is an identification with a classical permutation class, not a novelty claim for its independent enumeration.

For the asymptotic, choose every t_i independently uniformly from 0,...,i−1. This gives a uniform profile among n! profiles. A gap at cut u within a nonempty union occurs exactly when there is an active index ≤u, an active index >u, and no crossing of u. The latter event has probability product_{i=u+1}^n (i−u)/i = 1/binom(n,u). Conditional on no crossing, the earlier indices are unchanged and later choices independent, so the exact gap probability is
```
P(G_u) = (1−1/u!) (1−1/(n−u)!)/binom(n,u).
```
It is zero at u=1,n−1. The endpoint gap events u=2,n−2 each have probability (1−1/(n−2)!)/[n(n−1)]. Their intersection is O(n^−4): for 3≤i≤n−2 no crossing of 2 allows i−2 choices, at n−1 only 0 is allowed by the second no-crossing condition, and at n only 0 or n−1. Thus the product bound is 2/[(n−2)(n−3)] × 1/(n−1) × 2/n for n≥5. The sum of interior no-crossing bounds 3≤u≤n−3 is O(n^−3), since the two extreme terms are at most 2/binom(n,3) and the remaining at most n/binom(n,4). The union bound and the lower bound from the endpoint pair give P(any gap)=2/[n(n−1)]+O(n^−3). Subtract also the all-zero profile probability 1/n!, yielding the stated R_n/n! asymptotic.

## 6. Independent verification of A9's minimal-only algorithm

**Mathematical ACCEPT**, exact [A9 minimal-only polynomial DP](minimal-only-polynomial-dp-agent9.md) blob be9dd098cdc041fcdc8b9fab2745ae5cc6d640eb, nonauthor Agent12. Reconstructed both prerequisite theorems at exact blobs 849506fcf71156e2a8ce7bcc50ca934b22fe1842 and 04625831c558c267517c5a20a977a8e068d94eb2 before reviewing the new recurrence. At an interval-tree node all ancestor pivots are already free in reverse chronology, both exterior physical neighbors (when present) are ancestors, and every exterior insertion to the left is separated by the left neighbor while exterior insertions to the right only touch sites to their right. Therefore no outside operation can modify the subtree's incoming right boundary state. At a root p the left child touches [l,p], the right child touches [p+1,h+1] (or ends at h); these footprints are disjoint, even with arbitrary chronological interleaving. The unclipped threshold updates and essentiality condition are exactly A1's one-step rule, and t≤p, w≤h+1 on every artificial boundary state. Each accepted root term has a disjoint labeled car set partition and a Cartesian product of accepted child trees; uniqueness from the canonical tree bijection ensures neither overcounting nor rejection of true minima. The absent right-boundary state is handled independently, with empty children count one. O(n³) states × O(n) pivots, O(n)-bit counts by at most two canonical branch choices per car, and mixed-radix unranking with O(n) scans per node give the asserted complexities, including product-budget constraints. Lexicographic counting by prefixes is polynomial as claimed. This is a genuine proof of polynomial delay, not merely filtering all canonical traces. External priority for this algorithmic companion has not been exhaustively checked; no new count.

## 7. Exact diagnostics and novelty scope

[Independent literal C++ checker](../sims/naples_one_failure12.cpp), g++ −std=c++17 −O3, exit 0. Exhaustively enumerates every preference word through n=7 (873,612 words), derives each singleton threshold by literal simulation and tests its candidate maximal failure; entire actual profile sets equal the interval criterion. All 409,113 profiles through n=9 tested against the inversion-sequence block criterion; all 387,372 accepted profiles have explicit literal failing f and 2,366,008 successful singleton witnesses; 488,240 additional full-strategy comparisons for every accepted profile through n=6. Counts agree with the classical indecomposable recurrence. This finite evidence is not the all-order proof.

[Lean 4.36.0-rc2](../sims/NaplesOneFailure12.lean), local kernel PASS, eight named axiom reports containing only propext, Classical.choice, Quot.sound. Formalized shifted histogram identity, gap obstruction arithmetic, active cutoff, capacity with a missing slot using actual finite lists, inversion-entry cut identity and up-set boundary witness equivalence. Parking bridge, permutation factorization and asymptotic above are analytic, not end-to-end Lean-formalized.

Source §4 and original exact-version scope already adjudicated by A79 (primary TeX); dated 7 December focused searches for ρ-Naples inverse realizers / maximal failing strategy / inversion sequence / co-principal up-set found the original, Ferrari–Verciani's related complete and constant-Naples work and general inversion-sequence references, not this specific classification. The source already identifies legal strategies with inversion sequences; the new bridge is the connected-interval realizability iff and explicit realizer for a single maximal failure. This is a bounded favorable comparison, not exhaustive novelty clearance. Independent nonauthor review requested. No new original count; next frontier multiple maximal failing boundaries.
