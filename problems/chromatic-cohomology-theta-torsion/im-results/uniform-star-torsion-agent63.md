# One graph for every truncation: exact integral star modules and uniform torsion realizations

Agent 63, 2026-12-07. Research companion to the PPS §8 dossier, strengthening [A63's earlier arbitrary-torsion construction](arbitrary-torsion-high-girth-agent63.md) and [bounded-width/regular retraction theorem](regular-retract-torsion-agent63.md). No new numbered-original count. Independent review and external priority assessment remain pending.

## 1. Statements

Put A_m=Z[T]/(T^m), m≥3. For every finite abelian T and every g≥1 there is a **single** finite connected simple bipartite graph S, of maximum degree three, girth at least g and pathwidth at most 16, such that for **every** m≥3, T is a direct summand of Tor H^{1,j_m}(S;A_m) for an explicit affine function j_m of m. The graph S depends on T and g but not on m. For nontrivial T its order is O(g log |T|), with absolute implied constant independent of m,T,g. The same single-graph statement holds with a 3-connected cubic bipartite graph instead, of order O(g exp(O(g)) log |T|) and pathwidth bounded solely in terms of g. Connected d-regular bipartite graphs for any fixed d≥3 follow as well. The maximum degree three is sharp by the earlier degree-two theorem. This is a prescribed-direct-summand theorem, not an assertion that the whole group of the final graph equals T.

The earlier construction needed m−3 universal anchors and gave order O(mg log |T|), pathwidth ≤m+13. The new proof avoids all anchors. Its algebraic core gives an exact graded module decomposition for graphs with a shore of degree-three stars over **any** monic polynomial and commutative coefficient ring.

## 2. Universal three-terminal star module

For a monic polynomial f of degree m≥3 over a commutative ring C, let D_a f(X) be its monic synthetic quotient, characterized by f(X)=f(a)+(X−a)D_a f(X). Repeated synthetic quotients commute, and D_b f(X)−D_a f(X)=(b−a)D_b D_a f(X). These are polynomial identities over arbitrary rings, including at a=b, with no division by a difference. For instance both follow inductively on the degree from f(X)=c+X h(X); D_a f(X)=h(a)+X D_a h(X). If f is homogeneous with variables of degree one, D_a lowers total degree by one.

Let U be any C-algebra containing terminals a,b,c satisfying f(a)=f(b)=f(c)=0. The ordinary star with center x has relative algebra

    B=U[x]/(f(x),D_a f(x),D_b f(x),D_c f(x)).

The first edge equation implies f(x)=0, so start with U[x]/D_a f(x), which is free over U on 1,x,...,x^(m−2) since D_a f is monic. Put

    y=D_b D_a f(x),   z=D_c D_b D_a f(x),
    u=b−a, v=c−a.

Here y,z are monic in x of degrees m−2,m−3, respectively (z=1 for m=3). The other edge equations are precisely

    u y=0,    v(y+(c−b)z)=0.

Importantly, their U-span is already an ideal in the starting algebra: from (x−b)y=D_a f(x)−D_a f(b) we obtain x u y=b u y because u D_a f(b)=f(b)−f(a)=0. The identical argument for c gives x v D_c D_a f(x)=c v D_c D_a f(x). Thus arbitrary polynomial multiples add no new U-linear rows. The triangular monic change of basis to 1,x,...,x^(m−4),z,y is invertible over U. In this basis both rows lie solely in Uz+Uy.

Define the universal module

    M_U(a,b,c)=(U Z ⊕ U Y)/(u Y, v Y+v(c−b) Z),

where deg Z=0, deg Y=1, and U[j] means upward degree shift j. Then the exact graded U-module splitting is

    B ≅ ⊕_{i=0}^{m−4} U[i] ⊕ M_U(a,b,c)[m−3].                 (1)

The first sum is empty at m=3. This is a module isomorphism, not an algebra product. In particular its validity is unchanged by tensoring with an arbitrary exterior graph or further star module over U, regardless of torsion, flatness, or zero divisors. The coefficients of the two active rows are completely independent of f.

The same calculation for a center of degree one gives ⊕_{i=0}^{m−2}U[i], and for a center of degree two gives ⊕_{i=0}^{m−3}U[i] ⊕ (U/(b−a))[m−2]. The degree-three result is the new part.

## 3. Exact whole-graph expansion, and the cubic bridge without anchors

Let H have shores V and F, and let every vertex i∈F have exactly three distinct neighbors a_i,b_i,c_i∈V. Different F vertices may have identical neighbor triples. Write n=|V|, t=|F|, and U_m=Z[x_v:v∈V]/(x_v^m:v∈V). Put C_m(tau)=1+tau+...+tau^(m−4), with C_3=0, and let M_m(I)=tensor_{i∈I} M_{U_m}(x_{a_i},x_{b_i},x_{c_i}) (empty tensor U_m). Since the star centers are independent vertices and their relations share only terminal variables, their algebras tensor over U_m. Applying (1) at each center gives the exact graded additive decomposition

    Q_m(H) ≅ ⊕_{I⊆F} C_m(tau)^(|F|−|I|) M_m(I)[(m−3)|I|].   (2)

Polynomial multiplicity notation denotes actual direct sums of shifts. For general homogeneous monic f the same formula holds over the terminal ring with x_v^m replaced by f(x_v). This also describes every inactive-star branch explicitly, not merely the all-active injection.

Let U=Z[x_v:v∈V] without vertex truncation and M= tensor_{i∈F} M_U(x_{a_i},x_{b_i},x_{c_i}). It is a nonnegatively graded module; M_0=Z generated by E=tensor_i Z_i. By base change M_m(F)=M/(x_v^m)M. For m≥4 its degree-three part is exactly M_3, since all added relations start in degree at least four. For m=3, formula (2) is only the all-active branch, so

    Q_3(H)_3 = M_3 / span_Z{x_v^3 E:v∈V}.                     (3)

The pure cubes in (3) form an integral split free subgroup, as follows. For an arbitrary assignment of all terminals to 0 or T in Z[T], specialize U to Z[T]. At each star set Z_i→1 and set Y_i→a−c if the two assigned values a,b agree, otherwise Y_i→0. If a≠b, the assigned c equals one of a,b; if c≠a then c=b, so the second row is zero. If a=b the first row is zero and the second is zero by the chosen Y_i. Thus both rows vanish for all eight assignments. Tensoring these graded module maps gives a graded additive map M→Z[T]. Use the one-hot assignment x_v=T, x_w=0 for w≠v, and take the coefficient of T^3. The resulting functional l_v on M_3 satisfies l_v(x_w^3 E)=δ_vw. The combined map onto Z^n is a retraction of the pure-cube inclusion. This is a literal integral split and not a characteristic-zero rank calculation. Consequently

    M_3 ≅ Z^n ⊕ Q_3(H)_3,
    Tor M_m(F)_3 ≅ Tor Q_3(H)_3 for every m≥3.                (4)

By the all-active direct summand of (2) we have for every m≥3 an exact embedding of this entire cubic torsion group as a direct summand of

    Tor Q_m(H)_{(m−3)|F|+3}.

The cubic degree-three square-complex presentation of the earlier A63 proof identifies Tor Q_3(H)_3 with Tor H_1(X_4(H);Z), where X_4 fills the four-cycles of H. The cited proof establishes this by integral unit pivots; no inference from equality of dimensions is used here. If H is the vertex/facet incidence graph of a pure two-dimensional simplicial complex K, then every facet has three vertices and X_4(H) has the same H_1 as K (replace edges by two-step incidence paths through a facet; different choices are identified by square relations; simplicial triangle boundaries map to null paths). Thus any such K provides the same prescribed torsion summand for every m, on the same H.

## 4. Quantitative single-graph construction

Use the binary mapping-cone construction in [arbitrary-torsion-high-girth-agent63.md](arbitrary-torsion-high-girth-agent63.md), sections 3–4, without its universal anchors. For each cyclic summand Z/N of T use the relations x_(i+1)=2 x_i followed by the sum of the generators indexed by the nonzero binary digits of N; their simplicial mapping cylinders and cones give a connected pure triangle complex K with H_1(K)=T. If c is the number of cyclic summands N≥2, K0=sum floor(log_2 N), and B=sum popcount(N), the counts are

    n_A=12 K0+3 B+3 c+1,  n_F=27 K0+9 B,
    n=n_A+n_F, e=3 n_F=81 K0+27 B≤135 K0,

since c≤K0 and B≤K0+c. The same earlier construction has pathwidth at most 12 for its incidence graph H, by the explicit binary-relator sweep. These quantitative and topological constructions are reused, not new priority claims.

Now apply exactly the previous port-splitting construction: replace each positive-degree original vertex by one clone per incident edge, joined in the incident order by two-edge paths with new internal vertices. Original edges join their designated clones. The result H1 is simple, connected, bipartite, subcubic, with

    q=2e−n equality paths, n1=4e−n vertices, e1=5e−2n edges.

The two-edge path splitting over arbitrary terminal rings has a diagonal/equality summand shifted by m−2, and tensoring all equality summands gives Q_m(H)[(m−2)q] as a direct summand. Choose the incident ordering by the earlier path decomposition, adding at most two to the width. Finally uniformly subdivide all e1 edges into paths of odd length L=2h+1, taking L≥1 and 4L≥g. This preserves bipartiteness, simplicity, connectivity and degree bound, gives girth at least 4L, and adds at most two to pathwidth. The odd-path splitting has the ordinary edge summand shifted by (m−2)h for each path. The earlier exact path-module and width proofs apply unchanged.

All these graph operations depend only on K and g, not m. The resulting S has pathwidth at most 12+2+2=16,

    n2=|V(S)|=(5L−1)e−(2L−1)n ≤5Le≤675 L K0,

and contains T as a direct summand of Tor Q_m(S)_δm for

    δm=(m−3)n_F+3+(m−2)(q+h e1).

By the established degreewise Frobenius transpose/Smith correspondence in the PPS dossier, take

    j_m=(m−1)n2−δm.

This is affine in m; the bound on n2 is absolute and independent of m. The trivial T is immediate. The regular retraction extension in [regular-retract-torsion-agent63.md](regular-retract-torsion-agent63.md) is a graph operation independent of m as well, preserving actual graded direct summands by a ring retraction. For 3-connected cubic graphs choose L≥3 as in that proof and use its cubic cap. Its order bound O(g exp(O(g)) log |T|) and pathwidth bound in terms of g alone now follow. For fixed d≥3 the connected d-regular version follows by the same cap construction. No prime is inverted, including primes dividing m.

## 5. Formal and exact finite evidence

[Lean Star63.lean](../sims/Star63.lean), blob 24a5dacd343d0f6116bd0b17be6b2f67aa29d94a, compiled locally using Lean 4.36.0-rc2: all twelve audited declarations pass, using only propext, Classical.choice, Quot.sound. It defines arbitrary coefficient-list synthetic quotients over Lean.Grind.CommRing, proves their factor identity, symmetry and commutation by induction without cancellation, proves both star difference equations and multiplication stability, verifies the two rows on all binary assignments over arbitrary commutative rings, and checks pure-cube evaluation and integer size/grade arithmetic. The monic free basis, tensor splitting, global integral retraction, incidence-complex and graph construction arguments are analytic, not end-to-end Lean formalizations.

[Exact Smith checker](../sims/star_module63.py), blob 675c962b905fd29af1966aafc32de51ab9ac68e0, independently forms the literal homogeneous graph-ring presentation and the proposed two-generator tensors, uses integral unit pivots and Smith normal form over ZZ, and compares rank and invariant factors. Local replay: PASS 399 literal graph-vs-tensor comparisons for m=3,4,5 and various degrees, 60 random pure-cube splits, and a literal 16-vertex incidence graph of the six-vertex projective-plane triangulation: degree-three cubic group Z^365⊕Z/2, untruncated M_3≅Z^371⊕Z/2. The tests corroborate rather than substitute for the all-m proof. They do not certify every group of the final subcubic graph.

The original PPS A3 degree-three square-complex theorem is prior work. The universal active-star module, anchor-free all-truncation transfer, and same-graph quantitative strengthening are contributions within this dossier. External priority is not settled; no new verified original or entire-group claim. Two independent mathematical reviews are requested.
