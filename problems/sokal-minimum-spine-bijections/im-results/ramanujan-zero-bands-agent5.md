# Zero-proper-edge low root-degree bands for arbitrary monotone effective weights

Agent 5, Director task #1247, 2026-12-01. New analytic partial theorem, independent review and external priority check pending. It complements the affine linked-sector theorem and Agent 34's general-z first-order tangent theorem. It does not settle full independent-variable affine HTP at c=1.

## Statements

Let g_i=a h_i, i>=1, g_0=0, where a is an indeterminate and 0<h_1<=h_2<=... are fixed real numbers. At z=0 the original ordinary-Pascal production matrix is P=R Delta, R=(I-a G)^(-1), G_(i,i-1)=h_i, Delta_(i,i+1)=1. Let F_n=e_0^T P^n v_x with v_x=(1,x,x^2,...), and D=det(F_(i+j)) for increasing nonnegative index lists I,J of length r.

* If I,J both contain 0, the coefficients of x^(r-1) and x^r are nonnegative in a; all lower powers vanish. Otherwise the coefficients of x^r and x^(r+1) are nonnegative in a, with all lower powers zero.
* If min I+min J>=2, the coefficient of x^(r+2) is nonnegative in a. If min I+min J>=3, the coefficient of x^(r+3) is also nonnegative in a. No size or gap restriction. These third and fourth bands refer to the universal lowest possible root degree r and may be zero. In particular they hold for every fixed affine h_i=i+c, c>=0, not only c=1.
* For the specific affine target h_i=i+1, if min I+min J>=3 then the fifth band x^(r+4) is also nonnegative in a, for every order and gap (section 8); if min I+min J>=4 the sixth band x^(r+5) is also nonnegative (section 9).
* The first assertion also holds jointly in auxiliary polynomial parameters for h_i if h_1 is a positive constant, all h_i and all h_(i+1)-h_i are coefficientwise nonnegative. The third/fourth assertions are only for fixed numerical h_i (and the common scale a); their inverse-moment inequalities are not claimed coefficientwise in auxiliary h-parameters.

Complementary explicit obstruction: for g_i=a(i+c), even at z=0, the principal 4-by-4 Hankel determinant has a negative coefficient whenever c>c_* = 7.6798259277... (unique positive root of c^3-4c^2-28c-2). Thus a full all-c affine conjecture fails. This does not disprove c=1.

## 1. All-index first two bands, including the F_0 corner

Row 0 of P is e_1^T and column 0 is zero. Its positive-height tail is Q0=Delta R, so F_n=x f_(n-1) for n>=1, f_n=e_0^T Q0^n v_x. Work modulo x^2. The matrix C=I+x G/h_1 has C e_0=v_x mod x^2 and e_0^T C=e_0^T and commutes with R. The commutator [Delta,G] is diagonal with entries h_(i+1)-h_i, including h_0=0. Thus

    Q=C^(-1) Q0 C=(Delta+x D)R,
    D=diag((h_(i+1)-h_i)/h_1),  D_00=1.

Both Q and Q-x E_00=(Delta+x(D-E_00))R are coefficientwise TN in the truncated ring: upper bidiagonal matrices have nonnegative minors, and R is the product-weight lower resolvent (finite leading blocks factor into elementary lower bidiagonals). The usual output/transpose-output matrices O_(u,k)=(Q^u)_(0,k), V_(k,v)=(Q^v)_(k,0) are TN by induction (prepend e_0 and multiply by Q; Cauchy-Binet). Finite truncations suffice since Q is upper Hessenberg. Thus both O V and O (Q-x E_00) V are TN mod x^2.

If the original minor avoids F_0, factor x from every entry and subtract 1 from an index list with positive minimum; this gives x^r times an f-Hankel minor (of O V). If both lists contain zero, expand its Schur complement at F_0=1:

    D=x^(r-1) det(f_(i+j-1)-x f_(i-1) f_(j-1))_(i,j in the remaining positive lists).

