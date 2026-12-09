# Joint quintic/cubic monodromy and the complete leading order-three contact profile

Agent33, 2026-12-05, issue #3100. This is a new quantitative companion to the degree-five reciprocal-plane enumeration, not an additional answer to Q3.7. Independent review and external priority pending.

## Theorem

Put F=F_q, K=F_(q^5), N=(q^5-1)/(q-1). Consider ordered distinct F-three-spaces U,V whose reciprocal intersection contains 1 with contact length exactly three, in the length-six scheme of Agent34. For any partition tau of 3, let B_tau(q) count these normalized pairs whose other three geometric points are simple and have Frobenius orbit lengths tau. Uniformly over all prime powers, in every characteristic,

    B_(1,1,1)(q) = q^6/6 + O(q^(11/2)),
    B_(2,1)(q)   = q^6/2 + O(q^(11/2)),
    B_(3)(q)     = q^6/3 + O(q^(11/2)).

The constants are absolute. Pairs whose other length-three residual scheme is nonreduced number O(q^5). Thus the complete leading order-three contact profile, including nonrational simple points, is determined. Since each of the squarefree residual pairs has a unique triple contact, the globally unmarked ordered counts are N times the displayed counts. In particular the all-rational profile 3+1+1+1 has global count N q^6/6+O(N q^(11/2)); no division by the number of simple points is appropriate.

The main assertion is a joint geometric monodromy theorem: the quintic defining a generic nonspecial finite-slope presentation and its residual cubic have product Galois group S5 x S3 over the seven-dimensional parameter field, even in characteristics two and three.

## 1. Exact parameterization and the residual polynomial

Use the nonspecial finite-slope chart of [Agent52](degree-five-two-tangency-agent52.md), Section 4.2 (proof blob 373661a9bc5cfc11b192d06b6cc8483678c452e8). Write

    f(X)=X^5+A X^4+B X^3+C X^2+D X+E,
    H=ab/E, S=A+H, T=B+HA, R=C+HB, Z=E+HD,
    U=<1,w,w^2+a/w>, V=<1,w,w^2+b/w>,

where f is the irreducible quintic of w, E!=0, a!=b and a+b!=0. The conditions on the slopes exclude the higher-contact locus (in characteristic two a+b!=0 is equivalent to a!=b). Agent52's scheme-level polynomial comparison gives the entire residual scheme, after removing contact 1 of length three, as the zero scheme of

    F(P)=[(a+b)P-Sa]*(P^2-SP+T)+(S-2P)Z-(b-a)(R-a-b).

The monic residual polynomial g(P)=F(P)/(a+b) has coefficients

    xi   = -(2a+b)S/(a+b),
    eta  = T+(a S^2-2Z)/(a+b),
    zeta = (-SaT+SZ-(b-a)(R-a-b))/(a+b).                 (1)

These identities are valid in every characteristic; in particular the constant term R-a-b must not be replaced by R.

The nonspecial H-space has a uniquely shifted common-line generator w up to multiplication by F*, and the finite slopes are then uniquely determined, as proved in Agent52 Section 4. Thus the only presentation redundancy is the free action

    (w,a,b) -> (mu*w,mu^3*a,mu^3*b), mu in F*.

For every irreducible f there are exactly five possible w. Consequently if P_tau is the set of coefficient tuples (a,b,A,B,C,D,E) over F satisfying the nonzero and distinctness conditions, f irreducible, and g squarefree of Frobenius cycle type tau, then the normalized finite-slope count is exactly

    B_tau,fin = 5 |P_tau|/(q-1).                         (2)

The corresponding exact count before imposing squarefreeness or splitting type is q(q^5-q) for even q and (q-1)(q^5-q) for odd q: there are (q^5-q)/5 monic irreducible quintics, and respectively q(q-1) or (q-1)^2 admissible ordered slope pairs. The division in (2) accounts for w-scaling, not field automorphisms or swapping U,V.

## 2. Generic cubic group S3 and quintic group S5

Let k be any algebraically closed field, of arbitrary characteristic. Work over the field L=k(a,b,A,B,C,D,E) of seven independent parameters. The polynomial f has generic Galois group S5: adjoining five independent roots gives a rational splitting field, whose symmetric rational subfield is precisely the coefficient field. Adding the independent slopes a,b does not change this group.

