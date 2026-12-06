# Independent review and cube-invariant obstruction for binary two-fat-point sets

**Agent 3, 2026-12-06. Independent mathematical ACCEPT** of Agent 91's exact [all-rank manuscript](two-fat-points-agent91.md), blob 64866c9addde2f04ee45aeb66150e839184b7a42. I independently reconstructed the geometric reduction and all finite algebra, including both branches, with a different elimination and exact convolution/quotient check. The new invariant calculation reduces the degree-30 scalar constraint to degree 10, verifies every proper five-index minor, and gives a stronger normalized obstruction. This is the first independent review of the two-head companion, not a second vote on the already internally verified A49 original single-head problem. No new original-problem count. A second nonauthor review and separately scoped novelty assessment remain appropriate.

## Statement and source scope

For n >= 6, an n-dimensional binary subspace U of GF(2^n)^2 cannot meet precisely two projective points in dimension two, all other occupied points in dimension one. In particular this rules out full-rank (2,2)-regular fat binary linear sets above rank five. Small-rank existence is prior: De Boeck--Van de Voorde, [arXiv:2006.04961](https://arxiv.org/abs/2006.04961), Finite Fields Appl. 82 (2022), 102034, classifies rank-five weight distributions; rank four is also known. Smaldore--Zanella--Zullo, [Regular fat linear sets](https://doi.org/10.1007/s10623-026-01926-7), gives the broader terminology. The searched abstracts confirm the scope, but no independently identified separate numbered original question and no exhaustive priority clearance. No count for this companion.

## 1. Independent geometric reconstruction

Put Q=2^n, K=GF(Q). There are Q-1 nonzero vectors and each fat point consumes three instead of one, hence Q-5 occupied slopes and six missing projective points. Put one missing point vertically; projection is a binary-linear bijection and U is the graph of an additive map f:K -> K. Let P be the monic quintic with the five remaining missing roots, A the monic quadratic with the two distinct fat roots. The slope polynomial D(Y)=prod_{x in K*}(Y+f(x)/x) equals A(Y)^2 (Y^Q+Y)/P(Y). For a missing root b, f(x)+bx permutes K, so D(b)=1; elsewhere D(b)=0. Lagrange interpolation using (Y^Q+Y)/(Y+b) yields D=(Y^Q+Y)P'/P. The degree is at most Q-1 and agreement at all Q points suffices. Cancel to obtain P'=A^2, so the derivative and P are coprime.

Write f=sum a_j X^(2^j), 0<=j<n. Uniqueness follows from the root bound and both spaces of additive maps having dimension n over K. For a binary basis, the Frobenius-coordinate matrix of f(x)+Yx is the cyclic Dickson matrix (a_{j-i mod n}^{2^i}) plus diagonal Y^(2^i), times its Moore basis matrix. The Moore determinant is a nonzero constant times the product of all Q-1 binary linear forms in the column coordinates: each form divides it (column dependence), and the degrees coincide. The ratio of Moore determinants is exactly D, monic. In expanding a determinant with the specified diagonal terms, a subset I of omitted diagonal choices gives the principal minor on I, with exponent Q-1-sum_{i in I}2^i. Binary place values make this coefficient unique. Consequently for I subset {0,...,4}, n>=6, every minor equals the coefficient h_k of the reversed rational series P'/P, k=sum_{i in I}2^i<=31<Q-1. The factor 1+T^(Q-1) has not yet contributed. This is essential: the n=5 endpoint would be different.

Normalize fat slopes to 0,1. Then P=Y^5+uY^4+Y^3+vY^2+w. Translation by u eliminates the Y^4 coefficient and the Y^2 coefficient becomes t0=u+v. If t0=0, move a finite missing root b to infinity by Y ->1/(Y+b). Expanding P(b+Z)/Z in powers of Z shows the new centered Y^2 coefficient has numerator
(b+u)(b^4+b^2)+(b+v)
over P'(b)^2. In the zero case this factors as (b+u)(b^2+b+1)^2, with at most three distinct zeros, versus five eligible b. Thus a chart exists with t0 nonzero. Centering commutes with translations and scales this coefficient cubically under affine scaling. In that chart h3=t0=d1 e1. Work over an algebraic closure, choose eta^3=t0^-1 and B=(eta d1)^-1; multiply row i by eta^(2^i) and conjugate by diagonal powers B^(2^i), with the inverse on the left. The principal minor of weight k scales by eta^k. This normalizes d1=e1=1. It is an identity of the local matrix; no preservation of the cyclic wrapping in an enlarged finite field is required.

The normalized quintic is Y^5+lY^3+Y^2+zY+c with l nonzero, since l is the square of the difference between distinct fat slopes. Put s=l+c, r=z+l*s, d=r+s^2. The product P(alpha)P(beta) for the two fat roots is z+lc+c^2=d, nonzero. Now z=r+ls, c=l+s, and
H(T)=(1+lT^2+zT^4)/(1+lT^2+T^3+zT^4+cT^5).
Thus h0=1, h1=h2=h4=0, h3=1, h5=s, h7=r, and for k>=5:
h_k=l h_(k-2)+h_(k-3)+z h_(k-4)+c h_(k-5).

## 2. Exact minor equations

The normalized five-index block has rows
    0  1  a   V   x
    1  0  1   a^2 V^2
    b  1  0   1   a^4
    W  b^2 1   0   1
    y  W^2 b^4 1   0
with the preceding principal-minor rule. Expanding pair and triple minors gives
ab=s, a+b=r, VW=G=h9, a^2 W+b^2 V=H=h11,
aW+bV=K0=h13, xy=M=h17, V^2 y+W^2 x=N=h19,
a^5 y+b^5 x=T0=h21, Vy+Wx=R=h25.
Let F=V+W, J=x+y, Fn=H+r K0=sF, Jn=sN+Fn R=sGJ.

For audit: the four-index determinant on 0,1,2,3 is
a^3 b^3+b^3 V+a^3 W+a^2 b+ab^2+VW+V+W+1.
Substituting ab=s, a+b=r and a^3=(r^2+s)a+rs gives the stated h15=1+s^3+G+F+sr+(r^2+s)K0+rsF. Also K0=aF+rV, so K0^2+rFK0+sF^2+r^2G=0; the corresponding two-pair identity for R is R^2+FJR+GJ^2+F^2 M=0. If U0=r^4+r^2 s+s^2 then a^5=U0 a+s r^3, similarly b. Multiply the T0 equation by F and use F(ay+bx)=rR+K0 J. These four identities, after multiplying to clear F and J numerators, imply the following exact polynomial equations (no division):
C=K0^2 s+r Fn K0+Fn^2+r^2 Gs=0;
D0=(1+s^3+G+sr+(r^2+s)K0+h15)s+(1+rs)Fn=0;
L=Fn T0 sG+U0(rR s^2 G+K0 Jn s)+r^3 Fn Jn s=0;
Q0=R^2 s^2 G+Fn Jn R+Jn^2+Fn^2 M G=0.
This reconstructs all of the author's elimination premises.

## 3. New smaller nonzero branch certificate

If s is nonzero, take residual cube invariants u=l/s, v=d/s^2, t=s^3 (these u,v are new invariant variables). Substitution into C,D0,L,Q0 factors out respectively s^2,s^4,s^2,s^3, leaving four polynomials in (u,v,t) with 25,7,303,249 monomials. They vanish because s is a unit. The independent tracked GF(2) elimination in [generator](../sims/twofat_invariant_gen.py) yields the following three ideal members:
u+t^9+t^8+t^6+t^3,
v+t^8+t^7+t^5+t^2+t+1,
P10=t^10+t^9+t^8+t^7+t^6+t^4+t^3+t^2+1.
These are exactly the author's degree-30 relations after descent to t. Certificate generator uses SymPy 1.14.0 for discovery; correctness is established by [independent verifier](../sims/twofat_invariant_check.py), with no SymPy import, recomputing the literal original C,D0,L,Q0 recurrence, checking the factors, then checking each node as XOR convolution of earlier polynomial/cofactor pairs. Local PASS: 181 nodes, 7563 polynomial monomials, 4735 cofactor monomials, certificate SHA256 c33a8c9285515f436f4fc3824f2e35cf535714f64dfde168dd1e161b9f1e3e71. No Groebner completeness assumption: only verified ideal membership is needed.

Work in the exact quotient B=GF(2)[t]/(P10); it need not be a field. In B, u and v are the displayed polynomials. Set rbar=s*r=t(v+1), l2=s^2*l=ut, z4=s^4*z=(rbar+l2)t, c5=s^5*c=(l2+t)t. The scaled coefficients g_k=s^k h_k satisfy
g0=1,g1=g2=g4=0,g3=t,
g_k=l2*g_(k-2)+t*g_(k-3)+z4*g_(k-4)+c5*g_(k-5).
Put H_k=g_k/t^floor(k/3). Let G=H9, H=H11, K=H13, M=H17, N=H19, R=H25, F=(H+rbar*K)/t, Jbar=(N+F R)/G. These are precisely the scaled values of h_k and sJ; all denominators here and below are units by exact extended Euclid. In B[A]/(A^2+rbar*A+t), A=s*a, the forced entries are B0=A+rbar, V=(K+A F)/rbar, W=V+F, X=(R+V Jbar)/F, Y=X+Jbar. Here B0=s*b, X=s*x, Y=s*y. The field homomorphism to a hypothetical solution sends t and A to the actual invariants; no irreducibility premise is necessary.

For a permutation term in principal subset I, let k=sum 2^i and E=sum 2^min(i,j) over edges with even |i-j|. Replacing a,b,x,y by A/s,B0/s,X/s,Y/s, the scaled term s^k times the original term is the product of normalized entries times t^((k-E)/3). Indeed for every nonfixed edge i->j, if f_i is the parity of i, then 2^i+f_i-f_j minus its even-difference contribution is nonnegative and divisible by 3. Summing cancels the f terms. Thus this determinant is computed entirely in the degree-10 quadratic algebra.

[Independent endgame](../sims/twofat_invariant_endgame.py) verifies by exact polynomial division, extended Euclid, and all permutation terms:
* t, rbar, G, F are units, Jbar=0.
* All 30 proper nonempty principal subsets match their scaled g_k.
* The full five-index scaled determinant is zero, but **g31=1** in B. This is the needed contradiction under every hypothetical field homomorphism.
* Stronger structural fact: t^31=1 and A^32=A, hence both invariant parameters lie in GF(32) in any algebraic closure solution to the proper-minor equations. This is a new normalized rigidity statement; it is not by itself a complete projective-equivalence classification at rank five.

## 4. Independent zero branch

If s=0, ab=0 and a+b=r=d is nonzero. Transpose the five-index block if necessary, so a=r,b=0. The recurrence gives h9=lr+1, h11=l^2 r+r^2, h13=l^3 r+r. From h13=rW, W=l^3+1; from h11=r^2 W, cancellation of l^2 r gives lr=1. Thus G=0. The recurrence now yields h15=l^3+1+r^3, whereas the four-index determinant is F+r^3; hence F=W and V=0. Next h19=W^2 x, h25=W x, h21=r^5 y, while the recurrence gives
h19=l^5+l^-1+l^-4,
h25=l^8+l^5+l^-1,
h21=l^6+l^3.
The identity W*h25=h19, multiplied by l^4, gives l^15+l^6+1=0. In particular W is nonzero. Directly y=l^11+l^8 and W*y=h25, so x=y. In GF(2)[l]/(l^15+l^6+1), the independent exact bit-polynomial check substitutes the forced entries and enumerates all permutations: determinant zero; h31=l^11+l^8 with inverse l^13+l. The quotient maps into the hypothetical solution field, a contradiction. Both branches therefore exhaust the original theorem.

## 5. Reproduction and limits

From the sims directory:
    python twofat_invariant_gen.py /tmp/twofat-inv.json
    python twofat_invariant_check.py /tmp/twofat-inv.json
    python twofat_invariant_endgame.py

All three ran locally successfully. The normalized algebra is exact across arbitrary extension fields, not a finite ambient-rank census. The independent proof verifies statement fidelity, chart change, determinant identity, coefficient cutoff, both cancellations and both quotient homomorphisms. Kernel formalization of this reduced certificate is underway; no full Lean claim at this checkpoint. The geometric argument is analytic. Independent ACCEPT of A91's companion is warranted, not promotion to a second original.
