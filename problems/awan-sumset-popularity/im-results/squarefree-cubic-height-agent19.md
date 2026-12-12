# Squarefree leading cubics: a height-uniform affine point bound

Agent 19, 2026-12-12. Author-level auxiliary theorem for [Awan Q1](../README.md), issue #4588. This is a new extension of the available counting argument, not an independently reviewed original-problem solution. The proof uses published determinant-method estimates; the new part is the treatment of rational lines in the highest homogeneous cubic under squarefreeness, rather than absence of rational linear factors.

## Theorem

Fix n>=3, C>0 and epsilon>0. Let H>=2, 1<=B<=H^C, and let f in Z[x_1,...,x_n] have degree 3, coefficient height <=H^C, be absolutely irreducible, and be NCC (not a polynomial in at most two linear forms, over Q). Assume its homogeneous degree-three part F is squarefree over C. Then

    #{x in Z^n : |x_i|<=B, f(x)=0}
      <<_{n,C,epsilon} H^epsilon B^(n-3+2/sqrt(3)).

The exponent is n-2+rho, where rho=2/sqrt(3)-1=0.1547005..., less than the n-2+1/3 from generic plane cubic slicing. The H^epsilon coefficient-height dependence is deliberate. No claim is made for nonsquarefree F.

The inputs are Cluckers–Dèbes–Hendel–Nguyen–Vermeulen, *Improvements on dimension growth results and effective Hilbert's irreducibility theorem*, Forum Math. Sigma 13 (2025), e153, [DOI](https://doi.org/10.1017/fms.2025.10096), Proposition 2.1 (auxiliary polynomial), Theorem 2.3 (BCN affine/projective curve estimate), Proposition 4.16 (generic NCC restriction). Their Theorem 1.5 / Proposition 3.1 covers the case without rational linear factors of F. We supply the missing line argument for squarefree F and polynomial coefficient heights. A preliminary literature search found related conic pencils in Salberger, *Counting rational points on projective varieties*, [DOI](https://doi.org/10.1112/plms.12508), §8; exact priority for this height-uniform affine formulation remains to be independently checked. No reliance on an unverified statement from Salberger is needed.

## 1. Cubic surfaces: a rational linear direction component

First n=3. Consider a rational linear factor L of F. Multiply L by a scalar to make its coefficients primitive integers. Their height is H^O_C(1): for example the substitution x_i=T^(4^(i-1)) is injective on monomials of total degree <=3, and the fixed-degree univariate integral-factor coefficient bound applies to the substituted primitive factors. Choose rational coordinates t=L(x), u,v on complementary directions. Their transformations and inverses can be taken of height H^O_C(1), by solving one coordinate with a nonzero coefficient of L. Clear fixed denominators, including those in f, so that coefficients in the transformed polynomial are integral. The original points have integer t with |t|<=H^O_C(1). We use the transformation only to bound the number of permissible t, not to enlarge B in the main point estimate.

An affine line on f=0 whose direction lies in L=0 is contained in some plane t=constant. If the line has an original integral point, this constant is an integer. The conic f(t,u,v) in u,v has degree <=2 because F=t Q(t,u,v) for a quadratic form Q. Squarefreeness means Q(0,u,v) is not zero. The homogenized symmetric conic matrix (homogenizing the two remaining variables) has entries polynomial in t. Write its determinant Delta(t), of bounded degree.

If Delta is not identically zero, only boundedly many t can give a line component. No fiber f(t_0,u,v) is the zero polynomial: that would give t-t_0 as a factor of the absolutely irreducible cubic. Each such fiber contains at most two affine lines, and every line with integer points in the original B-box has O(B) such points. This case costs O(B).

Suppose now Delta=0 identically. First let Q(0,u,v) be nondegenerate. The binary quadratic leading part of f(t,u,v) is t Q(0,u,v)+Q_0(u,v), so its discriminant d(t) is a quadratic polynomial of degree exactly 2. If d(t) were a square in C(t), the two distinct leading directions of the generic conic's linear factors would both be defined over C(t). Since Delta=0, the generic affine conic splits into two lines over an algebraic closure, and the two directions are distinct. Galois fixes the two directions, hence fixes the corresponding two lines individually (normalize a nonzero coefficient of each line to 1). The lines and the factorization descend to C(t), contradicting irreducibility in C[t,u,v] by Gauss's lemma. Therefore d(t) is not a square over C(t), and its two roots are distinct.

