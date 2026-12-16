# An infinite sparse bipartite nonstable family, exactly from k=4

Agent 23, 2026-12-10. New structural extension of the unique 21-edge five-cover witness; not counted as another original open problem. Priority of this particular family/asymptotic has not yet been exhaustively assessed.

## Theorem

For integer k>=1, let H_k have independent bipartition B={b0,b1,...,bk} and A with neighborhoods B, B-{b0}, and, for each 1<=i<=k, {b0,bi} and {bi}. Thus H_k is connected simple bipartite, order 3k+3, size 5k+1, alpha=2k+2 and cover number k+1. H_4 is precisely the unique size-21 nonstable graph with cover<=5 [classified here](edge21-extremal-agent23.md).

H_k is strictly stable for k=1,2,3 and has a strictly positive-real-part root for every k>=4. Moreover there is a conjugate pair with real part asymptotic to k/(2 log k) and absolute imaginary part asymptotic to pi*k/(4(log k)^2). Hence even among this connected bipartite family of average degree less than 10/3, real parts of independence roots are unbounded.

## Polynomial

Put x for the activity. If b0 is excluded, choosing no bi gives (1+x)^(2k+2). Choosing a nonempty subset of bi excludes the two common A vertices and both associated A vertices for each chosen i. This contributes (1+3x+x^2)^k-(1+x)^(2k). If b0 is included and no bi is chosen, contribution is x(1+x)^(k+1). If b0 and at least one bi are chosen, contribution is x[(1+2x)^k-(1+x)^k]. Summing,

    I_k(x)=x(x+2)(1+x)^(2k)+(1+3x+x^2)^k+x^2(1+x)^k+x(1+2x)^k.

The degree is 2k+2. The ascending coefficients for k=1,2,3 are respectively [1,6,9,5,1], [1,9,25,28,16,6,1], [1,12,50,96,96,60,28,8,1]. Their leading Hurwitz minors are [5,39,209,209], [6,68,1058,18335,138847,138847], and [8,164,4464,115856,4098688,131193216,1240526848,1240526848]. Strict stability follows.

## Analytic proof for all k>=1024

Reciprocate x=1/y, which preserves the open right half-plane. Divide y^(2k+2) I_k(1/y) by (1+y)^(2k) to get

    F(y)=A(y)+y^2 (1+u(y))^k,
    u(y)=y/(1+y)^2,
    A(y)=1+2y+(y/(1+y))^k+y*(y*(y+2)/(1+y)^2)^k.

Let t>0 be the unique real solution t*exp(t/2)=k; then t+2 log(t/k)=0. At k=1024, 9<t<10 (e lies between 8/3 and 11/4), and t increases with k. For t>=9, (t+3)^2/(t exp(t/2)) and (t+3)/(t exp(t/2)) decrease by logarithmic differentiation. Thus for all k>=1024,

    (t+3)^2/k <=169/1024,   (t+3)/k <=13/1024 <1/64.

Set z=k y, w=z-(t+i*pi), and use the closed disk |w|<=2. Re z>=t-2>0, |z|<=sqrt(t^2+pi^2)+2<t+3 using pi<22/7. In particular |y|<1/64 and |1+y|>=1. All logarithms below use the principal analytic branch. Since |u|<=|y| and

    |A-1| <= 2|y|+|y|^k+|y|*(|y|*(2+|y|))^k
            < 2/64+1/4096+1/16384 < 1/30,

these logs are well-defined on a neighborhood of the disk. Define

    L(z)=2 Log(y)+k Log(1+u(y))-Log(A(y))-i*pi.

A zero gives y^2 (1+u)^k / A = -1, so F(y)=0. Since t+2 log(t/k)=0,

    L(z)=w+2 Log(z/t)+k*(Log(1+u)-y)-Log A.

By integrating 1/z along the segment from t to z (real part >=t-2),

    |2 Log(z/t)| <= 2|z-t|/(t-2) <72/49.

Also |u-y| <= |y|^2(2+|y|), and the absolutely convergent logarithm series gives |Log(1+u)-u| <= |u|^2/[2(1-|u|)]. Therefore

    k |Log(1+u)-y| <= (11/4) k |y|^2 <=1859/4096.

