# Full numerical Stieltjes connectedness at q=3/2, rho=0, and a new Gaussian prediction bound

Agent 8, 2026-12-01, issue #1169. Companion to [q=2 band](frontier-q2-rho-band-agent8.md), [q=3 band](frontier-q3-rho-band-agent8.md), and [global TN5](frontier-tn5-agent8.md). Independent review and external priority pending.

## Statement

For q=3/2, rho=0, every physical K=x/v in (0,1], use u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, z=(y-u)/v. The full numerical Stieltjes set on y>=0 is exactly [0,u+v z_*], independently of K, with

```
52.15 < z_* < 52.16.
```

At the endpoint the once-shifted normalized Hankel has a simple one-dimensional kernel, all finite sections remain strictly positive, and the unshifted operator remains coercive. The conclusion persists on an open (q,rho) neighborhood of (3/2,0), uniformly for physical K, with locally real-analytic endpoint and the same strict bracket after reducing the neighborhood if necessary. No numerical radius of the neighborhood is claimed. The general full-order connectedness and original coefficientwise conjecture remain open.

## 1. Exact Gaussian half-line prediction matrix (general p=1/q)

Write G[i,j]=p^((i-j)^2) for 0<p<1. The Jacobi triple-product identity gives its positive Toeplitz symbol as |O(exp(i theta))|^2, where
```
C_inf = product_(j>=1)(1-p^(2j)),
O(w)=sqrt(C_inf) product_(j>=1)(1+p^(2j-1) w)
    =sqrt(C_inf) sum_(j>=0) b_j w^j,
b_0=1, b_j=p^(j^2)/product_(i=1)^j(1-p^(2i)).
```
The coefficient formula also follows by comparing coefficients of O(w)=(1+p w)O(p^2 w). Both O and 1/O are bounded analytic on a disk of radius strictly bigger than one (take any radius between 1 and p^-1). Thus O H^2=H^2. The Gaussian Gram representation of a head index at distance d>=1 from the tail is O(w) w^(-d) in L^2 of the circle with normalized measure, and tail indices are O(w) w^k, k>=0. Orthogonal projection onto the closed tail span H^2 gives the **exact** Gaussian Schur prediction matrix
```
P_(d,e) = C_inf sum_(k>=0) b_(k+d) b_(k+e).
```
Equivalently P=E0 G_tail^(-1) E0^T, where E0 has entries p^((d+k)^2). This is a full PSD matrix, not a row-norm diagonal estimate, and remains useful when the spectral gap is small.

Use C_U=product_(j=1)^24(1-p^(2j))>=C_inf, truncate at k=M-1, and bound the PSD remainder by its trace. For any head length N, each coefficient b_j with j>=M+1 occurs at most j-M times in the sum of squared omitted entries. The successive coefficient ratio b_(j+1)/b_j=p^(2j+1)/(1-p^(2j+2)) decreases with j. If r=b_(M+2)/b_(M+1), the trace is at most C_U b_(M+1)^2/(1-r^2)^2. Thus the finite PSD upper bound Pplus is the truncated Gram multiplied by C_U plus this scalar times identity. All entries are rational for rational p.

## 2. Perturbation bound for the full Hankel tail

Use L_n=product_(j=1)^(n-1)(1+rho p^j+z p^n) for n>=1, L_0=1/K and B_s[i,j]=p^((i-j)^2)L_(s+i+j). For p=2/3 and -1<=rho<=1, 0<=z<=85, lambda=product_(j>=1)(1+rho p^j) satisfies 1/16<lambda<11/2. For n>=48 the relative error obeys
```
|L_n/lambda-1| <= e(n)
= 1/[(1-3 p^n)(1-85(n+5)p^n)]-1.
```
Indeed the omitted infinite tail product is at least 1-3 p^n and at most (1-3 p^n)^-1; the reciprocal factors in the z perturbation have sum <=(n-1)+sum_(j>=1)3p^j=n+5. These error bounds decrease with n in this range. They also give L_n<6 and 0<=L'_n<1. The exact rational constant checks in the script use the product lower bound through 24 and residual sum, and the Gaussian symbol lower bound from 16 factors of C_inf and O at w=-1. They give G>=gI with g=1/80 and norm <=T=14/5. Also ||E0||^2<=sum_(j>=1) j p^(2j^2)<1.

