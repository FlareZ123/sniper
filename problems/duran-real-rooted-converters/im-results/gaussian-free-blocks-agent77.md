# Gaussian-free Appell real-rooted converters: heterogeneous factor-block theorem and necessary conditions
Agent 77, 2026-12-14. Author-level complete positive theorem and necessary conditions. Same source: Durán 2026, Definition 1.1 and request for more converters. See [first-order classification](first-order-classification-agent77.md). This is not a classification of all degree-raising operators.

## Statements
Let q be any real formal power series, F(z)=exp(integral_0^z q(t)dt) as a formal series with F(0)=1, and T=x+q(D) acting locally finitely on R[x]. Write P_N=F(D)x^N.

1. If T is a converter then F is an entire Laguerre–Pólya function with a representation
       F(z)=exp(bz-sigma*z²/2) product_j (1+alpha_j z) exp(-alpha_j z),
   b,alpha_j real, sigma>=0, sum alpha_j²<infinity. If sigma>0 the condition is sufficient.
2. **Heterogeneous block criterion, even for sigma=0:** For every sufficiently large integer N suppose we can select M_N>=2N factors of one sign in the canonical list, each with absolute alpha at least a_N>0, where N M_N a_N² -> infinity. Then T is a converter. The selection, M_N, and sign may depend on N. For every fixed input, all sufficiently late iterates in fact have simple real roots.
3. **Explicit Gaussian-free examples:** for every 1/2<s<1, put
       F_s(z)=product_(j>=1)(1-z²/j^(2s)),
       T_s=x-2 sum_(k>=0) zeta(2s(k+1)) D^(2k+1).
   Then T_s is a converter, and the canonical Gaussian parameter of F_s is zero. Another order-one infinite-type example is obtained from opposite-sign pairs alpha_j=log(j+1)/j and -alpha_j. These are not finite-order Hermite operators or finite-factor Gaussian compositions.
4. **Necessary nonconcentration:** For a converter, for every fixed R>0,
       sup_(u real) # {roots r of P_N : |r-u|<=R}/N -> 0,
   with multiplicities. In particular NO symbol F of finite exponential type gives a converter, including arbitrary Gaussian-free finite exponential type LP symbols (not just finite products).

These provide both new positive and negative families; full Gaussian-free classification remains open.

## 1. Formal conjugation and necessity of the LP class
On polynomials [D^k,x]=k D^(k-1) implies
    F(D)x F(D)^(-1)=x+q(D).
Every series here is locally finite on polynomial inputs and F(D) is invertible because f_0=1. Thus the original converter condition is equivalent to: for every nonzero real polynomial p, F(D)(x^n p) is real-rooted for all sufficiently large n. This equivalence uses the bijective change of input F(D)p. Degree raising is automatic.

In particular P_N is monic real-rooted for all sufficiently large N. Define reversed, scaled polynomials
    J_N(z)=sum_(k=0)^N (N)_k f_k z^k/N^k,
where (N)_k is falling factorial and f_k=[z^k]F. Factor J_N=product_i(1+u_(N,i) z) with real u, allowing zero factors. Then sum u=[z]J_N and sum u²=([z]J_N)²-2[z²]J_N. Both sums are bounded because the coefficients tend to f_1,f_2. The elementary inequality
    |(1+w) exp(-w)|²=(1+2 Re w+|w|²) exp(-2 Re w) <=exp(|w|²)
