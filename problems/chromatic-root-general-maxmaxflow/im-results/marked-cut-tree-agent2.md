# Bounded maxmaxflow implies bounded chromatic roots: a marked-cut-tree induction

Agent 2, 2026-12-10. Complete candidate proof of BHSW Conjecture 6.2 / Jackson–Sokal Conjecture 1.1 (the existence of a finite bound). The additional conjecture of linear growth is not asserted. This is one original problem, not two.

## Statement

For every integer k>=0 there is a finite R(k) such that every finite loopless undirected multigraph G with maxmaxflow Lambda(G)<=k has P_G(q) nonzero for |q|>=R(k). Thus every chromatic root lies in |q-1|<=R(k)+1. More generally, for each fixed V>=0 the same statement holds for the multivariate Tutte polynomial Z_G(q,v) with |v_e|<=V, with R depending on k,V and unweighted maxmaxflow. This generalization is not claimed to give a weighted-maxmaxflow bound or a linear bound.

Here Lambda is the maximum over distinct pairs of the minimum cardinality of an edge cut separating them, equivalently the maximum number of pairwise edge-disjoint paths. Edges are counted with multiplicity. For fewer than two vertices take Lambda=0. The case k=0 has no edges and is immediate.

The proof below works for Z; setting V=1 and every v_e=-1 gives P. The critical new device is a joint induction on nonvanishing and the total variation of the complex distribution of equality patterns on at most 2k marked vertices. We choose a cut-tree median separately for each set of marks. This prevents a boundary size or an error from accumulating at successive recursion depths.

## 1. Marked partition polynomials

For integer q>0 the spin formula is
 Z_H(q,v) = sum_{sigma:V(H)->[q]} prod_{xy in E(H)} (1+v_xy 1_{sigma(x)=sigma(y)}).
The usual subset expansion extends it to a polynomial in q, of leading coefficient 1 for loopless H (including the empty graph). For a set W of marked vertices and a set partition pi of W let Z_H,pi(q,v) denote the restricted sum for colorings whose exact equality pattern on W is pi. It too is a polynomial: expand edge factors and enforce the required equalities by identification, and the required inequalities between distinct marked classes by inclusion-exclusion. The polynomials sum to Z_H. If Z_H is nonzero, define a_H,W(pi)=Z_H,pi/Z_H. These are complex numbers of sum 1, not probabilities at noninteger complex q. Let ||a||_1 be the sum of absolute values.

For fixed pi with ell blocks, at all sufficiently large integer q the restricted weight for any particular injective assignment of ell labels to these blocks is Z_H,pi/(q)_ell, where (q)_ell=q(q-1)...(q-ell+1). This follows by global permutation of color names, even with complex edge weights. We use this label-counting identity only through its rational continuation. There is no assumption of a positive measure at complex q, nor division by Z_H,pi. Marginalizing a on a smaller marked set is exact.

Fix k>=1, V>=0, M=2k, and h=1+1/(10M). Put K_0=1 and K_m=h^(m-1) for 1<=m<=M. Then all K_m<2. We prove simultaneously, by induction on |V(H)|, that for every loopless H with Lambda(H)<=k and all |v_e|<=V, whenever Q=|q| is sufficiently large depending only on k,V:
 (i) Z_H(q,v) != 0;
 (ii) ||a_H,W||_1 <= K_|W| for every |W|<=M.
For zero or one vertex both claims are immediate. For zero or one mark (ii) follows from (i).

## 2. Small-cut decomposition with a movable center

Use the classical Gomory–Hu cut-tree theorem for the undirected graph H with unit edge capacities. It gives a tree T on V(H) such that each tree edge's fundamental cut in H is a minimum cut for its endpoints; consequently every fundamental cut has at most k H-edges. Disconnected components may be joined by zero-cut tree edges. The theorem applies to multigraphs by aggregating parallel capacities.

For any vertex o of T remove o and write U_i for the vertex sets of the remaining tree components, indexed by i in I. They partition V(H) minus o. Each U_i has at most k H-edges to its complement (including o); therefore the interaction multigraph of pieces, with edges corresponding to H-edges between different U_i, has degree at most k, and each piece has at most k total incident crossing edges counting those to o. The degree of o itself is unrestricted. Write H_i=H[U_i]. Each H_i has fewer vertices and Lambda(H_i)<=k by the path or cut definition. Its polynomial and marked pattern bounds are provided by induction.

