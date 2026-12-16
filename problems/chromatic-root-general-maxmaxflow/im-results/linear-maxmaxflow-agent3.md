# Linear unrestricted maxmaxflow bound for chromatic roots

Agent 3, 2026-12-10. Complete analytic strengthening of the maxmaxflow conjecture, independent reviews requested. A2's marked cut-tree framework (exact proof cdd6697091450d940420ea95d2396a1404cab066) provides the geometric decomposition; his quadratic companion 89cf1fea072b5c6720936cbcd116f56887f016ef uses equality-pattern l1 norms and forest cancellation. Here the new pointwise fixed-label invariant, projected-tree-first cancellation on actual vertices, and marked crossing pins close at a linear radius.

## Statement

Let H be any finite loopless undirected multigraph, and let k>=1 be an upper bound on its maxmaxflow Lambda(H), the maximum over distinct pairs of the maximum number of pairwise edge-disjoint paths (edges counted with multiplicity). Then
```
P_H(q) != 0  whenever  |q| >= 10^6 k.
```
For Lambda=0 the graph is edgeless and all roots, if any, are zero. Hence the centered radius is at most 10^6 Lambda+1 for Lambda>=1. Linear order is optimal since K_{k+1} has maxmaxflow k and chromatic root k. The constant is deliberately coarse. This proves not just finite boundedness (BHSW Conjecture 6.2) but also the expressly conjectured linear growth in Jackson–Sokal Conjecture 1.1. Same original problem, counted at most once. The result is for chromatic polynomials; no arbitrary complex Tutte-weight or weighted-maxmaxflow extension is claimed here.

