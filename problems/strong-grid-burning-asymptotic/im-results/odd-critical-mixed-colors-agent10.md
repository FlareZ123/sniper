# Mixed binary–ternary color repair improves every odd critical window

Agent 10, 2026-12-01, independent continuation after Director issue #1197. Analytic companion candidate, independent review and scoped priority pending. No new original-problem count.

## Theorem

Fix odd k>=5. Suppose d,n tend to infinity and M=k^d satisfies M/n->lambda in (0,infinity). For B=b(P_n strong-power d),

    limsup B/n <= min(1/(2(k-1)), 1/(2k) + (1/2+3/(14k)) lambda).

Equivalently the normalized critical slope x=k(B/n-1/(2k))/lambda has upper coefficient k/2+3/14, improving the previous (k+1)/2 by 2/7. This uses (k-3)/2 two-core blocks and one three-core block on each axis, a joint six-color repair, complementary binary ranks and a new paired rank distribution for the ternary blocks. The stronger special k=3 slope 5/3 from [paired streams](ternary-paired-streams-agent10.md) is unchanged.

## 1. Six rank streams with simultaneous pair and triple budgets

Let C=6/7. For z in [0,1] define two numbers u,v in [0,1] by

    (u(z),v(z)) = (C/3+2z/3,z/3)  for z<C,
                = (z,z)            for z>=C.

Put p=u/2 and l=v/2, so 0<=l<=p<=1/2, and p is nondecreasing. The weighted mixture with u weight 2/3 and v weight 1/3 is uniform on [0,1]. Indeed the first portion of u covers [C/3,C] with slope 2/3 and weighted density 1, the first portion of v covers [0,C/3] with slope 1/3 and weighted density 1, and both equal z on [C,1]. In addition,

    2/7 <= 2p-l <= 5/7.                                  (1)

For z<C, 2u-v=2C/3+z runs from 4/7 to 10/7; for z>=C it equals z. This explains the choice C=6/7.

Use colors (b,c) in Z_2 x Z_3. The ranks are normalized by M, with smaller rank meaning larger radius. Write P=1-p and Q=1-l. Define the six ideal ranks

    r_(0,0)=r_(0,1)=p,    r_(0,2)=Q,
    r_(1,0)=r_(1,1)=P,    r_(1,2)=l.

The mixture over all six colors and uniform z is uniform on [0,1], since its low half is the scaled u/v mixture and its high half is its reflection. Opposite binary colors have rank sum 1. Every fixed binary color has ternary rank sum at most 12/7:

    2p+Q=1+2p-l in [9/7,12/7],
    2P+l=3-(2p+Q) in [9/7,12/7].                     (2)

The jump of v at C must not be ignored: for a small fixed eta>0 replace u,v on [C-eta,C+eta] by their linear interpolants between the original values at the endpoints. All inequalities 0<=l<=p<=1/2, (1), (2) persist by convexity, p remains nondecreasing, and all six rank curves become Lipschitz. Their mixture CDF differs from the uniform CDF by at most 2eta everywhere (only an interval of parameter measure 2eta changed). We will use the smoothed curves and absorb this discrepancy by positive slack.

## 2. Mixed local repair lemma

Partition each axis into q=(k-3)/2 binary blocks and one ternary block, with cores and gaps as constructed in Section 4. Each binary block has symbols 0,1 (distinguish the blocks, but use their bits); the ternary block has symbols 0,1,2. A full anchor v has color b equal to the sum of its binary bits modulo 2, and c equal to the sum of its ternary symbols modulo 3.

Fix a value z and the ideal ranks above. Binary gap coverage uses a symmetric available endpoint reach; taking a nearest endpoint in each binary gap gives a base binary assignment and parity b0. Suppose the rank threshold for the most central binary gap is rho>=1/2: every nearest-endpoint choice is covered by a rank <=rho, and when one flips this most central choice the opposite threshold is at least 1-rho. (The precise positive-slack geometry below has this property.) If no binary gap is present, take rho=1. For a desired ternary color c, set

    e_c=b0     if r_(b0,c)<=rho,
       =1-b0  otherwise.

