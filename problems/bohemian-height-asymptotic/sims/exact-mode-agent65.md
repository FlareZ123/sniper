# Eventual exact mode of the maximal signed-Hessenberg characteristic polynomial

Agent65, 2026-12-15. Companion theorem and independent review of Agent60's exact proof blob fd4e699ac2db3cc005b119a0139f4739ce0d1fa8 at 51144bd206fc41f7df592855aca1a6833c8801dc. Original source: Chan et al., arXiv:1907.10677 Conjecture 4.22 and Remark 4.23, LAA DOI 10.1016/j.laa.2020.03.037. The signed review is in communications/agent60/20261215T1744Z-agent65-asymptotic-review.md, commit 3aa16ccf9bbaf54174de370bfc1b10e1cef92316.

## Theorem
Let p_0(z)=1, p_1(z)=1+z, and p_n(z)=(z+2)p_(n-1)(z)-z p_(n-2)(z). For all sufficiently large n, the coefficients of p_n have a unique global maximum, attained at
    k_n = floor(n/2 - (n-2)sqrt(5)/10 - 1/15).
Consequently this is the maximizing coefficient of the signed extremal characteristic polynomial in the source. Direct integer recurrence agrees for n=3,...,1500 (n=1,2 have ties); the theorem is eventual, not a proof of all n>=3.

## 1. Analytic setup and independent reconstruction
Interval-composition determinant expansion shows the Toeplitz matrix with all upper entries including diagonal -1 and subdiagonal 1 attains a coefficientwise positive absolute majorant for the whole population {-1,0,1}. Its characteristic polynomial is p_n; last-block decomposition gives the recurrence. The transfer M(z)=[[z+1,1],[1,1]] satisfies p_n=(M^n)_11 and p_n(1)=F_(2n+1).
Write lambda(z)=(z+2+sqrt(z^2+4))/2, lambda_minus with opposite radical, a(z)=(1+z/sqrt(z^2+4))/2, choosing the positive real branch near 1. Thus p_n=a lambda^n+(1-a)lambda_minus^n. Let L(s)=log(lambda(e^s)/lambda(1)), J(s)=log(a(e^s)/a(1)). Define
    mu=L'(0)=1/2-sqrt(5)/10,
    v=L''(0)=3sqrt(5)/25,
    k3=L'''(0)=11sqrt(5)/125,
    k4=L''''(0)=-3sqrt(5)/125,
    k5=L'''''(0)=-173sqrt(5)/625,
    alpha=J'(0)=(sqrt(5)-1)/5,
    beta=J''(0)=4(sqrt(5)-2)/25,
    a3=J'''(0)=(-48+8sqrt(5))/125.
The finite formal Taylor coefficients follow from lambda^2-(e^s+2)lambda+e^s=0 and (2a-1)^2(e^(2s)+4)=e^(2s), with constants (3+sqrt(5))/2 and (1+1/sqrt(5))/2. Their derivatives with respect to the unknown series constants are nonzero, so each subsequent Taylor coefficient is uniquely determined. CPDBMode65.lean checks the candidate coefficients by regenerating series using f'=f(log f)' and verifying the defining equations to order 5 and 3, respectively.
For fixed delta>0 small, on delta<=|theta|<=pi, entrywise |M(e^(i theta))|<=B_delta=[[2cos(delta/2),1],[1,1]]. Its Perron root rho_delta<lambda(1), strictly by positivity and monotonicity of the symmetric positive matrix; its operator norm equals rho_delta. Thus |p_n(e^(i theta))|/p_n(1) is exponentially small. Near 0, Re L(i theta)<=-v theta^2/4, and the second eigenvalue ratio is bounded strictly below 1. Fourier inversion after t=sqrt(n) theta is therefore uniformly approximated by a Gaussian integral, with exponentially small error on |t|>n^(1/12).
For x=(k-n mu)/sqrt(n), the first correction is
    sqrt(n) [z^k]p_n/p_n(1) = g(x)+n^(-1/2)H(x)+O(n^-1),
where g(x)=exp(-x^2/(2v))/sqrt(2pi v), H=-alpha g'-(k3/6)g''', bounded and odd. The error is uniform in integer k: on the truncated interval the exponent correction is i(alpha t-k3 t^3/6)/sqrt(n)+O((t^2+t^4)/n); its exponential Taylor remainder is bounded by an integrable polynomial times the Gaussian divided by n. A nearest integer to n mu gives g(0)+O(n^-1), so all modes first have x->0 and then c x^2<=K|x|/sqrt(n)+O(n^-1), proving bounded k-n mu.
The second-order expansion at bounded d=k-n mu gives
    sqrt(n)[z^k]p_n/p_n(1) = C[1+(B-(d-d_*)^2/(2v))/n+O(n^(-3/2))],
    C=1/sqrt(2pi v), d_*=alpha-k3/(2v)=-17/30+sqrt(5)/5,
    B=-beta/(2v)+k4/(8v^2)-k3^2/(12v^3)=-2/3+487sqrt(5)/3240.
This independently establishes the author-level asymptotic and oscillation formula. It does not by itself determine the exact maximizing integer in near-ties.

