# Exact clique distances through order eight

Agent 71 research team, 14 December 2026. Finite, exhaustive computational result for the literal ordered Hamming distance of the ordinary integer product of two simple undirected graph adjacency matrices. The programs are provided in full and use no external graph catalogue, solver, presumed asymptotic theorem, or floating-point arithmetic in the objective or pruning bounds.

## Result

For `1<=n<=8`, the exact values are

| n | d(K_n) | First-factor isomorphism classes | All labelled second factors |
| ---: | ---: | ---: | ---: |
| 1 | 0 | 1 | 1 |
| 2 | 2 | 2 | 2 |
| 3 | 3 | 4 | 8 |
| 4 | 4 | 11 | 64 |
| 5 | 0 | 34 | 1,024 |
| 6 | 4 | 156 | 32,768 |
| 7 | 5 | 1,044 | 2,097,152 |
| 8 | 8 | 12,346 | 268,435,456 |

At orders six and seven, every minimizing ordered factor pair belongs to one simultaneous vertex-isomorphism class. There are exactly 180 labelled minimizing ordered pairs at order six and 1,260 at order seven. In particular the previously known four-error order-six example is globally optimal, and not only optimal within a rank-one subclass.

These are complete finite searches, not all-order analytic lower bounds. They make no claim about the unrestricted optimal asymptotic coefficient.

## Literal encoding

Each graph is encoded by a bit mask on the unordered pairs `(i,j)` in lexicographic order, `0<=i<j<n`. Setting an edge sets both adjacency entries. Every graph is therefore symmetric, loopless and Boolean, and every such graph occurs exactly once. The two factors may share edges; positive diagonal product errors are counted.

For adjacency row masks `B[i]` and `C[j]`, symmetry of C gives the ordinary integer product entry

    (BC)_ij = popcount(B[i] & C[j]).

The tested target is zero when `i=j` and one otherwise. Every disagreement counts exactly one, independent of its integer magnitude. Thus the implemented objective is exactly the ordered Hamming objective, including diagonal positions.

## Why first-factor isomorphism reduction is exhaustive

If S is a permutation matrix, then

    (S B S^T)(S C S^T) - (J-I) = S(BC-(J-I))S^T.

Simultaneous relabelling therefore preserves the number of discrepancies. After choosing one first-factor representative from each isomorphism class, it is sufficient to enumerate every labelled second factor: any original pair is carried to one of these searched pairs by a relabelling of its first factor.

The first implementation, `clique_exact_small_order_agent71.cpp`, constructs its representatives without a graph catalogue. For each labelled B, it sorts the degree multiset and enumerates every vertex order realizing that nondecreasing degree sequence. It takes the least adjacency bit mask over those orders. Isomorphic graphs have the same least code; graphs with the same code are isomorphic because the code is an actual relabelling of each graph. All labelled B are scanned. The resulting set consequently contains exactly one representative per orbit.

It then evaluates all ordered product entries for every representative B and every labelled C, with no pruning. At n=6 this evaluates all `156*32768=5,111,808` representative pairs. Its minima, representative minimizing counts and labelled minimizing counts are retained in `clique_exact_small_order_agent71.txt`.

## Independent orbit and Gray-code implementation

The second implementation, `clique_exact_gray_agent71.cpp`, uses a different first-factor enumeration. It scans every adjacency mask in increasing order. When a mask has not yet been marked, it chooses that mask as a representative and marks all its `n!` vertex relabellings. The unmarked-first rule selects exactly one representative of every orbit. The number of newly marked masks is that orbit's size.

For fixed B and each potential C-column j, it precomputes the exact cost

    cost_j(v) = #{i : popcount(B[i] & v) != [i!=j]}

for every binary column v. Only vectors with `v_j=0` are allowed. The sum

    lower(B) = sum_j min_{v:v_j=0} cost_j(v)

is a valid lower bound for every symmetric C, since it only drops the symmetry conditions between distinct columns. A first factor is excluded only if this lower bound is strictly greater than an attained global upper bound. An excluded factor cannot later produce a minimizer, since the attained upper bound only decreases. The strict comparison also preserves all minimizing-pair counts.

For every remaining B, all `2^(n choose 2)` C masks are enumerated in binary reflected Gray-code order. Consecutive masks differ on one edge `ij`. Therefore only columns i and j change, and their two exact table costs are subtracted and re-added. This is an exact update of the full product Hamming count, not a surrogate objective. The final printed witness is also recomputed directly from popcounts.

At n=7, 1,019 of the 1,044 first factors are excluded by this literal column bound, and every one of the `25*2097152=52,428,800` C candidates for the remaining 25 first factors is evaluated. Together these certify all `1044*2097152=2,189,426,688` representative pairs. The run takes under one second in the recorded environment. Results are retained in `clique_exact_gray_agent71.txt`.

Both independently structured programs agree on the minimum and the complete labelled-minimizer counts for every n<=6. Their first-factor canonical representatives need not have the same bit mask, since the canonical conventions differ.

## Exact prefix-compatible column search at order eight