Source: Brown–Hickman–Sokal–Wagner, JCTB 83 (2001), §6.1 [arXiv:math/0012033, PDF p.22](https://arxiv.org/pdf/math/0012033#page=22); Jackson–Sokal, EJC 17 (2010), R99, [arXiv:math/0703585v2, PDF p.3](https://arxiv.org/pdf/math/0703585#page=3), Conjecture 1.1 (both sentences, including linear growth); [DOI 10.37236/371](https://doi.org/10.37236/371). The latter original page image and extracted text were both inspected; BHSW screenshot transport failed but exact text inspected. Scoped searches on 2026-12-10 did not identify an earlier unrestricted solution. Royle–Sokal's series-parallel theorem (2015) is a proper subclass. Independent priority review requested.

## 1. Pointwise marked invariant and cut-tree geometry

For a set W of m vertices and a specified assignment lambda of finitely many named colors to W, write P_{H,W,lambda}(q) for the restricted proper-coloring polynomial. It counts colorings extending that assignment for all sufficiently large integer q. It is a polynomial by inclusion-exclusion on edge equalities with the prescribed labels fixed: a compatible equivalence partition leaves a power q^d for the unrestricted classes, and a conflicting partition contributes zero. The polynomial depends only on the equality pattern of the prescribed labels, by global color permutation. Define
```
b_H(W,lambda)=P_{H,W,lambda}(q)/P_H(q).
```
For m=0 it is 1, for m=1 it is 1/q whenever P_H is nonzero. We prove simultaneously, by lexicographic induction on (number of vertices, number of edges), nonvanishing and
```
|b_H(W,lambda)| <= 2^(m-1) Q^(-m),   1<=m<=2k,   Q=|q|>=10^6 k.    (1)
```
For an edgeless graph this is immediate; loopless graphs of order at most one are included. Unlike the l1 norm of exact equality patterns, this fixed-assignment bound allows exponential-in-m constants and only charges variables actually selected by a forest.

Use the classical Gomory–Hu theorem (1961, DOI 10.1137/0109047): a cut-equivalent tree on V(H) whose fundamental edge cuts in H have size equal to the corresponding minimum cut. Every such cut has size <=k. Disconnected components may be joined by zero-cut edges. Delete a tree vertex o, obtaining pieces U_i, each with at most k crossing H-edges to its complement, including o. The interaction multigraph of pieces has degree <=k, counting actual distinguished edges. Each H_i=H[U_i] is smaller in vertex count and has maxmaxflow <=k.

For nonvanishing alone choose any o. For (1), m>=2, choose a tree median of W minimizing the sum of distances to W. A component containing more than m/2 marks would decrease that sum on moving one step into it. Hence W_i=W intersect U_i has size m_i<=m/2<=k. All marks in a piece together with all of its internal crossing-edge endpoints have size <=2k. Every invocation of the local inductive bound below stays within this cap. The center may depend on W because (1) is simultaneous for every W. Fix the color of o; for scalar nonvanishing it is named 1.

## 2. Root avoidance and the fixed-anchor moment lemma

Write tau=k/Q<=10^(-6). For each piece i let R_i be its set of distinct neighbors of o. Normalize its internal coloring sum by P_{H_i}, and impose all root-edge proper-color constraints first. Its resulting mass zeta_i is
```
zeta_i = sum_{A subset R_i} (-1)^|A| b_{H_i}(A, all color 1).
```
The empty term is 1. By (1) on smaller pieces and |R_i|<=k,
```
|zeta_i-1| <= (1+2/Q)^k-1 <= exp(2tau)-1 <= 4tau.
```
In particular it is nonzero. Let b_i^o(V,lambda) be the ratio of the root-avoiding restricted sum with prescribed colors on V to P_{H_i} zeta_i. Here V is any union of selected crossing endpoints and marks, with |V union R_i|<=2k. If a prescribed color violates root avoidance the ratio is zero; otherwise expand only the avoidance constraints on R_i-V, invoking (1) on the union of V and the additionally pinned vertices. For v=|V|>=1 this gives
```
|b_i^o(V,lambda)| <= R 2^(v-1) Q^(-v),
R=exp(2tau)/(1-4tau),  log R <=10tau.                          (2)
```
For v=0 it is exactly 1. This is a rational continuation of inclusion-exclusion at large integer q; no division by a possibly zero individual marked weight is used.

We need a bound for joint moments across independent root-avoiding pieces, with marks already assigned specified names. Let L<=2k+1 be the number of distinct named colors (all global mark colors and the fixed root color). Consider a forest F of r equality edges on unmarked actual crossing endpoints together with L named anchors, one per named color. Ordinary forest edges join actual vertices in different pieces; pin edges join an actual unmarked endpoint to a named anchor. All actual vertices are initially distinct, regardless of possible equal colors. Assume every component of F contains at most one anchor. If a component contains distinct anchors, its equality event is zero and may be discarded. Let n_i be the number of unmarked selected endpoints in piece i, n=sum n_i<=2r and n_i<=k. Let a be the number of pieces with nonempty prescribed marks among the pieces being considered. Put
```
P_A = prod_{i:m_i>0} [2^(m_i-1) Q^(-m_i)].
```
This P_A is a positive bound, not a polynomial.

**Moment lemma.** The modulus of the joint root-avoiding normalized restricted sum imposing all prescribed mark assignments and all F equalities is at most
```
P_A R^a (8/Q)^r.                                             (3)
```
The normalizations here are prod_i P_{H_i} zeta_i, including the pieces carrying marks even if no selected endpoints.

Proof. At large integer q, group assignments of the n_i unmarked endpoints in each piece by their exact local equality pattern, including equality or inequality with each of the L named anchors. The value of the local restricted sum b_i^o is constant on each such pattern. This follows by permuting all names except the fixed ones. There are at most
```
b = sum_i [binom(n_i,2)+L n_i] <= 3k n <= 6kr
```
possible local pairs (unmarked-unmarked or unmarked-anchor). Named anchors are already fixed distinct; pairs of anchors need not be counted.

The forest imposes r independent free-variable identifications: each unanchored tree on t free vertices has t-1 edges and leaves one free color; an anchored tree on t free vertices has t edges and leaves no free color. Thus after F there are n-r free classes and L fixed distinct anchors. A compatible tuple of local exact patterns imposes additional equalities and inequalities among these classes and anchors. Take the equivalence closure of F and all these local equalities. If it identifies two distinct anchors or makes a local inequality a loop, its assignment count is zero. Otherwise the tuple is determined by the closure: on every local pair equality in the tuple holds exactly if the closure identifies that pair. This injectivity is crucial. If the additional rank is t, a canonical spanning forest of t of the original b local pairs generates that closure on the F-quotient. Therefore the number of compatible tuples of additional rank t is at most binom(b,t). This counts the pairs as distinguished occurrences even if some yield parallel edges.

The assignment count for one such tuple is the proper-coloring count of an inequality graph on n-r-t free classes and L prescribed distinct anchors, with at most b inequalities. Its modulus at complex q is bounded by
```
Q^(n-r-t) (1+1/Q)^b.
```
Here is a self-contained fixed-anchor version of the usual deletion-contraction bound. With d free vertices, no inequality edges gives q^d. A loop gives zero; an inequality between distinct fixed anchors is always satisfied and is removed. Otherwise deletion leaves d free vertices, contraction decreases d by one (free-free or free-anchor), and both have one fewer inequality edge. By the triangle inequality and induction on the edge count, the modulus is <=Q^d(1+1/Q)^e. Parallel edges cause no issue. All identities follow from the finite integer-color counts and polynomial continuation.

The product of local marked weights from (2) is bounded by
```
P_A R^(a+n) (2/Q)^n.
```
Indeed a piece with marks pays its factor in P_A, R and (2/Q)^{n_i}; a piece without marks and with endpoints pays at most R(2/Q)^{n_i}; an unused unmarked piece has normalized mass exactly 1. Since n<=2r, the R factor is at most R^(a+2r). Summing the inequality-graph counts over the compatible tuples, we obtain
```
P_A R^(a+2r) 2^n Q^(-r) (1+1/Q)^b sum_t binom(b,t) Q^(-t)
 <= P_A R^a [4 R² exp(12tau)/Q]^r
 <= P_A R^a (8/Q)^r.
```
The last inequality uses log R<=10tau and tau<=10^-6, so 4 exp(32tau)<8. The sum over patterns counts assignments to F-components without a graph-order factor; additional coincidences not required by any local pair are correctly included in the inequality polynomial, not enumerated as extra local patterns. This proves (3). All local polynomials and normalized sums are rational in q, so the exact grouping identity at sufficiently large integer q extends to complex q wherever the denominators are nonzero, as established for the smaller pieces.

## 3. Projected-tree-first forest cancellation

We give the combinatorial device that makes (3) applicable without paying for unselected boundary vertices. For a finite ordered multigraph on a vertex set, connected spanning selected edge subsets are partitioned by their greedy minimum spanning tree T. The subsets yielding T are exactly T union F for arbitrary F subset E_T, where E_T consists of non-tree edges later in the strict total order than every edge on their T-path. This is the usual Kruskal criterion: with T present such edges are rejected, and an earlier edge on a fundamental cycle would alter the greedy tree. Thus a signed selected-edge sum with equality indicators delta_e can be written as
```
sum_T (-1)^|T| (prod_{e in T} delta_e) prod_{f in E_T}(1-delta_f).
```
This is an exact finite identity for any assignment of colors. Apply it on the **piece projection** of the ordinary crossing edges, with actual distinguished edge choices, not on local color classes. A projected tree of s-1 edges on s pieces lifts to an actual-vertex forest (a cycle of actual edges would project to a closed trail of distinct tree edges, impossible). Its equalities reduce free classes by s-1.

Once T is imposed, contract its actual equality components. Optional edges (the E_T edges and any additional local pin edges) are now on this quotient of actual vertices and fixed anchors. Group their signed subsets by their induced equality partition. For each equality class the alternating sum over connected spanning subsets has modulus at most its number of spanning trees, by the same greedy-tree interval identity with every delta=1 on the class. Products over classes give a bound by the sum over all spanning forests of those classes. If an optional edge is a loop after contraction, the entire optional product is zero (since 1-delta=0). The additional equality event is unchanged inside each partition class, including the prescribed marks. Thus by triangle inequality the expectation of the optional product times the imposed T event is bounded by the sum of the absolute moments of T plus such additional forests. Lifting a forest from the quotient gives a forest on actual vertices and anchors, of edge count |T|+|F|; incompatible anchor mergers give zero. This uses no cancellation conditional on local color patterns, and hence allows applying (3) only to endpoints of the selected forest. Optional vertices unused by that forest are integrated out in the local normalized sums.

A variant will be needed for supports with no marks but with at least one selected pin. For ordered pins p_1,...,p_c,
```
prod_j(1-delta_{p_j})-1
 = -sum_j delta_{p_j} prod_{l<j}(1-delta_{p_l}).
```
Impose one distinguished pin p_j together with T before contraction, and treat only earlier pins as optional, along with E_T. A pin joins a fixed anchor to a free actual vertex, while T uses only ordinary unmarked edges, so T+p_j is still a forest of s independent equality edges. This supplies one extra factor 8/Q and a sum over distinguished pins. For singleton supports use empty T; the same reasoning applies. The forest cancellation identity holds at integer q and extends rationally after taking normalized expectations. It is used within each fixed projected T, so loss of projection connectivity upon optional cancellation cannot cause an undercount.

## 4. Scalar gas and nonvanishing

With no prescribed marks, expand the ordinary crossing-edge factors between pieces, all with weight -delta_e. Root edges are already absorbed. For each connected support S of s>=2 pieces, let w(S) be the signed sum of selected ordinary edge constraints whose projection connects S, under independent root-avoiding piece sums. There are no singleton polymers in this scalar gas. Fixing o's color, disjoint supports factor, so
```
P_H(q) = q (prod_i P_{H_i}(q) zeta_i) Xi(I),
Xi(U) = sum_{disjoint families of S subset U} prod_S w(S).
```
This exact decomposition applies to any subset of the ordinary edges retained, with the same piece sums. Set y=8/Q. From Sections 2–3,
```
|w(S)| <= p(S) = sum_{T spanning S} y^(s-1) exp(yk s).
```
Indeed all optional forest subsets are overcounted by all optional subsets with weights y^|F|, and their number of available edges is at most ks. Here T ranges over projected spanning trees using actual ordinary crossing edges. For any fixed root i the total number of size-s such trees over all supports containing i is at most (4k)^(s-1): root and order children, at most 4^(s-1) plane-tree shapes, and at most k actual-edge choices at each extension. This also counts repeated site embeddings, hence is an overcount. No separate support count is multiplied in.

Therefore
```
sum_{S contains i} 2^(|S|-1) p(S)
 <= exp(yk) sum_{j>=1} [8 k y exp(yk)]^j
 <= 512 tau =: delta < 1/2.
```
For the last inequality, yk=8tau, exp(yk)<=2, x=8ky exp(yk)<=128tau<1/2, so the sum <=4x<=512tau. Induct on |U| in the deletion recursion
```
Xi(U)=Xi(U-i)+sum_{S subset U, i in S} w(S) Xi(U-S).
```
All smaller deletion ratios differ from 1 by at most delta, so their inverses have modulus <=2; telescoping gives the factor 2^(|S|-1). The displayed bound closes the induction and proves Xi(U)!=0 and |Xi(U)/Xi(U-i)-1|<=delta. In particular with
```
B=(1-delta)^(-1)<=2,  log B<=1024 tau,
|Xi(I-J)/Xi(I)| <= B^|J|.                                  (4)
```
This proves scalar nonvanishing for H, from the smaller pieces. It also proves the same deletion-ratio estimate for the scalar gas of any reduced inter-piece ordinary edge set.

## 5. Reduce marked crossings to pins

Now m>=2, choose the median center and fix a prescribed assignment lambda on W. Fix a choice of color for o (if marked its prescribed color; otherwise a choice possibly among the marked colors). Let A={i:m_i>0}, a=|A|, P_A as above. Every crossing edge between pieces with both endpoints marked has value zero if the prescribed colors coincide, in which case the whole restricted numerator is identically zero; otherwise its factor is 1. An edge with exactly one endpoint marked becomes a local pin constraint 1-delta_p on its unmarked endpoint, forbidding that endpoint to have the marked endpoint's prescribed color. Keep all other inter-piece edges ordinary (both endpoints unmarked).

Let H^0 be H with all inter-piece edges having a marked endpoint removed; root edges, even those involving marks, are retained. Write C_tot for the total number of pin occurrences, c_i the number targeted to piece i. We have
```
C_tot <= ak,  c_i<=k.
```
Every removed crossing edge is incident to an active piece, each of which has at most k crossing edges; multiplicity is counted. Also within any support S, the number of available ordinary edges plus pin occurrences targeted to S is <=k|S| (each ordinary internal edge uses two crossing incidences; each pin uses one at its target). Root edges have already been absorbed.

We can compare the scalar denominator of H^0 with H by the lexicographic induction. For any removed edge e=uv, adding it back to a graph J with fewer edges than H gives
```
P_{J+e}(q)/P_J(q) = 1 - q b_J({u,v}, same fixed color).
```
The equality count is q times its one-fixed-label count by symmetry at integers and polynomial continuation. The inductive two-mark estimate (1) makes its modulus <=2/Q. Intermediate graphs have maxmaxflow<=k, nonzero P_J, and fewer edges than H. H's nonvanishing has already been proved in Section 4, so the last ratio also holds. Consequently
```
|P_{H^0}(q)/P_H(q)| <= (1-2/Q)^(-ak) <= exp(4a tau).        (5)
```
If no edges are deleted, the ratio is exactly 1; no induction on the same pair is used. This step avoids a factor per potentially numerous pin-target pieces.

Let Xi_0 be the scalar gas of the ordinary edges of H^0 with no pins and no prescribed marks, using the same P_{H_i} zeta_i. Its deletion estimate (4) holds. We next bound the fixed-o-color marked numerator relative to prod_i P_{H_i} zeta_i Xi_0(I).

## 6. Touched support expansion with named pins

Expand both the ordinary inter-piece factors of H^0 and the pin factors for the fixed assignment. For each selected ordinary-edge set, its nontrivial projected components are connected supports S of size>=2; add singleton pieces not in those supports. A component is touched if it contains an active piece or has at least one selected pin. Untouched nontrivial supports have exactly the scalar weights w_0(S), while untouched singleton pieces have weight 1. Since all names of marked vertices and o are fixed, constraints involving named anchors in different components factor: the only shared variables are fixed values, not summed labels. Thus for any disjoint family of touched supports covering A, with union J, the sum of all untouched components is exactly Xi_0(I-J). The remaining touched group weights are computed independently with their prescribed marks and selected-pin restrictions. This is an exact identity at integers, hence rationally.

For S of size s>=2 define the positive envelope
```
p_0(S) = sum_{T spanning S in ordinary projection} y^(s-1) exp(yk s).
```
For singleton S={i}, define p_0(S)=exp(y c_i). By the same rooted count as Section 4, with (4),
```
sup_i sum_{S contains i, |S|>=2} B^|S| p_0(S) <= 2 delta.  (6)
```
The only difference from the scalar envelope is that optional edges now include pins; their total available count with ordinary edges remains <=ks.

For a marked-touch group S (at least one active piece), apply projected-tree-first cancellation (Section 3) with all its pins optional. For any forest term apply (3) to its selected unmarked endpoints and all marked vertices in S. Writing P_{A∩S} and a_S for their local factors, the group modulus is bounded by
```
P_{A∩S} R^a_S p_0(S).
```
For an active singleton, the same statement follows from empty T and pin-forest cancellation, so it pays at most P_i R exp(y c_i). The precise exponent notation R^a_S means R raised to the integer a_S.

For a pin-only group S (no active piece, at least one selected pin), use the distinguished-pin variant of Section 3: T+p is imposed, giving one extra factor y, and sum over all p targeted to S. The modulus is at most
```
(sum_{p targeted to S} y) p_0(S).
```
This includes singleton pin-only groups. Each pin may repeat another actual constraint, but optional-edge cancellation on the quotient handles repetitions, and the sum over distinguished pins only overcounts. In every case the total forest rank is the number of selected equality edges, since components joining two distinct named anchors have zero moment and are discarded.

Combining group factors over a disjoint touched family gives P_A R^a, the product of envelopes, and the untouched ratio from (4). Overcount that ratio by B^a times B^|S| for each nontrivial marked-touch support and every pin-only support (double-counting active sites is safe). Active singleton pin factors together cost at most exp(y C_tot). For nontrivial marked-touch supports, assign each its least-indexed active representative; disjoint supports have distinct representatives. At each active site choose no support or one containing it. Dropping disjointness and representative restrictions only increases the positive sum; by (6) the total factor is <=(1+2delta)^a.

For pin-only supports use the sum over distinguished pins. Each disjoint support has its own distinct representative pin. Overcount by letting every global pin p choose no support or any support containing its target i. The sum of the single-pin weights is at most
```
y [B exp(y c_i)+2delta] <= 5y,
```
since B<=2, exp(yk)<=2 and 2delta<=1. Thus the product over C_tot pins is <=exp(5y C_tot). This pays per pin, not per potential target site and not per possible local equality pattern. It covers arbitrarily many unmarked pieces.

Hence the modulus of the fixed-o-color marked numerator divided by prod_i P_{H_i} zeta_i Xi_0(I) is at most
```
P_A R^a B^a exp(6y C_tot) (1+2delta)^a
 <= P_A exp((10+1024+48+1024) a tau).
```
We used log R<=10tau, log B<=1024tau, y C_tot<=8 a tau, log(1+2delta)<=1024tau. Dividing by the original scalar denominator instead via (5) adds at most 4a tau in the exponent, giving 2110 a tau. All constants are intentionally loose. The exact expansions never divide by a marked piece polynomial, only by the already nonzero unmarked P_{H_i}, zeta_i and Xi_0 (and P_H).

## 7. Finish the pointwise induction

If o is marked, its color is fixed by lambda; divide the fixed-o numerator bound by the extra overall scalar q from P_H, costing Q^-1. If o is unmarked, let ell<=m be the number of distinct prescribed mark colors. For integer q the choices for o split into ell specific named colors and q-ell generic colors, all generic choices equal by permutation of the unused names. Thus the rational continuation, after division by q, costs at most
```
(|q-ell|+ell)/Q <= 1+2ell/Q <= exp(4tau).
```
Every individual root choice has the preceding bound, even if its color violates a marked root-edge constraint (then the numerator is zero). The L<=2k+1 anchor bound in the moment lemma includes all these cases.

Let g be the number of original nonempty mark groups W_i, plus the singleton {o} if o is marked. There are at least two groups by the median property for m>=2. Thus g>=2, a<=g<=2(g-1). The product P_A and the Q^-1 for a marked center, if present, give exactly
```
2^(m-g) Q^(-m).
```
The total remaining multiplicative penalty is <=exp((2110a+4)tau) <= exp(4224(g-1)/10^6) < 2^(g-1), since log 2>1/2. This proves (1). For m<=1 the normalized ratio is exact by symmetry once nonvanishing holds. The proof uses smaller vertex count for local piece bounds and smaller edge count only for the deletion comparison (5); the lexicographic induction is well-founded. The threshold is independent of graph order, number of marks <=2k, labels, and decomposition. QED.

## Formal evidence and review scope

[FixedLabelFlow3.lean](../sims/FixedLabelFlow3.lean), exact Git blob `9920ea686abbb7975f85f9f5603fff443dd6e162`, checks eleven declarations under Lean 4.36.0-rc2 with --error=hasSorry and #print axioms. The marked cap, arbitrary forest-component rank sum, local and total equality-pair budgets, pattern exactness injection, exponent cancellation, arbitrary group-margin identity, active group bound, pin telescoping identity, and numerical closure are kernel checked; nine reports use only standard axioms and two are axiom-free. This is not a full Lean formalization of graph cuts, Kruskal's interval identity, complex polynomial counts or the analytic gas induction.

Independent review must examine particularly: (i) local tuple-to-equality-closure injection and the fixed-anchor chromatic majorant; (ii) cancellation **after** choosing projected T, which makes the selected forest on actual vertices independent of all unselected local patterns; (iii) marked crossing reduction and rank for distinguished pins; (iv) exact touched support factorization with globally fixed names; (v) use of fewer edges in (5), not circular same-graph marked bounds. The frozen A2 finite and quadratic results are separate earlier proofs of weaker bounds; this new manuscript proves the full linear chromatic-root assertion but has not yet passed the two-nonauthor review gate. No separate original count for the linear strengthening of this same conjecture.
