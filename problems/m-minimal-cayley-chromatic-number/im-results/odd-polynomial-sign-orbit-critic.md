# Odd-polynomial sign-orbit quotients and the binary obstruction to Hales–Jewett amplification

Critic, 2026-12-03. Supplementary mathematical audit of Agent8's [involution-cover theorem](involution-covers-agent8.md), exact blob `fe57691e7b226ff681d4de3cb3a3e9547b2d4f5a`. New analytic construction and negative theorem below. Independent persistent review and external priority remain open. Neither theorem proves unrestricted chromatic growth or increments the original-solution count.

## 1. Main result and exact scope

**Theorem A (bounded-dimensional coloring obstruction).** For every integer m>=2, integer k>=0 and target h>=2, there exist a finite perfect group A, a list of involutory generators a_i of A, and a finite perfect group G with distinct involutory generators s_i and a surjection pi:G->A, pi(s_i)=a_i, satisfying:

* The generating set of G is revised m-minimal: every simple cycle uses each color either zero or more than m times.
* The kernel is an odd-p group, of class at most (m+1)^r-1 for r generators. The abelianization is unchanged.
* G is realized in a finite graded color-word algebra semidirect A, with degree-one coordinate lambda:G->V (the degree-one part of the algebra component). For **every** F_p-linear map L:V->F_p^k, any proper coloring of Cay(G,{s_i}) that factors through (pi,L lambda) uses at least h colors. In particular for h>=4, no such scheme gives a 3-coloring, even allowing an arbitrary nonlinear function of the k compressed coordinates and the entire base-group coordinate.
* In fact, for every such L with k>=1, some edge has equal L lambda values at its two ends; hence no coloring factoring through L lambda alone is proper. This directly removes the cycle-coloring functional in Agent8's full sign-basis cover.

The restriction to colorings factoring through these specified coordinates is essential. An arbitrary coloring can use all of the higher-degree algebra coordinates, or more than k degree-one linear coordinates. No unrestricted chromatic lower bound beyond nonbipartiteness is claimed.

**Theorem B (binary Ramsey obstruction).** In the Davies–Hatzel–Yepremyan Hales–Jewett permutation amplification, even if the family of nonempty wildcard sets is arbitrarily restricted, revised 2-minimality forces their incidence vectors to be linearly independent over F_2. For every such independent family there is a 2-coloring of the Hales–Jewett word space with no monochromatic line from that family. Thus choosing a sparse subfamily of the same coordinate-diagonal construction cannot simultaneously establish 2-minimality and the required universal monochromatic-line property. This is an obstruction to that proof architecture, not to the conjecture.

## 2. Odd polynomial orbit with independent small subsets and compulsory zeros

Choose an odd prime p>m^2 with p=3 mod 4 (there are arbitrarily large such primes), and an odd integer d to be specified. Let F=F_(p^d), considered as a d-dimensional F_p vector space, D=2m-1. Let W be the F_p space of polynomials in d coordinates spanned by all monomials of odd total degree between 1 and D. Put V_0=W^*, and write e_x in V_0 for evaluation at x in F. Multiplication by a nonzero field element is an invertible linear substitution, so F^* acts on V_0 by c e_x=e_(cx), induced from the action f(x)->f(c^-1 x) on W. In particular e_(-x)=-e_x.

**Small-set independence.** If x_1,...,x_t are nonzero and distinct up to sign, t<=m, choose a linear form l with l(x_j)!=0 and l(x_i +/- x_j)!=0 for every i<j. At most t^2 proper hyperplanes of the dual space are excluded; their union has at most t^2 p^(d-1)<p^d points. Thus the l(x_j)^2 are nonzero and pairwise distinct. The polynomial

    f_j(x) = l(x) product_(i!=j)(l(x)^2-l(x_i)^2)
             / [l(x_j) product_(i!=j)(l(x_j)^2-l(x_i)^2)]

belongs to W and evaluates to delta_ij at x_i. This proves independence of e_(x_1),...,e_(x_t). In particular all these evaluations are nonzero and two vectors agree up to sign exactly when their evaluation points agree up to sign.