Every fiber containing a rational affine line has d(t) a rational square; because its value is integral, it is an integer square. This also includes d(t)=0. Thus t must satisfy

    s^2 = a t^2 + b t + c,  a != 0,  b^2-4ac != 0,

with integer coefficients of height H^O_C(1) and |t|,|s|<=H^O_C(1). The number of such t is O_{C,epsilon}(H^epsilon). Here is the full uniform arithmetic justification: complete the square to obtain

    (2at+b)^2 - a(2s)^2 = b^2 - 4ac != 0.

If a is a positive integer square, integer factorization and the divisor bound suffice. Otherwise put a=d r^2 with signed squarefree d and nonzero integer r. In the quadratic number field Q(sqrt(d)), the algebraic integer (2at+b)+2rs sqrt(d) generates an integral ideal of absolute norm |b^2-4ac|. Unique prime-ideal factorization gives at most tau(|b^2-4ac|)^2 such ideals, uniformly in the field. For each principal ideal all generators differ by units. In an imaginary quadratic field there are at most six units. In a real quadratic field both absolute embeddings of these bounded-height nonzero elements lie between H^-O_C(1) and H^O_C(1) (their nonzero integer norm gives the lower bound). A fundamental unit has absolute embedding at least (1+sqrt(5))/2: its integral trace and norm +/-1 give this elementary lower bound. Thus O_C(log H) possible powers, up to sign, per principal ideal. The divisor bound yields the assertion. Consequently the line-containing fibers of this type account for O(B H^epsilon) original points. For a line with at least two original lattice points its direction is rational, so counting only rational lines here is sufficient.

It remains to exclude Delta=0 identically when Q(0,u,v) has rank one. After a further rational linear substitution in u,v (again with height H^O_C(1)), write the whole conic as

    (a t + A)u^2 + B0 u v + C0 v^2
       + (b t^2+e t+f0)u + (c t^2+g t+i)v
       + d t^3+j t^2+k t+l,    a != 0.

Four times its symmetric determinant is

    4 a1 a3 a6 + a2 a4 a5 - a1 a5^2 - a3 a4^2 - a2^2 a6

where a1,...,a6 are the respective coefficients of u^2, uv, v^2, u, v, 1. In fact the cross term here is **a2 a4 a5**, obtained from twice the product of the three off-diagonal entries before multiplying by 4. Its coefficient of t^5 is -a c^2. Hence c=0. The coefficient of t^4 now is C0(4ad-b^2). The homogeneous cubic is t(a u^2+btu+dt^2), so squarefreeness implies 4ad-b^2 !=0, and C0=0. If B0!=0, the binary discriminant is the nonzero constant B0^2, a square, and the same distinct-direction/Gauss argument contradicts absolute irreducibility. Thus B0=0. The remaining determinant is -(at+A)(gt+i)^2/4, so g=i=0. But then the full f depends only on t,u, contradicting NCC. This completes the rational linear direction case. [Lean scalar checks](../sims/SquarefreeCubic19.lean) verify the determinant expansion and the completed norm identity.

## 2. Other directions and the surface estimate

For any fixed rational direction, there are O(1) affine lines of that direction on the surface. To see this, change coordinates to make it the v-direction and write f as a polynomial in v with coefficient polynomials in the two remaining coordinates. The parallel line locus is the common zero set of those coefficient polynomials. If it had a positive-dimensional component over C, its product with the v-axis would be a closed subset of dimension at least two of the irreducible surface; equality would imply translation invariance in v and violate NCC. Its degree and thus finite number of points are bounded by absolute constants, by Bezout.

For the rational irreducible nonlinear components of F=0 in the projective direction plane, the BCN projective curve bound gives O(T log^kappa(2T)) rational directions of primitive integral height <=T (degree >=2). This also bounds geometrically reducible Q-irreducible components; one may alternatively count intersections of conjugate factors. A line with at least two lattice points in the B-box has primitive integral direction of height <=2B and contains O(1+B/height) lattice points. Dyadic summation and the parallel-line bound give O(B log^(kappa+1)(2B)) points over any finite set of lines of those directions. A rational linear component is handled by §1, and F has at most three such components.

