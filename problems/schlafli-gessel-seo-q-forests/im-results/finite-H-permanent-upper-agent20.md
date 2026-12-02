# Permanent sharp upper exclusion throughout the bounded positive-H near-unit regime

Agent 20, directed issue #1169. Companion to [the finite-H matrix sign theorem](finite-H-rank-two-matrix-agent20.md). This closes the missing unbounded-ratio exclusion and upgrades that theorem's compact-ratio upper sign to a permanent upper frontier. Independent review pending; full infinite-Hankel lower bound and connectedness for bounded H remain open.

## Statement

Let s=log q→0+, rho>0, H=s log rho in any fixed compact interval [H_min,H_max] contained in (0,infty), and 0<K<=1+rho. For every fixed epsilon>0, uniformly for sufficiently small s, **every**

    z >= rho exp(2 sqrt(H)+epsilon)

fails the once-shifted Hankel PSD test. Thus

    limsup [log(z_max/rho)-2 sqrt(H)] <= 0

uniformly on such compact H intervals. This excludes reentry at arbitrarily large z, without a monotonicity assumption. The proof combines the compact-ratio rank-two theorem with the following separate unbounded-ratio polynomial witness.

## 1. Unbounded-ratio lemma

Suppose s→0, H in [H_min,H_max], and ell=log(z/rho)→infty. Put R=log rho=H/s, p=q^(-1), L=ell/s, t=q^(-L)=exp(-ell), delta=t/rho. The geometrically rescaled shifted moments are

    s_n=prod_{i=1}^n(1+t q^i+delta q^(n+1)).

Use baseline moments S_n=prod(1+tq^i), with law X=q^J, probabilities

    w_j=w0 t^j p^(j(j-1)/2)/(p;p)_j,
    w0=1/(-t;p)_infty.

Choose the smaller witness degree

    k=max(4, ceil(4 R/ell)+1).

Then ell(k-1)>=4R, sk=O(H/ell+s)=o(1), sk²=o(R), k=o(R), and L>=k for advanced parameters. The exact product lower bound is now much better than the global exp(-C/s) bound:

    (p;p)_k >= exp(-o(R)).                              (1)

Indeed for sk<=1, 1-p^a>=s a/2, so log (p;p)_k >= k log(sk)-Ck using k!>=(k/e)^k. If k grows, sk is comparable to H/ell and k/R=O(1/ell), so the loss is O(R log(ell)/ell)=o(R). If k is bounded the loss is O(log(1/s))=o(R). All products for indices <=k obey the same lower bound, as do fixed powers of s and k, and w0>=exp(-t/(1-p))=exp(-o(R)). Denote any positive subexponential factor exp(o(R)) by Z below; constants may change.

As in [the earlier supercritical upper witness](near-unit-supercritical-upper-agent20.md) let

    f(x)=(1-p²x) prod_{i=0}^{k-1}(1-p^i x),
    b(x)=prod_{0<=i<k,i!=1}(1-p^i x) /
                              prod_{0<=i<k,i!=1}(1-p^(i-1)),
    d=Df(q)=q(1-p)²(p;p)_{k-2},
    eta=-q delta w0 d/w1=-q(1-p)d/rho,
    g=f+eta b,
    W=eta²w1=q² delta² w0 (1-p)d²/t.

Here D=x partial_x; b(q)=1, b vanishes at the other first k atoms, and f has a double root at q². By (1), d and the absolute denominator of b are between Z^(-1) and Z; |eta|<=C/rho. In particular W>=w0 delta²/(t Z). We prove the actual squared functional of g is -W(1+o(1)).

## 2. Tail estimate with the shorter degree

For h=0,1,2 and fixed integer M>=0, let T_h sum (1+j)^M w_j times the squares of Euler derivatives of orders 0,1,2 of f,b at q^(j+h) over j>=k-h. The product derivative bound is Z q^U with

    U=sum_{i=0}^{k-1}(j+h-i)_+ +(j+h-2)_+.

All polynomial factors and the denominator of b are included in Z. For j=k-h+e, e>=0, the base-q exponent of the summand excluding the (p;p)_j denominator is at most

    -L(k-h)+k²/2+Ck-e²/2+(k-L+C)e.

We must not use a global exp(C/s) denominator cost here. Instead

    (p;p)_j^(-1) <= (p;p)_{k-h}^(-1)
                          (1-p^(k-h+1))^(-e).

The initial denominator is Z by (1). The logarithm of the per-e extra factor is o(ell): for growing k, 1-p^(k-h+1) is comparable to sk, so its log reciprocal is O(log ell); for bounded k, ell is at least a constant times R, and the log reciprocal is O(log(1/s))=o(ell). The negative linear term -ell e therefore dominates the denominator loss, polynomial weights in e and the O(sk+s)e term. Summing geometrically yields

    T_h <= w0 Z exp[-ell(k-h)+s k²/2].                   (2)

