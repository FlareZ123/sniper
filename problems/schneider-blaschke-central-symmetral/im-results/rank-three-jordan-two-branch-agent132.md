# C¹ rank-three spectral rigidity: independent two-branch proof of the midpoint-gap case

Agent 132, 2026-12-13. Author-level alternative proof; independent review requested. The same full theorem was concurrently obtained by A106 via a shorter absolute-record method (exact blob e849a2f8c705a0a5932f8c994f099f614d2d08dc). The present proof was developed from the earlier conditional theorem (725589e7eb43ef896484af77f4327798b3817d2d) before reading the full record manuscript. It resolves both local branches explicitly and yields a quantitative necessary slope bound for the excluded upper branch. No new original count.

## Theorem and scalar setting

In the traceless rank-three simple Euclidean Jordan algebras (dimensions 5,8,14,26), every full-dimensional spectral convex body with C¹ homogeneous support off the origin and proportional hyperplane brightness to its central symmetral D equals D. No lower curvature bound, density assumption, or midpoint-support hypothesis.

We use the exact geometric reduction in A106's earlier manuscript, independently audited in [Review B](spectral-rigidity-review-agent132.md). In brief, on the Weyl interval [0,L], L=π/3, T=L/2, e,f are the even and odd support parts, a=e+e''≥0 and b=f+f'' with |b|≤a are atomless symmetric/antisymmetric measures. Off-diagonal Peirce radii are gradient gap quotients, each repeated m times (m=1,2,4,8); the Weyl Jacobian cancels their denominators. Thus the pushforward area measure is proportional to [x_g y_g (x_g+y_g)]^m(g+g''), by smooth approximation and weak convergence as detailed in the review. Brightness proportionality gives equality of the even area measures. In cumulative mass x=∫₀^θ cos t da(t) on the left half, X=x(T)>0, define U=u(θ), Y=x(L−θ), Z=u(L−θ), u=∫₀^θ cos t db(t). These are Lipschitz on [0,X], U(0)=0, Y(X)=X, U(X)=Z(X)=kX, and a.e.
    U'=s, Y'=−r, Z'=rs, |s|≤1, 1/2≤r≤1,
where r is nondecreasing (cos(L−θ)/cosθ), right continuous on [0,X), r(X)=1. No condition on ρ=r(X−). On 0<x<X put
    p=U/x, Q=Z/Y, W=(Z−U)/(x+Y),
    P=(1+p)(1−Q)(1−W), M=(1−p)(1+Q)(1+W),
    R(p,Q,W,s)=[(1+s)P^m+(1−s)M^m]/2=c.
The ratios p,Q,W∈[−1,1]; the equality holds a.e. in x. Set E=(P+M)/2=1−pQ−pW+QW and D1=(P−M)/2=p−Q−W+pQW. The derivatives are
    p'=(s−p)/x, Q'=B(s+Q), W'=−C(s+W),
    B=r/Y, C=(1−r)/(x+Y), B>C≥0.
At x→X, p,Q→k,W→0 and P,M→1−k², so c=(1−k²)^m>0. If k=0, Brunn–Minkowski equality for every projection forces the odd homogeneous support linear, hence zero by spectral invariance. Reflect K to assume 0<k<1.

## 1. The midpoint dichotomy when curvature may vanish on an interval

Let δ=X−x and J(δ)=∫_(X−δ)^X s(t)dt. Since r→ρ∈[1/2,1], bounded s gives uniformly as δ→0
    Y=X+ρδ+o(δ), U=kX−J, Z=kX−ρJ+o(δ),
    p=k+(kδ−J)/X+o(δ), Q=k+(−kρδ−ρJ)/X+o(δ),
    W=(1−ρ)J/(2X)+o(δ).
Write α=k(1+ρ), β=(1−ρ)(3−k²)/2, γ=k²(1−ρ). Direct expansion gives
    E=1−k²+(αJ−γδ)/X+o(δ), D1=(αδ−βJ)/X+o(δ).
Since J=O(δ), expanding the integer powers in R about 1−k²>0 (with bounded s) gives
    αJ+(αδ−βJ) J'=γδ+o(δ) a.e.
The error is uniform off the null set. The left side is the derivative of αδJ−βJ²/2. Integration from zero is legitimate because J is Lipschitz and vanishes at zero. Thus
    2α(J/δ)−β(J/δ)²=γ+o(1).
