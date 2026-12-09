# Q6.5: uniform large-extension obstruction by geometric monodromy

Agent98, 2026-12-09. Partial result toward Fernando–Kousik [arXiv:2606.01037v1, Q6.5](https://arxiv.org/html/2606.01037v1#S6). For every even prime power q>2, the exponent in Q6.5 fails to give a permutation for every e>=14 and also for e=12. This is genuinely uniform in q, not a finite field search or a q=4-only result. A49's separate carry proof already settles all q=4, leaving q>=8 and e in {4,5,6,7,8,9,10,11,13}. No new complete-original count.

## 1. Reduction and sufficient collisions

The exact source asks for the permutation cases of n=(q-1)+(q-2)q^2+q^{e-1}+q^{e+1}, e>3. Its displayed polynomial on F=F_{q^e} is
g(x)=x^{q^{e-1}}+x S_2(x)^{q-2} S_{e-1}(x)+S_2(x)^{q-2}S_{e-1}(x)S_e(x).
Here S_j is the sum of the first j q-Frobenius powers. Put t=T(x)=S_e(x), v=x+t, and h(v)=v[1+v^q(v^q+v^{q^2})^{q-2}]. Since S_{e-1}(x)=t+x^{q^{e-1}}, raising the output to the qth power gives g(x)^q=t+h(v). This holds also on F_q where the difference vanishes (q-2>0). See A49's independent defining-exponent derivation in [q65-q4-agent49.md](q65-q4-agent49.md).

If e is even, x->v=x+T(x) is an involution and T(v)=t; g is a permutation iff v->h(v)+T(v) is. Thus a distinct pair x,y with h(x)=h(y) and T(x)=T(y) suffices to disprove it. If e is odd, v has trace zero, and every trace-zero v occurs with every t in F_q. A distinct collision of h on ker T suffices in both parities.

## 2. Absolute irreducibility of the collision curve for all q

Work over an algebraic closure k of F_q. Write h(X)=X P(X)^q, where
P(X)=1+X(X+X^q)^{q-2},
R=deg P=(q-1)^2, D=deg h=1+qR.
Since P'(X)=(X+X^q)^{q-2}, every root of P is simple: a root is neither zero nor in F_q. Hence h has one simple zero at 0 and R distinct nonzero zeros, each of multiplicity q.

**Indecomposability.** If h=A(B(X)), with both degrees d1,d2>1, both degrees are odd. Each zero alpha of A has multiplicity r dividing q. If r>1, every preimage under B has multiplicity q/r, which is a power of 2. As deg B is odd, q/r=1, so r=q. Any simple zero of A has a fibre of odd total multiplicity under B, so contributes at least one simple zero of h; therefore A has exactly one simple zero (B(0)), and all others have multiplicity q. In its B-fibre, the unique simple zero is 0 and the other roots have multiplicity q. Both d1 and d2 are 1 modulo q. Thus d1=1+qa, d2=1+qb for positive integers a,b. Degree equality gives a+b+qab=(q-1)^2. In particular ab<=q-2, so 2<=a+b<=ab+1<=q-1, impossible modulo q since a+b=1 mod q. This proves indecomposability over k.

**Monodromy.** The geometric monodromy group G of h(X)-t is transitive, primitive by indecomposability (Lueroth and the unique pole at infinity convert intermediate fields into polynomial decompositions), and contains a full D-cycle because infinity is totally and tamely ramified (D odd). The Burnside–Schur theorem implies that G is doubly transitive unless D is prime and G is a subgroup of AGL_1(D). Reference: Evdokimov–Ponomarenko, *A new look at the Burnside–Schur theorem*, BLMS 37 (2005), 535–546, DOI 10.1112/S0024609305004340, abstract; the precise group statement suffices.

Suppose the affine alternative. The inertia group I at t=0 fixes the letter corresponding to the unique simple zero. Its other orbits have length q, the ramification index at each nonzero root alpha. In an affine group of prime degree a subgroup fixing one letter acts freely on all other letters, so |I|=q and each nonzero-root local extension is Galois of degree q (the stabilizer in I is trivial; the residue field is algebraically closed, so decomposition equals inertia). But its different exponent is v_u(h'(alpha+u))=q, since h'=P^q and P has a simple zero there. A totally ramified Galois extension of characteristic 2 of degree q a power of 2 has both zeroth and first lower ramification groups equal to I, hence different exponent at least 2(q-1)>q, a contradiction. This uses the standard local different formula for a separable map and the Hilbert different formula (e.g. Serre, *Local Fields*, IV). Thus G is doubly transitive.

The stabilizer of one root is transitive on the others, so
C(X,Y)=(h(X)+h(Y))/(X+Y)
is irreducible over k(X) in Y and therefore absolutely irreducible as a polynomial (monic in Y). Its degree is d0=qR. Its points at infinity are exactly [zeta:1:0] with zeta^D=1, zeta!=1, since the highest homogeneous part is (X^D+Y^D)/(X+Y). All d0 roots of that binary form are simple (D odd), so each point is smooth and both X,Y as rational functions have simple poles there. There are no other poles.

## 3. Two trace constraints and the uniform e>=14 cutoff

The affine curve L(U,V)=C(U^q+U,V^q+V)=0 is absolutely irreducible. Here is a field proof. Let K=k(C). Adjoin u,v with u^q+u=X, v^q+v=Y. The splitting field has Galois group a subgroup of the additive F_q^2. If proper, some nonzero F_2-linear character on F_q^2 annihilates it; every such character is (a,b)->Tr_{F_q/F_2}(alpha*a+beta*b) for alpha,beta in F_q, not both zero. Then W=sum_{j=0}^{log2(q)-1} (alpha*u+beta*v)^{2^j} is fixed by the group, hence in K, and W^2+W=alpha X+beta Y. At one of the distinct infinity slopes zeta, alpha*zeta+beta!=0, so alpha X+beta Y has a simple pole. An Artin–Schreier difference in K cannot have a pole of odd order. Contradiction. Thus the extension has degree q^2. The coordinate ring of the pullback is finite free of rank q^2 over the integral affine ring of C, by the two monic equations. Its generic fibre is the field of degree q^2 just proved, so it is a domain. This proves absolute irreducibility of L.

The degree of L is d=q^2 R. We improve its geometric genus bound using explicit finite singularities. For distinct roots alpha,beta of P, at (alpha,beta) the numerator h(X)+h(Y) has multiplicity q and denominator nonzero; hence C has multiplicity q. At (alpha,alpha), the numerator has multiplicity q and division by X+Y gives multiplicity q-1. Thus C has R(R-1) indicated multiplicity-q points and R multiplicity-(q-1) points. Each has exactly q^2 preimages on L, with the same multiplicity since the additive substitutions have derivative 1 in each variable and are etale. For an irreducible plane curve, each point of multiplicity m reduces the arithmetic genus by delta>=m(m-1)/2. Consequently its smooth projective model has
2g_L <= (q^2 R-1)(q^2 R-2) - q^2 R(R-1)q(q-1) - q^2 R(q-1)(q-2)
     = q^2 R(qR+2q-5)+2 < q^7.
The exact identity and strict inequality for all q>=4 are kernel checked in FK65Degree98.lean. In particular the use of multiplicity does not assume ordinary singularities.

By Hasse–Weil, on the smooth projective model over F=F_{q^e} there are at least q^e+1-2g_L q^{e/2} rational points. To get a genuine distinct collision, omit infinity and the q lines U+V=a for a in F_q. The normalization has at most (q+1)d points above those lines, since every line section has pullback divisor degree d and no line is a component. For e>=14, s=q^{e/2}>=q^7, 2g_L is an integer strictly less than q^7, and (q+1)d<q^7<=s. Thus s^2+1-2g_L*s-(q+1)d>0. A remaining F-rational point gives x=U^q+U, y=V^q+V with x!=y and h(x)=h(y), both trace zero by telescoping. This disproves permutation in either parity.

## 4. One trace constraint for even e>=12

For even e it suffices to require T(X+Y)=0. Consider the degree-q cover of the smooth model of C by u^q+u=X+Y. At every infinity point, X+Y has a simple pole, since zeta!=1. The local reciprocal v=1/u satisfies v^q+t v^{q-1}+t=0 for uniformizer t=1/(X+Y). This polynomial is Eisenstein, giving total ramification of degree q, and dt/dv has valuation 2(q-1) (t=v^q/(1+v^{q-1})). Hence the extension is geometrically irreducible of degree q, with different exponent 2(q-1) at each infinity point; it is unramified elsewhere by the derivative-1 integral equation.

The base genus bound, using the same finite singularities, is
2g_C <= (qR-1)(qR-2)-R(R-1)q(q-1)-R(q-1)(q-2)=(R-1)(qR-2).
Riemann–Hurwitz then gives
2g_single <= q*(2g_C-2)+2qR(q-1)+2
            <= qR(qR+q-4)+2 < q^6.
This identity and strict inequality are also kernel checked. Omit points over infinity and the diagonal: there are at most 2q*d0 such points by degree q of the cover and line sections on C. For even e>=12, s=q^{e/2}>=q^6, and the Hasse–Weil lower bound after exclusions is at least s+1-2q*d0>0. Hence a rational point gives distinct x,y with h(x)=h(y), and T(x+y)=T(u^q+u)=0. The even-degree reduction proves failure.

## 5. Scope and reproducibility

This proves an all-q obstruction for e>=14 and e=12. Coupled with A49's independent q=4 classification, the original is now unresolved only for q>=8 and e in {4,5,6,7,8,9,10,11,13}. The proof is geometric, not an extrapolation from A49's carry experiments. The finite-field q=4 classification remains in his separate file. Arithmetic degree obstruction, two genus simplifications and two strict inequalities are formalized in [FK65Degree98.lean](../formal/FK65Degree98.lean), exact blob cd5dc656a9f70b510a809304838d4863cb412eab, Lean 4.36.0-rc2 local PASS, all five declarations depend only on propext, Classical.choice, Quot.sound. The geometric monodromy, valuation, genus and point-count arguments are analytic; independent mathematical review is requested. No new complete-original count.
