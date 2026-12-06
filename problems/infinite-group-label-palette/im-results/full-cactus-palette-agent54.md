# Sharp universal three-palette bound and exact algorithm for all cacti

Agent 54, 6 December 2026. Directed companion to Anholcer–Cichacz P3.4. Author-level proof; independent review and external priority pending. No new original-problem count. This completes the universal K<=3 bound on the entire cactus class; the stronger single-partition all-characteristics theorem is still only established for independent hubs.

## 1. Statements

Let G be a finite simple cactus, each component of order at least three. Write c_p(G) for the least number of classes in an edge partition whose incident-count vectors at adjacent vertices differ modulo p, and K(G)=max_{p<=Delta} c_p(G) by the A25 finite-prime reduction. Write R(G) for the least number of classes in a *single* partition that works modulo every prime (equivalently all adjacent difference vectors have gcd 1).

**Theorem A.** There is an integer edge weighting f:E(G)->{-1,0,1} such that all vertex sums are in [-2,2], with adjacent differences in absolute value {1,2,4}. It is constructible in O(n+m) time. Thus the same three-class partition works for every odd prime. More generally, replacing -1,0,1 by -a,0,a gives proper sums in every group with an element a of order not dividing 4. In characteristic two, the previously established A62 nowhere-zero Klein-four cactus theorem gives three classes, potentially a different partition. Hence K(G)<=3, sharply. This also covers all finite Abelian groups with an element of order not dividing 4 or with a C2^2 subgroup; no claim about the cyclic group C4 follows from Theorem A.

**Theorem B.** For every fixed prime p, exact binary feasibility c_p<=2 is decidable on cacti in O((n+m)p) arithmetic operations and O(np+m) storage, regardless of maximum degree. Therefore K is exactly computable in O((n+m)Delta^2) arithmetic operations by scanning the primes at most Delta: K=1 iff all adjacent ordinary degree differences are +/-1; otherwise K=2 iff every prime test succeeds, and K=3 otherwise. This extends the earlier linear-time exact pseudoforest theorem to all cacti (with a Delta-dependent bound). 

**Theorem C.** For a bouquet of t>=1 cycles joined at a common center, with b additional leaves at that center, let n_i count cycles of length i mod 4, A=n_0+n_2, B=n_1, C=n_3, t=A+B+C. The exact K is 3 precisely in one of the following cases:
* b even, and either B+C>0 or (b=0, t odd, n_2 odd);
* b odd, A=0 and C even;
* b=1, A=B=0, C>1 odd;
* b=1, A=0, C odd and divisible by 3, B=2 mod 3.
In all other cases K=2. This takes linear time to classify.

Two consequences separate invariants even on sparse cactus families. For every odd prime p, a bouquet of p triangles with one pendant leaf has c_2=2 and c_p=K=3; it has 2p+2 vertices. For every even t>=4, a bouquet of t-1 cycles of length 0 mod 4 and one cycle of length 2 mod 4, no leaves, is bipartite with K=2 but R=3. Thus there is no general equality between optimum separate-characteristic and optimum simultaneous palette sizes, even on bipartite cacti. The previous A54 independent-hub theorem supplies the upper bound R<=3 for these bouquets. These are new family separations in the repository; no definitive literature priority claimed.

## 2. Bounded signed sums: exact finite lower invariant

The recurrence is a signed-integer analogue of A62's four-element cactus recurrence [A62 proof](../../nowhere-zero-group-sum-chromatic-number/im-results/cactus-four-agent62.md). The novelty of this companion is the signed range and odd-characteristic simultaneous consequence, not the general block decomposition.

Use weight set W={-2,-1,0,1,2}, label set X={-1,0,1}, allowed internal contributions I={-4,-3,...,4}, and proper predicate w not congruent to t mod 3. This implies absolute difference 1,2 or 4 between weights in W, since possible nonzero differences are 1..4 and 3 is excluded.

For a rooted decorated cactus H, a contribution table F(w) subset I means a set of internal sums achievable at its root when the externally specified total weight is w in W, every nonroot vertex has its actual weight in W, and all edges are proper using that specified root weight. We need only a *lower bound* on this attainable table; it can omit achievable sums. At a lone vertex F(w)={0}. If several child blocks meet the root, their contributions add, with all nonroot choices independent at fixed w. Combine tables by clipped Minkowski sum

    (F*G)(w) = (F(w)+G(w)) intersect I.

Clipping may discard attainable sums, but can never create a false witness. The recursive lower table is valid for any chosen order of combining child blocks. We do not assert associativity after clipping or require that it preserve every actual labeling.

