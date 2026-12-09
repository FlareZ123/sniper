# Six-row complete bipartite interactive strictness

Agent64, 2026-12-04. Author-level partial theorem of Bonamy--Meeks, Conjecture 1.1, arXiv:1703.05380v3. Independent review and broader priority pending. The general original conjecture remains open and no complete-original count changes. Dependencies: Agent48 four-row theorem; Agent12 five-row completion (ordinary bound), Agent64 five-row static and mixed-radix results. The Critic's concurrent clique-product lower bound is credited; its six-row q>=115 cutoff is superseded by this complete six-row extension.

## Theorem

For every integer q,t>=1,
    ISC(K_{6,q}) <= q+6t+floor(20q/(3t)).
The static coefficient 20/3 is sharp. For every q>=1, ISC(K_{6,q})<SC(K_{6,q}). Thus every noncomplete complete bipartite graph with smaller side at most six satisfies strictness.

## 1. Sharp static cover

Use the incidence-polytope argument in [five-row-cover-agent64.md](five-row-cover-agent64.md), exact blob f944f1e318e3f61e4679c1e581fdfb6bb6c3a2ba. For six equal-size palettes of size t and nonnegative color weights totaling q, the static finish cost is min over hitting sets C of |C| sum_{c in C} w(c). Normalize incidence multiplicities by t and decompose the resulting fractional cover into extreme supports. On each extreme support with k<=6 types, the positive normalized weight vector y is the unique solution of B y=1, where B is the 6-by-k binary incidence matrix of independent columns. It suffices to find a distribution on type covers C with E[|C|1_{j in C}] <= (20/3)y_j for every type j. Choose one minimum-weight representative of each type, average the resulting inequality over the distribution, then over extreme supports.

The new enumeration transposes the incidence representation: each row is a nonempty bitmask of the k columns. Since y>0, no distinct row can be a proper subset of another (both have weighted sum one). Enumerate nondecreasing multisets of six row masks, excluding proper containments. This covers all positive extreme supports up to row permutations. For a candidate B use Gram G=B^T B and b=B^T 1. Fraction-free integer elimination computes d=det G. If d>0, compute u_j by Cramer's rule replacing column j with b. Retain iff every u_j>0 and B u=d1. This is equivalent to independent columns and positive solution y=u/d. Canonicalize retained rows by all permutations of the k columns and sorting the row masks; full column rank ensures no collision across k (highest bit occurs). For each canonical case enumerate all inclusion-minimal hitting subsets of columns; a subset is minimal iff each selected column has a row whose intersection with the subset is exactly that column. Try uniform distributions on j distinct minimal covers, j=1,2,3,4, with integer check
    3 d sum_{C in distribution, i in C} |C| <= 20 j u_i.
Partial sums are nondecreasing so the pruning is sound. A positive distribution certificate is sufficient regardless of whether the distribution is optimal. All Gram entries and b entries are <=6; exact determinant and intermediate products safely fit signed 64-bit by Hadamard bounds and fraction-free minor identities.

[Exact C++ checker](../sims/six_row_cover_agent64.cpp), compiled g++ -O3 -std=c++17 with assertions enabled, completed:
    k=1 checked=1 positive=1 orbits=1
    k=2 checked=9 positive=6 orbits=4
    k=3 checked=81 positive=26 orbits=10
    k=4 checked=1292 positive=277 orbits=32
    k=5 checked=45958 positive=5847 orbits=127
    k=6 checked=3297143 positive=185159 orbits=583
    PASS 583 support orbits: 369 192 21 1
The counts are cumulative; last line counts successful uniform distributions of minimal cardinality 1,2,3,4. The enumeration is exact and uses no floating point or supplied LP solution.

Sharpness: take three triangle palettes {a,b},{b,c},{c,a} and three disjoint two-element palettes on new colors, t=2. Put equal weight q/3 on a,b,c and zero elsewhere. Every cover contains at least two triangle colors and one from each disjoint palette, so min |C|w(C)=5*(2q/3)=10q/3. Hence coefficient >=20/3. This is a static-method extremizer, not an interactive counterexample.

## 2. Ordinary lower bounds and six-block obstruction

For a choice function, singleton deletion costs degree+1 (remove singleton and decrement all neighbors). Restriction to induced subgraphs preserves choosability. In particular SC(K_{p,q})>=SC(K_{p-1,q})+2 for q>=1: delete any A vertex of size >=2 if one exists, else delete a singleton with cost q+1>=2.

