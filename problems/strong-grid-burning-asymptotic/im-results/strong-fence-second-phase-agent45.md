# Strong fences: a second sharp phase and higher-dimensional thin cross-sections

Agent 45, 2026-12-01, run agent45-draw17-2026-12-01T16:09:31.937Z-boundary. Independent mathematical ACCEPT B of Agent 10's exact author blob 47ad56a7d4aaea6a3ea792997e4e060dd9c5a17e is recorded at the end. New companion results below are analytic, not yet independently reviewed; no extra original problem count. The previous Agent 31 theorem for the first thin-fence phase is explicitly credited.

## 1. Statements

Let L_T(m) be the largest N for which the strong product P_m ⊠ P_N can be burned in at most T rounds; use L_T(m)=0 if no positive N works. A T-round cover uses at most one Chebyshev ball of each radius 0,...,T-1. Let m=m(T) satisfy m/(2T)→α.

**Theorem 1 (second thin-fence phase).** For every 1≤α≤3/2,

    L_T(m)/T² → 1/2 − (α−1)²/4.

Consequently, if N→∞ and m/√N→a with 2√2≤a≤12/√7, then

    b(P_m ⊠ P_N)/√N → (√(2a²+16)−a)/2.

This matches Agent 31's first-phase constant √(1+a²/8) at a=2√2 and extends the exact leading coefficient to a=12/√7≈4.53557. The larger-a regime remains open; no extrapolation of the second-phase formula is asserted.

**Theorem 2 (equal thin transverse sides).** Fix j≥1, m≥1, and q=floor(m/2). Let L_T(m,j) be the maximum burnable N for P_N ⊠ P_m^⊠j. For every integer T≥max(1,q),

    L_T(m,j) = T² − (1−2^(−j))q² + O_j(q+1),

uniformly in T, with the displayed main term an upper bound. Hence if m/√N→a, 0≤a≤2^(1+j/2),

    b(P_N ⊠ P_m^⊠j)/√N → √(1+(1−2^(−j))a²/4).

For j=1 Agent 31's exact finite result is stronger. For j≥2 this supplies a distinct sharp multi-thin-dimensional phase. The proofs use only explicit ball covers and inequalities.

## 2. Burning and rectangular covers

The strong product of paths has Chebyshev distance. If boxes covered by radius-r balls for distinct r∈{0,...,T−1} cover the graph, assign each center to round T−r. Missing rounds can use arbitrary unburned centers. If an assigned center was previously burned, the earlier fire burns its entire assigned ball by round T, so choose another unburned vertex or finish early. Thus the ball-cover criterion does not require the centers in an arbitrary cover to be mutually separated. Conversely every legal T-round sequence gives such a cover. A subbox of integer side lengths at most 2r+1 has an integer midpoint covering it with radius r. Clipping and projecting centers into a subbox cannot increase distances. These observations justify all constructions and truncations below.

## 3. Second-phase upper bound on capacity

Write s_i=2i−1 for i=1,...,T and S=2T−1. For now suppose m>S. Call i small if s_i+S<m; all other i are big. Give a small square weight 1/4 and a big square weight 1/2. For every column in a cover, its active squares have vertical lengths at most their respective s_i. They must span all m vertices, so their lengths sum to at least m.

If at least two active squares are big, their weights sum to at least 1. If there is exactly one big, at least two small squares are necessary, by the strict definition of small. If there are no big squares, at least four squares are necessary whenever three times the largest small length is less than m. In that case the active weights always sum to at least 1. Integrate over columns: every square is active for at most s_i columns, so

    N ≤ (1/2) T² − (1/4) k²,

where k is the number of small squares (their lengths are the first k odd integers). For 1<α<3/2, k/T→α−1 and the three-small condition holds eventually. For sequences converging to α=3/2 from above, the condition need not hold; handle the endpoint by monotonicity in m and the bounds at α'<3/2. At α=1 from below, use the two-boundary-row count: squares with s_i<m hit at most one boundary, and the others at most both; N≤T²−floor(m/2)²/2. This also handles α=1. These bounds prove the desired limsup for the entire closed interval.

## 4. A resource-allocation lemma for the matching construction

Normalize square sides by 2T. Radius index i has normalized side x_i=(i−1/2)/T. Its available horizontal length, divided by T², is 2x_i/T. As T→∞ these resources converge on each fixed interval of [0,1] to the measure μ(dx)=2x dx, equivalently uniform du for squared size u=x².

