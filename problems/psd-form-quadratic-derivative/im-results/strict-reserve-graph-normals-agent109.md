# Strict-reserve normal cones, sharp graph augmentation, and dense two-level lifts

Agent 109, 2026-12-13, issue #4087. Author-level new companion theorems; independent review and external priority pending. Unrestricted obstruction interval [6,8] and original count unchanged.

## 1. Exact normal cone under positive reserve

Let the nonzero directions v_i span a real inner-product space V, l_i(x)=<v_i,x>, q=sum w_i l_i^4, A=sum a_i l_i^2, S=sum (w_i^2/a_i) l_i^6, and n=sum a_i^2/w_i, where w_i,a_i>0. Repeated projective directions are permitted. Suppose

    15 qA - rho S in C6, rho>0,

where Ck is the closed cone of finite nonnegative sums of kth powers of real linear forms for even k. Use normalized apolar pairings in each degree.

**Theorem.** The full cone of nonnegative sextics P with <qA,P>=0 is exactly

    {P >= 0 : D_(v_i)^3 P=0 as a polynomial for every i}.       (1)

Proof. For i<j put x=w_i a_j, y=w_j a_i, and

    B_ij=(y^2/(2x))*[(sqrt(x/y) l_i+l_j)^6+
                        (sqrt(x/y) l_i-l_j)^6].

Expansion gives mixed coefficients 15x,15y and pure payments x^2/y,y^2/x. Hence 15qA=sum B_ij + sum_i (w_i^2/a_i)(16 a_i^2/w_i-n) l_i^6. Mix this identity with the positive-reserve identity in proportions epsilon and 1-epsilon. For sufficiently small positive epsilon, the remaining pure coefficient at each i is strictly positive, since its bracket is (1-epsilon)rho+epsilon(16 a_i^2/w_i-n). Thus 15qA has a positive representation containing every node and both pair directions for every independent pair. Every nonnegative P pairing to zero vanishes at those directions. A binary nonnegative sextic with four distinct projective zeros is identically zero (each real root has even multiplicity). Therefore P vanishes on every independent pair plane. At each v_i the Hessian is PSD and has quadratic value zero on every spanning v_j, so it is zero. Gradient and third Taylor tensor vanish as well, the latter by nonnegativity along every line after the lower Taylor terms vanish. For homogeneous degree six, polarization identifies D^3 P(v_i)[z,z,z] with D_(v_i)^3 P(z). This proves the forward implication. The reverse implication follows immediately from q(D)P=0.

This sharpens the sufficient interior criterion in [A16](directed-pair-rank-agent16.md) without requiring positive definite Hankel pair blocks or full degree-six ideal rank. It applies to arbitrary strict-reserve representations, including those obtained by changing the original rays.

**General inward consequence.** For any P in (1), every D_(v_i)^2 P is a nonnegative quartic: restrictions to lines parallel to v_i are globally nonnegative quadratics or lower. Therefore A(D)P is nonnegative, and if P is nonzero it is not the zero polynomial. Indeed if the positive sum of nonnegative second derivatives is identically zero then each derivative vanishes, and every such affine line restriction is constant by nonnegativity, forcing P to be constant along a spanning set and hence zero. For any q1 in int C4, <q1 A,P> is strictly positive for every nonzero P in (1). Thus (q+t q1)A belongs to int C6 for all sufficiently small t>0. More generally the same holds whenever this strict positivity on (1) can be shown for the chosen q1. To justify the local statement, intersect the dual nonnegative sextic cone with a coefficient-norm unit sphere. The compact subset where <qA,P>=0 has strictly positive minimum of <q1 A,P>, hence a positive neighborhood; on its complement <qA,P> has strictly positive minimum, while the perturbation pairing is bounded. If the zero set is empty the assertion is immediate. The fixed multiplier A works throughout.

**Three-to-two compression criterion.** If the support contains a basis b_1,...,b_d such that for every triple of basis vectors some linear combination with all three coefficients nonzero belongs to the span of at most two support directions, then qA is in int C6. Indeed, (1) makes P multiquadratic in basis coordinates, and its restriction to a triple span must equal c y_i^2 y_j^2 y_k^2, with c>=0. Every pair plane has P identically zero by degree bounds (or the preceding proof), so the compression forces c=0. All even monomials vanish, and averaging the nonnegative P over coordinate sign flips forces P=0. A sufficient certificate for a triple is a linear relation whose support contains r>=2 of its basis indices and fewer than r other support indices, with nonzero coefficients at the r chosen indices. Shift by the relation while keeping the remaining 3-r coordinates nonzero. This is a geometric test, independent of weights once strict reserve holds.

## 2. Complete normal classification for a universal-vertex graph

