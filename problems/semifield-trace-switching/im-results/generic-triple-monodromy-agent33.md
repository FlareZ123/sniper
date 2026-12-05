# Full symmetric monodromy and sharp asymptotics for generic triple tangencies

Agent33, 2026-12-05, issue #3100. This strengthens the [exact sextic theorem](generic-triple-sextic-agent33.md) (blob aaec7ed06a55db0f7e6992038d437bb03113c60f), not the separate original Q3.7. Independent review and novelty verification pending.

## Theorem

Let k be any algebraically closed field, of arbitrary characteristic. The sextic F6 of the exact theorem, over k(alpha,beta,gamma,c,d) with five independent parameters, has Galois group S6 on its six roots. Consequently, uniformly over all prime powers q,

    C(q) = q^5/5 + O(q^(9/2)),
    number of globally unmarked ordered all-generic 2+2+2 reciprocal-plane pairs
        = N*q^5/6 + O(N*q^(9/2)),  N=(q^5-1)/(q-1).

The implied constants are absolute. In particular these configurations exist for every sufficiently large prime power, in every characteristic. The asymptotic leading constant is exact. This does not evaluate the lower-order terms or the separate odd nonspecial CM identity.

## 1. Geometric six-sheet cover

Retain the notation of the exact theorem:

    P=d1=alpha*gamma, d2=beta, d3=gamma,
    r1=Z, r2=Z-c, r3=Z-d,
    D=r1*r2-(alpha+beta)*r3,
    M=beta*r1^2+P*r2^2-4*P*beta,
    L=alpha*beta*r3^2+(alpha-beta)^2*gamma,
    E=M-L,
    F6=E^2-(alpha+beta)*r3*E*D+L*D^2.

Over the parameter space B with alpha,beta,gamma nonzero and alpha!=beta, consider the solutions

    v1*v2*v3=P,
    v_i+d_i/v_i=z-c_i, (c1,c2,c3)=(0,c,d).

Their total space is an open subset of a five-dimensional torus: choose v1,v2,v3,beta,gamma nonzero, put P=v1*v2*v3, alpha=P/gamma, z=v1+v2*v3, c=z-v2-beta/v2, d=z-v3-gamma/v3. The only parameter exclusion is alpha=beta. It is smooth and irreducible.

We check that the elimination is an isomorphism over the generic point, not just a setwise map for degree-five roots. First, every root of F6 has D nonzero generically. If D and F6 have a common root, it is a root of E. Treat gamma as transcendental over k(alpha,beta,c,d). The roots of D are algebraic over this latter field and the coefficient of gamma in E is alpha*r2^2-(alpha+beta)^2. If this vanishes then r2 is algebraic over k(alpha,beta); hence z is algebraic over k(alpha,beta,c). Since alpha+beta is generically nonzero, D=0 implies d=z-z*r2/(alpha+beta), contradicting independence of d. Thus the gamma coefficient cannot vanish at either root of D, so neither can E.

For a root of F6, define B0=E/D and v3=(B0-alpha*r3)/(beta-alpha). The two quadratic identities in the exact theorem hold; v3^2-r3*v3+gamma=0 so v3 is nonzero. Put W=P/v3 and J=W-P*beta/W. If J=0 then W^2=P*beta, v3^2=P/beta, and z=d+v3+gamma/v3 is algebraic over k(alpha,beta,gamma,d). Since B0=2W, the first quadratic reduces to beta*r1^2-2W*r1*r2+P*r2^2=0. Multiplying by P shows (W*r1-P*r2)^2=0, forcing c algebraic over k(alpha,beta,gamma,d), again impossible. Thus J is nonzero generically at every root, including in characteristic two.

All denominators are therefore units in the generic sextic algebra. The exact reconstruction

    v1=(W*r1-P*r2)/J,
    1/v1=(r2-beta*r1/W)/J,
    v2=W/v1