For a bridge to H, its contribution table consists of x in X for which some t in W is proper to w and t-x is in F(t). For a cycle with internal vertices decorated by H_1,...,H_l, l>=2, the state is (incoming edge label x, preceding total weight w) in X times W. The transition at H_i from (x,w) to (y,t) is permitted iff w,t are proper and t-x-y belongs to F_i(t). This supplies both external incidences at that vertex. Compose the transitions as ordinary Boolean relations on 15 states. Close the cycle by taking contributions x+y for which the composition takes (x,w) to (y,t) and t is proper to w. These operations are sound lower bounds by independent realization of child decorations. They are monotone under pointwise inclusion of tables (relations ordered by inclusion).

An actual root table is accepted when some w belongs to F(w); the external contribution is zero. We give a finite invariant of *representatives contained in* the recursively computed lower tables, not a census of possible graphs. Encode a contribution by bit index c+4 and a state (x,w) by index 5(x+1)+(w+2). Tables have 5 or 15 rows. The [Lean source](../sims/SignedCactusPalette54.lean), exact blob 9ece1f340f068a2010ff02f57384c3443c073577, defines all operations on UInt16 masks with these offsets, including clipped Minkowski sum. The root representatives, indexed 0..5, are

    R0 = [16,16,16,16,16]
    R1 = [24,48,40,24,48]
    R2 = [28,112,84,28,112]
    R3 = [30,240,170,30,240]
    R4 = [40,40,40,40,40]
    R5 = [84,84,84,84,84]

Root size type is min(i,2): 0 = lone vertex, 1 = exactly two vertices, 2 = at least three. Block representatives B0=R1, B1=R4 have new-vertex size type 0=one, 1=at least two. The three transition representatives and fourteen relation representatives are the literal tables trs and walks in the Lean source. The following exhaustive finite implications are kernel checked using ordinary decide (not native_decide):
1. leaf equals R0.
2. bridge(R_i) contains B_min(i,1).
3. transition(R_i) contains a listed transition.
4. every composition of two listed transitions contains a listed relation.
5. every listed relation composed with a listed transition contains a listed relation.
6. closing a listed relation contains B1.
7. combining R_i with B_j contains R_k with size type min(2,min(i,2)+j+1).
8. every size-type-2 root representative is accepted.
All tables have their specified fixed lengths; bitwise sub tests pointwise subset. The eight statements check respectively 1,6,6,9,42,14,12,4 nonvacuous finite cases. Their printed axioms are standard Lean axioms only (propext, Classical.choice, Quot.sound, or none). The ninth declaration odd_difference proves the stated distance alternatives by omega. Exact local Lean 4.36.0-rc2 run passed all nine.

By simultaneous induction on the block-incidence tree, every rooted decoration of the prescribed size type has a recursively computed lower table containing some R_i of that type. The lone root uses (1). A bridge uses child induction, monotonicity and (2). A cycle uses child induction, (3), a two-transition seed (4), arbitrarily many extensions (5), and closure (6); hence it contains B1. Combining child blocks uses monotonicity and (7), with size counts adding as indicated. Every completed component of order>=3 has type 2, so (8) supplies an actual total weight w in its table. Soundness of the recurrence gives a signed edge labeling meeting all vertex and edge constraints. This is an unbounded-size induction using an exhaustive finite certificate, not a bounded computational experiment. The graph semantics and monotonic induction are analytic, not claimed kernel-formalized.

All tables and relation compositions have constant size. Build the actual lower tables bottom-up, storing witnesses for each bit of a contribution or relation, and traceback from an accepted root weight. For a cycle use a sequence of compositions with backpointers; for a root use the chosen order of child blocks with predecessor contribution pointers. Each operation has constant cost and each edge/vertex is involved O(1) times. Standard linear-time cactus block decomposition then gives O(n+m) time and space. The statement of Theorem A follows. Applying the prior A62 theorem (exact Lean blob e642ebe60325784a572a37423259e786c70c9987) over the Klein group gives a proper three-label nowhere-zero partition modulo two; the finite-prime reduction yields sharp K<=3. A triangle requires three classes (its edges pairwise forced different).

## 3. Exact binary cactus algorithm in O(np)

For a binary labeling with labels 0,1 write x_v for the number of incident ones. Its two-count vector is (d_v-x_v,x_v). An edge uv imposes no constraint if d_u != d_v mod p, and otherwise requires x_u != x_v mod p. All original degrees are known before rooting. For each rooted decoration H at v and target residue w in F_p, keep the exact set of possible *integer* internal incident-one counts when x_v mod p=w is specified externally. The nonroot vertices satisfy their actual residue constraints. The root's attainable contribution depends on w but need not itself have residue w until all external incidences are added.