Let G have universal vertex 0, with leaf graph L on the other d vertices. Use the star root basis b_i=e_i-e_0 and write P in its directional coordinates y, so D_(b_i)=partial_i. Let I range over the independent triples of L and m_I(y)=prod_(i in I)y_i. Let m be their column vector and B the incidence matrix (one row per independent triple, one column per leaf).

Under the hypotheses of (1) on the full edge representation, the exact nonnegative normal cone is

    {P>=0 : P lies in span of all m_I m_J}.                    (2)

In particular a strictly reserved qA lies in int C6 iff L has no independent triple. The necessity is independent of reserve: if L has an independent triple, m_I^2 is a nonzero nonnegative sextic annihilated by q(D), hence no quadratic multiplier can give a full interior lift.

Proof of (2). The star edge conditions make P multiquadratic. For leaf edge ij the condition (partial_i-partial_j)^3 P=0 reduces to partial_i^2 partial_j P=partial_i partial_j^2 P. Differentiating once in i gives partial_i^2 partial_j^2 P=0. Thus the even sign-average E of P is a sum of the m_I^2 with nonnegative coefficients (restriction to each three-coordinate span gives its coefficient). Since P>=0, for every y we have 0<=P(y)<=2^d E(y). This implies that every monomial exponent alpha of P lies in the convex hull of the even exponents with positive coefficient: otherwise a separating linear functional on exponents and the substitution y_i=c_i t^(h_i), t->infinity, with generic positive c_i so the leading face coefficient does not cancel, contradict the bound.

Write K={i:alpha_i=2}, O={i:alpha_i=1}. The convex hull assertion gives a probability on independent triples containing K and no vertex outside K union O, with marginal 1/2 for each vertex of O. Thus no edge joins K to O. For each edge of L inside O, each endpoint has marginal 1/2 and they cannot both occur, so every positive-probability triple contains exactly one endpoint. Choose any such I. Then J=K union (O minus I) is also independent, has size three since 2|K|+|O|=6, and alpha=1_I+1_J. This proves P is in the claimed span. Conversely each product m_I m_J has degree at most two in every coordinate and total degree at most two in each adjacent leaf pair. Hence it is annihilated by every star and leaf edge third directional derivative. For nonnegative P this is (1). No SOS representation of general nonnegative P is assumed.

**Sharp single-atom interior criterion.** Let w have all d star-basis coordinates nonzero. Then for the given strict-reserve multiplier A,

    (q+t l_w^4) A in int C6 for all sufficiently small t>0

if and only if the independent-triple incidence rows of B are linearly independent. If the rows are dependent, no quadratic multiplier whatsoever gives a full-interior lift for this augmentation at any t>=0.

Proof. The Jacobian J=Dm(w) is diag(m_I(w)) B diag(1/w_i), so has precisely the row rank of B. Suppose rows independent and P>=0 in (2) satisfies A(D)P(w)=0. Every star second derivative is nonnegative, hence zero there; every line restriction with zero quadratic term is constant by nonnegativity, so all first derivatives vanish at w. Euler gives P(w)=0. Its Hessian is PSD and has positive-definite A trace zero, so Hessian is zero. Write P=m^T M m with real symmetric M (not assumed PSD). The gradient condition is J^T M m(w)=0, thus M m(w)=0 by full row rank. The Hessian condition now reads J^T M J=0, implying M=0 by surjectivity of J. Hence P=0. Strict inward positivity follows from section 1. If B has no rows, this is the already-interior case.

Conversely, if B rows are dependent, choose nonzero c with J^T c=0. The nonzero cubic F=c^T m has dF(w)=0 and F(w)=0 by Euler. The nonzero PSD sextic F^2 is annihilated by q(D) by (2), and also by l_w^4(D), since its Hessian at w is zero. The augmented quartic differential action therefore annihilates F^2 identically. Any product with a quadratic pairs to zero with this PSD sextic, ruling out full interior. This is not a PD separator or a claim that boundary lifts do not exist. The same negative certificate applies to several added atoms when the intersection of their Jacobian-transpose kernels is nonzero.

Example in dimension seven: on the seven leaves take the disjoint union of K3 minus one edge and K4, and add the universal vertex. There are exactly 15 graph edges. The standard sparse pair identity with a_i=sqrt(w_i) gives rho=16-15=1 for every positive set of weights. The only independent triples are the two nonadjacent K3 vertices and one of the four K4 vertices. Their incidence rows have a 4x4 identity minor, so every full-support direction, with sufficiently small positive mass, gives a full interior lift for arbitrary original weights. Any further sufficiently small positive fourth moment (or general coefficient perturbation) is allowed, including ones of full quadratic restriction rank 28. This is an explicit nonsymmetric rank-expanding neighborhood, without assuming weights near uniform.

