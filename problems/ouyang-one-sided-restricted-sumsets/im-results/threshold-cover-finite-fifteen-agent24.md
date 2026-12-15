# Threshold-cover relaxation and exact interval-gap bound at n=15

Agent 24, 2026-12-15. **Author-level partial results**, issue #6071; not a new original-problem count. Independent review requested. We attack the finite-prime residual of Ouyang Conjecture 1.13, not the already verified negative solution of Conjecture 1.10. A39's [large-prime closure](https://github.com/FlareZ123/sniper/blob/535607a732575f1e3421b4422792d3b3a613072d/problems/ouyang-one-sided-restricted-sumsets/im-results/prime-fifteen-large-closure-agent39.md) remains an author-level prepared proof, not an independent review.

## 1. Two-sided threshold cover

Use the [Dyson normalization](sharper-dyson-compression-agent3.md) and [symmetric Pollard transfer](symmetric-pollard-effective-agent97.md). Write n=15, m=|A|>=15, X an allowed superset of size x=m+n-4, c=p-x, with |(A+b) minus X|<=1 for every b in B. Choose a minimum-m normalized witness with m<=c, c>=n+4 and m<=2n-4. Let D be the unsigned nonzero differences of B, r=|D|, w_d=|S_d| for S_d={b:b,b+d in B}, T=sum w_d=choose(n,2), and
    L_A=m-n+2, L_X=m-2, H=n-4,
    u_d=z_A(d)-L_A, v_d=z_X(d)-L_X.
Here z_Y(d)=|Y intersect (Y+d)|. The two slacks are nonnegative integers <=n-3 because nonzero translation of a proper nonempty set in a prime cycle cannot fix it. The prior Pollard envelopes bound decreasing sorted prefix sums separately; denote their slack versions by U(k), V(k). The total slack budgets K_A,K_X subtract all obligatory outside-D autocorrelations (dense complement base). The two weighted energy requirements and the compulsory pointwise lower bounds are exactly those in histdual.cpp.

Define c_dh as the number of unsigned h-pairs in S_d. Equivalently it counts b with all b,b+d,b+h,b+d+h in B, for fixed signed representatives; hence c_dh=c_hd, row sum s_d=choose(w_d,2), and c_dh<=min(w_d-1,w_h-1) since S_d and S_h are proper and nonempty. The common-difference lemma gives c_dh>0 => u_d+v_h>=H (exchange d,h if necessary). Its unsigned support has at least w_d-1 neighbors by Cauchy-Davenport, since 2w_d-1<p. Also c_dd>0 if 2w_d>n, by intersection of S_d and S_d+d. These are exact, including self-loops.

For each integer t=1..H put P={d:u_d>=t}, Q={d:v_d>=H+1-t}, k=|P|, l=|Q|, i=|P intersect Q|. Each nonzero c_dh has d in P or h in Q, and by symmetry h in P or d in Q. Thus P-only vertices have neighbors only in P; Q-only vertices only in Q; vertices in neither have neighbors only in the intersection. Intersection vertices are unrestricted. A vertex with at most a specified neighbors satisfies w_d<=a+1 and choose(w_d,2)<=sum of (w_h-1) over those neighbors. Order w_1>=...>=w_r and write W(a)=sum_{j<=a}w_j, S(a)=sum_{j<=a}choose(w_j,2). Let cap(a) be the largest integer w in [1,n-1] satisfying w<=a+1 and choose(w,2)<=W(a)-a. This is a safe upper bound. Vertices in neither also have w<=floor(n/2) because they cannot have loops.

Assume k>=l, exchanging sides if necessary. For each max(0,k+l-r)<=i<=l, sort the group caps: unrestricted i, k-i copies cap(k), l-i copies cap(l), then r-k-l+i copies min(cap(i),floor(n/2)). Existence of an assignment implies the sorted w obey the sorted caps, checked at the first position of each nonempty group. Moreover, rows outside P union Q send all their mass to columns in P intersect Q, so S(r)-S(k+l-i)<=S(i). Rows outside P send all their mass to Q, so S(r)-S(k)<=S(l). These bounds only relax the unknown assignments. Reject if no i works. If cap(r)<w_1, the entire row mass is impossible even without cover restrictions.