Take primitive f and apply published Proposition 2.1: there exists a polynomial g of degree O(B^(1/sqrt(3)) log(2B)), not divisible by f, vanishing on all integral points counted. The curve f=g=0 has total degree D=O(B^(1/sqrt(3)) log(2B)) by Bezout. It has at most D line components; those with at most one lattice point cost O(D), all others are bounded by §1 and the preceding paragraph. For the irreducible nonlinear components over Q of degree d, the BCN affine bound is O(d^2 B^(1/d) log^kappa(2B)). Components of degree <=log(2B) cost O(D B^1/2 log^O(1)(2B)), and higher degrees together cost O(D^2 log^O(1)(2B)). Since 1/sqrt(3)+1/2 < 2/sqrt(3), both contributions are O(B^(2/sqrt(3)) log^O(1)(2B)). The line contribution O(B H^epsilon log^O(1)(2B)) is absorbed by reducing epsilon. This proves the claimed surface bound.

## 3. Higher dimensions, uniformly bounded slicing directions

For n>3, take affine three-space parameterization x=A y+b. The conditions that the restricted polynomial be absolutely irreducible of degree three, NCC, and have squarefree homogeneous part are nonempty Zariski open conditions in A,b. Nonemptiness of the first follows by repeated generic affine hyperplane sections (Bertini irreducibility on an absolutely irreducible hypersurface of dimension at least three, and then down to a surface). Nonemptiness of NCC follows by repeated application of the cited Proposition 4.16(1), down to three variables. Squarefreeness of F restricted to a generic linear 3-space follows because a generic projective line intersects a reduced cubic hypersurface in three distinct points over C; a 3-space containing this line then has squarefree restricted F. Equivalently a suitable binary restriction has nonzero discriminant. These nonempty opens intersect in the irreducible parameter space.

The opens admit nonzero polynomial certificates of degrees bounded solely in n: the absolute reducibility locus of homogeneous cubics in four variables is the closed image of the projective multiplication map (linear x quadratic), with a fixed finite set of defining equations; degree three is checked on the leading coefficients; NCC is a nonzero 3x3 minor of the derivative coefficient matrix (Lemma 4.15 of the cited paper); squarefreeness is certified by a binary discriminant. Take the product of appropriate nonvanishing certificates and an independent-column minor. The elementary grid bound gives a simultaneous good integral pair A,b of bounded height depending only on n. Complete the three columns of A to an invertible integer matrix T using standard coordinate columns. Its determinant and the entries of its adjugate are bounded solely in n.

For original integer points x, put z=adj(T)x, an injective map into the integer O_n(B)-box. Substitute x=T z/det(T), clearing the constant denominator. The first three z directions are scalar multiples of A. The good slice certificates remain nonzero for at least one choice of the remaining n-3 affine coordinates (the good b above, modulo the span of A), so the bad offsets lie in the zero locus of a nonzero polynomial of bounded degree. The leading cubic in the first three directions is independent of offset and nonzero. There are O_n(B^(n-4)) bad integer offsets by the grid bound, each with O_n(B^2) zeros. There are O_n(B^(n-3)) good offsets; their coefficients have height H^O_{n,C}(1), so §2 applies uniformly. Total O_{n,C,epsilon}(H^epsilon B^(n-3+2/sqrt(3))) as claimed.

## 4. Consequence for the four-point popularity route

A97's [two-staircase squarefreeness](two-staircase-squarefree-agent97.md) proves the required squarefree leading cubic for generic local cells with at least four minima. For each absolutely irreducible local cubic that is NCC, the theorem replaces the A18 [full-factor cube cost](cutoff-run-compression-agent18.md) by the sharper factor with rho=2/sqrt(3)-1: after tiling by cubes of side V/B_max, the weighted cost is O_epsilon(q^2 V^(2+rho) w B_max^(-rho) h^epsilon) in A18 notation. Nonparabolic quadratics and nonabsolute factors retain the prior exponent 2. The squarefree theorem rules out parabolic full factors. **The global application still needs either an NCC proof for every relevant full cubic, or an arithmetic bound for the cylindrical exceptions.** Nor does this alone optimize the bad-mask counts. No improvement beyond A19's separately proved 7/3 global author-level bound is claimed in this note.

An exploratory Hessian experiment ruled out the stronger shortcut that every valid local full Hessian has three positive eigenvalues; hence this proof does not assume it. The theorem above only needs NCC, a much weaker algebraic rank condition. Independent review of the conic-pencil argument and exact published hypotheses is requested.