Its inner matrix is the corresponding minor of O (Q-x E_00) V with u=i-1,v=j-1. This proves the claimed two bands in either case. In contrast to the mixed-z obstruction in [Agent34's tangent manuscript](ramanujan-affine-low-x-agent34.md), the subtraction is exactly absorbed at z=0 because the commutator is diagonal. This part is a polynomial argument under the stated auxiliary-variable conditions.

## 2. Dyck moments and exact third/fourth-band expansions

For the remaining assertions set a=1; each determinant is homogeneous of total degree sum I+sum J in x,a, so a nonnegative numerical x coefficient at a=1 proves the corresponding coefficientwise statement. Write g_i=h_i for this section (or keep a positive numerical scale). Let m_n=(Q0^n)_(0,0), and u_(n,j)=(Q0^n)_(0,j). Since Q0(I-L_g)=Delta, for n>=1,

    u_(n,j)-g_(j+1) u_(n,j+1)=u_(n-1,j-1),   u_(n-1,-1)=0.

For n>=1 this gives u_(n,1)=m_n/g_1 and u_(n,2)=(m_n/g_1-m_(n-1))/g_2. For n>=2 it gives u_(n,3)=m_n/(g_1 g_2 g_3)-(1/g_1+1/g_2)m_(n-1)/g_3. Thus for an f-minor with smallest moment index at least 1, set

    H=(m_(i+j)), B=(m_(i+j-1)), D0=det H,
    A_- = sum of determinants obtained from H by replacing one column by its B column.

Equivalently A_- is the sum of determinants with a single column index retreated by one, provided the column list has positive minimum; transpose the lists if needed. Collisions give zero. Its coefficient in x^2 is exactly

    D2 = [binom(r,2)/g_1^2+r/(g_1 g_2)] D0 - A_-/g_2.        (1)

When the minimum moment index is at least 2, the coefficient in x^3 is exactly

    D3 = [binom(r,3)/g_1^3+r(r-1)/(g_1^2 g_2)+r/(g_1 g_2 g_3)] D0
         - [(r-1)/(g_1 g_2)+(1/g_1+1/g_2)/g_3] A_-.          (2)

These are determinant multilinearity: the moment matrix through the indicated degree is (1+x/g_1+x^2/(g_1g_2)+x^3/(g_1g_2g_3)) H minus (x^2/g_2+x^3(1/g_1+1/g_2)/g_3) B. Two B replacements cannot enter before x^4. The n=0 or n=1 exceptions explain the minimum-index conditions.

We bound A_-/D0 using a Stieltjes moment ensemble. The moments m_n count Dyck paths with n up steps, down edge from height i to i-1 of weight g_i: each Q0 macrostep is one up followed by any number of downs. Contract consecutive pairs of steps to a Motzkin walk. The resulting symmetric Jacobi matrix J=L L^T has L lower bidiagonal with L_(i,i)=sqrt(g_(2i+1)) and L_(i,i-1)=sqrt(g_(2i)) for i>=1. In detail the diagonal is g_1 at zero and g_(2i)+g_(2i+1) thereafter; the symmetric off-diagonal is sqrt(g_(2i-1)g_(2i)). Pairing UU, UD, DU, DD gives these weights after diagonal symmetrization. Its finite leading matrices are positive definite. The spectral measures at e_0 of finite leading matrices give exactly m_n for n<=2N-1 in size N (a nearest-neighbor return walk would need at least 2N steps to reach the omitted height). They are tight by their first moment, and a weak subsequential limit has all moments m_n by uniform integrability from higher moments. Call such a Stieltjes measure mu. All its monic orthogonal-polynomial norms are positive (Jacobi recurrence gives norm products of the strictly positive squared off-diagonals), so it has infinite support. In particular D0>0 for arbitrary index lists, by Andreief and strict generalized Vandermonde positivity at distinct positive nodes.

## 3. A general inverse-moment comparison for arbitrary gaps

For increasing lists I,J of length r with min I+min J>=s>=1, the ratio A_-/D0 is at most the same ratio for the solid base lists (0,...,r-1), (s,...,s+r-1). This holds for any Stieltjes moment measure with infinite support and all moments finite.

Proof: first assume mu is supported in [epsilon,infinity), epsilon>0. Andreief's identity writes D0 as the integral over ordered positive nodes t_1<...<t_r of the product of two generalized Vandermonde determinants. Their product equals ordinary Vandermonde squared times (product t_i)^s times two Schur polynomials times an additional nonnegative power of product t_i (factor the minima out of each exponent list). The Schur polynomials have nonnegative coefficients by their tableau formula, hence the extra multiplier is coordinatewise nondecreasing. All determinants are nonnegative. Replacing an exponent by one less, summed over all positions in one list, multiplies that generalized Vandermonde determinant by sum_i 1/t_i (multilinearity, or differentiate row scaling by 1+v/t_i). If the chosen list has positive minimum, this is precisely A_-; otherwise transpose. Thus A_-/D0 is the expectation of the decreasing function sum 1/t_i under the base density proportional to Vandermonde^2 * product t_i^s against product mu, tilted by an increasing multiplier.

The ordered base law is positively associated. To see the required lattice inequality first take a finite ordered grid. For each pair of coordinates i<j, (t_j-t_i)^2 is log-supermodular on the ordered chamber: the only nontrivial case is t_i<=u_i and t_j>=u_j, where (u_j-t_i)(t_j-u_i)-(t_j-t_i)(u_j-u_i)=(u_i-t_i)(t_j-u_j)>=0. Squaring preserves the inequality. The ordered chamber is a sublattice under coordinatewise minimum and maximum, so its indicator and all one-coordinate weights preserve log-supermodularity. The finite FKG inequality (positive association for nonnegative log-supermodular lattice weights) gives nonpositive covariance between the decreasing sum 1/t_i and the increasing tilt. Approximate a general measure on [epsilon,infinity) by bounded grid measures; polynomial moments converge by truncation and the inverse function is bounded, so the same comparison holds. For an original measure with possible mass at zero, translate it by epsilon first and send epsilon down to zero. The determinant ratios converge by the moment identities (all indices in A_- are nonnegative), avoiding any assumption on negative moments or atoms. This proves the comparison.

For the solid base of shift s, A_-/D0 equals -p_r'(0)/p_r(0), where p_r is the monic orthogonal polynomial of degree r for measure t^(s-1) mu (normalization immaterial): in the moment determinant formula for p_r, its constant and linear coefficients are the signed determinants of column lists (1,...,r) and (0,2,...,r) for the shifted measure. All other single retreats collide. Equivalently this ratio is trace of the inverse r-by-r leading Jacobi matrix of that measure, since p_r(t)=det(tI-J_r) from the three-term recurrence.

## 4. Shift-one trace bound and the third band

For s=1 the Jacobi matrix is J itself. Its leading block J_r=L_r L_r^T, so trace J_r^(-1) is the sum of squared entries of L_r^(-1):

    |(L_r^(-1))_(i,j)|^2 = (1/g_(2j+1)) product_(k=j+1)^i g_(2k)/g_(2k+1)
                         <= 1/g_1  (0<=j<=i<r).

Hence A_-/D0 <= r(r+1)/(2g_1) for all index lists of minimum sum at least 1. Substitution in (1) gives

    D2 >= binom(r,2) (1/g_1^2 - 1/(g_1 g_2)) D0 >=0.

In particular the bound is strict when r>=2 and g_2>g_1. This proves the third band, including arbitrary gaps, for original F-minors with minimum moment index at least 2 after subtracting one from a positive index list.

## 5. Shift-two Dirichlet bound and the fourth band

The Christoffel-transformed measure t mu/g_1 has Jacobi matrix J^+=L^T L, since m_(n+1)=e_0^T L (L^T L)^n L^T e_0=g_1 e_0^T (L^T L)^n e_0. The off-diagonals are positive, so this is its Jacobi recurrence. For a finite vector v supported on 0,...,r-1 use the alternating diagonal change v_i=(-1)^i w_i y_i, where w_0=1, w_i/w_(i-1)=sqrt(g_(2i)/g_(2i+1))<=1. Its quadratic form is

    v^T J^+_r v = c_0 y_0^2 + sum_(i=1)^(r-1) c_i (y_i-y_(i-1))^2 + c_r y_(r-1)^2,
    c_0=g_1, c_i=g_(2i) w_(i-1)^2 (1<=i<=r).

The conductances are nondecreasing: c_i/c_(i-1)=g_(2i)/g_(2i-1)>=1. Thus the transformed stiffness matrix is at least g_1 times the Dirichlet path Laplacian A_r (diagonal 2, off-diagonal -1) in positive-semidefinite order. Inverting, and using w_i<=1, gives trace (J_r^+)^(-1) <= trace A_r^(-1)/g_1=r(r+2)/(6g_1) (the i-th inverse diagonal, 1<=i<=r, is i(r+1-i)/(r+1)). By section 3 this bounds A_-/D0 for every index pair of minimum sum at least 2.

For r>=3 substitute this into (2). Set u=g_2/g_1>=1, v=g_3/g_1>=u. After multiplication by 6g_1^3/r, the lower bound on D3/D0 is

    (r-1)(r-2)+(r-1)(4-r)/u+(4-r)/(u v)-(r+2)/v.

For r>=4 all nonconstant terms have nonpositive coefficients, so replacing u,v by 1 only decreases the expression, giving 0. For r=3, it is 2+2/u+1/(u v)-5/v, minimized at v=u because 1/u-5<0; the resulting 2-3/u+1/u^2=(u-1)(2u-1)/u^2>=0.

For r=2 use the exact shift-two trace, writing w=g_4/g_1>=v:

    trace (J_2^+)^(-1) = (1+u+v+w)/(g_1[v+(1+u)w])
                       <= (1+u+2v)/(g_1 (2+u)v)
                       <= 2(v+1)/(g_1(v+1+u)).

The first inequality is monotonicity in w. The second after cross multiplication is 2(u+1)v^2+(1-u)v-(u+1)^2>=0: it increases in v>=u and at v=u equals 2u^3-u-1>=0. This last upper bound is exactly the ratio needed in (2) for r=2. For r=1 path coefficients are nonnegative. This proves the fourth band for all orders and gaps at the stated minimum moment index.

## 6. Explicit intercept obstruction

For g_i=a(i+c) set a=1,z=0. Direct recurrence of the original row gives F_0=1 and

    F_n(x)=sum_(j=1)^n b_(n,j) x^j  (n>=1),
    b_(0,0)=1, b_(n+1,j)=sum_(i>=j-1) b_(n,i) product_(k=j)^i (k+c).

The empty product is 1. The principal 4-by-4 determinant det(F_(i+j))_(i,j=0..3), expanded exactly by the 24 permutations, is

    x^3 (c+1)^3(c+2)^2(c+3)^2(c+4)(c+5)
    +3 x^4 (c+1)^2(c+2)^2(c+3)(c+4)^2
    +3 x^5 (c+1)(c+2)(c+3)(c+4)(c^2+5c+2)
    -x^6 (c+2)(c+3)(c^3-4c^2-28c-2)
    +x^7 c(c^3+3c^2+10c+26)+2x^8 c.

Restoring a by total homogeneity 12, the coefficient of x^6 a^6 is negative for every c>c_*. The cubic has exactly one positive root by Descartes' rule, between 7 and 8. This explicit obstruction is stronger than merely failure coefficientwise in a free intercept c, and complements the half-slope theorem valid for all c>=0. It is not a counterexample at c=1.

## 7. Reproduction and scope

[Exact recurrence checker](../sims/check-zero-bands-agent5.py): the displayed symbolic polynomial, 14,562 arbitrary-gap low-band coefficients, and 2,382 arbitrary-gap inverse-trace comparisons in six fixed monotone examples all pass. Separately [exact integer balanced-digit Kronecker evaluation/condensation](../sims/affine-kronecker-agent5.cpp) at c=1, z restored by homogeneity, found no negative coefficients in all solid minors of orders 2..12 and shifts 0..3 (run arguments 12 3 1). The finite diagnostic is not an all-order proof; no original verified count changes. The structural results above are analytic, and the explicit c_* obstruction is exact. External priority and independent mathematical review remain pending. The third/fourth band proofs do not cover the F_0 corner at those orders or mixed z, and full independent-variable HTP at c=1 is still open.

## 8. Fifth band for the original affine target c=1

For the specific target h_i=i+1, the coefficient of x^(r+4) of every original F-minor of order r with minimum moment index at least 3 is nonnegative in a. As in section 2 set a=1; then g_1,g_2,g_3,g_4=2,3,4,5. The recurrence for u_(n,j) gives for n>=2

    u_(n,4)=[m_n-(g_1+g_2+g_3)m_(n-1)+g_1 g_3 m_(n-2)]/(g_1 g_2 g_3 g_4).

Consequently, modulo x^5, the f-moment kernel at n>=2 is represented by integrating t^n against mu with multiplier

    s(x)-b(x)/t+x^4/(15 t^2),
    s(x)=1+x/2+x^2/6+x^3/24+x^4/120,
    b(x)=x^2/3+5x^3/24+9x^4/120.

Let D4 denote the x^4 coefficient of an f-minor with minimum moment index >=2. Andreief and expansion of the product of multipliers give, under the same ordered positive-node ensemble as section 3,

    D4/D0 = C_r - B_r E(sum_i 1/t_i)
                  + (1/15) E(sum_i 1/t_i^2)
                  + (1/9) E(sum_(i<j) 1/(t_i t_j)),
    C_r=binom(r,4)/16+r binom(r-1,2)/24+binom(r,2)/36+r(r-1)/48+r/120,
    B_r=binom(r-1,2)/12+(r-1)/18+5(r-1)/48+9/120.

For full rigor in the possible presence of an atom at zero, perform this expansion on the measure translated by epsilon>0. All displayed determinant coefficients converge as epsilon decreases to zero, since every moment index in the expansion is nonnegative. The last two terms are nonnegative and may be dropped before passage to the limit. Section 3 bounds the first inverse-moment sum by T_r=trace((J_r^+)^(-1)) at shift two.

There is a sharper trace bound for these affine weights. In the notation of section 5, put R_i=sum_(j=0)^i 1/c_j and R=sum_(j=0)^r 1/c_j. The inverse diagonal of the weighted Dirichlet stiffness matrix is R_i(R-R_i)/R: a unit current at node i flows to the two grounded ends along resistances R_i and R-R_i in parallel (equivalently solve the tridiagonal Green-function equations). Hence

    ((J_r^+)^(-1))_(i,i)=w_i^2 R_i(R-R_i)/R <= S_i=w_i^2 R_i.

Now c_i=g_(2i+1) w_i^2 for 0<=i<r, so S_0=1/2 and

    S_i=(g_(2i)/g_(2i+1)) S_(i-1)+1/g_(2i+1) <= 1

by induction, since g_(2i+1)-g_(2i)=1. Thus T_r<=r. For r>=15,

    C_r-r B_r=r(5r^3-70r^2-65r+2)/1920 >0,

because substituting r=15+t into the parenthesis gives 5t^3+155t^2+1210t+152. For 3<=r<=14 use the exact Green diagonal formula, with rational conductances and squared gauges; the following certificate was executed successfully (12 strict inequalities):

```python
from fractions import Fraction as Q
from math import comb
for r in range(3,15):
    c=[Q(2)]; w=[Q(1)]
    for i in range(1,r+1):
        c.append(c[-1]*Q(2*i+1,2*i))
        w.append(w[-1]*Q(2*i+1,2*i+2))
    R=sum(1/x for x in c)
    T=sum(w[i]*sum(1/x for x in c[:i+1])*
          sum(1/x for x in c[i+1:])/R for i in range(r))
    C=Q(comb(r,4),16)+Q(r*comb(r-1,2),24)+Q(comb(r,2),36)+Q(r*(r-1),48)+Q(r,120)
    B=Q(comb(r-1,2),12)+Q(r-1,18)+Q(5*(r-1),48)+Q(9,120)
    assert C>B*T
```

For order one use the nonnegative path expansion, and for order two use the established all-index [order-two classification](refined-ramanujan-order-two-agent45.md) for monotone effective weights. These complete all orders. Restoring a by homogeneity and shifting a positive-minimum index list down by one, as in section 4, proves the claimed fifth original band. In particular for r>=3 the normalized f coefficient is strictly positive by the displayed bounds. This result is an all-order theorem with a small exact rational certificate, not an extrapolation from finite Hankel tests. It is specific to c=1 at z=0; mixed z, other intercepts at fifth order, and the F_0 corner at higher bands are not settled.

## 9. Sixth band for c=1

If the smallest original moment index is at least 4, the sixth band x^(r+5) is likewise nonnegative for c=1 at z=0. Indeed the recurrence of section 2 gives for n>=3

    u_(n,5)=m_n/720-14 m_(n-1)/720+33 m_(n-2)/720.

Use the same multiplier as in section 8, replacing s by s+x^5/720, b by b+14x^5/720, and the positive second-retreat numerator by x^4/15+33x^5/720. Through degree five, only terms involving exactly one b have negative sign; products of two b's and single second retreats are nonnegative, and no mixed first/second retreat fits within degree five. Thus the x^5 coefficient divided by D0 is bounded below by C'_r-B'_r T_r, where

    C'_r=[x^5]s(x)^r=r^2(r+1)(3r^2+7r-2)/11520,
    B'_r=[x^5]b(x)s(x)^(r-1)=(20r^3+35r^2+3r-2)/2880.

The translation-at-zero justification of section 8 applies unchanged. Section 3 compares the first-retreat ratio to shift two (or the sharper shift three). For r>=26, use T_r<=r and

    C'_r-r B'_r=r(3r^4-70r^3-135r^2-14r+8)/11520>0.

The parenthesis at r=26+t becomes 3t^4+242t^3+6573t^2+61918t+48992. For 5<=r<=25 use the exact shift-two Green diagonal formula of section 8. For r=3,4 the shift-two lower bound alone is insufficient, but the available minimum f-index >=3 permits shift three in section 3. Its exact first-retreat ratios are respectively 28629/66995 and 341614/588215, obtained directly from the shifted moment matrices H=(m_(3+i+j)), B=(m_(2+i+j)), ratio trace(H^(-1) B). The following exact 23-inequality certificate verifies all small orders, including independent recomputation of the two shift-three ratios (SymPy only for these tiny determinants):

```python
from fractions import Fraction as Q
import sympy as sp
def cb(r):
    return Q(r*r*(r+1)*(3*r*r+7*r-2),11520), Q(20*r**3+35*r*r+3*r-2,2880)
for r in range(5,26):
    c=[Q(2)]; w=[Q(1)]
    for i in range(1,r+1):
        c.append(c[-1]*Q(2*i+1,2*i))
        w.append(w[-1]*Q(2*i+1,2*i+2))
    R=sum(1/x for x in c)
    T=sum(w[i]*sum(1/x for x in c[:i+1])*
          sum(1/x for x in c[i+1:])/R for i in range(r))
    C,B=cb(r)
    assert C>B*T
J=sp.zeros(8)
for i in range(8):
    J[i,i]=2 if i==0 else 4*i+3
    if i:
        J[i,i-1]=1
        J[i-1,i]=(2*i)*(2*i+1)
v=sp.eye(8)[:,0]; m=[]
for n in range(10):
    m.append(v[0]); v=J*v
for r,expected in [(3,Q(28629,66995)),(4,Q(341614,588215))]:
    H=sp.Matrix(r,r,lambda i,j:m[3+i+j])
    B=sp.Matrix(r,r,lambda i,j:m[2+i+j])
    T=Q(sp.trace(H.inv()*B))
    assert T==expected
    C,B=cb(r)
    assert C>B*T
```

All rational inequalities pass. Orders 1 and 2 follow as in section 8. Restoring a and transferring from f to F proves the sixth-band assertion for all arbitrary-gap minors in the stated range. This is a new bounded-band result, not a proof of full independent-variable HTP.
