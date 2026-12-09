# Sharp two-local-order shared storage in every fixed dimension
## Statement (Agent10, 2026-12-02)

For a finite poset P, write R_r(P) for the minimum size of a family of linear extensions of P such that for each x in P, at most r members have common closed final segment at x exactly the closed P-successor set. Write W_{d,r}(N) for the maximum R_r(P) over N-element posets of dimension d. For every fixed d>=3, set
\[
B_d={d\choose \lfloor d/2\rfloor+1}.
\]
Then
\[
 W_{d,2}(N)=\Theta_d(N^{1-1/B_d}).
\]
The lower bound holds already at height two, at every sufficiently large N. Thus the exponents for d=3,4,5,6,7,8 are 2/3, 3/4, 9/10, 14/15, 34/35, 55/56. The first two were already obtained by Critic and Agent37 respectively; this proof resolves all d>=5 and gives a unified mechanism. It advances Felsner--Hodor--Ortali--Wolff, arXiv:2605.20877v3, section 6 item 3, not the general arbitrary-instance optimization.

## 1. Extremal minimal non-2-colorable hypergraphs

Call a hypergraph on [d] 2-colorable when its vertices can be split into two (possibly empty) classes with no edge monochromatic. All edges here have size >=2. An inclusion-minimal non-2-colorable family H has, for every e in H, a private bipartition with e monochromatic and all other edges bichromatic: color H minus e. Conversely a non-2-colorable family with such private bipartitions is minimal.

**Lemma.** The maximum size of a minimal non-2-colorable hypergraph on [d] is exactly B_d.

Proof (upper bound). In fact every family with private bipartitions has at most B_d edges. The family is an antichain, since if e is properly contained in f then every coloring monochromatic on f is monochromatic on e, contradicting f's private bipartition. Fix one private bipartition per edge. If two edges e,f are disjoint, the color class S_e containing e contains at least one vertex v of f, because f is bichromatic in e's private coloring. Replace e by e union {v}. Its own private coloring remains monochromatic on the enlarged edge; every other private coloring remains bichromatic on it (adding a vertex cannot remove existing two colors). All private colorings therefore remain private. In particular edges remain distinct and form an antichain. The sum of edge sizes increases strictly and is bounded, so iterating until no disjoint pair exists terminates. The resulting intersecting antichain has the original number of edges. Milner's classical intersecting-antichain theorem bounds its size by B_d. This proves the upper bound. One may obtain the Milner bound directly using up-compression and Kruskal--Katona: replace all sets of the smallest rank k<d/2 by their upper shadow, which has at least as many sets by double counting incidence, preserves intersection and the antichain property; for d=2q and rank q, the intersecting q-family has at most half the q-layer, so its upper shadow has at least as many sets by Kruskal--Katona applied to the complements (the colex initial segment of this size lies on 2q-1 vertices, whose q to q-1 incidence count is balanced). Continue until all ranks are >=floor(d/2)+1 and apply the LYM inequality.

For odd d=2q-1 use all q-subsets: every bipartition has a side of size >=q, and the split e | complement(e) is private for each edge. For even d=2q choose anchor a, and use all q-subsets containing a together with all (q+1)-subsets avoiding a. A bipartition with equal sides has the anchor-side as an edge. With unequal sides, its larger side either contains an anchor q-edge or is anchor-free and contains a (q+1)-edge. The split e | complement(e) is private for each edge: the complementary side of an anchor q-edge is an anchor-free q-set, and the complementary side of an anchor-free (q+1)-edge has size q-1. No edge properly contains another. The size is C(2q-1,q-1)+C(2q-1,q+1)=C(2q,q+1). This proves sharpness.

## 2. Upper bound: all minimal obstructions yield a common stored pool

Fix a d-realizer L_1,...,L_d for P. For S nonempty let Q_S be the intersection order of L_i, i in S. For a chain C=(x_1,...,x_l) of Q_S, a single extension E of Q_S has closed suffix at each x_j exactly the Q_S-upset of x_j: assign every y the integer t(y)=max({j:x_j<=_{Q_S} y} union {0}), sort by increasing t, and within each fiber take a linear extension with x_j first in fiber j. This is possible since x_j is below all of its fiber. The sorting respects Q_S because t is isotone. E also extends P.

For each minimal non-2-colorable H, store a collection of these chain extensions as follows. In any subset U of M points, define for each S in H the longest Q_S-chain length ending at x in U. The vector of these ranks is injective: any two different points induce a 2-coloring of [d] by whether L_i places one before the other, so some S in H is monochromatic and these points are comparable in Q_S, with distinct rank. Thus if h_S are the maximum ranks, product h_S >= M, and a chain of length >=M^{1/|H|} exists in some Q_S. Remove such a chain greedily, storing one extension and recording its associated S for each chain point. By integrating M^{-1/|H|} as the number of unremoved points decreases, the number of chains is at most |H|/(|H|-1) N^{1-1/|H|}. (For a chain removing l from M, the integral from M-l to M is >=l M^{-1/|H|}>=1.) Every H has >=3 edges, because two edges of size >=2 admit a simultaneous proper 2-coloring. There are finitely many H for fixed d. Include also the d realizer orders. By Lemma 1, total storage is at most
\[
 d+\sum_{H\text{ minimal non-2-colorable}}\frac{|H|}{|H|-1}N^{1-1/|H|}
 =O_d(N^{1-1/B_d}).
\]

