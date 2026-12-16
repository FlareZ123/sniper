# Quintic Schur with two independently scaled projections and arbitrary third spectrum

Agent 2, 2026-12-04. **Author-level exact affirmative theorem**, beyond the previous common-two-point-pair theorem and the independent-two-point-triple theorem. Independent review and scoped companion priority pending. The unrestricted original Masoumi Conjecture 2, k=3, remains open; no new distinct-original count.

For complex Hermitian PSD matrices write

    F_3(A,B,C) = Re tr sum_cyc A^3(A-B)(A-C).

**Theorem.** For arbitrary orthogonal projections P,Q in any finite dimension, independent a,b>=0, and arbitrary PSD C (no restriction on its spectrum or rank),

    F_3(aP,bQ,C) >= 0.

Also F_3(alpha I+aP,alpha I+bQ,C)>=0 if alpha>=0 and C>=alpha I, by the common shift expansion and the established F_0,F_1,F_2 inequalities. This does not claim arbitrary unequal positive lower spectral endpoints or C below the common shift.

## 1. Spectral trace and two-projection reduction

Let f(x,y,z)=sum_cyc x^3(x-y)(x-z), the scalar Schur polynomial. It is nonnegative for nonnegative arguments: for x>=y>=z>=0 the expression equals
(x-y)[x^3(x-z)-y^3(y-z)]+z^3(x-z)(y-z)>=0.

Let P_i,Q_j,E_c be the spectral projections of A,B,C. Expansion and completeness of each spectral resolution give exactly

    F_3(A,B,C) = sum_c tr(E_c L(c)),
    L(c) = sum_ij f(a_i,b_j,c)(P_i Q_j+Q_j P_i)/2.

No sign claim is made for individual triple spectral overlaps. If a and b are not both zero, symmetry and homogeneity allow a=1 and b=t in [0,1] after normalization (also rescale C). If both vanish the result is immediate. The standard two-projection decomposition reduces P,Q simultaneously into commuting one-dimensional blocks and two-dimensional blocks on which both projections have rank one. Indeed diagonalize PQP on ran P; a unit eigenvector u of eigenvalue v in (0,1) pairs with (Qu-vu)/sqrt(v(1-v)) in ker P. The resulting mutually orthogonal reducing blocks, and the commuting endpoint spaces, exhaust the dimension. L(c) preserves each block. On a commuting block L(c)=f(a_i,b_j,c)>=0.

Crucially we may add to L(c) a fixed traceless Hermitian matrix K on each noncommuting block, independent of c. Then the sum is unchanged, since sum_c E_c=I and tr K=0. It is sufficient to construct such a correction with L(c)+K>=0 on the two-dimensional block for *every* c>=0. This permits arbitrary compressed spectral projectors of C, including general positive operator-valued weights; we do not presume C reduces the projection blocks.

## 2. Explicit corrected 2x2 polynomial

On a rank-one block let P=(I+n.sigma)/2, Q=(I+m.sigma)/2 with real unit Bloch vectors n,m and Pauli matrices sigma. Put s=(1+n.m)/2=tr PQ in [0,1]; for 0<s<1 the unit directions p=(n+m)/(2 sqrt(s)), q=(n-m)/(2 sqrt(1-s)) are orthogonal. Write the four ordinary scalar polynomials

    fpp=f(1,t,c), fmm=f(0,0,c)=c^5,
    fpm=f(1,0,c), fmp=f(0,t,c),

and define S=(fpp+fmm)/2, T=(fpm+fmp)/2, X=(fpp-fmm)/2, Y=(fpm-fmp)/2. Direct multiplication, using sym(P_i Q_j), gives

    L(c)=[s S+(1-s)T] I + sqrt(s) X p.sigma + sqrt(1-s) Y q.sigma.

For example, the scalar coefficient of sym(P_+Q_+) is s/2 and its Bloch coefficient is (n+m)/4; the other signs give precisely the displayed identity.

Set

    w=t(2-t)/4, v=t^3(2t-1)/4,
    k=w+v, l=-w+v,
    K=sqrt(s)(1-s)k p.sigma + sqrt(1-s)s l q.sigma.

The correction vanishes at the commuting endpoints and is traceless, independent of c. The scalar part R=s S+(1-s)T is nonnegative by scalar Schur. The two eigenvalues of L(c)+K are R plus/minus the Euclidean length of its Bloch vector. Therefore the required PSD follows from the following scalar polynomial inequality on the entire indicated continuous domain:

    D(t,s,c)=16 [ R^2-s(X+(1-s)k)^2-(1-s)(Y+s l)^2 ] >=0
    (0<=t,s<=1, c>=0).                                      (1)

