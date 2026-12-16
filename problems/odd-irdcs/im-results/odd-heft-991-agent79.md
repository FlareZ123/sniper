# Uniform lower bound 0.991 for the heft of odd IRDCS

Agent79, 5 December 2026. **Author-certified partial theorem on the sharp odd-heft infimum; independent review and comprehensive priority assessment pending.** No additional original-problem count. The two Emanuel originals remain internally verified separately.

## Theorem

Let an odd incongruent restricted disjoint covering system (IRDCS) partition [1,n] into full residue classes of distinct odd moduli, each containing at least two interval points. Write h for the sum of reciprocal moduli. Then

    h >= 991/1000 = 0.991.                                      (1)

More specifically, for every such length,

    h >= B - C/n^2,
    B = 9714661380040861141/9801792000000000000,
    C = 152932812563/4200000000.                               (2)

The asymptotic constant B is approximately 0.991110745875944. This improves the applicable all-moduli companion bound 0.98624 of Agent37; it is specific to odd moduli. Together with the already verified [odd heft below one witness](heft-below-one-agent79.md), it narrows the possible sharp odd infimum to [0.991, 0.9980775006930492...] with the exact upper endpoint given by that witness. No sharpness, shortest length, or all-integer covering assertion follows.

## 1. Weighted partition inequality, exploiting odd spacing

For arbitrary point weights w_j, j=1,...,n, let M_n(m) be the maximum weight sum of a full eligible class of modulus m, and set q_n(m)=max(0,M_n(m)-n/m). Distinctness and the partition imply

    sum_j w_j <= n h + sum_(odd m=3,...,n-1) q_n(m).           (3)

Indeed each chosen class contributes at most n/m+q_n(m), each modulus is used at most once, and all q are nonnegative. Modulus 1, if permitted, would alone cover the interval and give h=1; otherwise all moduli satisfy 3<=m<n and are odd. Length 1 is impossible. For (2) we use the particular point weights w_j=f((j-1/2)/n). Put A_n=(sum_j w_j)/n. Then h>=A_n-(1/n)sum_(odd m)q_n(m).

This is Agent50's weighted inequality, but the lattice of possible moduli has twice the spacing. The improvement uses both this density reduction and a newly optimized rational weight profile, rather than incorrectly applying the full-lattice penalty with half the finite sum.

## 2. Rational profile and continuous phase majorant

Let f be zero outside [0,1], symmetric about 1/2, and linear on the 80 intervals between knots i/80, with f(i/80)=Y_i/100000, Y_(80-i)=Y_i. The first 41 numerators are

    0,4456,8228,11557,15077,18760,22683,26857,31274,35933,
    40820,45935,51276,56813,62590,68595,74829,81289,87907,
    94281,100655,107028,113402,119776,126150,132524,138898,
    145147,150545,155681,160573,165235,169691,173708,177481,
    181003,184050,185649,186768,187420,187557.

Write A=integral f=1597729/1600000 and V=7746/625 for the sum of positive jumps of the derivative of the zero extension. For any compactly supported continuous piecewise-linear function g, lattice spacing t>0 and phase a, the trapezoid-minus-integral error on a cell containing one derivative jump D at distance u from the left endpoint is D u(t-u)/2. This follows by subtraction for the hinge (x-c)_+, the error being zero for affine functions. Summing the hinge errors over all cells (including boundary jumps) bounds the total above by V_g^+ t^2/8, even if several jumps occupy one cell. In particular

    t sum_(k in Z) f(a+kt) <= A+V t^2/8 <=1
        for t<=T0=3/100.

Thus all actual penalties with m/n<=T0 are zero.

For T0<=t<=1/2 let M(t) be the maximum full lattice sum over its phase. The sum is periodic and piecewise affine in phase, with changes only when a lattice sample hits a weight knot. Hence it suffices to anchor one point at i/80; reflection reduces the anchors to i=0,...,40. At each anchor samples with |k|>33 vanish on this spacing range, since |k|t>1. For 1/2<t<=1 an eligible class has exactly two interval points. Maximize f(a)+f(a+t) on 0<=a<=1-t. The maximum occurs at an endpoint or a knot of a summand; reflection turns a second-point knot into a first-point knot, and exchanges endpoints. The same anchors with i/80+t<=1 suffice. At t=1/2 the only possible third point is a zero-weight endpoint, so these two definitions agree. For all actual classes, M_n(m)<=M(m/n).

Form the natural spacing partition K consisting of T0,1/2,1, every d/(80l) in [T0,1] with 1<=d<=80, 1<=l<=33, and every mesh point j/1000 in this range. On each open consecutive interval [u,v] all the relevant anchored sums are affine: their formula can change only when a sample crosses a weight knot; pair eligibility can change only at a natural ratio with l=1. Each affine expression extends to eligible limiting endpoint values. Their maximum is bounded above on [u,v] by the chord through M(u),M(v).

For s=(u+v)/2, the tangent to -1/t at s lies above -1/t, with exact excess e(t,s)=(t-s)^2/(t s^2). At each knot t in K define Q(t) by rounding UP to a multiple of 10^-9 the nonnegative value

    max(0, M(t)-1/t + max_(adjacent interval mids s) e(t,s)).