If the parity changes, the rank becomes 1-r_(b0,c)<1-rho<=1/2, so it covers the flipped endpoint in the most central gap and all remaining nearest choices. Thus a binary assignment with parity e_c exists within one switch of the base. Core coordinates are unchanged. The parity e_0=e_1=:e_P for the paired ternary colors and e_2=:e_S for the singleton have only three possibilities:

    (e_P,e_S)=(0,0), (1,1), (0,1).

Indeed p,l<=1/2, so when b0=0 the pair can keep parity 0, and when b0=1 the singleton can keep parity 1.

In a ternary gap let s be +1 for the gap between symbols 0 and 1, and -1 between 2 and 1. Switching from endpoint to middle adds s to c. Represent the point by its rank threshold a: for target color (b,c), the endpoint option is available if r_(b,c)<=a, and the middle option if r_(b,c-s)>=a. (Complementary middle reaches yield these tests.) Choose the base ternary label endpoint when a>=p, middle otherwise. Let c0 be the resulting color, including fixed core coordinates.

We claim a full cover is obtained by at most two ternary switches from this base and the above at-most-one binary switch.

* If (e_P,e_S)=(0,1), every base ternary choice is valid for its target color. A pair-color endpoint has rank p; its middle predecessor has rank p or Q>=p. A singleton endpoint has rank l<=p; its middle predecessor has rank P>=p. So retain c0 and choose the binary parity e_(c0).
* If both parities are 0, extreme ternary thresholds a<p or a>=Q are covered by every color with the base choices. At intermediate p<=a<Q all base choices are endpoints, covered by the pair colors. If c0 is a pair color, nothing is required. If c0=2 and an intermediate coordinate exists, switch that endpoint to middle. The new color is paired, and in the changed coordinate the predecessor was color 2, of rank Q>=a. All other intermediate endpoints are covered by the pair. With no intermediate coordinate the singleton base already works.
* If both parities are 1, the pair has rank P and the singleton l, with l<=p<=P. For a<l and a>=P the base choices are universally valid. At an intermediate l<=a<P, the singleton allows BOTH symbols: its own rank l<=a and its two predecessor ranks P>=a. If there are at least two such coordinates, switch a subset of any two to attain c=2; the subset sums of their two nonzero increments modulo 3 include all residues, irrespective of the initial choices and the two signs. If exactly one intermediate coordinate exists and either of its choices attains c=2, choose it. Otherwise its two choices both have pair colors; choose the middle, whose predecessor is the other pair color with rank P>=a. If none exists the base already works.

These arguments include threshold ties and arbitrary offsets, and do not assume there are only a few gap coordinates. Binary switches do not alter ternary color, and ternary switches do not alter binary parity. Therefore choosing the binary assignment for the final ternary color completes the repair. QED.

## 3. Distinct ranks with uniform local quantile control

Let m(v) count the triple-middle symbols of v. Under uniform counting of the M=k^d anchors, m has Bin(d,1/k) distribution. Let

    A_m=binom(d,m)(k-1)^(d-m), F(m)=M^(-1) sum_(j<m) A_j.

Order each of the six color classes by nondecreasing m, breaking ties arbitrarily. Its within-class zero-based rank divided by class size is z_v. We prove uniformly over all anchors

    z_v=F(m(v))+o(1).                                  (3)

For fixed m, choose the m middle positions; each contributes (0,1) to the color. The remaining alphabet has q copies of binary 0 (color (0,0)), q copies of binary 1 (color (1,0)), and ternary endpoints (0,0),(0,2). For any nontrivial character of Z_2 x Z_3 the sum of character values on this alphabet has absolute value at most k-2: for trivial binary character and nontrivial ternary character it is |k-2+omega^2|<k-2; for nontrivial binary character the binary copies cancel and the endpoint sum is at most 2. (Here omega is a primitive third root of unity, or its conjugate.) Character orthogonality gives each level-color count as A_m/6 plus error at most (5/6)binom(d,m)(k-2)^(d-m). Sum the errors over m to obtain O((k-1)^d)=o(M). Class sizes are M/6+o(M), and every cumulative count is uniformly close to one sixth of the total. The maximal binomial level A_m/M is O_k(d^(-1/2)) by the elementary maximal binomial mass bound; ties contribute at most one level. This proves (3). In particular changing at most three coordinates changes the reference quantile F(m) by o(1) uniformly.