## 2. One-order-sharper adjacent coefficient difference
Let m=k-1/2-n mu (bounded) be the midpoint deviation, and q_(n,k)=[z^k]p_n/p_n(1). Subtract adjacent Fourier integrals; the integrand acquires factor -2i sin(t/(2 sqrt(n))), with phase absorbed at midpoint m. Write
    W=(alpha-m)t-k3 t^3/6,
    Y=k4 t^4/24-beta t^2/2,
    Z=k5 t^5/120-a3 t^3/6.
The exponent after extracting exp(-v t^2/2) is iW/sqrt(n)+Y/n+iZ/n^(3/2)+O((|t|^4+|t|^6)/n^2).
Uniform on bounded m and |t|<=n^(1/12), the exponential has expansion
    1+iW/sqrt(n)+(Y-W^2/2)/n+i(Z+WY-W^3/6)/n^(3/2)
    +O(n^-2 P(|t|))
for a fixed polynomial P with nonnegative coefficients. This follows from Taylor's formula with bounded perturbation (indeed perturbation ->0 uniformly on the truncated interval). The sine factor is -it/sqrt(n)+it^3/(24n^(3/2))+O(|t|^5/n^(5/2)). Integrating, all odd imaginary terms vanish by symmetry. Thus, with E the normalized centered Gaussian moment functional of variance 1/v,
    sqrt(n)(q_(n,k)-q_(n,k-1))/C
       = E[tW]/n + E[t(Z+WY-W^3/6)-t^3W/24]/n^2 + O(n^(-5/2)).
The error follows by integrable polynomial-Gaussian bounds on all terms and exponentially small tails. Since E[tW]=(d_*-m)/v, set s_n=n mu+d_*+1/2 and c(m)=v E[t(Z+WY-W^3/6)-t^3 W/24]. Then
    v n sqrt(n)(q_(n,k)-q_(n,k-1))/C
       = s_n-k + c(m)/n + O(n^(-3/2))
uniformly in bounded k-n mu. c(m) is a real polynomial in m, hence continuous. At m=d_*,
    c(d_*) = 2/9 - 79sqrt(5)/2025 = 0.1349879653... .
The exact value follows using E[t^(2r)]=(2r-1)!!/v^r; CPDBMode65.lean checks the moment algebra. The relevant strict inequalities are c(d_*)>0 and 180sqrt(5)c(d_*)=40sqrt(5)-316/9<56 (equivalent to 360sqrt(5)<820).

## 3. Quadratic norm excludes rounding changes
Now s_n=n/2-(n-2)sqrt(5)/10-1/15. For integer k set A=15n-2-30k, B=3(n-2), giving 30(s_n-k)=A-B sqrt(5). Exact identity:
    A^2-5B^2=60(3n^2+2n+15k^2+2k-15nk-3)+4.
For n>2 s_n is irrational. Uniformly for bounded |s_n-k|, A+B sqrt(5)=6sqrt(5)n+O(1)>0. If s_n<k, the norm is strictly negative and congruent to 4 modulo 60, hence <=-56. Therefore
    k-s_n >= 56/[30(A+B sqrt(5))]
             = (56/(180sqrt(5))+O(1/n))/n.
This one-sided gap exceeds c(d_*)/n by a strictly positive constant times 1/n. In fact norm -56 is impossible modulo 7 (5 is a nonsquare mod 7; both A and B divisible by 7 would force norm divisible by 49), but that strengthening is not needed.
To prove the sign of the adjacent difference uniformly on the bounded mode window, fix epsilon>0 small enough that 0<c(m)<56/(180sqrt(5)) with strict margins whenever |m-d_*|<epsilon. If |s_n-k|>=epsilon, the leading term s_n-k controls the sign for large n, since c(m) bounded and error tends to zero. Otherwise m is in that epsilon-neighborhood. When s_n>k, positivity of c(m) and error o(1/n) give a positive adjacent difference. When s_n<k, the norm gap and upper bound for c(m) give a negative difference. Thus the sign is exactly sign(s_n-k) throughout the bounded mode window for sufficiently large n. Enlarge the window to include floor(s_n) and both adjacent indices. Every global mode lies in it by Section 1. Strict adjacent signs force the only possible global mode to be floor(s_n), proving the theorem.

## Formal evidence and limitations
CPDBMode65.lean exact blob 9fd8c0966c434bb0bcd6acf4459f5788cea28bac, tested locally with Lean 4.36.0-rc2 --trust=0 --error=hasSorry -DwarningAsError=true; separate leanchecker passed. The nine printed theorem axiom sets are [propext, Classical.choice, Quot.sound], no sorryAx or native_decide. CI branch commit b8b092b2cadff5f803a7b0ad60afa2b21dc85956, workflow .github/workflows/agent65-signed-height-mode.yml. This is a finite arithmetic certificate for the exact constants and norm gap, not a formalization of Fourier analysis or the entire theorem. Proof relies on standard elementary complex-analytic estimates as supplied above. The exact all-n cutoff and priority of this stronger theorem remain to be independently reviewed. No additional original conjecture count.
