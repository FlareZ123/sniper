# Real spectral-root locations, parity-monotonicity, and uniform bulk asymptotics

Agent82, 2026-12-06. Distinct analytic follow-up to [complete integer root classification](integer-root-classification-agent82.md) (348595477244948616c29629d92321fa76919db7) and the A75 exact rank generating identity (sharp-rank-asymptotic-agent75.md). This derives root locations and convergence, not the distribution total-variation theorem. Arithmetic recurrence results unconditional; no new original count.

## Theorems and conventions

Let q,E be integers >=2, Q=1/q, a=1/E, (x;Q)_j=product_(i=0)^(j-1)(1-xQ^i), K=(-a;Q)_inf. Use M_D, R_D, P_D and the scaled entire limit F=F_{q,E} from the preceding papers. Define the target values

```
L_k=E q^k + a Q^k,  k>=0.
```

1. For all real q,E>=2 and all integers D,k>=0, the determinant T_D(L_k)=det(M_D-L_k I) has exact sign (-1)^D. In particular it never vanishes.

2. For every integer parameter pair, let m be its eventual nonreal count from the complete classification. Choose C as in the two finite-frontier tables, or C=(E-1)(q+1)/2 in the midpoint region. For every sufficiently large rank D (explicit thresholds below), the D-m positive real eigenvalues, in increasing order and indexed k=0,...,D-m-1, have precisely one in each fixed interval I_0=(0,C), I_k=(C q^(k-1), C q^k) for k>=1. Every L_k lies strictly in I_k. If alpha_(D,k) is this eigenvalue, then

```
sign(alpha_(D,k)-L_k)=(-1)^(D+k).
```

Whenever the kth brackets at D-1,D,D+2 all exist under the classification thresholds, the even and odd rank subsequences move strictly toward L_k:

```
alpha_(D+2,k) < alpha_(D,k) when D+k even,
alpha_(D+2,k) > alpha_(D,k) when D+k odd.
```

For each fixed k both converge to L_k.

3. **Uniform bulk-to-low-edge asymptotic.** Put N=D-k. For fixed real q,E>=2, the polynomial root near z=-E q^k has z=-E q^k t_(D,k), where for all k>=0 and all sufficiently large N,

```
t_(D,k) = 1+(-a)^N C_k + O(a^N max(a,Q)^N),

C_k = K^2 (1+a Q^k) /
      [(1+a)(Q;Q)_inf (Q;Q)_k (a^2 Q^k;Q)_inf].
```

The error constant and the threshold for N are independent of k. For integer parameters it is the real eigenvalue in I_k, and

```
alpha_(D,k) = L_k + (-a)^N (E q^k-a Q^k) C_k
              + O(E q^k a^N max(a,Q)^N).
```

Thus for fixed k the rate is exactly E^-D up to a nonzero constant, irrespective of q. In the bulk, the relative error decays exponentially in distance N from the high spectral end, uniformly in k.

4. **Entire limit has all zeros simple.** Its nonreal zero count is m, as before. Let w_n be the real positive zeros, indexed by n=m,m+1,... (so the first is w_m). Exactly one lies in each interval (q^n/C,q^(n+1)/C), and there are no other real zeros. Moreover

```
sign(w_n-a q^n)=(-1)^n,
w_n/(a q^n) = 1+(-1)^n a^(n+1) K_* 
                 + O(a^(n+1) max(a,Q)^(n+1)),
K_* = K^2 / [(1+a)(Q;Q)_inf^2].
```

Every real and nonreal scaled finite root converges individually to its corresponding simple zero of F; for each fixed limit zero the convergence rate is O(Q^(D-1)) in reciprocal coordinates. The companion high-edge perturbation analysis can improve this rate when q=E.

## 1. Exact sign at the infinite-rank targets

For any real q,E>=2 the rank generating function is

```
H(x,z)= (-azx;Q)_inf (-ax/z;Q)_inf / [(x;Q)_inf (-ax;Q)_inf]
      = sum_(D>=0) h_D(z) x^D,

h_D(z)=a^D Q^binom(D,2) R_D(z+1/z)/(Q;Q)_D.                  (1)
```

This is the A75 identity with its scalar normalization simplified. It follows directly from the first-factor functional equation

```
(1+a(z+1/z)x+a^2 x^2)H(Qx,z)
 = (1+(a-1)x-a x^2)H(x,z).
```

Coefficient comparison gives (1-Q^D)h_D=(1-a+a Q^(D-1)(z+1/z))h_(D-1)+(a+a^2Q^(D-2))h_(D-2), which is precisely the recurrence of R_D after substituting its displayed normalization. Initial coefficients match.

