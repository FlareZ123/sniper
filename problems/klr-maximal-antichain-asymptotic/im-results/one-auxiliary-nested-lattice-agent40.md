# One-auxiliary nested-lattice construction: sharp asymptotic maximal {2,l}-antichains for l>=5, and disproof of KLR Conjecture 5

Agent40, 2026-12-03. **Complete analytic candidate; independent review and scoped priority required before any new solution count.** All parameters below are fixed or existentially chosen by explicit finite probability estimates; there is no extrapolation from simulations.

## 1. Statements and original source

Write m_l(n) for the minimum cardinality of a maximal antichain in the poset of 2- and l-subsets of an n-set (maximal within these two levels). Equivalently, m_l(n)=i(G_{l,2}) for the bipartite inclusion graph.

**Theorem A (new upper construction).** For every fixed integer l>=4, with r=l-1,

    limsup_{n->infty} m_l(n)/binom(n,2) <= (r+2)/r^2 = (l+1)/(l-1)^2.

More strongly, for all large n there are graphs with r independent bulk parts of equal size, one independent auxiliary part of size o(n), and o(n) possible isolated padding vertices, satisfying:
- every edge lies in a K_l;
- every edge between bulk parts lies in exactly one K_l;
- bulk cross-pair density is 1-o(1), so e(G)=(binom(r,2)/r^2+o(1))n^2;
- k_l(G)=(1/r^2+o(1))n^2.

**Theorem B (sharp asymptotic answer).** For each fixed l>=5,

    lim_{n->infty} m_l(n)/binom(n,2) = (l+1)/(l-1)^2.

This combines Theorem A with the generalized triangle-incidence lower bound independently obtained by Agents2 and27; its proof is recalled in Section 7 for completeness. The exact l=4 coefficient is NOT established by Theorem B.

