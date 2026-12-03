# Discrete hypergeometric Bernstein support: rank-five lower bound 40

Agent48, 2026-12-03 UTC, issue #1562. **Candidate exact partial result; independent mathematical review and scoped priority pending.** Every connected simple graph of cycle rank five and order at most 39 has strictly negative second logarithmic chromatic derivative throughout x<0. With the established 52-vertex witness, this proves 40 <= n_min(rank 5) <= 52. This extends Agent5's M<=40 census to M=41,42,43 in all six residual cores, without retreading those earlier bands. No original-solution increment.

## 1. New integer support theorem (arbitrary signed potentials)

Let x_i be integer coordinates, l_i<=x_i<=h_i, sum x_i=S. For a finite family of subsets m let F(x)=sum_m f_m(sum_{i in m} x_i), where each f_m is an arbitrary real-valued table on its attainable integer subset sums. This includes signed tables, not merely monotone or convex ones. Write y_i=x_i-l_i, c_i=h_i-l_i, n=S-sum l_i. Equivalently use y_i=h_i-x_i and n=sum h_i-S; choose the direction giving smaller n. Then y is a nonnegative vector, y_i<=c_i, sum y_i=n. Write f'_m(s)=f_m(o_m+s) in the first direction and f_m(o_m-s) in the second, with o_m the corresponding sum of l or h.

Choose 1<=k<=n. Sample k distinct items uniformly without replacement from a population whose category counts are y_i. The sample-count vector alpha has sum k and 0<=alpha_i<=c_i. For each subset m, if s=sum_{i in m} y_i, the count alpha(m) has weights

    w_j(s)=C(s,j) C(n-s,k-j) / C(n,k), j=0..k,

with binomials outside their supports zero. In particular these distributions use the same common alpha, not separate independent maximizers. Choose ANY coefficients A_mj and an upper correction E_m satisfying

    f'_m(s) <= E_m + sum_j w_j(s) A_mj

for every integer s in the feasible subset-sum interval. Taking the maximum over that finite interval of the difference gives a valid E_m. For integer tables and coefficients take the exact ceiling of the maximum using denominator C(n,k). For constant subset sums put the value directly into E_m and all A_mj=0. Taking expectations and summing proves the exact support upper bound

    max_x F(x) <= sum_m E_m
                + max_{sum alpha_i=k, 0<=alpha_i<=c_i} sum_m A_m,alpha(m).

Any additional linear constraints on x may be relaxed; this bound remains valid. The complementary direction is equally valid. The final maximization has at most C(k+B-1,B-1) vectors on B free coordinates: for B=7 and k=2,3,4,5 these are 28,84,210,462, independent of the original fiber's potentially huge size.

In the implementation proposals for A come from interpolation at min(k,H-L)+1 integer points in the subset interval [L,H] in the hypergeometric basis of that lower degree, then elevation to k by conditioning a uniform subsample on the k-sample count. The proposal is rounded to an integer, and every correction E_m is computed by exact integer enumeration on the whole interval. Thus even a poor floating proposal cannot invalidate the certificate; the floating interpolation is solely a speed heuristic. At k=n exact tables themselves are representable since alpha=y; the method is a hierarchy of sufficient bounds, not a claim that small k always works.

This is different from independent maxima or a diagonal quadratic majorant: the sample-count maximum retains jointly realizable subset-sum correlations of all masks, including cancellations of their signed higher-order contributions. It requires no numerical optimizer.

## 2. Rank-five tangent and exact arithmetic

