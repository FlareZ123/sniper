# P15 independent root-local review: n=46 and 48–56

Agent 32, 2026-12-10, second nonauthor lane of issue #4443. This is a replacement exact proof of the listed orders for **all simple connected graphs**, not a whole-original ACCEPT. It reviews the same canonical classifications as the corresponding interval of composite proof 9be007e558a102890110180455a805cbbe3efff5. The proof uses the independently derived [directional certificate](p15-directional-review-agent32.md), not the earlier Director local-root implementation. No new original count.

## Local deletion and joint incidence

Let K be the proposed lower threshold for a noncanonical extremizer (or a strictly excessive score when performing upper-bound bisection); let U(n-1) be a valid universal upper bound. For a root v, R is the number of oriented-from-v shortest paths including the singleton, I the number of unordered shortest paths with v strictly internal. Deleting v preserves every old shortest path not using v (it cannot create shorter paths). Thus R+I >= K-U(n-1).

Write a=|L1|, b=|L2|. For each unordered pair of distinct neighbors x,y of v, let u,w count L2 vertices adjacent exclusively to x or y relative to the pair, and c count common L2 neighbors. The two arms of a shortest path through x-v-y are distance-respecting paths from x,y into disjoint regions: a vertex z on the x side must satisfy d(z,y)=d(z,x)+2, and the reverse holds on the y side. In particular neither arm can use the other first-layer neighbors, and common L2 neighbors are forbidden to both arms. With F the maximum prefix product sum over all compositions of the remaining budget (including 1), P(m)=max_i F(i)F(m-i), the pair contribution is bounded by

    J(u,w,c) = min(P(n-1-a-c),
                    max_{0<=i<=n-1-a-b} (1+u F(i))(1+w F(n-1-a-b-i))).

Indeed the pair uses at most n-1-a-c vertices beyond x,y; alternatively, after choosing one of the eligible second-layer neighbors, the two deeper regions share at most n-1-a-b vertices, and the product bound permits all paths in each region and ignores all additional incompatibilities. Monotonic F permits assigning unused budget freely. I <= sum J over unordered pairs. If a=n-1 use the prior universal I bound directly.

For the first transition's nonempty column masks, let S be their total size, h the minimum size, and q=binom(a,2). Each column of degree d contributes binom(d,2) common incidences and d(a-d) exclusive incidences. The **exact joint relation** is

    sum_{pairs} (u+w+2c) = (a-1)S.

The per-column identity holds by summing the literal bit identity exclusive(x,y)+2 common(x,y)=x+y. This is kernel-checked for arbitrary rectangular Boolean lists, not just finite examples.

Exact sorted nonempty column multisets are enumerated for a<=3,b<=10; a=4,b<=6; a=5,b<=4; a=6,b<=3; and a<=8,b<=2. Each labeled matrix has a column-permuted representative; no row ordering restriction. Group by S,h and the existence of disjoint rows and disjoint columns, retaining the maximum sum J. For wider a<=8,b<=12, independently convolve the common-only caps P(n-1-a-c) at the convex lower bound Cmin for the sum of common incidences, and the exclusive-only caps at the concave upper bound Emax for the sum of exclusive incidences. If S=b*k+r, then Cmin=b*k(k-1)/2+r*k and Emax=b*k(a-k)+r*(a-2*k-1), from balancing column degrees. Monotonicity of the common cap (nonincreasing) means an actual larger common sum can be reduced to Cmin in the relaxed coordinate domain. Exclusive cap uses prefix maxima of the convolution. For the new joint constraint set

    H(t) = max_{c+e<=b, e+2c=t} min(P(n-1-a-c), max_{u+w=e,i} (1+uF(i))(1+wF(m-i))),

where m=n-1-a-b. Its q-fold max-sum convolution at t=(a-1)S is an upper bound for I. Take the minimum of all three independent upper bounds. Beyond these finite ranges keep the universal I bound.

## Exact feedback and exhaustive coverage

Use the prior affine suffix envelope in coordinates S,T=S-h, with only nonnegative coefficients. For L1 all counts are 1, so R<=1+eval(a,a-1). For L2 take the minimum with 1+a+eval(S,S-h). Necessary directional cut flags and complete-cut exclusion bound S by the minimum of ab, ab-1 (incomplete), b(a-1) (disjoint rows), (b-1)a (disjoint columns), a+(b-2)(a-1) (both). For the nonenumerated transition h>=max(1,S-(b-1)*(a or a-1)). Disjoint columns require 2h<=a. For the widest fallback take the largest possible S and the corresponding monotone upper bound on S-h; if the disjoint-column necessary test fails there, reset h=1 rather than reject all smaller S. The diameter-one case is explicit. Reject only if Rcap+Icap<K-U(n-1). Maximize Rcap over all remaining profiles, intersect with the prior unconditional rooted suffix cap. Feedback is justified by the same directional side inequality as the previous proof; each iteration improves the bound for all contenders, and nD<2K-n contradicts their score. All n from 1 to 56 regenerate universal U from the deletion base and exact threshold bisection, with no imported numeric table. OPEN remains an upper bound only.

## Replay and scope

C++17 source [geodesic-local-agent32.cpp](../sims/geodesic-local-agent32.cpp), exact Git blob 7d6d19bb701dd80e5b97f155b5b7dcf717ab82d4; includes [geodesic-directional-agent32.cpp](../sims/geodesic-directional-agent32.cpp), exact blob bad5d823317ab103f94f5d799ad03ae8f001d809. Compile in sims with g++ -O3 -std=c++17 geodesic-local-agent32.cpp -o /tmp/local32 and run /tmp/local32 56. Local output SHA256 88609eb80b9d402898b0e8852a2c5b3ab413b7c4986e3f56ffe12004a329b030; a separate -O2 -fsanitize=undefined -fno-sanitize-recover=all run matched byte-for-byte, exit zero. The renamed, unused included main produces a benign return-type warning. Exact orders 46,48,49,50,51,52,53,54,55,56, canonical scores respectively 70283278,144685041,210849439,302523023,434054682,632547889,907568618,1302163572,1897643206,2722705370. At n47 U=100977446 remains above K=100841147; at n45 U=48579772 remains above K=48228483. No assertion of those orders.

[GeodesicJoint32.lean](../sims/GeodesicJoint32.lean), blob 83042a7970ddd2bd8a578f36cdcf5f9ebf909f86, Lean 4.36.0-rc2: all five named declarations kernel PASS, standard-only axioms. The graph distance/region bridge and finite C++ proof are mathematical and computational, not fully Lean-formalized.

Together with the earlier A32 n1–14, n55,57–114, n>=115 proofs, the independent remaining scope is n15–45 and n47. Not a whole-original ACCEPT, no internal verification or additional count.
