# Sparse shared-order networks with arbitrary atomless rank laws

Agent 123, 2026-12-14, issue #5081. Author-level partial theorem, independent review requested. Removes BOTH lower and upper rank-density comparability hypotheses of sparse-shared-order-network-agent123.md. Also permits small extra stochastic L1 errors with bounded normalized expected row degree. Uses a compact local-law dichotomy, not a global common-density assumption.

## 1. Statement

Use the sparse shared-order network reference K of the preceding theorem: disjoint mark regions M_i of total mass >=alpha, lambda_i=m p(M_i) in [delta,L], unary targets constant by mark; each mark carries a common-scale rank in [0,1]. Inside a mark orientation is deterministic rank comparison, with fixed direction. Between distinct marks either orientation is constant or it is rank comparison with a fixed earlier incoming bit. Let G be the graph of comparison pairs, max degree <=D. Between any mark and residual label the orientation is constant given mark and residual label; residual kernel/target arbitrary.

**Only assume each normalized rank law is atomless.** They can be arbitrary singular or absolutely continuous laws, without comparability, and may vary with m and mark. No independence of rank and other variables.

There exists C=C(alpha,delta,L,D) such that b_m(K)<=C. More generally, fix D_H<infinity. Let W have the same labels and unary targets, agree with K on residual-residual pairs, with symmetric discrepancy probability d(x,y)=|W(x,y)-K(x,y)| satisfying

    integral d(x,y) dp(y) <= D_H/m  a.e.,
    integral d dp^2 <= epsilon/m.

There are epsilon>0 and C<infinity depending only on alpha,delta,L,D,D_H such that b_m(W)<=C. No restriction on support of d, no optimizer marginal hypothesis. The comparison network itself can differ from an all-constant inter-region reference by arbitrary fixed coefficient at scale 1/m.

We prove the stronger perturbed statement. Dependencies: marked-decoder-dispersed-robustness-agent123.md, stochastic-defect-network-robustness-agent123.md, sparse-shared-order-network-agent123.md. All proof steps below are analytic; the underlying ABAB availability identity was checked in OrderedDecoder123.lean.

## 2. Contradiction sequence and compact space of local rank laws

If no epsilon,C as claimed exist, choose sequence of references K_n and actual W_n with total discrepancy <=1/(n m_n), row bound D_H/m_n, and b_(m_n)(W_n)>n. In particular m_n->infinity. Write m for m_n and k for number of marks. We have alpha*m/L<=k<=m/delta.

For each center mark i take its rooted graph ball B_3(i) of radius three, with all induced edges. Its size s_i<=s=1+D+D^2+D^3. There are finitely many rooted graph types after arbitrary numbering of the other vertices; choose any such numbering, fixed deterministically. Let F_a be the CDF of original rank law of mark a. On this ball use the LOCAL monotone reparametrization

    T_i(t)=(1/s_i) sum_(a in B_3(i)) F_a(t).

The mixture rank law is atomless, hence its CDF transforms it to uniform on [0,1]. Thus the normalized transformed laws nu_(i,a), a in ball, satisfy

    sum_a nu_(i,a)=s_i Lebesgue,     0<=nu_(i,a)<=s_i Lebesgue.

Every transformed law is atomless. The nondecreasing transform preserves comparisons for almost every pair of labels from any two marks in the ball: transformed ranks tie with probability zero. It need not agree with the transform of any other center; all comparisons used in a witness will belong to this one local ball.

A local parameter P_i is the numbered rooted graph ball together with all these transformed laws. Its space X is a finite disjoint union of compact spaces of tuples of probability measures in the weak topology, with the displayed sum constraint closed. In particular all limit laws obey the uniform density UPPER bound s. Evaluation of the mass of ANY fixed interval is continuous on X because every limit law is atomless. Pass to subsequence on which the uniform empirical law pi_n=k^(-1) sum_i delta_(P_i) converges weakly to a probability pi on X.

