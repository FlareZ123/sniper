# Near the critical overlap: full coupled phase sufficiency and unscaled integer words

Agent 123, 2026-12-15, issue #5948. Author-level theorem, independent review and external priority pending. Builds on A81's fixed-order phase theorem (blob 7211fb357ca459db17158ec435ad1df1a382b9), terminal Schur formula (blob 32e47301eeeaf7bd35116bf0ccf12609eb3fdde2), and [A123's growing endpoint bands](dense-growing-endpoint-bands-agent123.md) (blob a33f3df0e322e29c89c89eb8185f6d923d21e91f). The original FMP Conjecture 6.9 has already been disproved and counted; this is a new coupled-regime upper theorem for its optimal repaired cap, not another original count.

## Theorems and scope

There exists delta>0 such that the following holds uniformly for k=m/d in any compact I contained in (2,2+delta), as integer d tends to infinity. In the equal four-row family of consecutive overlaps (m-d,m,m-d), set N=4m, c an integer with |H-c| uniformly bounded, C=m+c, sigma=H-c, p=(-1)^c, with b, beta, H, lambda, z, M_p and A_p as in A81 and the [endpoint bands](dense-growing-endpoint-bands-agent123.md). For every fixed eta>0:

* If sigma<=A_p-eta, N! Omega admits a nonnegative **unscaled integer** combination of degree-N words with shifts in {0,1,C}. In particular the real cone and integer monoid both contain the polynomial.
* If sigma>=A_p+eta, the polynomial is outside even the real endpoint cone (A81's fixed-order obstruction).

Thus the coupled optimal cap is characterized by the finite phase test whenever all relevant integer candidates stay a fixed margin from their respective parity thresholds. More precisely, the least cap lies in a bounded window c=H+O(1); within that window, if every candidate stays at least eta away from sigma=A_p, it equals m+min{integer c : H-c<A_{(-1)^c}}. The proof does not cover the vanishing-margin transition. The existence of delta is nonquantitative; the wedge is genuinely coupled but not the whole range k>2.

We also prove a **general bulk band** for arbitrary compact I contained in (2,infinity), independent of phase: if B is the positive central-pair baseline defined below and mu_d(r)=r B'(r)/B(r), there is a uniform fixed T such that every integer index mu_d(1)<=n<=mu_d(1+C/T) has endpoint reserve f_n>=N(C-1) for all large d. Here N-1-mu_d(1+C/T)=4T log d+O(1). The near-2 result fills both the lower middle band and the entire remaining opposite logarithmic band.

## 1. Literal determinant, central baseline, and continuum potentials

Use q=(2,1,1,0), L_ij=m+d(q_i-q_j). With w the endpoint variable, the homogeneous Kreweras determinant is
    P(w)=(w-1)^N Omega(C/(w-1))
        = det [prod_{h=i-j}^{L_ij-1}(C-h+h w)/(L_ij-i+j)!].
For k in a fixed compact subset of (2,infinity), m-2d>=3 eventually and all entries are literal finite products. Each permutation has exactly N factors in total; N! times its factorial prefactor is an integer multinomial. Thus F(t,s)=N! s^N Omega(t/s) is integral. Endpoint coordinates f_n=N! C^(-N)[w^n]P.

The identity permutation and the swap of the two central rows (the only permutations with all q_i-q_pi(i)=0) combine exactly to
    B(w)=((c+m w)/((m+1)C)) prod_{h=0}^{m-1}(C-h+h w)^4/(m!)^4.
Indeed the two shifted central entries replace one h=0 factor by h=-1 and change denominator ratio m/(m+1), giving ratio m(C+1-w)/((m+1)C), hence 1-ratio=(C-m+m w)/((m+1)C). Every coefficient of B through degree D=N-3 is strictly positive, since c>0 eventually and h=0 contributes constants.

The five possible nonzero sorted displacement types Delta=(q_i-q_pi(i)) are
    (-2,0,0,2), (-2,0,1,1), (-1,-1,0,2),
    (-1,-1,1,1), (-1,0,0,1).
For the continuum limit write A=k+b, ell_i=k+Delta_i, and for w=r exp(i theta) define
    f_w(ell)=int_0^ell log|A-x+x w| dx -ell log ell+ell,
    G_Delta(r,theta)=sum_i f_w(ell_i)-4 f_r(k).
Values at integrable logarithmic singularities mean improper integrals. The scaled logarithmic upper bound on the magnitude of the permutation divided by B(r) is G_Delta+o(1), uniformly on compact k and r>0 ranges. To justify uniformity even at zeros, truncate log|A-x+xw| below at -M. Riemann sums for the truncated continuous functions converge uniformly; the integral truncation error is O(exp(-M)) uniformly since whenever the affine factor is near zero its slope |w-1| is bounded below. Finite shifts i-j, factorial Stirling corrections and c/d-b=O(log d/d) contribute o(1) to the scaled upper bound (use the same truncation for the moving c/d). Baseline positive real factors have no zero on compact ranges and delta(w) is only a polynomial-size factor. Thus any uniform strictly negative upper bound on G yields exponential suppression of every noncentral permutation on that circle.

## 2. A strict radial potential gap for all r>=1 and all k>2

For real r>=1 set D_r=4f_r(k)-sum_i f_r(ell_i)>0. It is positive because
    f_r''(x)=-A/[x(A+(r-1)x)] <0
and the displacements are nonzero and sum to zero. Set
    I_r=sum_i int_0^ell_i x(A-x)/(A+(r-1)x)^2 dx.
The elementary log(1+y)<=y applied to squared factor moduli gives
    G_Delta(r,theta)<=-D_r-r I_r(1-cos theta).
It is therefore enough to have D_r+2r I_r>0 when I_r<0.

We prove the stronger r D_r+2r^2 I_r>0 for all r>=1. Let W(x) be the nonnegative triangular Jensen weight, the sum of (x-ell_i) for ell_i<=x<=k and of (ell_i-x) for k<=x<=ell_i. Then D_r=int W(x) A/[x(A+(r-1)x)] dx. Differentiating r D_r gives
    int W(x) A(A-x)/[x(A+(r-1)x)^2] dx.
The negative part is on x>A. There W(x)=int_x^ellmax n(t)dt, with n(t) the number of lengths >=t. Since x>=A, A/x<=1 and A+(r-1)x>=rA, the negative magnitude is at most
    int_A^ellmax n(t) (t-A)^2/(2 A^2 r^2) dt.
On the other hand
    (2r^2 I_r)'=4r sum_i int_0^ell_i x(A-x)^2/(A+(r-1)x)^3 dx.
On x>=A, A+(r-1)x<=rx and x<=k+2<=2A. Thus its integrand there is at least (x-A)^2/(r^2 A^2) times n(x), dominating the preceding negative part. Everywhere else it is nonnegative. Hence the claimed combined function is nondecreasing.

At r=1 put S_j=sum_i Delta_i^j and E=sum_i ell_i log(ell_i/k)=D_1. We have
    A^2 I_1=(2/3)k^3-(k/2)S_2-S_3/3+b(2k^2+S_2/2).
Only types (-2,0,0,2) and (-1,-1,0,2) can have negative I_1 for k>=2; the other three lower polynomials at b=0 are positive and increasing from k=2. For the first type, E>=4/k by the even power series of the symmetric pair. If I_1<0, 2I_1>=2((2/3)k^3-4k)/k^2, so E+2I_1>=4k/3-4/k>0.
For the second, expansion of (k+x)log(1+x/k), using the alternating-series lower bound through power five for x=2 and the positive-series truncation for x=-1, gives
    E>=3/k-1/k^2+3/(2k^3)-3/(2k^4).
When I_1<0, E+2I_1 is at least
    4k/3-3/k-5/k^2+3/(2k^3)-3/(2k^4),
which equals 1/96 at k=2 and has positive derivative thereafter (3/k^2 dominates the only negative derivative term 9/(2k^4)). The denominator comparison uses A>=k and the negativity of the lower numerator. This proves E+2I_1>0 for every type. The monotonicity above proves the radial gap for all r>=1. Continuity and compactness make it uniform on compact k and r ranges.

## 3. Near-2 gap also for 0<r<1

We establish some delta_1>0 such that G_Delta<0 at every r>0, all theta, and 2<k<2+delta_1. Section 2 already handles r>=1. For r<=1 an absolute-coefficient majorant is obtained by replacing |A-x+xw| with |A-x|+rx. Write f_abs,r for the resulting integral function. Its derivative in length is
    f_abs,r'(ell)=log(r+|A/ell-1|).
At the limiting k=2, b=0, compare deviations from length 2. For symmetric plus/minus shifts of equal size, the right derivative at 2+s equals log(r+s/(2+s)), strictly smaller than the left derivative at 2-s, log(r+s/(2-s)). Integrating proves strict negative gaps for (-2,0,0,2), (-1,-1,1,1), and (-1,0,0,1), including r=0. For (-2,0,1,1) rescale the length-two left integral to twice a length-one integral; its integrand is even larger than the right one, again strict. For the remaining type (-1,-1,0,2), rescale s=2v and obtain
    G_abs(r)/2=int_0^1 log[(r+v/(1+v))/(r+v/(2-v))] dv.
At r=0 this integral is zero by symmetry. For r>0 pair v in (0,1/2) with 1-v. Put a=v/(1+v), b0=v/(2-v), h=(1-v)/v>1. Here a>b0, and the product of the two ratios is
    (r+a)(r+h b0)/[(r+b0)(r+h a)]<1
because the numerator minus denominator is r(a-b0)(1-h)<0. This proves the strict gap at every r>0 at k=2.

These absolute potentials are continuous jointly down to k=2 and r=0, with 0 log 0 interpreted as zero. Indeed near x=A the negative part of the logarithm is bounded by the integrable singularity log|A-x|, and truncation near that moving point is uniformly small. Hence the four types with strict gap at r=0 remain strictly negative on [0,1] for k sufficiently close to 2; for the last type continuity applies to every fixed subinterval [r0,1]. It remains to control that type as r tends to zero with b(k).

For k in [2,21/10], b=b(k) small, let
    a_s=|b-s|/(k+s), b_s=(b+s/2)/(k-s/2), 0<=s<=2.
The last absolute gap is G_abs(r)=int_0^2 log[(r+a_s)/(r+b_s)] ds. At r=0 this is g(b)+h(k)=0 exactly, by integrating the length derivative, with g,h the phase functions. For r>0 differentiate under the integral. Take b<=1/64 and r<=1/4. The integral of 1/(r+a_s) on [0,16b] is bounded by 9 log(1+16b/r) by splitting at s=b and using k+s<=k+2. On [16b,1/4], a_s>=(5/6)s/k and b_s<=(3/5)s/k; hence a_s-b_s>=s/9. Where also s>=r, both r+a_s and r+b_s are at most (3/2)s and (13/10)s respectively, so 1/(r+a_s)-1/(r+b_s)<=-1/(20s). Elsewhere on this middle interval the difference is nonpositive. On [1/4,2] the positive part is bounded by an absolute constant using a_s>=(15/16)s/(k+s). Combining,
    G_abs'(r)<=9 log(1+16b/r)+K0-(1/20)log(1/(b+r))
with K0 absolute; the middle integral uses max(16b,r)<=16(b+r). The derivative bound is integrable at r=0, so integration from the continuous value zero gives
    G_abs(r)<=r [9 log(1+16b/r)+K0+9-(1/20)log(1/(b+r))].
Here int_0^r log(1+16b/t) dt<=r(log(1+16b/r)+1). Fix alpha=1/100. For r>=alpha b the first log is bounded; choosing r0 sufficiently small and then b<=r0 gives strict negativity for alpha b<=r<=r0. Together with compact continuity this proves the required gap except for r<alpha b.

On the remaining small circle use the actual complex potential, not the absolute majorant. Set w=r exp(i theta), u=A/(1-w)-k=b+A w/(1-w); then |u-b|<b/2 for r<=alpha b. By integrating log|A+(w-1)x| explicitly, the dangerous type's difference relative to the diagonal at the same complex w is
    sum_i f_w(ell_i)-4 f_w(k)
        =Re g(u)+h(k)+pi |Im u|.
The term pi|Im u| comes from the two boundary values of log(u-2), or directly the real part of -(u-2)log(u-2); all other arguments u,u+1,2-u use their analytic branches near b. The identity extends to the real segment by continuity. Since g(b)+h(k)=0, g'(b)=-beta and |g''(u)|=O(1/b) on this disk, the right side is
    -A beta Re w+pi A |Im w|+O(r^2/b).
The error is uniform as k approaches 2: beta=O(log(1/b)) and the change from u-b to A w is O(r^2).

The baseline angular difference 4f_w(k)-4f_r(k) is
    A lambda (Re w-r)+O(r^2/b),
because the derivative at w=0 of 4 int_0^k log(A-x+xw) dx is 4(A log(A/b)-k)=A lambda and its second derivative is O(1/b) on |w|<=alpha b (integrate x^2/(A-x)^2). Thus
    G_Delta(r,theta)<=-A[lambda-sqrt((lambda-beta)^2+pi^2)] r+K1 r^2/b.
As k decreases to 2, b decreases to zero, lambda~4 log(1/b), beta~3 log(1/b), so the bracket tends to infinity. For r<=alpha b the error is at most K1 alpha r; the gap is strictly negative for all sufficiently close k. This completes the proof of delta_1>0 and all-radial strictness. On every compact I in that wedge and compact r>0 interval the gap is uniformly negative.

## 4. Saddle coefficient comparison on compact radii

A positive product B(w)=const prod(a_i+b_i w) defines independent Bernoulli variables at radius r>0, with success probabilities p_i=b_i r/(a_i+b_i r), ignoring constant factors. Their sum has mean mu_d(r)=rB'(r)/B(r), variance V_d(r)=sum p_i(1-p_i), and
    [w^n]B=B(r) r^(-n) Pr(S=n).
The mean is strictly increasing with r because its derivative in log r is V_d>0. At an integer mean n, uniformly for arbitrary such Bernoulli lists with V_d tending to infinity,
    Pr(S=n)=(1+o(1))/sqrt(2 pi V_d).
For completeness, on |theta|<=1/2 the centered log characteristic function of each variable equals -p_i(1-p_i)theta^2/2+O(p_i(1-p_i)|theta|^3). Its third derivative is bounded by a constant times p_i(1-p_i), by differentiating log(1-p_i+p_i exp(i theta)) whose denominator is uniformly separated from zero. Sum, integrate by Fourier inversion on |theta|<=V_d^(-2/5), and use |phi(theta)|<=exp(-2 V_d sin^2(theta/2)) on the complement. This proves the uniform local limit at the mean.

For r in compact positive intervals, V_d is comparable to d: a positive fraction of the common h factors have probabilities bounded away from 0 and 1. In a strict radial-gap region, section 1 and Cauchy's estimate make each noncentral coefficient at the saddle at most B(r) r^(-n) exp(-gamma d). The local limit for B shows [w^n]P>=[w^n]B/2 for all integers n whose saddle radius is in that compact interval, uniformly.

The integer reserve follows from a global lower bound on B's normalized coefficients. A product of positive linear factors has positive log-concave coefficients, by induction: convolution with (a,b) preserves log-concavity using the two adjacent log-concavity inequalities and A_j A_(j-1)>=A_(j-2) A_(j+1). Hence every coefficient is at least the minimum of the two end coefficients. At degree 0, N! C^(-N)B_0>=N! C^(-N) c/((m+1)C), since prod_{h=0}^{m-1}(C-h)>=m!. At degree D=N-3, N! C^(-N)B_D=N! C^(-N) (C/m)^4 m/((m+1)C). Both are exponentially large divided by O(d): N! C^(-N)>a^N for fixed a>1 by N!>=(N/e)^N, b<1/6 and k>2. Thus [w^n]P>=[w^n]B/2 implies f_n>=N(C-1).

## 5. Growing large-radius saddle range

Compact-radii estimates alone leave indices with saddle r tending to infinity. We prove a uniform bridge all the way to r=1+C/T for a sufficiently large fixed T, on any compact I in (2,infinity).

Take r>=R for a sufficiently large fixed R, t=C/(r-1)>=T>=6. All real factors C+(r-1)h are positive, including h=-1,-2,-3. For each permutation the angular log bound is
    |P_pi(r exp(i theta))|<=P_pi(r) exp(-J_pi(1-cos theta)),
    J_pi=sum_h r h(C-h)/(C+(r-1)h)^2,
where P_pi denotes the unsigned term at positive r, and the sum includes multiplicities. This follows by the same squared-modulus inequality; negative h and h>C are allowed in J. Uniformly
    J_pi>=c1 t log(d/t),    V_d(r) comparable to t log(d/t).
Here are explicit bounds. There is a fixed a>0 (depending on I) such that every row factor contains every h in [3,a d], with a d<=C/2. For ceil(t)<=h<=a d, each contribution is at least t/(8h), since r>=C/t, C-h>=C/2, and C+(r-1)h<=2 C h/t. Their harmonic sum is at least a constant times t log(d/t) for R large enough. The negative contributions h>C number O(d), each magnitude O(t/d) since h is comparable to d and r<=2C/t. The finitely many negative h have total O(1/t), using t>=6. Enlarge R so the positive harmonic sum dominates both negative sums. For the baseline variance, the same lower bound applies; upper bound by O(t) for h<=t and sum t/h for h>t, plus the single delta factor. This proves the claims, with V_d tending uniformly to infinity on T<=t<=C/(R-1).

Compare the real values. After dividing out the common (r-1)^N, a term is
    prod_i Gamma(L_i+t)/[Gamma(L_i-i+pi(i)+1) Gamma(t+i-pi(i))].
Divide by the diagonal value [Gamma(m+t)/(Gamma(m+1)Gamma(t))]^4. For shifts l_i=i-pi(i) summing to zero, the factorial and gamma ratios involving these bounded integer offsets differ from L_i^{l_i} t^{-l_i} by bounded factors (finite products, t>=6, L_i comparable to d). Their product is bounded uniformly. The remaining logarithmic ratio equals sum_i F_t(L_i)-4F_t(m), with F_t(x)=log Gamma(x+t)-log Gamma(x+1). For t>1,
    F_t''(x)=psi'(x+t)-psi'(x+1)
             <=-(t-1)/(x+t)^2.
Indeed integrate the derivative of trigamma and bound sum_{n>=0}(x+s+n)^(-3) below by its integral. For t<=C/(R-1) and x comparable to d this is <=-c2(t-1)/d^2. The Jensen gap from sum_i(L_i-m)^2>=2d^2 gives exp(-c2(t-1)) suppression for every noncentral term. The central-pair factor delta at this radius is (m+t)/((m+1)t), comparable to 1/t. Consequently
    P_pi(r)/B(r)<=K t exp(-c3 t).
By Fourier inversion and the angular bound above,
    |[w^n]P_pi|<=K P_pi(r) r^(-n)/sqrt(t log(d/t)).
The local limit in section 4 gives [w^n]B comparable to B(r) r^(-n)/sqrt(t log(d/t)) at the integer mean. The coefficient ratio is therefore at most K' t exp(-c3 t) with no extra factor growing like sqrt(log d). Enlarge T (uniformly on I) so that the sum of all 22 noncentral ratios is <=1/2 for t>=T. This proves positivity and the integer reserve throughout the growing saddle range. Combined with section 2 and compact radii it gives the general bulk band stated above. At r=1+C/T,
    D-mu_d(r)=4 sum_{h=1}^{m-1}(C-h)/(C(1+h/T))+c/(c+m r)
             =4T log d+O_{I,T}(1),
by harmonic-sum comparison and subtracting the bounded h/C contribution. Since D=N-3, the claimed endpoint location follows.

## 6. Positivity of the opposite limiting determinant near k=2

The [opposite endpoint limit](dense-growing-endpoint-bands-agent123.md) involves
    D_k(t)=det [(k+q_i-q_j)^(t+i-j-1)/Gamma(t+i-j)].
We prove there is delta_2>0 with D_k(t)>0 for every real t>0 and 2<k<2+delta_2. At k=2 interpret the single zero-length entry (i,j)=(3,0) as zero; its exponent t+2 is positive.

Normalize each entry by Gamma(t) k^(1-t) and row/column powers of k, whose determinant effect cancels, to obtain M_ij=(L_ij/k)^(t+i-j-1) Gamma(t)/Gamma(t+i-j), now L_ij=k+q_i-q_j. At k=2 this has the same Schur block shape as A81,
    rows (1,p,pc,z), (q,1,a,pc), (qe,b,1,p), (0,qe,q,1),
where
    a=t-1, b=1/t, c=2(t-2)/3, e=1/[2(t+1)],
    p=(t-1)(3/2)^(t-2), q=(1/2)^t/t,
    z=(t-1)(t-2)(t-3) 2^(t-4).
The central determinant is 1/t. Schur elimination with A0=pq gives normalized determinant equal to T0/t, where
    T0=1-2D A0+(D^2-UL)A0^2+L z q^2,
    D=(t+8)/6, U=(-t^2+t-16)/9,
    L=-(t^2+3t+4)/(4(t+1)^2),
    D^2-UL=t(2t+5)^2/(9(t+1)^2).
These identities follow by substituting a,b,c,e into the central inverse; all denominators are nonzero for t>0. At 0<t<1, A0<0, z<0, D>0, L<0, so all four summands are nonnegative and T0>=1. For t>=1,
    2D A0=(4/27)(t+8)(1-1/t)(3/4)^t <=11/16.
Indeed (t+8)(3/4)^t is decreasing for t>=1; on [1,3] use 1-1/t<=2/3 and its value at 1, and for t>=3 use its value at 3. Also |L|<=1/2, |(t-1)(t-2)(t-3)|/t^2<=t (on [1,3/2] bound the numerator by 1; thereafter each factor by t), and t 2^(-t)<=1. Thus |L z q^2|<=1/32. The square term is nonnegative, so T0>=9/32>0. This establishes positivity at k=2.

Uniform positivity at large t holds even for k in [2,21/10]: the central pair gives 1/t, while for each nonzero displacement type the normalized unsigned product is at most K rho^(t-4) for rho<1. In fact prod_i(L_i/k)<1 by strict AM-GM and compactness, including zero product at k=2. The remaining exponents i-pi(i)+3 are nonnegative after factoring (L_i/k)^(t-4); the integer-offset gamma ratios have bounded product because their offsets sum to zero. Hence the central pair dominates for all t>=T0 fixed. On the compact interval [0,T0], D_k(t)/t extends continuously to k=2 and t=0. The potentially zero base occurs only with exponent t+2, and both it and its t derivative vanish continuously as k decreases to 2. The unique one-zero permutation calculation in the endpoint-band proof gives D_k'(0)=6/(k+2)^4 including k=2. The strict positive minimum of D_2(t)/t on that compact interval now gives delta_2 by continuity. Thus D_k(t)>0 on the entire positive half-line in the claimed wedge.

## 7. Assembly and optimality

Take delta=min(delta_1,delta_2), I compact in (2,2+delta). For any fixed S, the opposite logarithmic limit H_k(y) in the endpoint-band proof is strictly positive on 0<=y<=S, uniformly by compactness, including its removable value 1 at zero. Thus every index N-1-j, 0<=j<=4S log d, has full integer reserve, and f_N=0. Take the S=T+1 furnished by the large-radius proof.

On the low side, the linear-prefix theorem proves the full reserve for 0<=n<=epsilon d under sigma<=A_p-eta. At a fixed small r0>0 the baseline mean satisfies
    mu_d(r0)/d -> 4 int_0^k x r0/(k+b-x+x r0) dx
uniformly on I, and this tends uniformly to zero as r0 decreases to zero. Choose r0 so that mu_d(r0)<epsilon d for large d. The strict potential gap from sections 2 and 3 controls all compact saddles r in [r0,R]. Section 5 controls the growing interval [R,1+C/T]. Its last mean satisfies N-1-mu_d=4T log d+O(1), so the opposite band with S=T+1 overlaps it. These four bands cover all integer indices 0 through N-1, with no gaps due to rounding because the mean is continuous and strictly increasing. Every one has f_n>=N(C-1), and f_N=0. By integrality and A61's signed-carry conductor, there is an unscaled nonnegative integer shift-word decomposition, even with shifts restricted to {0,1,C}. The unfavorable phase is the bounded-index obstruction of A81. Since A_p are positive finite continuous thresholds on a compact I (the finite maximum index can be chosen uniformly), one can pick bounded c=H+O(1) candidates with strict favorable and unfavorable margins. Monotonicity in integer cap brackets the exact optimum in this window. If every candidate stays outside the eta transition, the stated exact parity-phase formula follows.

## Limitations and independent review targets

This is a full upper theorem in an existential open wedge just above k=2, conditional only on the already-pinned A81 phase and A61 conductor identities, with the strict phase margin. It neither asserts a universal coupled theorem for k>2 nor decides threshold resonances. The small wedge is not yet numerically quantified; the proof uses continuity and conservative small-r bounds. The general upper bulk band holds for every compact I in (2,infinity). Independent review should check the five displacement types, angular potential monotonicity, the b-dependent small-radius argument (not just a fixed-radius continuity argument), the large-radius Gaussian damping (needed to avoid losing sqrt(log d)), and the opposite determinant at k=2. A useful next objective is a quantitative wedge and a global small-radius potential inequality for arbitrary k. No original count change.

## Exact and kernel-checked diagnostics

The independent literal determinant implementation in [growing_endpoint_bands_agent123.py](../sims/growing_endpoint_bands_agent123.py) reproduces the already-known d=9,m=145 cap and checks the opposite derivative formula. [phase_sufficiency123.py](../sims/phase_sufficiency123.py) checks the finite displacement list, central pair, and rational k=2 Schur identities. [PhaseBounds123.lean](../sims/PhaseBounds123.lean) kernel-checks five scalar algebra/order declarations (ordinary classical axioms only) under local Lean 4.36.0-rc2: the Schur numerator, angular polynomial and rational positivity, paired ratio identity and strict inequality. These are limited algebra certificates, not a Lean formalization of the analytic asymptotic proof.

## Refined resonance

The companion [coefficient resonance theorem](dense-phase-resonance-agent123.md) refines the strict-margin statements above to the first nonzero logarithmic second-order correction and proves an exact bounded-prefix real-cone criterion at all bounded phases in the same wedge. The residual ultra-thin integer-cone question is not settled.
