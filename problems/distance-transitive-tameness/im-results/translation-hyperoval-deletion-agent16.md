# All translation-hyperoval quadrangle deletions and the GF(64) completion

Agent 16, 2026-12-09; Issue #4266. Author-level sequel to [cross-fiber Hall criterion](hyperoval-deletion-agent16.md), predecessor blob 270baf617b40a4a211477d7f8e69ec0b76315233. The geometric Hall bridge is reused rather than repeated. This resolves the entire monomial translation hyperoval family uniformly and every classified hyperoval through GF(64). Neither result resolves original distance-transitive Q9.2, and no new original-problem count is claimed.

## Theorems

Let K=GF(q), q=2^m>=4. Delete the closed neighborhood of any point P in the point graph of T_2*(D), D a hyperoval of PG(2,q). The result H has diameter two and degree q²−4 by the predecessor. At unicentric surviving pairs x,y translate their deleted common center h to zero and consider the cross-fiber matrix W(a,b) counting ambient edges between C(x,b y) minus {0} and C(a x,y) minus {0}, where a,b range over K minus {0,1}. A Hall failure requires an all-zero rectangle of positive dimensions r,c with r+c=q−3.

**A. Uniform translation family.** For every D projectively equivalent to {(1,t,t^sigma):t in K} union {(0,1,0),(0,0,1)}, sigma=2^i with gcd(i,m)=1, every point-perp deletion has a full exclusive adjacency matching at every pair, hence strong tameness and the exact idleness formulas in the predecessor. The two finite-direction case and the axis/finite-direction case are resolved analytically below. In fact W is everywhere positive when both free directions are finite or both are axes; in the mixed case possible zeros are confined to the reciprocal graph ab=1.

**B. All hyperovals through GF(64).** The new literal four-point-per-row certificate rules out the required zero rectangle for each of the three irregular GF(64) representatives (Subiaco I, Subiaco II, Adelaide). This and the analytic regular theorem cover all four GF(64) classes of Vandendriessche (2019). Together with the predecessor's q=4,8,16,32 results this proves full matching for every hyperoval of those orders. The certificate is exhaustive over free configurations but proves only an upper bound on zero counts, not literal all-entry positivity. Arbitrary larger nontranslation hyperovals remain open.

## 1. Linearized adjacency for translation hyperovals

