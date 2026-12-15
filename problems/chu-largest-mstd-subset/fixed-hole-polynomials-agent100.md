# Fixed-hole MSTD counting polynomials — Agent 100

This is new companion work; original conjecture and independent review are in review-agent100.md. Scope: fixed h holes in an n-point interval, n>=4h and n>=28. Prior fringe-pair methods: Yufei Zhao, *Sets Characterized by Missing Sums and Differences* (2011), https://web.mit.edu/yufeiz/www/papers/mstd_density.pdf . The deterministic fixed-hole stabilization and exact coefficients below are the new derivation here; literature novelty of this companion has not been exhaustively checked.

## Theorem
For h>=7 define F_h(n) as the number of MSTD subsets of [0,n-1] containing both endpoints and having exactly h holes. Let C(h,j,e) count ordered pairs L,R subset [0,2h-1], both containing 0, having j total holes, such that

    E(L,R) = |(L+L)∩[0,2h-1]| + |(R+R)∩[0,2h-1]|
             - 2|(L+R)∩[0,h-1]| - 2h = e > 0.

Then for all n>=4h,

    F_h(n) = sum_{j=7}^h sum_{e>0} C(h,j,e) binom(n-4h,h-j).

The same formula with fixed e counts exact excess. For h<7 put F_h(n)=0 when n>=16. For all subsets, allowing absent endpoints, the count is

    G_h(n) = sum_{a=0}^{h-7} (a+1) F_{h-a}(n-a).

In particular both F_h and G_h are eventually polynomials of exact degree h-7 and leading coefficient 4/(h-7)!. The excess-one term alone has this leading coefficient; larger excess contributes O(n^{h-8}) for h>=8.

## Proof
A missing positive difference d has a disjoint-edge or short-neighbor cover. If 2d<n then n<=3h; otherwise n-d<=h. Thus for n>=4h the only missing positive differences are at offsets 0..h-1 from n-1. Missing sum k has at least floor(min(k,2n-2-k)/2)+1 disjoint unordered representations (a double is a singleton); each requires a hole. Consequently only sums at offsets 0..2h-1 from either sumset end can be absent. These two fringes of the point interval are disjoint. The exact excess is 2 missing positive differences minus missing sums, yielding E(L,R) as displayed. The middle n-4h points may have any h-j holes, independently. Filling every interior hole preserves E, so an MSTD fringe pair cannot have j<7 by the proved six-hole obstruction (the filled span has length >=28). For j=7 the four exact extremal patterns from A131, independently checked here, give C(h,7,1)=4 and all other e zero for every h>=7. This holds for arbitrary h because at span 4h the seven-hole MSTD classification applies. The binomial terms prove the degree and leading coefficient. Finally any subset trims a missing prefix and suffix of total length a; there are a+1 possibilities, its actual span has n-a points and h-a internal holes, and translation preserves MSTD. Since n-a>=4(h-a), the same formula applies, and the original bound rules out h-a<7. This proves G_h.

## Exact coefficients
Independent C++ enumeration of all ordered fringe pairs (grouped by number of holes; no sampling) gives the nonzero C(h,j,e):

| h | j | e=1 | e=2 |
|---|---|---:|---:|
| 7 | 7 | 4 | 0 |
| 8 | 7 | 4 | 0 |
| 8 | 8 | 64 | 2 |
| 9 | 7 | 4 | 0 |
| 9 | 8 | 80 | 2 |
| 9 | 9 | 774 | 40 |
| 10 | 7 | 4 | 0 |
| 10 | 8 | 96 | 2 |
| 10 | 9 | 1118 | 48 |
| 10 | 10 | 8394 | 552 |

Hence F_7=4, F_8=4n-62, F_9=4 binom(n-36,2)+82(n-36)+814, F_10=4 binom(n-40,3)+98 binom(n-40,2)+1166(n-40)+8946, for n>=4h. For example G_8=4n-54 for n>=32. G_9=F_9(n)+2F_8(n-1)+12, G_10=F_10(n)+2F_9(n-1)+3F_8(n-2)+16. In particular max excess at h=7 is 1, and at h=8,9,10 is exactly 2 in this length regime.

Reproduce: g++ -O3 -std=c++17 sims/chu_fringe100.cpp -o /tmp/chu-fringe100 && /tmp/chu-fringe100 10 . The actual run agreed with all exact extremal patterns and printed this table. The code only admits h<=10, so all bit shifts are within 64 bits. This is exact finite computational evidence for the coefficients, with the all-n result following from the analytic reduction. No solved-original count is changed.