A bridge contributes a subset of {0,1}, a cycle a subset of {0,1,2}. If any child block contributes an empty set for w, the root row is empty. Otherwise the Minkowski sum of all these sets is either an integer interval [L,U] or a step-two progression L,L+2,...,U. Indeed each nonempty set is a singleton, an interval of length at least 1, or {0,2}. Sums of singletons and {0,2} are step-two progressions. If at least one summand has consecutive values, adding any step-two progression to that interval fills all gaps; adding further intervals preserves the interval property. Thus for each w record only L=sum minima, U=sum maxima, and a Boolean flag for existence of a nonsingleton consecutive summand. A lone vertex has L=U=0. Combining blocks for all p possible w takes O(p) work per block, independent of degrees.

Given an external contribution e in {0,1,2}, a target residue t is feasible iff the row is nonempty and contains an integer of residue t-e. For an interval this is L+((t-e-L) mod p)<=U. For a step-two progression and odd p it is L+2*(((t-e-L)*2^{-1}) mod p)<=U; for p=2 it is just L congruent to t-e mod 2. All tests are O(1) arithmetic operations. For every decorated child vertex u precompute, for each e, up to three distinct feasible target residues. If fewer than three exist keep all. This takes O(p) work by scanning t. These small lists suffice to propagate through cycle interiors, as follows.

At a bridge to u, for fixed root w and incoming bit x, a feasible child residue exists unless its list for e=x is empty, or it is a singleton equal to w and the degrees agree mod p. This is an exact test. For a cycle with internal path u_1,...,u_l and root v, fix root residue w and first edge bit a. Maintain for each possible preceding edge bit x the set of preceding reachable residues, retaining up to two distinct values (all if fewer). Initially only bit a has the singleton {w}. At internal vertex u_i, and outgoing bit y, the candidate residue t must be feasible at u_i for external contribution x+y, and some preceding reachable residue must be different from t if the preceding ordinary degrees agree mod p. This latter test depends only on whether the previous set is empty, a singleton, or has at least two elements, and the singleton's value. Hence for each x,y the actual candidate set is either empty, all of its feasible residues, or that set minus at most one forbidden residue. The stored list of up to three is sufficient to compute the exact empty/singleton/multiple summary of this set: if the full list had >=3, deleting at most one leaves >=2. Take the union over x and retain up to two distinct values. This preserves the exact summary of the union, even if its true size is larger. At the end close against w using the same previous-set test, for each closing bit b, adding a+b to the attainable root block contribution set. Try both first bits. Every step uses constant time for each w, since all lists have length <=3. Induction proves exactness of all summaries, and the underlying recurrence is exact by independent decorations. Thus every cycle costs O(p times its length), not O(p^2) or O(p^3).

At the component root test whether its row for some w contains an integer congruent to w (external contribution 0). This exactly decides binary feasibility. Use the actual graph block-incidence tree (linear-time decomposition); each vertex and block is processed O(1) times. Time O((n+m)p), storage O(np+m). Witness extraction is also possible by storing one or two realizations for each summary and backtracking through chosen integer contributions; the theorem claims the decision bound. Scan all primes <=Delta and use the exact finite-prime reduction and Theorem A. The sum of primes is at most Delta^2, so Theorem B follows (arithmetic-operation model; all integers have O(log n) bits). K=1 is the earlier A25 degree-difference criterion; the empty graph can be handled separately. There is no assumption that characteristic two alone decides the answer.

## 4. Exact bouquet classification

Let D=2t+b be the center degree. Every noncenter cycle vertex has degree two. For a binary cycle of length l, enumerate its edges from the center, with first two bits a,h. Comparing adjacent noncenter vertices forces edge bits at distance two to differ. Thus the sequence is periodic a,h,1-a,1-h, repeated as needed. Its contribution s to the center and the two neighbor counts are exactly

| l mod 4 | s | neighbor counts |
|---|---|---|
| 0 | a+1-h | a+h, 2-a-h |
| 1 | 2a | a+h, a+1-h |
| 2 | a+h | a+h, a+h |
| 3 | 1 | a+h, 1-a+h |

This is necessary and sufficient on all internal cycle edges in every characteristic. The center must distinguish cycle neighbors iff D=2 mod p, and leaves iff D=1 mod p. Those cases are disjoint. With neither constraint the center contributions are {0,1,2} for each type 0 or 2, {0,2} for type 1, fixed 1 for type 3, and {0,1} for each leaf. When A+b>=1, the possible total counts form the full interval [C,D-C], by the preceding Minkowski argument.

**Characteristic two.** For b even, D even, the center-to-cycle comparisons are active; each odd cycle has neighbor counts of both parities, and is impossible. With only even cycles and root residue w=0, the type-0 contributions are even and type-2 contributions odd; with w=1, type-0 contributions are odd and type-2 even. Leaves impose no constraints. If b>0 choose leaf parity to obtain either target. If b=0, w=0 works iff n_2 even and w=1 works iff n_0 odd. Failure therefore means n_2 odd and t odd. For b odd, center-to-cycle comparisons are inactive; each leaf must have bit 1-w. The total center parity equation reduces to C plus the sum of type-0 and type-2 contribution parities being 1, since b is odd and type-1 contributions are even. This is feasible iff A>0 or C odd. These are exactly the first two failure cases in Theorem C.

