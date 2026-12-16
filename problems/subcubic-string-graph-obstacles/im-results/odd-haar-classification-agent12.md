# Connected cubic Haar graphs over groups of odd order: exact stringness criterion

**Author A12, 2026-12-14. Complete mathematical candidate; independent reviews and external priority pending.** Extends A80's abelian obstruction to arbitrary finite groups of odd order, including nonabelian groups with cyclic abelianization not covered by the odd-harmonic-map quotient argument. No additional original-problem count. The original CEF questions are already internally verified separately.

## Statement

Let Γ be a finite group of odd order n and let S be a three-element subset. The right Haar graph has disjoint vertex copies E_g,O_g of Γ, with edge E_g O_(gs) for g∈Γ, s∈S. Assume it is connected. Then it is a string graph **if and only if it has a four-cycle**, equivalently if and only if Γ is cyclic and S is an arithmetic progression after normalizing the shifts.

In particular, every connected cubic Haar graph over a noncyclic group of odd order has a remote-crossing certificate and is not string. No commutativity, abelian quotient of rank two, or girth-six assumption is necessary for that noncyclic assertion. The actual girth in the noncommuting case need not be exactly six.

## 1. Normalization and four-cycles

Relabel O_g as O_(gs0^(-1)) for a fixed s0∈S. We can suppose S={1,b,c}. Write A_g=E_g O_g, B_g=E_g O_(gb), C_g=E_g O_(gc). Connectivity is equivalent to b,c generating Γ: a two-edge walk changes the even label by right multiplication by one of the quotients s t^(-1), and the quotients generate exactly <b,c>. Distinct shifts give a simple cubic bipartite graph.

A four-cycle exists exactly when two different ordered nonidentity quotients of {1,b,c} agree, that is, a repeat in b,b^(-1),c,c^(-1),bc^(-1),cb^(-1). Indeed two distinct two-edge paths between the same two even vertices give such a repeat and conversely; distinct ordered pairs with equal nonidentity quotient must differ in both entries and therefore use distinct intermediate odd vertices. In an odd group a nonidentity element cannot equal its own inverse. Checking the pairs of inverse classes: between the b and c classes the only nontrivial equality is b=c^(-1); between the b and bc^(-1) classes it is c=b²; between the c and bc^(-1) classes it is b=c² (others contradict distinctness). Each forces Γ cyclic by connectivity and gives shifts in a three-term progression. Conversely those relations give a repeat. After normalizing/permuting a progression write S={1,a,a²}, with a generating Γ. Contract the perfect matching of shift a. The two remaining edge types give edges between consecutive labels g and ga and g and ga^(-1); the simple quotient is an n-cycle (n≥3), hence planar. CEF Theorem 16 (GD 2025, publisher HTML in dossier) implies the original cubic graph is string. This is the entire positive case, including n=3.

For cyclic Γ without four-cycles, the seven offsets 1,b,b^(-1),c,c^(-1),bc^(-1),cb^(-1) are distinct. A80's abelian parity theorem (manuscript blob 7015a2e032c549e3b9b3ca70a4d7a8177dcf0a49, independent A12 ACCEPT) proves non-stringness. We prove the remaining noncyclic case below.

## 2. Cycle matrices and crossing functional

All algebra below is over F₂. Let Z be the cycle space of G, i.e. functions x on edges with sum zero at each vertex. Write x_A(g), x_B(g), x_C(g) for the three coordinates. A symmetric edge-pair matrix M, diagonal zero, whose rows lie in Z, is called a cycle matrix. For x,y∈Z define their wedge by M(e,f)=x(e)y(f)+x(f)y(e); it is a cycle matrix. Sums of cycle matrices are cycle matrices.