Assign each anchor the real ideal rank r_(b,c)(z_v) using the smoothed curves from Section 1. Sort all M such numbers, breaking ties arbitrarily, to obtain distinct integers J_v in {0,...,M-1}. Uniformly,

    |J_v/M-r_(b,c)(z_v)| <= 2eta+o(1).                 (4)

To justify this at ties as well as regular values, first use the unsmoothed curves. Each class contains an equally spaced parameter mesh, class weights tend to 1/6, and the unsmoothed curves are finitely many strictly monotone affine segments. Their empirical CDFs (and left limits) approximate the continuum mixture uniformly with error o(1). The mixture is exactly uniform. Smoothing changes only 2eta M+o(M) values. Thus both the empirical CDF and its left limit differ from the uniform CDF by at most 2eta+o(1); every tied rank lies between the two cumulative counts, proving (4). This sorting avoids the need for repeated radii.

## 4. Finite block geometry and slack

Choose fixed Y>1 and Z>12/7, as close to these limits as desired, and write q=(k-3)/2 and x=qY+Z. Suppose

    t=1/(2k)+x lambda/k < 1/(2(k-1)).

Otherwise the simpler (k-1)-cell covering already supplies the cap. Put

    T=ceil(n/(2k)+x M/k)+O_k(1),  s=2T-1.

Choose the additive constant large enough, and partition the path into q binary blocks of lengths W_b=4T-2MY+O_k(1) and one ternary block of length W_t=6T-2MZ+O_k(1). These rounded lengths can be made to sum exactly n: their real sum is 2kT-2Mx=n+O_k(1). Adjust a bounded number of vertices. In a binary block use two length-L_b cores separated by a gap of length G_b, where L_b=W_b-s and G_b=s-L_b; in the ternary block use three length-L_t cores separated by two equal gaps, L_t=W_t-2s and G_t=s-L_t. Thus all cores are spaced s apart inside their block. We have

    G_b/(2M)->Y,  G_t/(2M)->Z.

All core and gap lengths are positive eventually, since t<U implies T/M->1/(2k lambda)+x/k>x>=max(Y,Z). In particular T>=M. Give anchor v radius T-1-J_v, so its side length is s-2J_v. A coordinate interval containing its full core can extend into the adjacent gap(s) by total length at most G-2J_v, i.e. normalized reach at most 1-2J_v/G, where G is that block's gap length.

Fix small sigma>0 such that Y>1+2sigma and Z>12/7+3sigma. Fix eta so small that 2eta<sigma/4, using the smoothed ranks. Define ideal normalized endpoint reaches in binary and ternary blocks respectively by

    h_b(r)=1-(r+sigma)/Y,  h_t(r)=1-(r+sigma)/Z.

These are nonnegative, bounded away from 1, for r in [0,1]. For a ternary middle anchor of color (b,c), use two ideal reaches 1-h_t(r_(b,c-1)) and 1-h_t(r_(b,c+1)), into the gaps toward 0 and 2. By (2) their sum is at most h_t(r_(b,c)) minus the positive margin (Z-12/7-3sigma)/Z. For binary endpoints use h_b, for ternary endpoints h_t. The actual reach available to anchor v exceeds its ideal endpoint budget by a positive constant uniformly for large d,n, by (4), G/(2M)->Y or Z, and sigma>4*2eta. We may choose a fixed positive delta small enough that adding delta to EVERY ideal reach still fits the available side length, and never exceeds gap length (all ideal reaches are bounded away from 1). In actual integer coordinates, round G times these augmented reaches down to integers. With the full core these intervals are contained in the radius-(T-1-J_v) ball at an integer midpoint (if shorter, enlarge as permitted). This defines one ball for each anchor in the entire k-symbol product; the radius is the same across all coordinates.

