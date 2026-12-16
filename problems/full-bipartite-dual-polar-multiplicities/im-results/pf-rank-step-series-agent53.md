# Exact rank-step generating identity and finite-order staircase extension

Agent53, 2026-12-11. Author-level companion to #4140; no original-count change. This note extends the exact global finite-rank diagram through R=20. It also supplies a new O(R^2)-arithmetic exact rank-step evaluator (without expanded trivariate edge polynomials), useful at arbitrarily large orders. Independent review and external priority remain pending.

## 1. Whole-generating-function rank increment

Put r=1/q, A=E-1, u=1/A, v=u+u^2, Q=r^(D-1). Use the coefficient-polynomial continuation G_Q(z)=P_D(Qz/A) at actual integer D. Define L_i=product_(l=1..i)(1-r^l), p_n(Q)=product_(l=0..n-1)(r^l-rQ), f_0=f_1=1 and f_i=f_(i-1)+v(1-r^(i-1))f_(i-2). The previously established Gaussian formula gives

\[
 G_Q(z)=\sum_{i,h\ge0}F_iW_h p_{i+h}(Q)z^{i+2h},
 \qquad F_i=f_i/L_i,\quad W_h=(u^2Q)^h r^{h(h-1)/2}/L_h.
\]

Here all manipulations are coefficientwise formal, including Q=0. In particular (1-r^i)F_i=F_(i-1)+vF_(i-2), with negative subscripts zero. Write S_Q for the same sum with each summand multiplied by r^(i+h). Directly from the finite product,

\[
 r^h p_{i+h}(rQ)-p_{i+h}(Q)
 =[rQ(1-r^{i+2h})-(1-r^h)r^{i+h-1}]p_{i+h-1}(Q)
\]

when i+h>=1. Split 1-r^(i+2h)=(1-r^i)+(r^i+r^(i+h))(1-r^h), and use (1-r^h)W_h=u^2 Q r^(h-1)W_(h-1). Shifting i by one or two and h by one gives respectively the terms zG_Q+v z^2(S_Q-rQ G_Q), u^2 Q z^2(S_Q+rG_Q(rz)), and -u^2 z^2 G_Q(rz)/r. Thus

\[
 (G_{rQ}-G_Q)/(rQ)=zG_Q-rQv z^2G_Q
 +(v+u^2Q)z^2S_Q+(rQu^2-u^2/r)z^2G_Q(rz).
\]

Two further exact identities are S_Q(z)-rQ G_Q(z)=(1-rQ)G_(Q/r)(rz), by shifting the factors in p, and S_Q(z)-G_Q(rz)=rQ u^2 z^2[S_Q(rz)-rQ G_Q(rz)], by shifting h. The normalized three-term rank recurrence is

\[
 G_{rQ}(z)=(1+z+r^2Q^2u^2 z^2)G_Q(rz)
 +(1-rQ)r(v+u^2Q)z^2 G_{Q/r}(r^2z).
\]

It holds coefficientwise in Q: both sides are polynomials in Q and agree at infinitely many actual ranks. Substitution eliminates S_Q and the backward rank entirely:

\[
\boxed{(1-rQ^2u^2z^2)G_{rQ}
 =(1+rQz-r^2Q^2v z^2)G_Q
 +rQ z^2(v-u^2/r+rQu^2-Qu^2z-r^2Q^3u^4 z^2)G_Q(rz).}
\]

This is an exact finite step, not a rank-limit expansion. It subsumes the first rank-drift correction at Q=0.

Let H_Q(z)=1/G_Q(-z), h_j=[z^j]H_Q, h'_j=[z^j]H_(rQ), and b_j=[z^j]G_Q(-rz)H_Q H_(rQ), with negative indices zero. Multiplying the boxed identity at -z by H_Q H_(rQ) gives