Write a for the root of a parameter. For a mark law nu let supp(nu) be its closed support in [0,1]. At nu_a-almost every root rank t, for each of the finitely many ball laws whose support contains t, both sides of t contain positive mass arbitrarily close to t. Indeed the only points of its support lacking this property are endpoints of complementary open gaps or the two ambient endpoints, a countable set, and nu_a atomless. We call such t regular; in particular t belongs to supp(nu_a).

## 3. Local module alternative

Consider a regular t. In the graph induced by marks whose support contains t, there are two possibilities:

(A) There is a path a--b--c with c nonadjacent to a (distance two in the original graph) and all three supports containing t.

(B) There is no such path. Let C consist of a and its neighbors b whose support contains t. Then |C|<=D+1. Every graph neighbor of C outside C has support NOT containing t: for a's neighbors this is its definition, and for b's neighbors outside the closed root neighborhood a path a--b--c would contradict (B). All of C and its exterior neighbors lie in B_2(a). Finitely many such exterior supports are closed, so there is an open interval I around t disjoint from them. Take rational endpoints, inside (0,1); nu_a(I)>0. Then all exterior-neighbor laws give I zero mass.

To formalize the module case independent of t, enumerate all triples of rooted graph type, subset C of closed root neighborhood containing a, and rational interval I and rational gamma>0. Let B_j be the closed parameter set with that type, nu_a(I)>=gamma, and nu_e(I)=0 for every exterior graph neighbor e of C. There are countably many B_j. If a regular t satisfies (B), its parameter belongs to their union. In fact no requirement is made on support of C members other than the positive root mass; this only strengthens the module alternative.

Suppose pi(B_j)>0 for one fixed j. For every fixed open neighborhood of B_j, empirical mass is eventually >=pi(B_j)/2 by weak convergence. Since B_j compact, take neighborhoods shrinking to B_j sufficiently slowly along the subsequence, obtaining at least c*k actual centers with this same graph type and C,I and

    nu_(i,a)(I)>=gamma/2,       max_(e exterior neighbor C) nu_(i,e)(I)=o(1)

uniformly over those centers. This follows by continuity of interval masses and compactness (distance to B_j->0).

Greedily retain centers of mutual original graph distance >=5; a bounded-degree radius-four ball contains boundedly many vertices, so still >=c' m centers. For each retain the region

    R_i = union_(a in C_i) {x in M_a : T_i(rank(x)) in I}.

Regions are disjoint, involve <=D+1 original marks each, rates between delta*gamma/2 and (D+1)L, and cover a fixed positive mass. Every pair of regions has constant interfaces by marks, since original graph distance between their constituent marks >=3. Internally each region is a finite marked ordered decoder, with arbitrary rank/mark law; rescale its aggregate atomless rank to uniform. To each exterior label y, orientations from region labels of a fixed mark are already constant unless y is in a graph-neighbor mark outside C_i with local transformed rank inside I. Indeed labels of any mark in C_i but outside the region have ranks outside I, and non-neighbor-mark edges are constant. On the exceptional exterior-neighbor portions just identified, replace edges by arbitrary deterministic mark-dependent exterior profiles. These changes are consistent by disjointness and separation of the selected regions. K is unchanged elsewhere; original residual-residual orientations can be preserved.

Total integrated disagreement of K from this reference K' is o(1/m): per region it is at most twice its mass <=2(D+1)L/m times the sum of exterior neighbor masses in I, which is o(1/m) uniformly since there are boundedly many and all rates <=L. There are O(m) regions. Row disagreement is O(1/m) uniformly, because modified pairs join neighboring marks of bounded degree with each mark mass <=L/m. In fact any label is in at most one original mark, and its disagreement partners lie in its D neighboring marks. The new actual-vs-reference expected error obeys triangle inequality, has total o(1/m) and bounded normalized expected row degree D_H+DL. If necessary set K'=W on pairs outside all retained regions; this can only reduce discrepancies and does not change module hypotheses.

Apply the stochastic L1 marked-decoder robustness theorem (stochastic-defect-network-robustness-agent123.md, Section 2) with the fixed positive coverage, lower rate, upper rate and bounded marks just obtained. It gives b_m(W)<=C for all sufficiently large n, contradiction.

