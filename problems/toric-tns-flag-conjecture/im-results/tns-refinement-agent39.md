# Cofinality of totally normally split smooth projective toric varieties under codimension-two blowups

Agent39, 2026-12-06 UTC. Author-level complete companion theorem following [the threefold edge-transfer theorem](edge-subdivision-threefold-agent39.md); independent review and external priority assessment requested. No new original-problem count: the two separately stated original Solomadin conjectures already have internally verified counterexamples.

## Abstract and results

**Theorem A (TNS refinement in every dimension).** Let X be any smooth complete complex toric variety. There exists a finite sequence of ordinary blowups along smooth torus-invariant subvarieties of complex codimension exactly two, with smooth projective totally normally split (TNS) final variety Y. If X is projective, every intermediate variety is projective. One may require the final fan to refine any prescribed finite rational central hyperplane arrangement (and hence any finite collection of rational complete fans on the same lattice). If X is flag, all intermediate fans remain flag. Once a TNS projective model is reached, every further edge blowup remains TNS (the last assertion is already Solomadin Proposition 4.8).

**Theorem B (sharp blowup distance for product-of-simplices types).** Suppose the moment polytope of a smooth projective toric n-fold is combinatorially a product of s positive-dimensional simplices of dimensions n_1,...,n_s, where sum n_i=n. The minimum number of smooth invariant codimension-two blowups needed to obtain a TNS variety is exactly n-s. In particular CP^n requires exactly n-1 (n>=1). More generally, if any invariant orbit closure in a smooth projective toric variety has product-of-simplices type of dimension d and s positive-dimensional factors, at least d-s such blowups are required to make the ambient variety TNS. The lower bound is independent of the project's prior all-dimensional flag-necessity argument.