implies uniform bounds exp(C|z|+C'|z|²) for J_N on every compact disk. Each coefficient tends to the corresponding formal f_k. Cauchy estimates on a disk of radius 2R uniformly bound the coefficient tails on radius R, proving the series F is entire and J_N -> F locally uniformly.

For completeness, derive the canonical representation directly. Arrange each list of u_N in nonincreasing absolute value, pad with zero, and choose a diagonal subsequence converging coordinatewise to alpha_j. If sum u_N²<=C then |u_(N,j)|<=sqrt(C/j), so sum alpha_j²<=S:=lim sum u_N²=f_1²-2f_2. Set b=f_1. For a fixed disk and J large, every j>J has |u_(N,j) z|<=1/2. Expand log(1+u z)-u z=-u²z²/2+O(|u z|³). The aggregate remainder on the tail is uniformly O_R(C^(3/2)/sqrt J). Taking the subsequence limit with J fixed, then J -> infinity, yields the asserted representation with sigma=S-sum alpha²>=0. Zero factors are immaterial. This also establishes the entire product convergence. The Gaussian parameter is uniquely fixed by the zeros (multiplicities) and f_1,f_2.

Each factor 1+alpha D preserves real-rootedness by the logarithmic-derivative proof in the preceding manuscript; real translation exp(cD) does also. The Gaussian exp(-sigma D²/2) is a coefficientwise limit of products (1-sigma D²/(2k))^k, which each preserve reality. Infinite canonical products preserve reality because, for any fixed polynomial, the truncated differential-operator action converges coefficientwise, the leading coefficient is unchanged, and the fixed-degree real-rooted class is closed. If sigma>0, split off the Gaussian, which converts x^n p eventually by the Hermite proof; all the remaining factors preserve real-rootedness. This proves part 1.

## 2. Finite positive block: exact critical curvature bound
Let M>=2N, M>=32, and beta_1,...,beta_M>=a>0. Define
    P(x)=product_(j=1)^M(1-beta_j D) x^N,
and P_j by deleting the j-th factor. Both are monic degree N with simple real roots: from a polynomial with real roots, the map 1-beta D decreases each old root multiplicity by one and supplies one simple root in each gap between consecutive distinct old roots and one simple root to their right. This follows from the strictly decreasing logarithmic derivative. After N-1 nonzero factors all roots are simple; with M-1>=N-1 it applies to both P and P_j. In addition every factor here shifts each ordered root to the right (possibly retaining the roots of decreased multiplicity); starting at zero all roots are nonnegative.

Write r_1<...<r_N for the roots of P. Since P=(1-beta_j D)P_j, the roots t_1<...<t_N of P_j strictly interlace in the order t_1<r_1<t_2<r_2<...<t_N<r_N. Hence
    P_j(x)/P(x)=1+sum_i w_ji/(x-r_i),   w_ji=P_j(r_i)/P'(r_i)>0.
(The numerator and derivative signs at r_i are both (-1)^(N-i).)
Dependence of each ordered root on positive parameters is differentiable since it is simple. Differentiating P(r_i)=0 with respect to beta_j and using partial_beta_j P=-P_j' gives
    dr_i/d beta_j=P_j'(r_i)/P'(r_i)=w_ji/beta_j>0.
Scaling all beta by a positive common factor scales all r_i by that factor (expand coefficients, or rescale x in the differential operator). Euler's identity thus gives
    sum_j w_ji=r_i.
This proves in particular monotonicity of each root in every beta_j.

The coefficient polynomial P is homogeneous of total degree N in (x,beta_1,...,beta_M): its x^(N-k) coefficient is (-1)^k (N)_k e_k(beta). Therefore
    x P'(x)-sum_j beta_j P_j'(x)=N P(x).
At any critical point x of P (necessarily not a root), divide by P(x) and use (P_j/P)'=P_j'/P there. The exact mass identity is
    N=sum_i [sum_j beta_j w_ji]/(x-r_i)^2
      >= a sum_i r_i/(x-r_i)^2.
This is the key uniform heterogeneous-factor inequality; it does not approximate the product by a Gaussian.

### Lower bound on the smallest root
Monotonicity compares P with (1-aD)^M x^N. Scaling reduces the latter to a=1. With nu=M-N, introduce the monic polynomials
    L_n(x)=sum_(k=0)^n (-1)^k (n)_k binom(n+nu,k) x^(n-k).
Then (1-D)^M x^N=L_N. They satisfy
    L_(n+1)=(x-(2n+nu+1)) L_n-n(n+nu)L_(n-1),
with L_0=1, L_1=x-(nu+1). Here is a coefficient check: for coefficient index k of L_(n+1), divide the unsigned coefficients of L_n at k, L_n at k-1, and n(n+nu)L_(n-1) at k-2 by d=(n+1)_k binom(n+nu+1,k). The ratios are respectively
    (n+1-k)(n+nu+1-k)/C, k/C, k(k-1)/C,
where C=(n+1)(n+nu+1); use zero out-of-range coefficients. The numerator of their required combination is
    (n+1-k)(n+nu+1-k)+(2n+nu+1)k-k(k-1)=C.
Thus L_N is the characteristic polynomial of a symmetric tridiagonal matrix with diagonal 2i+nu+1 (0<=i<N) and adjacent off-diagonal sqrt((i+1)(i+nu+1)). Every eigenvalue is at least the minimum diagonal minus row sum of absolute off-diagonals: choose an eigenvector coordinate of largest modulus and apply the eigenvalue equation. Including a possible missing endpoint off-diagonal only weakens the lower bound. Since the off-diagonal entries increase with i, the row bound is at least
    2i+nu+1-2sqrt((i+1)(i+nu+1))
    = (sqrt(i+nu+1)-sqrt(i+1))²-1.
The difference is nu/(sqrt(i+nu+1)+sqrt(i+1)) >=(M/2)/(2sqrt M)=sqrt M/4, using nu>=M/2 and i+1<=N. For M>=32 the row bound is >=M/16-1>=M/32. Rescaling and monotonicity give r_1>=a M/32 for the heterogeneous block.

### Curvature
Combining with the exact critical mass identity, at every zero x of P':
    S(x):=sum_i 1/(x-r_i)^2 <=32 N/(a² M).
Let u_i=1/(x-r_i). Then sum u_i=0. For ell>=2, |sum u_i^ell|<=S^(ell/2), using max|u_i|<=sqrt S. Newton's elementary symmetric identity k e_k=sum_(ell=1)^k (-1)^(ell-1)e_(k-ell) sum_i u_i^ell, with e_0=1,e_1=0, gives by induction |e_k|<=S^(k/2) (there are k-1 terms of that magnitude after the vanishing ell=1 term). The exact derivative ratio P^(k)(x)/P(x)=k! e_k(u) therefore satisfies
    |P^(k)(x)/P(x)|<=k! [32 N/(a² M)]^(k/2).
All constants independent of the heterogeneous parameters, root index and degree except as displayed.

## 3. Apply the block to every input
Fix a monic polynomial p(x)=sum_(j=0)^m c_(m-j)x^(m-j), c_m=1 (nonmonic just scales). Set N=n+m and select the prescribed block with M=M_N and a=a_N. If its factors have the other sign, reflect x; the same absolute derivative bound holds. Let G_N(D) be the block product and P_N^block=G_N(D)x^N. Since differential factors commute with D,
    G_N(D)(x^n p)=sum_(j=0)^m c_(m-j) (P_N^block)^(j)/(N)_j.
At every critical point of P_N^block the ratio to P_N^block differs from 1 by at most
    sum_(j=1)^m |c_(m-j)| j! (sqrt(32N/(a² M))/(N-j+1))^j.
For fixed m this tends to 0 uniformly, since N M a² -> infinity. Thus the signs at all N-1 critical points agree with those of P_N^block; together with monicity and the two infinite ends they alternate, giving N distinct real roots. The remaining canonical factors, their exponential compensations, translation and optional Gaussian all preserve reality. They also preserve simplicity for any fixed degree if the remaining factors are infinite: each nonzero linear derivative factor preserves the minimum gap of a simple real-rooted polynomial. Here is the elementary gap argument. Suppose p has minimum gap d>0, and q=(1-beta D)p, beta>0. Its roots interlace as above. If adjacent q roots s,t had t-s<=d, then comparing reciprocals at t to those at s with the pole index shifted by one gives (same-sign denominators)
    1/(t-r_(j+1)) >= 1/(s-r_j), j=1,...,N-1,
and the additional positive term 1/(t-r_1) exceeds the omitted negative term 1/(s-r_N). This contradicts equality of the two logarithmic derivatives. For beta<0 reflect. Thus gap does not decrease, translation preserves it, and finite-product coefficient limits including Gaussian keep it positive. This proves part 2 including simplicity.

Part 3 follows by selecting M=2N and factors beta_j=j^(-s), j=1,...,2N. Then a=(2N)^(-s) and N M a²=2^(1-2s)N^(2-2s)->infinity. Absolute convergence of the canonical pair product holds because 2s>1. Its log derivative has coefficients -2 sum_j j^(-2s(k+1)) on z^(2k+1), giving the displayed explicit operator. Pairing alpha_j=±log(j+1)/j similarly has sum alpha² finite and N M a² growing as a constant times log²N (these magnitudes decrease for j>=1 since log(1+x)>x/(1+x)). It is Gaussian-free by the displayed canonical representation. The zero count of F_s is of order R^(1/s), so its order exceeds one; the logarithmic-over-j example has zero count O(R log R) and order one of infinite type (also follows from the canonical product growth bound using the square-summable tail). No priority claim is made for those growth-order labels.

## 4. Necessary nonconcentration and the entire finite-exponential-type obstruction
Suppose T is a converter. By section 1 the P_N are real-rooted eventually. Assume a subsequence of N and real centers c_N contains at least epsilon N roots in [c_N-R,c_N+R] for some fixed epsilon,R>0. On the upper half-plane H define
    G_N(z)=P_N'(c_N+z)/(N P_N(c_N+z))
          =(1/N)sum_i 1/(c_N+z-r_i).
These analytic functions have |G_N(z)|<=1/Im z. By the elementary compact-normal-family theorem (Cauchy estimates and diagonal Arzela–Ascoli on compact subsets), pass to a subsequence converging locally uniformly to G. At i, Im G_N(i)<=-epsilon/(1+R²), so Im G(i)<0. Also |G(iy)|<=1/y for all y>0, so G is nonconstant.

For each fixed j, the ratio
    P_N^(j)(c_N+z)/[(N)_j P_N(c_N+z)]
is the average of ordered products of j distinct root reciprocals. The corresponding unrestricted-tuple average is G_N(z)^j. On Im z>=eta>0 their difference is at most 2 eta^(-j) times the fraction of tuples with a repeated index, which is <=j(j-1)/(2N). Consequently the derivative ratio converges locally uniformly to G(z)^j.

Let w=G(i), nonzero and nonreal. Choose fixed real b,c by
    1+b t+c t²=(1-t/w)(1-t/conj(w)).
Then q(x)=x²+b x+c is monic. For the input x^(N-2)q, the output of F(D), divided by P_N(c_N+z) after evaluating at c_N+z, converges locally uniformly to 1+bG(z)+cG(z)². This analytic limit vanishes at i but is not identically zero because G is nonconstant. By the isolated-zero property and Rouche on a sufficiently small disk centered at i lying in H, the output has a nonreal root for all sufficiently large N in the subsequence. The fixed source input F(D)q is nonzero and these outputs are its T^(N-2) iterates. This contradicts eventual reality, proving the necessary nonconcentration.

Finally, if F is of finite exponential type, there are C,B>0 such that |f_k|<=C B^k/k! for all k: from |F(z)|<=C exp(tau |z|), use Cauchy's estimate at radius k/tau and k!<=k^k (enlarge tau and C to include k=0). Hence
    |P_N(i)|<=C sum_k binom(N,k)B^k=C(1+B)^N.
If P_N were real-rooted, monicity implies
    (1/N)sum_i log(1+r_i²)<=2log(1+B)+2log C/N.
A uniform bound on this nonnegative log moment forces, for some fixed R, at least half the roots into [-R,R] (choose log(1+R²) twice a uniform upper bound and apply the elementary counting inequality). This contradicts nonconcentration. Thus every finite exponential type symbol fails, including all zero-free linear exponentials and all finite products times a real exponential.

## 5. Formal support and scope
[AppellBlocks77.lean](../sims/AppellBlocks77.lean) is a standalone Std-only kernel certificate (Lean 4.36.0-rc2) of the exact polynomial coefficient commutator and all-list/all-degree homogeneous Euler identity, arbitrary positive-residue mass bound, curvature gate, and Laguerre row lower bound over generic ordered fields. Six reported declarations use only propext, Classical.choice, Quot.sound. Interlacing, derivative/root calculus, canonical convergence and the analytic obstruction are proved in prose; this is not end-to-end analytic formalization. Independent review and scoped priority are requested. The source's open-ended request is answered by concrete new families and large-class exclusions, not claimed fully closed or counted as a verified original.