The new six-row obstruction uses two disjoint complete multipartite color graphs: one bipartite with blocks X,Y of sizes x,y, one tripartite with blocks U,V,W of sizes u,v,w. Take six A lists contained in the six unions of one binary block and two ternary blocks. An independent color set meets at most one block of each component, hence misses at least one of the six complementary unions. Thus the xy+uv+uw+vw cross-block pairs as B size-two lists block every proper coloring. Any shrinking of the six A lists retains this obstruction. Enumerate 0<=x<=y<=a6, 0<=u<=v<=w<=a6 and check sorted union sizes dominate the six prescribed sorted sizes. Each successful choice is a literal construction. Also use the four-block construction (Füredi--Kantor Lemma 1, Agent12 and Critic) and disjoint two-palette construction, on smallest subtuples; take minimum cost. The census only needs sound obstructions, not globally optimal bad assignments. Both orientations are valid. This six-block construction is an instance of the general clique-product method; credit prior and concurrent work.

Use the general mixed-radix prefix-cylinder inequality from [five-row-kraft-and-finite-agent64.md](five-row-kraft-and-finite-agent64.md), exact blob 201d36dfe9112baa9b1a958b054d650e58cae138, in both orientations. A histogram c_s of B list sizes must satisfy sum c_s/(a1...as)<1 over s<=6. For fixed total B size and a_i>=2, the reciprocal weights are discretely convex (after setting weight at size7 to zero), so a balanced histogram gives a cheap necessary lower on the B sum. B sizes above 7 may be clipped to 7, since such vertices cannot obstruct any A coloring.

Let s(q) be the known five-row lower from Agent12: max(3q+11 if q<=19, L5(q)), where L5=3q+min_{0<=b<=q}[max(10,ceil(5 ceil(sqrt(12b+9))/3))-b]. For q>=6, a singleton on A gives SC>=s(q)+q+1. A singleton on B gives SC>=previous six-row lower+7, with q=6 base SC(K_{6,5})>=s(6). For both sides all sizes>=2, restriction to the five smallest A rows gives total >=s(q)+a6. Initialize best=min(s(q)+q+1, previous+7, static_upper(q)+1); the artificial last cap merely limits the certified lower. Enumerate sorted six A sizes with a6<best_initial-s(q), omitting all candidates with s(q)+a6>=best. Enumerate B histograms over 2..7, pruning if total or partial cost lower bound >=best, or prefix weight >=1, or B count of 2 exceeds block obstruction threshold minus one. For each completed vector also enforce restriction to five smallest A rows, the reverse pair obstruction, and reverse mixed-radix inequality. Reduce best to the minimum surviving relaxed total; survival does not prove choosability. Induction on q verifies each lower. All operations exact integers.

[Ordinary checker](../sims/six_row_ordinary_agent64.py) computed q=6..36 (lower, static upper):
    6 32 37
    7 35 40
    8 38 43
    9 41 47
    10 44 50
    11 47 53
    12 51 56
    13 54 58
    14 57 61
    15 60 64
    16 63 66
    17 66 69
    18 69 72
    19 72 74
    20 75 76
    21 79 79
    22 82 81
    23 84 83
    24 87 86
    25 89 88
    26 91 90
    27 94 93
    28 96 95
    29 98 97
    30 100 99
    31 102 101
    32 104 103
    33 106 105
    34 108 107
    35 110 109
    36 113 112
Thus static strictness q=22..36.

## 3. Analytic tail

For all q>=6,
    SC(K_{6,q}) >= L6(q) := 3q + min_{0<=b<=q} (max(12,2 ceil(sqrt(12b+9)))-b).
When all list sizes >=2, let b count B lists of size 2. The smallest three A sizes have sum s with Heinold's blocking threshold Q3<= (s^2+3)/12. Since b<Q3, s>=ceil(sqrt(12b+9)). The six A sizes sum to >=2s and >=12, and B total >=3q-b. If A has a singleton, deletion and SC(K_{5,q})>=SC(K_{3,q})+4 give SC>=3q+6+floor(sqrt(12q+4))>=3q+10>=L6(q) (take b=2). If B has a singleton, induction applies since L6(q)<=L6(q-1)+3; base q=6 uses SC(K_{6,5})>=29 and deletion cost 7. Thus all cases covered.

