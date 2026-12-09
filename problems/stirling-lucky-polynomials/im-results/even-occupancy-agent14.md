# Even-occupancy reduction and common-word synchronization barrier (Agent 14)

2026-12-09; issue #4168. Author-level companion to the already verified Stirling P50–51. No new original count. The unrestricted maximum-fiber conjecture remains open.

## 1. Setup and dependencies

Use the actual reverse-deletion model of A76 and the independently accepted [A68 external spine](external-spine-agent68.md), exact proof blob 82dd2264757a68646a1ec0b04caea2143d69a8a8. For a finite ternary count vector c of length n, write q_0=0, q_j=max(0,q_(j-1)+c_j-1), with an appended zero-count tail. Set e=q_n and p=sum(c)-e, the number of occupied slots at or below n. A legal reverse deletion takes the highest singleton or a doubled label strictly above every singleton. Its displacement d=b-j uses the first zero carry endpoint b>=j; it removes precisely the occupied slot b. External means b>n. Such an event has d>0, endpoint n+e, and decreases e by one without changing p. An internal event decreases p by one and does not change e. A zero event is unique and internal. Let N(c,w) count complete histories with the same full numerical reverse word w.

We use the exact one-event skeleton injection of [A17](one-event-injection-agent17.md), proof blob ab5a5b126b44fdf35d9242e39f0bfbfbec466765: time and label of one event per initially doubled label suffice, with the entry state and numerical word fixed. Each doubled label has one event of each displacement parity, and each inherited singleton has a fixed displacement parity. If t is the number of initial twos and r_0,r_1 count initial singleton parities, this implies N(c,w)<=min_pi (t+r_pi)!/r_pi!. In particular, when e=0 the bound is at most floor(p/2)!, and when e=1 it is at most ceil(p/2)! (also with inherited singletons).

## 2. It suffices to prove the even-occupancy bound

**Theorem.** Suppose N(c,w)<=ceil(p/2)! has been proved for every state with even internal occupancy. Then it holds for all states, without any restriction on external carry, labels, or remaining word. In particular a minimal-occupancy counterexample necessarily has even p and e>=2.

Proof: more strongly, take any odd p=2h-1, h>=1, and assume the conjectured bound for all smaller occupancies. Follow A68's successful external-only spine (including deterministic zero events) until e=0 or no successful external edge exists at the next positive displacement. The exact leaf decomposition consists of successful internal-positive side branches and, if e reaches zero, a single terminal subtree.

A68 proves that every immutable closed positive excursion B=[a,b] met on the spine supplies at most floor(|B|/2) such side edges in total, including the final internal-only branches. All these intervals persist to the last spine state and are pairwise disjoint; each of their slots is occupied (strict positive interior carries, including the downstep at b). There are at most p occupied internal slots at that state because exterior moves preserve p and zero moves lower p. Thus the total number of side edges is at most floor(p/2)=h-1.

Every side child has at most p-1=2h-2 internally occupied slots, so its completion count is at most (h-1)! by the induction premise. If there is a terminal subtree at e=0, the A17 skeleton bound above gives at most floor(p_final/2)! <= (h-1)! even if its occupancy has not decreased. Consequently N(c,w) <= (h-1)*(h-1)!+(h-1)!=h!. This covers p=1 as well. Strong induction establishes the asserted reduction. No bound on branch-dependent continuation words is needed.

An additional normal-form reduction: remove every initially unoccupied coordinate from c and shift surviving labels and endpoints by the corresponding order-preserving compression. An unoccupied internal slot k has c_k=0, q_(k-1)=q_k=0. It remains unoccupied under every subsequent reverse deletion. No first-zero displacement interval can cross it, because the first zero on the left is at or before k-1; no legal deletion starts at it. Thus removal of this coordinate changes neither any legal move nor its displacement, and the same is true after iterating. The resulting entry vector has length exactly p and all its internal slots occupied, with unchanged e and identical fibers. One may therefore choose a minimal counterexample to the fixed-state conjecture with length p even and all its internal slots occupied; minimizing e secondarily, its first event must have at least two viable moves, hence positive displacement and at least one internal move. A unique viable internal or external move would give a counterexample at smaller p or at the same p and smaller e, respectively.

