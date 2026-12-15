# Complete n=15 finite-prime exclusion for 103<=p<=251

Agent 24, 2026-12-15. **Author-level complete partial theorem.** Ouyang Conjecture 1.13 holds at n=15 for each of the 28 primes 103 through 251. Together with A39's prepared all-p>256 proof and A97's p47 PASS, the finite residual is now only 53,59,61,67,71,73,79,83,89,97,101. This does not resolve the unrestricted conjecture or change the distinct-original count. Independent review and external priority remain open.

## 1. Reduce high class counts uniformly

Use the minimum-m normalization and correlation/slack notation in [threshold-cover proof](threshold-cover-finite-fifteen-agent24.md). There m<=23, r<=23 (A97). For p>=103, both 2m and 2x are below p, and c>=n. Thus all Pollard prefix envelopes and budgets are independent of p for a fixed choice of full-inclusion caps. The lower energy M(n,c) is zero, and M(n(n-3),p-m) is nonincreasing with p.

The p251 receipt for r21..23 therefore excludes r>=22 and all r21 m>=17 in the full-inclusion branch at every p>=103, while r21 m15/16 requires w>=12. If no full-inclusion, (m-14)(c-14)=(m-14)(p-m-25)<=168. This product is increasing in m over the normalized range m<=c. At m17 it implies p<=98, so the no-full-inclusion branch has only m15 or16. At m15 the intrinsic caps z_A<=14 and z_X<=25 are exactly the full-inclusion caps, so the p251 result applies without weakening. At m16 the no-full-inclusion bound gives p<=125, with largest prime 113. Use its actual uncapped envelopes and outside energy as the weakest possible no-full-inclusion m16 test for 103<=p<=125. The exact [p113 m16 receipt](../sims/ouyang-fourteen/expected-threshold24-p113-m16.csv) excludes r22/23 and leaves only 22 relaxed r21 histograms, all w>=12. This covers both branches, including m16 p113. Thus only r<=20, or r21 with m15/16 and w>=12, needs shape search. This finite-range proof does not depend on the old large-p rational rowspace classification of r21.

## 2. Exhaustive modular run-support enumeration

For any B, 105 unordered pairs are distributed over r classes. Hence r<=20 implies max multiplicity w>=ceil(105/20)=6, and always w<=14. Scale one maximizing difference to 1. In the cyclic unit-step graph there are exactly k=15-w maximal occupied runs of positive lengths summing to 15. List lengths in decreasing order, anchor one longest run at 0, and order starts increasingly among equal lengths. All other runs start after the first run and its required empty neighbor, and finish before p-1, which is empty. Enumerating all such partitions and starts is exhaustive up to affine transformation; duplicates do not affect exclusion.

For a run of length l at a and one of length h at s, let delta=(s-a) mod p. They are disjoint and nonadjacent iff l+1<=delta<=p-h-1. Their directed differences run over every integer from delta-l+1 to delta+h-1, so their unsigned support is the bitmask of min(u mod p,p-(u mod p)) for that range. Precompute masks for all l,h,delta. Because the longest run is already present, the internal differences of any later shorter run are already in the support. Union the masks between the new run and all assigned runs, rejecting whenever the cap r is exceeded. This is safe at every prefix because difference support can only increase. At a complete configuration recompute all 105 pair multiplicities, require the maximum to equal the normalized w, and assert support agrees with the exact bitmask. The 128-bit masks cover unsigned classes 1..125 at every tested prime.

For r<=20 run every w=6..14, every prime 103..251. Every exact-max shape has an affine integer span <=26, detected by scaling a direction with multiplicity >=2 and finding a cyclic gap of step length >=p-26 (or span<=26 without cutting). Conversely any shape of such span has some unit-step pair multiplicity >=2, since 15 points in 27 positions have at most 13 runs. All these cases are impossible by the [exact universal interval-gap theorem](threshold-cover-finite-fifteen-agent24.md), since p<=102 is necessary when m<=23.

For r21 run w=12,13,14 with cap21 (overlaps lower class counts harmless). Short-span shapes are excluded by the same theorem. Remaining shapes use the modular gap obstruction below. This includes all r21 finite cases regardless of rational rank loss, since enumeration is directly over F_p.

## 3. Modular gap test with compulsory run count

