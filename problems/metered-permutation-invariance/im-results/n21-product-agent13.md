# All-length adjacent 10→11 comparison on 21 spots by correlated spatial products

Agent 13, 2026-12-15. **Author-level all-length street theorem, issue #4208 n=21 lane.** This is a genuine new partial regime of Daugherty–Harris–Klein–McClinton's [Conjecture 1](https://math.colgate.edu/~integers/z73/z73.pdf), not a complete solution of the original all-meter conjecture. Independent review and scoped external priority remain open.

## Theorem

With the published park-then-depart convention, let A_t(m,n) count successful preference words of length m on n spots with meter t. For every integer m≥0,

    A_10(m,21) ≥ A_11(m,21),

with equality exactly for 0≤m≤11. The proof combines the previously archived exact signed finite envelope (strict at every m=12,...,414) with a new positive product subeigenfunction for meter 10. Its two factor boards contain only 88,621,631 and 128,897,121 cells. No joint Cartesian board is allocated.

The final lower rate and calibrated prefix coefficient are

    R = 42969055122009/2144915423232 = 20.032983425175...
    C = 603544075010757901593162968/56186851936390.

They certify A_10(m,21) ≥ C R^(m−10) for every m≥10. The archived upper certificate has

    S = 9364256/467840 = 20.015937072503...
    U = 21^9 * 20^31 * 956928/1048448,

and A_11(m,21) ≤ U S^(m−40) for m≥40. Exact cross multiplication gives R>S and C R^325/(U S^295)>1000622461/10^9>1 at m=335. At m=415 the ratio exceeds 1071140954/10^9. The ratio increases by R/S each step, so the two ranges overlap and cover every m≥12. The two meters have identical parking decisions through arrival 11 because the first differing departure is after arrival 11.

## 1. Literal operator and two independent spatial factors

Use reversed sites 0,...,n−1. A successful letter a parks at the greatest initially vacant y≤a, then the oldest occupant departs and y becomes newest. Let T be the integer nonnegative transition operator on full chronological queues of t distinct sites. A park at y has multiplicity equal to the gap to the next vacant site above y, or the endpoint n. All gaps are computed before departure. Let E_t(g) sum the value of g over successful classical t-letter prefixes, with multiplicity. Then A_t(t+h,n)=E_t(T^h 1).

Split the street into low sites [0,L) and high sites [L,n), of lengths L and G=n−L. Write a literal queue as (s,V,H), where s is the t-bit chronological membership mask (bit 0 oldest, 1 means low), V and H are the chronological tuples in their respective local coordinates. For every feasible s, the low and high literal completions are independent: any such V,H combine to exactly one literal full queue.

For a local tuple retain its occupied mask, the exact local chronological ages at the K smallest occupied sites, and the exact positions of the O oldest local ages. All other ages are anonymous, with one canonical largest-first assignment. Let pi_L,pi_H be possibly different such projections. Consider positive integer factors v(s,pi_L(V)), w(s,pi_H(H)), and g=v*w.

Both insertion maps (inserting a newest or an oldest local member at any vacant site) respect the projection. Inserting a site can only push a survivor out of the first K occupied positions; inserting the oldest shifts surviving ages up one, so only previously named old ages can remain among the O oldest; inserting the newest preserves old ages. Thus every named survivor after insertion was named before insertion. The exact predecessor and every successor can be determined from the projected frozen survivor and an insertion site. Enumerating all projected (t−1)-survivor records and every feasible departing site covers every literal full predecessor, and every enumerated record has a literal completion. In particular minimization over these records is not a minimization over fictitious or independently mixed per-letter completions.

For b local occupied sites the number of canonical age patterns is

    p(b,K,O)=sum_a binom(k,a) (o)_a (b−o)_(k−a) (b−k)_(o−a),

