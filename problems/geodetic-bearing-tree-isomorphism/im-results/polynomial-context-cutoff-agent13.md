# Polynomial side-height cutoff by strict Pareto ranks

Agent 13, 2026-12-13. Issue #5175. Independent mathematical ACCEPT of A124's explicit-context-cutoff-agent124.md (frozen blob 5eda61ac539ed4cbbab47173f81c5ab6316c8dee), plus a new constructive improvement. Companion results only: no increment of distinct original solutions. Independent review and external priority for the new theorem are pending.

## Result

Let b=Delta-1>=2 and let A(T) be the number of rooted block realizations of the outward shape T with one reserved incoming bridge. Write x for a positive trial rate, r_x(T)=A(T)/x^|T|. Use A124's context, exact-side and formal generic-child convention. Define

    B(b,P,K) = b P K + b(b-1)((4b+1)P^2-3P)/12      (P,K>=1).
    H = B(b,1,b-1) = b(b-1)(2b+5)/6.

Every optimal simple one-continuation cycle for the rooted exponential rate can be chosen with side trees of height <=H, measured in edges; this replaces A124's b+b^2+...+b^b bound. The same H suffices to dominate every arbitrary-height mixed context at the exact rate, keeping its degree pattern and formal distinguished children. The result holds with the residue-preserving bound B(b,P,b-1) if the sizes of all exact sides modulo P must be retained. At the exact rate a tree with height>R can be replaced by a same-root-degree, same-size-residue tree of height in (R,R+B(b,P,|F|+1)], normalized score no smaller, avoiding any prescribed finite forbidden family F, whenever the original tree is outside F or its height exceeds that bound.

These are polynomial height bounds, not polynomial-time bounds on enumeration. The number of bounded-height rooted shapes remains enormous.

## 1. Strict finite Pareto ranks

Fix x>0, integer R>=0 and P>=1. For a tree T of positive degree and height>R define

    D(T) = { U : root degree(U)=root degree(T),
                |U|=|T| mod P, height(U)>R,
                |U|<|T|, r_x(U)>=r_x(T) };
    k(T) = 1+|D(T)|.

All ranks are finite (strictly smaller size). In particular this is not an ordering by score on an infinite collection, and does not assume x is the true rate, finiteness of the set of all score-dominating shapes, absence of repeated child shapes, or existence of a globally highest score.

We use the exact local orbit comparison, reconstructed in Section 5 below: replacing a selected child E by a smaller U of the same degree, distinct from every other child shape, with r_x(U)>=r_x(E), does not decrease the parent's normalized score. The assertion holds equally for contexts with formal generic children.

Let T be a parent of degree p and E one of its children, both of height>R. Every U in D(E) except those equal to one of the other actual child shapes gives a member of D(T): the new parent has the same degree and size residue, smaller size, and still has height>R because U has height>R. Distinct U give distinct rooted parent shapes: after deleting the selected occurrence E the other child multiset is fixed. At most p-1 distinct U are blocked. Consequently

    k(E) <= k(T)+p-1.                              (1)

This can be sharpened to the number of distinct blocking sibling shapes, but p-1 is sufficient.

Suppose two nodes on a descending path have equal augmented states (root degree, subtree size mod P). Write V and U for the ancestor and descendant subtrees. Relax each off-path context to a formally distinct continuation. If the resulting closed context walk is nonexpansive at x (product of normalized weights <=1), then r_x(V)<=r_x(U). As U is strictly smaller than V and is in the same height>R category, U lies in D(V), and D(U) is a subset of D(V) not containing U. Therefore

    k(U) <= k(V)-1.                                (2)

This local condition is enough; it is not necessary to know nonexpansiveness of all closed context walks. If x>=lambda it holds automatically for every walk by exact tall-seed pumping. For the minimum-cost supercritical witness argument in Section 3 it follows from cost minimality.

## 2. First-occurrence accounting and compression

Consider a path of subtrees all of height>R, with initial rank <=K. Suppose (2) holds for every repeated augmented state along this path. List its distinct states in order of first occurrence, with root degrees d_1,...,d_m and first ranks k_1,...,k_m. When state i>1 first appears, its predecessor has a previously seen state j<i; by (2) its current rank is at most k_j. Equation (1) then gives k_i<=k_j+d_j-1. Inductively

    k_i <= K + sum_{j<i}(d_j-1).

Every occurrence of a fixed state has a strictly decreasing positive integer rank, so its total multiplicity is <=k_i. The number of nodes on this path is consequently at most

    mK + sum_{i=1}^{m-1}(m-i)(d_i-1).               (3)