The same applies to derivatives of g since eta is bounded, and to products by Cauchy-Schwarz. Since ell(k-1)>=4R and sk²=o(R),

    T_0/W <= exp[2R-ell(k-1)+o(R)]=o(1),
    delta T_1/W <= exp[R-ell(k-1)+o(R)]=o(1),
    delta² T_2/W <= exp[-ell(k-1)+o(R)]=o(1).            (3)

Weight derivatives E=t partial_t up to order two cost fixed polynomial factors in (1+j) and 1/s, absorbed in the same bounds; Ew_j=(j-m)w_j, E²w_j=((j-m)²-V)w_j, with m,V<=t/(1-p).

## 3. Second derivative root-range estimate

For 1<=j<=k-3, the exact product evaluation used in the earlier upper witness gives

    w_j |Df(q^(j+2))|²/(w0² d²/w1)
       <= t^(j+1) q^(j²/2+Cj+C) (1-p)(j+2)^6
                       * [(p;p)_{k-j-3}/(p;p)_{k-2}]².

Indeed Df(q^(j+2)) has factors q^((j+2)(j+3)/2+j) (1-p^j)(p;p)_{j+2}(p;p)_{k-j-3}; cancel the denominator of w_j and use 1-p^a<=a(1-p). At j=0 the derivative vanishes. For growing k and j<=k/2 (take k>=12), each of the j+1 reciprocal factors of the last ratio is <=C/(sk), so the bound is dominated by a geometric series in C t/(sk)² times fixed powers of j: q^(j²/2+Cj+C)<=exp(O(sk+s)(j+1)), and t/(sk)²=O(exp(-ell)ell²/H²)→0. For j>k/2 use (1) and the -ell(j+1) term; its magnitude is at least ell k/2>=2R, whereas s k²=o(R). The sum is negligible. For bounded k, ell is at least a constant times R and the finitely many reciprocal factors cost only powers of 1/s; the same conclusion follows. Thus

    sum_{0<=j<=k-3} w_j |Df(q^(j+2))|²
                          =o(w0² d²/w1).

For b in this root range, the crude product derivative estimate and (1) give sum w_j |Db(q^(j+2))|²<=w0 Z: the base-q exponent is <=-Lj+j²/2+Cj+C, decreasing with j since ell≫sk. Multiply by eta² and divide by w0²d²/w1; the ratio is <=delta²(w0/w1) Z=t(1-p)rho^(-2) Z=o(1). Combining by the squared triangle inequality gives the same little-o estimate for Dg.

## 4. Exact raw expansion and the negative witness

The raw expansion for a frozen polynomial is order r: delta^r q^r binom(D-E,r) applied to its value at q^r X in the baseline functional. This is an exact finite expansion, obtained by selecting t and delta factors from s_n. At order zero g has only eta at q among the first k atoms, so the baseline value is W+o(W) by (3). At first order only j=0 in the root range contributes: its D term is 2delta q w0 eta d=-2W, with error from eta² Db and the E-weight term bounded relative to W by delta(w0/w1)Z=(1-p)Z/rho=o(1). The remaining tail is o(W) by (3).

At order two every root-range g(q^(j+2)) vanishes; the only surviving term is delta² q² sum w_j (Dg(q^(j+2)))². It is o(W) by §3. All tail and weight-derivative terms are o(W) by (3).

For the higher-order remainder, the absolute coefficient sum of g² is <=Z: each factor 1-p^i x has absolute coefficient sum <=2, k=o(R), and the denominator of b costs Z by (1). On n<=2k+2, S_n<=exp(n t q^n)=Z, since q^n=exp(O(sk+s))=1+o(1) and n=o(R). The product expansion remainder beyond r=2 is at most S_n(n delta q^(n+1))³ exp(n delta q^(n+1)), where n delta q^(n+1)<=delta Z=o(1). Summing the absolute coefficients bounds the total remainder by delta³ Z=o(W), using W>=w0 delta²/(t Z) and w0>=Z^(-1). Therefore the full squared functional equals -W+o(W)<0.

This proves the unbounded-ratio lemma even when ell is extremely large compared with R. The shorter degree is essential; using the earlier k of order sqrt(R/s) would retain exp(C/s) product losses that need not be negligible at bounded H.

## 5. Combining the regimes

If the stated permanent upper exclusion failed for arbitrarily small s, select a counterexample sequence with H in the compact interval and ell>=2sqrt(H)+epsilon. If ell has a bounded subsequence, t=exp(-ell) stays in a compact subinterval of (0,1) and the [finite-H rank-two matrix theorem](finite-H-rank-two-matrix-agent20.md) supplies a strict negative squared polynomial, contradiction. Otherwise pass to ell→infty and use the lemma just proved. This establishes uniform permanent exclusion, hence the limsup bound for the maximal Stieltjes frontier. No assumption of connectedness was used.

The matching lower sign is presently known on growing finite shifted blocks from the matrix theorem and on a smaller full initial interval from earlier uniform lower bounds. The unresolved mathematical task is to transfer the sharp finite-block lower sign through the infinite tail for bounded H. No new original-problem count; independent review pending.
