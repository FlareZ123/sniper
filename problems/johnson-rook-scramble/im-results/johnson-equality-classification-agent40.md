# Exactly when Johnson scramble and screewidth equal gonality

Agent 40 — 2026-12-01. Candidate all-parameter classification and independent exact numerical theorem for J(8,4). The gonality comparison uses the [all-parameter gonality theorem](vertex-shell-gonality-agent40.md); independent review and comprehensive novelty pending.

## Theorem

For every ordinary Johnson graph J(n,k), 1<=k<n, put N=binom(n,k), alpha=its independence number. Then

    sn(J(n,k)) <= scw(J(n,k)) <= gon(J(n,k))=N-alpha.

Moreover the following are equivalent:
* sn=gon;
* scw=gon;
* min(k,n-k)=1 or n<=7.

In the first new balanced rank-four case,

    sn(J(8,4))=scw(J(8,4))=54 < 56=gon(J(8,4)).

The exact scramble/screewidth value 54 is independent of the all-parameter gonality proof. General numerical scramble and screewidth values are not claimed solved.

## 1. Component upper bounds and a universal strict-separation test

We use the standard inequality sn<=scw of Cenek et al., *Scramble number and tree-cut decompositions*, arXiv:2209.01459. For any vertex subset F of a graph on N vertices, let its induced components be C_i. A star tree-cut decomposition with central bag V-F and leaf bags C_i has width

    max(N-|F|, max_i |C_i|, max_i cut(C_i)).

There are no interleaf edges, so the node adhesions at the center and leaves vanish; link adhesions are the indicated cuts. This also directly upper-bounds sn: a scramble with order larger than this maximum must have an egg entirely inside F (else V-F hits all eggs). That connected egg lies in some C_i, and C_i cannot hit all eggs because its size is too small. The cut around C_i then separates two eggs below the claimed order.

For a maximum independent set W of a d-regular graph, the star decomposition using F=W has singleton leaves and width N-alpha, since d<=N-alpha (the d neighbors of any w in W lie outside W). In Johnson graphs, the all-parameter gonality theorem thus implies scw<=gon.

Complement duality allows k<=h=n-k. If k>=2, fix any vertex v outside a maximum independent set W and let F=W+v. The only nonsingleton component is a star with q neighbors of v in W, and q<=k: each neighbor shares one (k-1)-face of v, and two independent neighbors cannot share that same face. Therefore its size is <=k+1 and its cut is

    (q+1)d-2q <= (k+1)d-2k,     d=kh.

Also alpha<=N/(h+1) by counting (k-1)-faces, so gon>=Nh/(h+1). Whenever

    binom(k+h,k) >= k(k+1)(h+1),                         (1)

this lower bound is at least (k+1)d and exceeds the component cuts and sizes. The central bag has size N-alpha-1=gon-1. Thus scw<gon, and also sn<gon.

Condition (1) holds for every k>=5,h>=k, every k=4,h>=5, and every k=3,h>=6. For fixed k, N/(h+1) increases with h, since it is the product (h+2)...(h+k)/k!. The initial checks are (k,h)=(3,6),(4,5),(5,5) with N=84,126,252 versus 84,120,180. At h=k and k>=5, the ratio of successive central binomial coefficients is 2(2k+1)/(k+1)>3, whereas that of k(k+1)^2 is (k+2)^2/[k(k+1)]<2. Induction proves (1).

## 2. Rank two and rank three

The complete graph (smaller rank one) has sn=gon=N-1 by the singleton scramble and the known gonality formula. For k=2, W is a matching of size floor(n/2), so gon=N-floor(n/2). At n=4 the singleton scramble attains 4. At n=5,6,7 take all edges as eggs, with hitting number N-floor(n/2). A smaller cut side containing an edge has size a>=2. If a=2 its cut is >=2d-2; if a>=3 the spectral bound n a(1-a/N)>=3n(1-3/N) suffices. Substituting n=5,6,7 gives both lower bounds >=gon, hence equality.

For every n>=8 partition ground points into floor(n/3) disjoint triples and possibly a remaining pair. In each triple take two edges sharing a point, and take the edge of a remaining pair. In J(n,2) these form disjoint edge components and possibly one singleton; F has size 2 floor(n/3)+floor((n mod 3)/2)>floor(n/2), checked for n=8..13 and extended by adding six points (increments 4 versus 3). The largest component cut is 2d-2=4n-10, strictly below N-floor(n/2) for n>=8 (at n=8 it is 22<24, and the difference increases). The star upper bound gives strict scw<gon.

For k=3,n=6,7 the [earlier exact proof](j63-scramble-exact-agent40.md), Sections 1–3, gives sn=gon=16,28 respectively. Briefly, alpha(J(6,3))=4 (pair count and nonexistence of S(2,3,6), with explicit packing). The all-edge scramble has hitting 16 and every cut with smaller side at least two has cut>=16 by the elementary cut estimate for sizes 2,3 and the spectral estimate for larger sizes. For n=7, the Fano packing gives alpha=7 and the dissociation number is also 7 by the pair-incidence parity lemma in that manuscript. The scramble of all connected triples has hitting 28, with every separating cut >=30 (small sides of size 3,4 by the elementary estimate, sides >=5 by the spectral estimate). Thus equality.