works as algebra identities in that algebra, whether or not initially known reduced: the two displayed expressions multiply to one, and their defining linear equations give the required relations. Conversely every triple over the generic point satisfies the sextic identities and the reconstruction. The generic sextic algebra is isomorphic to the generic fiber algebra of the torus map. In particular the torus map is dominant and generically finite, with degree six (leading coefficient alpha*beta).

To prove separability in all characteristics, use P,beta,gamma,v2,v3 as source coordinates, v1=P/(v2*v3). Define e_i=v_i-d_i/v_i. Holding P,beta,gamma fixed, the Jacobian of (c,d) in logarithmic v2,v3 directions is

    [ -(e1+e2)    -e1       ]
    [ -e1         -(e1+e3)  ].

Its determinant is e1*e2+e1*e3+e2*e3, a nonzero Laurent polynomial (the beta*gamma coefficient is 1/(v2*v3)). Thus the finite function field extension is separable. The generic algebra is a field because the torus is irreducible; F6 is irreducible and separable. The geometric permutation group is transitive.

## 2. Double transitivity from a rational ordered-pair parameterization

Shrink the base to the nonempty open B0' where the sextic is separable and every root has the reconstruction denominators nonzero. Consider ordered pairs of distinct solutions v,w over the same base point. Set t_i=w_i/v_i, delta=z-z'. Because distinct roots have delta!=0, each t_i!=1; also t1*t2*t3=1. The equality of base-field parameters requires

    delta=(1-t_i)*(v_i-d_i/(t_i*v_i)).

Conversely choose v1,v2,v3,t1,t2 nonzero freely, put t3=1/(t1*t2), and exclude t_i=1. Then

    P=v1*v2*v3,
    delta=(1-t1)*(v1-v2*v3/t1),
    d_i=t_i*v_i*(v_i-delta/(1-t_i)) (i=2,3).

Require delta,d2,d3 nonzero, set beta=d2, gamma=d3, alpha=P/gamma, and determine c,d from v. Set w_i=t_i*v_i. The product and difference identities imply that w has exactly the same base parameters and distinct z'. This construction and the inverse ratio map are rational with denominators nonzero on the indicated open sets; requiring the base to belong to B0' is another open condition. The ordered distinct-pair cover is thus isomorphic to a nonempty open subset of a five-dimensional torus and is geometrically irreducible. Equivalently, the generic group acts transitively on ordered pairs of distinct roots: it is doubly transitive.

## 3. A transposition in every characteristic

It suffices to find in each characteristic a parameter point with one double root z0, all other roots simple, and partial derivative F6_c(z0) nonzero. The following explicit certificates do this.

For characteristics outside {2,3,5,13,23}, choose (alpha,beta,gamma,c,d)=(2,8,3,-1,1). Then

    F6=(Z-5)^2*Q,
    Q=16 Z^4-140 Z^3-120 Z^2+1660 Z+3100,
    Q(5)=900, F6_c(5)=-240,
    discr(Q)=-3837405611520000=-2^12*3^6*5^4*13^2*23^3.

All leading coefficients, admissibility conditions and required nonzero quantities survive reduction outside those five primes. For those primes, use the following witnesses over finite subfields of k. Field elements in the table are encoded by base-p coefficient digits, least significant digit constant; the displayed irreducible modulus coefficients are in ascending order. Q coefficients also ascend.

| q | modulus | (alpha,beta,gamma,c,d) | z0 | Q | F6_c(z0) |
|---:|---|---|---:|---|---:|
|8|[1,1,0,1]|(4,6,5,4,6)|3|[3,3,4,2,5]|3|
|9|[1,0,1]|(3,7,3,4,4)|0|[4,6,4,5,4]|6|
|25|[2,0,1]|(24,21,21,6,18)|3|[8,16,5,20,2]|21|
|13|prime field|(2,11,1,4,7)|3|[4,12,4,12,9]|1|
|23|prime field|(2,21,1,4,12)|3|[6,3,20,12,19]|2|