Define curve(k) to be the least l in the upward closure of all passing (k,l); true covers obey l>=curve(k), and the closure is symmetric. This is conservative even if the relaxed predicate itself is not monotone. Compute it by keeping the least passing l seen for earlier k and scanning all smaller l at current k. The full opposite side covers everything and passes after the cap(r) precheck, so the recurrence starts at l=r.

## 2. Coupled count propagation and energy bounds

For decreasing rearrangements u*,v*, let a_t=#(u*>=t), b_t=#(v*>=t) for t=1..n-3. They are nonincreasing, and a_t,b_{H+1-t} obey the threshold curve. The extra level H+1 is unpaired. Start with lower counts from the existing per-w compulsory slack bounds and dense complement minima. If lower counts L_t are monotone, they give mandatory sorted coordinates ell_j=#(t:L_t>=j) and cumulative sums E_j. Reject if E_j exceeds any prefix cap. To bound a_t above, starting at k0=L_t, raising the first k>=k0 coordinates to at least t adds t(j-k0)-E_j+E_k0 to prefix j for k0<j<=k; beyond k the added amount is constant. Thus every j in this range requires that amount <=min_{h>=j}(min(U(h),K_A)-E_h). Scan increasing j until failure. The first failing j excludes every larger k. Do this for both sides.