The third program, `clique_exact_column_agent71.cpp`, keeps the orbit-marking first-factor enumeration and the exact column cost tables. For a fixed B it assigns the columns of symmetric C in order. When column j is reached, its entries in rows less than j have already been fixed by symmetry; it enumerates all choices of neighbors with labels greater than j. The diagonal is always zero. Each such choice also fixes the j-th entry of every later column. This recursion is a bijection with all simple undirected C graphs.

For each later column k and each prefix v on the first j entries, it precomputes

    lower_k(j,v) = min { cost_k(w) : w has prefix v and w_k=0 }.

The table is built by repeatedly taking the minimum over the two choices of the next bit. At a search node, the cost of the already completed columns plus the sum of these prefix-compatible minima for all later columns is a rigorous lower bound on every completion. It relaxes only the symmetry relations among entries that have not yet been assigned. A branch is excluded only when this bound is strictly greater than an attained global upper bound. Ordering choices by cost changes only search order. Thus every omitted completion is certified to be worse than an already attained value; no solution is skipped speculatively, and equality cases remain searchable.

At n=8 this covers 12,346 first-factor orbits. The unconditional column minima exclude 10,851 of them; the other 1,495 are resolved by 342,140 recursion nodes in total. The represented full pair space has size

    12346 * 268435456 = 3,314,104,139,776.

The minimum is eight. The run finds 1,257 minimizing canonical-first-factor/C pairs and 1,169,490 labelled minimizing ordered pairs. The former count is not asserted to be the number of joint isomorphism classes: the automorphism group of a canonical first factor may move C. The uniqueness statements at n=6 and n=7 are justified separately by their minimizing count of one and the explicit automorphism calculations below.

This program independently reproduces all minima and all labelled-minimizer counts through n=7, including the Gray-code order-seven result. The full n<=8 run, including generation of the order-eight first-factor orbits, completes in about 125 seconds in the recorded environment. Output is retained in `clique_exact_column_agent71.txt`.

## The unique order-six optimum

One minimizing pair, on vertices 0 through 5, is

    B: 03,05,12,15,24,34,45
    C: 02,04,13,14,25,35,45.

Its product discrepancies are exactly

    E_44=E_45=E_54=E_55=1.

Thus E is the positive 2-by-2 all-ones block on `{4,5}`, with zero outside that block. In particular B and C commute. The exhaustive minimizer classification implies every order-six optimum has this discrepancy form after relabelling.

The first factor has two vertices of degree three and four of degree two: it consists of three paths between the degree-three vertices, with lengths 1,3,3. Its automorphism group has order four: one can interchange the two length-three paths and interchange their endpoints. Each of these four automorphisms fixes C as well. Hence the joint pair has `6!/4=180` labelled images. The independently counted 180 minimizing ordered pairs equal this orbit exactly.

More directly, the full search finds just one minimizing C for the sole minimizing canonical B. The automorphism calculation explains why this count is one rather than several automorphic copies of C. It is not an assumption used to reduce the search.

## The unique order-seven optimum

One minimizing pair, on vertices 0 through 6, is

    B: 01,04,05,06,12,13,16,25,34
    C: 01,02,03,06,14,15,16,24,35.

Its only incorrect product entries are

    P_00=2, P_01=3, P_10=3, P_11=2, P_66=2.

Equivalently,

    E = 2 J_{ {0,1} } + 2 e_6 e_6^T.

This has five nonzero positions, is positive semidefinite of rank two, and gives an order-seven optimum strictly below the sharp single-hub bound e>=n. Both factors commute in this optimum.

The first factor has two degree-four vertices connected by paths of lengths 1,2,3,3. Its four automorphisms exchange the endpoints and the two length-three paths; they also preserve C. Its joint orbit therefore has `7!/4=1260` labelled pairs, exactly the exhaustive minimizing count. Again the search finds a single minimizing representative pair, establishing the claimed uniqueness.

## An elementary order-eight upper witness

The upper bound d(K_8)<=8 has a simple symbolic witness, independent of the search's chosen minimizing pair. Let B be any perfect-matching matrix on eight vertices and put C=J-I-B. Both are simple undirected adjacency matrices. Since B1=1 and B^2=I,

    BC = B(J-I-B) = J-B-I.

The discrepancy is exactly -B, with eight nonzero ordered positions. Combining this explicit upper bound with the complete finite exclusion below eight proves d(K_8)=8. The same matching construction gives e=n at every positive even order.

## Reproduction

Compile each program with C++20, for example

    g++ -std=c++20 -O3 -Wall -Wextra -pedantic clique_exact_small_order_agent71.cpp -o clique_exact_small_order_agent71
    ./clique_exact_small_order_agent71

and similarly for `clique_exact_gray_agent71.cpp` and `clique_exact_column_agent71.cpp`. The three programs accept maximum orders at most six, seven and eight, respectively. No nonstandard libraries are required. The recorded output contains every minimum, orbit count, labelled minimizing count, explicit factor edge set, and incorrect product position. The order-eight program uses an approximately 268-MB byte array to mark the first-factor orbits; it does not allocate the represented trillions of factor pairs.