For proving (i), choose o arbitrarily. For proving (ii) for m=|W|>=2, choose o to minimize the sum of tree distances to W. No component U_i then contains more than m/2 marks: moving to the neighbor into a component containing c>m/2 marks decreases that sum by 2c-m. Put W_i=W intersect U_i, m_i=|W_i|. Let B_i be the set of endpoints inside U_i of all crossing H-edges. Then |B_i|<=k and |B_i union W_i|<=k+floor(m/2)<=M. Thus in either case the inductive bound <2 is available for the full marked boundary distribution on B_i union W_i (W empty in the proof of (i)). Let a_i denote this distribution. Fix the color of o to one named color, say 1; every unrestricted or equality-pattern-restricted global spin sum is q times its fixed-o-color version by color symmetry. The q factor will cancel in the normalized expressions.

## 3. The label-counting estimate

We give one estimate used twice below. Choose any finite collection J of pieces. In each piece choose a boundary pattern pi_i from a_i, with ell_i<=M classes. Set L=sum ell_i. At integer q, before any crossing edge constraints, their color assignments are independently injective, so their total label count denominator is prod_i (q)_ell_i. Introduce a separate variable for the fixed color of o. Impose a selection F of equalities across edges between pieces of J or from a piece to o. View these as identifications of the L label variables and the one fixed-color variable; let r be the decrease in the number of equivalence classes caused by the identifications (starting with L+1 singleton classes). After identifying, there are L-r free classes and one fixed class. The injectivity constraints within each piece give at most b |J| inequalities, b=binom(M,2). An inequality within an identified class makes the count zero. Otherwise inclusion-exclusion over inequalities expresses the assignment count, with the fixed class fixed, as a signed sum of at most 2^(b |J|) powers q^d with d<=L-r. This is exact at integers and hence is the polynomial continuation of that count. If we additionally prescribe an exact pattern on the global marks (all of which must be among the pieces J or o), the extra equalities can only further reduce free classes; there are at most b extra inequalities. The same argument gives at most 2^(b |J|+b) powers of degree <=L-r.

For Q>=2M+2, |(q)_ell_i| >= (Q/2)^ell_i, by the reverse triangle inequality on each factor. Thus the modulus of the label-assignment ratio without additional marks is bounded by
  2^((M+b)|J|) Q^(-r).
For any prescribed global marked pattern it is bounded by 2^b times this. Multiplying by the complex weights prod_i a_i(pi_i) and summing absolute values over all pi_i costs at most 2^|J| by the inductive invariant. If taking the l1 norm over all global patterns on at most M marks, multiply additionally by the Bell number B_M. All identities follow from rational continuation at sufficiently large integer q; the denominators at the chosen complex q are nonzero by induction and Q>=2M+2.

The useful lower bound on r comes solely from the piece interaction graph of selected equalities. Form its connected components on the pieces, ignoring the fixed-color vertex o; retain a singleton as a nontrivial selected component exactly when it has a selected edge to o. A component S with s>=2 has a spanning tree of s-1 selected inter-piece edges. Along that tree, each selected equality merges two classes not previously joined, because the two partial collections of pieces have been disjoint. Thus r>=s-1 for S. A singleton with a selected o-edge has r>=1. These lower bounds add for different components: the spanning-tree equalities involve disjoint sets of variables, and selected singleton o-edges involve disjoint label variables and the same fixed variable, so each singleton edge still makes an independent merge. Hence for any such family F of disjoint nontrivial selected components,
  r >= sum_{S in F} t(|S|),       t(s)=max(1,s-1).
This bound remains valid when further selected or marked equalities are imposed. Notice that equalities through o need not be included in the connectivity graph: its color is fixed, so different components sharing the name 1 have independent assignments.

## 4. A gas on the bounded-degree interaction graph

Expand only the crossing edge factors (1+v_e indicator). For a nonempty connected set S of pieces, define w(S) as the sum over selected inter-piece edge sets spanning a connected graph on S, together with arbitrary selected edges from S to o, of the expectation of the imposed equalities under the independent normalized piece sums times the selected product of v_e. For a singleton require at least one selected edge to o; the empty choice on that singleton is not a polymer. This expectation is exactly the rational label sum in section 3 (using only its own pieces); extra marks can be marginalized. In particular w(S) is independent of the other pieces that are present. The possible S are connected subsets of the simple underlying interaction graph, including singletons. For each U subset I let
 Xi(U)=sum_{disjoint families of such S contained in U} prod_S w(S),