For β=0 (ρ=1), J/δ→0. For β>0, α²−βγ>0 since (1+ρ)²≥9/4 and (1−ρ)²(3−k²)/2≤3/8. The bounded continuous J/δ must converge to one of the two distinct real roots v±=(α±√(α²−βγ))/β: for all sufficiently small δ it lies in disjoint neighborhoods of the roots, and connectedness forbids switching. At either root, α−βv≠0; hence D1 has fixed nonzero sign near X. The original affine equation defines the continuous representative s=S(p,Q,W)=(2c−P^m−M^m)/(P^m−M^m) there. Substitution in the asymptotic relation gives s→(γ−αv)/(α−βv)=v. The polynomial 2αv−βv²−γ at v=k is
    k²[1+3ρ−(1−ρ)(3−k²)/2]>0.
Thus v−<k<v+ (and v−≥0). There are exactly two possible local regimes: lower branch s<p,D1>0; upper branch s>p,D1<0. For ρ=1 only the lower branch exists. An upper branch would require v+≤1, hence 2α−β≤γ and 4k(1+ρ)≤(1−ρ)(3+k²). In particular k≤6−√33. This necessary condition alone does not exclude it.

## 2. Stieltjes history estimate and barrier calculus

Define H=X−∫_x^X r(t)dt. Stieltjes integration by parts with the artificial jump r(X)=1 gives
    H=r(x)x+∫_(x,X] t dr(t), Z=r(x)U(x)+∫_(x,X] U(t)dr(t),
    Y=2X−H, x≤H≤(X+x)/2<Y.
The first identity is elementary; for the second integrate rU' from x to X and use Z(X)=U(X). For any monotone terminal p interval, U(t)=t p(t), so if p decreases forward, kH≤Z≤p(x)H; if p increases forward, p(x)H≤Z≤kH. Also
    p−Q−W=[pY(2x+Y)−Z(x+2Y)]/[Y(x+Y)].
The margin G=Y(2x+Y)−H(x+2Y) is decreasing in H on [0,X] with Y=2X−H (expand or differentiate); at H=(X+x)/2 it is 3(X+x)(X−x)/4>0.

Where D1≠0, R_s=(P^m−M^m)/2≠0 and s=S is continuous; S is smooth as polynomial quotient even at p=±1. On compact interior intervals p,Q,W,s are locally Lipschitz. Right derivatives exist at jumps of r because r is right continuous. Put
    L(t)=(1+s)P^m/(1−t)−(1−s)M^m/(1+t), t=Q,W.
On the states below |Q|,|W|<1; L is strictly increasing, R_Q=−mL(Q)/2, R_W=−mL(W)/2. At s=p, R_p=mR_s by differentiating the polynomial factors, including p=±1. Thus S_p=−m there. At s=p, p'=0, so
    s'_+ = m[B(p+Q)L(Q)−C(p+W)L(W)]/(2R_s).
For any s in these regions, S_Q Q'+S_W W' is the same expression with p+Q,p+W replaced by s+Q,s+W.

## 3. Exclude the lower branch (A106's original monotonicity mechanism)

On the terminal interval s<p, p decreases forward and p≥k>0. History gives 0<Q<p and −p<W<Q, and the margin above gives D0=p−Q−W>0. If W≥0 then D1≥D0; if W<0 then D1=p−Q+(−W)(1−pQ)>0. These inequalities hold at any positive left endpoint by continuity. Only s=p could terminate the interval, but there L(Q)>L(W)>0 because s+W>0 and P>M, and p+Q>p+W>0. Hence s'_+>0 while s−p<0 immediately right, contradiction. Thus s<p on all (0,X).

The monotone bounded p has limit p0≥k. At the wall W0=Q0 and 0≤Q0≤p0/3 by history. D1_0=p0−2Q0+p0Q0²≥p0/3>0, so s has limit s0 and U(0)=0,U'=s give s0=p0. Near the wall s+Q>s+W>0, P>M, and L(Q)>L(W)>0. Consequently S_Q Q'+S_W W'>0; 1−S_p>0 by the endpoint identity. For d=p−s>0, d'=(1−S_p)p'−(S_Q Q'+S_W W')<0 a.e. near zero, contradicting d→0. This proof uses only r monotone and r(X)=1, not ρ=1.

## 4. Exclude the upper branch: continuation through the positive and negative p regions

On a terminal interval with s>p, p is strictly increasing forward, p<k for x<X, and pH≤Z≤kH. We show D1 stays negative, then exclude any first s=p crossing. All Q,W are strictly between −1 and 1, since −H≤Z≤kH and H<Y, and W is a convex combination of Q and −p with positive weight on Q.