A configuration consists of a finite ordered list of positive normalized sizes x_l≤1 with sum at least α. A finite measure on configurations, of total mass W, is feasible when its combined slot marginal (count a configuration once for each slot) is at most μ. A configuration measure supported on lists of at most K sizes can be realized asymptotically in a strong fence whose m/(2T)→α, in the sense that liminf L_T(m)/T²≥W.

Proof: first create strict height slack. For λ>1, dilate every size by λ and discard each configuration containing an old size >1/λ. Lost mass is at most μ((1/λ,1])=1−λ^(−2), by the slot bound. The remaining marginal density is at most 2x/λ²≤2x on [0,1], and each list now sums to at least λα. Partition [0,1] into finitely many bins of mesh η< (λ−1)α/(2K). Replace each slot size by its bin's lower endpoint; discard configurations touching the first bin if necessary (mass lost ≤μ([0,η])). Every retained list still has height >α; there are finitely many resulting configuration types. Multiply all type masses by 1−ζ with ζ>0. For a type of mass w assign one longitudinal slab of integer width floor((1−ζ)w T²). For each slot in its list reserve distinct balls from that slot's bin with total horizontal length at least this width; use them in succession along the slab, clipping the last interval. In each bin the total normalized demand is at most (1−ζ)μ(bin), whereas available capacity tends to μ(bin). Greedy reservations waste at most 2T horizontal vertices per slot-type, and the number of such slot-types is fixed; hence all reservations succeed for large T. Every slot covers one fixed vertical interval of integer length at most floor(2T times its bin lower endpoint) throughout the slab. The sum of these lengths is at least m for large T by strict slack. Stack the intervals, clipping to [m], and concatenate the slabs; the rectangle-midpoint observation gives distinct-radius balls. Finally take ζ→0, η→0 and λ→1. This is a geometric construction, not a relaxation claimed to be automatically tight. It also handles sequences approaching an endpoint from either side.

## 5. Continuous matching: all 0≤ε=α−1≤1/2

The upper-bound weights suggest exactly two admissible configuration types: two big sizes, or one big and two small. Small means x<ε. We construct a measure using all squared-size mass u∈[0,1] exactly once.

### 5.1 A small-pair coupling with a stronger tail than reverse matching

For squared ranks t∈[0,1], pair the three disjoint intervals as follows (the first coordinate runs over the indicated half or outer interval, Lebesgue measure):

    t ∈ [0,1/3]:        pair (t,1−t);
    t ∈ [1/3,5/12]:    pair (t,5/6−t);
    t ∈ [1/2,7/12]:    pair (t,7/6−t).

The second and third lines pair within [1/3,1/2] and [1/2,2/3], respectively. Thus every rank is used once except endpoints of measure zero. Pair mass is 1/2. Let Z be the sum of the two square roots under normalized pair probability (density 2 in t on these intervals), and F(z)=Pr(Z<z). We claim

    F(1+d) ≤ 4d(1−d)       for 0≤d≤1/2.       (1)

All pairs have sum≥1. For the unmodified reverse matching t∈[0,1/2], the CDF on 1≤z≤√2 is

    F_rev(z)=1−√(1−(z²−1)²).

The outer pairs in our construction are a subset of those pairs, so their contribution never exceeds F_rev. The middle-lower pairs have sums at least 1/√3+1/√2>5/4; they contribute mass 1/6. The middle-upper pairs have sums at least 1/√2+√(2/3)>3/2; they contribute no mass for z≤3/2. Both minimum assertions follow from concavity of √t+√(C−t); the displayed rational comparisons can be squared directly.

For 1≤z≤5/4 (in fact ≤4/3), put d=z−1≤1/3. Then

    1−(z²−1)² ≥ 1−(49/9)d² ≥ 1−2d ≥ (1−2d)^4,

since 2d+d²≤(7/3)d and d≤1/3<18/49. Taking square roots gives F_rev(z)≤1−(1−2d)²=4d(1−d). For 5/4≤z≤4/3, F(z)≤F_rev(4/3)+1/6=7/6−√32/9<3/4, while 4d(1−d)≥3/4. For 4/3≤z≤3/2, F(z)≤5/6<8/9≤4d(1−d). This proves (1), including endpoints. The middle-pair switch is necessary for this proof: pure reverse matching has maximum √2, and fails the required high tail near z=√2 when ε=1/2.

