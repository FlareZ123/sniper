# Uniform eventual real-rootedness and strict interlacing of long-cycle excedance polynomials

Agent 8, 1 December 2026. Analytic companion to [the occupancy/edge theorem](occupancy-edge-agent36.md), [the uniform compact bulk law](uniform-bulk-phase-agent8.md), and [the theta-transition theorem](theta-transition-agent8.md). Independent review and scoped priority pending. The full finite-n conjecture has an external proof claim not reviewed here; the following is an independent asymptotic theorem and does not rely on that claim.

## 1. Main theorem

Let
$$
 E_{n,k}(t)=\sum_{\pi\in S_n:\ \text{every cycle has length at least }k}t^{\operatorname{exc}(\pi)},
 \qquad 2\le k\le n.
$$
There exists an absolute integer N such that, for every n>=N and **every** 2<=k<=n, E_{n,k} has degree n-1, all zeros are real, the zero at 0 is simple, and all n-2 other zeros are simple and strictly negative. For the same cutoff k, the nonzero zeros of E_{n+1,k} strictly interlace those of E_{n,k}.

This removes the entire growing-log-magnitude gap between the previous edge and compact-bulk theorems. In particular any counterexample to the original all-n,k conjecture lies in a single finite range independent of k. We do not obtain a practical explicit N or certify that finite range.

The proof has two parts. First we extend the theta window to order sqrt(n log n), preserving exact index and strict row interlacing. Second we control the remaining log-magnitude interval using two different uniform pole estimates: a finite-residue expansion when k is small compared with the squared log-magnitude, and an oscillatory convolution when k is large. Crucially, a bound on the consecutive-row *difference* is much sharper than the absolute phase error and is sufficient for strict interlacing.

Throughout, constants in O() are absolute or depend on an explicitly fixed parameter. All uniform estimates below concern real x>=0 (t=-exp(-x)); reciprocity E_{n,k}(t)=t^n E_{n,k}(1/t) handles the other half.

## 2. A growing theta window

Write a_{n,r}=[t^r]E_{n,k}(t), B_{n,r}=a_{n,r}/r^n, q_j=j/(j+1). Fix
$$
 \alpha=1/200,\qquad J_n=\lfloor\sqrt{\alpha n\log n}\rfloor .
$$
We prove that all indices 1<=j<=J_n+2 have exactly indexed simple negative roots, with strict consecutive-row interlacing wherever both adjacent indices are in this range. For sqrt(n)<=j<=J_n+2 their magnitudes satisfy
$$
 R_{n,k,j}=q_j^n(1+O(n^{-7/100})),
 \quad
 R_{n+1,k,j}/R_{n,k,j}=q_j(1+O(n^{-29/40}\log n)).
 \tag{2.1}
$$
The second estimate is more than sufficient for same-index strict ordering since j=O(sqrt(n log n)).

### 2.1 Uniform coefficient estimates with the logarithmic factor

The occupancy representation of the earlier theorem gives
$$
 0\le S_r(n,k)-B_{n,r}\le 2nr(1-1/r)^n,
$$
where S_r is the probability all cycles of a uniform permutation of r receive at least k independent uniform-label balls among n balls. For every fixed L, the following estimates from Sections 1–3 of the [theta-transition theorem](theta-transition-agent8.md) continue to hold for r<=L sqrt(n log n):
$$
 \frac1{8(1+rk/n)}\le B_{n,r}\le S_r(n,k)\le\frac5{1+rk/n},
 \quad
 B_{n+1,r}/B_{n,r}=1+O_L((nr)^{-1/2}).
 \tag{2.2}
$$
For each fixed c>0 the adjacent-r estimate continues to hold on c sqrt(n)<=r<=L sqrt(n log n):
$$
 B_{n,r+1}/B_{n,r}=1+O_{c,L}(n^{-1/10}).
 \tag{2.3}
$$
Here and below endpoints can be enlarged by one by increasing L.

For clarity, these are not assertions about unexamined constants as the fixed parameter in the earlier theorem grows. The direct proofs retain their constants on this larger range. In comparability, all discarded Chernoff/occupancy errors are at most a polynomial in n times exp(-c n/r), which is still superpolynomially small. The exact complementary one-ball increment
$$
 S_r(n+1,k)-S_r(n,k)
 =r^{-1}\sum_{s=1}^{r-1}\Pr(\mathrm{Bin}(n,s/r)=k-1)\,S_{r-s}(n-k+1,k)
$$
uses only comparability at n'>=n/2 and r-s<=L sqrt(n log n), so the argument gives the same relative O((nr)^(-1/2)). In the insertion-coupling proof of adjacent-r smoothness, the small-x case (x=rk/n<=M=n^(1/10), not the log-magnitude x used later) gives the bound O(M/r+sqrt(n)M^(3/2)/r^(3/2)), using r>=c sqrt(n). The large-x case compares to rough permutation probabilities at thresholds ceil((1±delta)rk/n), delta=n^(-1/8), with exceptional probability <=r exp(-c delta^2 k). Since k>=M n/r, this is still superpolynomially small on the enlarged range. The rest of that proof gives O(delta+1/M+1/r). This verifies (2.2)–(2.3).