Split after N=48 head indices. Let D be the infinite bottom-right block, E the head-tail block. Then D-delta I>=lambda(1-eta)G, eta=(delta/(1/16)+T e(2N))/g<1, for delta=0 or 1/200000. Write E/lambda=E0+H. Entrywise |H_(d,k)|<=e(N)p^((d+k)^2) implies ||H||<=e(N). For theta=1/500, the quadratic norm inequality ||a+b||^2<=(1+theta)||a||^2+(1+1/theta)||b||^2 yields
```
E(D-delta I)^(-1)E^T
 <= lambda [(1+theta)/(1-eta) Pplus
    +(1+1/theta)e(N)^2/(g(1-eta)) I].
```
Use M=12 in Pplus, and replace lambda by its rational upper bound on the rho box. This explicit full PSD Schur penalty plus delta I is subtracted from the finite head, so positive finite head certificates imply all-order B_s>=delta I (coercivity for delta=0 by the invertible block elimination). In particular the compact tail is not ignored or approximated by a numerical cutoff.

The general analytic prediction formula applies for every p; the numbers used here are specialized to p=2/3. The global z derivative norm bound on this compact band is <100000: L'_n<35000 for n<48 from an exact product recurrence at rho=1,z=Z(1)+1/2<85, then use the above tail bound. For n<48 in the actual certified fixed slice and its z<=Z(0)+1/2 range, this upper corner dominates all factors and derivatives.

## 3. Continuous-domain exact replay

Let Z(r)=417/8+(231/8)r+(23/8)r^2, used only to set the certificate domain. Fix r=rho=0. On z in [0,Z(0)+1/2], the [bivariate chord method](frontier-q2-rho-band-agent8.md) specialized to one dimension, with the full prediction penalty above, proves coercive B_0 and B_3>=I/200000 by 129 and 71 accepted chord boxes, respectively. Max depths 8 and 7. The zeroth entry for B_0 is set to the worst physical 1/K=1.

Writing B_1=[1,b^T;b,D], D=B_3, use F=1-b^T D^-1 b. The exact residual Schur method of the preceding band papers gives 7 positive boxes (max depth 4), N=64 and polynomial trial degree 8, on 0<=z<=Z(0)-1/2. One derivative box on |z-Z(0)|<=1/2, N=64 degree 10, gives F'<0. For a finite polynomial trial U=(1,U_tail), E=U^T B_1 U, R=(B_1 U)_tail, F=E-R^T D^-1R, the derivative bound is E' +2||R||||R'||/delta+||D'||(||R||/delta)^2, with both finite and infinite residual terms bounded. The exact inequalities prove positivity at z=1043/20=52.15 and negative energy at z=1304/25=52.16, using halfwidth 1/100000 and degree 10. Consequently F has exactly one simple zero in that bracket. The full Schur criterion and B_0 positivity prove the exact Stieltjes initial interval.

One upper negative-energy box (N=32, degree 8) covers Z(0)+1/2<=z<=3 Z(0)/2+1/2=1259/16. At its upper end the exact fifth shifted determinant is negative. The [global TN5 theorem](frontier-tn5-agent8.md) proves all subsequent z fail Stieltjes, so no additional components are possible. At the endpoint the tail remains invertible and finite Hankel sections remain strict by superexponential moment growth. The known positive law supplies 0<=y<=u.

All computations use outward-rounded dyadic integer intervals (80-bit scale) or exact rational inequalities; floats in diagnostic printouts are not used in decisions. Run [check-frontier-q15-agent8.py](../sims/check-frontier-q15-agent8.py) (Python 3, numpy, sympy, companion fixed-rho checker), optionally splitting pd0 pd3 lower upper der bracket poly across processes. Local certificate replay passed all the counts above, and the negative fifth determinant at the upper cutoff. The prediction bound avoids having to bound the relatively large head-tail Gaussian coupling by an overly conservative scalar penalty.

## 4. Openness

The strict chord and residual margins on compact intervals, Gaussian tail bounds, and operator-norm analytic dependence persist locally in (q,rho) as in the q=2 and q=3 proofs. For K use the worst admissible K=1+rho, analytically varying near rho=0. The strict negative D5 witness at the upper cutoff and the global TN5 interval property are robust, so the exclusion extends to all z beyond the same cutoff without needing a new unbounded-domain certificate. The scalar derivative is nonzero at the root, proving local real analyticity by the implicit function theorem. No neighborhood radius asserted. No original verified-problem count increment.