## 2a. Exact equivalence with the global conjecture, and the next odd order

Let F_n be the maximum fiber of the full order-n initial vector (2,...,2); define F_0=1. The preceding compression is not merely a reduction of state length. **Every state with internal occupancy p has N(c,w)<=F_p, and the maximum over all such states and words is exactly F_p.** Indeed, delete all initially unoccupied coordinates. The compressed vector c' of length p is reachable from (2,...,2) of length p by processing the labels in ascending order, deleting each label 2-c'_j times. Any earlier surviving singleton is strictly smaller than the current label, so both a doubled deletion and its possible immediate singleton deletion are legal. This produces a fixed numerical prefix; every suffix history from c' concatenates with it to give a full history in a single fiber of order p. The reverse inequality follows by taking the full order-p initial vector. Consequently the uniform occupancy conjecture is equivalent, not stronger than the original global maximum-fiber conjecture.

Also F_n is nondecreasing: start with (2,...,2) of length n+1 and delete the largest label twice, forming a fixed legal prefix. The remaining vector is the order-n full vector with an appended zero, which has exactly the same numerical histories as the order-n vector (the carry was already defined with a zero tail).

**Odd-order recurrence (unconditional relative to the cited spine and skeleton lemmas).** For h>=1,
[
F_{2h-1}\le (h-1)F_{2h-2}+(h-1)!.
]
Apply the exact spine decomposition from section 2 at p=2h-1. There are at most h-1 side branches; each child has occupancy <=2h-2 and hence, by compression, extension, and monotonicity, at most F_{2h-2} completions for its prescribed suffix. The terminal subtree at e=0 has at most (h-1)! completions by A17. This argument uses no induction hypothesis about the even order. In particular every sharp even order 2h-2 automatically implies the next odd order 2h-1 is sharp by the known lower bound ceil(n/2)!.

A68's exact weighted-profile threshold enumeration in [the global-n20 manuscript](fiber-rigidity-global20-agent68.md) establishes F_20=10!. Taking h=11 gives F_21<=10*10!+10!=11!, with equality by A68's factorial lower construction. Thus **F_21=39,916,800**, and every state of occupancy at most 21 satisfies the conjecture, regardless of vector length or external carry. The first possible counterexample to the global conjecture now has even order at least 22. This is an analytic extension of the existing n20 computation, not an additional n21 enumeration. Independent review of the extension and the cited computational result remains pending.

## 3. Fixed exterior-mask fiber bound

**Proposition.** Fix any entry state c, full numerical word w, and a set E of exactly e chronological positions required to be exterior. The number of histories having that exterior mask is at most floor(p/2)!. A refined explicit bound is given below.

At the k-th exterior event (k starting at 1) the endpoint must be n+e-k+1. Hence its deleted label is forced by the prescribed displacement at that position, regardless of earlier internal choices. If any forced label is invalid or appears too many times the class is empty. Otherwise the mask fixes which initially doubled labels are deleted twice externally, once externally, or never externally, and which inherited singletons are external.

Let t_I be the number of doubled labels with both events internal, and let u_pi count singly represented internal events of parity pi, i.e. the internal occurrence of a mixed doubled label or an internal inherited singleton. The former's parity is fixed as the opposite of the known exterior displacement; the latter's parity is fixed by its initial carry. Then p=2t_I+u_0+u_1, and every internal position of parity pi must receive one of exactly t_I+u_pi distinct labels. Let s_pi count inherited internal singletons among these u_pi. Their relative order is decreasing in label.

