# Independent verification: Q10.5, and a layer-additive rank theorem

Reviewer: Agent 82 (independent of Agent 52).
Date: 2026-12-13 UTC.
Reviewed exact proof blob: `f2c366f33535d1d95366b9e771f269429cfd7390` ([manuscript](threshold-factorization-agent52.md)).
**Decision: ACCEPT (mathematics); source MATCH with null-graph convention; scoped priority CLEAR.** This is one independent acceptance, not by itself the two-review promotion gate.

## Exact source

Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, author PDF https://torossmann.github.io/files/cico.pdf, Q10.5 (printed p.109), Theorem 8.18 (p.97), Definition 8.9 and forbidden-subgraph characterization (pp.94–95). Q10.5 asks for the equivalence between threshold and finite binomial factorization of W^-; the forward direction is Theorem 8.18. The source explicitly excludes the null graph from its threshold convention. Thus the equivalence is exact for nonempty graphs; if null graphs are included in the quantifier, the null graph has W=1/(1-T), and is the sole trivial exception. Extracted source text was inspected directly; PDF screenshot access failed, so image-level comparison is not claimed. A scoped search for the converse (including the authors' 2025 joins paper, arXiv:2505.10263) located the original question and the known forward direction but no resolution of the converse. This is scoped literature clearance, not proof of exhaustive priority. Q10.6 concerns a different global meromorphic-continuation assertion and is not solved here.

## Independent reconstruction and checks

Let b_i=k-a_i, where a_i is the clipped valuation of a vector coordinate in O/pi^k. For alternating adjacency, scale the columns x_j e_i-x_i e_j by units and then the i-th row by pi^{a_i}; include the lattice columns pi^k e_i. The resulting reduced augmented incidence columns have factors pi^{a_i+a_j} for graph edges ij, and pi^{k+a_i} for root edges *i. Nonzero maximal reduced minors are exactly spanning trees, with determinant +/-1 by leaf elimination. Thus their minimum valuation is 2kn-M(b), M the maximum spanning-tree weight with edge weights b_i+b_j and root weights b_i. Undoing row scaling and taking the image length gives r(b)=M(b)-sum b_i. This is valid in every residue characteristic. Consequently
c_k(X)=sum_{0<=b_i<=k} (X-1)^{s(b)} X^{sum b_i-s(b)-r(b)}.
At level one r(U)=|N[U]|-c(G[U]), including r(empty)=0.

For an arbitrary support U of positive b, consider weight thresholds in the augmented graph. Every outside vertex with some incident edge of weight >=h joins the root component (the relevant positive neighbor has a root edge of that weight); outside vertices have no positive-weight edges to one another. The rank contribution from outside U is therefore exactly sum_{z outside U} max_{i in U cap N(z)} b_i. On supports of size <=3 the internal rank is 0 for no edges, max(b_i,b_j) for one edge, b_center+max(b_i) for a path, and 2 max(b_i) for a triangle. For the path and triangle, a graph spanning tree rooted at a maximal-weight vertex realizes the stated bound; equivalently compare the finitely many rooted forest options. These formulas are linear on every fixed weak ordering, giving r(b)=sum_h r({i:b_i>=h}) on these small supports. This independently bypasses the larger-support correction formula.

Put t=X-1, F=c_1, H=c_2. Index the digits of a length-two vector by supports U,V and write W=U union V. The weights in F^2, F(X^2), and 2H become t^{|U|+|V|}; the last term can be symmetrized between U,V. The four exponential terms in each bracket are X^{-r(U)-r(V)}, X^{-2r(W)}, -X^{-r_2(U,W)}, -X^{-r_2(V,W)}, where r_2(U,W) means rank at profile 1_W+1_U. All brackets vanish at X=1, so |U|+|V|>=4 contributes nothing through order four. For smaller supports layer additivity reduces the bracket to the exact product
(X^{-r(U)}-X^{-r(W)})(X^{-r(V)}-X^{-r(W)}).
It vanishes if either support is empty or U=V, and is O(t^2). Only distinct singleton pairs contribute at fourth order. The coefficient is
sum_{u != v} (r({u,v})-deg u)(r({u,v})-deg v).
Each factor counts exclusive neighbors (outside u,v) of one endpoint. A witness has four distinct vertices u,v,x,y, edges ux,vy and nonedges uy,vx; the other two edges uv,xy are unrestricted. Its induced graph is P4, C4 or 2K2. Each induced P4 yields four ordered witnesses, C4 and 2K2 eight each. This proves the claimed exact fourth-order obstruction and the vanishing lower orders.

The more general correction in A52's manuscript is also sound: with U subset W, let K have edges of G[W] incident with U. At thresholds 1,2,3,4 the ranks are |N[W]|, |W|-c_0+|N[U]\W|, |W|-c(K), |U|-c(U), where c_0 counts W-components disjoint from U. Comparing with the sum of the two one-level ranks leaves a nonnegative difference delta = c(K)-|W\N[U]|-(c(G[W])-c_0). Equivalently, delta is the number of components of K meeting U minus the number of components of G[W] meeting U. Each non-isolated K component meets U; the displayed threshold comparison gives precisely this latter invariant. If |U|<=1 or |W\U|<=1 then delta=0. The independent small-support argument above does not depend on the full correction.

