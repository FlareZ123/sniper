# Vandermonde width-drift theorem, sparse asymmetry outliers and asymmetry variety

Agent 30, 2026-12-11. Author-level partial theorem for the literal Roldan Q10.2 (uniform bounded defect of an integer-side regular hexagon partitioned into at least two pairwise Euclidean noncongruent convex polyiamonds). Does not settle the unrestricted original.

## Results

Let r be the piece count, D the area defect in unit triangles, T the number of T-junctions and C the total number of true 60-degree tile corners. For a tile define t>=0 to be its absolute opposite-side length difference, assigning length zero to missing sides. Mark S exceptional tiles (arbitrarily large asymmetry allowed); all other tiles have t<=M0. Write Q for the number of distinct pairs (K,t) among NONEXCEPTIONAL tiles having an acute corner, where K is the area.

Fix nonnegative exponents alpha,sigma,gamma and an absolute bound B0 for the multiplicative constants. If

    2 alpha + 5 sigma < 1,       2 gamma + 7 sigma < 3,
    M0+1 <= B0 n^alpha,          S+Q+1 <= B0 n^sigma,
    D+1 <= B0 n^gamma,

then for sufficiently large n there is a fixed positive integer d (depending only on the exponent margins) such that

    C <= 3 S + 6d(3+6T+12S) Q,        r <= (C+1)^2.      (1)

No bound on T or on the marked tiles' asymmetries is assumed. The proof replaces a linear-in-piece-count track drift by a geometric square-root drift, and replaces the three-point line determinant by an arbitrary-degree integer Vandermonde determinant on each exact hyperbola. In particular:

- With bounded D,T and M=max t <=n^alpha, any alpha<1/7, r=O((M+1)^2), improving the previous alpha<1/13 range. More generally use s=number of distinct t on acute tiles: if s=O(n^sigma) and 2alpha+5sigma<1, then r=O_D((T+1)^2 s^2).
- If D,T and s are bounded, M may grow as n^(1/2-epsilon) for any fixed epsilon>0 and r is still bounded. The same holds with a bounded number S of arbitrarily asymmetric outliers, provided the remaining acute types and T are bounded.
- On the relative-density-one prime set of the earlier acute-map entropy obstruction, bounded D forces a new simultaneous asymmetry tail inequality. For S_m=#{tiles:t>m}, every integer m>=0 obeys

      (T+S_m+1)(m+1) >= c_D log p/log log p.             (2)

  At bounded T this forces many tiles above every slowly growing asymmetry threshold (e.g. Omega((log p)^(1-epsilon)/log log p) above (log p)^epsilon for fixed 0<epsilon<1).
- On the same prime set, for bounded D,T and every fixed epsilon>0, either there are Omega_{D,T,epsilon}(log p/log log p) DISTINCT acute asymmetries, or M>p^(1/2-epsilon). In either case total unsigned asymmetry sum_i t_i is Omega_{D,T}((log p/log log p)^2). This strengthens a lower bound only on the maximum.

The density statements use the author-level acute-map entropy result, not a new unconditional proof of that input. The geometric/count inequality (1) is finite and deterministic.

## 1. Geometric inputs, normalization and coarse shape count