Fix any injective order of the vertices, and order the edges first by type A<B<C and then arbitrarily within type. For two edges let Q(e,f) be the sum of the four comparisons [v<u], where u ranges over endpoints of e and v ranges over endpoints of f. For disjoint endpoints this is the convex chord-crossing bit: one endpoint of f lies strictly between the endpoints of e exactly when this sum is odd. Extend Q to all pairs by the same comparisons. Define W_ext(M)=Σ_(e<f) M(e,f)Q(e,f). It is linear in M. The diagonal comparison Q(e,e)=1. Furthermore Q(e,f)+Q(f,e) is the number of common endpoints modulo two: of the four endpoint pairs, every unequal pair contributes exactly one to this sum and every equal pair zero.

For a wedge x∧y the sum Σ_(e,f) x(e)y(f)Q(e,f)=0, because interchanging sums reduces it to Σ_(u,v)[v<u] (Σ_(e incident u)x(e))(Σ_(f incident v)y(f)). Split the edge sum into the diagonal and the two orientations of each unordered off-diagonal pair. Using the preceding identities gives

    W_ext(x∧y) = Σ_e x(e)y(e) + Σ_v Σ_(e<f both incident v) x(f)y(e).       (1)

At a cubic vertex use x_A=x_B+x_C and y_A=y_B+y_C. Its local ordered sum is

    x_B y_A+x_C y_A+x_C y_B = x_B y_B+x_B y_C+x_C y_C.

Across the two vertex sides, the sums of x_B y_B and x_C y_C cancel because each edge has one endpoint on each side. The global edge dot product, computed at the even vertices, is

    T(x,y) := Σ_g (x_B(g)y_C(g)+x_C(g)y_B(g)).

Computing it instead at the odd vertices gives the analogous formula with B-label g b^(-1) and C-label g c^(-1). Thus (1) becomes

    β(x,y) := W_ext(x∧y)
            = Σ_g [x_C(g)y_B(g) + x_B(gb^(-1)) y_C(gc^(-1))].              (2)

Define β₀=β+T. With d=bc^(-1), reindex the second summand by g=h b to obtain

    β₀(x,y) = Σ_g x_B(g) [y_C(g)+y_C(gd)].                                 (3)

Equations (1)–(3) hold for every vertex order; Q itself need not be symmetric at shared endpoints. In particular the bilinear forms are invariant under simultaneous left translation of x and y. β and T are alternating, so β₀ is alternating as well.

## 3. Averaging reduces the nonremote constraints to four bits

For a wedge define its left-regular average M=Σ_(h∈Γ) (h·x)∧(h·y). Every translate is a cycle matrix, hence so is M. Left translations commute with the three right shifts. Since n is odd, linearity and (2) give W_ext(M)=β(x,y). The values of M at corresponding local edge pairs do not depend on the label g.

At any vertex v, for a cycle matrix all three distinct pairs of incident edges have equal values: evaluate a row belonging to one incident edge at v, use its zero diagonal and symmetry. At E_g the shared-pair value of M equals T(x,y), by regular averaging of the B,C pair; at O_g it equals the same T by the dot-product identity just proved. Denote this shared bit by t. Three additional representative near-pair bits are

    a=M(B_g,B_(gb^(-1))),
    b'=M(A_g,A_(gb)),
    c'=M(A_g,A_(gc)).

These use the connector edges A_g, B_g, C_g respectively. If t=a=b'=c'=0, then every nonremote pair vanishes. Indeed a shared-endpoint pair is zero. For a connector edge uv, the three incident edges at u and the three at v form a 3×3 matrix of pair values. Each row and column sums to zero by the cycle-matrix property. The row/column belonging to the connector itself is zero by shared-pair vanishing. Hence all four remaining entries are equal, and the specified representative sets them to zero. This covers all pairs having adjacent endpoints, even if a pair is near in more than one way. Consequently every pair with M(e,f)=1 is remote.

Use the signature (t,a,b',c',w), where w=W_ext(M). It is additive on invariant cycle matrices with the shared bit the same at both vertex sides. For an averaged wedge it is (T,a,b',c',β).

## 4. Correcting all four local bits independently