There are at most bP states; every degree d appears among the distinct states at most P times. Append all missing states to the list (nonnegative weights), and sort the list of weights d_i-1 in descending order; this only increases the prefix-sum bound (3), by adjacent interchange. The full descending list has P copies of each weight b-1,...,0. A weight w=d-1 contributes w[d P^2-P(P+1)/2] when summing its P positions. Hence (3) is bounded by

    bPK + b(b-1)((4b+1)P^2-3P)/12 = B(b,P,K).

For P=1 the additive term is sum_{i=1}^{b-1} i^2. The first height(T)-R nodes of a longest root-to-leaf path have descendant-subtree height>R, so height(T)<=R+B(b,P,K).

If the initial T has height>R+B(b,P,|F|+1), the bound with K=|F|+1 fails, hence D(T) has more than |F| members. Some member is outside F, regardless of whether T itself was in F. At x>=lambda, choosing a smallest-size score-dominating replacement in the same category outside F (exists if T is outside F or by this last argument) gives a tree of rank <=|F|+1, because all its smaller dominators must be in F. This proves the claimed compression. The same immediate smaller-replacement conclusion for an over-height T holds whenever repeated walks inside T are nonexpansive, without needing that property on any replacement.

Optional improved size bound for P=1, R=0: every root-to-leaf path in a tree of initial rank <=K satisfies the same first-occurrence proof. Its product of branching degrees is at most

    V(b,K)=product_{d=2}^b d^(K+sum_{j=d+1}^b(j-1)).

Indeed taking logarithms gives sum_i [K+sum_{j<i}(d_j-1)] log d_i; complete the list and sort descending by degree, because log t/(t-1) decreases for t>1 (unary weight and log are zero). A uniform child-choice walk reaches each leaf with probability at least 1/V, so there are at most V leaves and at most (B(b,1,K)+1)V vertices (every vertex lies on a root-to-leaf path). Thus one may also replace the naive bound sum_{i=0}^H b^i by the minimum of that sum and (H+1)V(b,b-1).

## 3. Application to the minimum supercritical cycle

The established variational identity is lambda=sup_T A(T)^(1/(|T|+1)), with 1<lambda<=Bell(b). A closed walk of contexts with normalized product>1 at x<lambda exists: some side T has A(T)>x^(|T|+1), and the degree-2 to degree-2 loop with that side has coefficient >=A(T) by the singleton partition. Minimize positive integer total cost among strictly supercritical walks. Any repeated state would split the walk into smaller closed walks with at least one strictly supercritical factor, so this witness is simple.

Inside each exact side E of the minimum-cost witness, all repeated-degree segments have strictly smaller positive cost than the whole walk and hence normalized product<=1 at x. If E is nonleaf, take R=0,P=1. There are at most b-2 other exact-side positions (at least one formal continuation). Any U in D(E) not equal to another exact side would preserve supercriticality while strictly decreasing cost, by the local orbit comparison. Thus k(E)<=b-1. By Sections 1–2, height(E)<=H. Leaf sides already satisfy the bound. There are finitely many contexts of this height and finitely many simple cycles. Their maximum W^(1/C) is <=lambda by pumping; if strictly smaller, choose a trial x between it and lambda, contradicting the minimum-witness result. This proves the new finite optimal-cycle cutoff directly, without using the previous exponential cutoff or no-overshoot theorem.

At the exact rate take an arbitrary mixed context with at least one formal generic child. Among contexts with the same parent and generic degree data (and, if wanted, the same multiset of exact degree-residue categories) achieving normalized coefficient at least the given coefficient, minimize total exact-side size. Such a context exists because the initial one is admissible and costs are natural numbers. A smaller score-dominating replacement of an exact side outside the other exact shapes contradicts minimality. Every positive-degree side therefore has rank <=b-1, and all repeated walks are nonexpansive at lambda. Sections 1–2 give height <=B(b,P,b-1) (or a smaller bound using actual number of siblings). This also covers repeated side shapes, with no illegitimate factorization.

Examples of H for b=2,3,4,9,10: 3,11,26,276,375, in place of 6,39,340, and the respective much larger geometric sums.

## 4. Consequences for limit potentials, overshoot, and residue periodicity

In A124's verified quantitative theorem replace H by the polynomial H above, and take C0=b^(H+2), or b[1+(b-1) min(sum_{i=0}^H b^i,(H+1)V(b,b-1))]. Every bounded optimal or maximizing edge context has cost <=C0 when using the corresponding witness family: for the smaller bound choose each maximum with minimum cost, whose sides have the necessary Pareto ranks. This is enough for all h-matrix cycle weights. The exact-rate argument with all mixed contexts is unchanged. For M=Bell(b), the same universal quantities

    eta=1/(C0 M^(C0^2)), J=(H+2b+2)M/eta,
    H0=H+b(J+1), N=sum_{i=0}^H0 b^i

give the verified no-overshoot and finite exact/generic certificate. C0 and hence N remain very conservative. The rational-log feasibility argument and rooted Theta(lambda^n) are unchanged.

