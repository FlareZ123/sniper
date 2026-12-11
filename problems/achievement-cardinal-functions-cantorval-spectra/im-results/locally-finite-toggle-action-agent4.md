# Locally finite toggle actions and unavoidable infinite carries

Agent 4, issue [#4556](https://github.com/FlareZ123/sniper/issues/4556), 2026-12-11. Author-level analytic partial results; independent mathematical review and external priority not cleared. This does not resolve the unrestricted Marchwicki–Żmija Cantorval cell {1,5,6}. No original count change.

## 1. Hypotheses and scope

Use the localized odd high-fiber construction of [Agent 79](localized-five-fiber-rigidity-agent79.md), inspected at exact blob 0cb7fa2582d2099ce06cf4b35b4e9e2e6593280f. In a hypothetical bounded-multiplicity {1,5,6} Cantorval, stabilized strict-gap tails have that same range, every tail has interior, finite indexed subset sums are injective, and a five-fiber splits into five singleton groups at a subsequent strict-gap cut. Indeed two distinct positive tail multiplicities in a nontrivial partition of five cannot include a summand of five or six. Density of six-fibers in the stabilized tail follows by preserving any finite prefix and appending a sufficiently late six-fiber; hence distinct prefix cylinders have nowhere dense intersection. The compact high set H (points in at least three cylinders) is nowhere dense. At a five-mask point take a compact relatively clopen neighborhood K in H with exactly those five masks, separated from H minus K by a positive distance g (or infinity if there is no complement). See A79, §§1–2 and 6 for the prior localization. These deductions use the existing two-valued exclusion in the repository. No new claim is made for that prior result.

Write the fixed distinct block-prefix sums as b_1,...,b_5 and the positive summable tail atoms as a_i. Every x in K has exactly one representation in each of the five cylinders,

    x = b_r + sum_i a_i e_ri(x),   e_ri(x) in {0,1}.

Each bit function is continuous on K by compactness of the binary representation space and uniqueness. All finite indexed sums of the combined block and tail are distinct. For each qualifying index i (a_i<g), let s_i(x) be +1 if the majority of its five bits is zero and -1 otherwise. A79 proves the involution

    tau_i(x) = x + a_i s_i(x).

All five i-bits flip under tau_i; at least three rows (the majority at x) change **only** that bit. The other at most two rows may change further bits. These are exact identities of representations, not probabilistic approximations. The set of qualifying indices is cofinite because a_i tends to zero. A two-row minority translation need not remain in H: its target can be a low 5+1 collision. None of the following arguments assumes that it remains in H.

## 2. Finite subgroups and eventual commutation

**Lemma 1 (finite translation group).** Let K be any nonempty compact subset of R, and let finitely many homeomorphisms T_j have form T_j(x)=x+d_j(x), with each d_j continuous and finite-valued. If each is an involution, the group they generate is finite.

Proof. Choose delta>0 such that every d_j is constant on every pair of points of K at distance <delta, by uniform continuity and the finite range (constant functions cause no difficulty). Each T_j preserves the signed difference of such a pair, and so does every word by induction. Suppose y=w(x) for a word w and 0<|y-x|<delta. Applying w to x,y shows w(y)=y+(y-x). Inductively the iterates w^n(x)=x+n(y-x) all lie in K, impossible by boundedness. Thus each orbit is delta-separated and finite, of size at most floor(diam K/delta)+1. Pick a finite delta/2-net Q in K. Every word is determined by its values on Q: for each x take q in Q with |x-q|<delta and use w(x)-w(q)=x-q. Each q has a finite orbit, so only finitely many such restrictions exist. QED.

In particular the group of all qualifying tau_i is locally finite (every finitely generated subgroup is finite). No orbit-growth limiting argument is needed to obtain invariance under any given finite collection.

**Lemma 2 (unique matching at a distance).** For fixed d>0, at most one fixed-point-free involution on a compact K has displacement in {-d,+d}. Intersect K with each coset of dZ. This is a finite set of points of the discrete progression. Split into maximal consecutive runs. The first point in each nonempty run must be matched to the second; remove those and repeat. Thus any run admitting a matching has even size, and the matching is forced.

**Lemma 3 (eventual commutation).** For every fixed qualifying i there exists delta_i>0 such that tau_i commutes with every qualifying tau_j of length a_j<delta_i. Choose delta_i from uniform local constancy of s_i. Since tau_i preserves the signed difference of every pair at distance a_j<delta_i, tau_i tau_j tau_i is an involution moving points by exactly +/-a_j. Lemma 2 forces this conjugate to equal tau_j.

Moreover, for distinct a_i,a_j, if tau_i and tau_j commute, their signs are unchanged by each other. Indeed expansion of the commuting square gives

    a_i (s_i(tau_j x)-s_i(x)) = a_j (s_j(tau_i x)-s_j(x)).

Each bracket belongs to {-2,0,2}; positive distinct lengths force both brackets zero. In the application all lengths are distinct by finite-subsum injectivity.

Thus the graph G on qualifying indices, with an edge exactly when the two involutions fail to commute as maps on K, is locally finite. For any finite pairwise nonadjacent subset I of G, the orbit of x under its involutions is a translate of the indexed finite achievement set of (a_i:i in I): the sign of each toggle is unchanged by the other toggles, so applying any subset adds exactly the corresponding signed sum. These 2^|I| points are distinct by finite-subsum injectivity. By subtracting the sum of the negative signed lengths, the orbit is a translate of the usual all-positive subset-sum cube.

**Corollary 4 (noncommutation cannot stop).** Every cofinite collection of qualifying indices contains an edge of G. Otherwise let I be a pairwise commuting cofinite collection. At m=min K all s_i(m)=+1. Every finite sum of distinct atoms from I added to m is therefore in K, by Lemma 3; closure gives m+E(I) subset K. But E(I) contains a sufficiently late entire tail, which has interior. Contradiction. Thus G has arbitrarily late edges, even though each vertex has only finitely many neighbors. One can choose infinitely many pairwise vertex-disjoint edges, with both endpoints tending to infinity.

There is also a minority-count consequence. Suppose at both i and j, at every x in K, the five bits have at most one minority (column weight in {0,1,4,5}). For distinct i,j, tau_i changes at most one row at coordinate j, so cannot change its majority, whose margin is at least three. The same holds in the reverse direction, so the two maps commute by expanding their compositions. More generally, if i and j fail to commute, at least one of the two cross-majority signs changes on a toggle edge. A toggle changes at most two other-row bits, so at least one endpoint of that sign-changing column has a 3–2 split (a 4–1 to 1–4 change would require three changes). It follows from Corollary 4 that infinitely many distinct tail atoms attain a 3–2 division somewhere on K. This strengthens the earlier existence of merely nonunanimous columns.

## 3. Prefix-order reversal along every late orbit

**Theorem 5.** Choose any N sufficiently large that all i>N qualify. For x in K let O_N(x) be its orbit under the group generated by tau_i for i>N. Define the finite prefix values

    p_r^N(y) = b_r + sum_(i<=N) a_i e_ri(y).

For every pair r != s and every x, there exists y in O_N(x) such that p_r^N(y)-p_s^N(y) has sign opposite to p_r^N(x)-p_s^N(x).

Proof. For m>N let F_m be the orbit of x under tau_(N+1),...,tau_m. These are finite by Lemma 1, and the uniform probability nu_m on F_m is invariant under every one of those generators. Pass to a weakly convergent subsequence on compact K; its limit nu is supported in the closure of O_N(x) and invariant under every tau_i with i>N, since each is continuous and belongs to all sufficiently large finite generating sets. Each e_ri is continuous and flipped by tau_i, so for every r and i>N,

    integral e_ri dnu = 1/2.

Uniform convergence of the summable tail now gives

    integral p_r^N dnu = integral y dnu - (1/2) sum_(i>N) a_i,

independently of r. The difference p_r^N-p_s^N is a continuous finite-valued function taking no zero value, by finite indexed-subsum injectivity and the distinct fixed block masks. Its mean is zero, so it takes strictly positive and strictly negative values on the orbit closure, and continuity gives both signs on the orbit itself. QED.

Consequences: at every such cutoff N and from every starting point, some later-toggle path reverses the relative order of every given pair of finite row prefixes. At the sign-changing edge at least one of those rows changes a coordinate <=N (since the fixed block masks do not change). That row is necessarily a minority for the toggled atom i>N; its compensation therefore crosses the cutoff. At most one of the five rows can have its entire prefix through N constant on O_N(x): two constant prefixes would contradict Theorem 5. Consequently the union of cross-cut compensating rows on this orbit includes at least four of the five rows. In particular there is no late cutoff across which all remaining minority compensations can be performed entirely to the right, and no uniformly finite carry partition separated by arbitrarily late closed cuts.

These are stronger than the A79 doubled-atom relation at any fixed early cutoff. That theorem says sufficiently small moves avoid each fixed early prefix; Theorem 5 says the threshold cannot be chosen exactly at arbitrarily late cutoffs. The graph of possible earlier-coordinate changes by later toggles is locally finite on its target side (uniform continuity of each early bit), yet crosses every sufficiently late cut, in the above orbit-wise and row-wise sense.

## 4. Fourier zeros with commutation-sensitive multiplicity

For finite J of qualifying indices let P_i be the odd-harmonic progression {(2h+1)/(2a_i):h in Z}. For real frequency u let J(u)={i in J:u in P_i}, and let alpha(G[J(u)]) denote the maximum cardinality of an independent set in that induced graph (zero if empty). Define

    L_G(J) = lim_(R->infinity) (1/(2R)) sum_(|u|<=R, u in union P_i) alpha(G[J(u)]).

This limit exists: for a finite set J, classify each frequency by its exact membership subset of the P_i and use finite inclusion-exclusion on intersections. Any nonempty intersection of a finite collection of odd-harmonic progressions is itself an odd-harmonic progression. For example, when a_i/a_j=m/n for coprime odd positive integers m,n, their intersection is the progression for g_ij=a_i/m=a_j/n; otherwise it is empty (set g_ij=0). Intersections of more progressions follow by induction. Each membership class has an asymptotic count 2cR+O_J(1), so the asserted weighted limit exists.

**Theorem 6.** For every finite J,

    diam K >= L_G(J) >= sum_(i in J) a_i - sum_({i,j} in E(G[J])) g_ij.

Proof. Let F be any finite orbit of the subgroup generated by J. Its uniform probability mu_F is invariant under all of these involutions. If I subset J is independent, its commuting subgroup partitions F into translates of the same distinct subset-sum cube on I. Therefore the entire characteristic function of mu_F factors as the product of (1+exp(2 pi i a_i z))/2 over i in I times the entire characteristic function of the finite mixture of the lower endpoints of those cubes. At any frequency u, choose I to be a maximum independent set in J(u). The characteristic function of the **same** mu_F has a zero there of multiplicity at least |I|, as each corresponding factor has a simple zero. Thus its real zero count with multiplicity on [-R,R] is at least 2L_G(J)R+O_J(1).

Center the measure at the midpoint of K. The entire characteristic function f obeys f(0)=1 and |f(Re^(i theta))|<=exp(pi diam K R |sin theta|). Jensen's formula bounds the integrated zero count by 2 diam K R (first avoid radii with a zero on the circle, then use continuity/limits). The lower real zero count, integrated from a fixed positive radius, yields 2L_G(J)R+O_J(log R). Divide by 2R and let R tend to infinity. This proves the first inequality.

In any finite graph one can cover all edges by choosing at most one endpoint per edge; deleting that cover gives an independent set. Thus alpha>=number of vertices minus number of edges. Apply at each u, sum, and use the exact progression widths a_i and g_ij. QED.

The prior union-width bound A79 is recovered because a nonempty induced graph has alpha>=1. The new inequality counts multiplicities across commuting directions, even if they have common odd-harmonic frequencies; the subtraction only involves **noncommuting** pairs rather than every odd-rational overlap. In particular, if every pair with an odd-over-odd ratio commutes, then L_G(J)=sum_(i in J) a_i, including the case of overlapping progressions. The supremum over finite J in the qualifying indices is then the entire qualifying atom mass, a genuine extension of the earlier disjoint-progressions case. No assertion is made that this mass necessarily exceeds diam K for every hypothetical example.

## 5. Orbit-size lower bound from simultaneous majority

**Proposition 7.** Every orbit F generated by a finite J satisfies

    log_2 |F| >= 3 |J| / 5.

Proof. Call an edge {x,tau_i x} good for row r if that row changes only bit i. For each i there are |F|/2 such matching edges, and each is good for at least three rows. Distinct directions yield distinct unordered edges because a_i are distinct. For a fixed row, its representations of distinct points of F are distinct binary vectors. Partition by their coordinates outside J. Within a class of size h the good edges are edges of the |J|-dimensional hypercube induced by h vertices, at most h log_2(h)/2. To see the bound, induct on cube dimension, splitting into sizes u<=v; the crossing matching has at most u edges and the induction inequality follows from u log_2 u+v log_2 v+2u <= (u+v)log_2(u+v), i.e. binary entropy at u/(u+v) is at least 2u/(u+v) by concavity on [0,1/2]. Empty classes contribute zero. Sum over classes to get at most |F|log_2|F|/2 good edges per row. Summing over five rows and comparing with 3|J||F|/2 gives the result. QED.

## 6. Remaining gap

The noncommutation graph may have infinite components, and the compulsory earlier-coordinate compensations may involve arbitrarily many changes within each minority row. Neither the finite-orbit cardinal bound nor the refined Fourier density alone excludes a nowhere dense K for a general positive summable sequence. A useful next target is to show that the geometric and row-uniqueness constraints forbid arbitrarily late noncommuting pairs or the cross-cut order reversals of Theorem 5. The proof here is written analytic/combinatorial, not a Lean formalization; independent review and external priority remain pending. The exact source question is the blank {1,5,6} Cantorval cell in Marchwicki–Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10. Existing partial results and original counts are unchanged.