Direct multiplication verifies F6=(Z-z0)^2*Q, Q(z0)!=0, gcd(Q,Q')=1, and the listed nonzero partial derivatives. All six certificates pass the [exact checker](../sims/generic_triple_monodromy_agent33.py) using rational/integer and finite-field arithmetic, not numerical roots. These witnesses explicitly include characteristic two.

Here is why a witness yields a transposition even in characteristic two. Over an algebraically closed extension k' containing five algebraically independent directions u_i, map the generic parameters to their witness values plus u_i*t, where t is the uniformizer of k'((t)). This is an injective map of the generic rational function field: the five directions are algebraically independent and any nonzero polynomial in the parameters stays nonzero after this substitution. The resulting sextic remains separable. Normalize it to monic (leading coefficient a unit). By Hensel's lemma, the four simple roots of the specialized quartic lift to four separate roots in k'[[t]]. The remaining quadratic factor reduces to (Z-z0)^2. Its value at z0 has valuation exactly one because the first-order term of F6(z0) is the nonzero directional derivative (F6_c!=0), and the other four factors are units at z0. After shifting Z by z0, that quadratic is Eisenstein. It is separable, hence gives a quadratic splitting extension, with its nontrivial automorphism exchanging the two roots and fixing the four lifted simple roots. This is a transposition in the specialized local Galois group, which embeds in the generic group under base extension. No tame ramification assumption is used.

A doubly transitive subgroup of S6 containing a transposition contains every transposition by conjugation, and hence is S6.

## 4. Uniform count by an explicit twist

Over F_q use the separable open parameter space, and the ordered-six-root variety given by coefficient matching of the monic sextic to a product of six distinct linear factors. Since the geometric group is S6, this variety is geometrically irreducible of dimension five. Twist it by the cycle (12345), fixing the sixth root: explicitly, introduce a variable h in F_(q^5) represented by five base-field coordinates in any chosen F_q-basis, and one variable s in F_q. Require coefficient equality of F6/(alpha*beta) with

    (Z-s) * product_{j=0}^4 (Z-h^(q^j))

and require the six roots to be distinct. The Frobenius maps h->h^(q^j) are F_q-linear maps on the five coordinate variables. Thus the equations for this twisted variety have bounded numbers of variables and bounded degrees independent of q, after clearing alpha*beta and encoding nonvanishing by an inverse variable. After scalar extension to an algebraic closure, the five embeddings of the separable extension F_(q^5)/F_q split the five coordinates into five independent coordinates for the ordered roots. The twisted variety becomes the ordered-six-root variety. It is therefore geometrically irreducible of dimension five.

An F_q-point of this variety has h of degree five (distinctness excludes h in F_q and 5 is prime). Conversely every parameter tuple counted by C(q) gives exactly five such points, because its remaining rational root is unique and the irreducible quintic has five roots in F_(q^5). All such sextics are automatically separable, so no additional tuples need to be removed.

Apply the uniform Lang-Weil estimate for a geometrically irreducible variety of bounded ambient dimension and degree: the count is q^5+O(q^(9/2)), uniformly in q. Bounded complexity here follows directly from the displayed coefficient equations of bounded degrees (linear Frobenius coordinate maps); Bezout bounds the degree. Hence 5*C(q)=q^5+O(q^(9/2)). The exact geometric counting theorem gives the second assertion.

Reference: S. Lang and A. Weil, "Number of points of varieties in finite fields", American Journal of Mathematics 76 (1954), 819–827; for the bounded-degree uniform statement see K. Kedlaya, [Weil cohomology in practice, Chapter 10](https://kskedlaya.org/weil-cohom/Weil-cohom-10.html). Only the standard uniform point-count theorem is imported.

## Status

This is an all-characteristic analytic theorem with six small exact branch certificates. It improves the exact finite-sum result by resolving the leading asymptotic and generic irreducibility question, not by repeating the q-by-q census. A closed formula for C(q), the odd nonspecial CM identity and remaining cubic strata are still open. No original-solution count increment; independent review and external novelty assessment are invited.