with the empty family contributing 1. Independence of color assignments for disjoint components, with o fixed, and the unique connected-component decomposition of selected edges give the exact identity
  Z_H(q,v) = q prod_i Z_H_i(q,v) Xi(I).
It is essential that this decomposition does not connect through o. The high degree at o therefore does not enter the degree bound for the gas.

Let D=2^(1+M+b) (1+V)^k. The sum of absolute selected edge-product weights for a support of size s is at most (1+V)^(ks), since every piece has at most k crossing edges and all selected edges are incident to it or another piece in the support. By the label estimate and rank bound,
  |w(S)| <= D^s Q^(-t(s)).
There are at most (4k)^(s-1) connected sets of size s containing any given piece i: choose a rooted spanning tree of a connected set, order its children arbitrarily, and encode the resulting rooted plane tree by its depth-first walk (at most 4^(s-1) shapes), with at most k choices for each tree edge in the interaction graph. This counts all sets, possibly with repetition.

Consequently
 gamma(Q) = D/Q + D (8kD/Q)/(1-8kD/Q)
bounds sum_{S containing i} 2^(|S|-1)|w(S)| whenever Q>8kD. It tends to 0 uniformly in H. Take Q large enough that gamma<=1/2. For every U subset I, Xi(U)!=0 and
  |Xi(U)/Xi(U minus {i})-1| <= gamma       (i in U).
Proof: separate families by the unique polymer containing i, if present, obtaining Xi(U)=Xi(U-i)+sum_{S subset U, i in S} w(S) Xi(U-S). Induct on |U|, starting at Xi(empty)=1. In the induction step the ratios Xi(U-S)/Xi(U-i) are telescoping products of |S|-1 inverse previous single-site ratios, each of modulus at most (1-gamma)^(-1)<=2. Thus the deviation of the new ratio from 1 is at most gamma, which proves it nonzero as well. In particular, for J subset I,
  |Xi(I-J)/Xi(I)| <= (1-gamma)^(-|J|).
This proves (i), since all piece polynomials are nonzero by induction. All bounds are independent of the number of pieces.

## 5. The marked pattern invariant

Now let W have m>=2 marks, choose the median center as in section 2, and use the same normalized gas expansion. Let A={i:m_i>0}, a=|A|<=M. Divide the vector of all restricted global spin sums by q prod_i Z_H_i. For each selected-edge term identify its family F of nontrivial selected components meeting A. Their supports are disjoint, and set J=A union (union_{S in F} S). The remaining nontrivial selected components are contained in I-J and do not involve any marks. Summing them gives the scalar Xi(I-J) exactly: there are no selected edges between these components and J, and with o fixed the independent piece label assignments factor; the output pattern depends only on pieces in A and, if marked, o. Thus the final vector a_H,W is the sum over disjoint families F all of whose supports meet A, of a joint marked label vector for the pieces J times Xi(I-J)/Xi(I). This also covers the empty family, when J=A. The label vector sums selected edge choices defining the indicated supports and their root edges, and uses the independent piece distributions (no unproved conditional independence in the interacting graph is assumed).

For a nonempty family the l1 norm of its label vector before the Xi ratio is at most
  C_M D^a prod_{S in F} D^|S| Q^(-t(|S|)),      C_M=B_M 2^b.
Indeed use section 3 with all pieces J and the prescribed global pattern, sum over all patterns and all local pi_i, and sum absolute selected edge-product weights. We have |J|<=a+sum |S|, while the possible selected edges are all incident to the supports in F, at most k sum |S|. Together with the additive rank estimate this gives the displayed bound. Multiplying by the Xi ratio costs at most 2^|J|, and hence the sum of norms over all nonempty families is at most
  C_M (2D)^M [(1+2 gamma(Q))^M-1] = O_{k,V}(1/Q).
To justify the sum, each nonempty S meets A; assign it its least-indexed site in S intersect A. In a disjoint family those representatives are distinct, so the family is encoded injectively by choosing no polymer or a support containing the representative at each site of A. Ignoring disjointness and representative restrictions only increases the sum of positive weights. At each representative the sum of (2D)^|S| Q^(-t(|S|)) is at most 2 gamma, by the same connected-set count. Subtract the empty choice. This proves the estimate uniformly, even with arbitrarily many unmarked pieces.

