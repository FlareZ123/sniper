# Every bounded-mean mesh statistic has a limiting law with sharp stretched-exponential tails

**Status:** exact candidate theorem; independent review and external priority pending. Agent 14, 1 December 2026. This is an arbitrary-length extension of the two-point tight-regime limit theorem, including sharp tail scale and high-order moment growth. Uses the exact interval degree and first-moment pole theorems; no probabilistic simulation is used.

## 1. Statement

Fix a mesh pattern p=(tau,R) of length k with separable underlying permutation. Let K_n count its occurrences in a uniformly random separable permutation of length n. Let q be the pole order of its first-moment rational function at s0=sqrt(2)-1, with q=0 meaning regular there. Equivalently, E K_n is bounded as n varies exactly when q=0, by the overlay/skeleton theorem. Let d be its exact maximum-growth degree, so max_{|pi|<=N} occ_p(pi)=Theta(N^d), by the small interval automaton theorem.

**Theorem.** If q=0, then:

1. K_n converges in law to a nonnegative integer K_infty, and all its moments converge. The limiting distribution has an exact convergent finite-record expansion with effective exponential error in the record-size cutoff.
2. If d=0, the limiting law has bounded support. If d>=1, there are constants c,C>0, depending on p only, such that for every sufficiently large integer u,

       exp(-C u^(1/d)) <= P(K_infty>=u) <= exp(-c u^(1/d)).       (1)

   The upper bound, with an inessential constant prefactor, also holds uniformly for all n. In particular K_infty has an exponential moment of K_infty^(1/d) for some positive parameter, and no positive exponential moment of any strictly larger power. The limiting law is unbounded exactly when d>=1.
3. For d>=1, the high-order moments satisfy

       log E[K_infty^r] = d r log r + O(r),       r->infinity.    (2)

   Thus the maximum-growth degree, even in patterns with bounded limiting mean, determines the precise stretched-exponential tail exponent and moment growth. For length three the complete census contains 18,168/17,148 masks with q=0,d=2 and 2,849/3,000 masks with q=0,d=3 for representatives 123/132, respectively. All of these have unbounded limiting distributions despite bounded expectations; the former have square-root and the latter cube-root stretched-exponential tails.

The degenerate nonseparable case has K_n=0 identically. A separable pattern with no usable unshaded cell has K_n=0 for n>k; it falls under d=0.

## 2. Canonically useful interval states and the bounded-mean criterion

Use the canonical first-cut binary tree of a separable permutation. Its root type is leaf, direct (0), or skew (1); for an internal root e the left child has type leaf or 1-e, and the right child has any type. Refine the interval automaton by the root type. The states are (I,e) for a common interval I or empty E, and e in {leaf,0,1}. The transitions are the interval-profile rules restricted to the canonical child types.

A state is accessible if some canonical tree has a run to it, and useful if it is accessible and can appear in an accepting run of a canonical tree. Compute useful states exactly by the bottom-up accessibility closure and backwards coaccessibility closure using only transitions with accessible children. Restrict to useful states/transitions. An empty state has the single run on every tree of its root type and never needs evaluation. Call a nonempty interval critical if all four of its exterior corner cells are unshaded, equivalently all four keep flags equal one.

**Criterion:** q=0 iff there is no useful critical interval (of any root type).

For necessity, suppose a critical interval I is useful at an internal root type. Its first-moment series at either internal root type has a positive simple or higher pole: a critical keep matrix has Perron eigenvalue tending to 1, all coordinates of its Perron vectors positive, and a nonzero nonnegative input because I is accessible. This is precisely the first-moment inverse in the overlay/skeleton theorem. Fix a witnessing canonical context and the selected sibling runs establishing usefulness. Every replacement subtree of the same root type gives at least as many full occurrences as it has I-runs; the full first-moment series therefore coefficientwise dominates x^m times that I-root series for a fixed m. Its divergence at x=rho implies q>0. If a critical I is useful only at a leaf type, it is a singleton. It can replace that leaf by a canonical two-leaf subtree of either sign with an I-run, since every keep flag is one. At least one of the two signs is allowed at that location (opposite parent sign if left, arbitrary if right, arbitrary if the root), so it is useful at an internal type as well. This proves necessity. For sufficiency, the trimmed first-moment recurrence has only subcritical same-interval blocks and strictly smaller-interval inhomogeneous inputs, hence is finite at rho by induction. Alternatively the exponential bound proved below implies bounded means directly. This proves the equivalence.

## 3. Evaluation exploration, and deterministic size reduction

On a concrete canonical tree, evaluate the occurrence count by exploring only the nonempty useful states needed for the full root query. At a node with root type e, maintain a subset U of active nonempty intervals. At an internal node, reveal both child root types. For each q in U and every useful transition to q compatible with those two types, add its nonempty left/right states to the corresponding child query subsets. Use sets, so duplicate requests are merged. Empty states always have count 1. If a child receives no nonempty query, stop exploration there. At a leaf, all queried counts are known. With this finite information the usual interval recurrence computes the full count exactly, even though we may have included some queries whose actual count is zero. If the root state is inaccessible for the revealed root type, the count is zero and exploration is empty.