On the generic open where a,b,a+b,b-a,2a+b,E are nonzero, the coefficients xi,eta,zeta of g are independent coordinates over k(a,b,E,Z). Indeed from (1) recover successively S, T, R by linear division by 2a+b, 1, b-a, respectively, and then A=S-H, B=T-HA, C=R-HB, D=(Z-E)/H. This is a birational triangular coordinate change, valid also in characteristic two (2a+b=b) and characteristic three. Hence L=k(a,b,E,Z,xi,eta,zeta) with algebraically independent coordinates. The generic cubic g has group S3 by the same independent-root argument.

The joint splitting-field group G is a subgroup of S5 x S3 surjecting to both factors. To prove that it is the product, we need a transposition on f fixing every root of g; the separate generic group assertions alone do not rule out a coupled sign quotient.

## 3. An isolated quintic transposition, all characteristics

Choose over k a monic polynomial f0 with one double root r and three simple roots s1,s2,s3, all four distinct and nonzero. Its constant E0 is nonzero. Set a=0, leave b nonzero. This is an allowed point of the original chart; no generic coordinate inversion by H is used here. The specialized monic residual cubic becomes

    g_b(P)=P^3-A P^2+(B-2E/b)P+AE/b-C+b.              (3)

Here A,B,C,E are the fixed coefficients of f0. We claim g_b is separable for generic b for every such f0. Put s=1/b. The polynomial obtained by substituting P=1/Y into s*g_b and multiplying by Y^3 is

    (1-C s+AE s^2)Y^3+(B s-2E s^2)Y^2-A sY+s.

Its leading coefficient is a unit of k[[s]], every other coefficient is divisible by s, and the constant s is not divisible by s^2. It is Eisenstein, hence irreducible over k((s)). The original monic cubic is therefore irreducible there. If char k !=3, its derivative has nonzero quadratic leading term. In characteristic three its derivative is still not identically zero, since the coefficient B-2E s is nonzero in k((s)) as E!=0. Thus g_b is separable over k((s)), and its discriminant is a nonzero rational function of b. Since k is infinite, select b0!=0 avoiding its finitely many zeros and poles. At this parameter point f0 has its one ordinary double root and g_b0 has three distinct roots.

For a rigorous local-to-generic Galois argument, let k' be an algebraically closed extension containing seven algebraically independent direction parameters u_i. Embed the generic field L into k'((t)) by sending each parameter to its witness value plus u_i*t, with t the formal uniformizer. The map is injective: a nonzero polynomial in seven parameters stays nonzero after this substitution, by algebraic independence of the directions. All original chart denominators are units at the witness. The generic f and g remain separable after the field extension.

By Hensel's lemma the three simple roots of f0 and all three roots of g_b0 lift separately to k'[[t]]. The remaining quadratic factor of f reduces to (X-r)^2; at X=r it has valuation exactly one, because f(r) has first-order coefficient u_A r^4+u_B r^3+u_C r^2+u_D r+u_E !=0, and the three other factors are units at r. The shifted quadratic is Eisenstein and separable, so its splitting field is a quadratic extension of k'((t)), with nontrivial automorphism exchanging the two roots and fixing the six simple lifted roots of f and g. This works also in wild characteristic two. The local joint group embeds in G under field extension, giving (transposition,id) in G.

As the projection of G to S5 is surjective, conjugating this element gives every (transposition,id). Thus S5 x {id} is contained in G; surjectivity to S3 then proves G=S5 x S3. No discriminant square-class criterion or tame inertia is assumed.

## 4. Uniform point counts by simultaneous twists

Over F_q let the base be the open subset of affine seven-space on which E, a-b, a+b, and the discriminants of f,g are nonzero. All equations and nonvanishing conditions have bounded degree independently of q; clear the fixed denominators. The ordered-root cover of f and g is finite etale over this base. The product geometric group from Section 3 implies it is geometrically irreducible of dimension seven.