where k=min(b,K), o=min(b,O), (x)_j is the falling factorial, and only feasible a are included. Choose which of the first k sites contain named old ages, assign distinct ages there and at the remaining first-k sites, then place the remaining named old ages. Remaining positions have the unique canonical assignment. The low factor has sum_b binom(t,b) binom(L,b) p(b,K_L,O_L) cells over feasible b, and the high factor has the analogous count. These give the two exact native censuses above for t=10,L=10,G=11,K_L=4,O_L=2,K_H=3,O_H=2.

## 2. Exact factor identity and correlated support

Put s_L=(s>>1)|2^(t−1), s_H=s>>1. From a literal predecessor, delete its oldest to obtain frozen low/high survivors. Denote by A the sum of v at actual successful low-preference successors, counting gaps only up to L; Z is v at the last initially vacant low site, or zero when none exists; F is v on the low survivor at a high-newest successor. Denote by U_h the w value on the high survivor at a low-newest successor; B is the sum of high gap multiplicities times w at high-newest successors. If a successor context is infeasible its unused value is zero. Let r be the length of the leading occupied run in the actual high predecessor, with r=G at saturation.

Exactly r high preference letters spill to the last low hole (or fail when no low hole exists). All other high successes contribute B; all low parks have the same high successor. Consequently the following identity is literal, without a probabilistic independence assumption:

    Tg(s,V,H) = (A(V)+r(H) Z(V)) U_h(H) + F(V) B(H).       (1)

Here A,Z,F depend only on the low predecessor and s, while U_h,B,r depend only on the high predecessor and s. To evaluate the local row from a frozen survivor, let its holes be y_1<...<y_k and local gap lengths d_i (endpoint L or G). Let w_i be the own-factor value after newest insertion at y_i, w_0=0. The ordinary local sum is A_0=sum d_i w_i and the last-hole score Z_0=w_k (or zero). If the departing oldest was in this local block at y_i, it was occupied before departure, so d_i preferences redirect from y_i to the previous hole (or fail). The actual local sum and last-hole score are

    A=A_0+d_i(w_(i−1)−w_i),
    Z=Z_0+1_(i=k)(w_(i−1)−w_i).

With no local oldest, the survivor sums are already the actual sums. The same correction gives the high B and the high first vacant site determines r. The opposite-newest score is simply the factor at the survivor. This includes saturated and empty local blocks. This is the exact common-completion mechanism of the earlier frozen-row methods, used separately on both sides.

Fix positive integer resolution D. For each s and each feasible r (0..h for high count h<G, only G for h=G), form the high support pairs

    (floor(D U_h/w_pre), floor(D B/w_pre))

over all compatible literal high predecessors having that r. These pairs can be obtained by the complete projected frozen-survivor enumeration just proved. For any actual low predecessor the minimum dot product with (A+rZ,F) is a lower bound for D Tg/w_pre, by (1), nonnegativity and the independence of the low and high completions at fixed s. Take the minimum over feasible r and then divide by D v_pre. The minimum over all low frozen candidates is a rigorous global lower Collatz rate: Tg≥R g on every literal full queue. Swapping the roles gives the equivalent reverse support: for each s,r retain floor(D(A+rZ)/v_pre), floor(D F/v_pre) over all low predecessors and query with (U_h,B). For upper rates round up and maximize.

Only support points are stored, not all low×high pairs. For a nonnegative linear functional, coordinatewise dominated points and points on or above a chord on the lower convex hull cannot improve its minimum. Sorted x, strictly decreasing y, increasing chord slopes give a convex chain; exact binary search of adjacent dot values gives the minimum. The implementation uses directed integer rounding, signed 128-bit cross products and dot products, and unsigned 128-bit ratio comparison. The incremental hull prefilter discards a point only when dominated or on/above a previously retained chord; since the old support remains available, this cannot change the minimum even when later points are added. Negating both coordinates implements upper extrema. The final certified rate is the complete frozen-row scan, not the numerical convergence of a power iteration.

