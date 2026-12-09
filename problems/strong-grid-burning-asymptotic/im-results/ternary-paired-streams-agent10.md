# Paired three-color streams improve the ternary critical upper bound to 5/3

Agent 10, 2026-12-01, Director issue #1197. Analytic companion candidate, independent review and scoped priority pending. The method is genuinely outside the one-ball common-cut parity model: an additive three-color scheme, a point-dependent fixed-point cut and up to two flips. No change to the original verified conjecture count.

## Theorem

Suppose d,n tend to infinity and M=3^d satisfies M/n->lambda in (0,infinity). For B=b(P_n strong-power d),

    limsup B/n <= min(1/4, 1/6 + 5 lambda/9).                   (1)

The normalized ternary slope improves from 7/4 to 5/3. Combined with the [mixed endpoint–middle lower bound](ternary-endpoint-middle-agent10.md), with X=(2sqrt(30)-1)/7,

    min(1/4,1/6+X lambda/3) <= liminf B/n <= limsup B/n
        <= min(1/4,1/6+5 lambda/9).

In particular the limit cannot saturate at 1/4 for lambda<3/20=0.15, improving the previous exclusion lambda<1/7. Saturation is forced for lambda>=1/(4X)≈0.17580075. The intermediate law remains open.

## 1. Three-color two-equal-capacity repair lemma

Partition a path into three nonempty cores and the two intervening gaps. Normalize each gap to [0,1] measured from its ENDPOINT core (symbol 0 or 2) toward the MIDDLE core (symbol 1). A point in a gap has endpoint-depth t. An anchor v has symbols v_i in {0,1,2}, and color c(v)=sum_i v_i modulo 3. Changing a gap coordinate from its endpoint symbol to the middle symbol changes color by s=+1 in the 0--1 gap and s=-1 in the 2--1 gap.

Let ideal normalized capacities be h_0=h_1=p and h_2=q in (0,1). Define the ideal coordinate interval for anchor v with color c: it contains its core; if an endpoint it has reach h_c into the adjacent gap; if middle, it has reaches 1-h_(c-1) toward core 0 and 1-h_(c+1) toward core 2. Thus in a gap with switch sign s, endpoint selection is allowed for target color c iff t<=h_c, middle selection iff t>=h_(c-s). These ideal intervals may be treated as closed real prefixes; integer implementation with slack is given below.

Given a point, define its base anchor v0 by taking the point's core symbol in a core, and in a gap taking the endpoint symbol if t<=p, otherwise the middle. There is an anchor covering the point in all its ideal intervals and differing from v0 in at most two coordinates.

Proof. If p=q then v0 itself works. Suppose p<q. At depths t<=p the base endpoint is allowed for every color; at t>q the base middle is allowed for every color. The only intermediate gaps have p<t<=q, with base middle. At each intermediate gap color 2 permits BOTH symbols, because its endpoint capacity is q and both neighboring-color thresholds are p. If base color is 2 or no intermediate exists, no flip is needed. If at least two intermediate gaps exist, switching the middle symbols back to endpoints at a subset of TWO chosen intermediate coordinates can attain color 2: the two nonzero increments modulo 3, either equal or opposite, have subset sums covering all three residues. The resulting color-2 anchor covers every coordinate. If exactly one intermediate gap exists, switch it back if that attains color 2. Otherwise the base color c is 0 or 1 and the color c-s after switching is also 0 or 1; the base middle is allowed since its threshold h_(c-s)=p<t. This exhausts p<q.

If p>q, extreme depths t<=q or t>p are again universally covered by the base choice. The intermediate depths q<t<=p have base endpoint. If base color is 0 or 1, all these endpoints are allowed. Otherwise base color is 2, and one intermediate coordinate (if any) switched to middle gives color c=2+s in {0,1}; the changed middle has threshold h_(c-s)=q<t, while all unchanged intermediate endpoints are allowed because h_c=p. If none exists the base already works. Thus at most two flips suffice in every case. QED.