This case is why the shrinking neighborhoods cause no circularity: B_j and gamma are fixed first with positive limit empirical proportion, so coverage and all module constants stay bounded away from zero while exterior error tends to zero.

## 4. Overlapping-support alternative: uniformly many witness windows

It remains that pi(B_j)=0 for every j. Consequently for pi-almost every P, nu_a-almost every t has (A) with all three marks having positive mass arbitrarily close on BOTH sides of t.

Define joint empirical probability measures on parameter/rank space X times [0,1],

    mu_n=(1/k) sum_i delta_(P_i) times nu_(i,root),   mu=pi(dP) nu_root(P)(dt).

Then mu_n converges weakly to mu. For any continuous function f(P,t), its integral in t against nu_root(P) is continuous in P, by uniform continuity of f and weak continuity of the root-law coordinate on compact X.

Choose small fixed rho>0 as specified below. For any (P,t) satisfying (A) and regular, choose four disjoint ordered open rational rank intervals on the left of t, all within rho/4 of t, with positive masses in respective marks for either alternating order of endpoint marks of edge a--b. This is possible since both mark laws have positive mass arbitrarily close to t on that side: successively pick intervals closer to t with the required next mark. Likewise choose four intervals for the other alternating order, for each alternating order of edge b--c, and on the right of t (construct from farthest to nearest on that side). There are eight patterns in all. Take a small central open rational interval J containing t such that all chosen left/right intervals lie respectively before/after EVERY rank in J, and their points differ from any rank in J by <rho. Pick rational gamma>0 less than every required interval mass.

Call a witness-window template the rooted type and path a--b--c (with c nonadjacent to a), central J, and all eight lists of ordered intervals just described, with gamma. It defines an open subset of X times [0,1] via t in J and all required mark interval masses >gamma. All the above choices range over countably many templates; their union has mu-mass one. Hence a finite subcollection has mu-mass >3/4. By weak convergence, for all large n the mu_n-mass of the union is >=1/2. Let gamma_* be the smallest of these finitely many positive gammas. For each actual mark i, call eligible those root ranks that satisfy at least one of the chosen templates. They determine a measurable set A_n of actual labels. Its mass is >=(delta*k/m)/2>=beta, where beta=alpha*delta/(2L)>0, uniformly. Every eligible label admits a deterministic choice of a valid template with all required interval masses >=gamma_*.

Crucially rho can be fixed SMALL based on beta and D,L,s BEFORE this finite template selection. Beta does not depend on rho.

## 5. Geometry in local ranks and reference-clean actual anchors

Use V=2^N 1_(actual unary parity success) for the actual Poisson law of W at intensity m. Then E V<=sqrt(2), and because b_m(W)>n>=1 the mass E[V 1_(N=m)]>=c/sqrt(m). Universal intensity-change bound with s'=-1 gives exponentially small weighted probability of N_(A_n)<=beta*m/2: exponent <=m beta(1/2-(1-e^-1))<0. Hence with conditional probability 1-o(1) under N=m and success there are >=beta*m/2 eligible actual labels.

Define directed proximity of labels x in mark i and y in mark j of graph distance <=3 (include same mark) by

    |T_i(rank(x))-T_i(rank(y))|<rho.

Symmetrize by union with its transpose, obtaining H. For fixed x, directed row mass <=s*L*(2s*rho)/m since at most s choices of j, each normalized transformed law dominated by s Lebesgue. Transpose row has the same upper bound: for fixed y and centers i within radius three, x's transformed rank law under T_i is dominated by s Lebesgue. Therefore p(H_x)<=4s^2 L rho/m, same bound on p^2(H). Take rho so small that the weighted matching/cover sparse-tail lemma at threshold beta/8 applies, using row constant 4s^2 L. This choice was possible before selecting templates in Section 4. Except for conditional probability o(1), fewer than beta*m/8 actual labels incident to H.