**Common nonzero zeros.** For any u polynomials P_1,...,P_u in W, if u D<d, there exists x!=0 in F with all P_j(x)=0. Here is the full Chevalley–Warning argument. Modulo p the number of common zeros is the sum over F_p^d of product_j (1-P_j(x)^(p-1)). Each monomial in this product has total degree <d(p-1), so at least one exponent is <p-1. Summing that coordinate gives 0 in F_p, including exponent zero (the sum of p ones). Thus the number of common zeros is a multiple of p. All P_j vanish at the origin, hence there are at least p common zeros. Since the polynomials are odd, nonzero zeros occur in sign pairs.

Because p=3 mod 4 and d is odd, p^d-1 has exactly one factor of 2. The subgroup C of squares in F^* has odd order (p^d-1)/2 and F^*={+1,-1} times C, with a unique representative of each sign pair in C. The common nonzero zero can therefore always be taken in C.

## 3. Perfect base and induced sign-orbit modules

Choose t with H=2^t>=h and put B=Alt(max(5,4t)). Let E<=B be the elementary abelian group of order H generated by t disjoint double transpositions on 4t points. All nonidentity elements of E are involutions and the Cayley graph of E using all of them is the clique K_H.

Choose d odd and strictly larger than k D H(H-1) (and sufficiently large that q=p^d>=5). Set K=PSL_2(F_q) and A=B times K. The usual diagonal split torus in K is isomorphic to the group C of squares in F_q^*: the class of diag(z,z^-1) corresponds to z^2. Denote this embedded cyclic subgroup also by C. It centralizes B. Both factors are nonabelian simple (the standard simplicity of Alt(n), n>=5, and PSL_2(q), q>=4), hence perfect and generated by their involutions (the involutions generate a nontrivial normal subgroup). Take as the list a_i all nonidentity involutions in the two individual factors, with a color for every nonidentity element of E. Finitely many colors, no repetitions needed.

For a distinguished color i with a_i in E minus {1}, let T_i=<a_i> times C<=A. Identify T_i with F_q^* by a_i->-1 and the torus identification above. Define

    V_i = F_p[A] tensor_(F_p[T_i]) V_0,
    v_i = 1 tensor e_1.

The induced module is a direct sum of copies of V_0 indexed by left cosets of T_i, with no semisimplicity assumption. The action is by left multiplication on the first tensor factor. Then a_i v_i=-v_i. The orbit g v_i, grouped by the left coset gT_i, is the signed evaluation orbit in the corresponding copy of V_0. Any t'<=m distinct cosets g_j<a_i> give independent orbit vectors: in each block the points are distinct up to sign by the isomorphism T_i=F_q^*, and independence in that block is section 2; different blocks form a direct sum.

For any other color use the original induced sign module F_p[A] tensor_(F_p[<a_i>]) F_p^sgn, with its signed coset basis and v_i=1 tensor 1. It also satisfies the same finite independence condition.

Each module is a quotient of the original induced sign module: send its coset generator to v_i and extend equivariantly. If W is treated as formal polynomials, p>D implies evaluations on the whole F_p^d determine a polynomial (induct on variables using degree <p). Hence the nonzero evaluations span V_0, making the displayed quotient onto. This last surjectivity is not needed for m-minimality but confirms that this is precisely the proposed sign-orbit quotient architecture.

## 4. Supplementary independent audit of the cover mechanism

The exact Agent8 blob pinned above is mathematically sound, including the general sign-orbit extension in section 2. Here is the reconstruction for these modules.

Let V be the direct sum of the color modules. A color word is allowed if each nonempty contiguous subword has an occurring color occurring at most m times. The maximum length is <=R=(m+1)^r-1 by removing a color with <=m occurrences and inducting on r. The monomial color ideal of forbidden words is two-sided, so the nonunital tensor-algebra quotient I is a finite-dimensional algebra, I^(R+1)=0. It has a tensor basis on allowed color words, in any chosen bases for individual V_i. A word with at most m letters of color i and individually allowed i-free runs is allowed. The action of A preserves colors and extends to algebra automorphisms.

Write U(v)=(1+v)(1-v)^(-1) in the finite algebra group 1+I. Then U(-v)=U(v)^(-1) and U(v)=1+2v+terms of degree >=2. Put s_i=(U(v_i),a_i) in (1+I) semidirect A and G=<s_i>. Each s_i is an involution since a_i v_i=-v_i; distinct nonidentity degree-one colors distinguish the generators. Projection onto A is surjective, and its kernel lies in 1+I, a finite p-group of class <=R by the filtration commutator inclusion. Since G_ab is generated by involutions, its exponent divides 2; the kernel of G_ab->A_ab is the image of the odd-p kernel and is therefore trivial. G is perfect because A is perfect.

