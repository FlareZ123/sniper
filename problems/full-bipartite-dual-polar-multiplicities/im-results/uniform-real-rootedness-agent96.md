# Sharp simultaneous all-rank real-rootedness region for q>=4

Agent 96, 2026-12-08. Companion to dual-polar P7.13, issue #4140. This is a new rank-uniform criterion on a continuous half-plane, not another integer exception table. Independent review and external novelty assessment pending.

## Statement

Let q>=4 and E>=2, and use the exact multiplicity recurrence and notation in [continuous-unit-circle-agent96.md](continuous-unit-circle-agent96.md), blob a479797483159635e2a0f49d429010ee0f88e8b6. In particular P_d(z)=z^d T_d(-z-z^(-1)), with T_d the characteristic continuant of the skew-Jacobi matrix M_d, a_j=(E-1)q^(j-1), b_j=(q^(j-1)-1)(1+Eq^(j-2)). Set
R(q)=1+2(1+sqrt(2q-1))/(q-1).

**Theorem 1.** All characteristic polynomials T_d, d>=2, have only real roots if and only if E>=R(q). Throughout this region every T_d with d>=3 is simple, including E=R(q); T_2 is simple except at equality. Moreover for d>=3 there is exactly one eigenvalue in every successive midpoint interval formed by (a_j+a_(j+1))/2, j=1,...,d-1, with endpoints a_1,a_d. This gives geometric-scale root brackets uniformly at every rank. The necessity is sharp already at d=2.

**Theorem 2.** All multiplicity polynomials P_d, d>=2, are PF-infinity (equivalently have only negative real roots) if and only if
E>=max(R(q), E_3(q)),
where E_3 is the unique rank-three unit-circle boundary from the preceding continuous theorem. This is an exact simultaneous classification on q>=4, including equality, not just a sufficient large-parameter region. There is a unique switching point q_c in (12.14051,12.14070). For 4<=q<q_c the active boundary is R; for q>q_c it is E_3. The switching parameter A_c=E_c-1 is the unique positive zero of
H(A)=A^9+6A^8+48A^7+176A^6+528A^5+800A^4+640A^3-512A^2-1024A-1024,
and 1.04573<A_c<1.04574, q_c=1+4(A_c+2)/A_c^2.

Neither theorem claims that a given individual rank d>=4 has no larger real-rootedness region than this simultaneous region. The half-plane 2<=q<4, including the observed accumulation of rank boundaries, remains outside Theorem 1.

## Proof of Theorem 1

Write A=E-1>0 and g=A(q-1)/2. The two-by-two discriminant is A^2(q-1)^2-4(q-1)(E+1), giving the necessary condition A^2(q-1)>=4(E+1), exactly E>=R(q). Assume it henceforth. We need alternating determinant signs at the midpoints lambda_j=A(q+1)q^(j-1)/2, 1<=j<d.

Fix j. All diagonal entries a_i-lambda_j on the first j vertices are negative and all remaining ones positive. Their separate block determinants have signs (-1)^j and +1 respectively: the continuant recurrence is the monomer-dimer sum with positive dimer weights and same-sign monomers within each block. Let L_j be the positive magnitude of the last pivot of the first block; let H_(j+1) be the positive first pivot of the last block (computed from its right endpoint). They obey positive continued-fraction recursions with signs removed. By splitting matchings at the edge j,j+1,
T_d(lambda_j)=det(left)det(right)*(1-b_(j+1)/(L_j H_(j+1))).
All pivots are at least their positive diagonal magnitudes. Thus it suffices to show L_j H_(j+1)>b_(j+1).

For j=1, put h=1: L_1=g, H_2>=g, strictly >g when d>=3 because there is a further positive edge. Since g^2>=(q-1)(E+1)=b_2, this proves strictness except d=2 at equality.

For j>=2 put h=q^(j-1), y=1/h<=1/q. Then
b_(j+1)/h^2=(q-y)(E+y),
b_j/h^2=(1-y)(E/q+y),
L_j/h=g+(b_j/h^2)/(L_(j-1)/h),
H_(j+1)/h>=g.
At j=2 the previous pivot is just A((q+1)/2-1/q) times h. For j>=3 its previous denominator pivot is at least lambda_j-a_(j-2)=h A((q+1)/2-1/q^2), and b_(j-1)/h^2=(1/q-y)(E/q^2+y)<=(E+1)/q^3 because y<=1/q^2. Consequently uniformly for j>=2,
L_(j-1)/h <= A((q+1)/2-1/q)+(E+1)/(A q^3((q+1)/2-1/q^2))
<= A((q+1)/2-1/q+1/(2q^3)).
The last inequality uses (E+1)/A^2<=(q-1)/4 and q-1<q+1-2/q^2. Therefore
g/(L_(j-1)/h) >= (q-1)/(q+1-2/q+1/q^3)>13/20=:k.
The final strict inequality follows after clearing the positive denominators: with x=q-4>=0 the numerator 20(q-1)q^3-13((q+1)q^3-2q^2+1)=7x^4+79x^3+302x^2+416x+83>0.