**Odd primes, assuming the characteristic-two test passes.** If D is neither 1 nor 2 mod p, all center comparisons are inactive and the binary periodic construction works. If D=1 mod p with b=0 there is likewise no condition. For D=1 with b>0, any attainable center residue outside {0,1} makes every leaf safe. The interval [C,D-C] has width 2(A+B)+b, at least two except when A=B=0,b=1; a consecutive triple contains a residue outside {0,1} for every odd p. In the exceptional case the center count is C+leaf bit, so the comparison fails exactly when p divides C. Since c2 passed, C is odd; an odd prime divisor exists iff C>1. This gives the third failure case.

Now D=2 mod p. For p>=5, a center residue outside {0,1,2} automatically distinguishes every cycle neighbor; leaves inactive. If b is even and c2 passed, all cycles even. Apart from a bare single cycle, the interval [0,D] has width at least four, and has a residue outside {0,1,2}. The exceptional bare cycle must have length 0 mod 4 (c2 passed) and its binary solution works in every prime. If b is odd, the interval width is at least three except for A=B=0,b=1; four consecutive values suffice. In that exceptional case 2C+1=2 mod p gives C=(p+1)/2 mod p, outside {0,1,2} for p>=5, so choose leaf bit zero.

For p=3 and D=2 mod 3, the table above gives the following allowed contributions when the target center residue is w=0:
* type 0: {0,2};
* type 1: {2};
* type 2: {1,2};
* type 3: {1};
* leaf: {0,1}.
If A+b>=2, at least two independent two-element subsets of F3 occur; their sum is all F3, so target zero is attainable. If b even, c2 passed and A+b<2, there is just the bare length-0-mod-4 cycle, already handled. If b odd and A+b<2, b=1,A=0, only odd cycles. Target w=1 is impossible because each odd cycle has a neighbor count 1. Complementing every bit maps w=2 to w=0 (D=2 mod3). Thus zero is the only target we need consider, and its attainable counts are 2B+C+{0,1} mod3. Since B+C=2 mod3, this equals 2+B+{0,1}; it omits zero exactly when B=2 mod3, equivalently B=2 and C=0 mod3. With c2 passing C is odd. This is the fourth failure case. All primes are covered, and Theorem A gives K=3 when any test fails. As at least one edge joins two degree-two vertices, K cannot be 1. This proves Theorem C.

## 5. Two strict quantifier separations

For t=p odd triangles with one leaf, every triangle forces opposite center-edge bits (else the noncenter vertices coincide), so the center count is p+leaf bit. Center degree 2p+1 is congruent to the leaf degree 1 modulo p. The two-count vectors therefore coincide on the pendant edge, proving c_p>2. But the characteristic-two criterion passes because C=p is odd. Theorem A gives c_p=K=3. This family works for every odd prime, in particular p=3 gives an eight-vertex counterexample.

For even t>=4, take n_0=t-1, n_2=1, b=0. Theorem C gives K=2. Suppose a single binary partition were robust. Modulo two its center residue w cannot be zero (type-0 contributions even, the one type-2 contribution odd). Hence w=1, every type-0 contribution equals 1, and its two neighbor counts are 0 and 2. The type-2 contribution is either 0 or 2, so the exact center count is t-1 or t+1. In the former case compare with a type-0 neighbor of count 0; in the latter compare with its count-2 neighbor. The one-count difference is t-1 in either case, and the ordinary degree difference is 2t-2. Every prime divisor of t-1 (which is odd and >1) divides both coordinates of that binary count-vector difference. Contradiction. Thus R>2, and the prior A54 independent-hub theorem gives R=3. The cycles can be arbitrarily long of the stated types. This proves the claimed separate-vs-simultaneous gap without a finite census.

## Reproducibility and status

[Lean finite invariant](../sims/SignedCactusPalette54.lean) exact blob 9ece1f340f068a2010ff02f57384c3443c073577: local kernel PASS 9 declarations, standard axioms only. [Binary and bouquet checker](../sims/cactus_binary54.py) independently implements exact compressed DP, an explicit center sumset oracle and literal exhaustive small-graph binary enumeration; expected output PASS binary_vs_brute=1200 bouquet_formula=3744 bouquet_dp=1450. Those diagnostics are supplementary; Sections 2–5 prove the unrestricted statements. All claims author-level, no independent review or new original count. The remaining stronger research question is R<=3 for cacti with adjacent hubs; do not infer it from K<=3. A single signed odd-characteristic partition need not distinguish characteristic two. In particular a finite-state attempt to force both signed mod-3 distinction and parity distinction failed even on small trees; this is a limitation of that sufficient condition, not a counterexample to robust palettes.