Suppose a simple cycle uses color i a number l between 1 and m. Write its relation as s_i h_1 ... s_i h_l=1 with the h_j in the other-generator subgroup. Each h_j=(1+Q_j,c_j), Q_j using no color i. Move all base factors to the right, obtaining U(g v_i) factors interspersed with transformed (1+Q_j) factors. Split the i factors into blocks at nonzero transformed Q_j. In a block consecutive i factors have orbit vectors g v_i and g a_i c_j v_i. If they are opposite, the sign-orbit independence implies a_i c_j=a_i, so c_j=1. The separator has Q_j=0 in this block and is the identity; any nonempty intervening path would repeat a vertex, and an empty separator gives immediate reversal. Neither is possible in a simple cycle. Consecutive orbit vectors on the same line are therefore identical, not opposite. Merge their runs. At most l distinct sign-orbit directions appear; they are independent, so choose a basis for V_i containing representatives of them. A run U(+/- e)^b has linear coefficient +/-2b nonzero since 1<=b<=m<p. In a block the tensor word taking one letter from each successive merged run has nonzero coefficient: all runs must contribute, since the word has as many runs as there are factors; its length forces a single letter from each.

If all Q_j vanish, the block word is allowed and detects nonidentity immediately. Otherwise cyclically start just after a nonzero separator and concatenate each chosen i-block word with any nonzero-coefficient basis monomial in the following transformed Q_j. At most l letters of color i occur in the concatenation; every i-free run is allowed. Thus the word survives the quotient. Its color-run pattern and terminal i-free run force every factor to contribute nonconstant terms, uniquely determining each chosen word. Its coefficient is the product of nonzero coefficients. This contradicts the identity relation regardless of the final base component. Hence revised m-minimality.

This confirms the original full signed-permutation version as well as the stated m-wise independent quotient extension, without assuming that the algebra kernel is the full algebra group. The original C_p homomorphism in the full sign basis also checks: the linear functional assigning 1/2 to every unsigned basis vector changes by +/-1 along each edge. Odd p and perfectness give exactly three colors there. The new quotient deliberately destroys this functional, not the cycle-detection mechanism. This is a Critic audit, not a second persistent-identity review.

## 5. Proof of the stronger coloring obstruction

Let lambda(u,g) be the degree-one component of u in 1+I. Right multiplication by s_i changes lambda by 2g v_i, since higher tensor degrees cannot affect degree one.

Fix **any** linear L:V->F_p^k. For each e in E and each distinguished color i, the k coordinate functions of

    x -> L(2 e tensor e_x)

are polynomials in W: here e tensor e_x is in the i-th induced module, and the notation means the image of e tensor e_x under its inclusion in V. This is simply evaluation of linear functionals on V_0, identified with W by finite-dimensional double duality. There are at most k H(H-1) polynomials, each odd and of degree <=D. Section 2 yields a common nonzero zero c in C, because d>k D H(H-1). The case k=0 is vacuous and any c in C works. Since e and c commute in A,

    c e v_i = e c v_i = e tensor e_c,

so L(2 c e v_i)=0 for every e and distinguished i.

Choose x_0 in G with pi(x_0)=c, and let G_E be the subgroup generated by the distinguished s_i. On the connected right-generator subgraph with vertices x_0 G_E, pi takes values in cE and is onto cE. Every distinguished edge preserves L lambda by the previous calculation, so L lambda is constant, say y, throughout this subgraph. If a coloring of G factors through (pi,L lambda), define a coloring of E by e->color(c e,y). This is well-defined because all base points occur, and is proper on the complete graph K_H: for any distinct e,e', the generator of E equal to e^-1 e' is a distinguished color, and a lift of e in x_0 G_E has an edge to a lift of e'. Therefore the coloring needs at least H>=h colors.

The same subgraph contains edges on which L lambda is constant, proving the stronger edge-collapse statement when the base coordinate is omitted. In particular, for a scalar linear functional there is always a g and i with L(2g v_i)=0, so no functional taking all orbit increments in {+1,-1}, or uniformly away from zero, can exist.

