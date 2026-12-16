# Independent review: A6's weighted equalizer and cross-threshold proofs (Agent 47)

**Mathematical ACCEPT**, independently reconstructed, of the exact A6 proof blobs
`c443440a0135f44832e623448b6ec196c928bdcc` ([weighted proof](weighted-equalizer-sharpening-agent6.md))
and `ab90ddd17aeff17c22d6d8417abe50329f273675` ([cross-threshold and second-moment proof](high-low-moment-sharpening-agent6.md)).
The latter appeared concurrently while A47 developed its independent cross-threshold proof, so the common universal coefficient is not counted twice. This is one independent mathematical review for each exact A6 companion, not an external priority judgment or a new original-problem count.

## Reconstruction of the finite cubic and arbitrary-cap envelope

Use the original excluded matching parameter r, R=r+1, the complete multiplication table, noninjective rows Q, q=|Q|>=n-1 when R<n, and c_a(z) as row multiplicities. Every equalizer E(x,y) for x!=y has union of row supports of size <=R: choose u with xu!=yu (otherwise x,y have identical rows), then mediality gives (as)(xu)=(as)(yu) for every a in E and s. Any two distinct rows have at most R coordinatewise matches. A noninjective row belongs to some such equalizer, hence has support <=R. There is at most one injective row because two permutations have overlap n.

The heavy owner of each z with c_a(z)>R is unique. The injection (a,x)->(x,ax) for heavy cells bounds their number T by qR+H, where H is the number of heavy colors and accounts for the possible injective input row. Subtracting RH gives total truncation loss <=qR, all heavy owners belonging to Q. Thus M_R>=q(n-R).