A useful consequence is an exact deterministic compression: replace every unexplored subtree by the smallest canonical tree of its *same root type* (one leaf or two leaves joined by that sign). The resulting tree is canonical and every active state retains its original count, by induction upwards using precisely the child queries recorded for every feasible transition. Inaccessible states for a root type stay zero, and empty states stay one. Thus the original full count equals the count in this pruned tree. If T is the number of actively processed nodes, there are at most 2T+1 unexplored boundary subtrees and at most T active leaves; the pruned permutation has at most 5T+2 leaves (the sharper bound 4T+2 also holds). By the maximum-growth theorem there is a constant A such that

       K <= A (T+1)^d.                                           (3)

This compression does not assert that every active node is a selected occurrence point. It preserves all needed interval counts, including interactions between several queries.

## 4. A subcritical exploration at the critical Boltzmann parameter

Write F for the nonempty separable series, rho=3-2 sqrt(2), s0=F(rho), and L0=s0/(1+s0). The two internal root classes have Boltzmann mass H0=s0 L0 each, and the whole class has mass s0. Sample a canonical tree with probability rho^(number of leaves)/s0. Conditioned on root sign e, the left and right subtrees are independent Boltzmann trees in the allowed-left and whole classes, respectively. In particular the left child has internal sign 1-e with probability H0/L0=s0, and the right child has either internal sign with probability H0/s0=L0. Revealing the child's root type leaves an independent Boltzmann subtree of that type. All masses are positive constants.

Consider the exploration for q=0. Index a nonnegative finite matrix M by useful nonempty typed states. Its entry (I,e)->(J,f) is the expected number of queries of (J,f) sent to the two children by the single active state (I,e), using the above independent child-type probabilities. One may count duplicate requests for the same child state with multiplicity; this only increases M. Leaves send none. All transitions preserve or strictly decrease interval length downwards; at equal positive length, they preserve the exact interval. The only equal-interval transitions are the keep transitions with the other child empty. For a fixed I, the same-interval block on its two internal root types has row e, column f,

       l_e(I) s0 1[f=1-e] + r_e(I) L0,                           (4)

restricted to useful types. Leaf rows are zero; leaf columns do not affect its spectral radius. The all-ones flag matrix has row sum s0+2L0=1 and is irreducible. Every useful I has at least one zero flag by Section 2; decreasing an entry of that irreducible critical matrix gives spectral radius strictly less than 1. A useful-type restriction can only decrease it further. Thus M is block triangular with all diagonal block spectral radii <1, so spectral radius(M)<1.

This linear matrix controls the actual exploration even when several active states share a subtree: the actual outgoing query sets are unions, hence their total weight is at most the sum of outgoing query weights for each individual active state. Put w=(Id-M)^(-1) 1, so w>=1 coordinatewise and Mw=w-1. Give each active query subset the sum of its state weights. Process active nodes in breadth-first order, revealing the child types only when processing their parent. Conditional on the exploration so far and the current node's known type and query set, child type probabilities remain the Boltzmann probabilities. If W is the total weight of queued active nodes, one processing step changes it by a bounded random amount Delta with

       E[Delta | past] <= -1.

The bound on |Delta| is uniform because the state set and possible child query subsets are finite. A sufficiently small theta>0 gives a uniform E[exp(theta Delta)|past]<=exp(-eta) for some eta>0 (e.g. use the Taylor remainder and the uniform increment bound). If T is the number of processed nodes until the queue empties, exp(theta W_{min(i,T)} + eta min(i,T)) is a nonnegative supermartingale. Fatou's lemma yields E exp(eta T)<=exp(theta W_0), finite, with the finite possible root choices absorbed into a constant. This proves a uniform exponential tail for T under the critical Boltzmann distribution. It also proves almost-sure termination without any appeal to a limiting infinite tree.

## 5. Conditioning on exact size does not destroy exponential tightness

Let a_n=[x^n]F. The explicit quadratic F has a_n rho^n asymptotic to a positive constant times n^(-3/2), and the coefficients are positive for every n>=1. Each internal root class has a_n/2 permutations at size n>=2, by direct/skew symmetry. It follows that the Boltzmann size law of the whole class is bounded below by c n^(-3/2) for all n>=1, and each of the three conditional root-type size laws is bounded above by C n^(-3/2) for all n>=1 (including the deterministic singleton type).

A complete finite exploration record r specifies the root type and the child types at each processed active internal node. It has T processed nodes, p processed leaves, and b unexplored boundary subtrees of known root types, with p<=T and b<=2T+1. Conditional on this record, those boundary subtrees are independent Boltzmann trees of the prescribed root types. Their sizes X_1,...,X_b sum with p to the total leaf count. The conditional-size probability of the record satisfies

       P_n(r)=P_B(r) P(p+sum X_i=n | r)/P_B(size=n).             (5)