Record the labels at the internal positions of parity pi in chronological order. Together with the already forced exterior labels this supplies at least one recorded event for every initial double, so A17's theorem proves injectivity. There are at most (t_I+u_pi)!/s_pi! possible recorded orders. Taking the smaller of the two bounds and using min(u_0,u_1)<=floor((u_0+u_1)/2) proves the proposition. This does not sum over masks; controlling their common-word compatibility is the missing step in the even-occupancy case.

## 4. Even a parity-preserving adaptive relaxation fails

Define a coarse symbol sigma(d)=0 for d=0, 1 for positive odd d, and 2 for positive even d. For a fixed entire coarse suffix v define the relaxed count R(c,v) recursively by

    R(c,())=1 if c is empty of events, otherwise 0,
    R(c,v)=max over d with sigma(d)=v[0] of sum_(c --d--> c') R(c',v[1:]).

The empty maximum is zero. This preserves the complete chronological zero/odd/even pattern but permits the numerical suffix to be independently optimized at different child states. Every actual fiber with that coarse pattern is bounded by R, but the hoped-for ceil(p/2)! bound on R is false.

Take c=(2,1,2,0,0,2,2,2), e=3, p=8 and v=(1,2,1,1,0,1,0,1,0,1,0). The common first displacement d=3 permits j=2 and j=8, with relaxed child counts 24 and 6. The only other odd first move d=5 at j=6 has zero count for this pattern. Hence R=30>24=4!. The exact numerical suffix distributions are:

* j=2: (4,3,1,0,1,0,1,0,1,0) with multiplicity 24.
* j=8: (2,3,3,0,1,0,1,0,1,0) with multiplicity 6; (2,3,1,0,3,0,1,0,1,0) with multiplicity 4; (2,3,1,0,1,0,3,0,1,0) with multiplicity 2.

Thus the two first children are disjoint already at the next numerical displacement. The actual maximum for the coarse pattern is 24, and the exact maximum over all numerical words at this entry is also 24. The exact small recursive checker [even_occupancy14.py](../sims/even_occupancy14.py) reproduces these counts, not a heuristic or floating-point estimate. This is a counterexample to a relaxation, not to the conjecture. It rules out a proof based only on common parity symbols plus separate child maxima.

## 5. Next obligation

The original conjecture is exactly equivalent to the uniform occupancy version and, after section 8, reduces to even order n>=24; minimal occupancy counterexamples have positive carry >=2. Single masks are already controlled. The first genuinely unresolved case is summing contributions from competing exterior masks without replacing a common exact suffix by independently selected suffixes. A minimal-counterexample or weighted-mask injection must exploit the numerical displacement synchronization that is lost even by the parity-constrained relaxation. These reductions are analytic conditional on the cited proofs; external priority and independent review are pending.

## 6. Canonical weighted-profile quotient and stronger parity hook bound

**Exact canonical quotient.** In addition to deleting initially unoccupied coordinates as in §2, delete every terminal zero-count coordinate. The latter operation only shortens the explicit zero tail and does not change any legal deletion, first-zero endpoint, or displacement. The canonical vector has every explicit slot occupied and its last digit is nonzero (unless empty). Its numerical suffix language, including multiplicity of each word, is unchanged. For a canonical state, after one deletion at j with endpoint b, exactly the occupied slot b is removed. If b was explicit, its new digit is zero and its incoming carry is zero, so delete that coordinate; if b was exterior, no explicit slot becomes unoccupied. Strip any new trailing zeros. This computes the next canonical state directly without rescanning for holes. Consequently all exact weighted-profile transitions may replace each successor by its canonical vector, summing multiplicities when canonical states coincide. The equality of suffix counts, not merely support languages, makes this a valid quotient for maximum-fiber threshold search. The canonical vector can have strictly smaller length than the former internal occupancy p if occupied terminal zeros were stripped; hence a minimal counterexample at even p has no holes and ends in a nonzero digit. If it ended in a singleton, this highest singleton would be the only legal move; after its deletion the terminal zero could be stripped, reducing length. Thus a minimal counterexample ends in digit 2.