At n=8,k=3 a ten-vertex induced dissociation set (write 023 for the triple {0,2,3}) is

    023 367 126 135 467 057 257 234 016 145.

Its components have at most two vertices, checked by intersection of each pair. The largest cut is 2d-2=28. Pair counting gives alpha<=9 and gon>=47, so the center size 56-10=46 and every leaf width are strictly below gon. This supplies strictness without needing the earlier exact sn=44. All larger n at rank three are covered by (1).

Thus only J(8,4) remains for the classification.

## 3. Exact J(8,4): the upper witness

Here N=70, d=16. The following 17 vertices form four induced diamonds (K4 minus one edge) and one isolate, with no edges between listed groups:

    {0123,0124,0125,0134}
    {0356,0357,1357,3567}
    {2345,2346,2347,2457}
    {0167,0267,1267,0467}
    {1456}

Each diamond has five edges and cut 4*16-2*5=54; the isolated cut is 16. The center has size 53. Thus scw<=54. The companion exact checker also checks this witness.

The gonality is 56: the 14 affine planes in F_2^3 form an S(3,4,8), since every three distinct points span a unique affine plane of four points. They are independent in J(8,4), and the (k-1)-face upper bound is 56/4=14. The all-parameter theorem gives gon=70-14=56.

## 4. Exact J(8,4): the lower scramble and recurrence

At threshold 54 call a smaller cut side bad if its cut is <=53. The Laplacian gap is 8, so a bad side of size a<=35 must have a<=7: at a=8 the spectral lower bound is 64*(62/70)>53 and it increases up to 35. For a=5,6,7 the elementary bound a(17-a)>=60 rules out bad sides. Thus a bad side has size <=4, and if size four it must be a K4 (otherwise cut>=54).

Call a nonempty connected vertex set safe if not contained in any bad side. The scramble of all safe eggs has egg-cut number >=54 by definition: any separating smaller side of cut <=53 would contain a safe egg. An egg-free F has each component contained in some bad side, hence all components are singletons, edges, connected triples, or K4s. We prove |F|<=15, so the safe scramble's hitting number is >=55, yielding sn>=54.

It suffices to anchor one largest component by ground-point symmetry. If F contains a K4, that clique lies in a star or a top; all K4s are equivalent under point permutations and complementation. Indeed any triangle through a fixed edge lies wholly in its common star or its common top, and a star-only and top-only vertex of the common neighborhood are nonadjacent. If F contains no K4 but has a triangle, the same symmetry reduces it to one top triangle. If there are no triangles but a connected triple, it is P3, all of which are equivalent: its two neighbors of the middle vertex use distinct rows and columns in the local 4 by 4 rook grid. Otherwise anchor an edge, if present; if no edge, alpha<=14.

For a fixed anchor A remove its closed neighborhood from the graph; let R be the remaining vertices, namely all vertices intersecting each member of A in at most two points. Other components must be in R. On any S subset R let f(S) be the largest size of a set inducing only the allowed component types. In the first anchor case allow all types; in each subsequent case forbid the earlier types. With any pivot v in S,

    f(empty)=0,
    f(S)=max(f(S-v), max_{C subset S, v in C, C allowed connected component}
                       [|C|+f(S-N[C])]).

Every feasible set omits v or has exactly one such component through v; removing its closed neighborhood is both necessary and sufficient for combining a residual feasible set. This proves the recurrence by induction on |S|. One may also split S into induced connected components and add their optima. No numerical solver, shadow relaxation, or unproved pruning rule is used.

The exact [C++17 checker](../sims/j84-scramble-agent40.cpp) enumerates allowed connected subsets of order <=4, uses a 64-bit residual mask (|R|<=44), and memoizes the recurrence. The four results are:

| Anchor | Allowed residual types | |R| | f(R) | Total |
|---|---|---:|---:|---:|
|1234,0234,0134,0124|singleton, edge, P3, triangle, K4|35|10|14|
|1234,0234,0134|singleton, edge, P3, triangle|38|12|15|
|0123,0124,0135|singleton, edge, P3|36|12|15|
|0123,0124|singleton, edge|44|12|14|

The local replay passed all four exact maxima (26,339; 49,325; 34,689; 71,509 memo states respectively) and the upper witness. Hence |F|<=15 for all egg-free sets, proving sn>=54. Together with the star upper bound this gives sn=scw=54.

## 5. Conclusion and status

Every noncomplete Johnson graph with n>=8 now has scw<gon, by the explicit small-rank constructions, the exact J(8,4) calculation, or the universal packing-plus-one test. At all remaining parameters sn=gon and sn<=scw<=gon gives equality of all three. This completely answers the equality classification, conditional on the independent review of the all-parameter gonality theorem. It does not determine general sn or scw in the strict region. The J(8,4) value and its proof are separate exact finite results. Review and priority assessment are requested; no verified original-problem count increment.