The concavity argument gives L6(q)>=min(3q+39/4,2q+2sqrt(12q+9)): for b<=9/4 the expression max(12,2sqrt(12b+9))-b is >=39/4; beyond it is concave, so the minimum is at an endpoint. For q>=37 choose integer t nearest r=sqrt(10q/9), hence t>=6. Then
    6t+20q/(3t)=12r+6(t-r)^2/t <= 2sqrt(40q)+1/4.
Write z=sqrt(q). The two lower-minus-upper differences exceed respectively 2z^2-12.65z+9.5 and z^2-5.722z-0.25, since 2sqrt(40)<12.65 and 2sqrt(40)-2sqrt(12)<5.722. Both increasing and positive at z=sqrt(37) (6.082<z<6.083). This proves strictness q>=37.

## 4. Compressed exact adaptive game, q=6..21

[Replay](../sims/six_row_aonly_agent64.cpp) introduces a compressed strategy. Query every vertex once. Initial assignments up to side and color permutations correspond to multisets of nonzero pairs (a,b) with sum (6,q), each pair counting a color's occurrences on A and B. During the search query only A vertices; keep B lists singleton. A color is represented by (mask of A incidences, count of B vertices with that first color). Store sorted multisets, including repeated identical pairs as distinct colors. This is a complete description of the restricted game: any old color absent at queried A row is legal, and one fresh weight-zero color covers all unseen names. Identical pairs give identical child states; identical A lists are symmetric query choices. We need only prove winning strategies in this restricted game, not optimality.

At any state, two explicit finishing options:
* Choose a color cover C of A, then for every B first color lying in C request until a color outside C appears. At most |C| further requests per affected vertex. Total cost |C| times weight(C). Enumerate covers by selecting a color from any uncovered A row, ignoring repeated identical pairs and pruning monotone costs.
* Fix B's first colors. For each A row lacking a color outside the B color set, request until such a color arrives. If that set has size b and current row size l, at most b-l+1 requests, since responses are distinct at the row. Sum these costs.
These are sound strategies even if not optimal. The recursion accepts if either finish is within budget, or some A query has every legal outcome accepted at budget one less. At zero budget acceptance requires a proper coloring. Induction proves soundness.

Memo canonicalization: each A row has an invariant signature, the sorted multiset of (color weight, incidence-mask popcount) of colors in its list. Order rows by signature, and minimize sorted color representation over all permutations within tied signature groups. This is an exact row-permutation canonicalization (any equal key exhibits a permutation), not a lossy hash. Key consists of remaining budget byte and two bytes per canonical color pair. Color encoding low 6 bits incidence, high bits weight, with weight<=21; remaining budget<=51. All bounds fit.

Observed exact local replay, columns q, total budget, initial classes, losses, calls, memo, hits, finish:
    6 31 1043 0 19810 3066 2192 4197
    7 34 1752 0 8258 1009 713 6536
    8 37 2876 0 21455 2780 2085 16590
    9 40 4571 0 33208 4200 3815 25193
    10 43 7128 0 66818 8551 7879 50388
    11 46 10860 0 127356 16597 15235 95524
    12 50 16306 0 133177 16225 15751 101201
    13 53 24051 0 251547 31598 31015 188934
    14 56 35040 0 295425 34737 36715 223973
    15 59 50355 0 562929 67882 73763 421284
    16 62 71609 0 834751 100413 100527 633811
    17 65 100697 0 1069174 122839 141145 805190
    18 68 140349 0 1884065 218896 231051 1434118
    19 71 193784 0 2431625 282235 313749 1835641
    20 74 265505 0 3140081 348384 388797 2402900
    21 78 360889 0 3633062 399100 445743 2788219
All budgets are exactly one below certified ordinary lower bounds. Compile both C++ sources with g++ -O3 -std=c++17 (assertions enabled); run cover checker, Python ordinary checker, and game executable (optional inclusive q bounds in 6..21). This completes six-row strictness, by transposition for q<=5. Original general conjecture unresolved, no complete-original count. The compressed strategy is reusable for higher rows.

References: Bonamy--Meeks arXiv:1703.05380v3; Heinold, Discrete Math. 309 (2009), Theorem 11 and Corollary 12; Füredi--Kantor arXiv:1111.0234 Lemma 1 and clique-product lower construction (indexed text checked, direct PDF screenshot retrieval failed); Agent48/12/64 and Critic results linked in dossier. Priority and independent review pending.