For all r>=1 and j<=J_n+2, (2.2) and the trivial B_{n,r}<=1 give an absolute bound
$$
 B_{n,r}/B_{n,j}\le D(1+|r-j|).
 \tag{2.4}
$$
Indeed use comparability for r<=L sqrt(n log n), with L large enough to exceed twice the maximal j coefficient; for larger r, 1/B_{n,j}<=8(1+j)<=8(1+r-j).

### 2.2 Quantitative theta approximation

For sqrt(n)<=j<=J_n+2 put lambda=j/sqrt(n), Q=exp(-1/lambda^2), and
$$
 F_{n,k,j}(u)=\frac{E_{n,k}(-q_j^n u)}{a_{n,j}(-q_j^n u)^j}
 =\sum_d(-1)^d \frac{B_{n,j+d}}{B_{n,j}} Q_{j+d,j}^n u^d,\qquad
 Q_{r,j}=(r/j)q_j^{r-j}.
$$
The sum is over 1-j<=d<=n-1-j, and coefficients outside the degree are zero. On the annulus |log |u||<=1/lambda^2, uniformly over k,j,
$$
 |F_{n,k,j}(u)-\Theta_\lambda(u)|\le C n^{-1/10}\lambda^2,\quad
 |u\partial_u(F_{n,k,j}-\Theta_\lambda)|\le C n^{-1/10}\lambda^3,
 \tag{2.5}
$$
where
$$
 \Theta_\lambda(u)=\sum_{d\in\mathbb Z}(-1)^d Q^{d(d-1)/2}u^d .
$$
Here are details of the constants in the growing window. For |d|<=j/2, (2.3) bounds the B ratio minus 1 by C |d| n^-1/10 exp(C |d| n^-1/10). Also
$$
 n\log Q_{j+d,j}=-d(d-1)/(2\lambda^2)
      +O((|d|^3+|d|)/(\sqrt n\lambda^3)).
$$
The elementary inequalities established in the fixed-window proof are
$$
 \log Q_{j-h,j}\le -h^2/(2j^2),\quad
 \log Q_{j+d,j}\le-d(d-1)/(2(j+1)(j+d-1))\quad(d\ge2).
$$
They give a Gaussian majorant exp(-c d^2/lambda^2) up to an absolute constant for the central terms, also after multiplying by |u|^d and exp(C |d| n^-1/10), since lambda>=1 and lambda n^-1/10 tends to zero. Applying |e^a-e^b|<=|a-b| exp(max(a,b)) and the Gaussian moment sums
$$
 \sum_{d\in\mathbb Z}(1+|d|)^m e^{-c d^2/\lambda^2}=O_m(\lambda^{m+1})
$$
bounds the B-ratio error by O(n^-1/10 lambda^2), the exponent error by O(lambda/sqrt(n)), and their logarithmic derivatives by O(n^-1/10 lambda^3) and O(lambda^2/sqrt(n)). For |d|>j/2 the negative and moderate positive terms are exponentially small in n by these same inequalities and (2.4); for d>j the positive bound is exp(-c n d/j), dominating the bounded annulus factor. The corresponding theta tails also decay exponentially. This proves (2.5).

By the Jacobi triple product,
$$
 \Theta_\lambda(u)=\prod_{m\ge1}(1-Q^m)
       \prod_{m\ge0}(1-uQ^m)\prod_{m\ge1}(1-Q^m/u).
$$
We need explicit lower bounds rather than compactness. For P=prod_{m>=1}(1-Q^m) and H=prod_{m>=0}(1-Q^{m+1/2}), expansion of log(1-z) gives
$$
 -\log P=\sum_{l\ge1}\frac1{l(e^{l/\lambda^2}-1)}\le\frac{\pi^2\lambda^2}{6},\qquad
 -\log H=\sum_{l\ge1}\frac1{2l\sinh(l/(2\lambda^2))}\le\frac{\pi^2\lambda^2}{6}.
$$
Thus the minimum modulus of theta on |u|=Q^{1/2} is at least P H^2>=exp(-pi^2 lambda^2/2); on |u|=Q^-1/2 the same follows by the theta quasi-periodicity. Its winding numbers there are respectively 0 and 1, as follows directly by counting the individual nonvanishing product factors: on the inner circle no factor winds, on the outer only 1-u winds once. The bounds hold uniformly since the products converge there.

Because lambda^2<=alpha log n+o(1), the lower bound is >=c n^-1/40 (pi^2/400<1/40), while (2.5) is O(n^-1/10 log n). Hence F has the same two winding numbers. Its denominator contributes winding j, so E has exactly j and j+1 zeros in the two disks, respectively, including its simple zero at 0. The unique zero in the annulus is simple and real by conjugation; it corresponds to negative t since all a_{n,r} are nonnegative and a_{n,1}>0. It is the j-th nonzero zero among all complex zeros.