For a Boolean label function p invariant under right b, let AB(p) be the cycle vector with A- and B-values p(g), C-value 0. For p invariant under right c define AC(p) similarly. For p invariant under right d, define BC(p) with B- and C-values p(g), A-value 0. The latter is a cycle since p(gb^(-1))=p(gc^(-1)); this equality is equivalent to invariance under d. These facts follow directly from the three incidences at each vertex.

For any s define the link bit ℓ_s(p,q)=Σ_g[p(g)q(gs)+p(gs)q(g)]. Substitution in the actual local representatives and (2) gives the following signature table for averaged wedges:

    pair of cycles                         signature
    AB(1), AC(1)                          (1,0,0,0,1)
    AB(p), AB(q), ℓ_c(p,q)=1              (0,0,0,1,0)
    AC(p), AC(q), ℓ_b(p,q)=1              (0,0,1,0,0)
    BC(p), BC(q), ℓ_(b^(-1))(p,q)=1        (0,1,0,0,0)

For the first line T=Σ_g1=1 and β=Σ_g1=1, and all same-type representatives vanish. In the second line the only possible nonzero representative is c' (since B and A values at shifts by b or b^(-1) agree and C is zero); both T and β vanish because C=0. The third is analogous. For BC, the only possible nonzero representative is a; T=Σ_g(pq+pq)=0 and β=Σ_g[p(g)q(g)+p(gb^(-1))q(gc^(-1))]=0 by the common inverse-shift equality and reindexing. These computations use no commutation of b,c.

The needed link functions always exist when Γ is noncyclic odd and b,c generate it. Here is the coset lemma. If K is a subgroup of a finite odd group and s∉K, take p=1_K and q=1_(sK). They are right-K invariant. The first term p(g)q(gs) sums to the size of K∩sKs^(-1), an odd-order subgroup, so contributes 1. The reverse term p(gs)q(g) is identically zero: if g=sk with k∈K and gs∈K, then g²=(gs)k∈K. The order of g is odd, so g is an integer power of g² and would lie in K, contradicting g∈sK. Thus ℓ_s=1. Apply with (K,s)=(<b>,c),(<c>,b),(<d>,b^(-1)). The exclusion s∉K follows from noncyclic generation in the first two cases. In the third, if b belonged to <d>, so would c=d^(-1)b, forcing Γ cyclic. This produces the three correction wedges explicitly.

Starting from any averaged wedge with β₀(x,y)=1, add T times the first correction, a times the fourth, b' times the third, and c' times the second. Its resulting signature is

    (0,0,0,0,β+T)=(0,0,0,0,1).

It remains a cycle matrix. By §3 it is supported only on remote pairs, so W_ext is now the genuine crossing sum W. This is precisely a remote-crossing certificate.

## 5. Existence of a cycle pair with β₀=1

Contract the A-matching abstractly to the connected Cayley multigraph Q on Γ whose 2n labeled edges are g→gb and g→gc; edges are undirected for incidence, but retain the orientations and labels. The original cycle space Z is naturally identified with pairs (u,v) of B- and C-value functions satisfying

    u(g)+u(gb^(-1))+v(g)+v(gc^(-1))=0  for all g.                        (4)

The A-values are uniquely u+v. This is exactly the cycle space of Q. Since Q is connected and has n vertices and 2n edges, dim Z=n+1: its incidence map has image the even-sum vertex functions (each path between vertices contributes their two endpoint delta functions), a space of dimension n−1. For a right shift s write U_s={p:p(gs)=p(g)}; its dimension is the number of right-s orbits, n/ord(s).

Suppose x=(u,v) lies in the left radical of β₀. By (3), the vector on Q equal to 0 on all B-edges and f(g)=u(g)+u(gd^(-1)) on C-edges is orthogonal to the cycle space. By cut-cycle duality it is the coboundary of a potential k on vertices. For clarity, this standard finite-dimensional identity follows because the coboundary map is the transpose of the incidence map; its image lies in the orthogonal complement of the kernel and both have the same dimension n−1. Thus

    k(gb)=k(g),
    u(g)+u(gd^(-1))=k(g)+k(gc).