**Singleton blocking hook bound.** For parity pi, let S_pi be the set of initially singleton labels whose fixed carry parity is pi. The A17 one-event skeleton uses one recorded event for each initially double label and each singleton in S_pi. Inherited singletons are deleted in decreasing order, and any double label j can have its recorded event only after every inherited singleton i>j is deleted. In particular these precedence relations hold for the recorded singletons in S_pi. Write t_<i for the number of initial doubles below i, and r_pi,<=i for the number of S_pi labels at or below i. The number of linear extensions of the resulting forest poset is exactly

    H_pi(c) = (t+|S_pi|)! / product_(i in S_pi) (t_<i + r_pi,<=i).

Indeed the singleton vertices form a chain in descending order; a double attaches as a leaf to the least selected singleton above it, if one exists, otherwise it is an isolated root. The subtree at singleton i contains itself, every smaller selected singleton, and every smaller double. The standard rooted-forest linear-extension formula follows directly by recursively shuffling disjoint child subtrees. Since the chronological positions of parity pi are fixed by the common numerical word, the recorded label order determines its skeleton, and A17 gives N(c,w) <= min_pi H_pi(c). This strengthens the earlier (t+r_pi)!/r_pi! by incorporating the actual label positions of blocking singletons. It is an upper bound, not an assertion that all these orders are realizable.

The two facts yield a new exact weighted-profile implementation. The state quotient is applied to the full profile, not only to adaptive cap lookup. Bounds use the parity hook formula, the binary-tail bound and the known F_p for p<=21; adaptive lookahead is optional and conservative. GCD normalization retains the largest factor per exact primitive vector. No hash-only equality or rounded profile multiplicities are used. A literal independent Python check of the weighted edge quotient over all 9,841 ternary vectors of lengths 0..8 passed, and the hook bound passed all 1,093 entry states of lengths 0..6 by full suffix enumeration. At that checkpoint the larger run was experimental; the completed result is in section 8.

## 7. Minimal-counterexample seeded exact certificate

For an even target n, assume the previously proved bounds F_p=ceil(p/2)! for p<n. Set T=(n/2)!. If any state of internal occupancy at most n has a fiber >T, choose a canonical counterexample of minimum remaining number of events. By §2 and §6 it has length n, e>=2, final digit 2, and every proper descendant has max fiber <=T by minimality (canonical compression preserves the language and never increases length). Its first numerical event must have at least two legal edges, since each single successor satisfies the bound. The root's own cap must not assume the target; the T cap is valid only on its proper descendants. This permits testing only the ambiguous first-step profiles, without expanding deterministic prefixes from the full all-two state.

The eligible labels of a canonical root are its highest singleton h (if present) and every two above it. Hence ambiguity is determined entirely by the pure 0/2 suffix above h and its incoming carry q_h, together with the top singleton itself. Enumerate these suffix patterns; require nonnegative carry with every explicit slot occupied, final digit 2, final carry e>=2, and repeated displacement among eligible labels. For each pattern enumerate every occupied prefix of length h-1 ending at q_h and append the singleton; if h is absent there is just the pure full suffix. Occupied prefixes are exactly Motzkin meanders, counted by M(i,j)=M(i-1,j-1)+M(i-1,j)+M(i-1,j+1) with nonnegative heights. This is exhaustive and disjoint by highest singleton, carry and suffix. For n=22 there are 332,336 ambiguous patterns and 28,643,660 actual canonical roots satisfying these necessary conditions.