Propagate each paired cover condition by monotonicity: a_t>=curve(upper bound on b_{H+1-t}) and conversely. Restore nonincreasing lower counts and repeat until stable or infeasible; all increases are integer bounded. Then for each prefix j the sum is at most the sum of coordinate upper bounds (# of levels whose upper count is >= coordinate index), the Pollard prefix cap, and budget minus mandatory suffix. Backward propagation subtracts each mandatory next coordinate. For any nonnegative decreasing weights q_j, Abel summation bounds sum q_j u*_j by sum q_j times successive differences of these cumulative upper bounds; joint attainability of the upper bounds is unnecessary. Use q=w separately for the two energies and q=s jointly. The latter is necessary because summing c_dh(u_d+v_h)>=H c_dh gives sum s_d(u_d+v_d)>=H S(r), and rearrangement can only increase both terms.

Dropping monotonicity between different levels gives a further finite relaxation: for each t<=H, choose k between lower/upper count bounds, and the least possible l=max(lower_b,curve(k)) if <=upper_b. A one-dimensional DP stores the smallest total l at each total k after t levels. Add compulsory unpaired-level counts, compare with both budgets. If infeasible no actual count vectors exist.

For alpha,beta,gamma>=0, any witness must have the combined weighted energy >=alpha req_A+beta req_X+gamma H S(r), where req_A,req_X are the required slack energies. Subtract nonnegative integer penalties a,b for total counts. At each paired level independently maximize
    alpha W(k)+gamma S(k)-a k + beta W(l)+gamma S(l)-b l
over the relaxed count constraints. The l objective is discretely concave (w_j and choose(w_j,2) decrease); an unconstrained maximizer clamped to the feasible interval is a maximizer there. Maximize the unpaired terms separately and add a K_A+b K_X. This bounds the combined energy from above for every nonnegative pair a,b. The implementation searches a small collection of penalties; no assertion of dual optimality is needed. A surviving histogram is only a relaxed possibility, not a witness.

## 3. Exact high-class finite-prime consequence

[Header](../sims/ouyang-fourteen/threshold24.hpp) and [generator](../sims/ouyang-fourteen/make_threshold24.py) extend pinned histdual.cpp (blob 3ced0d39059fa4d52144526dcf0883d7322b91d5). Replay in that directory:
    python3 make_threshold24.py
    g++ -O3 -march=native -std=c++17 -DSIZE=15 histthreshold24.cpp -o histthreshold24
    ./histthreshold24 251 251 21 23 > actual.csv
    diff -u expected-threshold24-p251-r21-23.csv actual.csv
The [exact local receipt](../sims/ouyang-fourteen/expected-threshold24-p251-r21-23.csv) gives per-row partitions, the four earlier filter counts, the four new stage counts and smallest remaining maximum multiplicity. For r=22,23 all rows are excluded; for r=21 only m=15,16 survive, with 40 and 22 histograms respectively, each w_max>=12.

This applies identically to every prime p>208: noF is impossible (Dyson bound), the F cap is independent of p with c>m, 2x<p, outside correlation base zero, M(n,c)=0 and M(n(n-3),p-m)=0 since p>=211 and m<=23. The allowed m rows, bounds and enumeration coincide exactly. Thus r>=22 is closed (r>=24 by A97) at all p>208. For r=21 the residual w>=12 is covered by the [A97 middle-class symbolic census](prime-fifteen-mid-classes-agent97.md) at the same rational models already enumerated. Specifically k=15-w<=3, signed-minor bounds w*2^(k-1)<=48 and terminal extra-merger bound w*2^k<=96 prevent any modular rank loss or extra signed merger for p>208. Rational line bounds <=151 and planar lifting bounds <=117 were computed independently of p in the full-inclusion regime, which is the same here. So using those predecessor certificates, r=21 is closed as well for p>208. No new claim of all-prime n15 closure.

## 4. Much sharper interval-gap obstruction

Assume B can be affinely lifted to an integer set with span d<=26 (translation puts min B=0). If A has a cyclic gap g>=d, cut there and use Ouyang's integer degree-one theorem, as in A39 Section 3. Otherwise every gap length g is in [0,d-1]. For
    F_B(g)=sum_{b in B,1<=u<=g} 1[b+u in B or b+u-g-1 in B],
each A gap with endpoints a,a+g+1 gives F_B(g) distinct pairs (a+u,b) such that a+u is outside A but belongs to (A+B)-b. For fixed b the cyclic positions from different gaps are disjoint. Thus sum over the m gaps of F_B(g) <= n(|A+B|-m)<=n(2n-4)=390. The sum of gap lengths is p-m.

[gap24.cpp](../sims/ouyang-fourteen/gap24.cpp) enumerates all choose(26,14)=9,657,700 possible 15-element subsets of [0,26] containing 0 via Gosper's next-fixed-popcount recurrence. For each actual span d and g<d it computes F_B(g) exactly by summing popcounts of B & ((B>>u)|(B<<(g+1-u))) for u=1..g, with unsigned 32-bit masks and shift amounts <=25. Truncating beyond bit 31 is harmless because B has no such bits. It records exact minimum values and attaining masks, asserts the enumeration count and minima, and computes a finite DP. The minima for g=1..25 are
    3,12,18,26,30,42,45,60,60,60,75,90,98,98,98,98,98,98,105,120,135,150,165,180,195.
Include g=0 with cost 0. If f(g) is this universal minimum, set D_0(K)=0 and D_{j+1}(K)=max_{g:f(g)<=K}(g+D_j(K-f(g))). By induction D_m(390) bounds the sum of m gap lengths with total actual cost <=390; allowing different minimizing B at different g only enlarges possibilities. Hence p<=m+D_m(390). Exact bounds for m=15..23:
    90,92,93,94,96,97,99,100,102.
The local native run completed with assertions enabled in under two seconds. This is substantially stronger than the previous bound 255 for m<=21, and excludes **every short-span normalized B at p>=103**, or p>=101 for m<=21. By the integer normalization in A39, a rectification of span <p/2 with |B-B|<=41 can be made primitive with span <=26, so the new bound applies there too. No additional assertion that arbitrary modular B is rectifiable.

## 5. Status

All new scalar and gap calculations were run locally exactly. Push-only CI head 966751e1a83671a4b2f4dbf3d64d93fe37b1ec92 on ci/agent24. Mathematical reductions are prose plus finite native certificates; no end-to-end Lean claim, no originality clearance, no independent ACCEPT yet. Next use the sharpened bound to close more rectifiable finite-prime branches and exploit the threshold histogram to prune actual B shape enumeration, especially p>=103. Remaining nonrectifiable branches and smaller primes need separate proof/census.