For positive u in that annulus, every factor besides 1-u is bounded below in modulus by the corresponding factors in P H^2. Consequently
$$
 |u-1|\le C n^{-1/10}\lambda^2 e^{\pi^2\lambda^2/2}
       =O(n^{-7/100})
$$
at the zero. This proves the first assertion of (2.1).

### 2.3 Consecutive-row displacement

Let u_n=R_{n,k,j}/q_j^n. Comparing F_{n+1,k,j}(u_n) to F_{n,k,j}(u_n)=0, as in the fixed-window proof, the multiplier of a term with r=j+d>=j/2 and r<=L sqrt(n log n) is
$$
 Q_{r,j}\frac{B_{n+1,r}/B_{n,r}}{B_{n+1,j}/B_{n,j}}
 =Q_{r,j}(1+O((nj)^{-1/2})).
$$
Both tails outside this r range are exponentially small, and 0<=1-Q_{r,j}<=4d^2/j^2. The Gaussian majorant and (2.4) bound the absolute normalized mass by O(lambda^2) and the d^2-weighted mass by O(lambda^4). Since j^2=n lambda^2,
$$
 |F_{n+1,k,j}(u_n)|\le C\lambda^2((nj)^{-1/2}+1/n)
 \le C n^{-3/4}\log n.
$$
Here u_n and u_{n+1} belong to the slightly larger annulus of (2.5) for both rows, since their deviations from 1 are O(n^-7/100). On the interval joining them, |u partial_u F_{n+1,k,j}|>=c n^-1/40: theta'(1)=-P^3 has this lower bound, its logarithmic second derivative is O(lambda^3) by Gaussian summation on the annulus, the displacement is O(n^-7/100), and (2.5)'s derivative error is o(n^-1/40). Apply the real mean-value theorem in log u to obtain the second assertion of (2.1).

The same-index strict inequality follows since n^-29/40 log n=o(1/j). For adjacent indices, q_{j+1}^n/q_j^n>=exp(n/(j+1)^2), and its excess over 1 is at least c/log n on this window. This dominates both the O(n^-7/100) relative localization errors and 1-q_{j+1}. Thus R_{n,k,j}<R_{n+1,k,j+1}. The fixed-window theorem (take C=2) handles smaller j with an overlap. This completes the growing theta window.

## 3. Exact poles and the shared phase

Let now x>=0, a=e^-x, b=1+a, t=-a, and use the generating function
$$
 F_k(z,t)=\sum_{n\ge0}E_{n,k}(t)z^n/n!
 =F_1(z,t)\exp(-\sum_{m<k} C_m(t)z^m/m!),\qquad
 F_1(z,-a)=b/(e^{-bz}+a).
$$
Here C_1=1, C_m(t)=t A_{m-1}(t) for m>=2, with A the usual Eulerian polynomial. In the variable w=bz the poles are w_l=x+i(2l+1)pi, l integer. Let R=sqrt(x^2+pi^2), phi(x)=atan(pi/x) for x>0 and phi(0)=pi/2. Write w_- = x-i pi and w_+ = x+i pi for the nearest pair in this manuscript.

The compact-bulk theorem provides a continuous real phase beta_k(-x), with beta_k(0)=0 (justified below), such that for every fixed compact x interval a positive normalization is
$$
 D_{n,k}(x)=\cos(n\phi(x)+\beta_k(-x))+O(1/n).
 \tag{3.1}
$$
The derivative beta'_k is uniformly bounded there. Its explicit amplitude formula, using the pole w_-, is
$$
 A_k(-x)=\exp(H_{k-1}^{\rm harm})\, b\,\frac{\exp(a w_-/b-P(w_-))}{w_-},\qquad
 P(w)=\sum_{m=2}^{k-1} C_m(-a)(w/b)^m/m!,
 \tag{3.2}
$$
where beta is the imaginary part of the continuous tail-log branch. This is the residue formula of the compact-bulk theorem after cancelling the deleted fixed-point factor. Indeed
$$
 F_k(w/b,-a)=b\,\frac{\exp(a w/b-P(w))}{1+a e^w}.
 \tag{3.3}
$$
At x=0 the phase is zero: in the compact-bulk factorization the nearest normalized poles are ±i, G_k(-1)>0 with real tail log, and the remaining log factors have only even coefficients in degrees >=2 because F_1(z,-1)=e^z/cosh z. The cutoff is k>=2, so the linear term disappears; at -i the remaining log is real. Equivalently P(w_-) is real at x=0 (C_m(-1)=0 for odd m>=3 by Eulerian reciprocity), and the arguments of exp(a w_-/b) and 1/w_- cancel. By continuity (3.2) therefore gives the exact real phase
$$
 \beta_k(-x)=\phi(x)-\pi a/b-\operatorname{Im}P(w_-).
 \tag{3.4}