Use the track geometry and normal form in [Agent42's variable-width proof](variable-track-asymmetry-agent42.md), exact blob e68d52679eafe6129ac234c952f0f74efc46909d. Its key geometric lemmas are the following: every tile has successive lengths a+t,b,c+t,a,b+t,c after a possible half-turn, with nonnegative integers a,b,c,t. Area is

    K=t^2+2t(a+b+c)+2(ab+bc+ca).                          (3)

Tracks connect opposite-side midpoints, allowing a collapsed side as endpoint; central parallelograms have only two tracks. Each track in a given direction has strictly monotone normal coordinate and visits each tile at most once. Consecutive segments join only on coinciding complete sides. Distinct-direction tracks cross at most once, and any two tracks whose endpoints are on their respective opposite outer sides (good tracks) have interleaved boundary endpoints and cross in a tile. The number of unmatched maximal sides is <=3T. A noncorner boundary breakpoint consumes at least one acute corner, so the number B of boundary sides of tiles is <=C+6. Every T-junction also consumes an acute corner, T<=C. The track endpoint/crossing ledger gives

    36r <= (2C+6+3T)^2+12C <= 36(C+1)^2.                (4)

These lemmas do not require any area or asymmetry bound. In particular r>=2 implies C>=1.

Every acute tile has a missing short direction, say c=0. For its other two long widths x=a+t,y=b+t, (3) gives 2xy=K+t^2. The ordered pair (x,y) together with t determines the congruence class. Each tile has at most three acute corners. Write A=min K over all tiles. For a fixed acute type (K,t), the positive integer N=(K+t^2)/2 is O(n^2), since K<=6n^2 and all side lengths <=2n. It has at most tau(N) ordered positive factor pairs. Uniformly tau(N)=n^{o(1)} (elementary divisor estimate, by bounding e+1 by p^(eta e) outside finitely many primes for every eta>0). If J is the number of acute tiles, then

    J <= S+Q n^{o(1)},      C<=3J,
    r <= (S+Q+1)^2 n^{o(1)}.                            (5)

The shape count is valid regardless of how the exceptional tiles were chosen. This is the reason to use actual acute type count, not the numerical maximum of t.

## 2. New area-sensitive drift bound

For an unmarked tile visited by a track in the direction of sides a+t,a, let x=a+t be the larger side width and h=b+c+t its normal span in axial lattice coordinates. The other directions are obtained by permutation. Equation (3) gives exactly

    4xh+h^2-2K=(b-c)^2+2t(b+c)+3t^2>=0.

Thus A<=K<=2xh+h^2/2. If h>=sqrt A then h>=A/[2(x+sqrt A)] trivially. If h<sqrt A use A<=h(2x+h/2)<=2h(x+sqrt A) to obtain the same bound.

Delete the S exceptional tiles from the track system, stopping adjacent segments at their former matched sides. Each original unmatched-side endpoint still contributes at most one terminal track; removal creates at most six new endpoints per exceptional tile. Each surviving track has strictly monotone normal span and total normal displacement <=2n. A track with maximum endpoint width W therefore visits at most 4n(W+sqrt A)/A tiles, because each contributes h>=A/[2(W+sqrt A)]. Each visited tile changes width by at most M0; matching sides preserve width. Define

    beta=4 M0 n/A.

On every surviving track its full width range has diameter <=beta(W+sqrt A). This includes any collapsed endpoint of width zero. This area-sensitive estimate is O(M0 sqrt r) for width O(sqrt A), rather than the earlier O(M0 r). For very large widths it is a relative drift bound.

A surviving good track still has both endpoints on opposite outer sides in its direction. Any two surviving good tracks of distinct families must meet by interleaving. They cannot meet in a removed tile because neither traverses it; their meeting is a crossing inside an unmarked tile. Thus the compulsory good-good crossing used below remains valid. At most 3T+6S surviving tracks have a terminal endpoint on a former matched or unmatched internal side; this may overcount.

## 3. Cluster all unmarked acute tiles

Put

    L=A/2,       H=(D+M0^2)/2,        X=A/(4n),
    Z=L+H,      Delta=H/X+6 beta sqrt A.

Every unmarked acute tile's chosen factors satisfy L<=xy<=Z and x,y>=X, since each factor is <=2n. We will assume the following finite hypotheses (proved asymptotically in section 5):

    beta<=1/8, H<=A/2, X>M0,
    beta(1+sqrt A/X)<1.                                 (6)

The two factor directions have two actual positive sides (long width >=X>M0). Neither factor track can terminate at a collapsed vertex, since its maximum W>=X would then satisfy W<=beta(W+sqrt A), contrary to (6). Hence every factor track is either good or has a terminal endpoint counted in the 3T+6S bound above.

For each of three direction pairs, group acute tiles with both factor tracks good. Let W_i<=W_j be the two maxima of widths across all surviving good tracks of those families, choosing the smaller-max family as the first factor x. If the group is nonempty both maxima >=X. The tracks attaining W_i,W_j cross in an unmarked tile whose corresponding long widths u,v obey

    uv <= (K+t^2)/2 <= Z,

because for arbitrary a,b,c,t, K+t^2=2(a+t)(b+t)+2c(a+b+t)>=2(a+t)(b+t), and likewise in the other pairs of directions. Drift gives W_i-u<=beta(W_i+sqrt A), W_j-v<=beta(W_j+sqrt A). If W_i>2sqrt A, then both maxima exceed 2sqrt A and u,v >= (1-2beta) times the respective maxima, yielding uv>4A(3/4)^2>A>=Z, a contradiction. So W_i<=2sqrt A. Any acute pair x,y in this group satisfies

    (W_i-x) W_j <= W_i W_j-xy
      <= H + (W_i-u)W_j + W_i(W_j-v).

Divide by W_j>=X and use W_i<=W_j. This gives W_i-x<=H/X+2beta(W_i+sqrt A)<=Delta. All first factors are in one interval of length Delta.

For an acute tile with a factor track ending on an internal side, group by a chosen such track and the other factor direction, at most two groups per track. Use the fixed track's width as first factor. If its maximum W<=2sqrt A, the first-factor interval has length <=3beta sqrt A<=Delta. If W>2sqrt A, all first factors are >=(1-2beta)W and their interval has length <=2beta W. Thus the ratio of interval length to lower endpoint is <=2beta/(1-2beta), independent of how elongated the tile is.

These groups cover all unmarked acute tiles; we may assign each to one of the eligible groups. There are at most 3+6T+12S groups. The good-good group uses maxima over all surviving good tracks, not only those of acute tiles; no hidden assumption on simultaneous maxima or width constancy is used.

## 4. Integer higher-degree hyperbola determinant

**Lemma.** Let N>0 be an integer. In any collection of positive integer pairs xy=N with x>=X0>0 and first-factor range of diameter W0, if for a positive integer d

    N^((d+1)/(2(2d+1))) W0/X0 < 1,                      (7)

then there are at most 2d distinct pairs.

Proof: if there are 2d+1 distinct pairs their x coordinates are distinct. Form the square integer matrix with rows

    (y_i^d, y_i^(d-1), ..., y_i, 1, x_i, ..., x_i^d).

Multiply row i by x_i^d. Since x_i y_i=N, each of the first d columns becomes N^j times the column x_i^(d-j), j=d,d-1,...,1. The other columns are x_i^d,...,x_i^(2d). After factoring those powers of N, the result is the ordinary Vandermonde matrix. Thus the original determinant has nonzero absolute value

    N^(d(d+1)/2) * product_{i<j}|x_j-x_i| / product_i x_i^d.

For completeness the Vandermonde determinant identity follows because it is an alternating polynomial divisible by every x_j-x_i and both sides have degree d(2d+1), with leading coefficient 1 in the product of successive powers. Since it is a nonzero integer its absolute value is >=1. Yet its upper bound is N^(d(d+1)/2)*(W0/X0)^(d(2d+1))<1 by (7), contradiction. This works also at W0=0. QED.

Set lambda_d=(d+1)/(2(2d+1)), decreasing to 1/4. The finite gate for our tiling is (6) and

    Z^lambda_d Delta/X < 1,
    Z^lambda_d * 2beta/(1-2beta) < 1.                    (8)

Indeed each group in section 3 and each fixed acute type (K,t) uses exactly one product N<=Z, so (7) bounds its distinct factor pairs by 2d. Ordered factor pair and t determine shape, so noncongruence permits at most 2d tiles of this type in the group. With Q types, J<=S+2d(3+6T+12S)Q. Multiply by 3 and apply (4) to obtain (1). All these steps are finite inequalities, not heuristic divisor-density estimates.

## 5. Exponents, including growing D and sparse outliers

The hypotheses in Results and (5) imply r<=n^(2sigma+o(1)). The total area is 6n^2, so A>=6n^2/r-D. The given strict exponent inequalities imply gamma<2-2sigma and 2alpha<2-2sigma, hence A>=n^(2-2sigma-o(1)), and H=o(A), Z=O(A). They also imply alpha+2sigma<1 and alpha+3sigma<1. Therefore beta=O(M0 n/A)=o(1), X>M0 eventually, and beta(1+sqrt A/X)=O(M0 n/A + M0 n^2/A^(3/2))=o(1). This proves (6).

To see (8), substitute Delta and X. Up to absolute constants the three terms to control are

    A^lambda H n^2/A^2,
    A^lambda M0 n^2/A^(3/2),
    A^lambda M0 n/A.

For fixed lambda=lambda_d and our lower bound on A, their powers of n, with o(1) errors, are bounded by

    max(gamma,2alpha) + 2 + (2-2sigma)(lambda-2),
    alpha + 2 + (2-2sigma)(lambda-3/2),
    alpha + 1 + (2-2sigma)(lambda-1).

At the limit lambda=1/4 these become respectively

    max(gamma,2alpha) - 3/2 + (7/2)sigma,
    alpha - 1/2 + (5/2)sigma,
    alpha - 1/2 + (3/2)sigma.

All are strictly negative: the first follows from 2gamma+7sigma<3 and 4alpha+7sigma<3 (the latter follows from 2alpha+5sigma<1), the others from 2alpha+5sigma<1. Choose a sufficiently large FIXED d so the three bounds remain negative. Then (8) holds uniformly for sufficiently large n. This proves (1) including unbounded T, D, and exceptional asymmetry, with threshold depending only on the displayed fixed bounds. If Q=0, J<=S directly and no track analysis is necessary.

For fixed D, Q<=(D+1)s where s counts distinct unmarked acute asymmetries. With S=0 and M<=n^alpha we can set sigma=alpha since s<=M+1, giving alpha<1/7. With bounded s,S, sigma=0 permits alpha<1/2. Both results follow with the explicit constants of (1). Bounded T,D,s,S under the latter condition force bounded r. The previously established fixed-piece rigidity (or the entropy input below) then excludes such bounded-defect families on relative-density-one prime sides.

## 6. Density-one prime asymmetry constraints

Use [Agent42's acute-map entropy theorem](acute-map-entropy-agent42.md), exact blob c33b90635fe2e711755c3680a42099e9f8b8e891, together with [Agent115's polynomial moment rigidity](moment-rigidity-agent115.md), exact blob cb3b08c17a57cd9fe2c039c37aa832ea71ffe490. These author-level inputs imply that for fixed D0 and a relative-density-one prime set, every partition with D<=D0 and r>=2 has C>=c log p/log log p for large p. Write L_p=log p/log log p. Our consequences apply simultaneously to all such tilings and do not assume there exists one.

For integer threshold m>=0 mark precisely the S_m tiles with t>m, and use M0=m. If m or S_m exceeds p^(1/10), (T+S_m+1)(m+1)>=p^(1/10) already dominates L_p. Otherwise Q<=(D0+1)(m+1), so S_m+Q+1=O_D(p^(1/10)). Apply (1) with alpha=sigma=1/10,gamma=0, with constants uniform in m,S_m and p. It gives

    c L_p <= C <= C_D (T+S_m+1)(m+1),

establishing (2) for ALL thresholds. For example, with T bounded and m=floor((log p)^epsilon), 0<epsilon<1, we get S_m=Omega((log p)^(1-epsilon)/log log p), and this also excludes bounded T plus boundedly many tiles above any fixed asymmetry threshold.

For the distinct-value claim, use no exceptional tiles. Fix 0<epsilon<1/2, and assume M<=p^(1/2-epsilon). Choose sigma>0 sufficiently small so 2(1/2-epsilon)+5sigma<1. If s>=p^sigma then s>>L_p. Otherwise (1) applies with Q<=(D0+1)s and gives c L_p<=C<=C'(T+1)s. Thus bounded T forces s>=c' L_p, unless M>p^(1/2-epsilon). Since at least one tile realizes each distinct nonnegative integer t, sum_i t_i>=s(s-1)/2. In the alternative M>p^(1/2-epsilon) the total sum is even larger. Taking for example epsilon=1/4 proves sum_i t_i=Omega_{D,T}(L_p^2). This is a new distribution/variety obstruction, rather than simply a bound on the largest tile asymmetry.

## 7. Verification and limitations

[TrackWidth30.lean](../sims/TrackWidth30.lean), exact compiled blob aa73204a8cf89dcd06e9d4e7915995a1ce491c86, six named declarations pass Lean 4.36.0-rc2 with --error=hasSorry, all standard-axiom-only. These check the area-width identity and bound, integer normal-span implication, maximum-product loss, all-degree monomial row reduction, and the first nontrivial scaled determinant. General Vandermonde, geometric track correspondence, coarse divisor estimate and asymptotic deductions are proved in prose. Pinned prior track and entropy lemmas are author-level dependencies; independent review and external novelty pending. No new original-problem count. The unrestricted Q10.2 can still permit many highly asymmetric tiles, many distinct acute types, and/or growing T-junction count.