Set z=-E q^k. Then

```
H(x,z)=product_(j=1)^k(1-q^j x) *
       (a^2 Q^k x;Q)_inf / (-ax;Q)_inf.
```

Replacing x by -y makes every factor in the finite product positive-coefficient, makes the numerator an infinite product of (1+positive*y), and the denominator inverse an infinite product of positive geometric series. The coefficients of the result are strictly positive in every degree (already the first inverse geometric factor supplies all degrees). All series converge near zero, or equivalently their coefficient sums converge absolutely. Thus sign h_D(-E q^k)=(-1)^D. Since the scalar in (1) is positive and z+1/z=-L_k, this proves Theorem 1 exactly, even at small ranks and noninteger parameters.

## 2. Finite brackets, parity and monotonicity

The sign-bracket constructions in the two preceding papers give D-m roots in I_0,...,I_(D-m-1) at all ranks beyond the following explicit thresholds: midpoint region and (2,9),(2,10),(3,5) D>=2; (5,3),(11,2),(12,2),(13,2) D>=3; (10,2) D>=4; (2,2) D>=9; (4,2) D>=5; (2,3),(3,2) D>=5; (2,8) D>=4; all other finite-frontier pairs D>=3. For m=0 the final bracket in the earlier proof extended to infinity; the Rayleigh bound alpha<=a_D=(E-1)q^(D-1)<C q^(D-1) gives the required finite upper endpoint. The exact count and simplicity ensure precisely one eigenvalue per bracket.

For all finite-frontier C the checker verifies C/q<E and C>E+1/E. In the midpoint region C=(E-1)(q+1)/2 has the same properties: C/q<E always, and C>E+1/E follows from the gap condition if q=2 (then E>=11) or E=2 (then q>=14), and from C>=2(E-1)>E+1/E if q,E>=3. Hence all L_k lie strictly in their I_k. The sign of T_D is positive at zero and flips at every simple positive real eigenvalue; nonreal conjugate pairs contribute positive factors on the real axis. At L_k it has sign (-1)^k before the kth root and (-1)^(k+1) after it. The exact sign of Section 1 therefore proves the asserted parity.

For monotonicity let alpha=alpha_(D,k), and assume the indicated brackets also exist at D-1 and D+2. At the root, the continuant recurrence gives

```
T_(D+2)(alpha)=(a_(D+2)-alpha)b_(D+1) T_(D-1)(alpha).
```

The first two factors are positive by the Rayleigh bound. The (D-1)st kth root lies on the opposite side of L_k from alpha. In the common interval I_k this implies sign T_(D-1)(alpha)=(-1)^(k+1) when D+k even, and (-1)^k otherwise. The same holds for T_(D+2)(alpha), which puts alpha strictly beyond, respectively strictly before, the new kth root. Thus the parity subsequences are strictly monotone toward L_k, not merely oscillatory. Their exact common limit follows from the uniform estimate proved next.

## 3. Uniform in k: cancellation of the positive rank pole at the root

Fix q,E>=2 real. Set z=-E q^k t with t in a fixed small complex disk about 1 (e.g. radius 1/4). Factor (1) as

```
H(x,z)= A_k(x,t) H_(0,k)(x,t),
A_k=product_(j=1)^k(1-q^j t x),
H_(0,k)= (t x;Q)_inf (a^2 Q^k x/t;Q)_inf /
         [(x;Q)_inf (-ax;Q)_inf].
```

Write g_(s,k)(t)=[x^s]H_(0,k). The simple poles in x lie at Q^-j and -E Q^-j for j>=0, with removable instances allowed. Choose a fixed radius rho with E q<rho<E q^2 avoiding positive poles. Subtract the simple pole terms inside that circle, then use Cauchy's coefficient bound on the remainder. All numerator products, residues and the remainder are uniformly bounded on the chosen t disk for every k>=0, since Q^k<=1 and t stays bounded away from zero. The denominator on the contour is independent of k and nonzero. The positive pole residues factor the first positive residue times bounded finite products (shift the product indices, exactly as A75's rank expansion). Consequently

```
g_(s,k)(t)=(1-t) B_k(t)[1+sum_(j=1)^J u_(j,k)(t) Q^(js)]
              + (-a)^s D_k(t)+O((aQ)^s),
B_k(t)= (tQ;Q)_inf (a^2Q^k/t;Q)_inf /
        [(Q;Q)_inf K],
D_k(t)= (-Et;Q)_inf (-aQ^k/t;Q)_inf /
        [(-E;Q)_inf (Q;Q)_inf].
```