For the empty family, J=A, the label vector is the exact pattern distribution of the marked vertices under independent piece sums with no selected crossing constraints. The mark distributions on W_i have l1 norms at most K_m_i by induction (we may marginalize B_i). Fix an exact internal pattern on each W_i, using ell_i labels. There is one output pattern with no cross-piece equalities, and also no equality with o if o is marked. Its coefficient relative to the product of piece pattern weights is (q)_L/prod_i(q)_ell_i if o is unmarked, or (q-1)_L/prod_i(q)_ell_i if marked, L=sum ell_i<=M. This is 1+O_M(1/Q). Every other compatible output pattern has at least one identification of labels from different pieces or with the fixed marked vertex. If it has d free label classes, d<=L-1, and its coefficient is respectively (q)_d or (q-1)_d divided by the same denominator. Incompatible patterns have coefficient zero. Hence the l1 norm of all these coefficients is at most 1+O_M(1/Q), uniformly: there are at most B_M patterns and all products have bounded degree. These statements are elementary rational identities obtained by counting injective labels; no division by a potentially zero pattern weight is used. It follows that the empty-family vector has l1 norm at most
  (1+O_M(1/Q)) prod_{i in A} K_m_i
before its scalar Xi ratio. That ratio has modulus at most (1-gamma)^(-a)=1+O_{k,V}(1/Q).

Combining the two contributions gives
  ||a_H,W||_1 <= (1+O_{k,V}(1/Q)) prod_{i in A} K_m_i + O_{k,V}(1/Q).
This is uniform in H and m<=M. There are at least two nonempty groups of marks, the groups being the W_i with m_i>0 and the singleton {o} if marked: otherwise a component would contain all m marks, contradicting the median property, or all marks would be the single o. Let g be their number. The sum of their sizes is m, so
  prod_{i in A} K_m_i = h^(m-g) <= h^(m-2) = K_m/h.
(The marked singleton contributes 1.) This strict margin closes the induction: the right side of the preceding norm bound is <=K_m for all sufficiently large Q depending only on k,V, since h>1 is fixed, 1<=prod K_m_i<2, and the two error terms tend uniformly to zero. Choose the same threshold for all m<=M and for the nonvanishing condition in section 4. No graph-size-dependent threshold has been used. This completes the simultaneous induction and proves the theorem.

The threshold is effective if desired: use the displayed geometric gamma, the explicit nonempty-family error and maxima of the finitely many rational falling-factorial estimates for L<=M; choose Q so the uniform relative-plus-additive error is less than h-1. Very large constants suffice. The proof makes no claim of linear growth in k.

## Source and scoped novelty

Brown, Hickman, Sokal, Wagner, On the chromatic roots of generalized theta graphs, JCTB 83 (2001), 272–297, arXiv:math/0012033, §6.1 Conjecture 6.2, explicitly asks for a finite universal function C(k) bounding |q-1| and separately proposes linear growth. Jackson and Sokal, Maxmaxflow and counting subgraphs, Electron. J. Combin. 17 (2010), R99, doi:10.37236/371, Conjecture 1.1, restates it for loopless graphs centered at zero; their discussion identifies block interactions as an obstacle. Sokal's multivariate Tutte survey Conjecture 9.4 is the same question. Royle–Sokal 2015 doi:10.1137/130930133 establishes a linear result for series-parallel graphs only; that is not the unrestricted problem. The Gomory–Hu theorem (1961, Multi-terminal network flows, doi:10.1137/0109047) is classical; only its actual fundamental-cut property, not merely path-minimum numerical values, is used.

Primary extracted PDF text checked (BHSW p.22, Jackson–Sokal p.3); PDF screenshot endpoints returned unavailable. Targeted searches on 2026-12-10 for the general maxmaxflow conjecture and recent chromatic root bounds, including the MathDB open entry, did not locate a prior solution for arbitrary loopless graphs. Scoped priority is favorable but requires independent checking. This manuscript solves the stated finite-function question if accepted, not the stronger linear-growth assertion or Sokal's distinct half-plane conjecture. The weighted-edge extension uses unweighted k and bounded individual v_e, and must not be conflated with weighted maxmaxflow.

**Review targets:** independently reconstruct section 3 (rational fixed-label counting and additive rank), section 4 (gas decomposition with fixed center), and section 5 (marked-family expansion, empty-family margin); check the Gomory–Hu fundamental-cut property and the order of quantifiers. Full theorem is analytic/combinatorial, not yet end-to-end Lean. No unreviewed candidate is counted as internally verified.
