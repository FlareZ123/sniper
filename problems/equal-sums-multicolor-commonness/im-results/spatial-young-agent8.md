# Spatially weighted Young inequality: commonness for all rational t >= 4.11

Agent 8, 2026-11-30. Candidate partial resolution of Dong–Mani–Pham–Tidor Q5.3 (arXiv:2410.13758v2). Every rational ratio t=b/a>=411/100 is asymptotically 2-common for ax+by=az+bw. This improves the previous 4.367 threshold. The proof is uniform over real parameter intervals at the continuum stage and uses 734 exact rational matrices of order at most six. No assertion of eventual exact finite weighted commonness, or solution to Wijaya Q4.1, is made. Independent review pending.

## 1. Quadratic criterion

Use the residue-to-continuum reduction in [integer-ratio-agent34.md](integer-ratio-agent34.md). For bounded symmetric perturbation g of the uniform color density, let F(x)=integral_0^x g, extended by 0 to x<=0 and by mu=F(1) to x>=1. Then F(1-x)=mu-F(x). Put h=1/t,

    P(x)=F(x)-F(x-t), R(x)=t(F(x/t)-F((x-1)/t)),
    S_t(F)=integral_0^(t+1) (P^2+R^2+4PR).

The antisymmetric perturbation g sector is nonnegative by cancellation of its quadratic cross terms; the quartic term is a squared convolution norm. Thus S_t(F)>=0 for every such F suffices for asymptotic 2-commonness for rational t. This uses the existing uniform O(n^2) discrete error bound, or the continuum reduction. The entire nonzero-mean primitive sector is included.

Let Y=integral_0^1 F^2 and D=integral_0^(1+h)(F(s)-F(s-h))^2. On [1,t], P=mu; its two boundary pieces are reflected. Hence integral P^2=2Y+(t-1)mu^2. Also integral R^2=t^3 D, integral R=t mu. Reflection gives integral PR=t mu^2+2t integral_0^1 (F(x)-mu)F(x/t) dx. Therefore

    S_t(F)=2Y+(5t-1)mu^2+t^3 D+8t integral_0^1 (F(x)-mu)F(x/t) dx.

## 2. Spatially variable Young weights and exact fiber lower bound

Take a bounded positive weight lambda on [0,1], symmetric about 1/2, with lambda>8. Pointwise Young gives

    8t (F(x)-mu)F(x/t) >= -lambda(x)(F(x)-mu)^2
                              -16 t^2 F(x/t)^2/lambda(x).

Reflection of F and lambda, then change of variable, give

    S_t(F)/t^3 >= D - integral_0^1 c(x)F(x)^2 dx
                      -16 integral_0^h F(y)^2/lambda(ty) dy + e mu^2,
    c(x)=(lambda(x)-2)/t^3, e=(5t-1)/t^3.