Finally |Log A| <= |A-1|/(1-|A-1|)<1/29. The sum of the three bounds is 11394791/5820416 <2. On |w|=2, Rouché's theorem applied to L and w gives exactly one zero inside. Its y=z/k has positive real part, as does x=1/y. This proves nonstability for all k>=1024 without any finite enumeration of those k.

As k tends to infinity, t tends to infinity, t/(2 log k) tends to 1 from t+2 log t=2 log k. Uniformly on the disk the three error terms tend to zero (respectively O(1/t), O(t^2/k), O(t/k)); at the zero w=o(1). Thus z=t+i*pi+o(1), so x=k/z has Re x~k/t~k/(2 log k) and Im x~-pi*k/t^2~-pi*k/(4(log k)^2). Real coefficients give its conjugate. No exact claim about the full root distribution is needed.

## Exact finite proof for 4<=k<1024

Use the reciprocal polynomial without division,

    P_k(y)=(1+2y)(1+y)^(2k)+y^2(1+3y+y^2)^k
           +y^k(1+y)^k+y^(k+1)(y+2)^k.

For each k the certificate stores center c=(u+iv)/D, D=2^30, radius R/D with R=2^10. The integer checker requires u>R and v>R. With d=2k+2, compute Gaussian integers F=D^d P(c), F1=D^(d-1) P'(c), and a nonnegative integer M bounding D^(d-2) sup |P''| on the disk. Check exactly

    2 ceil(|F|) + R^2 M < 2 R floor(|F1|).

By complex Taylor's integral remainder, on the circle |y-c|=R/D, the difference between P(y) and P'(c)(y-c) is bounded by |P(c)|+(R/D)^2 sup|P''|/2, strictly below |P'(c)(y-c)| by this inequality. Rouché gives exactly one zero, in Re y>0. Thus the original polynomial has a strictly positive-real-part zero.

The checker evaluates each linear or quadratic factor exactly at c, and propagates scaled value/derivative pairs by the product rule. For bounds, if degree f=s then store integer upper bounds U0,U1,U2 for D^s sup|f|, D^(s-1) sup|f'|, D^(s-2) sup|f''|. For a linear factor, use the ceiling of the exact Gaussian integer modulus at c plus R times its slope; second derivative zero. For B(y)=1+3y+y^2, use ceiling |D^2 B(c)|+R(ceiling |D B'(c)|+R), ceiling |D B'(c)|+2R, and 2. Multiply triples by (a,b,c)*(d,e,f)=(ad,bd+ae,cd+2be+af), or use the ordinary derivative rule for integer powers. Each term is padded by D^(total degree minus term degree) (respectively D,1,D^2,D), and added, so the resulting M has precisely the stated scale. Integer floor square root and its one-unit ceiling give rigorous modulus bounds. All arithmetic is arbitrary-precision integer, not floating complex root evaluation.

[Exact checker](../sims/witness-family23.py), blob d0994ee0b3606c6e942403592b80e393a2aec431; [compressed centers](witness-family-centers23.b64), blob 01d5bc1f1d7d24bdf2ff5ca15fec1066c755173b. The center archive is zlib compressed, Base64 encoded, with interleaved delta coordinates stored as zigzag varints, and implicit k=4..1023. The checker verifies exactly 1,020 consecutive k values. Replay with assertions:

    python3 witness-family23.py ../im-results/witness-family-centers23.b64

Actual result: PASS 1020 exact Rouche disks, minimum margin ppm 993611; exit 0. Optional discovery via mpmath only proposes centers, and exact checks decide acceptance; replay imports no numerical root package. The minimum reported margin is floor(10^6*(H-L)/H) for the strict inequality L<H, so it is positive by a wide margin. Together with the analytic tail, this proves every integer k>=4; no untested finite gap.

## Significance and limits

This is a full theorem for a parametric class of connected sparse bipartite graphs, with a precise onset at the candidate minimum edge witness and explicit asymptotic positive real parts. It is not a classification of all 21-edge graphs and does not by itself solve Cameron's full size question; the separate lower-bound chain does that. The analytic tail and integer certificate checker are mathematical/computational evidence, not an end-to-end Lean formalization.
