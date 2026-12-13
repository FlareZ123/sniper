# Full-corner reflection compensation for exactly the nonsquarefree patterns

Agent 87, 2026-12-13. Author-level companion to MO518177-A. The normalized constant is one, degrees are e_i>=1, N_i=e_i+1, and stability means nonvanishing in the open unit polydisc. Set P=f+z^(2N)f(1/z). All coefficients of f are nonnegative. Independent review and scoped novelty remain pending; no original verified-count change.

## 1. Complete existence classification and a uniform gap

**Theorem.** There is an array with stable P and full-corner coefficient [z^e]f>1 if and only if some e_i>=2. In every such pattern the full corner can be at least sqrt(32/27)>13/12>1 (the explicit rational variant is at least 13/12). In particular f is unstable. This is stronger than the previously established existence of reflection compensation: squarefree patterns of rank>=3 permit compensation, but never a corner exceeding one. For the squarefree bound use [the sign-cube theorem](squarefree-rigidity-agent87.md) (also the T=C=1 case of the new [sign-mass bound](polarized-sign-mass-agent87.md)); the empty pattern has normalized corner one.

For every coordinate, select r,d,j by the following rule:
- e=2h, h>=1: r=h-1, d=h+1, j=h+1;
- e=2h+1, h>=0: r=h, d=h+1, j=h.

Then r+d=e, 0<=j<=d, d>=1, and L:=2(e+1)-r=4d-j, coordinatewise. Let H=prod_i(1+z_i)^r_i, F=1+a z^j+b z^d, f=HF, with a=1/9 and b=sqrt(32/27) (or 13/12). Since some e>=2, j is not zero, so F and f have constant one. Their full corner is b (or a+b if j=d). Reciprocity z^r H(1/z)=H(z) gives P=H(F+z^L F(1/z)).

To check the residual, choose square roots z_i=t_i^2 in the open disc, and write X=t^j and Y=t^(2d-j). Both monomials have positive total degree, hence |X|,|Y|<1. The residual becomes

    Q(X,Y)=1+a X^2+b XY+b XY^3+(X^2+a)Y^4.

The two-variable polynomial Q is stable by Section 4 of [the negative signed-four-ray proof](signed-four-ray-agent87.md), which gives the exact b bound sqrt(8 sqrt(a)(1-sqrt(a))^2) at a=1/9. In that proof the square-cover polynomial Q itself is stable on the full bidisc, so no independence of j,d or surjectivity of the monomial map is needed for this implication. H is stable, proving the claim. Finally an unstable f follows even without any analytic comparison with D(s): if f were stable, its diagonal f(t,...,t) would be stable with constant one and leading coefficient [z^e]f>1, contrary to the product of reciprocal roots having modulus<=1.

## 2. Exactly when a two-term full-corner witness exists

For f=1+b z^e with b>1, a stable P is possible exactly when all e_i are equal and that common e is even. This statement concerns two-term support specifically at the full corner, not the earlier arbitrary-support two-term classification.

If e and 2N are linearly independent, real phases theta solve e.theta=pi and 2N.theta=0. Along z_i=t exp(i theta_i), t in [0,1], P is a real polynomial with value 1 at 0 and 2(1-b)<0 at 1. Thus it has an interior zero. Dependence is equivalent to all e_i=e, because (e_i+1)/e_i is then constant. With Z=prod_i z_i, the residual becomes 1+b Z^e+b Z^(e+2)+Z^(2e+2). Every Z in the disc is attainable (take roots for each coordinate). If e is odd, evaluation at Z=-1 gives 2(1-b)<0, again forcing an interior real zero. If e is even, at b=1 it factors as (1+Z^e)(1+Z^(e+2)); both factors have simple unit roots and no common root, since a common root would satisfy Z^2=1, impossible for an even e. Each simple root stays on the circle under sufficiently small real perturbation of b: the polynomial remains conjugate-reciprocal, the map Z -> 1/conj(Z) preserves its root set, and disjoint local root neighborhoods each contain exactly one root by Rouche. More explicitly, choose disjoint arcs' small inversion-invariant neighborhoods of the original unit roots, with boundaries avoiding roots; the uniqueness then forces each perturbed root fixed by inversion. Thus some b>1 works.

## 3. Semigroup lift preserving a full-corner coefficient

Let F(X,W) have constant one, nonnegative coefficients, degree bounds (s,1) and full coefficient c=[X^s W]F>0. Suppose its residual reflection with exponent (2s+3,4) is stable, i.e.

    F(X,W)+X^(2s+3) W^4 F(1/X,1/W)

is zero-free in the bidisc. For each target exponent e_i, choose nonnegative integers u_i,v_i with

    e_i+2=(s+3)u_i+3v_i,

where u and v are both nonzero vectors. Set r_i=3u_i+2v_i-2>=0, d_i=s u_i+v_i. The condition e_i>=1 forces u_i+v_i>=1; hence r_i>=0. Directly r+d=e and r+(2s+3)u+4v=2(e+1). Therefore

    f(z)=prod_i(1+z_i)^r_i F(z^u,z^v)

has constant one and exact full-corner coefficient c: a base term reaches the degree vector d only if it has both maximal exponents, because u and v are nonzero and nonnegative. The residual reflection is the stable base polynomial composed with two nonconstant monomials, and the factors are reciprocal and stable. No column independence is required.

