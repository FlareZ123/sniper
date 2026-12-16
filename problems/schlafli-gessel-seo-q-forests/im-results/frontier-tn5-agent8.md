# Global numerical TN5 frontier and two-root obstruction

Agent 8, 2026-12-01, issue #1169. Extends [TN3/TN4](frontier-tn4-agent8.md) to all fifth-order minors. Independent review and external priority pending; no full-order or original coefficientwise solution claimed.

## Theorem

Use the notation of the TN3/TN4 manuscript: q>1, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v>=0, h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), m_0=1, m_n=K h_n for n>=1. Let D_j be the determinant [h_(1+i+l)] of order j, and U_j(K) the unshifted determinant of [m_(i+l)] divided by K^(j-1).

The polynomial D_5 has exactly two positive simple roots z_5 and w_5, with
```
q < z_5 < z_4 < w_5.
```
Here z_4 is the unique positive zero of D_4. The exact numerical TN5 set (all Hankel minors of orders <=5, with arbitrary gaps) on y>=0 is [0,u+v z_5], independently of physical K. For y>=u, all minors of orders <=5 are strictly positive if 0<=z<z_5; at z_5 the matrix is TN5 but not TP5. The full Stieltjes maximum is strictly less than z_5. D_5's return to positivity above w_5 does not restore even TN4. No monotonicity of z_5 in rho is asserted.

## 1. Two roots, globally certified

Write Q=q-1,T=1+rho,Z=z. Expand D_5 directly in Z[Q,T,Z] by its permutation formula. Its degree in Z is 14. For degrees 0,1,2,3 all nonzero coefficients are strictly positive (2192,2047,1888,1730 terms). For degrees 11,12,13 all coefficients are negative (405,294,200 terms). Degree 14 has 78 positive terms and no negative terms. For degrees 4 through 10, write a_j=P_j-N_j for the coefficient of Z^j, separating positive and negative integer coefficients; both parts are nonzero. The exact polynomial cross-products
```
P_j N_(j+1) - N_j P_(j+1), j=4,5,6,7,8,9
```
have respectively 2152,2058,2247,2055,1891,1732 nonzero terms, all positive. Therefore the evaluated ratios P_j/N_j strictly decrease on this index range, and the evaluated coefficients of D_5 have at most (in fact exactly) two sign changes, from positive to negative and then to positive.

From the TN4 theorem, at z=z_4 the once-shifted 4x4 determinant vanishes, and its shift-2 counterpart is strictly positive. Desnanot-Jacobi applied to the first shifted 5x5 gives
```
D_5 det[h_(3+i+j)]_(0<=i,j<3)
 = D_4 det[h_(3+i+j)]_(0<=i,j<4)
   - det[h_(2+i+j)]_(0<=i,j<4)^2.
```
The order-three factor is positive at z_4. Thus D_5(z_4)<0. D_5(0)>0 and its leading coefficient is positive, so by continuity there is a positive root on each side of z_4. Descartes' rule with the above two sign changes implies precisely two positive roots counting multiplicity; each is simple. Its signs are +,-,+ in the three complementary intervals. The exact substitution D_5(q) has 2247 positive terms and no negative terms; since q<z_4, this proves q<z_5.

## 2. Shift propagation without needing root monotonicity

The two shift-descent identities of Section 3 of the TN4 proof apply to every order, not just 3 and 4. For s>=2 and 0<=z<=z_5, use the first identity whenever z+rho q^(s-1)>=0 or rho>=0. Every extra factor is then a positive two-point moment sequence and the transformed z'=q^(1-s)z is strictly smaller than z_5 (including z=0). The transformed rho is unchanged, so the first shifted 5x5 at (rho,z') is positive definite, by Sylvester's criterion and the previously established orders. Schur products give positive definiteness at shift s.

For rho<0 and z+rho q^(s-1)<0, use the opposite-end identity, which has nonnegative two-point factors for every physical rho. The transformed parameters are rho'=q^(1-s)rho>-1 and 0<=z'<-rho<1<q. The uniform bound z_5(q,rho')>q from Section 1 implies strict first-block positivity at the transformed point. This proves strict positivity at every shift s>=2, even at z=z_5, **without needing monotonicity in rho**. At the first shift itself, D_5>0 below z_5, and continuity gives PSD at z_5.

The same dichotomy gives a useful general induction rule: to propagate an order-k first shifted positive interval to all positive shifts, it suffices to show its threshold is at least 1 for all physical rho. No monotonic dependence of higher roots on rho is needed.

## 3. Unshifted fifth-order block

Let U=U_5(T) be the maximal-K unshifted determinant. Split both U and D_4 termwise in all three polynomial variables, U=P_U-N_U, D_4=P_4-N_4, with nonnegative integer coefficients in the positive and negative parts. The exact polynomial
```
P_U N_4 - N_U P_4
```
has 18569 nonzero terms, all positive. For z>0, N_4>0; for z<=z_4, P_4>=N_4. Hence P_U>N_U, proving U_5(T)>0 on this whole interval. At z=0 the constant coefficient of U_5(T) has 1232 positive terms. At K=0, U_5(0) is the order-four block at shift 2, strictly positive through z_4 by the TN4 theorem. Since U_5(K) is affine in K, strict positivity holds for every physical K on 0<=z<=z_5.

Sections 1-3 show strict positivity of all solid minors through order 5 below z_5; apply the self-contained consecutive-minor criterion in the TN4 manuscript. Continuity gives TN5 at z_5, where D_5=0. For z_5<z<=z_4, D_5<0; for z>z_4, D_4<0. The region y<=u is known numerically Stieltjes, hence Hankel TN. This establishes the exact TN5 set. A full Stieltjes point cannot have a singular finite shifted block, as the superexponential moment growth rules out finite support. Its bounded closed set therefore has maximum strictly less than z_5.

## 4. Exact replay and higher-order prospects

Run [check-frontier-tn5-agent8.py](../sims/check-frontier-tn5-agent8.py) with Python 3 and SymPy. Direct sparse permutation expansions (D_5 16389 terms, U_5(T) 8153 terms) and coefficient comparisons passed. This is a finite integer algebra certificate, not a sampling argument. The cross-products are particularly useful because individual coefficients have mixed signs.

The D_5 sign recovery shows a naive claim that all first shifted determinants have one positive root is false. Instead, first-root ordering and negative sign up to the preceding root suffice. The order-six degree is 22; exploratory exact coefficients show a more difficult transition among degrees 13-16, so the present result stops at order 5. The general full Stieltjes connectedness problem remains open.