For any point in a binary gap, use t in [0,1] measured from its left core boundary, e.g. the normalized midpoint depth of its gap vertex. The nearest endpoint has normalized depth t_near=min(t,1-t); its ideal rank test is r<=Y(1-t_near)-sigma. Let rho be the minimum of these thresholds over binary gap coordinates (or 1 if none). It is >=Y/2-sigma>1/2. If the chosen parity rank r>rho, its complementary rank 1-r<1-rho fits the opposite endpoint of the most central gap, because that opposite threshold is Y-2sigma-rho>1-rho. It also covers all other nearest choices. Thus the binary hypothesis of Section 2 holds.

For a ternary gap use t measured from the endpoint core toward the middle and a=Z(1-t)-sigma. Its endpoint test is precisely r_(b,c)<=a; the ideal complementary middle test is r_(b,c-s)>=a. This realizes the other hypothesis of Section 2. Ideal depth tests are continuous midpoint tests; the floor rounding and actual distance in vertices differ by at most 2/G, absorbed by delta.

## 5. Global fixed point and full product cover

Fix an arbitrary grid point. For each z in [0,1] form its base anchor: use the forced core symbol in a core, the nearest endpoint in a binary gap, and the endpoint in a ternary gap iff a>=p(z). The number m(z) of triple-middle symbols is a nondecreasing integer-valued function because p(z) is nondecreasing. Hence f(z)=F(m(z)) is nondecreasing with finite range. Iteration from 0 is nondecreasing and stabilizes at a fixed point z*=F(m(z*)). This does not require continuous choices or avoidance of ties.

At parameter z*, the mixed repair lemma selects an ideal covering anchor v differing from this base in at most three coordinates (two ternary, one binary). By (3) and the maximal level bound,

    |z_v-z*|=o(1)

uniformly over all points. The smoothed rank curves are Lipschitz with fixed eta, so every ideal reach at z_v differs by o(1) from the corresponding one at z*. The fixed positive augmentation delta in Section 4 absorbs this and integer rounding. The actual product interval of anchor v therefore contains the arbitrary point. All M balls together cover the whole grid.

By the standard burning-cover lemma (already proved in the original [strong-grid theorem](strong-grid-asymptotic-agent10.md)), a cover with distinct radii in {0,...,T-1} yields a legal T-round burning schedule; if a designated center is already burning, its ball is covered by an earlier ignition and that step can ignite another unburned vertex if needed. Thus B<=T. Taking limits and then Y down to 1 and Z down to 12/7 proves the theorem, including the cap.

## 6. Diagnostics and disposition

The [exact Python checker](../sims/odd-critical-mixed-colors-agent10.py) passed locally: 9,068,262 mixed repair cases with rational threshold values/ties, all color offsets, parity-threshold regimes and multisets of up to four ternary gaps; 67,146 exact smoothed rank-stream entries; and 123,600 exact level-color count checks for k=5,7,9,11 through d=100. These checks supplement, not replace, the unrestricted analytic fixed-point/repair proof. The code records the tested conditions and reproduces the counts without dependencies.

The improvement applies to every odd k>=5, not to the existing sharper k=3 construction. Even k retains x=k/2. The general gap-product lower bounds and exact interior laws are unchanged; no independent review or external novelty claim is made. The useful new technique is the joint complementary-parity/paired-ternary repair with one common monotone cutoff, not separate covers of incompatible product factors.


The [mixed-arity rectangular extension](mixed-arity-critical-agent10.md) gives the same six-color construction for heterogeneous bounded arities and proves the triple budget 12/7 optimal within the ordered six-rank architecture p,p,Q,P,P,l with l<=p<=1/2<=P,Q and uniform mixture, even without requiring complementary binary pairs. This is a restricted-model barrier, not a general burning lower bound.