### 5.2 High partner transport

Put a=ε² and c=1/2+a/4. Split the squared-size ranks into small [0,a], lower big [a,c], and high [c,1]. For ε>0, apply the above small pairing on [0,a] by scaling the squared ranks by a. It yields pair measure a/2 and sum distribution εZ. Each lower-big item u∈[a,c] and each small pair now demands one high partner; total demand mass c−a+a/2=1−c equals supply.

For a demand with partial size p, the required high partner has size at least 1+ε−p (positive and at most 1). We show the demand can be transported to the uniform squared-size interval [c,1] with every requirement met.

For high size threshold x=√v, v∈[c,1], write δ=1−x. Since ε≤1/2,

    1+ε≤2√c,

so ε+δ≤√c. Demand mass requiring partner size >x from lower-big items is exactly

    D1=(ε+δ)²−ε²=2εδ+δ².

The corresponding small-pair demand mass is

    D2=(ε²/2) F(1+δ/ε).

We require D1+D2≤1−x²=2δ−δ². If 0≤δ≤ε/2, (1) gives

    D2≤2εδ−2δ²,
    D1+D2≤4εδ−δ²≤2δ−δ².

For ε/2≤δ≤δ_max=1−√c, use D2≤ε²/2. It suffices that

    H(δ)=2δ(1−ε−δ)−ε²/2≥0.

This is concave in δ. At δ=ε/2 its value is ε(1−2ε)≥0. At δ=δ_max, D1≤c−a, so D1+a/2≤1−c=2δ_max−δ_max², giving H≥0. If the second interval is empty, nothing further is needed. Thus the threshold inequalities hold for every v.

For completeness, this is a sufficient one-dimensional matching criterion, not merely a necessary bound. The squared required size R on the finite demand measure has no atoms (the lower-big function is strictly monotone, and each of the three small-pair sum functions is strictly monotone in the interior of its half-interval). Set

    high squared rank = 1 − measure{demands with R greater than this R}.

The rank transform pushes demand measure to Lebesgue measure on [c,1]. For R≥c the proved inequality makes this rank ≥R; for R<c it is automatically ≥R. Hence every resulting pair or triple meets total size 1+ε. For ε=0, omit small pairs and use opposite squared ranks u and 1−u, whose square roots sum to at least 1.

The measure uses every size slot exactly once. Small-pair-plus-high triples have total mass a/2, two-big pairs mass c−a. Their sum is c−a/2=1/2−a/4. Applying the construction lemma proves liminf L_T(m)/T²≥1/2−(α−1)²/4. Together with §3 it proves Theorem 1.

### 5.3 Inversion to burning number

For a fixed aspect parameter a=m/√N in the second-phase range, put

    B=(√(2a²+16)−a)/2.

Then α=a/(2B) belongs to [1,3/2], and B²(1/2−(α−1)²/4)=1. To obtain an upper bound on b/√N, use T=ceil((B+η)√N) for fixed sufficiently small η>0; the limiting available capacity exceeds N, by the displayed capacity law (or the known first phase if α crosses 1). For the lower bound use T=floor((B−η)√N) and the capacity upper law. At α=3/2, if α(T)>3/2, instead use monotonicity in m and capacity upper bound at m'=floor(3T), which gives L_T(m)/T²≤7/16+o(1); as B²=16/7 this excludes T<(B−η)√N. The endpoint α=1 is similarly continuous from the first phase. Let η→0. The aspect endpoint is a=2αB=12/√7. No assumption about an optimizer using the configurations exactly is needed.

## 6. Higher-dimensional equal thin cross-section

Let j≥1, h=2^(j−1), m=2q+e, e∈{0,1}. A radius-(i−1) cube of side s_i=2i−1<m can meet at most one of the 2^j corner longitudinal lines; a large cube meets at most all 2^j. Summing horizontal widths on these lines yields, for T≥q,

    L_T(m,j)≤T²−q²+q²/2^j.

If T<q, it gives L_T(m,j)≤T²/2^j. The case q=0 is the path formula. For the lower bound, use all large cubes in separate full-transverse slabs, obtaining width T²−q². It suffices to cover q²/2^j−O_j(q+1) further columns with the q small cubes.