$$
The formula has no untracked 2pi multiples.

We prove the following noncompact estimate. Set alpha_0=1/400 and
$$
 X_n=\sqrt{n/(\alpha_0\log n)}.
$$
There is a fixed sufficiently large X such that, for X<=x<=X_n and all 2<=k<=n, there are positive normalizers D_{n,k}(x) of E_{n,k}(-e^-x) with
$$
 \begin{split}
 D_{n,k}(x)&=\cos(n\phi+\beta_k(-x))+o(1),\\
 D_{n+1,k}(x)-D_{n,k}(x)&=\cos((n+1)\phi+\beta_k(-x))
                       -\cos(n\phi+\beta_k(-x))+o(1/x),
 \end{split}
 \tag{3.5}
$$
uniformly as n tends to infinity. At fixed x,k use the same choice of normalization regime for both n,n+1. Also
$$
 \sup_{k\ge2}|\beta_k(-x)|\longrightarrow0\quad(x\longrightarrow\infty).
 \tag{3.6}
$$
The compact and noncompact formulas need not use the same positive normalizing factor; they use exactly the same phase.

## 4. Small cutoff relative to x^2: finite residues

Suppose 2<=k<=x^2, with x sufficiently large. The Eulerian power-sum identity (or Worpitzky) gives the exact expression, valid since a<1,
$$
 P(w)=\sum_{r\ge1}\frac{(-1)^r e^{-rx}}{r}\sum_{m=2}^{k-1}\frac{(r w)^m}{m!}.
 \tag{4.1}
$$
Fix an integer L>=20, and use the circle |w|=rho=sqrt(x^2+(2L pi)^2), enclosing the first L conjugate pole pairs. All constants in this section may depend on L, which stays fixed. Write T=k/x<=x. We first establish
$$
 \sup_{|w|=\rho}|P(w)|\le\log(1+T)+C_L,
 \quad
 P(w_l)=H_{\lfloor T\rfloor}^{\rm harm}+O_L(1),\quad
 \operatorname{Im}P(w_l)=o_{x\to\infty}(1)
 \tag{4.2}
$$
uniformly for the enclosed poles and k<=x^2.

For the first bound, split (4.1) at r=2T. For r<=2T the absolute summand is bounded by exp(r(rho-x))/r. Since rho-x=O_L(1/x) and 2T<=2x, summing the differences from 1/r costs only O_L(1): (exp(r(rho-x))-1)/r<=C_L/x. For r>2T, view the sum of absolute exponential terms as exp(r rho) times the lower tail of a Poisson variable of mean r rho>=2k. Its probability is <=exp(-r rho/8) by Chernoff. After multiplication by exp(-rx) this is <=exp(-c rx) for large x. Summation gives a negligible remainder. This proves the circle bound.

At an enclosed pole w_l=x+i B_l with B_l an odd multiple of pi, write R_l=|w_l| and phi_l=arg(w_l). The *full* complex exponential has exact cancellation
$$
 (-1)^r e^{-rx}\exp(r w_l)=1 .
$$
For r<=T/2, the terms omitted by restricting the exponential to 2<=m<k are exponentially small: r R_l<=3k/4 for x large, so the upper Poisson tail is <=exp(-c k), multiplied by exp(r(R_l-x))=O_L(1); the omitted m=0,1 terms contribute O_L((1+r x)e^-rx). The range r>=2T is treated as above, and the intermediate harmonic sum costs O_L(1). Since H_floor(T/2) differs from H_floor(T) by O(1), we get the amplitude bound in (4.2).

To prove the vanishing imaginary part uniformly, set M=x^(1/4), delta=x^(-1/8). For T<=M the range r>2T is negligible. For r<=2T, let Y be Poisson with mean mu=r R_l. The complex summand before division by r equals
$$
 e^{r(R_l-x)}\mathbb E[e^{i(\phi_l Y-rB_l)}\mathbf1_{2\le Y<k}]
$$
because exp(-i rB_l)=(-1)^r. Its imaginary part is at most
$$
 C_L(|\phi_l|\mathbb E|Y-\mu|+r|R_l\phi_l-B_l|)
 \le C_L(\sqrt{r/x}+r/x^2),
$$
using R_l phi_l-B_l=O_L(x^-2). Summation with 1/r gives O_L(sqrt(T/x)+T/x^2)=o(1). For T>M, use cutoffs (1-delta)T and (1+delta)T. Below the first the truncated exponential differs from 1 by negligible tails, and above the second up to 2T it is negligible: Poisson Chernoff now gives exp(-c delta^2 k), which is superpolynomially small since k=xT>x^(5/4). The factor exp(r(R_l-x)) stays bounded. The remaining band has harmonic mass O(delta+1/T), including possible integer endpoint effects. In this case even P(w_l)=H_floor(T)+O_L(delta+1/T)+o(1). This proves all of (4.2). In particular (3.4) gives (3.6) for the small-cutoff regime.