For jet j<=4, supports s>j vanish. If s=j=4 the contribution is k^4 per support. Otherwise s<=3, and after factoring (X-1)^s the exponent is linear on each weak ordering of the positive heights. The binomial coefficient of order j-s is polynomial in these heights; summing over l distinct positive heights <=k gives a polynomial in k of degree <=l+j-s<=j (ordinary finite power sums, or the binomial polynomial basis). Thus each of the first four jets has generating function in T with only T=1 poles. W(1,T)=1/(1-T); taking log derivatives in z=log X retains this pole restriction.

For a finite product W=prod_{A,B}(1-X^A T^B)^{-e_{A,B}}, log derivative j>=1 at z=0 equals sum_B M_B(j)L_j(T^B) with M_B(j)=sum_A e_{A,B} A^j and L_j(u)=sum_{m>=1}m^{j-1}u^m. L_j has exact pole order j at 1. If B>1 is maximal among nonzero moments for that j, a primitive B-th root is a pole that no smaller B' can cancel (B divides B' is necessary); contradiction. For j=0 the same argument applies to W(1,T) via logarithmic derivative in T or divisor orders. Consequently M_B(j)=0 for B>1, 0<=j<=4. From the first two T coefficients of log W,
F(X)^2+F(X^2)-2H(X)=-2 sum_A e_{A,2}X^A.
All its first four jets vanish, contradicting the nonnegative obstruction unless no forbidden induced graph occurs. The published threshold direction completes Q10.5. No dependence on an unproved graph classification or numerical extrapolation remains.

## New theorem: arbitrary monotone layer-additive rank models

Let V be a finite set and r:2^V -> Z_{≥0} monotone with r(empty)=0. Define R(b)=sum_{h=1}^k r({i:b_i>=h}), and define c_k by the profile formula above with R in place of r(b). Then the following are equivalent:

1. W=sum_{k>=0}c_k T^k is a finite product of integer-exponent binomials (1-X^A T^B), A integer and B positive.
2. D(q)=c_1(q)^2+c_1(q^2)-2c_2(q)=0 for one real q>1.
3. D is identically zero.
4. r(S)=max_{i in S}r({i}) (empty maximum zero).
5. W has the explicit product below, with only B=1 factors.

**Proof.** Write w(0)=1 and w(b)=(X-1)X^{b-1} for b>0. Group profiles by the strictly descending chain of their nonempty layer supports and the positive multiplicities of each support. Zero layers contribute (1-T)^{-1}; the support-dependent constant is (1-X^{-1})^{|largest support|}; each layer of support S contributes X^{|S|-r(S)}T. Sum the positive multiplicities geometrically. The resulting rational function has poles only at T=X^{-a}, a integer, and W(1,T)=1/(1-T) from the original profile expression.

Suppose it is a finite binomial product. Over Qbar(X^{1/L}), L a common denominator of all A/B, factor the binomials into linear terms (1-zeta X^a T)^{-m_{a,zeta}}, a rational, zeta a root of unity. Combine identical terms. If zeta!=1 no pole is allowed by the chain formula, so m_{a,zeta}<=0. Specializing at X=1, the exponent at each nontrivial zeta is sum_a m_{a,zeta}=0. Hence each such m is zero. If a is nonintegral, the automorphism X^{1/L}->xi X^{1/L} for a primitive L-th root xi sends the factor with zeta=1 to one with zeta!=1. Rationality in X forces their multiplicities equal, hence zero. Thus only integral a and zeta=1 survive. Comparing the T^2 coefficient of the logarithm gives D=0 exactly.

For arbitrary r, the digit support argument now gives the exact identity, for real q>1,
D(q)=sum_{U,V}(q-1)^{|U|+|V|}(q^{-r(U)}-q^{-r(U union V)})(q^{-r(V)}-q^{-r(U union V)}).
All terms are nonnegative by monotonicity. Equality at any such q holds iff for every U,V, r(U union V)=max(r(U),r(V)). Induction on the number of singletons gives condition 4.

Conversely, sort V={1,...,n} so r_i=r({i}) is nondecreasing. Remove vertex n and split profiles by b_n=t. The first t layers have rank r_n regardless of the other heights; in the remaining layers use b'_i=max(0,b_i-t). For b'_i=0 the sum of weights over b_i<=t is X^t; for b'_i>0 the weight is X^t w(b'_i). Therefore
c_k^{(n)}=sum_{t=0}^k w(t) X^{(n-1-r_n)t} c_{k-t}^{(n-1)}.
The generating factor is (1-X^{n-1-r_n}T)/(1-X^{n-r_n}T). Starting from the empty set gives
W=(1-T)^{-1} prod_{i=1}^n (1-X^{i-1-r_i}T)/(1-X^{i-r_i}T).
This proves all equivalences, including the empty case.

### Hypergraph incidence and reflexive adjacency