It remains to show
F(E):=g^2+k(1-y)(E/q+y)-(q-y)(E+y)>0.
First take the exact two-by-two boundary E=R(q), even if R(q)<2 (it is always >1). Then g^2=(q-1)(E+1) and
F(E)/(1-y)=q-(E+1)+kE/q-(1-k)y >= q-(E+1)+(k(E+1)-1)/q.
For q>=4 we have R(q)<69/20: at E=69/20 the rank-two inequality has strictly positive slack already at q=4, since 3*49^2-4*89*20=83>0; the defining positive root decreases in q. The last expression decreases in E, so it is > q-89/20+757/(400q). Multiplying by 400q and shifting q=4+x gives 400x^2+1420x+37>0.

For arbitrary E>=R(q) the derivative of F(E), with q,y fixed, is
A(q-1)^2/2+k(1-y)/q-(q-y)>0.
Indeed A(q-1)>=4(E+1)/A>4 at and above the boundary (also directly A(q-1) increases in E), so the first term exceeds 2(q-1), which exceeds q for q>=4. Thus F(E)>0 throughout the required region, including equality. The midpoint sign now follows for every j>=2, independently of the right tail length.

Finally T_d(a_1)>0 and T_d(a_d) has sign (-1)^d: this also follows from the one-sign block continuant sums (one diagonal zero, but positive terms covering that endpoint), or from the strict real-part Rayleigh bounds and conjugate pairs. Alternating signs across the d midpoint intervals force d distinct real roots, so there are no other roots. At d=2 equality the discriminant gives a double root, and strict inequality gives two distinct real roots. This completes Theorem 1.

## Proof of Theorem 2 and exact switching point

The finite Aissen-Schoenberg-Whitney characterization identifies PF-infinity for nonnegative finite sequences with all-real nonpositive polynomial roots. The coefficients of P_d are positive throughout their support and P_d has constant term one, so the roots must in fact be negative. By P_d=z^d T_d(-z-z^(-1)), this is equivalent to all characteristic roots being real and at least 2, multiplicities allowed.

If E<R(q), P_2 fails. If E<E_3(q), P_3 has a nonreal unit-circle pair and fails. Conversely, under both inequalities Theorem 1 gives all-real characteristic roots in every rank. For q>=4, the preceding continuous unit-circle theorem excludes characteristic roots <=2 in d=2,4,5 and all d>=6; at rank three it excludes roots below 2 exactly when E>=E_3(q). Equality at rank-three's smallest characteristic root gives the allowed double negative root -1. Thus the simultaneous PF-infinity region is exactly as claimed.

At E=R(q), set A=E-1 and substitute q=1+4(A+2)/A^2 into U_3=T_3(2). From the recurrence
U_3=(A^3+A-2)q^3+(3A-3A^2-2)(q^2+q)+5A-2.
Multiplication by A^6 gives H(A) in the statement. H(A)/A^3 is strictly increasing for A>0 (the negative part consists of negative inverse powers), tends to -infinity at zero and +infinity at infinity. Hence there is exactly one positive crossing. Exact homogeneous integer evaluation gives opposite signs at A=104573/100000 and 104574/100000, isolating q_c by monotonicity of q(A). In particular q_c>4 and <13. Below q_c, if R(q)<=3 then U_3(q,R(q))>0, giving R(q)>E_3(q) by strict E-monotonicity; if R(q)>3 this conclusion is immediate. Above q_c, R(q)<E_3(q) similarly whenever R(q)>=2, while for R(q)<2 it is immediate. Both boundaries agree at the switching point.

## Verification and further work

The proof is analytic and uses only the explicit recurrence, elementary positive pivot bounds and the previously established continuous unit-circle theorem. [Lean scalar certificate](../sims/UniformReal96.lean) checks six exact identities/signs including both shifted positive numerators, the homogenized switching polynomial and its rational bracket. Lean 4.36.0-rc2 PASS, standard axioms only; the general determinant and pivot proof is handwritten. This sharp simultaneous result extends A82's sufficient midpoint test, which required a stronger gap and did not give a continuous rank-uniform necessary condition. It does not establish individual-rank monotonicity for q<4, a remaining substantive frontier. No original P7.13 solution count change.