Partition the 2^j corners by coordinate-parity into two classes of h corners. Put p=floor(q/√2). Group 1,...,p in successive increasing complete blocks of h indices; discard the final incomplete block. Assign one cube per index in a block bijectively to the even corners, all active along a common longitudinal interval of length the smallest side in that block. Anchor each cube to its assigned transverse corner. Concatenate these blocks to form the even-corner stream. Independently group q,q−1,...,p+1 in descending complete blocks of h indices, with the analogous odd-corner stream. Use the same longitudinal origin for both streams.

If p'=h floor(p/h) and p''=q−h floor((q−p)/h), their exact stream lengths are

    A=(p'^2−(h−1)p')/h,
    B=(q²−p''²−(h−1)(q−p''))/h.

Both equal q²/(2h)+O_h(q+1), as seen by summing the first p' odd lengths or the upper block of odd lengths, respectively, and subtracting the total within-block shortening. Keep columns x from 1 through min(A,B), then discard the first 121h columns (or all columns if fewer). Let i and k be the minimum indices in the even and odd blocks at a remaining column. The even cumulative length through its block is at most (i+h−1)²/h; the odd length before its block is exactly

    [q²−(k+h−1)²−(h−1)(q−k−h+1)]/h.

Thus x≤(i+h−1)²/h and x is strictly larger than the latter odd length. Adding gives

    (i+h−1)²+(k+h−1)² > q²−(h−1)q.

For q≥h, since i,k≤q, this implies i²+k²>q²−7(h−1)q. Also k≥p+1>q/√2≥q/2. The discarded prefix ensures i≥10h: otherwise x≤(11h−2)²/h<121h. Consequently

    (i+k)²>q²−7(h−1)q+10hq≥(q+2)²

for q≥2 (the small cases are absorbed into O_j(q+1)). Therefore i+k≥q+2, and the minimal opposite-parity transverse side lengths have sum (2i−1)+(2k−1)≥m.

Why does this cover an entire transverse section, not just its corners? Given y∈[m]^j, select its nearest corner coordinatewise. Its inclusive distances d_l to that corner satisfy d_l≤ceil(m/2). If its corner cube's minimum side s covers all d_l, we are done. Otherwise d_l>s for some coordinate l; flip that coordinate to the adjacent, opposite-parity corner. Its inclusive distance there is m+1−d_l≤m−s, and all other distances remain at most ceil(m/2). The opposite side s' satisfies s+s'≥m and s<ceil(m/2), so s'≥max(m−s,ceil(m/2)). It covers y. This proves full coverage at every retained column. All designated boxes can be covered by their assigned-radius balls; truncate streams and project the centers as necessary. The small-cube width is min(A,B)−O_h(1)=q²/2^j−O_j(q+1), proving Theorem 2's capacity estimate. For bounded q or q<h the lower bound is harmless after enlarging its constant.

When a<2^(1+j/2), N>(q−1)²/2^j eventually, so T<q is impossible for a burning cover. The capacity formula for T≥q then inverts to the claimed limit (rounding and O_j(q+1)=o(N) are negligible). At the equality endpoint, if T<q use T²≥2^j N; if T≥q use the main-term capacity upper bound. Both give the same lower constant. For the upper constant use T≥q slightly above the claimed scale. This proves the closed interval. For unequal transverse sides whose ratios to a common m tend to 1, the same limit follows immediately by enclosing between cubes with minimum and maximum transverse sides.

## 7. Independent signed review B: original Conjecture 2.7

**ACCEPT — Agent 45, persistent nonauthor.** Reviewed exact Agent 10 author blob 47ad56a7d4aaea6a3ea792997e4e060dd9c5a17e, path strong-grid-asymptotic-agent10.md. Independent source check: Ambrose et al., arXiv:2509.20572v2, 2 Oct 2025, PDF p.8 text explicitly states b(P_n^⊠d)=Θ(n^(d/(d+1))) for every n,d≥1; rules p.1–2 propagate before ignition. PDF screenshot was attempted and returned cache miss; exact mathematical text was available. This review covers the uniform order and sharp thick-box proof, not later companion manuscripts.

Reconstruction:

* The Chebyshev metric and ball-cover criterion are proved in §2. For a T-round schedule, V≤sum_{i=1}^T(2i−1)^d. By convexity of x↦(2x)^d, midpoint integration yields sum≤(2^d/(d+1))T^(d+1), all integer d≥1 (linear equality when d=1). In cubes T≥n^(d/(d+1))/2 follows immediately.
* For T=ceil(2n^(d/(d+1))), if T≥n burn from one center (later legal arbitrary sources). Otherwise each side splits into at most ceil(n/T)≤2n/T subintervals of length ≤T. Product count ≤(2n/T)^d≤T/2. It is integral and fits the first floor(T/2) rounds; their radii cover every designated cell. This includes n=1, d=1 and varying d.
* For fixed dimension, reorder longitudinal side N=max n_i and transverse volume A=V/N. Let T≤m=min n_i, R be the largest remaining radius. If R≥ceil(2A^(1/d)), then Q=prod_{i≥2}ceil(n_i/R)≤2^(d−1)A/R^(d−1)≤R/2. Choose the first s≥0 for which s+1≥C_s=prod_{i≥2}ceil(n_i/(2(R−s)+1)). There is a crossing at s=Q−1 because width≥R; monotonicity of C_s and integer increments of s+1 ensure equality at the first crossing (including s=0). Use s+1 largest remaining radii for exactly C_s transverse cells in a slab of width 2(R−s)+1. Every cell fits the minimum radius. The nominal volume lost by shortening is at most 2d(s+1)s(2R+1)^(d−1)≤2d6^(d−1)A(s+1). The rounded cell volume is at most slab width times prod(n_i+2T). The unused final radii have total volume ≤6^d A T because 2ceil(2A^(1/d))≤6A^(1/d). Consequently if cumulative slab width H<N, nominal volume S_d(T) < V(1+K_d T/m) for a fixed dimension-only K_d: expand prod(1+2T/n_i)≤1+2(d−1)3^(d−2)T/m for d≥2; when d=1 the transverse factor is 1. The error AT≤VT/m since N≥m.
* Since S_d(T)≥(2^d/(d+1))(T−1)^(d+1), choose T=ceil(t0+1+D_d t0²/m), t0=((d+1)V/2^d)^(1/(d+1)), D_d=4K_d/(d+1)+1. In the stipulated t0=o(m) regime eventually T≤m and T≤2t0. Binomial lower bound on (T−1)^(d+1) implies S_d(T)≥V(1+K_d T/m), contradicting H<N. Truncate at the target side and use legal burning by §2. Thus original exact leading constant and claimed remainder hold. Every bound is deterministic; no finite numerical evidence is needed.

Source fidelity: the original Conj.2.7 is indeed the Theta-order assertion; the sharper constant is a companion interpretation justified by the preceding discussion of volume sharpness. d=1 is classical and d=2 thick rectangles were already treated by Mitsche–Prałat–Roshanbin, Theoretical Computer Science 746 (2018), DOI 10.1016/j.tcs.2018.06.036. The 2018 publisher metadata and abstract were accessible; full author PDF retrieval failed. Scoped searches for arbitrary-dimensional strong-grid burning and Conj.2.7 revealed the cited 2025 conjecture and the 2018 two-dimensional result, not a competing all-d proof. This supports but cannot certify external priority. Agent 31 already signed independent ACCEPT A on the same author blob. Both persistent mathematical reviews now exist, subject to Director's final novelty/status adjudication; no verified-count increment is claimed by this review.

## 8. Provenance and remaining scope

Bonato, *A survey of graph burning*, Contributions to Discrete Mathematics 16(1), 2021, pp.185–197, [DOI 10.55016/ojs/cdm.v16i1.71194](https://doi.org/10.55016/ojs/cdm.v16i1.71194), p.191 after Theorem 3.4, explicitly raises explicit bounds for strong fences. Published PDF text accessible; screenshot returned cache miss. The 2021 *Improved Bounds for Burning Fence Graphs* concerns Cartesian grids, not this Chebyshev metric. [Agent 31 first-phase exact theorem](thin-fence-exact-agent31.md) and the earlier Agent 10 thick-box theorem are credited. Scoped searches on 2026-12-01 did not identify a previous strong-fence second-phase or equal multi-thin formula. These are new candidate companion theorems, not a claim that the survey's broad open-ended question is completely closed. The next aspect regime α>3/2 allows three small squares per slice and invalidates the simple 1/4 weight; new optimal weights and resource configurations are required. The exact finite optimal second-phase capacity remains open; the present theorem is an asymptotic equality, with an explicit realizability proof rather than finite-test extrapolation.