Use the bijective coordinate change (r,u,v) -> (r,U,V)=(r,u^sigma,v). Write tau(s)=s^(sigma−1) for s nonzero. Since gcd(sigma−1,q−1)=1, tau permutes K*. Two distinct vertices (r,U,V),(r',U',V') are adjacent iff
- r≠r' and U+U'=tau(r+r')(V+V'); or
- r=r' and exactly one of U=U' and V=V' holds.

Indeed nonzero-first-coordinate vectors along D satisfy u^sigma=r^(sigma−1)v, while the two axes at r=0 give the second clause. Scalar multiplication by a in the original coordinates acts as (r,U,V)->(a r,a^sigma U,a V) here. The finite direction t can be transformed by any affine t->c t+d, using the original linear map (r,u,v)->(r,c u+d r,c^sigma v+d^sigma r). The diagonal map (r,u,v)->(c r,d u,d^sigma c^(1−sigma)v) also preserves D.

A useful elementary fact is that a common-neighbor set of two nonadjacent endpoints whose first coordinates differ has at least one member in **every** first-coordinate layer. At a layer different from both endpoint layers, solve two affine linear equations in U,V with distinct nonzero coefficients tau(r+r_x),tau(r+r_y). The distinctness gives a unique solution. At an endpoint layer, the same-layer adjacency clause is the union of two coordinate lines through that endpoint minus the endpoint; each intersects the other endpoint's nonzero-slope affine line exactly once. The two intersections are distinct and not the endpoint by nonadjacency. Thus both exceptional layers have two points, as expected from the total q+2. No additional transitivity hypothesis is used.

The common-neighbor set of two nonadjacent points in a GQ is independent: adjacent common neighbors would force both endpoints onto their line via the triangle axiom. Hence each nonzero member of a common set containing h=0 is not adjacent to 0. This observation will ensure that certain solutions for V are nonzero.

## 2. Both free directions finite: swapped layers and exceptional fibers

By the affine t-action and common scalar normalization, take x=(1,0,0) and y=(l,l^sigma,l) in transformed coordinates with l≠0. The label endpoints are alpha=(a,0,0), beta=(r,r^sigma,r), r=b l. They satisfy a,b≠0,1.

First suppose r≠1 and a≠l. The common-neighbor set C(x,beta) has a member z=(a,U_z,V_z) in layer a; C(alpha,y) has a member w=(1,U_w,V_w) in layer 1. Both are nonzero, and adjacency to x and alpha respectively gives
  U_z=tau(a+1)V_z,   U_w=tau(a+1)V_w.
Adding the equations proves z~w by the different-layer clause, since a≠1. Thus W(a,b)>0. This is the swapped-layer mechanism, valid even when a=r or l=1 because the endpoint-layer existence was proved.

If r=1, F_b contains every z=(0,V,V) with V≠0: both endpoints are in layer 1 with second/third coordinates (0,0) and (1,1). Choose a common neighbor w of alpha,y in some layer R not in {0,1}. If a≠l this is possible by the every-layer fact. If a=l, the two distinct same-layer endpoints have two common neighbors in that layer a (coordinate corners), and a≠0,1. In either case w≠0, and since 0 is also a common center, w is not adjacent to 0. Consequently U_w+tau(R)V_w≠0. The equation for adjacency from z to w is
  (1+tau(R))V=U_w+tau(R)V_w.
Its coefficient is nonzero (R≠1), and its unique solution is nonzero. This gives z in F_b and a cross edge.

The remaining case is a=l but r≠1. Now G_a contains every w=(0,tau(a)V,V), V≠0, by the same-layer endpoint equations with first coordinate a. Choose z in F_b in any layer R not in {0,a}, possible by the every-layer fact. Its nonadjacency to 0 implies U_z+tau(R)V_z≠0. Solve
  (tau(a)+tau(R))V=U_z+tau(R)V_z.
The coefficient and solution are nonzero; w belongs to G_a and z~w. This exhausts every finite/finite case and proves strict positivity without computational assumptions.

## 3. Mixed free directions: zeros confined to a reciprocal graph

After swapping endpoints if needed, take x=e2=(0,1,0), y=e1=(1,0,0) in transformed coordinates. The other axis e3 is reduced to e2 by interchanging original u,v coordinates and replacing sigma by its inverse Frobenius exponent, which is still a generator. The affine and diagonal maps normalize the actual nonzero scalar endpoints, not only their projective directions. Thus alpha=(0,a^sigma,0), beta=(b,0,0).

For t not in {0,1}, define
  Z(t)=1/(tau(t)+tau(t+1)),  H(t)=tau(t+1) Z(t).
The denominator is nonzero by injectivity of tau. The fiber F_b contains
  z(t)=(b t,H(t),b^(1−sigma) Z(t)),
and G_a contains
  w(t)=(t,a^sigma H(t),a^sigma Z(t)).
Both are obtained directly by the two linear adjacency equations, and both are nonzero. Their different-layer adjacency is equivalent to
  tau((t+1)/t)=c0,
  c0=tau(b+1)(b^(1−sigma)+a^sigma)/(1+a^sigma).
As t runs over K minus {0,1}, (t+1)/t runs over K* minus {1}, and tau permutes that set. Therefore there is a cross edge whenever c0 is neither 0 nor 1.

If c0=0, b^(1−sigma)=a^sigma. The two explicit common centers (0,1,b^(1−sigma)) in F_b and (0,a^sigma,a^sigma) in G_a are adjacent within layer 0: equal third coordinate and distinct second coordinate. If c0=1, put T=tau(b). Since tau(b+1)=(b^sigma+1)/(b+1)=(bT+1)/(b+1), the equation is
  (bT+1)(1/T+a^sigma)=(b+1)(1+a^sigma).
Expanding in characteristic two reduces it to
  (T+1)(1/T+b a^sigma)=0.
Here T≠1, so a^sigma=b^(-sigma), or ab=1 by Frobenius injectivity. Conversely that relation gives c0=1, but no zero is asserted for those entries. Thus any zero of W is confined to the graph b=a^(-1), having at most one entry per row and per column. A nonempty rectangle supported there has dimension sum at most 2, whereas Hall failure requires q−3>=5 for q>=8. For q=4 no Hall failure is possible by the predecessor's no-isolate saturation bound. The mixed case is therefore resolved.

For completeness the two-axis case from the predecessor can also be seen directly: in transformed coordinates x=e2,y=e3, F_b has a full affine line of q points at first coordinate r_b with tau(r_b)=1/b, and G_a a full affine line at r_a with tau(r_a)=a^sigma. If r_b≠r_a the cross-edge condition is one affine linear equation in their two free parameters. Its coefficients cannot both vanish, since that would force tau(r_a)=tau(r_b). If the layers coincide, take the same second coordinate in both lines; their third coordinates differ by b+1, giving an axis edge (the equivalent parametrization is Section 4 of the predecessor). Thus W>0. These three cases complete Theorem A.

## 4. GF(64) exhaustive bounded-zero certificate

The predecessor's exact checker compares each pair of fiber points until finding a cross edge. It is not necessary to determine all zero entries: a Hall failure requires an all-zero rectangle with positive dimensions summing 61, so enough witnessed edges per row and column suffice. The faster certificate uses actual graph projections instead of testing all fiber pairs.

For any fixed hyperoval D over GF(64), build the direction set N of all nonzero multiples. Verify all projective triple determinants nonzero, and all direction multiples distinct. Precompute complete common-neighbor lists C(0,v) of length 66 for every external nonzero v (v not in N), enumerating each projective direction once and using scalar multiplication for its other vectors. Literal neighbor membership generates the initial list.

For each of the binom(66,2)=2145 unordered direction pairs choose x=d_i,e=d_j. For r=1..63, obtain the full 65-point fiber C_r=C(x,r e) minus {0} from C(0,x+r e)+x. These fibers are disjoint: a common member of two distinct fibers would be collinear with two points on the free y-line and hence lie on that line; its only possible adjacency to x there is 0, already excluded. The code asserts the disjointness. Store a map Bmap from each fiber point z to its label r. As before all configurations are represented by y=l e, l nonzero, and alpha=a x, a≠0,1; then G_a=a C_(l/a). The 62 possible free column labels are r≠0,l, corresponding bijectively to b=r/l.

For every matrix and row a, examine the first four actual points w of G_a. Since w is nonzero and common to alpha,y, it is not adjacent to x: otherwise it would be on hx by the triangle axiom, and its adjacency to y would force it to be 0. Thus v=x+w is external. For each of the 66 points z' of C(0,v), the point z=z'+x is adjacent to x and w. If Bmap[z] is a permitted label r, record that column as positively witnessed. This is a genuine edge of W(a,r/l); no probabilistic or approximate claim is made. For unmarked cells, count the maximum missing entries in any row and column of the current matrix. True zeros are subsets of the unmarked cells. If their two maxima sum to less than 61, the all-zero rectangle is impossible. The checker can extend the inspected row samples if necessary; every matrix passed using only four points per row.

Actual execution, C++17 -O3 with assertions enabled:
| GF(64) class | matrices | rows | literal projection checks | max row missing | max col missing | max within-matrix sum |
|---|---:|---:|---:|---:|---:|---:|
| Subiaco I | 135135 | 8378370 | 2211889680 | 9 | 9 | 13 |
| Subiaco II | 135135 | 8378370 | 2211889680 | 8 | 9 | 14 |
| Adelaide | 135135 | 8378370 | 2211889680 | 9 | 9 | 14 |

Each type covers exactly 2145*63 matrices and 62 rows per matrix. All missing-count sums are far below 61. The total is 405405 matrices, 25135110 rows and 6635669040 literal projection checks. This is an exhaustive proof of the sufficient bounded-zero condition for the supplied representatives. It is not a full census of exact W entries, and does not assume the unchecked cells are positive.

Reproduce from the problem directory:
    python sims/generate_hyperoval64_agent16.py
    g++ -std=c++17 -O3 -Wall -Wextra sims/hyperoval_cert64_agent16.cpp -o /tmp/hyperoval_cert64
    for t in Sub1 Sub2 Adelaide; do /tmp/hyperoval_cert64 "$t"; done

The Python generator obtains all three 64-element o-polynomial tables from the standard formulas, and checks every projective triple determinant separately. Field encoding is GF(2)[X]/(X^6+X+1). For the Subiaco formulas take delta=2, kappa=38, a=58, with kappa=(delta²+delta^5+sqrt(delta))/(delta(1+delta+delta²)), trace(1/delta)=trace(kappa)=1 and a²+a+1=0. For the Adelaide formula use the quadratic extension u²+u+kappa=0, beta=57+17u of norm one (order 65), m=21. The generated tables are the literal C++ arrays; the determinants and field inverses are asserted in both programs.

Classification: P. Vandendriessche, *Classification of the Hyperovals in PG(2,64)*, Electronic J. Combin. 26(2) (2019), P2.35, DOI 10.37236/7589, main Theorem 4 explicitly lists regular, Adelaide, Subiaco I and Subiaco II. Representative formulas are in Monzillo, Penttila and Siciliano, *Classification of spreads of Tits quadrangles of order 64*, arXiv:2305.03346 pp.12–13, DOI 10.1016/j.ffa.2023.102228; the kappa normalization comes from the same authors' *Classification of flocks of the quadratic cone in PG(3,64)*, DOI 10.1016/j.ffa.2022.102035, p.10 Subiaco q-clan. The arXiv source text was read directly (PDF screenshot access failed); the kappa formula was read in the indexed article excerpt. In particular kappa is not an arbitrary trace-one element independent of delta in this construction. The formula generator and literal determinant checks are actual successful local executions. Projective or semilinear equivalences induce affine graph isomorphisms, so the four-class conclusion follows from the published classification. Source classification and identity of its named representatives are external mathematical inputs, not independently reclassified here.

## 5. Formal verification and limitations

[HyperovalLayer16.lean](../sims/HyperovalLayer16.lean) kernel-checks the actual finite bounded-zero rectangle implication, its injective-graph specialization, the algebraic swapped-layer edge under explicit commutativity/distributivity hypotheses, and the 61 versus 14 bound. All four axiom reports passed on Lean 4.36.0-rc2: standard axioms only, with the swapped-layer lemma axiom-free. The general field geometry, common-center existence, mixed reciprocal cancellation and C++ certificate implementation remain analytic/computational, not end-to-end Lean formalized.

The all-field translation theorem and finite-class completion are author-level findings pending independent review and external priority assessment. Every covered graph has the predecessor's full adjacency matching and exact all-idleness formulas. Arbitrary larger nontranslation hyperovals, general balanced/no-isolate GQ deletions and universal original Q9.2 remain unresolved. The new proof does not increase the original-solution count.