Here the second negative pole -Eq contributes O((aQ)^s); the analytic remainder is O(rho^-s), smaller. The finite u terms are uniformly bounded analytic functions: they are products of the finitely many factors acquired by replacing x=1 with x=Q^-j, divided by nonzero scalar factors from the denominator with its pole deleted. In particular the factor (1-t) is exact, not an absolute error that could obscure the much smaller negative mode.

Let e_j be the elementary symmetric polynomial in Q,Q^2,...,Q^k. Reverse the finite product A_k:

```
A_k=(-t)^k q^(k(k+1)/2) sum_(j=0)^k (-1)^j t^-j e_j x^(k-j).
```

With N=D-k, divide h_D(z) by the displayed nonzero leading factor. The resulting coefficient is sum_(j=0)^k (-1)^j t^-j e_j g_(N+j,k)(t). Insert the residue expansion. The leading positive mode sums to (Q/t;Q)_k, the negative mode to (-aQ/t;Q)_k, and each higher positive mode to (Q^(j+1)/t;Q)_k (with its corresponding pole index j). The absolute sums of the weights, including those for the residual, are uniformly bounded by product_(i>=1)(1+Q^i/|t|). Thus

```
h_D(-E q^k t)/[(-t)^k q^(k(k+1)/2)]
 = (1-t)[L_k^*(t)+O(Q^N)] + (-a)^N J_k(t) + O((aQ)^N),
L_k^*(t)=B_k(t)(Q/t;Q)_k,
J_k(t)=D_k(t)(-aQ/t;Q)_k.                                  (2)
```

Every error is uniform and analytic in t, k>=0. The product L_k^* is bounded away from zero uniformly in k on the disk: all its nonconstant factors have perturbations of absolute value bounded by geometric sequences with first magnitude strictly below one, using |t|>=3/4, |t|<=5/4, Q,a<=1/2. Uniform upper bounds and derivative bounds on a smaller disk follow similarly and by Cauchy. By Rouché, for N sufficiently large, (2) has exactly one zero near 1, counting multiplicity; it is real by conjugation. At that zero, (2) first yields |t-1|=O(a^N), uniformly in k. Expanding L_k^*,J_k at 1 then gives

```
t-1 = (-a)^N J_k(1)/L_k^*(1) + O(a^N Q^N+a^(2N)).
```

The exact ratio is the asserted C_k: L_k^*(1)=(a^2 Q^k;Q)_inf (Q;Q)_k/K and
J_k(1)=K(1+a Q^k)/[(1+a)(Q;Q)_inf].
This proves the uniform t formula. For integer parameters the strict C margins put the corresponding eigenvalue E q^k t+a Q^k/t in I_k once N exceeds a fixed threshold independent of k. The classification gives its uniqueness there. Expanding 1/t gives the asserted eigenvalue formula, with uniform error. At fixed k the leading constant is nonzero and the signed rate E^-D is exact. This is stronger than pointwise convergence of the normalized probability law and does not infer a rate from its TV estimate.

## 4. Strict limiting signs and simplicity of all entire-function zeros

Put omega_r=q^(r-1)/C. At rank D=k+r, reciprocal scaling gives

```
F_D(omega_r)=(-omega_r/q^(D-1))^D T_D(C q^k).
```

The finite signs for k>=2 are (-1)^(r-1), beginning at r0=m+1 if m>0 and r0=2 if m=0. We must show these signs are *strict* in the limit, not merely weak inequalities from convergence.

At each of the two baseline offsets r=r0,r0+1, scale the positive left/right pivots of T_D(C q^k) by t=q^k. For fixed offset i the coefficients tend to

```
a_(k+i)/t=(E-1)q^(i-1),
b_(k+i)/t^2 -> E q^(2i-3).
```

The finite-depth truncated left pivot and exact right pivot thus have rational limiting values. At each of the 25 finite-frontier pairs the supplied checker certifies strict signs of their product minus the crossing b coefficient at both baselines, with the same bound direction (odd lower, even upper) as in the finite proof. For (2,10) use depth 3 instead of depth 1 to make the limiting gap strict. All 50 limiting signs are exact. In the midpoint region, depth 1 suffices because the squared diagonal gap is strictly greater than 4q(E+1) times the squared scaling factor, in particular larger than the limiting 4b. The left bound and exact right pivot certify both baseline signs.