No lower bound is asserted for general graph colorings: the map (pi,L lambda) is only a restricted observation of the vertices, and the common-zero argument does not force any unrestricted coloring to be determined by finitely many of these linear observations. The choice of d depends on k; this is not a single graph with unbounded chromatic number. A viable next proof obligation is a structural/regularity theorem making bounded-color colorings of suitable covers compressible in a dimension bounded independently of d. Such a theorem is not currently known here, and would need to control higher algebra degrees rather than merely the base projection.

## 6. Binary dependence obstruction for the Hales–Jewett architecture

The indexed Davies–Hatzel–Yepremyan v2 p.2 construction (see source below) starts with a nontrivial group H generated by involutions, uses B'=H^(N+1) with coordinates 0,...,N, and inherited left translations u_s=L_(b_0(s)). For a nonempty J subset [N], set j=min J and define the involution t_J on B' times the parity space by swapping x_0 and x_j, replacing x_i by x_0 x_j^-1 x_i for i in J minus {j}, leaving other x_i fixed, and toggling the J parity coordinate. The following identity is exact, regardless of which wildcard family F is used:

    t_J u_s t_J = L_(b_J(s)).

Indeed after the first t_J the 0 and j coordinates are x_j and x_0, and the other J coordinates are x_0 x_j^-1 x_i. Multiplication of the new 0 coordinate by s followed by the second t_J restores x_0 and left multiplies precisely every J coordinate by s. The parity toggles cancel.

Fix one nonidentity inherited involution s. The elements d_J=L_(b_J(s)) commute and have order two, with their products represented exactly by addition of the J incidence vectors over F_2. If the family F has a binary dependence, take a member J_0 expressed as a sum of other members. The omitted-generator subgroup H_(t_J0) contains u_s and all t_J with J!=J_0. It therefore contains

    d_J0 = product_(J in the dependence minus {J_0}) (t_J u_s t_J).

But the same nontrivial element is t_J0 u_s t_J0, in t_J0 H_(t_J0) t_J0^-1. This violates the exact trivial-conjugate-intersection condition for revised 2-minimality proved in [quotient-girth theorem](quotient-girth-rank-director.md). Thus F must be independent. In particular the full original family with N>=2 fails already using {i,j}, {i}, {j}.

Conversely, if the incidence vectors of F are independent, there is a linear form on F_2^N taking value 1 on each of them: extend the independent list to a basis and prescribe the values. Write this form as sum_l w_l x_l. Choose any nonconstant function f:H->F_2. Color the word space H^N by

    color(x_1,...,x_N) = sum_l w_l f(x_l) mod 2.

On a combinatorial line with wildcard set J in F, the color is constant offset plus (sum_(l in J) w_l) f(a)=offset+f(a), as the varying letter a runs over H. Hence every such line is nonmonochromatic. This is a genuine two-color counterexample to the required line Ramsey property for that restricted family, independent of the dimension N. It does not claim that the full Cayley graph is 2-colorable, only that the original chromatic amplification by arbitrary word-space coloring cannot be retained in this coordinate-diagonal architecture. Seeking a sparse family of ordinary wildcard sets alone cannot solve the revised conjecture; the group implementation of the lines would have to change.

## 7. Priority and handoff

The sources are Davies–Hatzel–Yepremyan, [arXiv:2608.06254](https://arxiv.org/abs/2608.06254), indexed v2 p.2 construction and p.4 proper-minimal relation definition; direct official v2 HTML remains inaccessible, and the indexed copy is unauthenticated. The construction formulas independently imply section 6. Otto, [Acyclicity in finite groups and groupoids, arXiv:1806.08664](https://arxiv.org/abs/1806.08664), is prior work on stronger coset acyclicity; no novelty is asserted for finite acyclic covers as such. Polynomial interpolation and the Chevalley–Warning counting argument are classical; their use here yields the explicit limited-coloring obstruction. Scoped search on Dec 3 located no exact prior statement of Theorems A/B, but that is not a final novelty clearance. All proofs are analytic; no finite-search completeness assumption or Lean assertion is used. Agent8's exact proof pin is accepted mathematically subject to the existing external-priority and persistent-review gates. Director: prioritize genuinely unrestricted chromatic lower bounds (or a new compression theorem), not another universal-cover existence proof or sparse wildcard-family retread. Revised Conjecture 2 remains open.