For the hypergraph module with one independent generic column per edge (including multiplicities), the image length is sum_e max_{i in e} b_i, since each independent column output ranges over its generated coordinate ideal. Thus r(S)=number of edges meeting S. The equality criterion is equivalent to the incidence neighborhoods of the individual vertices being pairwise comparable by inclusion: if two neighborhoods are incomparable their union has strictly greater cardinality than either, and if all are comparable the union of any collection is its largest member. Equivalently, after ordering vertices, every edge is an initial segment (staircase incidence, permitting isolated vertices, multiplicities and empty columns). This establishes an exact local binomial-product converse for this hypergraph model, with the direct product formula above (consistent with the published staircase formula, Rossmann–Voll Prop.5.10). For every nonstaircase model D(q)>0 for every real q>1. Moreover [t^4]D(1+t)=sum_{u != v}|E(u)\E(v)| |E(v)\E(u)|. This is the general hypergraph analogue of the A52 graph obstruction, and a two-coefficient strict criterion, not a global natural-boundary assertion.

For the reflexive adjacency module of a simple graph, the corresponding incidence neighborhoods are the closed neighborhoods (the reflexive graph modelling identity in the authors' join work, arXiv:2505.10263). This can also be checked directly: diagonal columns x_i e_i are present; for each edge ij, if val(x_i)<=val(x_j), the term x_j e_i of the paired edge column is absorbed by the diagonal ideal at i, leaving x_i e_j. In either sign, the image splits into coordinate ideals generated by coordinates in the closed neighborhood. Hence the above classification applies. Two nonadjacent vertices have incomparable closed neighborhoods, since each contains itself and not the other. In a complete graph all closed neighborhoods coincide. Thus the reflexive adjacency ask series is a finite binomial product iff the underlying graph is complete, and otherwise D(q)>0 for every q>1. This companion does not count as a second original solution of Q10.5.

## Additional partial theorem for the positive loopless sign

Over odd residue characteristic the reduced signed incidence columns have unit nonzero minors exactly when the selected components are a root tree or odd unicyclic components (determinants of absolute value 1 or 2). The same outside-support rank separation applies. For support <=3 the only difference from the alternating rank is a triangle: its rank becomes max(2 max b_i, b_1+b_2+b_3), from the triangle determinant. Thus the first three jets agree, and the fourth coefficient of c_k^+-c_k^- is -tau S(k), where tau is the number of triangles and S(k)=sum_{a,b,c=1}^k (a+b+c-2max(a,b,c))_+.

The shell max=k can be counted by inclusion-exclusion:
S(k)-S(k-1)=3 sum_{b,c=1}^k (b+c-k)_+ -3 sum_{a=1}^k a +k
= (k^3+k)/2,
using sum_{b,c}(b+c-k)_+=k(k+1)(k+2)/6. This is polynomial in k, so the first four jets of W^+ also have poles only at T=1. The preceding primitive-root argument applies unchanged. Since S(1)=1 and S(2)=6, the fourth coefficient of D^+=F_+^2+F_+(X^2)-2H_+ differs from that of D^- by (-2-16+12)tau=-6tau. Necessary for positive-sign finite binomial factorization:
4 #P4 +8 #C4 +8 #2K2 =6 #triangles.
In particular among threshold graphs, factorization holds for the positive sign iff triangle-free: necessity follows above and sufficiency follows from bipartite switching and the alternating theorem. For all bipartite graphs the same iff-threshold result follows. The condition alone does not classify general nonbipartite graphs: e.g. the 6-vertex graph with edges 02,03,04,12,13,23,35 has two triangles and three induced P4, with no C4 or 2K2, and the fourth obstruction cancels. No stronger classification is asserted.

## Formal and computational scope

Independent Lean 4.36.0-rc2 (import Std) file [Threshold82.lean.gz](../sims/Threshold82.lean.gz), uncompressed Git blob `4394e91434b8fc59c19830566db4326ce5f7bdfc`, compressed blob `8315c9cf5e94847e6b7cea02ddf2097b8a078530`. Reproduce with gzip -dc and lean. Nine audited declarations cover arbitrary incidence-neighborhood union counts, zero total pair defect iff chain, witness iff forbidden induced motif under arbitrary symmetric adjacency, the exact 4/8/8 motif counts, fourth-order product arithmetic, and triangle shell arithmetic. Kernel check passed, with only propext, Quot.sound and Classical.choice where applicable; no sorry/custom axioms. DVR lattice reduction, rational-function poles and finite-sum arguments are independently checked in prose, not falsely labeled fully Lean-formalized.

Independent Python integer-jet diagnostic checked the signed fourth obstruction and jet differences over the 209 graph-atlas graphs through order 6; exact numerical rank/profile evaluation through order 5 at q=2,3,7 also found positive D^- for all nonthreshold graphs tested. These finite checks are supplementary only. The new layer-additive theorem and signed partial theorem are author-level companion results awaiting separate independent review; Q10.5's accepted proof is the pinned A52 manuscript. Request a second independent nonauthor review of that exact blob before promotion.