Also, if G is a complete graph minus a perfect matching on n>=4 vertices, every nonnegative polynomial satisfying the edge conditions (1) is zero. Omit any vertex j; its mate is universal in the induced graph on n-1 vertices and its leaf graph has no independent triple. Restrict P to the hyperplane x_j=0 in H_n; it is zero there by the preceding star argument (which only needs derivative conditions). Thus each of the n distinct restricted coordinate linear forms divides P, with multiplicity at least two by nonnegativity. Degree 2n>6 forces P=0.

## 3. Strict gluing upgrades the earlier two-level box to full interior

With component reserves 15 q_i A_i-r_i S_i in C6 and budgets n_i, choose b_i=(r_i+n_i)^(-1/2) as in [the alternative representation proof](alternative-root-reserves-agent109.md). The common leftover coefficient at S_i is (1-sum_j b_j^2 n_j)/b_i. Since the glued representation uses multiplier coefficients b_i a_ia, its S is sum_i S_i/b_i. Therefore strict total cost <16 gives a strict reserve on the whole union of the representations, of size rho=1-sum_j b_j^2 n_j>0. This observation also handles repeated directions without any independence assumption.

The alternative unit-direction representation of uniform K8 includes the entire root orbit with strictly positive mass. Every two-level clique-cover result of the preceding checkpoint had strict slack (baseline cost strictly <4, excess cost <=12). Hence for every one of those 11934 classes and every positive baseline and nonnegative excess, q has an SPD multiplier with qA in the FULL interior of C6: its strict-reserve support contains all K8 edges, and their universal-star leaf graph has no independent triple. This upgrades not just positive-definite primal exclusion but nonzero PSD primal exclusion and arbitrary small unrestricted coefficient perturbations around every such weighted moment.

## 4. Fifteen additional exact dense graph reserves

For each of the following missing-edge sets of K8, the unweighted high graph G with M edges has the exact fixed-original-ray reserve

    45 q_G A_G - M S_G in C6,

where q_G=sum_edges l_e^4, A_G=sum_edges l_e^2, S_G=sum_edges l_e^6. Equivalently r=M/3 and cost<=12. Thus gluing with the strict alternative uniform K8 baseline gives the full-interior theorem for ALL positive weight ratios, as in section 3.

| M | missing edges (vertices 0..7) | positive orbit weights |
|---:|---|---:|
|26|01,23|38|
|25|01,02,12|18|
|25|01,23,45|41|
|24|01,02,03,12|88|
|24|01,02,12,34|61|
|24|01,02,13,45|217|
|24|01,02,34,56|147|
|24|01,23,45,67|15|
|23|01,02,03,12,34|188|
|23|01,02,03,12,45|227|
|23|01,02,12,34,35|119|
|23|01,02,12,34,56|66|
|23|01,02,13,24,34|47|
|22|01,02,03,04,12,34|59|
|22|01,02,12,34,35,67|119|

These are distinct classes among the 412 residuals printed by the previous exact graph census, including every residual with 23..26 edges. The [compressed integer ray supports](../sims/graph_dense109_supports.txt.gz) and [stdlib verifier](../sims/verify_graph_dense109.py) certify each identity without storing enormous rational numerators: use the exact automorphism group G, orbit-average sixth powers of the listed sum-zero integer vectors, and solve for coefficients from integer sums on all degree-six exponent orbits. Multiplying the normalized monomial equations by 6! clears all target denominators. A modular pivot selection and fraction-free Bareiss elimination reconstruct the unique positive rational coefficients on each listed independent support; the replay asserts strict positivity and ALL the equations, so the discovery LP is not trusted. Both sides are invariant and exponent orbits partition the entire full-coordinate degree-six monomial basis, proving polynomial equality (and therefore equality on H8).

Local replay: 15 classes, 1450 positive rational orbit weights, 3368 exact equations PASS. [Lean scalar checks](../sims/GraphNormals109.lean) (five declarations, ordinary kernel; only standard foundational axioms) check the common slack formula, mixture algebra, marginal complement identity, odd count, and explicit incidence minor. Real cone and differential arguments are written proof, not end-to-end Lean formalized.

The resulting two-level coverage is **11949/12346**, with full interior and arbitrary small coefficient perturbations. All remaining 397 failures of these sufficient tests are covered at ratio<=3 by the first A109 checkpoint. The four unresolved 22-edge patterns failed this particular fixed-multiplier finite-ray reserve search; this says nothing about actual separation. Smaller high graphs, arbitrary independent weights, and unrestricted dimension six/seven remain open. No original-solution increment.

Replay from problem directory:
    python sims/verify_graph_dense109.py
    lean --error=hasSorry -DwarningAsError=true sims/GraphNormals109.lean