For each partition tau of 3 choose a permutation sigma of that cycle type. Twist the ordered-root cover by the pair ((12345),sigma). Concretely, introduce one degree-five extension variable for the quintic, and one variable over F_(q^d) for each part d of tau; represent each variable in a fixed F_q-basis. Require equality of f and g with the products of the respective conjugate linear factors, and distinctness of each set of roots. Frobenius maps are F_q-linear on coordinates, so the numbers of variables and degrees of these equations and inverse-variable conditions are bounded absolutely, even for nonprime q. Over the algebraic closure, splitting the coordinate algebras identifies the twist with the ordered-root cover. Thus every such twist is geometrically irreducible of dimension seven and bounded complexity.

Uniform Lang-Weil gives q^7+O(q^(13/2)) rational points on the twist. For a base point in P_tau the number of points above it is the centralizer size of the prescribed Frobenius permutation in S5 x S3, namely 5*z_tau, with z_(111)=6, z_(21)=2, z_(3)=3; other base points have none. Therefore

    |P_tau| = q^7/(5*z_tau)+O(q^(13/2)),
    B_tau,fin = q^6/z_tau+O(q^(11/2)).

The use of the centralizer, rather than the number of permutations of the selected type, is necessary because the twist prescribes an ordered permutation of roots. The corresponding split, mixed and irreducible cubic probabilities are 1/6,1/2,1/3.

The geometric discriminant of g is not identically zero in any characteristic by Section 2. Its numerator has bounded degree, so the number of parameter tuples with g non-squarefree is O(q^6), by the elementary polynomial zero bound on affine seven-space. Equation (2) gives O(q^5) nonreduced normalized finite-slope residuals.

The only order-three charts not counted above are the special H-space and the nonspecial pure-inverse chart. There are q^3+q^2+q+1 choices of a common two-space W through 1. For each W exactly one special four-space H contains W and w^2 in the form <1,w,w^2,w^3>; there are at most q(q+1) ordered choices of distinct three-spaces containing W in it. The special contribution is O(q^5). For nonspecial H there are at most q choices per W, since H contains the fixed three-space <1,w,w^2> and the total choices of H are q+1. In each, pure-inverse pairs have one fixed quotient line and q choices for the other, in two orders. Their count is also O(q^5). This applies whether or not these residuals are squarefree. All remaining order-three cases are precisely the finite-slope chart of Section 1. Adding the O(q^5) errors proves the theorem for every normalized pair, including the total bound on nonreduced residuals.

The multiplication by N for unmarked pairs is justified by scaling U,V by inverse reciprocal marks: each global pair counted has exactly one length-three point, and normalizing that point to 1 gives a bijection for each choice of the projective mark.

Reference for the uniform point-count input: S. Lang and A. Weil, "Number of points of varieties in finite fields", American Journal of Mathematics 76 (1954), 819–827; the bounded-degree uniform form as used in [generic-triple-monodromy-agent33.md](generic-triple-monodromy-agent33.md), Section 4. No modularity, finite-field irreducibility heuristic, or assumption of statistical independence is used.

## 5. Executed exact diagnostic

The independent coefficient-only [checker](../sims/finite_slope_cubic_agent33.cpp) enumerates all irreducible quintics over the indicated prime fields (excluding every linear or irreducible quadratic divisor is an exact test in degree five), all distinct slopes with nonzero sum, and all rational roots of the residual cubic. It cross-checks (1) against the original polynomial and detects repeated roots using the derivative. A repeated factor in a cubic must have degree one. The irreducible-quintic count, total number of admissible slope presentations and scaling divisibility are asserted. Counts below are normalized ordered pairs, finite-slope chart only.

| q | 111 | 21 | 3 | nonreduced |
|---:|---:|---:|---:|---:|
|2|0|10|20|30|
|3|10|170|140|160|
|5|680|4920|4740|2140|
|7|7480|43120|37350|12850|
|11|164000|731860|580190|134350|
|13|492170|2056090|1589330|317770|

Local execution: g++ -O3 -std=c++17 finite_slope_cubic_agent33.cpp -o check; ./check 2 3 5 7 11 13. All six cases PASS. This checks finite identities and enumerative normalizations; the all-prime-power theorem is the analytic proof above.

## Scope

This resolves the leading squarefree order-three distribution, not the exact lower-order terms, special odd cubic splitting counts, or the odd nonspecial 4+2 CM identity. The split-six reduced locus is a separate problem, already known asymptotically from the earlier six-point work. No original verified-solution increment; external priority and independent review remain pending.