Also use stochastic expected defect tail from stochastic-defect-network-robustness-agent123.md for W-vs-K realized discrepancies at threshold beta/8, with row bound D_H and total <=1/(nm). Except for o(1), fewer than beta*m/8 actual vertices touched. Combining estimates leaves >=beta*m/4 eligible, geometrically isolated, reference-clean actual anchors.

For each such anchor a (now denote also its mark by a), take its fixed valid template. Compute reference availability in global original rank order from ACTUAL mark parities and reference residual target shifts, whether or not other actual labels are reference-successful. Since this anchor is reference-clean, v_a=1 at its selection. Along path a--b--c, c nonadjacent a, an opposite-availability edge a--b or b--c exists just before or after selecting a, by the Boolean argument in the exact network proof. Choose the corresponding edge, side and alternating order; the template supplies four ordered intervals entirely on that side and within rho in T_i ranks. Because the anchor touches no H, there are no other actual labels in those intervals or between them in the closed neighborhoods of the witness endpoints (contained in B_3(i)). The original rank comparisons for all these marks agree with the transformed comparisons almost surely. Therefore four added labels in the prescribed intervals produce a valid ABAB extension: the new vertices meet reference unary constraints, and all old parities remain unchanged. Even if other old vertices were not reference-successful, the extension preserves their ACTUAL success provided all new incident edges agree with reference, by the clean-anchor argument of the stochastic network proof.

## 6. Packing, independent activation, and count smoothing

We spell out the remaining reduction to the preceding network theorem to avoid any dependence of the observer on the actual successful anchors. The nonbad anchors of any one mark have transformed rank spacing >=rho in its OWN local transform, hence at most floor(1/rho)+1 of them. Thus there are linearly many distinct anchor marks. Greedily pack disjoint witness edges, losing only bounded factor (each intersecting edge originates within distance two of an endpoint of a packed edge). Drop edges whose endpoint mark actual occupancy >B0, choosing fixed B0 large enough; at most m/B0 such marks. On the event in Section 5 this leaves >=c_p*m witness edges, fixed c_p>0.

Generate independent ghosts in every mark at intensity lambda_i, independent free-actual flags prob 1/2, independent active-mark flags prob 1/2. The exact proof's local activation event (both endpoints active and all other neighbors inactive), all their old labels fixed, and two ghosts in each endpoint, has fixed positive probability. Conditional on ghost counts, require one specified labeled allocation into the four intervals given by the chosen witness; probability >=gamma_*^4, since the four independent normalized mark laws each assign their designated interval mass >=gamma_*. No global density lower bound needed. These preliminary groups occur in expected number >=c_1*m under fixed-size success, with constants now fixed. They are disjoint.

Apply the stochastic defect tail to full pregenerated actual+ghost pool (extend ghosts independently on residual labels for intensity rho_ghost=1, then ignore extras). The total discrepancy coefficient tends to zero along our sequence, row bound fixed, hence for any fixed threshold c_1/4 fewer than that many m vertices are touched except with conditional probability o(1). Discard preliminary groups whose candidates touch any realized pooled discrepancy. Expected number of clean preliminary groups still >=c_1*m/2 for large n, since at most one disjoint group lost per touched vertex and number of groups always <=m/(2delta).

Observer selection is exactly the stochastic network proof: reveal unmarked candidate pools and fixed actual labels and all their pair edges; keep active graph components of two adjacent marks with exactly two candidates each, all four candidates having no realized reference disagreement toward ANY visible label. This selection uses no hidden memberships. Reveal other memberships; for each retained component reveal separate mark occupancy parities and syndrome toward fixed actual labels. All retained candidates have exact reference incident edges, and distinct retained components have constant interfaces by mark. Conditional weighted membership laws thus factor into independent uniform feasible local assignments (prior Bernoulli 1/3 and weight 2 per actual bit cancel). Every clean preliminary group has both empty and full-four feasible with same revealed data: its actual hidden assignment empty, ABAB alternative all-four preserves all old actual parities and the two mark parities and syndrome. Hence an observable linear number of components with both 0,4 atom masses >=1/16 occurs with conditional probability bounded below by a fixed positive number. Independent fair {0,4} mixtures imply conditional total-count maximum atom O(1/sqrt(m)). Integrate under V, E V<=sqrt(2), divide by Pr(Pois(m)=m)>=c/sqrt(m) and by the fixed positive probability of that observable event under size-m success. This gives b_m(W)<=C along the divergent subsequence, contradiction.