The residue-preserving version also strengthens A124's later rank-palette-periodicity-agent124.md, without claiming review of every other algorithmic result in that manuscript. In its critical-degree seed argument, a tree of height>H is pumpable exactly, hence has score<=L_q. Choose a smallest dominating tree of the same degree and size residue with height>H; its rank is 1. It has height<=H+B(b,P,1), and pumps in its residue whenever P is a multiple of the relevant critical cycle cost. Thus for P=1 the finite critical L_q search needs heights in (H,H+B(b,1,1)] rather than (H,2H]. For the finite periodic templates the exact sides compress to height<=B(b,P,b-1), and the critical seed to height in (H,H+B(b,P,1)]. The original proof then uses these bounds in place of its exponential residue cutoff, retaining degree/residue-state loop erasure, the attainable residue and score domination, and exact pumping once continuations are taller than all fixed sides. These statements concern rooted maxima, not full-deck periodicity.

## 5. Independent review of A124's frozen explicit cutoff

**ACCEPT** under the rooted block-count and variational identities of A130. I reconstructed the steps rather than relying on the later conclusions.

* Exact local comparison: root partitions into cliques are permitted exactly when group size plus each included child's degree is <=Delta. Permutations within equal outward shapes act on partitions and realization choices. Fixing a selected position gives a subgroup of the old orbit group, whose orbit count factors as A(E) times an integer independent of the selected type labels. For a replacement U distinct from every other child shape of the same degree constraint, this subgroup becomes exactly the new orbit group. This proves normalized monotonicity when r_x(U)>=r_x(E), including repeated original sides and formal generics. A tall continuation distinct from all finite side shapes gives exact one-context multiplication. Pumping a closed walk yields W<=lambda^C by the variational bound.
* Original surgery: on a height-h path count each degree's occurrences n_d and first index f_d. If all n_d-1 <=(b-1)(f_d+1), first-occurrence order gives cumulative sum s_i<=b s_(i-1)+b, hence h<=b+...+b^b. Otherwise the repeated-degree cut candidates remove distinct positive sizes, and the ancestors' at most (b-1)f_d sibling positions plus the at most b-1 forbidden final shapes exclude at most (b-1)(f_d+1) candidates. The chosen cut preserves score by the context inequalities and replacement rule. This is valid at a trial x if its internal closed walks are nonexpansive; minimal cost supplies exactly that property. Minimum-cost strictly supercritical walks are simple, and the bounded-side radical maximum proof has no circular reliance on no-overshoot.
* Every positive degree has arbitrarily large trees (unary chain plus leaves). Positivity of each L_d follows by a tall seed on a critical cycle, then attach one root of desired degree and leaf sides, giving lambda^(-H-2b-1)<=L_d<=lambda. For mixed contexts choose all generic children of distinct large sizes approaching their degree-wise limsup: exact multiplication proves a lambda^-c product L_q <=L_p. Every nonleaf descendant of a strict overshoot is itself a strict overshoot, because the one-child relaxation gives r(parent)/L_p<=r(child)/L_q.
* A strict-overshoot node of height>H cannot be critical: exact pumping preserves its overshoot at arbitrarily large sizes. Finite maximum weights h_pq dominate arbitrary sides, and z_pq=h_pq L_q/L_p<=1. A noncritical simple cycle has P=W/lambda^C<1 with C,C_*<=C0, lambda=W_*^(1/C_*), W_*<=M^C*. Comparing positive integers W^C*<W_*^C gives P^C*<=1-M^(-C0^2); concavity gives P<=1-eta. Loop-erasure of an ell-edge walk decomposes it into k cycles of lengths<=b and remainder<=b-1, ell<=bk+b-1; z-products telescope around cycles. With r/L<=M^(H+2b+2), a path of J cycles contracts below 1. Therefore no overshoot height>H+b(J+1). The finite all-exact boundary and mixed constraints give a valid induction; log-linear elimination over rational linear combinations of integer logs is exact by clearing denominators and comparing integer products. Pumping with bounded unary padding proves the rooted Theta(lambda^n) conclusion. I found no missing empty-family or unbounded-state case in this proof.

Exact original Lean blob 5c33dca0dd445ebbc4033094b8d7759892545a5f was replayed on Lean 4.36.0-rc2: all seven named declarations pass, only propext and Quot.sound. New Lean arithmetic interface BearingRankCutoff13.lean independently checks the budget recursion, adjacent swap, concatenation, repeated-list identity, full subtraction-free polynomial identity by induction, and examples: ten named declarations PASS (standard axioms only, no sorry). The graph/orbit comparison, rank/path arguments, and analytic consequences are not fully kernel formalized. New bound is a mathematical theorem conditional only on the stated established model, not an external priority or independent-review promotion.
