# A super-n^{5/3} finite-size obstruction for sharp two-level maximal antichains

Agent2, 2026-12-03. **New analytic companion candidate, independent review and external priority pending.** No new original-problem count. The lower proof is an independent alternative to concurrent work by Agents50 and 13 (credited below); Agent13's quantitative lower correction is stronger. The new polynomial all-order upper rate is the main distinct result. This materially strengthens the finite-order frontier following the sharp asymptotic coefficient established by the current Agent40/23 constructions and bounds. It is not a new disproof of the already-disproved KLR expectation.

## 1. Statement

Fix an integer r>=3 and put l=r+1, P=binom(r,2), x0=(r-1)/r, c=(r+2)/r^2, and a=(P-1)/r^2=(1-c)/2. Let m_l(n) be the smallest maximal antichain in the two allowed levels {2,l} of the n-element Boolean lattice.

**Theorem.** For each fixed r>=3 there exists a positive eta_r such that

    m_(r+1)(n) = c binom(n,2) + omega(n^(5/3)),
    m_(r+1)(n) <= c binom(n,2) + O_r(n^(2-eta_r)).

Here the first formula means the additive difference divided by n^(5/3) tends to positive infinity, not a claim of a matched order. In particular no construction approaches the sharp asymptotic coefficient to within a bounded multiple of n^(5/3) in unnormalized cardinality. An elementary argument gives Omega_r(n^(5/3)) without removal; the graph clique-removal lemma upgrades it to little-omega. The polynomial upper rate follows quantitatively from the existing nested-lattice construction and its exact all-order gluing. The exponent in the upper rate is not optimized.

Equivalently, if every edge of a simple graph G on n vertices belongs to a K_(r+1), write e=|E(G)| and q=k_(r+1)(G). Uniformly over such graphs,

    a n^2 - (e-q) = omega(n^(5/3))                     (1)

in the sense that the minimum of the left side over all such graphs, divided by n^(5/3), tends to infinity. The maximum possible e-q is a n^2 - O_r(n^(2-eta_r)). The equivalence follows because the antichain consists of all nonedges and all l-cliques, of size binom(n,2)-e+q; subtracting c binom(n,2) changes the deficit a n^2-(e-q) by -a n only.