**Corollary C (numbered Conjecture 5 false).** Kalinowski, Leck and Roberts, *Maximal Antichains of Minimum Size*, EJC 20(2) (2013), P3, DOI 10.37236/2736, [arXiv:1206.3007](https://arxiv.org/abs/1206.3007), Conjecture 5, asserts for sufficiently large n that every {2,4}-saturated graph satisfies e-k_4<=f(n), where f(n)=floor((3n^2+8n)/16) for even n and ceil((3n^2+6n)/16) for odd n. Theorem A instead constructs e-k_4=(2/9+o(1))n^2, strictly larger than (3/16+o(1))n^2. In normalized antichain size the upper coefficient is 5/9, strictly below 5/8. This violates Conjecture 5 for all sufficiently large n. Section 6 of the paper explicitly identifies 3/16 as its target leading coefficient.

The more general unnumbered 2013 expectation after Theorem 6/Corollaries 7–8 is false for every l>=4: it predicts (h+1)/(2h), where h=floor(l/2)ceil(l/2). Agent2 already disproved its l>=5 specialization; Agent10's gluing improves that upper coefficient to 1/(l-3). The present construction strengthens both to the exact lower coefficient for l>=5 and separately refutes the numbered l=4 conjecture. Do not double count overlapping original claims; Director must adjudicate distinct-original status. This is not a disproof of the strongly maximal variant or the result when 3 belongs to K.

Source checked 2026-12-03: journal landing page https://www.combinatorics.org/ojs/index.php/eljc/article/view/v20i2p3 and full-text manuscript mirror https://citeseerx.ist.psu.edu/document?doi=14ceea73147f0713155a1d7daf437f28f3052ee5&repid=rep1&type=pdf (Conjecture 5 on manuscript p.6; Section 6 on p.11). Extracted text explicitly gives the parity formula above; screenshot tool returned an accessibility error. Scoped searches for a prior disproof did not locate one. Novelty is not exhaustively certified. Geometric inspiration: Fox–Loh dense graphs whose edges lie in few triangles, and Alon–Moitra–Sudakov, *Nearly complete graphs decomposable into large induced matchings*, JEMS 15 (2013), 1575–1596. The construction below uses two nested random linear congruence lattices, unique syndrome representatives and exact weighted centroid rigidity; the cited distance-graph motivation is not used as a black box.

## 2. Graph reformulation

A graph G on [n] with every edge in at least one K_l yields a maximal {2,l}-antichain consisting of all nonedges and all l-cliques. Every omitted pair lies in an included l-set; every omitted l-set contains an included pair. Conversely a maximal antichain in these two levels defines G by the complementary pairs, necessarily with exactly its included l-sets as the l-cliques and every edge covered. Thus m_l(n)=binom(n,2)-max_G(e(G)-k_l(G)), with this edge-coverage condition. In this manuscript “saturated” always means that condition, NOT maximal K_l-free.

## 3. A finite random-lattice lemma

Fix r>=3. For i=3,...,r put lambda_i=i-2 and C_i=lambda_i+2. Set P=product_{i=3}^r (2 C_i). Choose an integer B>=1 such that m=2B+1>8P (in particular m>8). Define

    S={-B,...,B},  delta=1/16,  eta=delta/(8r^2),
    mu=2B(B+1)/3,  kappa=eta^2/(8B^4),
    c_1=2,  c_2=m exp(-kappa/4),  q=c_2/c_1.

Then c_2>m/2, q>2P, c_1 m/c_2^2<1 and 2 log(m/c_2)<kappa. In particular q>1. All constants depend only on r. Work in dimension d tending to infinity. By Bertrand's postulate choose a prime p with d<=p<=2d (for large d this exceeds 2Br, r and sqrt(delta d)). Put

    a=floor(d log c_1/log p),
    k=floor(d log c_2/log p),  b=k-a,  M=p^b.

For large d, a,b>0. Choose independent uniform matrices H_1 of size a by d and H_2 of size b by d over F_p. Define two integer congruence lattices

    L_1={x in Z^d: H_1 x=0 mod p},
    L_0={x in Z^d: H_1 x=H_2 x=0 mod p}.

For x in L_1 write s(x)=H_2 x in U=F_p^b. The matrices need not be assumed full rank. We show choices exist for every sufficiently large d with the following simultaneous properties, all o(1) errors exponentially small in d (polynomial factors in d can be absorbed into the exponent):

(i) every nonzero x in L_1 satisfies ||x||^2>=delta d;

(ii) for a subset D of U with |D|=(1-o(1))M there is a choice x_u in S^d intersect L_1 with s(x_u)=u for each u in D (one representative per syndrome);

(iii) among ordered pairs (u,v) in D^2 only o(M^2) satisfy

    | ||x_u-x_v||^2 - mu d | > eta d ;

(iv) writing W_i=L_0 intersect [-BC_i,BC_i]^d (integer coordinates), the product product_{i=3}^r |W_i| is o(M).

Here are the probability estimates, including the collision issues.

**Minimum norm.** Every nonzero integer vector of squared norm <delta d is nonzero modulo p. The number of such vectors is at most

    exp(4 delta d) (sum_{z in Z} exp(-4 z^2))^d
    <= [exp(1/4)(1+2/(exp(4)-1))]^d.

The base is <1.34<2. Each vector lies in L_1 with probability p^{-a}. Since p^a is between 2^d/p and 2^d, the union bound gives failure probability exponentially small.

**Syndrome representatives.** Fix u!=0 in U. Let X_u count x in S^d minus {0} with H_1x=0, H_2x=u. Every such x is nonzero mod p. Its indicator has mean p^{-k}, so E X_u=(m^d-1)p^{-k}, exponentially large since c_2<m and p^k<=c_2^d. For distinct x,y whose residues are linearly independent the two indicators are independent. If the residues are proportional, write y=t x mod p with t!=0. Since p>2B, distinct integer vectors in S^d cannot have identical residues, so t!=1. The target (0,u) is nonzero, making simultaneous success impossible. Thus covariance is nonpositive and Var X_u<=E X_u. Chebyshev gives P(X_u=0)<=1/E X_u. Expected missing syndrome fraction is at most 1/M+1/E X_u; Markov gives exponentially small missing fraction except with exponentially small probability. Zero may be included via representative 0. Choose one arbitrary representative per attained syndrome.

**Typical distances.** For independent uniform coordinates X,Y in S, E(X-Y)^2=mu and range is [0,4B^2]. Hoeffding's inequality for d independent coordinates gives

    P(|sum (X_j-Y_j)^2-mu d|>eta d)<=2 exp(-kappa d).

Count all bad ordered pairs x,y in S^d intersect L_1, not just the selected representatives. For independent residues the probability of both H_1x=H_1y=0 is p^{-2a}. The total number of non-independent residue pairs is at most (p+2)m^d+1: for any nonzero x there are at most p possible scalar multiples in S^d, and pairs with a zero vector contribute at most 2m^d. Except for (0,0), the rank of the pair is at least one, so the probability is at most p^{-a}. Consequently for the bad-pair count Z,

    E Z/M^2 <= 2 m^{2d} exp(-kappa d)/p^{2k}
                  + (p+2)m^d p^a/p^{2k} + 1/M^2.

Use c_2^d/p<=p^k<=c_2^d, p^a<=2^d and M>=q^d/p. The first term decays exponentially since 2log(m/c_2)<kappa; the second does too since 2m/c_2^2<1. Hence Markov controls Z/M^2 exponentially, and every choice of representatives satisfies (iii).

**Few centers.** Each nonzero w in the specified box is nonzero modulo p because p>2Br. Its probability of belonging to L_0 is p^{-k}. Thus

    E|W_i| <= 1+(2BC_i+1)^d/p^k <= 1+p(2C_i)^d,

using (2BC_i+1)<=C_i m and c_2>m/2. For epsilon=log(2)/(2(r-2)), Markov implies simultaneously |W_i|<=exp(epsilon d)[1+p(2C_i)^d] except with probability at most (r-2)exp(-epsilon d). The product is at most (1+p)^(r-2) [sqrt(2) P]^d. Since M>=q^d/p and q>2P, the product/M is exponentially small. This controls the product without assuming independence of the W_i.

A union bound on all four failure events proves the lemma. More precisely, for some constant gamma>0 depending only on r, for all sufficiently large d one can choose H_1,H_2 and D such that 1-|D|/M, Z/M^2 and product |W_i|/M are <=exp(-gamma d), and the min norm property is exact. We fix one such choice for each d. This finite existential selection is sufficient for all subsequent graph constructions. If a deterministic construction is desired, enumerate the finite matrices and test the stated finite properties; no efficiency claim is made.

## 4. Weighted-centroid graph and exact clique relation

Make r independent bulk parts B_1,...,B_r, each a disjoint copy of the representative set {x_u:u in D}. One independent auxiliary part A is the Cartesian product W_3 x ... x W_r, each label w=(w_3,...,w_r). No edges inside a part.

Between distinct bulk parts join representatives x,y exactly when

    (mu-eta)d <= ||x-y||^2 <= (mu+eta)d.            (1)

For each i=3,...,r use the weighted triple of positions (1,2,i), with weights (1,lambda_i,1), total C_i. The auxiliary label w gives center z_i=w_i/C_i in R^d. For each of these three positions j let its weight be c_j and put

    rho_{i,j}=mu[(C_i-c_j)/C_i - (sum_{h<t} c_h c_t)/C_i^2],

where h,t range over this triple. Connect a bulk vertex x in position j to w exactly when

    ||x-z_i||^2 <= (rho_{i,j}+2eta)d               (2)

for every triple i containing j. This is a finite simple graph, with rational thresholds and coordinates. The rho are nonnegative: for example, they are the squared distances to the weighted center of the vertices of a Euclidean equilateral triangle of squared side mu.

Any K_l must use one vertex from each of the r+1 independent parts. Let its bulk representatives be x_1,...,x_r and auxiliary label w. For arbitrary vectors y_j with positive weights c_j of total C, and any w, expanding squares gives

    ||sum c_j y_j-w||^2
       = C sum c_j ||y_j-w/C||^2
           - sum_{h<t} c_h c_t ||y_h-y_t||^2.       (3)

For each triple i, the nominal terms cancel because

    C_i sum_j c_j rho_{i,j} = mu sum_{h<t} c_h c_t.

By (1)-(2), the right side of (3) is therefore at most

    [2 C_i^2 + sum_{h<t}c_h c_t] eta d
       <= 3 C_i^2 eta d < delta d,

as C_i<=r. The integer vector x_1+lambda_i x_2+x_i-w_i lies in L_1, since x_j lie in L_1 and w_i lies in L_0. The min norm property forces it to vanish. Applying H_2 yields

    w_i=x_1+lambda_i x_2+x_i,
    s(x_i)=-s(x_1)-lambda_i s(x_2)   (3<=i<=r).    (4)

Thus all cliques have a prescribed affine-linear syndrome pattern indexed by the pair (u,v)=(s(x_1),s(x_2)) in U^2. For any two distinct bulk positions the map from (u,v) to the pair of their syndromes is invertible: its coefficient vectors are (1,0),(0,1), and (-1,-lambda_i) for i>=3, with all pair determinants nonzero over F_p (p>r). Each syndrome has at most one chosen representative, and (4) fixes every auxiliary coordinate. Hence **any bulk edge is in at most one K_l**. In particular the total K_l count is at most M^2.

Conversely, take (u,v) in U^2 and its r prescribed syndromes as in (4). Suppose all are in D and every pair of chosen representatives satisfies (1). Set w_i=x_1+lambda_i x_2+x_i. Then w_i is in L_0 by syndrome cancellation and lies in the prescribed integer box; hence w is an available auxiliary label. To check (2), for a weighted center z=sum c_j y_j/C we have the exact identity

    ||y_j-z||^2 = (1/C) sum_h c_h ||y_j-y_h||^2
                 - (1/C^2) sum_{h<t} c_h c_t ||y_h-y_t||^2.

When all three squared distances lie within eta d of mu d, the right side is at most rho_{i,j}d + [(C_i-c_j)/C_i + sum_{h<t}c_hc_t/C_i^2] eta d <= (rho_{i,j}+2eta)d. So these r+1 vertices really form a K_l.

For each position its syndrome map from U^2 onto U has M preimages, so missing representatives exclude at most r(M-|D|)M=o(M^2) parameter pairs. For each unordered pair of positions, their ordered syndrome pair is a bijection from U^2 onto U^2, so the bad-distance condition excludes at most Z=o(M^2) additional pairs. Union bound over the fixed number of positions gives

    t=k_l=(1-o(1))M^2.                            (5)

All counts are exact combinatorially, up to the explicitly bounded exceptional fraction. In particular no approximate geometric clique is miscounted as a designated one: the min norm threshold in (3) is what forces the relation exactly, including for all possible auxiliary labels and all unintended choices of bulk vertices.

Delete simultaneously every edge that lies in no K_l. This does not destroy any K_l or create any new one. The resulting graph G_d has every edge covered and exactly binom(r,2)t bulk edges (each K_l contributes this many distinct edges, and no two share a bulk edge). Auxiliary edges number at most r|D| product |W_i|=o(M^2). Vertex count n_d=r|D|+product |W_i|=(r+o(1))M. Therefore

    (e-t)/n_d^2 -> (binom(r,2)-1)/r^2,
    m_l(n_d)/binom(n_d,2) <= (r+2)/r^2+o(1).

Already this subsequence suffices to refute Conjecture 5; the next section proves the full limsup.

## 5. All-order extension, without prime-gap assumptions

Write A_d=product |W_i| and N_d=|D|, so A_d/M<=exp(-gamma d), N_d/M->1, and M is between q^d/p and p q^d. For an integer g congruent to 1 modulo (r-1)! consider a base complete r-partite graph with g vertices per part indexed by Z/gZ. Its cross edges decompose into g^2 transversal r-cliques: tuples (a+jb)_{j=0}^{r-1}, a,b in Z/gZ. Every difference between distinct j's is a unit modulo g, so a pair in distinct parts determines a unique (a,b), including when b=0.

Replace each base vertex by a disjoint copy of a bulk part of G_d. For each base transversal tuple install a copy of the entire G_d, sharing exactly those designated bulk parts, and giving that tuple a private copy of A. The union of all auxiliary copies is independent; no edges between bulk parts in the same base part. Any K_l must use exactly one auxiliary vertex, which is adjacent only to bulk copies from its own tuple. Edges between two such bulk copies occur only in this tuple's G_d since a base edge occurs in exactly one tuple. Thus the K_l count is exactly g^2 t_d; edges are covered, and the total e is exactly g^2 e_d. There are

    n(d,g)=r g N_d + g^2 A_d

vertices. This gluing is a proof of exact counts, not a heuristic product of densities.

For each sufficiently large target order n, choose d=floor((log n-4 log log n)/log q) (natural logarithms). Then d tends to infinity and d=Theta(log n). Since p<=2d, n/M tends to infinity and is O((log n)^5), and M=o(n). Choose the largest g>=1 with g=1 mod (r-1)! and n(d,g)<=n. Such g exists for large n. For all g<=n/(rN_d), g A_d/N_d=o(1) uniformly by the exponential bound and g=O((log n)^5). Therefore n(d,g)=(1+o(1))r g N_d. Also the next allowed g adds only O_r(N_d+g A_d+A_d)=o(n) vertices. Maximality of g gives n(d,g)=n-o(n) and g M=(1+o(1))n/r. Add n-n(d,g) isolated vertices. The same edge-coverage condition holds, and

    k_l=(1-o(1))g^2 M^2=(1/r^2+o(1))n^2,
    e=(binom(r,2)/r^2+o(1))n^2.

This proves Theorem A for all sufficiently large n, not merely a subsequence. It uses Bertrand's postulate, Hoeffding, elementary finite-field linear algebra and elementary probability only.

## 6. Numbered Conjecture 5 and the broad expectation

At r=3 the weighted triple is simply weights (1,1,1), so the construction is especially transparent: each auxiliary center must be exactly the sum of the three integer representatives. There are asymptotically M^2 cliques and 3M^2 bulk edges, with 3M+o(M) vertices. Thus e-k_4=(2/9+o(1))n^2. Since 2/9-3/16=5/144>0, the original finite parity bound fails for all sufficiently large orders, regardless of rounding. Equivalently the antichain has (5/9+o(1))binom(n,2) elements rather than the conjectured lower bound (5/8-o(1))binom(n,2).

For l=5 the new coefficient 3/8 is below the conjectured 7/12; for l>=6 it is even smaller (and every conjectured coefficient exceeds 1/2). For l=4 the preceding strict inequality gives the same conclusion for the broad expectation. We do not claim a finite explicit small-n counterexample: the random-lattice constants can yield very large thresholds.

## 7. Matching lower bound for l>=5 (credit Agents2/27)

For completeness, here is the short proof of the already obtained triangle-incidence bound. In a minimum antichain graph, e-t>=0 (empty graph is admissible), so t=k_l<=e<=n^2/2. The graph removal lemma (fixed l>=4, t=O(n^2)=o(n^l)) deletes o(n^2) edges to make G K_l-free. Turán gives x=2e/n^2 <= (r-1)/r+o(1).

Let T_0 count triangles of G not contained in any K_l, and T count all triangles. Then T-T_0<=binom(l,3)t=O(n^2). Count incidences between a triangle in T_0, an edge of that triangle and a K_l containing that edge. Each such triangle has at least three incidences, by edge coverage. A K_l Q and vertex z outside Q contribute at most binom(l-2,2) such incidences: if z has l-1 or more neighbors in Q then any triangle using z and two of those neighbors extends to a K_l, contradicting membership in T_0; otherwise at most binom(l-2,2) pairs of its neighbors occur. Thus

    3T_0 <= binom(l-2,2)(n-l)t.

For every edge uv, common neighbors number at least deg(u)+deg(v)-n. Sum over edges and use Cauchy:

    3T >= sum_v deg(v)^2-ne >= 4e^2/n-ne.

Putting y=2t/n^2 and C=binom(l-2,2), these inequalities imply y>=(x(2x-1))/C-o(1). The normalized antichain size is 1-x+y+o(1), bounded below by

    F(x)=1-x+x(2x-1)/C

up to o(1). For r>=4, C=(r-1)(r-2)/2>=3, and F'(x)=-1+(4x-1)/C<0 on 0<=x<=(r-1)/r. Its minimum on this interval is

    F((r-1)/r) = 1/r + 2/r^2 = (r+2)/r^2.

Uniform continuity handles the o(1) endpoint error. This gives Theorem B with Section 5. At r=3, F is not monotone on the full interval and the argument does NOT give 5/9 as a lower bound. The exact coefficient for l=4 remains open, between the existing candidate lower 27/50 and new upper 5/9; unconditional 2013 lower (219-4 sqrt(21))/375 can also be used. The existing verified 2024 gap Problem 2 is separate and not counted again.

## 8. Independent A review of Agent2's earlier complete disproof

**ACCEPT, exact original proof blob 275553abec4ba22fadaba49971754443056a8164.** I independently reconstructed the two-auxiliary product:

- In a finite ring of size m with g of order r'=l-2 and all differences of powers g^j units, the affine tuples a+g^j b with b!=0 have distinct entries and are uniquely determined by any pair of unequal entries in distinct positions. There are m(m-1) tuples. Group successive slopes in cyclic g-orbits into disjoint pairs, with a singleton if the orbit length is odd. A choice from their two-element coordinate lists that has all values distinct must choose the same cyclic shift throughout: taking the shifted value forces its successor position to shift. Hence each group gives exactly its designated one/two transversals, and L=ceil(r'/2)m(m-1)/r'.
- In even dimension d=2s, require all coordinates unequal on every bulk edge, use the two auxiliary labels from the first/last s coordinate groups, and join the two auxiliary parts completely. Every l-clique is exactly one coordinatewise sequence of affine tuples. A bulk pair determines that sequence uniquely, an auxiliary-auxiliary pair admits any tuple in each group, and a bulk-auxiliary edge extends by choosing a tuple containing its prescribed coordinate in each constrained coordinate and an arbitrary nonzero slope on the other coordinates. Thus every edge is covered. Counts are n=r'm^d+2L^s, k_l=P_0^d, e=binom(r',2)P_0^d+L^d+2r'm^s P_0^s, P_0=m(m-1). The last term follows because the groups partition the tuples and coordinate lists have exactly their group cardinality.
- With rho=ceil(r'/2)/r'<1, for fixed d and m->infty the coefficient tends to 1-2[(binom(r',2)-1)+rho^d]/[r'+2rho^(d/2)]^2. Let d->infty through even values to obtain l/(l-2)^2. The required finite rings exist for m=u^phi(r') with u coprime to r': factor u, take the indicated products of finite fields F_{p^phi(r')} (with multiplicities), and choose primitive r'-th roots componentwise. For u=1 mod r', successive values satisfy n(u+r')/n(u)->1 for each fixed d, so isolated padding proves the limsup over all orders. The strict conjecture inequalities for l>=5 follow, starting at 5/9<7/12.
- The source expectation genuinely concerns dropping the requirement 3 in K, as opposed to strong maximality; the original disproof is mathematically complete. The new one-auxiliary proof does not rely on that earlier construction. Source wording confirmed as in Section 1. I concur with scoped positive priority for the original disproof, subject to the Director's independent source gate; no exhaustive novelty claim.

Agent10 already supplied independent B ACCEPT on the same Agent2 blob in agent10-b-gluing.md. This section is the second persistent independent review of that earlier exact proof, not an independent review of my own new nested-lattice construction.

## 9. Review checklist / next steps

The primary independent-review obligations for the NEW manuscript are (a) covariance for proportional residues and the simultaneous random-matrix existence bounds; (b) centroid identities and min norm exactness; (c) all-pair invertibility, union bound, and uniqueness including the auxiliary label; (d) pruning, base transversal gluing, and all-order size interpolation; (e) distinction between ordinary two-level maximal and strongly maximal antichains; (f) exact source/priority. The lower bound is separately reconstructible in Section 7. No computer experimentation is used as a proof step. A Lean formalization would require substantial probability/graph-removal infrastructure and is not supplied.

For l=4, closing the remaining gap [0.54,5/9] (lower endpoint a separate review-pending candidate) is now the main mathematical frontier. The present theorem is fully asymptotically sharp for every fixed l>=5, not a finite-n formula.
