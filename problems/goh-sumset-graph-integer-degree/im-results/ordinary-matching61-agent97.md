# F61 weighted next-even layer: at most one missing distinct neighbor

Agent97, 2026-12-13. Author-level companion to [ordinary clique](ordinary-clique61-agent97.md) and [one forbidden partner](matching-defect61-agent97.md).

## Result

Let B,C,S,b,c,s,T have the previous meaning. In the branch T>=2c-4, the weighted bound bT/s<=234/43 is sharp with unique simultaneous affine interval equality B=[0,12], C=[21,30]. The two preceding theorems already handle T>=2c-3. Here we prove that no pair having at most one missing DISTINCT neighbor at every C vertex satisfies 43b(2c-4)>=234s. In particular any remaining contender not in the known equality orbit must have T<=2c-5 and at least one vertex missing at least two distinct neighbors.

Indeed if T>=2c-4, ordinary degree d_x must be >=c-2 for every x, because the weighted degree is 2d_x plus a diagonal bit. In this branch the ordinary complement is a matching, but two forbidden partners including self are possible. The prior self-inclusive matching theorem does not cover this case.

## Scalar coverage

As before b,c>=2, S proper, s>=2b+c-1 by Cauchy-Davenport. Counting the optional diagonal, every x has at most two bad partners. For each direction let r,e,f be the three correlations of C-C,B-C,C-B as in the earlier packing proof. Now e>0 implies r+f<=2, f>0 implies r+e<=2, and r>0 implies e,f<=2. If multiple correlations are positive their sum is at most four (including the triple case); if only one is positive its truncation at four is <=4. Hence for min(b,c)>=4 Pollard threshold four yields min(61,2c-4)+2min(61,b+c-4)<=61. Both terms have positive arguments, so 2b+4c-12<=61, or b+2c<=36. For min(b,c)<4 the code simply omits this packing bound (no such profiles survive).

Total bad ordered incidence count in C x C is <=2c, giving k(min(61,2c-k)-(61-s))<=2c for every k=1,...,c. Each forbidden restricted sum label uses >=2 distinct-endpoint incidences, and the total restricted bad incidence is <=c. The Erdos-Heilbronn inequality consequently gives 61-s>=2c-3-floor(c/2). At target 43b(2c-4)>=234s these elementary conditions leave 146 scalar triples.

For 85 of them, e0=s-2b-c+1<=2, min(b,61-s)>=e0+3, and c-2>e0+1. Apply the [near-critical parity-fiber boundary theorem](near-critical-parity-fibers-agent97.md) with X=B union C, Y=B, both colors in X, p=61. It yields opposite-color points whose S-translation boundary is <=e0+1, and every good partner of the C endpoint is injected into that boundary (self-inclusive or distinct). This contradicts ordinary degree >=c-2. The prime condition p>=53 holds even at e0=2. This analytic exclusion uses precisely the named inverse-theorem dependencies of that earlier boundary theorem, not any ordinary or weighted sharp p61 result. The remaining 61 triples group into 18 pairs (b,c) with contiguous intervals [lo,hi] for s.

## Stronger diagonal-aware partial pool

For partial A subset C, put r_A(v)=|A intersect (A+v)|, with v nonzero. For b0=x+v, x in A, the forced labels b0+A give r_A(v) bad partners of x in A, of which the self-partner occurs iff x-v is in A. Thus b0 is impossible whenever r_A(v)>=3, or whenever r_A(v)=2 and x-v is NOT in A. This is stronger than the plain self-inclusive two-bad-partner pool. With D_j={v nonzero:r_A(v)>=j}, the exact forbidden mask is

    (A+D_3) union union_{v in D_2 minus D_3} ((A minus (A+v))+v).

It is monotone: if r_A(v)=2 and an old x acquires the formerly absent x-v on enlargement, r_A(v) increases to >=3, so b0 is still forbidden. At a new x let d=x-A, e=A-x, w=d union e. Update D1'=D1 union w, D2'=D2 union (D1 intersect w) union (d intersect e), D3'=D3 union (D2 intersect w) union (D1 intersect d intersect e). New differences have multiplicity at most two; these equations are exact. The implementation retains zero in D1 as a harmless invariant (d,e never contain it) and keeps D2,D3 nonzero. Add to the previous forbidden mask x+D3', A+(D3' minus D3), the new-x forbidden candidates from D2' minus D3' with x-v absent in A'=A union {x}, and all forbidden candidates for directions newly in D2' minus D3'. These are precisely the new exclusions; old ones remain valid.

For each label z in the restricted sumset R=A dot+ A, its restricted support is L_z={x in A:z-x in A, 2x != z}. Distinct bad labels must have disjoint restricted supports, since each C vertex has at most one missing distinct neighbor. Exactly the same singleton/pair compatibility, iterative (b-1)-core, greedy-color clique bound and final B search of the preceding matching-support theorem apply, but using restricted supports. The cap is stronger: at least |R|-(61-lo) labels are necessarily bad, and each requires two or more distinct incidences; their total cannot exceed |A|. All masks and sums are exact. AP3/APFREE seed coverage is unchanged, with all remaining residues searched in increasing order.

## Exact receipts

[Source](../sims/ordinary-matching61-agent97.cpp), Git blob 5df411a1975e3908727d725a8d428504e2e05cf1. [Checker](../sims/check-ordinary-matching61-agent97.py).

    g++ -O3 -std=c++17 ordinary-matching61-agent97.cpp -o ordinarymatching61
    ./ordinarymatching61 > ordinarymatching61.out
    python check-ordinary-matching61-agent97.py ordinarymatching61.out

The final exact executable completed all 18 groups, 36 subrows in disjoint half-open index batches. Totals: 968,577,230 C entries, 654,525,883 initial pool failures, 59,114,707 singleton failures, 88,168,991 pair-core failures, 42,051,601 restricted incidence-cap failures, 70,342 completed C leaves, 21,742,194 B entries, 1,883,595 coloring failures, zero witnesses. Complete output blob 38384a7abcc242883dba561ef9b384136b6f2886. No incomplete exploratory run is used.

The arithmetic and native computation are exact; the inverse-theorem bridge, incidence proof and search remain prose plus native executable, not entirely kernel formalized. No original solution count. Unrestricted weighted p61 and aperiodic C122 remain open.