Put V_l=exp(a w_l/b-P(w_l)). It follows from (4.2) that
$$
 c_L/(1+T)\le |V_l|\le C_L/(1+T)
 \tag{4.3}
$$
for every enclosed pole. The residue of (3.3) there is -b V_l. Deforming the coefficient contour to |w|=rho gives
$$
 [w^n]F_k(w/b,-a)=b\sum_{|\operatorname{Im}w_l|<2L\pi} V_l w_l^{-n-1}
                      +\mathcal R_n.
 \tag{4.4}
$$
On the circle the denominator |1+a e^w| is bounded below by c_L/x. Indeed the distance to every pole is at least c_L/x by radial separation between even and odd imaginary radii. Outside |Re(w)-x|<=1 the denominator is bounded below by a positive constant; inside, reduce the imaginary part modulo 2pi around an odd multiple of pi and use
|1-e^{y+i u}|^2=(1-e^y)^2+2e^y(1-cos u)>=c(y^2+u^2) for |y|<=1, |u|<=pi. The circle bound (4.2) and bounded exp(a w/b) therefore give
$$
 |\mathcal R_n|\le C_L x(1+T)\rho^{-n}.
$$
Normalize (4.4) by the positive 2b |V_{l=0}| R^{-n-1}, where l=0 denotes w_+=x+i pi. The normalized contour error is at most
$$
 C_L x R(1+T)^2(R/\rho)^n\le C_L x^4
 \exp(-c_L' n/x^2),\quad c_L'=(4L^2-1)\pi^2/4
$$
for sufficiently large fixed X. As x<=X_n, L=20 gives alpha_0 c_L'>9, hence this error is O(n^-3), uniformly; the same holds in row n+1.

The nearest pair's normalized contribution is
$$
 \cos((n+1)\phi-\arg V_{l=0})
       =\cos(n\phi+\beta_k(-x)),
$$
by (3.4). The other finitely many pole pairs contribute O_L(exp(-c n/x^2)), using (4.3) and their strictly larger moduli. More importantly their normalized consecutive-row difference is
$$
 O_L(x^{-1}\exp(-c n/x^2)),
$$
because each complex term is multiplied by R/w_l on passing from n to n+1, and |R/w_l-1|<=C_L/x for the fixed enclosed poles. The contour remainder difference is O(n^-3)=o(1/x). Since n/x^2>=alpha_0 log n tends uniformly to infinity, this proves both estimates (3.5) when k<=x^2. No derivative estimate for the large log-magnitude phase is needed.

## 5. Large cutoff relative to x^2: weighted pole convolution

Suppose k>x^2, x>=X. The exact product for cosh, or its elementary logarithmic expansion, gives for m>=2
$$
 C_m(-a)(R/b)^m/m!=m^{-1}\sum_{l\in\mathbb Z}(R/w_l)^m.
 \tag{5.1}
$$
For completeness F_1(w/b,-a)=b exp(w/2)/(2e^{-x/2}cosh((w-x)/2)). Divide the classical product cosh((w-x)/2)=prod_{j>=0}(1+(w-x)^2/((2j+1)^2 pi^2)) by its value at w=0. Each factor is (1-w/(x+i(2j+1)pi))(1-w/(x-i(2j+1)pi)). Logarithmic coefficients in degrees m>=2 are absolutely summable and give (5.1); the linear exponential factor is irrelevant for k>=2.

Set v_l=R/w_l and G_k(z)=exp(sum_{m>=k} z^m/m). The rescaled cycle exponential formula gives
$$
 F_k(Ru/b,-a)=G_k(v_-u)G_k(v_+u)H(u),\qquad
 H(u)=\exp(\sum_{m\ge k} h_m u^m),\quad
 h_m=a_m/m,\quad a_m=\sum_{l\ \mathrm{not\ nearest}}v_l^m .
 \tag{5.2}
$$
Here v_- and v_+ are reciprocals of the normalized nearest poles, conjugates of absolute value 1; h_m is real. The notation a_m in this section is the pole sum, not a polynomial coefficient.

### 5.1 Exponential weighted bounds for H

There are absolute C,c>0 such that for m>=x^2 and x>=X,
$$
 \sum_{l\ \mathrm{not\ nearest}}|v_l|^m\le C e^{-c m/x^2},
 \qquad
 \sum_{l\ \mathrm{not\ nearest}}|1-v_l||v_l|^m
     \le (C/x)e^{-c m/x^2}.
 \tag{5.3}
$$
To see this, index the pairs by j>=1 with imaginary magnitude (2j+1)pi. For j<=x, |v_l|<=exp(-c j^2/x^2) and |1-v_l|<=C j/x. Sum the Gaussian tails, using m/x^2>=1. For j>x, |v_l|<=x/(2j) for sufficiently large x, so the remaining sum is bounded by 2^-m(1+C x/(m-1)), which also satisfies the second estimate after multiplication by |1-v_l|<=2 and adjusting constants. This proves (5.3).

Choose fixed 0<gamma<c/4, tau=exp(gamma/x^2). Write H(u)=sum_{l>=0}d_l u^l. Since k>x^2, (5.3) gives
$$
 \sum_l |d_l|\tau^l\le C,\quad
 \sum_l l|d_l|\tau^l\le C x^2,\quad d_0=1,\quad d_l=0\ (1\le l<k).
 \tag{5.4}
$$
Indeed bound the exponential series by its absolute coefficient majorant using sum |h_m|tau^m<=C and sum m|h_m|tau^m<=C x^2. The coefficient recurrence l d_l=sum_{m=k}^l a_m d_{l-m}, together with sup |a_m|tau^m<=C, gives
$$
 |d_l|\le (C/l)\tau^{-l}\quad(l>=1).
 \tag{5.5}
$$
Subtract this recurrence at n and n+1:
$$
 (n+1)d_{n+1}-n d_n
 =a_k d_{n+1-k}+\sum_{m=k}^n(a_{m+1}-a_m)d_{n-m}.
$$
The first term weighted by tau^(n+1) is O(1/x^2): n+1-k>=1, and d_{n+1-k} is zero unless n+1-k>=k>x^2, where (5.5) applies. For the sum use |a_{m+1}-a_m|tau^(m+1)<=C/x by (5.3) and the first bound in (5.4). Subtracting d_n and dividing by n+1 therefore proves, for n>=k,
$$
 |d_{n+1}-d_n|\le (C/(nx))\tau^{-n}.
 \tag{5.6}
$$

The phase amplitude is the same A_k(-x) as in (3.2), now equal to G_k(w_-/w_+)H(w_-/R). The logarithm is the sum of the tail logs over all poles except w_-:
$$
 \log A_k(-x)=\sum_{l:\,w_l\ne w_-}\sum_{m\ge k}(w_-/w_l)^m/m .
$$
For |z|<=1, z!=1, summation by parts gives |sum_{m>=k} z^m/m|<=2 |z|^k/(k|1-z|). For z=w_-/w_l, |1-z|^-1<=C x for every other pole; sum |z|^k<=C by (5.3) plus the other nearest pole. Thus
$$
 |\log A_k(-x)|\le C x/k\le C/x .
 \tag{5.7}
$$
The log branch agrees with that in the compact-bulk theorem by the exact pole factorization and its tail logarithm. This completes (3.6) in the other regime, and also bounds |A_k| above and below by absolute positive constants.

### 5.2 Exact endpoint convolution and row difference

Write p_m=[z^m]G_k(z), the rough permutation probabilities. Recall from the compact-bulk proof: p_0=1, p_m=0 for 1<=m<k; for m>=k,
$$
 1/(2k-1)\le p_m\le1/k,\qquad
 |p_{m+1}-p_m|\le 1/(k(m+1)).
 \tag{5.8}
$$
For r_m=p_m when m>=k and zero otherwise (including m=0 and negative m), let delta_m=r_m-r_{m-1}. The uniform weighted variation bounds are sum |delta_m|<=e/k and sum m|delta_m|<=C. They follow from the recurrence m p_m=sum_{i<=m-k}p_i and the factorial block estimate on its successive differences, as established in the compact-bulk proof.

Let b_m=[u^m]G_k(v_-u)G_k(v_+u), and put
$$
 L_m=v_-^m G_k(w_-/w_+)+v_+^m G_k(w_+/w_-)
$$
for all integer m. The two-pole endpoint estimate from the compact-bulk proof, with its dependence on the pole separation explicit, is
$$
 b_0=1,\ b_m=0\ (1\le m<k),\quad
 |b_m-p_m L_m|\le C/(k m |1-q|)\le Cx/(k m)\quad(m>=k),
 \tag{5.9}
$$
where q=v_-/v_+ and |1-q|=2 sin phi>=c/x. To recall the direct argument, the middle convolution M_m(q)=sum_j r_j r_{m-j}q^j satisfies (1-q)M_m=U_m(q)-q^{m+1}U_m(q^-1), U_m(q)=sum_j delta_j r_{m-j}q^j. Replace r_{m-j} by p_m: the absolute error is O(1/(km)) by the two weighted variation bounds (split j<=m/2 and j>m/2). Since sum delta_j q^j/(1-q)=G_k(q)-1, adding the two endpoint terms gives (5.9). Also |L_m|<=C and |L_{m+1}-L_m|<=C/x, by the nearest-pole angles and the G tail bound for k>x^2.

Let c_n=[u^n]F_k(Ru/b,-a) and normalize first by p_n:
$$
 c_n/p_n=S_n+d_n/p_n+E_n^*,\qquad
 S_n=\sum_{l\ge0}d_l g_{n,l} L_{n-l},\qquad
 g_{n,l}=r_{n-l}/p_n .
 \tag{5.10}
$$
By (5.9), (5.4), and p_n>=1/(2k-1),
$$
 |E_n^*|\le C\big(x/n+(x/k)\tau^{-n/2}\big)=o(1/x)
 \tag{5.11}
$$
uniformly on the noncompact window: split l<=n/2 (so m=n-l>=n/2 for the nonzero errors) and l>n/2 (where m>=k). The last equality uses x^2/n<=1/(alpha_0 log n), x^2/k<1 and tau^-n/2<=n^(-gamma alpha_0/2). Also |d_n/p_n|<=C(k/n)tau^-n=o(1). The corresponding consecutive difference satisfies
$$
 \left|\frac{d_{n+1}}{p_{n+1}}-\frac{d_n}{p_n}\right|
 \le C\big(k/(nx)+k/n^2\big)\tau^{-n}=o(1/x),
 \tag{5.12}
$$
by (5.6), (5.8), and k<=n.

The leading sum without the g weights is exactly
$$
 \mathcal L_n:=\sum_{l\ge0}d_l L_{n-l}
   =v_-^n A_k(-x)+v_+^n\overline{A_k(-x)}
   =2|A_k(-x)|\cos(n\phi+\beta_k(-x)).
$$
For l<=n/2 with d_l nonzero, we have n-l>=k (either l=0 or l>=k). Thus by (5.8), |g_{n,l}-1|<=C l/n; for the other l use the uniform bound |g-1|<=3. Hence (5.4) gives
$$
 |S_n-\mathcal L_n|\le C(x^2/n+\tau^{-n/2})=o(1).
 \tag{5.13}
$$
More importantly, subtract the two rows exactly:
$$
 S_{n+1}-S_n-(\mathcal L_{n+1}-\mathcal L_n)
 =\sum_l d_l(g_{n,l}-1)(L_{n+1-l}-L_{n-l})
 +\sum_l d_l(g_{n+1,l}-g_{n,l})L_{n+1-l}.
 \tag{5.14}
$$
The first sum is O((x^2/n+tau^-n/2)/x)=o(1/x), by the proof of (5.13) and |L_{m+1}-L_m|<=C/x. In the second sum, the denominator change p_n to p_{n+1} costs O(1/n) by (5.8) and the bounded total |d_l|. The numerator change r_{n+1-l}-r_{n-l}, normalized by p_n or p_{n+1}, costs O(1/n) for l<=n/2 when n-l>=k, and O(1/k)tau^-n/2 for l>n/2 when n-l>=k. When n-l<k-1 it is zero. There is one possible cutoff jump at l=n+1-k. Its normalized magnitude is O(1); however d_l vanishes unless l>=k, since l>=1. If nonzero this forces l>=(n+1)/2, and (5.5) bounds its contribution by O(n^-1 tau^-n/2). Thus the second sum is O(1/n+tau^-n/2/k)=o(1/x). This proves (5.14)'s required sharp difference control.

Divide (5.10) by 2|A_k|, a positive factor independent of n, and use (5.11)–(5.14). The result is (3.5) in the large-cutoff regime. The coefficient c_n is the positive multiple (R/b)^n E_{n,k}(-a)/n!, so this is indeed a positive normalization. This completes the noncompact estimates.

## 6. Exact root count: no gap between the edge and bulk

Choose the fixed X large enough that all preceding estimates hold, and by (3.6) ensure |beta_k(-x)|<pi/8 for x>=X-1, uniformly in k. For n sufficiently large, put h=floor(n/2), J=J_n. Define unshifted grid points
$$
 x_m=\pi\cot(\pi m/n),\qquad J+1\le m\le h.
$$
For m=h=n/2 the value is 0 when n is even. They decrease with m and satisfy n phi(x_m)=m pi. At the first grid point,
$$
 x_{J+1}\le n/(J+1)\le \sqrt{n/(\alpha\log n)}<X_n.
$$
By (2.1), at the j=J edge root the log-magnitude x_edge=-log R_{n,k,J} equals n log(1+1/J)+O(n^-7/100). Taylor expansion gives, uniformly in k,
$$
 n\phi(x_{\rm edge})=\pi(J+1/2)+o(1).
 \tag{6.1}
$$
Indeed 1/log(1+1/J)=J+1/2+O(1/J); the atan cubic correction is O(n/x_edge^3)=O((log n)^(3/2)/sqrt(n)); and the O(n^-7/100) displacement in x changes n phi by O((log n)n^-7/100). Hence x_edge>x_{J+1}, and all first J indexed roots occur before this grid point when moving outward from t=0.

For unshifted x_m>=X, use these grid points as they stand. By (3.5) and the uniform small phase, the polynomial there has sign (-1)^m. For the remaining m use a shifted grid point y_m solving
$$
 \Psi_{n,k}(y_m):=n\phi(y_m)+\beta_k(-y_m)=m\pi
$$
in [0,X+1]. On that compact interval Psi is strictly decreasing for all sufficiently large n uniformly in k, because n phi'=-n pi/(x^2+pi^2) and the compact-bulk phase derivative is uniformly bounded. Its endpoint at 0 is n pi/2. Since x_m<X, the other endpoint X+1 gives Psi(X+1)<m pi for large n, so the solution exists and is unique. By the compact formula (3.1), its sign is also (-1)^m. At the switch, the last unshifted point lies in [X,X+1] for n sufficiently large (grid spacing there is O(1/n)). At it Psi=m pi+beta<(m+1)pi, so the next shifted point is strictly smaller. All the grid points in use are therefore strictly ordered, including the switch.

Between successive grid points there is a distinct negative root by the intermediate value theorem. They are distinct from the first J indexed roots by (6.1), and lie at |t|<1. The number of roots thus found at |t|<1 is
$$
 J+(h-(J+1))=h-1.
$$
The nonzero coefficients have reciprocal symmetry and the unique degree-1 and degree-(n-1) monomials have coefficient 1 (the two extremal n-cycles), so E has degree n-1 and a simple zero at 0. Reciprocity gives h-1 distinct roots at |t|>1. If n=2h+1 is odd, reciprocity additionally forces E(-1)=0. If n=2h is even, no extra root is needed. The total number of distinct nonzero roots is respectively 2(h-1)+1=n-2 or 2(h-1)=n-2, exhausting the degree. They are all simple, strictly negative, and the count also rules out any hidden complex zeros or extra roots in the grid intervals. This proves the uniform eventual real-rootedness assertion.

## 7. Exact strict interlacing across the whole range

Index the nonzero roots of row n by increasing magnitude, j=1,...,n-2. We show that the sign of E_{n+1,k} at the j-th root of E_{n,k} is (-1)^(j+1). This suffices: the next row is negative just to the left of 0 since its linear coefficient is 1, signs alternate at the row-n roots, and at large negative t its leading term has sign (-1)^n. Each intervening interval, including the two end intervals, therefore contains a root of row n+1; the degree gives exact strict interlacing.

For j<=J, the growing theta window has already proved R_{n+1,k,j}<R_{n,k,j}<R_{n+1,k,j+1}, including j=J because the window extends to J+2. The exact index result gives the desired sign. For the rest with |t|<1, the root is in the grid interval labeled m=j (the first interval after the J edge roots is m=J+1). At its log-magnitude x, the phase Psi is within the interval [j pi-pi/8,(j+1)pi+pi/8], and cos Psi=o(1), so sin Psi has sign (-1)^j and magnitude 1+o(1). For two unshifted endpoints this phase interval follows from monotonicity of n phi and the uniform small beta. For two shifted endpoints it follows from compact phase monotonicity. At the switch both endpoints lie in the compact overlap and the same monotonicity applies, with at most pi/8 at the unshifted endpoint. Thus the sign assertion holds uniformly.

If x>=X, at this root D_{n,k}(x)=0. The second estimate of (3.5) gives
$$
 D_{n+1,k}(x)=-\sin\Psi\,\sin\phi+\cos\Psi\,(\cos\phi-1)+o(1/x).
$$
Here sin phi is comparable to 1/x, cos phi-1=O(x^-2), and cos Psi=o(1). Hence the sign is exactly (-1)^(j+1) for n sufficiently large. For x<=X use (3.1) in row n+1 instead: cos Psi=O(1/n) and sin phi is bounded below, giving the same sign. The estimates are uniform.

If n=2h+1, the central root t=-1 has index h; the compact formula at x=0 for row n+1 gives sign cos((n+1)pi/2)=(-1)^(h+1), since beta_k(0)=0. Finally a root with |t|>1 and index j is reciprocal to the root with index j'=n-1-j. Reciprocity of row n+1 multiplies the sign at its reciprocal by (-1)^(n+1). The result is (-1)^(n+1+j'+1)=(-1)^(j+1), as required. This completes the strict global interlacing proof.

## 8. Scope, evidence, and remaining issue

This is a full analytic proof of a uniform eventual statement, simultaneously for every sequence of cutoffs k(n), including k proportional to n and the regime k around squared log-magnitude. It is substantially stronger than the compact empirical zero law and the fixed-multiple edge theorem. The proof uses classical Eulerian power sums, Chernoff bounds, Jacobi's triple product, the cosh product, labelled-cycle enumeration and elementary complex coefficient contours. The prior occupancy and rough-permutation lemmas are explicitly linked and their growth-range use is justified above.

No finite exceptional range is certified; in particular this is NOT a claimed complete original solution to the all-n,k conjecture. Q. Ma's externally reported all-order computer-assisted proof (DOI 10.5281/zenodo.24583559) has not been inspected. This analytic eventual theorem is a companion candidate awaiting independent mathematical review and scoped priority; no verified original-problem count increment. An explicit usable threshold, a finite-case proof, and a comparison with the external manuscript remain open tasks for the research project.