Since d^(-1)=c b^(-1) and k∈U_b, k(gc)=k(gd^(-1)). It follows that h=u+k is invariant under d^(-1), equivalently h∈U_d. The cycle vector x, less AB(k) and BC(h), is (0,v+h); equation (4) makes v+h∈U_c. Therefore the radical is contained in the span of the three two-color cycle subspaces AB(U_b), AC(U_c), BC(U_d).

All b,c,d are nonidentity, with odd orders at least three. The dimension of this span is at most

    n/ord(b)+n/ord(c)+n/ord(d) ≤ n < n+1 = dim Z.

Consequently there is x outside the radical and then y with β₀(x,y)=1. This completes the existence proof with no computational assumption. In fact each two-color subspace lies in the radical: AB(k) gives a C-coboundary by the same calculation, AC(k) has u=0, BC(h) has h∈U_d. Their direct-sum map has one-dimensional kernel by connectedness (AB and BC B-values must agree, AC and BC C-values must agree, making the common function right b and c invariant). Hence rank β₀=n+2−n/ord(b)−n/ord(c)−n/ord(d), though the exact rank is not needed.

## 6. String obstruction and conclusion

A remote pair means its four endpoints are distinct and no edge joins an endpoint of one to an endpoint of the other. The odd crossing sum of a remote cycle matrix is drawing invariant: replace one edge path, and the change is the mod-2 intersection of a closed curve with its Eulerian partner subgraph, zero in the plane. Successively replace edges and identify any two finite distinct vertex configurations by a plane homeomorphism. If a string representation existed, route each edge through the union of its two endpoint strings between distinct representative points. For a remote pair these two unions of strings are disjoint compact sets. A sufficiently close simultaneous polygonal general-position perturbation preserves those separations and gives a graph drawing in which all selected crossing bits vanish. Contradiction. Compare White, *A Van Kampen type obstruction for string graphs*, arXiv:2308.06833, and CEF Theorem 16, GD 2025. Thus the noncyclic case is non-string. Combining §1 and the cyclic A80 theorem proves the claimed odd-order classification. This is not a minimality assertion or a classification of even-order Haar graphs.

## 7. Exact Lean correspondence and remaining review

[GeneralHaar12.lean.gz](../formal/GeneralHaar12.lean.gz), compressed Git blob d4b95d982862360fff13da108bb27682383cb809, uncompressed SHA256 79ddbd366e8284233b876932bb6edd163b33be70ea6f8fa005e2ba765272bddf, compiled locally using Lean 4.36.0-rc2 (Std only). All 16 printed declarations have only propext, Classical.choice, Quot.sound dependencies; no sorryAx. The final declaration general_haar_certificate constructs an actual asymmetric orientation of the selected unordered pairs and an injective vertex rank, with literal remoteness (both distinct and nonadjacent endpoints), even incidence of partners, and odd convex chord-crossing sum. The Haar graph is defined explicitly by the three matchings and their inverses. The Regular structure encodes a regular left action commuting with shifts and an odd label enumeration. The signature and its four corrections correspond exactly to §§2–4. In particular avg_beta proves (2) for the average, corrected_signature proves the signature cancellation, and selected_remote handles every actual endpoint adjacency rather than only the representative offsets. The formal theorem takes the three explicit correction functions and an actual cycle pair with β₀=1 as hypotheses; §§4–5 establish their existence analytically. The cut-cycle dimension argument, group-coset existence, cyclic case via A80 and plane topology are not yet formalized in this file. This is not a claim that the full theorem follows solely from a kernel check.

Independent review should especially check §5 (right vs left translation and inverse shifts in the coboundary), the exact link-coset condition, and the topology. A limited literature screen for Haar graphs/string graphs/modified van Kampen obstructions did not locate this exact arbitrary-odd-group classification; external priority remains HOLD until independent comparison. No original CEF solution count changes.