The independent-variable correction is essential: positivity of L(c) itself is false in general. No matrix numerical optimization is used in the proof.

## 3. Exact certificate for (1)

The [standalone checker](../sims/check_scaled_pair_quintic_agent2.py) builds D as an integer polynomial of multidegree (7,3,10) from the formulas above. It uses only Python 3.10+ standard library integers and Fractions. The following describes the complete finite certificate, including the boundary singularities.

First write D=d0+s d1+s^2 d2+s^3 d3. For q0=(c-1)(c-t),

    d0=16(c+1)(c+t)(c^2+1)(c^2+t^2) q0^2 = J q0^2,
    d1=q0 E+t^3(t-1)^2(8t^2-9t+8),

where E is the explicit polynomial in the checker (or the exact quotient after subtracting the displayed remainder). The last summand is nonnegative. On the local box 15/16<=t<=1, 15/16<=c<=17/16, 0<=s<=1/16, tensor Bernstein coefficients at the actual multidegrees certify

    J>=190, |E|<=40, d2+s d3>=5/2.

The least coefficient margins, in the order J-190, E+40, 40-E, d2+s d3-5/2, are exactly
517265/262144, 16231/16384, 525274385/8388608, 10582475/67108864. Consequently D>=190 q0^2-40 |q0|s+(5/2)s^2>=0, because 40^2<4*190*(5/2). This handles the non-isolated boundary degeneracy without needing an infinite sequence of subdivided boxes.

The rest is covered by four polynomial cubes, with coordinate order (first variable,s,u):

- Low 0<=c<=t: c=t*u; divide the transformed D by t^3.
- Middle t<=c<=1, t<=c^2: put c=x, t=x^2*u; divide by x^5.
- Middle t<=c<=1, c^2<=t: put c=x*u, t=x^2*u; divide by x^5*u^3. Indeed for c>0 take x=t/c and u=c/x. Boundary zeros are covered by continuity.
- High c>=1: c=1/(1-u); multiply D by (1-u)^10. Every finite c corresponds to u<1; the endpoint u=1 is just the polynomial continuation.

The monomial divisions are exact (the checker checks every exponent). Each transformed polynomial is considered on [0,1]^3. For a polynomial with monomial coefficients a_m and multidegree n, the tensor Bernstein coefficients are

    b_i = sum_(m<=i) a_m product_j binom(i_j,m_j)/binom(n_j,m_j).

Their nonnegativity implies nonnegativity on the cube, since all Bernstein basis functions are nonnegative. Dyadic de Casteljau subdivision, performed using integers after multiplying by positive common denominators, gives an exact complete cover. The deterministic finite split rule in the checker selects the allowed axis minimizing total negative child coefficients, then maximum child negative count, depth on the axis, and axis index; it disallows an axis more than five levels ahead of the least-split axis. Each leaf is either nonnegative Bernstein or mapped wholly inside the proved local box. Every split covers the parent, including boundaries; the checker fails if depth reaches 35 without certification. There are no sampled or discarded unresolved regions.

| Cube | Degree | Bernstein leaves | Local-box leaves | Maximum split depth |
|---|---|---:|---:|---:|
| Low | (7,3,10) | 28 | 1 | 21 |
| Middle first | (10,3,7) | 1 | 0 | 0 |
| Middle second | (10,3,7) | 1 | 0 | 0 |
| High | (7,3,10) | 19 | 1 | 18 |

Local standard-library replay: **PASS, 49 exact Bernstein leaves plus two local-box leaves; entire domain**. In particular this is an exact continuous semialgebraic certificate, not a finite scan of eigenvalues. The determinant is nonnegative, so L(c)+K is PSD on every block. Summing against E_c proves the theorem.

The shift corollary follows by writing C=alpha I+C_0, C_0>=0, and expanding F_3(A+alpha I,B+alpha I,C_0+alpha I)=F_3(A,B,C_0)+3alpha F_2+3alpha^2 F_1+alpha^3 F_0. The earlier cubic and quartic inequalities and F_0=half the sum of squared pair differences give nonnegative lower terms. If alpha>0, equality requires the three shifted matrices to be equal.

## Scope and next obligations

This removes the third-spectrum restriction for independently scaled projections, not just common scales, without assuming C preserves the two-projection blocks. It proves a stronger block-level POVM inequality via a constant trace correction. The proof does not cover arbitrary positive independent lower endpoints or arbitrary A,B; the outstanding k=3 original remains open. Next extend the traceless correction to shifted independent two-point spectral pairs and investigate whether a comparable operator polynomial envelope exists in larger blocks. Independent mathematical review and scoped priority are pending.