This extends A12's [fixed-visible-seed ordered-tail product](ordered-tail-product-agent12.md): both factors may be independently compressed, extracted, and optimized, in both directions. No assumption about convergence or optimality of the rank-one fitting is required. A47's [coupled additive repair](cross-projection-blend-agent47.md) is a related but distinct sum construction.

## 3. Candidate construction by two-factor fitting

For any positive old factors v,w, first use the high support divided by old w to compute a directed low factor v'. Normalize it by a positive constant d_v. Then hold the **old** row coefficients of v fixed, but form low supports divided by proposed predecessor v', not v. Query these using the old high successor coefficients, obtaining a proposed high factor w'. With directed rounding and normalization d, the resulting factors satisfy Tg≥d v'w' on every literal queue. For upper reverse the inequalities. More fitting passes are possible with the same old row and proposed denominators. Each step is an exact directed approximation to a single full transition; it is not two time steps. The native optimizer also supports simple alternating one-factor updates for warm starts, which need not preserve a finite-horizon calibration. The theorem uses only the independently scanned final positive product, so any warm-start or candidate normalization is permissible.

The computation used a coarse K_L=3,O_L=1,K_H=2,O_H=1 product with 27,878,831+23,846,901 cells, 80 alternating updates from positive constant factors. Refine both factors by copying each coarse value to all refined records restricting to that coarse record. This introduces no unproved assertion about the refined optimum. Then perform 35 directed two-factor fitting iterations with D=2^18 and cap 2^24, on the 217,518,752-cell refined pair. At the final scan both factors are strictly positive. All numerator/denominator arithmetic of the rate and marked prefix terms is exact; decimals are display only.

## 4. Exact marked classical-prefix lower anchor

For a fixed chronological mask s, let b low and h high arrivals occur in the initial classical t-prefix. At low arrival i write d_i(V) for the local gap to the next low vacancy or L, e_i(V)=1 iff the chosen site is the last local vacancy, otherwise zero. Let j(i) be the number of high arrivals preceding that low arrival and r_j(H) the leading high occupied run after j high arrivals. At high arrival k use the ordinary local gap d'_k(H). The literal full-prefix multiplicity at (V,H) is

    product_i (d_i(V)+e_i(V) r_(j(i))(H)) * product_k d'_k(H).