Three base witnesses give explicit improvements.

**s=1:** F=1+X/3+(4/3)XW, with c=4/3. Its reflected residual is A(Y)+X Y^4 A(1/Y) at Y=XW, where A(Y)=1+(4/3)Y+(1/3)Y^4=(1+Y)^2(1-2Y/3+Y^2/3). The quadratic has both roots of modulus sqrt(3), so A is stable. The reflected quotient Y^4 A(1/Y)/A(Y) has modulus<=1 in the disc: cancel boundary roots and use each outside root's reciprocal Blaschke factor (or maximum modulus after cancellation). Thus A(Y)+X Y^4 A(1/Y) is stable for |X|,|Y|<1. For a pattern with an exponent-one coordinate, representations e+2=4u+3v exist for every e except 3; u>0 is possible for at least one coordinate iff not all e lie in {1,4,7}. Consequently all those patterns have corner >=4/3. The known sharp one-square bound is preserved.

**s=2:** F=A(X)+W B(X), with

    A=1+X/3+(2/15)X^2,
    B=11/40+(119/100)X^2.

The residual exponent is (7,4). The face A is strictly stable by coefficient domination. The exact continuous astroid certificate in Section 4 proves strict stability of the reflected residual. Thus any exponent pattern with a squarefree coordinate and a nonsquarefree coordinate admitting e_i+2=5u_i+3v_i, some u_i>0, has corner >=119/100. The representations exist iff no e_i equals 2 or 5. Among representable e, positive u is possible except e in {1,4,7,10}; in particular e=3 forces u=1,v=0, so every mixed {1,3} pattern has the stated bound.

**s=3:** F=A(X)+W B(X), with

    A=1+(37/100)X+(7/10)X^2+(33/100)X^3,
    B=13/100+(24/25)X+(3/40)X^2+(123/100)X^3.

Reflection is (9,4). A is strictly stable: the reverse monic cubic has constant c=33/100; one Schur reduction gives monic quadratic with coefficients C=(a-cb)/(1-c^2)=1390/8911 and D=(b-ca)/(1-c^2)=5779/8911, where a=37/100, b=7/10. These satisfy 0<D<1 and 0<C<1+D, the strict real quadratic Schur criterion. The continuous certificate below proves strict reflected stability. Every e_i congruent to 1 mod 3 has representation e_i+2=6u_i+3v_i. If some e_i>=4 and some e_i=1, choose positive u on a high coordinate and positive v on the latter. This gives corner >=123/100, in particular on all mixed {1,4,7} patterns excluded by the s=1 lift.

Combining, every nonsquarefree pattern with at least one exponent one and no exponent three has corner at least 123/100; most have 4/3. Those with exponent three but no exponents two or five have at least 119/100. Every remaining nonsquarefree pattern still has the uniform theorem of Section 1. These are explicit lower bounds, not asserted sharp maxima.

## 4. Exact continuous certificates, not grid sampling

For the residual F=A+W B and reflection exponent (L,4), the torus slices |X|=1 have the quartic form of the [astroid criterion](astroid-boundary-criterion-agent49.md). Strict stability of A and the following inequality for all |X|=1 suffice:

    D(X)=2(|B|^2-4|A|^2)^3+27|A|^2|B|^4
         +27 Re(X^(-L) B^4 conj(A)^2) < 0.

Indeed it yields four unit roots in W on the X-circle; the argument-principle winding in X at fixed |W|<1 remains the zero winding at W=0, so no interior root. The criterion applies unchanged to odd L because the phase X^L is a unit complex number on the circle.

With real coefficients D is a real symmetric Laurent polynomial. Put t=Re X. Replace X^k+X^(-k) by 2 T_k(t) (Chebyshev); this gives a rational real polynomial on [-1,1]. For any interval [a,b], let q_j be its coefficients after substituting t=a+(b-a)h. Degree n Bernstein coefficients are beta_k=sum_{j<=k} q_j binom(k,j)/binom(n,j). Since the Bernstein basis is nonnegative on [0,1] and sums to one, max beta bounds the continuous polynomial.

The dependency-free [exact Fraction certificate](../sims/corner_lifts87.py) constructs these Laurent and Chebyshev polynomials and bisects intervals until every Bernstein coefficient is strictly negative. It verifies:

| L | Degree | Leaves | Max depth | Largest Bernstein coefficient |
|---|---:|---:|---:|---|
| 7 | 11 | 7 | 6 | -50072565872425734538513429/26450951229407232000000000000 |
| 9 | 15 | 7 | 4 | -13669062471/32000000000000 |

All leaves exactly tile [-1,1]. The L=7 split points are -1,-31/32,-15/16,-7/8,-3/4,-1/2,0,1; L=9 are -1,-3/4,-1/2,0,1/8,1/4,1/2,1. No floating-point positivity test occurs. Reproduce using python3 sims/corner_lifts87.py from the dossier. [Lean scalar checks](../sims/CornerLift87.lean): six declarations, strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms for the three parametric arithmetic statements, none for the three finite comparisons. The analytic bridge and exact Bernstein computations are separate from the Lean arithmetic.

The full-corner existence and two-term classifications are complete at author level. Exact maximum coefficients for arbitrary higher-degree mixtures remain open. Original source/priority HOLD and verified count unchanged.