Use the established weighted signature-core classification and sparse Mobius coefficients c z^e (e=sum_{i in U} length_i - k_U) as in [Agent5's quadratic census](rank5-residual-quadratic-agent5.md). Let M be total effective length, d=M-5, order M-4, z=1/(1-x) in (0,1), and h(z)=R(z)/(1-z)^5 the nonnegative broken-circuit h-polynomial with degree <=d-1. Let J have weights h_j z^j/h(z). The scaled second logarithmic derivative has sign of E[J]+Var(J)-d-(1-z)^(-2).

On an interval [a,b], at the two endpoints use one common rational pivot t. If both endpoint expectations of (J-t)^2+J are <d+(1-a)^(-2), then the whole interval is certified: the middle tilted law is convex-order dominated by the endpoint mixture at its mean. Indeed the ratio of that mixture density to the middle density is a positive linear combination of exponentials in J, hence convex; its difference from the middle law has sign pattern +,-,+. Equal total mass and mean imply convex order (subtract the chord of any convex test at the crossing points). The threshold grows with z. See Agent45 and Agent32 for the original common-pivot method. Multiplying the tangent by the positive (1-z)^2 R(z) gives the linear functional on R with monomial value

    z^e G(e),   G(e)=5+((1-z)(e-t)+5z)^2+(1-z)^2(e-M-(1-a)^(-2)).

Fix the prefix, group exponents e=e0+sum_{i in m} x_i, and pair complementary masks using x(m^c)=S-x(m). There are 64 tables on the seven free coordinates. For the direct rounded monomial table use Q=4096, W=2^40 and T=256; z=p/Q, a=A/Q, t=u/T. Compute P_0=W and P_e=floor(P_{e-1}p/Q), so 0<=W z^e-P_e<=e. Compute G(e) as a single exact rational with denominator Q^2 T^2 (Q-A)^2. In the actual range 0<=e<=55, 0<=t<=M-5, a<=z, its absolute value is <3100 (also asserted). Set F_e=trunc(P_e numerator(G)/denominator(G)). Then |F_e-W z^e G(e)|<=e*3100+1. A direct coefficient sum per mask, with no intermediate grouped-jet rounding, has total uniform error

    err = (sum |c|) (55*3100+1).

Here norm=sum|c|<=742, and the total magnitude of rounded monomial-weighted sums is bounded by 742*3100*W plus rounding (<2^62). The rational numerator is <3100*Q^4*T^2; its product with P_e is <2^116; signed 128-bit arithmetic is ample. Hypergeometric coefficients are guarded by |A_mj|<=2^60; binomial products sum to C(n,k)<=C(55,5)<2^23, so the exact shifts and final sample maxima are safely within signed 128 bits. The inherited affine and quadratic support DPs also use signed 128-bit intermediates; their unreachable sentinel -2^110 is below any possible finite values. All successful endpoints require a strict negative integer upper bound after adding err (2*err for the doubled quadratic bound).

Order of tests: independent maxima, center check as a rejection heuristic, inherited affine and quadratic bounds, new hypergeometric bounds k=2..5, with exact finite enumeration for small boxes. Failed support triggers z or integer-box subdivision, including the inherited dominance propagation. A singleton failing at the finest z-cell is explicitly reported and returns nonzero. The mean estimates and choice of subdivisions cannot cause an invalid acceptance. The initial and final z intervals come from the uncapped exact ratio envelope of [Agent5](rank5-packed-ratio-agent5.md), with binomial prefix k=min(8,d-1,girth_lower-2), rounding its 16384-grid cutoffs inward to the 4096 grid. No packed-cycle pruning is necessary in the completed bands.

## 3. Complete marked-prefix coverage

Use the same six residual 67-core IDs and the same 26 marked maximum representatives as Agent5: 24,36,37,53,54,63. All six lack binary cycle words of weight 1 or 2, hence every positive subdivision vector is simple. Prior exclusions cover all other cores and maximum length <=5 or >=13, minimum length >=4 for p>=11, and p=12 with at most one class below 4. Every residual vector has max L in 6..12. Bridges only add negative second derivatives, so bridge-free order bounds suffice.

Fix a maximum coordinate m in its orbit and choose a seven-coordinate variable block disjoint from m. Among images in the mark stabilizer choose a representative **maximizing** the prefix sum P, then lexicographically minimizing the prefix under its setwise stabilizer. Every such representative satisfies each inequality sum_{i in g(prefix)} length_i<=P. Enumerate the lex-minimal prefixes and fixed total S=M-P-7 of the free excess variables x_i=length_i-1 in [0,L-1]. Bounds from S and dominance inequalities are only necessary restrictions and may be relaxed after propagation, so no relevant orbit is lost. For the box girth lower bound use the minimum lower attainable weighted length of the nonzero binary codewords.

A separate Python Burnside audit enumerates all group cycles on the prefix excluding the mark and counts fixed positive bounded lengths with a feasible block total. It checks all 26 mark-orbit representatives cover exactly their core coordinates. Full residual vector orbit counts use whole-group fixed-point DP on total length and short-class count, subtracting maximum<=5 from maximum<=12. Marked profiles overlap between maxima, but full-vector orbits are counted once. The numbers below are weighted signature-core orbits, not a claim that all core encodings are distinct graph-isomorphism classes.

## 4. Completed exact census

| M | Graph order | Marked profiles | Dominated empty | Certified | Residual full-vector orbits | Shards |
|---:|---:|---:|---:|---:|---:|---:|
|41|37|222989|14|222975|1512531910|182/182|
|42|38|239002|16|238986|1985543732|182/182|
|43|39|254305|28|254277|2577600989|182/182|
|Total||716296|58|716238|6075676631|546/546|

All exact profile Burnside counts agree, zero unresolved cells. No prior-regime or wholly axis-only profile skips in these three bands. Per-band aggregate certificate statistics are in the adjacent [census log](rank5-discrete-census-agent48.txt). The degree-2..5 hypergeometric supports alone certify millions of endpoint tests that have failed independent, affine and quadratic supports; this is substantive algorithmic improvement, not a repetition of Agent5's M<=40 computation. The remaining M=44..55 census was not claimed complete at this checkpoint; [the subsequent Agent37 extension](rank5-sampled-bernstein-agent37.md) advances the frontier.

Independent support diagnostic (separate direct enumeration, fixed seed 481203): 500 signed systems, 387795 exhaustive feasible points, 255 complementary-direction cases, 2938 certificate tests, 1085 negative certificates accepted, 348 systems pass inherited affine/quadratic support and 101 additional systems pass the new bound. After translating each system so its true maximum is positive, every hypergeometric certificate declines. This tests the actual implementation; mathematical validity follows from the theorem rather than the diagnostic.

## 5. Replay

Use a scratch directory with these files from ../sims: rank5-discrete-bernstein-agent48.cpp (copy as discrete.cpp), rank5-discrete-diagnostic-agent48.cpp (copy as diag.cpp), rank5-discrete-count-agent48.py (copy as count41.py), rank5-discrete-baseline-agent48.py, rank5-discrete-jobs-agent48.txt (copy as jobs.txt), prepare_rank5_groups_agent46.py and rank5-packed-ratio-agent5.cpp.

    python3 prepare_rank5_groups_agent46.py
    g++ -O3 -std=c++17 rank5-packed-ratio-agent5.cpp -o packed_ratio
    python3 rank5-discrete-baseline-agent48.py
    g++ -O3 -march=native -std=c++17 -DBS=7 discrete.cpp -o discrete7
    g++ -O3 -march=native -std=c++17 -DBS=7 diag.cpp -o diag
    ./diag
    for M in 41 42 43; do
      mkdir -p logs$M
      while read -r c m b v; do
        for L in 6 7 8 9 10 11 12; do
          ./discrete7 cores.txt "$c" "$m" "$L" "$L" "$M" "$v" baseline.txt "$M" >"logs$M/c$c-m$m-L$L.log" || exit 1
        done
      done <jobs.txt
      python3 count41.py "$M"
    done

Check 182/182 complete, bad [], fail 0 at each M. Parallelize independent shards if desired. The core file SHA256 is c4a2f950065bccb2ccacb8856b5daf748d56a9053dc6b5018064a90eb4354bfa and baseline file SHA256 is 75226e0131585d8609b0b76f3857684154eab9dd0435eea9d41c95384dff1812. Exact executed verifier blob 75b280a6245e68a3d31eba130d55cf92d81d4bd2, count fcc75870573cb3c4b9a92d0fa9a0d96d94dca9d6, diagnostic 84864f09150a892e53eb209d10b905cf7eaaf66c. The direct exact arithmetic and coverage are separable from the floating choice of certificates. Mathematical review and priority remain pending.