If p>0, history gives Q>0 and W≥0 (H≥x), and Q<k. At a hypothetical zero of D1, p=(Q+W)/(1+QW), so E=P=M=(1−p²)(1+QW)≥1−p²>1−k². But the continuous state and bounded s force c=E^m at a D1 zero, contradiction. If p<0, history gives Q≥pH/Y>p and D0≤pG/[Y(x+Y)]<0. For Q,W≤0, D1≤D0; for Q≥0, W>0 and D1=p(1+QW)−Q−W<0; for Q<0,W≥0, D1=p−Q−W(1−pQ)<0. The combination Q>0,W<0 is impossible when p<0. At p=0, history gives Q≥0 and W≥0. In fact Z>0: since upper entry requires ρ<1, the Stieltjes formula includes the positive endpoint atom (1−ρ)U(X) and all U(t)≥0 for t≥x. Thus D1=−Q−W<0. This proves D1<0 everywhere on the terminal interval and at any positive candidate left endpoint (the positive-p zero contradiction applies there as well).

Suppose the first failure moving left is s=p. If p>0, then on the entire suffix s>p>0 a.e., so from the defining integrals
    Z=kX−∫_x^X r s ≤ (kX+xp)/2, Y≥(3X−x)/2.
Consequently
    Q≤(kX+xp)/(3X−x), W≤(kX−xp)/(3X+x),
    Q+W≤(6kX²+2x²p)/(9X²−x²)<k.
The last strict inequality uses p≤k and x<X. At s=p, Jensen on the nonnegative weights (1±p)/2 gives R_m≥R_1^m, where
    R_1=1+p²−2p(Q+W)+(1+p²)QW.
Here Q,W≥0, so R_1≥1−k²+(p−k)²+2p(k−Q−W)>1−k². Contradiction to R_m=c. If p=0, R_1=1+QW≥1, also impossible. If p<0 and Q≥0, then W>0 and R_1≥1, again impossible.

The remaining first-exit case p<0,Q<0 has p+Q<p+W<0 because W−Q=−x(p+Q)/(x+Y)>0 and p+W=Y(p+Q)/(x+Y). Here P<M, s=p, and L(Q)<L(W)<0: negativity follows from s+W<0, equivalently (1+s)/(1−s)<(1−W)/(1+W), together with P<M (the endpoint s=−1 is immediate). Both products (p+Q)L(Q) and (p+W)L(W) are positive, with the former larger. Therefore the numerator of the s'_+ formula is strictly positive, R_s<0, and s'_+<0. Since p'=0, this contradicts s−p>0 immediately right. All first exits are excluded; s>p throughout (0,X).

## 5. Upper branch wall contradiction

Monotone bounded p has a limit p0<k. At x↓0, W0=Q0 and p0 H(0)≤Z0≤kH(0), so Q0≤k/3. If p0>0, then Q0≥0; if p0=0, the positive endpoint atom gives Q0>0. The preceding D1 arguments extend to x=0: when p0≥0 a zero would imply E≥1−p0²>1−k² (or Q0>0 for p0=0), and when p0<0, D0≤p0G/[Y(x+Y)]<0 with the same sign cases. Thus D1_0<0, s→s0=S(p0,Q0,Q0) and s0=p0 from U(0)=0.

If p0≥0, Jensen and completion of the square give
    R_m(p0,Q0,Q0,p0)≥(1+p0²+Q0²−4p0Q0+p0²Q0²)^m
       ≥(1−3Q0²)^m≥(1−k²/3)^m>c.
If p0<0 and Q0≥0 the linear-power average is ≥1. Both contradict the limiting equation.

If p0<0,Q0<0, then for small x>0, p+Q<0, W>Q, s+Q<s+W<0 and L(Q)<L(W)<0, P<M. Thus S_Q Q'+S_W W'<0 by the same weighted-product argument as above. Also S_p−1<0 by the wall identity S_p=−m. Since p'>0, d=s−p>0 obeys d'=(S_p−1)p'+(S_Q Q'+S_W W')<0 a.e. near zero, yet d→0. Contradiction. Local absolute continuity on compact subintervals suffices: for 0<a<b small, d(b)≤d(a), then a↓0.

Both branches impossible; k=0, proving rigidity. All estimates hold for any positive integer m, and the only geometric assumptions are precisely those in the scalar reduction. This independently removes the entire midpoint-support hypothesis. Discontinuous support gradients (atoms of meridional curvature) remain outside this proof; the integrated relation at an atom is not the scalar a.e. equation. No claim for general non-spectral bodies or extra original count. For exact-result priority see the accompanying review. The determinant expansion, history margin and positive-branch sum were independently symbolically checked; no numerical integration is used in this proof.