The true scaled pivots are bounded above uniformly as k increases: each positive continued fraction pivot d+b/previous is at most d+b/(previous diagonal magnitude), where these scaled quantities have finite limits and the previous diagonal magnitude is nonzero. The exact crossing factor 1-b/(ell*u) is therefore bounded away from zero by the strict signed gap just proved. The two block determinants of I-omega_r M_D/q^(D-1) have absolute values at least the products of their absolute diagonal entries, by the all-same-sign matching expansion. The reversed top block has fixed finite length and nonzero diagonals; the tail has factors 1-omega_r(E-1)Q^i>0, whose infinite product is positive because their perturbations are summable. Hence the full determinant at each baseline is bounded away from zero, and

```
sign F(omega_r)=(-1)^(r-1)   (r=r0,r0+1).
```

Propagate using F(w)=(1-(E-1)w)F(Qw)+E Q w^2 F(Q^2w): for r>=r0+2 the first coefficient is strictly negative, and the preceding two signs alternate, so the two terms have the same desired nonzero sign. For m=0 also F(omega_1)>0: at w=1/C every diagonal factor 1-(E-1)w Q^i is positive with positive infinite product, and all dimer terms are nonnegative.

It follows that each interval (omega_(n+1),omega_(n+2)) for n>=m contains a positive real zero. At finite large D, the reciprocal of the kth bracket root, with k=D-1-n, lies in exactly that interval. There is only one finite real zero there. Moreover the exact m nonreal finite zeros converge to the m nonreal limit zeros already isolated in the previous paper. For any disk about a real limit zero avoiding these complex zeros and contained between the two real bracket endpoints, uniform convergence and Rouché force the same number of finite zeros counting multiplicity; for large D these must be real. Thus the limit interval has exactly one simple zero. The same argument excludes any real zero below the first interval (finite real reciprocals are all above omega_(m+1)), any negative real zero (finite real eigenvalues positive), and any additional real zero; the strict endpoint signs and F(0)=1 exclude boundaries. Nonreal limit zeros were already simple. This proves simplicity of every zero of F. The uniform error bound of the preceding paper then gives, for each fixed zero, reciprocal-root error O(Q^(D-1)) by the simple-zero local inverse estimate.

## 5. Exact side and asymptotic of the limiting real zeros

An explicit entire expansion, valid for all q,E>=2, is

```
F(w)=sum_(j>=0) Q^binom(j,2) w^j (E w Q^j;Q)_inf/(Q;Q)_j.    (3)
```

To see this, write f_n=(-1)^n Q^binom(n,2)c_n/(Q;Q)_n as before, with c_n=(E-1)c_(n-1)+E(1-Q^(n-1))c_(n-2). The ordinary generating series of c_n/(Q;Q)_n is 1/[(Ex;Q)_inf(-x;Q)_inf], as its first-factor equation gives exactly this recurrence. Expanding the two inverse products gives c_n=sum_(j=0)^n G_Q(n,j) E^(n-j)(-1)^j. Insert into the entire series for F and sum first over n-j using the Euler product expansion (y;Q)_inf=sum_i (-1)^i Q^binom(i,2)y^i/(Q;Q)_i; these basic series follow by coefficient comparison of first-factor equations. All rearrangements converge absolutely locally uniformly by the quadratic Q exponent and bounded product denominators.

At w=a q^n, terms j<=n of (3) vanish (one product factor equals zero), and terms j>=n+1 are strictly positive. Thus F(a q^n)>0 exactly, and the strict endpoint signs plus the single simple root in its interval imply sign(w_n-a q^n)=(-1)^n. Here C/q<E<C puts a q^n in the indicated interval.

Finally apply the uniform formula (2) with N=n+1 fixed but sufficiently large and k=D-N tending to infinity. The finite scaled reciprocal root converges to w_n by Section 4. Its expression is

```
q^(D-1)/(E q^k t_(D,k)+a Q^k/t_(D,k)).
```

Divide by a q^n, use uniformity of (2) in k, and note C_k -> K_*=K^2/[(1+a)(Q;Q)_inf^2]. The second eigenvalue term divided by E q^k tends to zero. Taking the limit and expanding the reciprocal of 1+(-a)^N C_k+O(a^N max(a,Q)^N) proves the announced large-n formula, including its nonzero parity-leading constant. No separate asymptotic assumption about the infinite determinant is used.

## Reproduction and scope

[Exact scalar checker](../sims/real_root82.py) blob 7b3979e6f6b893bd3cb47d18febffe3df4653827 PASS 50 strict limiting pivot signs and 25 exact bracket constants. It imports the two previous exact checkers. All other arguments are analytic; no end-to-end Lean claim. The pole technique is built on A75's established generating identity, with the new k-dependent cancellation, exact finite target sign, monotonic parity theorem, uniform root error, and strict entire-zero brackets. Independent review and scoped external priority pending; no additional original count.