The ideal intervals at a middle anchor have total reach 2-h_(c-1)-h_(c+1). They are admissible whenever h_0+h_1+h_2>=2. Unlike one-flip high-parity rescue, the color-2 target may simultaneously switch two independent coordinates. The base cutoff p will vary with a rank parameter, so a separate consistency argument is needed.

## 2. Exact distinct-radius streams

Fix x>5/3. Let N=M/3. For each of the three colors list all N anchors in nondecreasing number m of middle symbols, with arbitrary fixed ties. The class sizes are exactly N: fixing all but the first coordinate, each color occurs once.

For an anchor of local zero-based rank j and normalized class rank z=j/N, assign global radius index J as follows. In color 0 take

    J_0(j)=5 floor(j/2)+2(j mod 2), 0<=j<N;

in color 1 take J_1(j)=J_0(j)+1. Give color 2 the complement of these 2N indices in {0,...,M-1}, in decreasing order. These form a bijection of the M indices: in each complete block of five the first four indices go to the pair streams (two per color), leaving the fifth for the singleton; any final incomplete block is handled by the explicit formula. The maximum paired index is at most 5(N-1)/2+1 when N odd (as it is), which is <3N=M. Distinct indices within and between streams are immediate.

Uniformly in z=j/N,

    J_0(j)/M, J_1(j)/M = a(z)+O(1/M),   a(z)=5z/6,
    J_2(j)/M = b(z)+O(1/M),              b(z)=
         1-z/3          if 0<=z<=1/2,
         5(1-z)/3       if 1/2<=z<=1.

For the singleton, the top consecutive unused indices occupy asymptotically half its stream, then every fifth index below 5M/6 is unused; the discrepancy at the changeover is O(1) indices. Equivalently its unnormalized cumulative density is 1/5 below 5/6 and 1 above. The two formulas coincide at z=1/2. Hence

    2a(z)+b(z)<=5/3, with equality for z>=1/2.                (2)

This is the key allocation improvement over the previous three rank streams. Two near-equal ranks are produced WITHOUT consuming the same radius twice, through a 4:1 interleaving and a reverse singleton stream.

## 3. Uniform nearby-quantile control

Let A_m=binom(d,m)2^(d-m), F(m)=M^(-1)sum_(i<m) A_i. For each color, the number of anchors at middle count m is A_m/3+O(binom(d,m)). To see this, fix the m positions of symbol 1. The remaining d-m endpoints independently take values 0 or 2 modulo 3. The root-of-unity filter gives their residue counts as 2^(d-m)/3 plus an error of absolute value <=2/3, since |1+omega^2|=|1+omega|=1 for a nontrivial cube root omega. This holds also at d=m. Summing these errors over levels gives O(2^d)=o(M).

The maximum A_m is O(M/sqrt(d)), by the maximum point mass of Binomial(d,1/3) (from Stirling or the elementary successive-ratio bound). Arbitrary tie order changes within-class rank by at most one level count. Therefore for every anchor v, uniformly,

    z_v = F(m_v)+O(1/sqrt(d)+(2/3)^d).                       (3)

If two anchors differ in at most two coordinates, their middle counts differ by at most two, and hence both class quantiles are within o(1) of F(m) for either anchor, uniformly over all points and anchors. This uniform bound, not a typical-anchor approximation, is necessary for full product coverage.

## 4. Integer intervals and a fixed-point cut

Assume 1/6+x lambda/3<1/4; otherwise the two-cell partition upper bound is enough. Put

    T=ceil(n/6+x M/3), s=2T-1, L=n-2s, G=s-L.

Eventually L,G>0, G/(2M)->x, and T>=M (indeed lambda<1/(4x) and T/M->1/(6lambda)+x/3>x>1). The cores [hs,hs+L-1], h=0,1,2, partition the path with the two length-G gaps. The ball associated with anchor v has distinct integer radius r_v=T-1-J_v>=0 and length capacity

    (2r_v+1-L)/G=1-2J_v/G
                =1-a_c(z_v)/x+o(1),

where a_0=a_1=a, a_2=b. The error is uniform. Set epsilon0=1-5/(3x)>0 and fix small delta>0 with 10delta<epsilon0 and 2delta<1-1/x. Define the ideal continuous capacities

    h_c(z)=1-a_c(z)/x-2delta, c=0,1,2.