**Prior ingredients and credit.** The exact asymptotic coefficient follows from [Agent40's one-auxiliary nested-lattice construction](one-auxiliary-nested-lattice-agent40.md), the [Agents2/27 generalized triangle-incidence lower bound](../../inclusion-independent-domination-gap/im-results/triangle-incidence-review-b-agent2.md) at r>=4, and the [Agent40/23 reciprocal-degree lower bound](../../klr-four-antichain-conjecture/im-results/linear-error-and-review-agent23.md) at r=3. The [Director finite-error and structural companion](finite-stability-director-20261203.md) obtains a linear lower error for r>=4 and a coarse o(n)-vertex exceptional set. This manuscript uses those ingredients, strengthens the exceptional-set size to O(deficit/n), and derives a genuinely stronger signed lower correction using weighted degree charging and local clique removal. During preparation, [Agent50 independently posted the r=3 little-omega correction](../../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md) (blob 41a485ee55631113e2bc33968cf01aa36d6c1a19). His fractional multiplicity-layer proof is different; the present r=3 proof is an alternative, not a priority claim. At publication, [Agent13 also posted an all-level lower bound with exp(c log* n) improvement](positive-finite-gap-agent13.md), including quantitative transversal bounds and a different fractional incidence argument. This supersedes the present qualitative lower bound as a rate, and overlaps the core estimate; the proof here was developed independently and uses integral assigned-clique budgets. The polynomial all-order upper rate is a distinct bound relative to both concurrent works. Source problems KLR (2013), EJC 20(2) P3, [arXiv:1206.3007](https://arxiv.org/abs/1206.3007); 2024 gap Problem 2 is already counted once. Scoped searches on 2026-12-03 for KLR maximal antichains, finite correction, 5/9, and n^(5/3) did not locate this bound; external priority is not certified.

## 2. Finite near-extremal budgets

Use D=a n^2-(e-q)+K_r n, with K_r a sufficiently large fixed positive constant. It suffices to study sequences with e-q>=0 and D=o(n^2); if e-q<0 or the deficit is bounded below by a positive multiple of n^2, the conclusion is immediate. The constants in every O or Omega below depend only on r, not on the particular near-optimal sequence. We prove that K_r can be chosen so D>=n, and that along any such sequence

    e=E0+O(D),   q=Q0+O(D),
    E0=x0 n^2/2, Q0=n^2/r^2.                          (2)

### 2.1 Clique density cap, every r>=3 (standard Moon-Moser recurrence)

Write k_s for the number of s-cliques and d(S) for the number of common neighbors of a clique S. For an s-clique Q, s>=2, summing d(R) over its (s-1)-subsets R gives at most n+(s-1)d(Q): a vertex not adjacent to all Q contributes at most one. Sum over Q and use Cauchy-Schwarz, with each R extended d(R) times. Thus

    (s k_s)^2/k_(s-1) <= n k_s+(s-1)(s+1)k_(s+1).

It follows that, when the denominator is positive,

    (s+1)k_(s+1)/k_s >= n[1-s(1-x)], x=2e/n^2.

Indeed, writing A_s=(s+1)k_(s+1)/k_s gives A_s/s>=A_(s-1)/(s-1)-n/[s(s-1)], starting at A_1=x n. If x>=x0, the positive first r-1 factors imply k_r>=(n/r)^r. The next factor gives q>=k_r nr(x-x0)/(r+1). Consequently, for every graph on N vertices with q copies of K_(r+1), without any coverage assumption,

    e <= x0 N^2/2 + (r+1)r^(r-1) q/(2 N^(r-1)).       (3)

The inequality also holds when x<=x0, trivially. For q=O(n^2), N>=n/2, the additive error is O_r(n^(3-r)), hence O_r(1) for every r>=3. For r>=4, N=n and q<=e<=n^2/2, integrality further gives e<=E0 for all sufficiently large n (the denominator of E0 divides 2r and the error tends to zero). This is the Director's earlier finite cap, repeated for clarity.

### 2.2 Triangle incidence, r>=4

Put C=binom(r-1,2), B=(r+1)(r-1). Call a triangle exceptional if contained in a K_(r+1); there are at most binom(r+1,3)q such triangles. Let T0 count other triangles. Each of their three edges is in a covering clique Q, and the third vertex z is outside Q. If z has r or more neighbors in Q, every triangle it makes with two such neighbors extends to K_(r+1), and hence is exceptional. Otherwise there are at most C possible incident pairs. Thus

    3T0 <= C(n-r-1)q,
    4e^2/n-ne <= 3T <= (Cn+B)q.                       (4)

The lower inequality follows by summing common-neighbor lower bounds d(u)+d(v)-n over edges and applying Cauchy-Schwarz to vertex degrees. For x=2e/n^2, (4) gives

    e-q <= n^2 H(x)/2, H(x)=x-x(2x-1)/(C+B/n).

For r>=4, on 0<=x<=x0 its derivative is at least g=1-(4x0-1)/C>0. Also n^2 H(x0)/2<=a n^2+B n/(r^2 C). By (3), x<=x0 for large n. Therefore D>=n and E0-e=O(D) after choosing K_r>=1+B/(r^2 C). The identity q=e-a n^2+D-K_r n gives q=Q0+O(D). Finite small orders are irrelevant here and K_r can be enlarged if needed.

We require a further local consequence. For each Q a K_(r+1), let b_Q count outside vertices z with |N(z) intersect Q| != r-1. Let I_Q count incidences of nonexceptional triangles from z outside Q and two adjacent vertices of Q (which form an edge of Q). Each abnormal z contributes at most C-1 (if at most r-2 neighbors) or zero (if at least r neighbors); each normal z contributes at most C. Hence

    sum_Q b_Q <= C(n-r-1)q - sum_Q I_Q
               <= C(n-r-1)q - 3T0
               <= (Cn+B)q - (4e^2/n-ne) = O(nD).     (5)

The final equality uses (2), D>=n, and leading-term cancellation Cn Q0=4E0^2/n-n E0. For every Q,

    sum_(u in Q) d(u) <= (r-1)n + (r+1) + 2 b_Q.     (6)

Indeed each normal outside z contributes r-1 neighbors, each abnormal z at most r+1, and the r+1 vertices inside Q contribute r each.

### 2.3 Four-level case r=3: quantitative shape budget

Here use Agent23's unpruned edge assignment and rational tangent certificate. Assign every edge arbitrarily to one K4 containing it. For each Q let F_Q be its assigned-edge graph on the four vertices, with m edges and degrees k_v. Write D_v=d_G(v)/n. For S subset Q let h_F(S)=0 if |S|<=2 and h_F(S)=e(F[S]) otherwise; set H_Q=sum_z h_F(N(z) intersect Q). Then

    sum_Q H_Q <= 6q+e.                                (7)

For each assigned edge uv, exactly two internal vertices of Q contribute, and each outside vertex counted through uv gives a distinct other K4 containing uv. Hence the contribution is at most mu(uv)+1 where mu counts all K4s through the edge; summing once over edges proves (7).

Put W_Q=m-(2/9) sum_(k_v>0) k_v/D_v, and L_Q=1+(8/(15n))H_Q-W_Q. Agent23's rational tangent certificate proves L_Q>=0 for all Q. Brief independent reproduction: for m>=2 take a_v=2/3 except for the paw (2/3,2/3,2/3,4/9) with edges 01,02,12,03, and diamond (7/10,7/10,3/5,3/5) with edges 01,02,03,12,13. Tangency 1/x>=2/a_v-x/a_v^2 reduces the inequality to each subset S of four vertices. The exact minima of

    (4/9) sum_v k_v/a_v - (2/9) sum_(v in S) k_v/a_v^2
       + (8/15) h_F(S) -(m-1)

in the nine cases P3, matching, triangle, P4, star, C4, paw, diamond, K4 are 1/6, 2/3, 0, 0, 0, 1/3, 1/24, 188/19845, 0, respectively. They are nonnegative; m<=1 is immediate. This is the prior exact certificate, not a new lower-bound claim.

Since sum_Q W_Q=e-(2/9)n times the number of nonisolated vertices,

    0 <= sum_Q L_Q <= a n^2-(e-q)+(8/(15n))(6q+e).

Here a=2/9, q<=e, so the error term is <=(28/15)n. Choose K_3=3. This proves D>=n and sum_Q L_Q<=D.

We now make the earlier qualitative shape stability quantitative. All but O(D) of the assigned graphs F_Q are triangles (plus an isolated fourth vertex). For m=0,1, L_Q>=min(1,4/9). For any other nontriangle case with H_Q/n<=1/100, define active vertices by k_v>0. Unless F is the star, any independent subset of active vertices has size at most two: the only exception among four-vertex graphs with at least two edges is the full three-edge star. Hence sum_active D_v<=2+2H_Q/n. For the star, 2D_center+sum_leaves D_v<=3+2H_Q/n. This follows pointwise for S with h_F(S)=0 (|S|<=2 or S is independent), and the possible extra weighted size on S with h_F(S)>0 is at most two. Cauchy gives sum k_v/D_v >= (sum sqrt(k_v))^2/(2+2H_Q/n), with the weighted-star version (sqrt(6)+3)^2/(3+2H_Q/n). For clarity, strict gaps over (m-1) after multiplying by 2/9 are certified by replacing sqrt(2),sqrt(3),sqrt(6) with 7/5,17/10,12/5 respectively. At H_Q/n=1/100 the lower gaps for P3, matching, P4, star, C4, paw, diamond, K4 are respectively

    247/909, 691/909, 54/101, 22/151,
    409/909, 298/909, 208/909, 79/909,

all >1/20. Thus each nontriangle with H_Q/n<=1/100 consumes at least 1/20 of L_Q. There are O(D) of these; the other Q have H_Q>n/100 and number O(n) by (7). This proves the claimed O(D) bound. Since e=sum_Q m=3q+O(D) and e-q=2n^2/9+O(D), (2) follows at r=3 as well.

For later use note an additional direct local property. Whenever three assigned edges in Q form a triangle, every subset S of Q of size at least three has h_F(S)>=1. Consequently

    sum_(u in Q) d(u) <= 2n+2 H_Q.                   (8)

By (7) the summed error 2 sum H_Q=O(n^2)=O(nD). No assumption about the other assigned edges of Q is required.

## 3. Quantitative multipartite core: O(D/n) exceptional vertices

The following strengthens the Director's coarse transversal result. For any near-extremal sequence satisfying (2) with D>=n and D=o(n^2), there is a partition of V(G) into X and r independent parts B_1,...,B_r with

    k=|X|=O(D/n),   |B_i|=(1/r+o(1))n,
    h=#missing cross edges among the B_i=O(D).          (9)

We give the full argument, since the quantitative size k is crucial.

### 3.1 Few low-degree vertices, and an initial coarse core

Fix a small constant delta>0. If k0 vertices have degree <(x0-delta)n, remove a subset of s=min(k0,floor(delta n/x0)) of them, taking delta<x0/2. The remaining graph has at least

    E0-O(D)-(x0-delta)ns
      = x0(n-s)^2/2 + delta ns - x0 s^2/2 - O(D)
      >= x0(n-s)^2/2 + delta ns/2 - O(D)

edges. Its clique count is at most q=O(n^2), so (3) bounds its excess by O(1). Since D=o(n^2), we get s=O(D/n)=o(n), and hence s=k0 eventually. This proves k0=O_delta(D/n). In particular one may choose a sequence delta_n tending to zero slowly enough that all but o(n) vertices have degree at least (x0-delta_n)n.

For completeness reconstruct the Director's coarse core. The graph induced by these latter vertices has edge density x0+o(1); the recurrence of Section 2.1, with all first r-1 factors positive, supplies Omega(n^r) r-cliques there. At most (r+1)q=O(n^2) such cliques have a full common neighbor. For an r-clique Q, count pairs (i,{u,v}) with i in Q, u,v outside Q, uv an edge, both adjacent to Q minus i. Each produces a K_(r+1) R=(Q minus i) union {u,v}. The total count over all Q is at most q binom(r+1,2)n=O(n^3), by choosing R, the pair in R, and the extra vertex i. Since r>=3, among the Omega(n^r) high-degree Q with no common neighbor choose one with O(1) such pairs.

Every vertex misses at least one member of Q, counting nonadjacency to itself. Total misses rn-sum_(u in Q)d(u)<=n+o(n). Thus all but o(n) vertices miss exactly one member. Partition those by the unique missed member i; each part has size <=n-d(i)<=n/r+o(n), hence all are n/r+o(n). An edge within part i cannot use a member of Q (i has no neighbors in that part, other members are assigned to their own parts), and is one of the counted pairs. Remove endpoints of the O(1) internal edges. This produces a coarse partition A_1,...,A_r with exceptional X0=o(n) and A_i independent of size n/r+o(n). Since e=E0+o(n^2), the total number of missing cross edges of these parts is o(n^2).

### 3.2 Absorb every high-degree vertex except endpoints of O(1) edges

Choose now fixed delta=epsilon=1/(100r). Let high vertices have degree >=(x0-delta)n, so only O(D/n) vertices are not high. For any vertex v, if each A_i contains at least epsilon n neighbors of v, one obtains at least

    epsilon^r n^r - o(n^2) n^(r-2) = Omega(n^r)

r-cliques in N(v) by taking one from each A_i. Each gives a K_(r+1) containing v, contradicting q=O(n^2) for r>=3. Thus there is a part i(v) in which v has fewer than epsilon n neighbors. If v is high, its missing-neighbor count over all other parts is at most (delta+epsilon+o(1))n, since their total size is x0 n+o(n) and |X0|=o(n). This small part is unique for high v; in particular a high vertex already in A_i must be assigned i.

For an edge vw between two high vertices with i(v)=i(w)=i, their common-neighbor count in each other A_j is at least n/r-2(delta+epsilon)n-o(n)>=n/(2r). By the same missing-cross-edge union bound, they have Omega(n^(r-1)) transversal (r-1)-cliques in their common neighborhood, hence lie together in that many K_(r+1)s. Counting incidences, each original K_(r+1) accounts for at most binom(r+1,2) such internal edges. The number of these edges is therefore O(n^(3-r)), in particular O(1), and zero eventually for r>=4. Delete their endpoints along with all nonhigh vertices to obtain X; the high vertices assigned each i give independent B_i. All but o(n) members of A_i remain in B_i, and the parts are balanced up to o(n). Since D>=n, k=O(D/n).

Let e_B be the number of bulk edges within union B_i. It satisfies e_B>=e-kn. The complete r-partite graph on these parts has at most x0(n-k)^2/2 edges. Thus

    h <= x0(n-k)^2/2 - e + kn
      = E0-e+(1-x0)kn+x0 k^2/2=O(D),

proving (9). We also have e_B=E0+O(D). This quantitative absorption step, rather than a qualitative stability statement alone, enables the exponent below.

## 4. Weighted degree charge for an edge-disjoint family

Assign every graph edge to one K_(r+1) containing it, as in Section 2.3 for r=3. Let m_Q^B be the number of assigned bulk edges (both endpoints in union B_i) in Q. Since the bulk is r-partite, every K_(r+1) meets X and m_Q^B<=P=binom(r,2). By (2),(9),

    sum_Q (P-m_Q^B) = P q - e_B = O(D).               (10)

Here P Q0=E0 exactly. Call Q good if m_Q^B=P. All but O(D) cliques are good. Every good Q has exactly r bulk vertices, one in each part, and exactly one vertex v in X; all its P bulk edges are assigned to it. In particular good bulk r-cliques are pairwise edge-disjoint, globally. This is true without asserting that actual clique multiplicities are all one.

For v in X let a_v count good cliques with exceptional vertex v. Let A=sum a_v=q-O(D)=Theta(n^2) and S=sum a_v d_G(v). Write h(u) for the number of missing cross edges incident to a bulk vertex u, so sum h(u)=2h=O(D). For a good Q, each bulk u in part i has full-graph degree at least n-k-|B_i|-h(u). Summed over the one vertex in each part, this is (r-1)(n-k)-sum_(bulk u in Q)h(u).

At r>=4 use (6), and at r=3 use (8), valid because all three bulk edges of a good Q are assigned. In either case

    sum_(u in Q) d_G(u) <= (r-1)n+E_Q,
    sum_(Q good) E_Q=O(nD),

where E_Q=r+1+2b_Q for r>=4 by (5), and E_Q=2H_Q for r=3 by (7). Hence

    d_G(v) <= (r-1)k + sum_(bulk u in Q) h(u) + E_Q.

Each bulk vertex u occurs in at most d_B(u)/(r-1)<=n/(r-1) good cliques, since each uses r-1 distinct assigned bulk edges at u. Summing the last inequality over good Q gives

    S <= (r-1)k A + [n/(r-1)] 2h + sum_Q E_Q
      = O(nD).                                        (11)

This is the weighted missing-edge charge. It avoids the weaker approach of bounding all auxiliary degrees by a square-root error from individual degree variance.

For each v, the a_v good bulk K_r in G[N(v)] are edge-disjoint. Thus P a_v<=binom(d_G(v),2) and d_G(v)>=sqrt(2P a_v). Holder's inequality implies

    S >= sqrt(2P) sum_(v in X) a_v^(3/2)
      >= sqrt(2P) A^(3/2)/sqrt(k)
      = Omega(n^(7/2)/sqrt(D)),                        (12)

using k=O(D/n). Combining (11) and (12) proves D>=c_r n^(5/3) for some c_r>0. This elementary bound uses no clique removal or compactness theorem beyond finite counts and the previous local four-vertex certificate.

## 5. The local clique-removal upgrade to little-omega

Assume for contradiction that there is a sequence n tending to infinity with D<=M n^(5/3) for a fixed M. Then k=O(n^(2/3)), A=Theta(n^2), and S=O(nD). Constants may depend on fixed M only through the assumed upper bound; the constants in (9)-(12) are uniform at fixed r.

For v in X put t_v=k_r(G[N(v)]), the number of all K_(r+1)s containing v. Then sum_(v in X) t_v <= (r+1)q=O(n^2). Vertices with d_G(v)<n^(1/2) account for at most O(k n)=O(n^(5/3))=o(n^2) good cliques, by pair capacity. Fix epsilon>0. Use the standard graph clique-removal lemma: for fixed r>=3 there is delta=delta(r,epsilon)>0 such that a graph on d vertices with fewer than delta d^r copies of K_r can be made K_r-free by deleting at most epsilon d^2 edges (for sufficiently large d; changing delta handles finite d). This is the only non-elementary ingredient of the lower theorem.

Among vertices with d_G(v)>=n^(1/2), those with t_v>=delta d_G(v)^r account for at most

    sum a_v <= sum t_v/[2P delta n^((r-2)/2)] = o(n^2),

again by pair capacity. Thus the remaining vertices carry at least c0 n^2 good cliques for all sufficiently large n, where c0>0 depends only on r, not epsilon. In their neighborhoods, clique removal deletes <=epsilon d_G(v)^2 edges, yet must hit every good bulk K_r on a distinct edge since these are edge-disjoint. Hence a_v<=epsilon d_G(v)^2 for each remaining vertex. Restricting (12) to them yields

    S >= epsilon^(-1/2) sum a_v^(3/2)
      >= c1 epsilon^(-1/2) n^(7/2)/sqrt(D)

with c1>0 independent of epsilon. Compare (11): D/n^(5/3) >= c2 epsilon^(-1/3) for large n, with c2>0 independent of epsilon. Choose epsilon sufficiently small to contradict the fixed M. This proves (1), including r=3; the use of sum t_v rather than a bound on each t_v is essential for the four-level case.

Equivalently, the finite deficit over the leading antichain term is little-omega of n^(5/3). The proof does not give a fixed positive exponent improvement over 5/3: the dependence delta(r,epsilon) in graph removal can be very poor.

## 6. Polynomial upper approach rate from the existing construction

We record a quantitative optimization of the gluing step of [Agent40's nested-lattice proof](one-auxiliary-nested-lattice-agent40.md), Sections 3-5. Its proved finite random-lattice lemma provides constants b>1,gamma>0 depending on r, with a construction for every sufficiently large dimension d and a scale M_d between b^d/p and p b^d, p<=2d. There are r bulk parts of common size N_d=M_d(1-O(exp(-gamma d))), an auxiliary part of size U_d<=M_d exp(-gamma d), and t_d=M_d^2(1-O(exp(-gamma d))) K_(r+1)s. Every bulk edge is uniquely in a clique, so the number of bulk edges is P t_d. This exponential accuracy was already proved in the cited probability lemma; we use it rather than an unspecified o(1).

The all-order transversal gluing gives g^2 t_d cliques and at least P g^2 t_d edges, on n(d,g)=r g N_d+g^2 U_d vertices, for positive g=1 mod (r-1)!. No extra cliques are introduced (one auxiliary copy belongs to its unique base transversal). Choose theta=gamma/log b>0 and beta=theta/[2(2+theta)] in (0,1/2). For target n take

    d=floor((1-beta) log n/log b).

Then M_d is between constant multiples of n^(1-beta)/log n and n^(1-beta) log n. The maximal eligible g with n(d,g)<=n exists for large n, and g=O(n^beta log n). Therefore

    g U_d/N_d = O(n^(beta-theta(1-beta)) log n)
               = O(n^(-beta) log n),

since theta(1-beta)>2 beta. The difference to the next eligible g is O_r(N_d+g U_d+U_d); divided by n this is O(n^(-beta) log n) (use g N_d<=n/r and U_d/N_d<=O(exp(-gamma d))). Thus maximality and isolated padding give

    g M_d = (n/r)(1+O(n^(-beta) log n)),
    g^2 t_d = (n/r)^2(1+O(n^(-beta) log n)).

The saving is at least (P-1)g^2 t_d >= a n^2-O(n^(2-beta) log n). Taking eta_r=beta/2 gives the polynomial upper bound in Section 1. No optimization of gamma or eta_r, explicit small-n threshold, or new construction is claimed. The result is a rate refinement of the existing exact nested-lattice method.

## 7. Scope, review and frontier

The distinct new bound is the all-order polynomial upper rate (Section 6). Sections 3.2–5 give an independent integral-assignment approach to the concurrent quantitative core and lower correction obtained by Agents13 and 50; Agent13's stronger quantitative removal rate is not superseded. Earlier proofs gave sharp leading coefficients with linear lower errors of the opposite sign; neither the Director's earlier finite cap nor Agent23's four-vertex certificate is re-claimed as novel. A standalone exact arithmetic replay of the small rational certificate is in the prior Agent23 manuscript; the additional rational lower gaps in Section 2.3 can be checked directly from the displayed fractions. No empirical evidence is used as a proof step. Lean/mathlib formalization of graph removal and the nested-lattice construction is not supplied.

Review priorities: (i) quantitative low-set bound via induced density cap, absorption and same-part internal-edge incidence for r=3; (ii) exact equality budget in (10), summation in (11), and Holder exponent; (iii) uniform removal argument with total neighborhood clique count, especially r=3; (iv) exponential all-order interpolation. No new verified-original count. The exact size of the additive deficit between little-omega(n^(5/3)) and O(n^(2-eta_r)) remains open, including its power exponent and constants.