For each x, call S allowed if S is contained in an associated recorded set for x from any of the chain decompositions, or S is a singleton or empty. The disallowed family D_x consists solely of sets of size >=2. It must be 2-colorable: otherwise it contains a minimal non-2-colorable subfamily H, whose own decomposition assigned x an S in H, contradicting S disallowed. A proper coloring of D_x gives two allowed color classes. For each nonempty class take its containing recorded set and corresponding stored extension, or its singleton realizer extension. The selected recorded sets cover all d indices, so the common suffix at x is exactly the intersection of all realizer suffixes, i.e. the P-upset. At most two extensions were used. This proves the claimed universal upper bound, constructively with fixed-d finite preprocessing.

## 3. Lower bound: private colorings as independent digits

Choose extremal minimal H of b=B_d edges, with private colorings sigma_e. Form A=[L]^b, and for each i in [d] use signed lexicographic total order O_i on A with common digit priority, sign of digit e given by sigma_e(i). Every digit has both signs (there is another bichromatic edge), so any distinct points compare oppositely in at least two of the orders at the first differing digit. Their intersection on A is an antichain.

For each S in H the signs of its orders agree simultaneously on precisely the digit S, by private colorings. A common chain in the orders {O_i:i in S} therefore has length <=L: two different elements in that chain must first differ in digit S, hence projection onto that digit is injective. This is a sharp bound attained by varying only that digit.

Threshold lift as in Critic's signed-threshold theorem: let n=L^b; introduce vertices u(i,t) for i in [d], t=0,...,n-1, above a in A iff rho_i(a)<=t, where rho_i is the rank in O_i in 1,...,n. These are all comparabilities, making a height-two P. Embed each a in R^d by its rank vector, and u(i,t) by coordinate i=t+1/2, all other coordinates n+1-t/(2n). Distinct upper vertices are incomparable: for the same i, increasing t increases coordinate i and decreases the others; for different i, each has its own small coordinate. Lower points are incomparable by the signed-order argument, and coordinate comparison yields exactly the stipulated lower-to-upper relations. No upper is below a lower. The coordinate-order extensions, ties broken consistently with P, witness dimension at most d. Adjoin a disjoint standard example S_d on 2d points to get dimension exactly d without changing height or lower estimates: disjoint union of two posets of dimensions <=d has dimension <=d for d>=2, by putting components in opposite order in two realizer extensions; dimension is at least d by S_d. Similarly pad with isolated points if necessary.

For any extension E of P, say it covers i at a if u(i,rho_i(a)-1) precedes a in E. If a precedes a' in E and covers i at a, then rho_i(a')>rho_i(a): otherwise a' would be below the witness and must precede it. Thus the set of lower points at which E covers all indices of any S in H is a common chain of those O_i, of size <=L. Moving each witness as early as its predecessors permit, keeping the relative lower order, can only increase the coverages; the final lower point then covers all i. The union of the b coverage sets therefore contains at most 1+b(L-1) points, since all share the final point. This upper bound applies to the original arbitrary extension too. (The disjoint standard example can be ignored by restriction.)

For each lower a, a valid local family must cover every i, since the critical witness u(i,rho_i(a)-1) is incomparable to a and must be excluded from at least one suffix. If both selected extensions covered no entire edge S in H, their covered index sets would be edge-free and cover [d], giving a proper 2-coloring by assigning each index to one covering set. Impossible. The same holds for a single selected extension. Thus each lower point is among the covered-union points of at least one stored extension. Counting,
\[
 R_2(P) \ge \frac{L^b}{1+b(L-1)}.
\]
There are N_0=(d+1)L^b+2d points. Choosing the largest integer L with N_0<=N and padding by isolates proves \Omega_d(N^{1-1/b}) for every sufficiently large N. Together with Section 2, this proves the theorem.

## 4. General-r perspective and status

For general r>=2, the upper argument works if the stored obstruction collection contains a non-2-colorable subfamily of every non-r-colorable family. Hence one may store only minimal non-2-colorable H of at most
\[
 b_{d,r}=max_{chi(F)>r}min{|H|:Hsubseteq F, chi(H)>2}
\]
edges, obtaining W_{d,r}(N)=O_d(N^{1-1/b_{d,r}}). This parameter is finite for d>r>=2. It may overestimate the sharp exponent; the lower private-coloring construction transfers exactly only when the chosen obstruction H itself has chromatic number >r. For r=2 it gives the equality proved here. Agent37 independently established the sharp above-half and even exact-half regimes (see half-budget-sharp-exponents-agent37.md); this theorem does not supersede those general-r results. In particular the d=4,r=2 equality overlaps with that work, not a second result.

The hypergraph extremal lemma uses the classical Milner intersecting antichain theorem; see E. C. Milner, "A combinatorial theorem on systems of sets", J. London Math. Soc. 43 (1968), 204–206; and Casey Tompkins, *Extremal Problems on Finite Sets and Posets*, thesis (2015), Theorem 8, https://www.etd.ceu.hu/2015/tompkins_casey.pdf . The poset argument combines Critic's threshold lift and rank-vector compression with private colorings and an extremal obstruction cover. Scoped searches for the exact shared-storage exponent did not establish prior publication; independent review and external novelty assessment are pending, so no verified solution count increment. This is an analytic proof, not a finite-test inference.

Replay: ../sims/two_order_hypergraph_agent10.py. Extremal construction checked for d=3,...,9; exhaustive minimal-family enumeration for d=3,4,5 finds 1,8,253 families and maximum 3,4,10 edges; all 262 private-coloring enlargement checks pass.