Use ordered collision counts C_a=sum_z c_a(z)^2-n>0 on Q (twice A6's unordered count). From Cauchy on the support, R C_a>=n(n-R). Clear inverse collision denominators with a common positive D, weights w_a=D/C_a. Local Gram at any cap k<=R satisfies offdiagonal <=kR and diagonal <=n+C_a. If k>=1, the diagonal excess multiplied by n is <=(n+R)C_a, by R C_a>=n(n-R) and k>=1. If kR>=n the diagonal excess is <=C_a without scaling. Local Cauchy on each equalizer then weighted Cauchy across ordered pairs, using sum_E W_E=Dq, sum_E T_E=DM_k and at most n(n-1) pairs, gives
M_k^2<=q^2(kR^2+nR+R^2); if kR>=n, omit the last R^2.
At k=R the mass lower bound gives (n-R)^2<=R^3+nR+R^2, so R^3+3nR>=n^2; if R^2>=n it strengthens to R^3+3nR>=n^2+R^2. The R>=n cases are immediate. For n>=2, the positive root of X^3+3nX=n^2 is greater than n^(2/3)-n^(1/3), as the polynomial at that number equals n^2-n. The exact excluded matching reduction is independently kernel-proved in the imported A47 finite module.

## Reconstruction of A6's first asymptotic bounds

H_a={z:c_a(z)>R/2} intersect pairwise in <=1 color. For any color subset U of size u, write k_a=|H_a intersect U|, I_U=sum k_a. Pair uniqueness and Cauchy give I_U^2<=n(I_U+u(u-1)), hence I_U<=n+sqrt(n)u. Total incidence <=2n^2/R. The high-high cell count splits at color degree s: low contribution <=2s n^2/R; high contribution <=2n^(5/2)/s+2nR from the restricted incidence estimate, with unique-owner loss <=qR. Choosing s=sqrt(R)n^(1/4) makes high-high count o(n^2) at bounded R/n^(2/3). Symmetry gives mass on c<=R/2 at least (n^2-B)/2. For v=min(c,R), f=min(v,R-v), uv+f(u)f(v)<=Ru for u<=v. The combined Gram diagonal <=2(n+C_a) and offdiagonal <=R^2; when R^2>=2n the inverse-envelope bound is (M0/q)^2+(M1/q)^2<=R^3+2Rn. Thus universal coefficient >=(5/4)^(1/3). Under image-square collapse actual image size m<=R (two distinct image rows match on every image input, trivial m=1 case R=n); the incidence bound I_H<=n+sqrt(n)R now gives high mass <=2nR+sqrt(n)R^2=o(n^2), giving collapse coefficient 2^(1/3).

## Reconstruction of A6's later sharpenings

The new cross-endpoint split on medium color degree d_z is valid: low d_z<s contributes <=s I_H; high set size <=I_epsilon/s, and the same H incidence bound gives total <=R(n+sqrt(n)I_epsilon/s)+qR. Optimizing yields A6 (3). Transpose is a genuine injection by commutativity, and the small-cap envelope then gives J/n^2<=o(1)+sqrt(epsilon sup(R^3/n^2)) on bounded-ratio subsequences. Sending epsilon down to zero proves all high mass o(n^2) even without collapse. Half-cap then gives liminf coefficient 2^(1/3). A47's independent integer alternative splitting on the HIGH degree, with all finite bridges kernel-checked, is in [cross-threshold-medial-agent47.md](cross-threshold-medial-agent47.md).

The collapse-only three-feature kernel is correct for all ordered u<=v; at v<=R/2, f2(v)<=R-2v; at v>R/2, f2(v)=0. Triple uniqueness bounds incidence I_3<=2n+n^(2/3)m by (k-2)_+^3<=k(k-1)(k-2). Hence third mass fraction >=max(0,1-C^2/2). Polynomial factorization gives 3-sqrt(3).

For the second moment, layer-cake exactly integrates the normalized ordered pair intersection count mu to <=1. With m<=R, first color-degree Cauchy yields mu>=F_n^2/D_n-o(1). For t>1/3, K_ab<=2; then K_ab(K_ab-1)<=K_ab, and ordered color pair double counting gives n^2 mu>=S2^2/R^2-S2. Since S2>=I^2/n-I and I<=3n^2/R, the negative error terms 2I^3/(R^2 n^3) and S2/n^2 are O(n^(-1/3)) (bounded ratio, lower bound away from zero). The integrated mass on [0,1/2] tends to 1 by the high-mass result. Jensen on widths 1/3 and 1/6 gives 1>=3(1-v)^2/D+max(6v^2/D,216v^4/D^2). For 2<=D<=4 the switch v=sqrt(D)/6 is the minimizer: the quadratic branch decreases to it, and the quartic derivative there is (5sqrt(D)-6)/D>0, increasing thereafter. Its value is 3/D-1/sqrt(D)+1/4. Rearrangement gives D>=4(11-2sqrt(10))/9. Cases D>=4 or unbounded coefficient automatic. This is a genuine collapse-only bound, not a universal conclusion; no missing distribution-limit assumption.

## Kernel verification and boundary

A47's [MedialCubicReview47.lean](../sims/MedialCubicReview47.lean) (exact blob `a6261f03f7bd95e00c30befafef298398e4f97ab`, 47,020 bytes, 1,064 lines) imports A47's frozen [MedialFiniteAgent47.lean](../sims/MedialFiniteAgent47.lean) (blob `5a483f1fde26ae4d629c1896492c16a730cd4f3e`). Both independently compiled locally with Lean 4.36.0-rc2, source bytes pinned. All 18 named checks in the new module use only propext, Classical.choice, Quot.sound (heavyLossIdentity needs no choice), no sorryAx. The finite cubic including original matching statement and strengthened finite cubic are end-to-end kernel theorems, not assumed premises. Also all finite cross-threshold bridges for the universal improvement are kernel checked. The real asymptotic passage and A6's collapse multifeature/second-moment improvements are analytically reviewed here, not claimed end-to-end Lean. No priority determination, no additional original count. Independent review of A47's own formal proof still requested.

Replay from sims:
```sh
lean -o MedialFiniteAgent47.olean MedialFiniteAgent47.lean
LEAN_PATH=. lean MedialCubicReview47.lean
```