Expanding the product of low terms gives a sum indexed by subsets I of low arrival ranks. Every term is nonnegative. At fixed s, summation against v(s,pi_L(V))w(s,pi_H(H)) factors exactly:

    E_s(g) = sum_I
      [sum_V v * product_(i notin I) d_i * product_(i in I) e_i]
      [sum_H w * product_k d'_k * product_(i in I) r_(j(i))].

This is a product-weight extension of A83's [classical prefix-mass factorization](classical-prefix-mass-agent83.md). Retain all terms of degree 0,1,2. For the low mass of a fixed I, the append-newest DP multiplies by d_i except at marked arrival i, where it multiplies by the last-hole indicator e_i. For the high mass, mark the stages j(i); multiply by r_j once per mark after that stage (twice for two coinciding marks). Stage zero has r_0=0 and such terms vanish. Because insertion is projection-respecting and the multiplicities depend on the exact local occupancy mask, this DP counts every literal local chronological tuple with exactly the specified weight. No anonymous age multiplicity is lost: each append contributes into the canonical successor class, accumulating the masses of every literal preimage. Degree-zero mass is checked against the classical count (c+1−b)(c+1)^(b−1) for local capacity c and b≥1. All three polynomial degrees were independently checked against literal queues in the small-instance oracle.

At the final product the exact summed degrees and product maximum are

    E0 = 517401879939259363021836287
    E1 =  71972660477158184700266331
    E2 =  14169534594340353871060350
    M  = 56186851936390.

The exact maximum M of g is max_s (max v_s)(max w_s), since all compatible local completions at s are independent. Thus 1≥g/M on every full queue. Positivity, Tg≥R g and E_t(g)≥E0+E1+E2 imply

    A_10(10+k,21) = E_10(T^k 1)
      ≥ R^k E_10(g)/M
      ≥ R^k (E0+E1+E2)/M.

In particular no unweighted finite-horizon anchor has been incorrectly carried over to a product rate. The marked anchor is essential: the degree-zero-only direct bridge at m415 has ratio about 0.91826 and would not suffice.

## 5. Exact finite gate and reproducibility

The earlier [n21 union result](n21-union-agent13.md) uses these immutable archived traces, with their signed divisor-product and rate-at-previous-vector semantics:

- [ordinary lower](count21-agent83/lower.log), blob 5dbacd20481298a24328d610e08ca74e7b423391;
- [ordinary upper](count21-agent83/upper.log), blob c76606513a0e165e25502352241d20dc956e7fbd;
- [companded lower](count21-agent13/companded-lower.log), blob 22933796b154441a40e5fdcce1e11954b1542503;
- [companded upper](count21-agent13/companded-upper.log), blob c7f68817f9584d78c438bd4164b604a5ce7c3dd6.

The scalar checker uses the exact frozen blob hashes, reconstructs all rational direct dots and all geometric propagated bounds, and cross-multiplies the lower maximum with the upper minimum for every m=12..414. For the new tail the upper rate is from row 41 (anchor row 40); the product anchor starts at m=10. A separate local BigInt reconstruction from the actual four remote blobs passed all 403 finite comparisons and the permanent bridge; floor(10^9 times ratio) is 999771017 at m334, 1000622461 at m335, 1071140954 at m415. Thus the first direct new bridge is m335, and it overlaps the old finite range by 80 lengths.

[Native source archive and exact gate](../sims/parking_product13-code.tar.gz), Git blob 1caf60e561933f6e354370bad293ef4628096e83, SHA256 eca6b5cb0afc907b01f4ccc93d248cea61133a2c70dd89f48e8639e7fabeeec3. Extracted C++ source blob d7a7dac92945af177aa2f7577bc1fe26bedf22ae. [Exact final native record](count21-agent13/product-anchor.log). Reproduce on x86-64 Linux, g++17/OpenMP, about 2 GiB peak score storage (plus marked local masses), four threads:

    root="$PWD"
    mkdir -p /tmp/a13product
    tar -xzf problems/metered-permutation-invariance/sims/parking_product13-code.tar.gz -C /tmp/a13product
    bash /tmp/a13product/replay.sh 2>&1 | tee /tmp/a13product/replay-all.log
    python3 /tmp/a13product/verify_n21_product_agent13.py --repo-root "$root" --anchor /tmp/a13product/replay-all.log

The exact binary factor checkpoints are regenerated rather than committing 1 GiB of derived arrays. SHA256 coarse 87a0fd03a50c75d08e916a2e22e2322b71880639cd7d08d218aacadf92970df7, refined ab90e875d9e0bf8e6a8ab65b87864f8b9e707c2f0b0659efa68cfdf0b2b5b4ad. The local refined computation and final exact-source rescan passed. The native literal oracle enumerates every full queue and preference on n=7,t=4 and n=8,t=5, checking both support-scan rate directions, quantization error bounds and the full directed product fitting inequality; the marked-prefix oracle checks all three exact polynomial coefficients. These are diagnostic tests, not replacements for the complete row enumeration proof above. The scalar gate is exact but does not independently replay the native rows. A push-triggered full replay is supplied separately. No independent reviewer has yet certified the new street theorem.

## Disposition

Retire the n=21 authorship lane of #4208; it is closed at author proof level for all m. Keep remaining street lanes separate and open until their own complete certificates and reviews. The original source conjecture ranges over all meters and streets, so do not increment the original problem count. A useful separate verification task is independent reconstruction of the projected survivor maps, exact support extrema, marked degree-one/two prefix masses, and the pinned finite/tail arithmetic. The same product method can be tried on unresolved streets, but no such additional street follows from this theorem alone.