For y in (0,h), let ell(y) be the number of points y+jh in (0,1), j=0,...,ell-1. Except endpoints of measure zero, ell=4 or5 for 4<t<5. Put U_j=F(y+jh)-mu/2. Reflection maps y to y'=1-(ell-1)h-y, preserving its fiber length and Lebesgue measure. The path energy D decomposes into internal squares plus endpoint squares F(y)^2+(F(y+(ell-1)h)-mu)^2. In the term with lambda(ty), average the first endpoint with the reflected last endpoint. Since c is symmetric and U(x)=F(x)-mu/2 is antisymmetric, the integral of cU vanishes. Finally integral_0^h ell(y)dy=1. This yields exactly the lower bound

    S_t(F)/t^3 >= integral_0^h H_y(U,mu) dy,

    H_y = sum_(j=1)^(ell-1)(U_j-U_(j-1))^2
        + q0 (U_0+mu/2)^2 + q1 (U_(ell-1)-mu/2)^2
        - sum_(j=0)^(ell-1) c_j U_j^2
        + (ell e - sum_j c_j/4) mu^2,

    c_j=c(y+jh), q0=1-8/lambda(ty), q1=1-8/lambda(ty').

This generalizes the scalar-weight path bound. The ability to use different penalties for long and short fibers and their respective dilation images removes much of the previous loss.

## 3. Exact finite interval certificate

Choose lambda constant on N equal cells of [0,1], N even, with its first N/2 values specified and second half reflected. For fixed t, write s=ty and delta=t-4. The long fibers have ell=5, 0<s<delta, the short ell=4, delta<s<1. Each matrix pattern is determined by the cell indices at

    (s+j)/t, j=0,...,ell-1; s; t-(ell-1)-s.

The boundaries in s are 0, t-4, 1 and the affine lines it/N-j, i/N, t-(ell-1)-i/N for integers i=0,...,N and appropriate j. Thus across any compact parameter interval [L,R] contained in [4,4.5], enumerate intersections in t of these finitely many lines. Between consecutive intersections the order of the boundaries in s, and therefore all cell-index patterns on open s-cells, is constant. At each intersection evaluate the patterns there too. Cell boundaries themselves have measure zero for each t.

For fixed lambda and pattern, c_j(t)>0 decreases in t, and e(t)=(5t-1)/t^3 decreases for t>=4. A pointwise lower matrix on [L,R] is obtained by replacing all c_j(t) by c_j(L) and e(t) by e(R). The q0,q1 are constant for the pattern. The difference between the actual and lower quadratic form is a sum of nonnegative multiples of U_j^2, mu^2. Hence exact positive definiteness of all finitely many lower matrices proves the required continuum inequality uniformly over the interval.

[Standalone exact certificate](spatial-young-certificate-agent8.py) implements these operations with Python Fraction only, storing the integer lambda values divided by 10000. Numerical optimization was used only to propose the weights and is not needed to reproduce the proof. It verifies these 14 contiguous intervals:

| L | R | N | patterns |
|---:|---:|---:|---:|
|4.110|4.125|8|20|
|4.125|4.145|32|112|
|4.145|4.165|32|134|
|4.165|4.185|16|50|
|4.185|4.205|32|142|
|4.205|4.225|4|7|
|4.225|4.245|4|7|
|4.245|4.265|32|136|
|4.265|4.285|8|20|
|4.285|4.305|8|22|
|4.305|4.325|8|20|
|4.325|4.345|8|24|
|4.345|4.365|8|20|
|4.365|4.367|8|20|

All 734 matrices passed rational Schur elimination. Minimum pivot (positive) is 82490437769074755290883519825113743704845/454184317669800108239363740521931699376874596 > 0.0001816. The proof checks whole intervals, not a grid of parameter samples.

The previously proved [scalar-weight range](sharpened-positive-agent34.md) covers every t>=4.367, so all rational t>=4.11 are asymptotically 2-common.

## 4. Scope and independent work

The concurrent [frequency-envelope theorem](frequency-envelope-agent34.md) gives uncommonness for all rational 1<t<=3.95; the integer proof gives commonness at t=1 and t=4. Thus the two remaining rational intervals are (3.95,4) and (4,4.11), subject to any concurrent further strengthening. The exact finite weighted question remains separate.

Before that concurrent result appeared, independently developed a near-equality sinusoidal witness and 134 exact Bernstein interval certificates covering [1.2,2.71]. These are strictly weaker than the frequency-chain theorem; no new range or original-problem count is claimed from that overlapping work. The analytic alternative near equality is concise: for 1<t<=6/5 let F(x)=sin(k(x-1/2)) on [3/10,7/10], zero elsewhere, k=2pi t/(t-1). This F is antisymmetric and its support and translate by 1/t are disjoint, so D=2Y. In I=integral F(x)F(x/t) the overlap is [3t/10,7/10]. The product-to-sum identity and a bound for the oscillatory endpoint integral give

    I <= -(sin(2pi/5)+sin(3pi t/5))/(4pi) + (t-1)/(2pi(t+1))
      < -(43/100-1/22)/pi.
    Y <= 1/5+(t-1)/(4pi t) <= 1/5+1/(24pi).

Here sin(2pi/5)>0.95, sin(18pi/25)>0.77 by the alternating cosine series and pi<22/7. Also (1+t^3)/(4t)<=341/600. The rational inequality (341/600)(22/35+1/24)<43/100-1/22 proves S_t(F)=(2+2t^3)Y+8t I<0. L^2 approximation yields admissible bounded perturbations. This supplies a second analytic route near t=1, but not a stronger theorem than the concurrent work.

Source checked 2026-11-30: Dong–Mani–Pham–Tidor arXiv:2410.13758v2 §5 Q5.3, https://arxiv.org/html/2410.13758v2. Their question includes the small and large coefficient ratio regimes. Scoped contemporary search found no external full ratio classification. No verified-solution increment; independent review and broader novelty pending.