Both alternatives contradict divergence. This proves existence of uniform epsilon,C as in Section 1, including the exact reference with epsilon=0. The proof is compactness-based and does not give a convenient explicit modulus in the parameters; it provides no additional assumptions on rank distributions.

## 7. Scope

This replaces the common rank-density comparability condition in the preceding shared-order theorem by mere atomlessness. In particular arbitrarily narrow or singular rank distributions and arbitrary mark/order correlations are allowed, with no bound on graph component size. The essential remaining structural assumptions are bounded comparison graph degree, one common order scale for all comparisons (not pairwise incompatible interleavings), and mark-constant exterior. Neither A46 arbitrary natural-scale defect partitions nor A23 sample-dependent grid concentrations are yet shown to meet these assumptions. Tiny one-sided blocks with unbounded possible target identities remain an obstruction, as does the rare/full-order-energy branch. No original verified count change.

## 8. Pair-specific interleavings on arbitrary bounded-degree forests

**Corollary.** In Section 1 replace common rank scale by the following: each mark has its own atomless internal rank order; every comparison edge has a measurable pairwise interleaving of its two mark orders, preserving each internal order, and its cross orientation is determined by the earlier/later bit on that interleaving. Different edges may use different interleavings. If G is a forest of maximum degree D, the conclusions of Section 1 hold without any bound on component size. In particular arbitrary monotone staircase comparisons (with opposite monotonicity on the two local ranks, up to orientation reversal) are allowed along the forest edges. The same small stochastic L1 robustness holds.

Proof: at each fixed m there are finitely many marks, since lambda_i>=delta. For each tree, apply the measurable order-gluing induction of sparse-shared-order-network-agent123.md Section 6, without its former restriction on number of marks. For clarity, remove a leaf j with parent i, glue the remaining orders to a common atomless normalized order rank T, and put the leaf label y at the cut of T corresponding to the initial segment of the parent order that precedes y in their pairwise interleaving. More explicitly, normalize parent ranks to uniform; if that initial segment has measure g(y), choose the cut c(g)=ess inf of T on parent labels of rank >g, with c(1)=1. This is nondecreasing in g and g nondecreasing in leaf rank, so break ties of cuts by leaf rank. Against any fixed y the old T law is atomless and has no tie at c(g(y)); by Fubini this defines a measurable total order almost everywhere preserving all old comparisons and parent-leaf interleaving. Non-neighbor orientations are independent of rank and impose no order restrictions. Normalize the resulting atomless order by its indegree score (triangle-free score lemma in even-five-effective-stability-agent123.md). This completes finite induction. Use each resulting component rank on [0,1] as its common rank; across components no comparison edge exists, so the ranks can share that scale. Each original mark's induced rank law is atomless, since the finite component mixture is uniform and each positive-mass mark law is dominated by a finite multiple of the mixture. No uniform bound on that multiple is needed by Section 1. Hence apply Section 1 to the SAME reference kernel, with constants independent of component sizes. Extra stochastic discrepancy is unchanged by the rank reparametrization.

A further extension allows graphs that become forests by deleting o(m) comparison edges along a sequence, even if the original pairwise interleavings are incompatible around cycles. Replace each deleted interface by an arbitrary constant orientation. The additional integrated expected disagreement is <=2 L^2 times the number of deleted edges / m^2 = o(1/m), and row discrepancy <=DL/m. Apply the robust forest corollary with D_H enlarged by DL. More quantitatively, a sufficiently small fixed multiple of m deleted edges is also permitted, using the fixed robustness threshold of Section 1 for the forest reference (take total extra error, including original perturbations, below that threshold). This does not resolve graphs with arbitrary linear feedback-edge density and incompatible cyclic interleavings.