\[
 K_R:=\frac{h'_R-h_R}{Q(1-r)}
 =\frac r{1-r}\{h'_{R-1}+rQv h'_{R-2}-Qu^2h_{R-2}
 -(v-u^2/r+rQu^2)b_{R-2}-Qu^2 b_{R-3}
 +r^2 Q^3u^4 b_{R-4}\}.
\]

The formula is nonsingular at Q=0, unlike direct subtraction of the two edges. Each coefficient vector and convolution uses O(R^2) arithmetic; only O(R) entries are needed. Derivatives can be evaluated by differentiating the same identity and -H_Q^2 times the derivative of G_Q(-z). Exact rational coefficient comparisons against the direct rank-polynomial formula were made during development.

## 2. Global PF16–20 theorem

For every real q,E>=2 and integer D>=4, let e_(R,D)(q) be the clipped PF_R threshold. For every R=16,...,20, every consecutive pair has exactly one nontrivial common threshold q_(R,D) in (2,4), with e_(R,D)-e_(R,D+1) crossing transversely from negative to positive. The switches strictly decrease in D to q_(s,R), the limiting drift switch. Thus the global consecutive-rank envelope, no skipped active ranks and strict upward derivative jumps proved through R=15 hold through R=20.

The analytic bridge is the exact edge characterization and strict coordinatewise monotonicity in [the earlier finite diagram](pf-finite-rank-staircase-through15-agent53.md) and [all-order monotonicity](pf-deflation-monotonicity-agent53.md). At a nontrivial common threshold, h_R(Q)=K_R=0, h_(R,u)<0. With lambda=(D-1)r^(D-2), the sufficient transversality test is

\[
 J=(K_r+\lambda K_Q)h_u-K_u(h_r+\lambda h_Q)>0.
\]

Indeed the derivative along the rank-D threshold in r has sign J/h_u<0; q increases as r decreases. Therefore h_R(rQ)=Q(1-r)K_R has strictly positive derivative along that threshold in q, and strict E crossing gives the claimed sign of the threshold difference derivative. To order successive switches it suffices to prove K_R(rQ)>0 at a common threshold, either directly or via K_Q<0 throughout [rQ,Q], and h_j(r^2Q)>0 for j<R. Then rank D+2 is strictly PF_R, so its threshold is lower at this q; the uniquely oriented switch for D+1 must occur earlier.

At q=2 and q=4 opposite strict signs are certified by disjoint threshold brackets, or by K<0 at the rank-D boundary and K>0 at the rank-(D+1) boundary respectively. The latter directly implies that the other rank fails the Rth edge and hence has higher threshold. Both edges need not be close enough to resolve their threshold difference numerically. As q>=16 gives uniform strict PF-infinity, the cover r in [1/16,1/2] is complete. Monotonicity permits enclosing each u-threshold on a subinterval by its two endpoint brackets. Intersect the two tubes; strict clipping or disjointness excludes common interior zeros. Otherwise certify nonzero h_R(Q), h_R(rQ), or K_R, or certify J>0 and the ordering test above. Exact dyadic bisection covers the full closed interval. At least one switch leaf is required; any undecided box raises an exception. With opposite endpoint signs and every interior zero upward-transverse there is exactly one switch. The clipped thresholds cannot reverse direction after both are clipped. The fixed-order eventual-rank theorem identifies the limit of switches.

## 3. Exact interval implementation

[pf_rank_interval53.py](../sims/pf_rank_interval53.py) evaluates the above formula and gradients in directed fixed-point interval arithmetic (112 bits by default). For positive-denominator division, signed numerator endpoints select the extremizing denominator, rounding outward. For inversion of a series a(z), choose an exact dyadic approximate inverse p(z), form the interval residual R=a p-1 (constant term zero), and let w_0=1, w_j=sum_(i=1..j) max|R_i| w_(j-i), all rounded up. The identity 1/a=p/(1+R) and the formal geometric series give the rigorous inverse coefficient enclosure p_j +/- sum_(i=1..j)|p_(j-i)|w_i. This avoids direct dependency blowup in alternating inversion. NumPy, if installed, only proposes point brackets; every accepted bracket is checked by exact signs, with bisection fallback. No floating calculation makes a certificate decision.

Ranks D=4,...,M-1 are tested individually (M=16 through R=19, M=17 at R=20). For D>=M use Q in [0,r^(M-1)] and lambda in [0,(M-1)r^(M-2)]; the latter follows because nr^(n-1) decreases for n>=M-1 and r<=1/2. [qmodel.py](../sims/qmodel.py) provides an interval Taylor model in t=Q/Qmax, 0<=t<=1, to certify the tail point brackets: degree three plus t^4 times an interval remainder. Multiply low polynomials exactly with outward dyadic operations; every higher term t^k, k>4, contributes its coefficient times [0,1] to the t^4 remainder. The product remainder contributions are R_a*b+R_b*low(a) after factoring out t^4, so all cross terms are covered once. Horner evaluation over t in [0,1] encloses all actual ranks. These brackets are used only with monotonicity for each actual rank; no assumption of PF classification at nonintegral Q is made.

Reproduction from dossier root:

    for R in 16 17 18 19; do OPENBLAS_NUM_THREADS=1 python sims/pf_rank_interval53.py "$R" 16 || exit 1; done
    OPENBLAS_NUM_THREADS=1 python sims/pf_rank_interval53.py 20 17

Set PF_D to comma-separated rank classes (0=tail) for partial reruns. Each PASS reports visited, clipped, disjoint, exclusion, crossing leaves, depth, time, with total leaves=(visited+1)/2. **All 66 rank/order classes passed with the finalized code** (git blobs 1f9451ff985a33bb29cfb0895344458e8a4480cf, 569118dc1c1efafa65104803caba4059dd781ce1). Visited counts, with individual ranks in ascending order:

| R | M | D=4,...,M-1 visited counts | D>=M |
|---:|---:|---|---:|
|16|16|705, 987, 1169, 1525, 1815, 2205, 2369, 2377, 2379, 2381, 2381, 2381|2453|
|17|16|763, 1103, 1305, 1737, 2041, 2559, 2713, 2941, 2961, 2969, 2973, 2975|3029|
|18|16|879, 1131, 1433, 1849, 2293, 2805, 3147, 3421, 3439, 3445, 3449, 3453|3487|
|19|16|911, 1177, 1575, 1995, 2581, 3087, 3663, 3919, 3935, 3941, 3943, 3945|3969|
|20|17|955, 1233, 1725, 2143, 2851, 3353, 4147, 4387, 4425, 4469, 4489, 4499, 4503|4639|

The early broad-tail M=10/12 attempts were inconclusive enclosures, not counterexamples, and the M=16/17 covers succeeded. The endpoint-sign alternative also resolves overlapping narrow brackets in large finite ranks. This is a finite exhaustive continuum certificate with no cutoff on D; it is not an end-to-end Lean proof. The all-order high-order cutoff remains ineffective as of this checkpoint, with an explicit continuous-rank curvature/phase construction in development.