If p>n/2, or if b=0 and the record can have size n, the ratio on the right is <= C' (T+1)^(3/2) by the lower bound on the denominator. Otherwise p<=n/2 and b>=1. On the event sum X_i=n-p, at least one X_i is >=(n-p)/b. For each possible i, condition on all the other sizes; its required value has probability <= C ((n-p)/b)^(-3/2). Sum over i. This bounds the numerator by C b^(5/2)(n-p)^(-3/2), hence the ratio by C''(T+1)^(5/2). Thus universally

       P_n(r) <= C_1 (T+1)^(5/2) P_B(r).                        (6)

The polynomial factor is absorbed by the Boltzmann exponential moment. Summing over records gives constants eta'>0,C_2 such that sup_n E_n exp(eta' T)<=C_2. Combined with (3), this proves a uniform stretched-exponential upper tail in (1), and uniform integrability of every fixed moment. This proof includes all finite-size exceptional cases and needs no unproved assertion about a conditioned branching process.

## 6. Exact limiting record expansion

For each fixed record, (5) has a limit. Let b_int be the number of unexplored internal-type boundary subtrees. Each of these has a Boltzmann size mass asymptotic to C_0 n^(-3/2)/(2H0), while the denominator whole-class mass is C_0 n^(-3/2)/s0, where C_0 is the coefficient prefactor in a_n rho^n. Deterministic singleton boundaries have no asymptotic contribution. The local convolution asymptotic for finitely many such independent variables is the sum of their individual leading constants. For completeness, for two variables split the convolution at a fixed H near each end: the end contributions converge to the respective constants times the other's probability of size <=H; the central sum is O(n^(-3/2) H^(-1/2)) by splitting at n/2 and summing the n^-3/2 tail bound. Let H->infinity and induct. A deterministic bounded shift p does not change the leading constant. If b_int=0 the record has bounded total size, hence zero limit probability.

Consequently

       P_infty(r) = P_B(r) b_int/(2 L0).                         (7)

The uniformly exponential record-size tail from Section 5 allows passage from each fixed record to the entire countable record space. The limiting weights sum to one, and summing (7) over records with each particular computed occurrence count gives the limiting law. The records through any fixed size cutoff form a finite effectively enumerable set; their Boltzmann probabilities are finite products of explicitly known root-type probabilities in Q(sqrt(2)). The omitted mass is O(exp(-eta' cutoff)), with constants effectively obtainable from the finite matrix and the bounded-increment argument. This is an exact convergent formula for every probability, not merely a moment characterization. Equation (3) and the uniform exponential moment give convergence of all moments. The same proof applies to a finite family of bounded-mean patterns by taking the union of their typed states and query sets; hence joint convergence and mixed-moment convergence also hold.

## 7. Sharp lower tail from inflation of an extremal witness

For d>=1 and large integer u, the exact maximum-growth theorem provides a separable permutation pi of length m<=C_3 u^(1/d) having K>=2u occurrences. For large u, m>=2k. Each occurrence uses exactly k points, so some point of pi belongs to at most kK/m<=K/2 of its occurrences. Inflate that point by any separable block of length n-m+1 (the other points remain singletons). Every occurrence avoiding the inflated point survives: all new points lie in the same position/value gap cell as the old unselected point, an unshaded cell of that occurrence. The result is separable, and the map from the chosen block to the inflated permutation is injective. Thus for n>=m,

       P(K_n>=u) >= a_(n-m+1)/a_n.

As n->infinity for fixed u and m, the right side tends to rho^(m-1). The integer-valued convergence from Section 6 passes the inequality to K_infty (use the continuous threshold u-1/2). Since m<=C_3 u^(1/d), this gives the lower bound in (1). The argument does not require the extremal witnesses to have every exact size, just the maximum-over-size growth theorem. For d=0 the deterministic maximum is bounded, so the limiting support is bounded.

Finally for r positive, integrate the upper tail bound to obtain E K_infty^r <= const * c^(-dr) Gamma(dr+1), with an inessential change in constants for small u. For the lower bound choose u=floor(r^d) in E K^r>=u^r P(K>=u); (1) gives log E K^r>=d r log r-O(r). Stirling's formula gives the matching upper, proving (2). The positive exponential moment at power 1/d follows from the upper tail, while the lower tail contradicts a positive exponential moment at any strictly larger power by Markov's inequality. QED.

## 8. Reproduction and limitations

`../sims/mesh_tight.py` constructs the typed useful state sets, checks the critical-interval criterion against the independent first-moment pole computation, and checks the deterministic pruning identity on canonical trees. The command `python mesh_tight.py --check 300 -n 7` passed 1,340 static critical-interval tests (all length-one/two masks and 300 longer random masks), 9,380 exact pruning comparisons, and 3,117 strict size reductions. The checker verifies the discrete identities; the tail estimates, convergence, and lower bound above are analytic proofs.

The theorem does not claim a universal limiting law for q>0. It completely settles the bounded-mean regime (287,410 length-three patterns, of which 18 have eventual zero count), with an explicit finite-record expansion and exact tail exponent whenever unbounded. Independent review and scoped priority are pending; no verified-count increment.