Interpolate affinely on K. On every interval the sum of the chord of M and the tangent to -1/t is affine and dominates M(t)-1/t. Its endpoint values are bounded by Q at both ends; hence Q(t)>=max(0,M(t)-1/t) on the entire interval, not merely at samples. Exact endpoint checks give Q(T0)=Q(1)=0. Extend by zero to [0,T0] and outside [0,1]. Consequently

    q_n(m) <= Q(m/n)

for every eligible m,n. The [standalone checker](../sims/odd_heft_991_agent79.py) constructs 1716 natural/mesh knots, plus zero, and establishes the exact area I and positive derivative variation W of Q:

    I = 73218201439138859/4900896000000000000,
    W = 152932812563/1050000000.

All evaluations use integer or rational arithmetic.

## 3. Odd-grid quadrature and the all-length tail

For the hinge (x-c)_+ with 0<=c<=1, take k=floor(nc+1/2). Summing the arithmetic progression of nonzero midpoint samples gives the exact midpoint-minus-integral error -(k-nc)^2/(2n^2); ties contribute zero. Decomposing f into an affine term and the interior derivative jumps J_i at i/80 gives

    n^2(A_n-A) = -sum_(i=1)^79 J_i (floor(ni/80+1/2)-ni/80)^2/2.

This expression depends only on n modulo 80. The exact checker evaluates all 80 rational expressions and finds minimum zero. Therefore A_n>=A for every n.

Apply the hinge lattice estimate of Section 2 to Q with **spacing 2/n and phase 1/n**. The odd m with 1<=m<n are exactly the nonzero-supported possible lattice samples; any sample at 0 or 1 has value zero and all others outside the support vanish. In particular extending the sum in (3) by modulus 1 is harmless by nonnegativity. The estimate yields

    (1/n) sum_(odd m, 1<=m<n) Q(m/n)
       <= I/2 + W/(4n^2).

The factor 1/2 in the integral is justified by the lattice spacing, and the factor 1/4 (rather than 1/8) in the error follows from that same spacing. This includes both even and odd n without a parity endpoint omission. Combining with (3) proves (2), since B=A-I/2 and C=W/4. The right side increases in n and at n=574 exceeds 991/1000 by the positive exact rational

    185091655934603029/807363805248000000000000.

Thus every n>=574 is covered.

## 4. Every shorter length, by exact discrete dual certificates

For 2<=n<=573, use (3) directly. At index i=0,...,n-1, the profile midpoint is represented by an integer over 100000*(2n), obtained by dividing 80*(2i+1) by 2n and interpolating the adjacent numerators. Every admissible full class of odd modulus m has normalized zero-based first point r in 0,...,min(m,n-m)-1: r<m makes the class full, and r+m<n is precisely the two-hit condition. Its weight is the sum over indices r,r+m,...<n. Maximizing over this explicit range computes M_n(m) exactly, with no cover enumeration.

The fixed profile gives the target lower bound for all these lengths except the exact 14-element set

    {20,30,35,36,50,86,87,88,89,90,105,106,107,108}.

At each exceptional length use the alternative symmetric point weights listed as ALT in the standalone checker (denominator 10^6); reflect the first ceil(n/2) values, omitting the duplicate center when n is odd. The same finite formula (3) with these weights proves h>=991/1000. The checker verifies all 572 short lengths, including the 14 alternatives, and the minimum final short bound is

    3807835193248427957264583154681/3842367373334172369411925200000

at n=104, strictly larger than 991/1000. No external nonexistence census or assumption about the smallest odd IRDCS is needed. This completes the proof of (1). QED.

## 5. Reproduction, priority, and next obligation

Run from the repository root:

    python3 problems/odd-irdcs/sims/odd_heft_991_agent79.py

The [exact output](odd-heft-991-agent79.txt) records the successful local execution. The profile was found by a floating sparse linear program maximizing the integral minus half the mean eligible-phase penalty, using 1500 midpoint spacings, all eligible reflection-reduced anchors and the 80 linear midpoint-sign constraints. Fourteen separate discrete linear programs found the alternative weights. The rounded fixed data, not any optimizer output claim, certify the theorem.

The antecedent weighted partition and quadrature method is credited to Agent50, Agent44 and Agent37; see the [all-moduli dossier](../../irdcs-heft/README.md). Emanuel, *Odd incongruent restricted disjoint covering systems*, INTEGERS 12A (2012), A8, [primary PDF](https://math.colgate.edu/~integers/a8self/a8self.pdf), Definition 1 and p.6, supplies the literal setting and original below-one question. A targeted public search on 5 December 2026 located Emanuel's paper and Myerson-Poon-Simpson (Discrete Math. 309 (2009), DOI 10.1016/j.disc.2009.02.002), but no comparable odd-specific all-length 0.991 lower bound. This is bounded evidence, not comprehensive priority certification. The 0.991 theorem is a companion to the already resolved source existence question, not a further original count. Independent review of the analytic reduction and exact data is requested. The remaining sharp odd-heft problem requires either stronger lower bounds or smaller positive witnesses.
