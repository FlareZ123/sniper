# Six-zero-tail hook Schubert interlacing, all ranks and widths

Agent 36, 2026-12-02. Strengthens the [three-zero theorem](zero-tail-hook-agent36.md). Independent review and nonuniform external priority pending; no original-solution increment.

**Theorem.** For every integer a>=1, r>=1 and 0<=z<=6, the rook board (a,1^(r-1),0^z) has simple negative Z-roots at every prefix, strictly interlacing consecutive Z-polynomials and quotient Q interlacing. Both a and r are unrestricted. For r>=5 the same weighted polynomial statement holds for every real a>=1.

## 1. Unbounded-rank certificate for z=4,5,6

Use the frozen-prefix cut identity and the two-polynomial reduction (1)-(3) from the [three-zero theorem](zero-tail-hook-agent36.md). To scale the algebra efficiently, put G_j=(n-j)(X+4), L_0=L_1=1, L_j=prod_(i=1)^(j-1) G_i for j>=2. Write C_j=L_j B_j for the two backward coefficients. They satisfy

C_0=(1,0), C_1=(0,1),
C_j=(2n-2j+5)u C_(j-1)-(n-j+4)(L_(j-1)/L_(j-2)) C_(j-2).

For j=2 the denominator ratio is 1. With H_z=(n+3)(n+4) prod_(i=1)^z G_i, the coefficients E_z,F_z satisfy

E_z=G_z E_(z-1)-a H_z+(n+3)(n+4)R_z [a G_z (C_z)_1-(a-1)u(C_(z+1))_1],
F_z=G_z F_(z-1)-(a-1)H_z-(n+3)(n+4)R_z [a G_z(C_z)_2-(a-1)u(C_(z+1))_2]/u.

These are polynomial identities: the division by u in the second expression is exact by parity. The initial E_0,F_0 are the full-hook D,K. All E_z,F_z have even u parity and become polynomials in X=u^2. The normalized transition determinant is the same v=V/[(n+2)(n+3)(X+4)^z prod_(i=1)^z(n-i)] from the three-zero theorem. For z=4,5,6 it is exactly polynomial of degree z+1 in X.

For each z use n=N+n0, a=A+1, the interval transforms T_c(f)=(1+y)^deg_X(f) f(cy/(1+y)), and caps L=n^2/3 for E_z, M=n(n+1)/3 for F_z, (n-1)^2/3 for v. The following exact rational coefficient certificates hold:

| z | n0 | E coefficients | F coefficients | residual v coefficients | additional squares |
|---|---:|---:|---:|---:|---:|
| 4 | 14 | 152 | 147 | 225 | 11 |
| 5 | 18 | 206 | 200 | 304 | 16 |
| 6 | 25 | 268 | 261 | 390 | 26 |

The [standalone checker](../sims/six-zero-tail-hook-agent36.py) computes every coefficient in a sparse rational polynomial ring. E and F have nonnegative coefficients and strictly positive y-only coefficients including the endpoints. For v first subtract 3^(-z) N^(3z+2)(N^2-NA+A^2)y^z(1+y). For each remaining negative term c N^e A y^j (c<0), let B be the current positive coefficient of N^e A^2 y^j, subtract (B/2) N^e (A+c/B)^2 y^j, and continue in descending lexicographic monomial order. This exactly cancels the negative linear-A term. The checker verifies no other kind of negative term occurs and that all coefficients remaining after the squares are nonnegative, with all y-only coefficients positive. Thus the closed-interval strict signs follow for arbitrary n>=n0 and a>=1, not just sampled parameters.

The fourth-moment root bounds of the three-zero theorem apply unchanged. Also the squared-root sum increment B=n-1+r(r+1)/2+(a-1)r, r=n-z-1, exceeds the largest squared root of R_(n-1): the checker expands B(a=1)^2-[binom(n-1,2)^2-4 binom(n-1,4)] after n=N+n0 and checks every coefficient nonnegative with positive constant. The previous rank n-1 meets the preceding zero-tail sign threshold. Thus E positivity gives strict interlacing by R_(n-1), F positivity places the largest S_n root beyond the largest R_n root, and V positivity gives the alternating interior signs. The exterior-root-sum proof of the three-zero theorem completes strict consecutive S interlacing. This applies to every rank above the listed cutoffs.

## 2. Finite-rank gap, with the entire unbounded width cone

If r<=4 the earlier [four-row theorem](four-row-interlacing-agent36.md) covers every zero tail. For r>=5, the only missing pairs are

- z=4, n=10..13;
- z=5, n=11..17;
- z=6, n=12..24.

These are 24 rank/board pairs, not a finite width test. Fix one pair and set A=a-1>=0. Directly from the ground-cut identity, the two signed polynomials S_n,S_(n-1) for the frozen r-row board are affine in A:

S_j=P_j+A Q_j,
P_j=R_j+sum_(i=1)^r (R_j-R_i R_(j-i)),
Q_j=sum_(i=1)^r [R_j-R_i R_(j-i)-u R_(j-1)+u R_(i-1)R_(j-i)].

The i=1 summand in Q is R_j-uR_(j-1), as required by e_1^2=e_1. P_j is monic of degree j; Q_j has degree <=j-2 and both have parity j.

At A=0 exact signed polynomial remainder sequences in u certify strict consecutive interlacing: start with P_n,P_(n-1) and repeatedly take the negative remainder. Every degree drops by exactly one and every leading coefficient is positive. Reverse induction from the final positive constant establishes strict interlacing using the signs at the previous polynomial's roots.

For A>=0, write the even polynomial as U(X,A), the odd one as u W(X,A). The checker computes Res_X(U,W) exactly in Z[A] (up to order sign), normalizes its constant positive, and verifies all coefficients nonnegative. Every resultant has degree n-2 and is nonzero for every A>=0. Thus there are no common nonzero roots of the two consecutive signed polynomials. Also the even polynomial's constant has fixed nonzero sign for all A>=0, since its constant and A coefficient have the same weak sign and the former is strict. Hence zero cannot be a common root.

For r>=5 the full-hook and three-zero proofs use inequalities on all real a>=1, not just integral widths; their weighted cut identity is valid as a polynomial identity there. Induct on z. The preceding rank's polynomial therefore has simple real roots for all A>=0. Each ordered root varies continuously in A; since the new polynomial never vanishes at those roots, its signs there cannot change from A=0. Thus the exact alternating signs persist throughout the connected interval A>=0, implying the new monic polynomial has simple real roots and strict interlacing. This proves the 24 missing transitions for all real A>=0, completing the integer-width theorem including small r.

## 3. Replay and scope

Run python3 sims/six-zero-tail-hook-agent36.py (SymPy). Local exact run passed all 3 large-rank sign tables and root-sum inequalities and all 24 finite-rank parametric resultant tests, with no negative resultant coefficients and no Sturm fallbacks. The two kinds of certificates together are exhaustive over all ranks and widths for z<=6. Transfer from S to negative Z roots and quotient Q is identical to the three-zero theorem. The new proof does not cover z>=7 or double-hook padding; independent review and external priority remain open. No original-solution count increment.