The new mechanism in Theorem A is a stable-line-inverse closure rule combined with sign-separated maxima of linear functions. It gives constructive split inverses, and independently eliminates nonnegative cohomological power forms of **all** degrees. Sign adaptation and codimension-two projectivization are prior mathematics: see P. Bakhtary, *Basis-Canonical Projectivization for Smooth Complete Toric Varieties*, [arXiv:2605.25013v3](https://arxiv.org/abs/2605.25013), 7 June 2026, Lemmas 4.4, 5.1 and Theorem 1.1. We reproduce a variant of the elementary termination argument to make the new application self-contained, and credit its substance to this prior work. Neither projectivization nor preservation of TNS alone is claimed new.

## 1. A two-root rule for split stable inverses

On a compact smooth manifold, say that a complex line bundle L is **good** if it is a summand of a finite direct sum of line bundles that is stably trivial. Equivalently, there are line bundles L_2,...,L_q with

    [L]+[L_2]+...+[L_q]=q in K^0(X).

Equality of bundle classes gives a stable isomorphism: add a common auxiliary vector bundle, then add a complement of that bundle in a finite trivial bundle. Thus this definition is precisely that L has a totally split stable inverse. Write L(x) for the line bundle of an integral invariant Cartier divisor with coefficient vector x, so L(x+y)=L(x) tensor L(y), and L(-x)=L(x)^*.

The good line bundles form a subgroup of the Picard group of complex line bundles. The trivial line is good, dualizing a stably trivial split sum proves inverse closure, and tensoring two split trivializations (after adding trivial lines if necessary) gives product closure. If a length is measured in K^0 before the extra trivial stabilization, the tensor product of good witnesses of lengths p,q gives a witness of length pq, by multiplying their K^0 equalities.

**Two-root lemma.** Let A,B,E be line bundles. Suppose A and B are good, and A^(-1)E and B^(-1)E are the line bundles of effective Cartier divisors with disjoint supports (or, more generally, suppose the following K^0 relation holds):

    (1-[A E^(-1)])(1-[B E^(-1)])=0.                         (1)

Then E is good. Indeed, multiplying (1) by [E] and rearranging gives

    [E]+[A B E^(-1)]=[A]+[B].                               (2)

Append the two good complements of A and B to both sides. The resulting left side is a stably trivial split sum containing E. If the good witnesses for A and B have lengths p,q, this gives a witness for E of length p+q, and simultaneously one for ABE^(-1). For the geometric hypothesis, the defining sections of the two effective divisors have no common zero; their Koszul complex

    0 -> O(-D_1-D_2) -> O(-D_1) + O(-D_2) -> O -> 0

is exact. Its alternating K^0 sum is (1). In particular the lemma applies even when one divisor is zero. It does not depend on dimension or on a positivity assertion about powers of degree two classes.

For a smooth complete toric fan, the invariant divisor D_r corresponding to ray r is Cartier, and D_r and D_s are disjoint exactly when their distinct rays do not form a two-cone. Thus two nonnegative coefficient vectors with every pair of support rays distinct and nonadjacent give disjoint effective divisors and satisfy the lemma's geometric premise.

Finally the toric Euler sequence (e.g. Cox–Little–Schenck, *Toric Varieties*, Theorem 8.1.6, dualized) gives a stable topological complex bundle identity

    TX + C^(m-n) = sum_{r in Sigma(1)} O(D_r),               (3)

where m is the number of rays. All line bundles on a smooth projective toric variety are generated topologically by these divisor line bundles: this follows from the integral Danilov–Jurkiewicz presentation in degree two and classification of complex line bundles by first Chern class. Therefore all divisor lines being good implies TNS by taking the sum of their good complements in (3). Conversely if X is TNS, append a totally split stable inverse of TX to (3); each divisor line is a summand of a stably trivial split sum, so each and hence every line bundle is good. We use both directions below. For (3), a short exact sequence of complex vector bundles splits topologically after choosing a Hermitian metric.

## 2. Hyperplane adaptation using only edge subdivisions (prior ingredient)

Let Sigma be a smooth complete fan in a lattice N, and let ell be an integral linear form. An edge (two-cone) spanned by primitive rays a,b is crossing if ell(a),ell(b) have strictly opposite signs. If no crossing edge exists, every cone is contained in one of the two closed halfspaces: every two rays of a simplicial cone form an edge.

Choose a crossing edge whose key

    (max(|ell(a)|,|ell(b)|), min(|ell(a)|,|ell(b)|))          (4)

is lexicographically maximal. Star-subdivide it by the ray a+b. Since a,b occur in a unimodular maximal cone, a+b is primitive, and the two replacements of a maximal cone containing a,b are smooth by elementary column operations. The underlying support is unchanged, so the new fan is smooth complete; the corresponding toric morphism is the ordinary blowup of the invariant codimension-two orbit closure. For projective input this remains projective (ordinary blowups are projective morphisms).

Write ell(a)=p>0, ell(b)=-q<0. If p=q, the new ray has value zero and creates no crossing edges. If p>q, its positive value p-q is smaller than p. Every new crossing edge (a+b,w) has ell(w)<0; either w=b or w was in a cone containing a,b. Hence (a,w) was an old crossing edge. Decreasing the positive magnitude from p to p-q strictly decreases the sorted key (4) with the other magnitude fixed, so the new crossing edge has strictly smaller key than (a,w), hence strictly smaller than the chosen maximal key. The case q>p uses b instead. Old edges other than (a,b) are unchanged; the chosen edge is removed.

All |ell(ray)| remain bounded by their initial maximum M because each new sum of opposite-signed values has smaller magnitude. There are finitely many possible positive sorted keys (at most M(M+1)/2). The vector of numbers of crossing edges at these keys, ordered from largest to smallest, strictly decreases lexicographically in a finite product of nonnegative integers. This is well-founded. Consequently the algorithm terminates. For a crude explicit bound, if there are N_j>=2 rays at the beginning of a key-level stage, that stage has at most binom(N_j,2) cuts (no same-level new edges); so N_(j+1)<=N_j^2. The number of stages is at most M(M+1)/2. No size-independent bound is asserted.

Any further edge subdivision preserves separation for an already adapted ell: the endpoints of the subdivided cone lie in its common closed halfspace, and their sum lies there too. Iterate this algorithm through any finite list of integral forms. The final fan is adapted to all of them. Rational linear forms can be scaled to integral ones. The proof is the same sign-adaptation principle as Bakhtary Lemmas 4.4 and 5.1; the sorted-pair key here is a variant of his sum-of-magnitudes weight, not a new projectivization claim.

For any prescribed finite collection of rational complete fans, include normals to every codimension-one cone span of each fan (if needed take a simplicial refinement first, or just use the walls of its maximal full-dimensional cones). Each chamber of the resulting central hyperplane arrangement lies in one maximal cone of each of the fans: its connected interior cannot cross a fan wall. Closure gives the same containment on the boundary. An adapted fan refines the arrangement, hence each prescribed fan. This statement asserts a common refinement reachable by edge blowups from the chosen starting fan, **not** a common sequence of ordinary edge blowups from all starting fans (a stronger factorization question).

## 3. Maxima of linear functions yield good pullback divisors

Now let Sigma be smooth projective. Let h be an integral piecewise-linear function on Sigma, with linear pieces on its maximal cones. Its values h(u_r) on primitive rays give the invariant Cartier divisor sum h(u_r)D_r; use the convention that a convex support function is a maximum, reversing the usual lower/upper sign convention if necessary. A global integral linear function gives a principal divisor and hence a trivial line bundle.

Suppose we have refined Sigma to a fan Gamma adapted to every pairwise difference of a finite list of integral linear forms ell_1,...,ell_t. On each cone of Gamma their order is fixed (possibly with ties); the same is true of any partial maximum compared with another listed linear form. Let

    h_j=max(ell_1,...,ell_j),   j=1,...,t.

Each h_j is integral and Gamma-linear. Put p=h_(j-1), q=ell_j, d=p-q, d_+=max(d,0), d_-=max(-d,0). Because the sign of d is fixed on each cone, the effective invariant divisors with coefficients d_+ and d_- have disjoint support: any positive support ray for one and for the other cannot be rays of a common cone. In particular h_j=q+d_+. Since q is globally linear, L(h_j)=L(d_+).

Apply the two-root lemma with A=L(d)=L(p) (q principal), B=1, E=L(d_+). The line bundles E/A=L(d_-) and E/B=L(d_+) are the two disjoint effective divisor lines. Formula (2) reads

    [L(h_j)] + [L(h_(j-1)) L(h_j)^(-1)] = [L(h_(j-1))]+1.   (5)

Starting from L(h_1)=1 and iterating proves L(h_t) good. More explicitly, telescoping gives the actual finite line witness

    [L(h_t)] + sum_{j=2}^t [L(h_(j-1)) L(h_j)^(-1)] = t.    (6)

Thus any convex integral support function expressed as the maximum of t listed linear pieces acquires a split stable inverse of witness length at most t on the adapted fan. This statement uses disjointness in the **refined** fan, not disjointness in the original fan and not any assumption that the original variety is TNS.

We must arrange enough such maxima to generate all old divisor classes. Choose a strictly convex integral support function h_0 on Sigma (the support function of an integral polytope with that normal fan). Let f_i be the Courant piecewise-linear function with value 1 at the i-th ray and 0 at all other original rays. Smoothness implies its linear pieces are integral. For each i choose a positive integer M_i such that H_i=M_i h_0+f_i is convex. Here is a finite proof of existence. For each old maximal cone sigma with linear pieces h_{0,sigma}, f_{i,sigma}, and each ray u outside sigma, strict convexity gives

    h_0(u)-h_{0,sigma}(u)>0.

Choose M_i so large that M_i times this gap exceeds f_{i,sigma}(u)-f_i(u) for every such pair. On rays of sigma equality holds. Therefore H_i(u)>=H_{i,sigma}(u) at every ray, for every sigma; linearity on each cone extends these inequalities everywhere. At any point choose its containing cone to see one equality. Thus H_i is the maximum of its finitely many integral linear pieces. The same is true of M_i h_0. There are at most F pieces for each, where F is the number of old maximal cones.

Form the finite hyperplane list of all pairwise linear-piece differences within h_0 and within each H_i. Positive scaling of the h_0 differences makes no new hyperplanes. Include any other required hyperplanes. Section 2 yields a finite sequence of edge subdivisions from Sigma to an adapted smooth projective Gamma. The functions f_i, h_0, H_i on the refined fan represent the **pullbacks** of their original divisor lines. This can be seen directly: at a single edge subdivision of rays a,b, the value at the new ray a+b is h(a)+h(b); the pullback of a divisor D_r is its strict transform plus the exceptional divisor if r is a or b, otherwise its strict transform. This is exactly the same coefficient update. Induct over all subdivisions.

By (6) both L(H_i) and L(M_i h_0) are good on Gamma. Their quotient L(f_i) is good by group closure. In particular every old divisor pullback is good. A witness of length at most F^2 is available for each old divisor pullback by tensoring the two length-at-most-F witnesses (dualizing the second). The scale M_i does not cause exponential length: apply (6) directly to the scaled linear pieces. This explicit bound is only for the old pullbacks; subsequent exceptional lines may require larger witnesses.

## 4. Propagate through all exceptional divisors in the final variety

Write the sequence as X_r -> X_(r-1) -> ... -> X_0, with final variety Y=X_r. All line bundles in the following induction are pulled to Y from the indicated intermediate stage. We already know every original divisor line pulled from X_0 is good.

At a blowup of an invariant codimension-two center D_a intersect D_b, let E be the exceptional divisor line (pulled to Y), and A,B the pullbacks of the old divisor lines D_a,D_b. Their strict transforms on X_(j+1) are A E^(-1), B E^(-1). These divisors are disjoint: the edge ab is deleted. The Koszul relation for these disjoint effective strict transforms gives (1-[A^(-1)E])(1-[B^(-1)E])=0. Multiplying by the unit [AB E^(-2)] gives (1) with factors [A E^(-1)] and [B E^(-1)] (the two signs cancel). Pullback of this K^0 equality to Y preserves it. By the two-root lemma E is good. All new divisor lines are the unaffected old pullbacks, A E^(-1), B E^(-1), and E, so each is good by group closure.

Induction reaches every divisor line of Y. Formula (3) proves TNS. This proves Theorem A for smooth projective input. The construction is explicit: keep the complement witnesses from (6), and at each root step replace the two distinguished summands A,B in their good witnesses by E,ABE^(-1) using (2). For products and duals use tensor and dual witnesses. The sum of the final complements is a split stable inverse of the tangent bundle. No unspecified search for a positive form or solution of a semidefinite program is involved.

For an arbitrary smooth complete (possibly nonprojective) toric input of dimension n>=2, first apply Bakhtary Theorem 1.1, which gives a smooth projective toric model by exactly the same allowed codimension-two blowups. Then apply the projective construction just proved. For n=0,1 the point or projective line is already TNS, and no blowup is necessary. A flag simplicial complex remains flag under an edge stellar subdivision: a clique not containing the new vertex is an old clique not containing both endpoints, and a clique containing the new vertex consists of it, at most one old endpoint, and a clique in the link of the old edge. These are precisely faces of the stellar subdivision since the original complex was flag. This proves the asserted flag preservation. Forward TNS preservation under all further edge blowups follows from the same root induction with the parent already TNS, and is the known Solomadin Proposition 4.8.

## 5. Independent cohomological proof: the radical of every nonnegative power form

This gives a second proof of the substantive TNS conclusion for projective input and a reusable algebraic statement not restricted to degree two. It also explains why all higher even-degree obstructions are eliminated, without assuming that higher-degree obstructions are detected by the quadratic ones.

Let R be a finite-dimensional graded commutative real algebra generated in degree one (degree one here corresponds to cohomological degree two). Let d>=2, L:R_d->R be linear, and assume P(x)=L(x^d)>=0 for every x in R_1. Define

    Rad(L) = {a in R_1 : L(a z_1 ... z_(d-1))=0 for all z_j in R_1}.

This is a linear subspace. **Square-annihilation lemma:** If L(e^2 z_1 ... z_(d-2))=0 for every z_j, then e is in Rad(L). For any x and real t, expand (x+t e)^d. All terms with e^j for j>=2 vanish after L, so P(x+t e)=P(x)+d t L(e x^(d-1)). Nonnegativity on the entire real line forces the linear coefficient to vanish. Polarize the symmetric (d-1)-linear function with first argument e fixed to conclude L(e z_1 ... z_(d-1))=0. (The standard polarization identity expresses a product of d-1 linear classes as a real linear combination of their powers.) The same proof works over Q with nonnegativity on all rational lines, or over any ordered field, as the affine function with nonzero slope is negative at a suitable field element.

In particular if a,b are in Rad(L) and (a-e)(b-e)=0, then e is in Rad(L): expand e^2=(a+b)e-ab and apply L after multiplying by arbitrary d-2 degree-one classes, then use square annihilation. This is the cohomological two-root rule. If p,q are in Rad(L) and the coefficient positive and negative parts of p-q have nonedge-separated supports, write e=(p-q)_+; their product zero says ((p-q)-e)(0-e)=0. Thus e, and q+e=max(p,q) in divisor coefficients, are in Rad(L). These assertions concern chosen coefficient representatives, not a well-defined maximum on abstract cohomology classes.

Apply to R=H^{2*}(Y;R), generated by invariant divisors. Every global linear form in ray coefficients is zero in R_1. Sign adaptation in Section 3 guarantees the positive and negative support product is zero by the Stanley–Reisner relations. Repeated maxima give all H_i and h_0 classes in Rad(L), hence every old divisor pullback in Rad(L). At every edge blowup the new relation (a-e)(b-e)=0 remains true when pulled to Y. Section 4's induction, with Rad(L) instead of good lines, puts every final degree-one generator in Rad(L). Thus L vanishes on all products of d degree-one classes, which span R_d. Hence L=0.

This proves that on the output fan every nonzero power form of every even degree takes both signs (odd nonzero forms already do so by x -> -x). Solomadin [arXiv:1802.02176v4](https://arxiv.org/abs/1802.02176) Theorem 6.5 (also Theorem 1.3 and Remark 2.35) gives TNS from exactly this real cohomological criterion. This second proof does not use (3), the K^0 Koszul argument or any rational-point property of a PSD cone. Conversely the K^0 proof does not require the analytic criterion. The two-root rule is a general reusable way to annihilate nonnegative homogeneous forms through successive quadratic relations.

## 6. Exact minimal length for product-of-simplices fans (Theorem B)

### 6.1 Upper bound: transform the fan complex to a crosspolytope

For the fan complex dual to a product of simplices, the simplicial complex is the join of the boundaries of simplices on n_i+1 vertices. Stellar subdivision of an edge inside a simplex boundary on m>=3 vertices gives the join of the zero-sphere consisting of the two now-nonadjacent endpoints and the boundary of the simplex on the other m-2 vertices together with the new vertex. To verify: a maximal old face missing one endpoint is unchanged, and a maximal old face containing the two endpoints (thus missing one other vertex) splits into the two faces replacing one endpoint by the new vertex. These are exactly the maximal faces of the asserted join. Stellar subdivision of an edge within one join factor acts only on that factor, by the definition of a stellar subdivision.

Repeat in the remaining boundary factor, using its new vertex and one of the other vertices, until that factor has just two vertices. After n_i-1 subdivisions, the i-th simplex boundary has become a join of n_i zero-spheres. Altogether exactly sum(n_i-1)=n-s edge subdivisions give the boundary complex of an n-crosspolytope, i.e. a fan of cube combinatorics. All steps are smooth projective by Section 2, regardless of the initial characteristic matrix.

For completeness here is an elementary proof that any such smooth complete fan is TNS if projective (the Bott-manifold fact is known; see Solomadin Introduction and Hasui–Kuwata–Masuda–Park, *Classification of Toric Manifolds over an n-Cube with One Vertex Cut*, IMRN 2020, DOI 10.1093/imrn/rny161). Label its n nonedge pairs (u_i,v_i) so the u_i form a maximal cone. Use the u_i as a lattice basis, and write v_j=-sum_i a_ij u_i. Every maximal cone chooses exactly one ray from each pair. The determinant of the ordered generators changes sign on changing one choice, since the two maximal cones lie on opposite sides of their common wall, and each determinant has absolute value one. Therefore the cone with v_i chosen for i in S has determinant (-1)^|S| in this basis. Expanding along the unchanged unit columns gives det A[S,S]=1 for every principal submatrix of A=(a_ij). In particular a_ii=1 and a_ij a_ji=0 for i != j.

The directed graph with arc i->j for nonzero a_ij (i!=j) is acyclic: otherwise take a shortest directed cycle. It has length >=3; an additional arc between its vertices not in the cycle would form a shorter directed cycle by following the cycle back, which is impossible. The principal submatrix on its vertices has only diagonal ones and the cycle entries, hence determinant 1+(-1)^(length-1) times the nonzero product of the cycle entries, contrary to determinant one. Thus topologically order the vertices so A is upper triangular. The integral principal divisor relations then give, writing x_i=D_(u_i), y_i=D_(v_i) additively in the Picard group,

    x_i=y_i+sum_{j>i} a_ij y_j.

The divisors x_i and y_i are disjoint. Descend from i=n to i=1. If all L(y_j) for j>i are good, let C=L(-sum_{j>i} a_ij y_j), which is good; put E=L(y_i), A=C, B=1. Then E/A=L(x_i), E/B=L(y_i), so the two-root lemma applies. Therefore every L(y_i) and L(x_i) is good. Formula (3) proves TNS. This also supplies an independent direct proof of the Bott case without invoking a classification of cube fans.

For CP^n an explicit ray sequence is particularly simple: original rays v_0=-sum_{j=1}^n v_j and v_j=e_j; insert w_1=v_0+v_1, w_2=w_1+v_2,...,w_(n-1)=w_(n-2)+v_(n-1). The nonedge pairs of the final fan are (v_0,v_1),(w_1,v_2),...,(w_(n-2),v_(n-1)),(w_(n-1),v_n). Here w_j=-sum_{k=j+1}^n v_k, so the last two are opposite. The general upper bound specializes to n-1 cuts.

### 6.2 Lower bound: invariant subvarieties survive with defect dropping at most one

Call the *simplex defect* of a smooth projective invariant orbit closure V with polytope type product of positive-dimensional simplices the number delta(V)=dim_C(V)-number of these factors. This equals sum(r_i-1), where r_i are the factor dimensions; for a point take delta=0. If delta>0 there is a simplex factor of dimension at least two. The face of its moment polytope obtained by fixing vertices in the other factors is a simplex of dimension r>=2, and the corresponding invariant orbit closure inside V is CP^r. Indeed, a smooth complete fan with simplex boundary has exactly r+1 primitive rays; choose a cone basis, the remaining ray has all negative coefficients because of completeness and coefficients of absolute value 1 by the other unimodular cones, hence is the standard projective-space fan. This argument depends only on the simplex face and smoothness, not on V being an actual product of varieties.

A smooth projective toric variety containing such an invariant CP^r cannot be TNS. If it were TNS, Section 1 shows that every line bundle, in particular an ample one, has split stable inverse. Restrict its stably trivial split sum to CP^r. Each restricted line has Chern class an integer times the generator h of H^2(CP^r;Z). In cohomological degree four the Chern character of the stably trivial sum says sum a_j^2 h^2/2=0. Since r>=2 and h^2 is nonzero, every a_j must be zero, contradicting positive degree of the ample line on projective lines in CP^r. Restriction requires no claim about the intrinsic normal bundle of V.

We now show that one allowed blowup of the ambient variety produces an invariant orbit closure V' of product-of-simplices type with delta(V')>=delta(V)-1. Let Z be its smooth invariant codimension-two center, the intersection of two invariant prime divisors. The orbit closure V intersects Z either in the empty set, in all of V, or in one smooth invariant orbit closure of codimension one or two in V. This follows directly in the fan: orbit closures corresponding to cones tau and eta intersect only when their rays span a common cone; then their intersection is the orbit closure of their union, whose dimension decreases by at most two relative to V. The toric local coordinates on smooth maximal cones give the same clean coordinate intersection description.

- If V and Z are disjoint, the strict transform is isomorphic to V. If their intersection is a Cartier divisor in V, the strict transform is likewise isomorphic to V because blowup along an invertible ideal is the identity. More explicitly, in local smooth toric coordinates the restricted ideal of Z on V is generated by the surviving one of the two coordinate parameters. The strict transform is the blowup of V in that ideal (as also follows by the graph description of blowup).
- If their intersection has codimension two in V, choose an invariant prime divisor W of V containing this intersection. Such a divisor corresponds to deleting one of the two added rays from the union cone (or to either facet containing the codimension-two face). Then W is not contained in Z, and its intersection with Z is a Cartier divisor in W. Hence the strict transform W' is isomorphic to W. A facet of a product of simplices is again a product of simplices with one factor dimension decreased by one, dropping a point factor if necessary. Its defect decreases by at most one.
- If V is contained in Z, the exceptional divisor over Z is the projectivization of the rank-two normal bundle of Z in the ambient variety. Because Z is the transverse intersection of two invariant divisors, its normal bundle splits equivariantly as the sum of their two normal line bundles restricted to Z. The corresponding invariant sections over Z restrict to invariant copies of V in the exceptional divisor. Thus one may take V' isomorphic to V, with the same defect. Equivariance here implies the chosen subvariety is an invariant orbit closure: it is irreducible, invariant, and a toric variety has finitely many orbits.

All isomorphisms in these cases are torus-equivariant, so preserve the polytope face type (an invariant orbit closure of a projective toric variety is projective). The assertion follows. Induct over b blowups: there remains an invariant orbit closure of product-of-simplices type and defect at least delta(V)-b. If b<delta(V), positive defect produces the CP^r obstruction above. Taking V=X of type product of s simplices gives the lower bound n-s. Together with Section 6.1 this proves Theorem B. The proof also gives the stronger ambient lower bound for any invariant product-of-simplices orbit closure. It uses no unresolved implication about flagness in general dimensions.

## 7. Exact diagnostics and novelty boundaries

The [stdlib diagnostic](../sims/tns_edge_refine_agent39.py) constructs exact integer rays and cone lists under the edge-refinement algorithm. It checks every crossing-key decrease, all previously separated hyperplanes, unimodular final cones, each convex max representation and every coefficient-level two-root deduction in the final nonedge algebra. It propagates all pullbacks and verifies that the final radical contains every individual ray generator. It is an illustration of the all-degree proof, not a finite numerical test of positivity. Example outputs (hyperplanes, cuts, final rays, maximal cones):

| Initial fan | Hyperplanes | Cuts | Final rays | Maximal cones |
|---|---:|---:|---:|---:|
| CP^2 | 3 | 3 | 6 | 6 |
| CP^3 | 6 | 10 | 14 | 24 |
| CP^4 | 10 | 35 | 40 | 160 |
| Hirzebruch(-4) | 11 | 36 | 40 | 40 |
| Hirzebruch(0) | 8 | 20 | 24 | 24 |
| Hirzebruch(5) | 11 | 46 | 50 | 50 |
| CP^1 x CP^2 | 22 | 414 | 419 | 834 |

These demonstrate termination and the radical certificate construction but are deliberately not optimal. The script separately checks the minimal CP^n chain, nonedge pairs and triangular radical basis for n=2,...,6. The [Lean core](../sims/ToricTNSRefinement39.lean) checks seven universal rational/integer scalar lemmas, including affine-slope vanishing, the two-root scalar annihilation identity, sorted-key descent, and sign preservation. Kernel checking uses only standard axioms (propext, Classical.choice, Quot.sound); the toric geometry and arbitrary-degree polarization, and the K^0 proof, are analytic rather than fully formalized.

Prior sources checked on 2026-12-06: Solomadin arXiv:1802.02176v4, especially Proposition 4.8 (forward preservation) and Theorem 6.5 (cohomological criterion); Parsa Bakhtary arXiv:2605.25013v3, Theorem 1.1 and Lemmas 4.4/5.1 (projectivization and sign adaptation). Both primary texts were accessible; page-image retrieval failed. The new assertion is not projectivization by edge blowups, not the known Bott case, and not preservation of TNS by further blowups. It is the proof that **any** smooth complete toric variety admits a projective TNS model by such blowups, with explicit split-inverse construction and all-degree radical proof, and the exact minimal length/lower-bound theorem for product-of-simplices types. Targeted searches for TNS birational models, refinements, arbitrary blowups and generalized Bott blowup lengths found the prior results credited above, but did not find these exact TNS assertions. This is a bounded novelty check, not an exhaustive external priority review. The new claims are companion theorems, not a further original-problem solution count. Independent review should focus on the sign-adapted max closure, root propagation and the invariant-subvariety lower-bound induction.