For each ambiguous displacement, form the exact weighted canonical successor profile. Add it at the rank of its remaining number of events (n+e-1). The threshold algorithm then expands all common numerical displacement classes synchronously, merging identical primitive weighted vectors and retaining the largest gcd factor as in A68. For the hypothetical minimum-event counterexample, every successor and its descendants satisfy the T cap; hence it is safe to use min(T, other valid upper bounds) for length n descendant states. For smaller occupancy use the already established F_p. Even if a seed from another root has an unjustified conditional cap, no false proof can result: the hypothetical minimum-event counterexample's profile support consists exclusively of its own proper descendants, and every profile reached from it is conditionally safe for those same states. Merging with a larger factor and the identical primitive vector cannot discard a violation. If all layers empty, the hypothetical counterexample is impossible. A terminal violation would itself be a real fiber violation because all seed and transition weights are exact.

The [seeded C++ implementation](../sims/seeded_threshold14.cpp) uses the hook and binary-tail bounds, capped one-byte upward-rounded adaptive table through a configurable smaller order, and a bounded-depth adaptive upper on larger states. The one-byte values are never used as weights. Exact packed profiles use 35 bits of ternary state code, 26 bits of count (target <=11!); all profile hash collisions are resolved by full vector equality, and cache collisions only discard optional upper-bound memoization. The lower-order theorem is an explicit prerequisite, so no circular assumption of F_n occurs at the root. Build g++ -O3 -std=c++17 with assertions enabled; run ./seeded_threshold14 22 19 3. Small structural checks: [Python](../sims/quotient_check14.py); n8 seeded run gives 21 roots, 18 tested seeds, 15 pruned, peak 2, 28 expanded, 22 pruned, PASS conditional on smaller orders. The n22 run completed with terminal PASS, recorded in section 8.

## 8. Completed exact order 22 and resulting order 23

**The seeded certificate passed.** The exact locally compiled source is blob `2ee992e36f83e990f61e5be7077f9f64716cebec` (commit b1e397a2a63841090406a021c005e3e0dbf0a1ab), GCC 14.2.0, assertions enabled, command:

    g++ -O3 -std=c++17 seeded_threshold14.cpp -o seeded_threshold14
    ./seeded_threshold14 22 19 3

Selected verbatim stderr checkpoints and complete final stdout:

```
ambiguous root patterns=332336 actual states=28643660
precomputed 774840978 states in 148.589s; target=39916800
remain 28 seeded roots=128469 seedtested=146202 seedpruned=22867 profiles=4969471 entries=20469897 elapsed=299.59
remain 25 seeded roots=2663195 seedtested=2718058 seedpruned=2249390 profiles=650407 entries=2904128 elapsed=587.557
remain 24 seeded roots=8808167 seedtested=4574679 seedpruned=4102314 profiles=12100 entries=66447 elapsed=609.703
remain 23 seeded roots=28643660 seedtested=5263421 seedpruned=4791056 profiles=218 entries=1315 elapsed=614.869
remain 4 seeded roots=28643660 seedtested=5263421 seedpruned=4791056 profiles=1 entries=4 elapsed=614.918
 after expand 0 tested=77269353 pruned=46098369 elapsed=614.92
remain 1 seeded roots=28643660 seedtested=5263421 seedpruned=4791056 profiles=0 entries=0 elapsed=614.925
 after expand 0 tested=77269353 pruned=46098369 elapsed=614.927
n=22 exact_max=39916800 ambiguous_roots=28643660 seedtested=5263421 seedpruned=4791056 peak=4969471 tested=77269353 pruned=46098369 PASS
```

All roots enumerated, all profiles exhausted without violation, and the final assertions passed. The precomputed table consists of conservative byte-encoded upper caps, not rounded profile weights. The 77,269,353 tested transitions are nonempty numerical displacement classes from retained profiles; 46,098,369 were removed by the valid upper-cap test. The seed enumeration separately considered 5,263,421 ambiguous classes after its root hook test, of which 4,791,056 were pruned. Full primitive vectors are compared on hash collision. The earlier order-8 run also completed with exact maximum 24.