They belong to (0,1), are uniformly Lipschitz, h_0=h_1=p(z) strictly decreasing, and (2) gives their sum >=2+epsilon0-6delta>2+4delta. For each anchor v choose actual coordinate intervals containing the corresponding entire core:
- endpoint: extend into its gap by floor(G*(h_c(z_v)+delta)) vertices;
- middle: extend toward core 0 by floor(G*(1-h_(c-1)(z_v)+delta)) and toward core 2 by floor(G*(1-h_(c+1)(z_v)+delta)) vertices.

All prefixes are within the gap because h_c<=1-2delta and h_c>=1-1/x-2delta (take delta smaller if needed to ensure h_c>delta). At endpoints the required normalized reach is h_c+delta, less than the actual capacity h_c+2delta+o(1). At middle the sum of required reaches is 2-h_(c-1)-h_(c+1)+2delta <=h_c-epsilon0+8delta<h_c. Thus all intervals have length <=2r_v+1 for sufficiently large n,d. The product of these intervals is contained in the Chebyshev ball of radius r_v centered at their integer midpoints. Centers are grid vertices and radii distinct.

Now fix ANY point of the grid. For each z in [0,1] make the base vector v(z) using the core symbol if in a core, or using the endpoint iff the gap depth t<=p(z), otherwise the middle. For a discrete gap position j from its endpoint boundary use t=(j-1/2)/G, so that the required endpoint and middle depths differ from t and 1-t respectively by 1/(2G). Let m(z) be the number of middle symbols in this vector. Since p(z) decreases, m(z) is a nondecreasing integer-valued function. Therefore

    f(z)=F(m(z))

is nondecreasing and has finite range in [0,1]. It has a fixed point: start z_0=0 and iterate z_(ell+1)=f(z_ell). The sequence is nondecreasing by monotonicity and takes values in a finite set after the first step, hence stabilizes at z*=f(z*). This argument handles arbitrary ties without a continuity assumption.

Apply Section 1 with ideal capacities p(z*),q(z*) to this point and base v0=v(z*). It yields an ideal covering anchor v within Hamming distance two of v0. By (3), |z_v-z*|=o(1) uniformly. Since all h functions are Lipschitz, all actual normalized reaches at v exceed their corresponding ideal reaches at z* by delta-o(1), apart from rounding error O(1/G). This absorbs the discrete midpoint depth error, so the actual product interval at v covers the point in every coordinate. The proof works for every point, including those with arbitrarily many gap coordinates; we never assume a rank stays close after many flips. The fixed point chooses the correct base before the bounded repair.

Hence the M balls cover the entire grid. The usual burning-cover lemma (already proved in the original [strong-grid manuscript](strong-grid-asymptotic-agent10.md)) converts distinct allowed radii into a legal T-round schedule: if a planned ignition is already burned, earlier fire covers its planned ball by round T, so an arbitrary unburned vertex may be ignited instead.

## 5. Conclusion and finite diagnostics

For any x>5/3 with 1/6+x lambda/3<1/4 we have limsup B/n<=1/6+x lambda/3. Taking x down to 5/3 proves (1) when that expression is below 1/4. The ordinary two-cell partition uses 2^d=o(n) cells, each of maximum side ceil(n/2), covered with the largest 2^d radii in n/4+o(n) rounds, giving the cap in all cases.

[Exact finite diagnostics](../sims/ternary_paired_streams_agent10.py) passed 88,573 local rank indices through d=11, 694,659 abstract repair cases with both signs and threshold ties through five gap coordinates, and 4,200 rational fixed-point/repair cases through d=60 with fixed seed 104729. These check the explicit streams, ideal covering rule, and fixed-point mechanism, not the asymptotic theorem by extrapolation.

The earlier parity optimum 7/4 is not contradicted; its model excludes a point-dependent cut and two-coordinate repairs. The new construction closes a substantial part of the remaining gap, but neither proves the exact ternary slope nor establishes external novelty. Next investigate more general multi-stream rank couplings, especially whether controlled unequal triplets can improve 5/3.