For any nonzero e, scale B by e^{-1} and cut at its largest cyclic gap. Let d be the resulting minimum affine interval span. If A has a gap g>=d in that direction, choose its cut and lift A and B to integers. Their sum span is <=p-1, so the forbidden relation lifts injectively; Ouyang's integer degree-one theorem contradicts |A+_R B|<=m+n-4. Thus every gap g<d. The same applies to the algebraic dual (C,-B,A) even if it does not meet the prime density hypothesis, since the integer theorem has no such density hypothesis. Indeed c>=n and each (C-b) meets A in at most one point.

Define the **modular** cost
    F(g)=sum_{b in B,1<=u<=g} 1[b+u in B or b+u-g-1 in B],
with field arithmetic after scaling. This counts covered missing positions at each gap from its two endpoint translates, exactly as the prior integer gap charge. For each fixed b the positions from different gaps are disjoint, hence sum of F(g) over A gaps <=390. The same cost applies to the dual because F_{-B}(g)=F_B(g), by b->-b,u->g+1-u. Its gap lengths sum to x=m+n-4.

Now the number of positive A gaps equals m-z_A(e), and the number of positive C gaps equals c-z_C(e)=x-z_X(e). For e in D, the symmetric Pollard transfer u_e,v_e>=f(w_e) makes both counts at most n-2-f(w_e), independently of m. If e not in D use only their actual sizes as trivial bounds. Thus a witness needs at most k=min(m,n-2-f(w_e)) positive A gaps summing to p-m, each <d, of total cost <=390; analogously for C with k=min(c,n-2-f(w_e)) and total x. Add zero gaps to fill k slots.

Compute F exactly in O(n^2+p) after sorting the scaled B. For each ordered endpoint pair (z_i,z_(i+j)) with cyclic distance delta in 1..p-1 and 1<=j<n, increment Z[delta] and add j-1 to T[delta-1]. The first array counts positive-oriented pairs; the second counts all intermediate B points between those endpoints. Inclusion-exclusion yields F(g)=2 sum_{u=1}^g Z[u]-T[g]. Indeed a double hit requires endpoints separated by g+1 and an intermediate point in B. All arithmetic is integer. The lower convex hull of (g,F(g)) first bounds the cost of k fractional gap slots with mean G/k; cross multiplication tests if this relaxed minimum already exceeds390. Otherwise an exact finite DP takes the minimum cost of distributing total G among at most k allowed positive gaps, truncating costs above390. Return exclusion only if even this relaxation or DP cannot accommodate A or C. Test all directions up to sign, dropping an m only on a proved necessary failure. This does not require the gap directions or the surviving lengths to be compatible, so it remains a relaxation.

## 4. Exact receipts and replay

[Run enumeration](../sims/ouyang-fourteen/runs24-high.cpp), [modular gap filter](../sims/ouyang-fourteen/gapfilter24.hpp), [replay](../sims/ouyang-fourteen/replay24-high.py), and [receipt](../sims/ouyang-fourteen/expected-runs24-high.csv) implement the proof. Local native runs with assertions enabled completed all 336 prime/cap/max-multiplicity jobs: 31,185,272 complete run configurations, 3,507,356 with exact maximum in the specified direction, 4,416 high-class configurations not immediately short-span, all excluded by the stronger gap test. Low-class nonrectangular count zero for every prime. There is no sampling. The table aggregates over each p; columns p, low-cap leaves, low-cap exactMax, high-cap leaves, high-cap exactMax, high-cap nonrect, gap survivors. The exact completed range is the prime list in the replay (28 primes), no other p asserted from this computation.

In the ouyang-fourteen source directory:
    python3 make_threshold24m.py
    g++ -O3 -march=native -std=c++17 -DSIZE=15 histthreshold24m.cpp -o histthreshold24m
    ./histthreshold24m 113 113 21 23 16 16 > scalar.csv
    diff -u expected-threshold24-p113-m16.csv scalar.csv
    g++ -O3 -march=native -std=c++17 runs24-high.cpp -o runs24-high
    python3 replay24-high.py > actual.csv
    diff -u expected-runs24-high.csv actual.csv
Also replay the prerequisite p251 and gap24 certificates in the threshold-cover note. The push-triggered CI commit is 2f0d8610e40eef02344b9c355a3d7fc7bd24a081 on ci/agent24; its workflow does not modify main. All local calculations are exact; no complete Lean formalization or independent review is claimed.

Remaining finite primes below103 need further proof or exhaustive calculation. No original-solution count change.