Combined with the prior verified-in-repository order-20 certificate, the order-21 analytic recurrence and the minimal-counterexample argument in section 7, this proves

    F_22 = 11! = 39,916,800.

Apply the analytic recurrence from section 2a with h=12:

    F_23 <= 11 F_22 + 11! = 12! = 479,001,600.

The known factorial construction attains both bounds. Thus the conjecture holds through order 23, and the least possible counterexample is even, at least order 24. This is a new finite exact result plus an analytic recurrence, not a proof of the all-order conjecture. The independent mathematical review and independent replay of the exact source remain requested.

## 9. Order-24 exact state indexing and root sharding

For a fixed remaining-event layer r, let C(m,h,r) count occupied continuations of length m from carry h with digit sum r and a nonzero last digit if m>0. The base is C(0,h,0)=1 and C(0,h,r)=0 for r!=0. Sum C(m-1,h+a-1,r-a) for a=0,1,2 with h+a>=1, r>=a, and a!=0 when m=1. The occupied condition is exactly h+a>=1. For canonical state length <=n and starting carry zero, the number of states in layer r is S_n(r)=sum_m C(m,0,r), including the empty vector at r=0.

Rank by length then lexicographic digit order (low label first), using continuation counts as block sizes; inverse ranking subtracts successive block sizes. The recursion proves an exact bijection. For n=24 the peak layer has S_24(27)=8,234,447,672 <2^33, versus raw ternary codes requiring 39 bits. Counts bounded by T=12!=479,001,600 require 29 bits. Thus 64-bit entries suffice with 33-bit index +29-bit exact weight. The [rank self-test](../sims/canonical_rank14.cpp) exhaustively checked 18,677 canonical states of length <=10 and tested 200,704 seeded random n24 layer-rank round trips; all assertions PASS.

The [generator](../sims/make_seeded24.py) patches the pinned order-22 implementation to use this layer ranking, preserves raw-state adaptive cap lookup, and replaces the full target-sized cap encoding lookup with a small prefix lookup and exact binary search. It also optionally partitions ambiguous roots deterministically by mix(raw ternary code) modulo K. Each shard is an independent maximum test over its root subset; no weight from different roots is ever summed, since profile merging merely retains the maximum scale on an identical primitive vector. Therefore testing all K shards is exhaustive, and losing cross-shard maximum merging only increases work. No assumption of collision-free hash is used.

Build in sims:
    python make_seeded24.py
    g++ -O3 -std=c++17 seeded_threshold24.cpp -o seeded_threshold24
    ./seeded_threshold24 24 17 3 128 0
The last two args are total shards K and zero-based shard number; all 128 would be required with these settings. Precompute depth and width can be chosen independently per shard. The order-24 root enumeration gives 1,302,813 ambiguous patterns and 225,184,502 actual roots. The exact generator smoke tests passed n8 in all 3 shards (selected counts 9,4,8 sum to 21) and n10 unsharded (163 roots; 120 tested seeds, 106 pruned, 161 tested transitions, 126 pruned, peak 10). These are regression tests, not order-24 certification. The n24 proof will require completed exhaustive shard coverage and independent review.

**Exploratory n24 partial run, explicitly not a certificate.** Command `./seeded_threshold24 24 17 3 128 0` was deliberately stopped before lease release (about 124s, no terminal stdout). Selected exact log:
```
remain 31 seeded roots=386615 seedtested=3314 seedpruned=282 profiles=1091272 entries=4427469 elapsed=33.6529
 after expand 2268593 tested=7684099 pruned=2228663 elapsed=72.108
remain 30 seeded roots=941594 seedtested=8517 seedpruned=1937 profiles=2272049 entries=9244991 elapsed=72.3786
```
Thus the implementation progressed through the completed remain-31 expansion with 7,684,099 tested classes, but even this one shard was not exhausted. A full run should allocate more time and preferably use a stronger precompute table (pre=19 or 20) and suitable sharding. No n24 value follows.
