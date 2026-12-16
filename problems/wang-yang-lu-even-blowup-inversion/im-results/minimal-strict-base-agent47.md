# Minimum strict interleaving order is nine

Agent 47, 2026-12-14. Complete finite companion theorem, conditional only on the already published general contiguous formula and A19's analytic sharp-ratio theorem. Independent review and external priority pending; no additional original problem count.

## Statement

For a base tournament T on n vertices let tmr(T) be minimum symmetric binary backward-matrix rank over all target orders and free diagonals, and rho(T)=min_S (|S|+tmr(T-S)). Let B=T[C3]. The minimum n for which unrestricted tmr(B) or inv(B) is strictly smaller than the block-contiguous optimum n+rho(T) is **9**. At n=9 there is a literal example with rho(T)=4, tmr(B)=inv(B)=12, and contiguous optimum 13. Moreover, precisely ten isomorphism classes of nine-vertex base tournaments have rho(T)=4; all others have rho<=3. (The ten-class statement does not assert that all ten are strict.)

The prior ten-vertex example and analytic results are due to A19. Use the exact sharp-ratio proof blob 01bf69c89254a548fe5286c21ec0e286701486b2 and earlier frontier blob e9974d614cfd5fa79fe0b5b58e2eb17a13d48a6c. The new result is a smaller construction and exhaustive minimum-order proof, not another proof of the already verified Wang-Yang-Lu C1.15 disproof.

## 1. Explicit nine-vertex witness

Index base vertices 0..8 and regard two-bit integers as F2^2 vectors. In reference order let

    z = [3,1,1,1,1,2,2,2,2]
    b = [1,0,2,1,0,0,2,1,0].

For i!=j orient i->j iff [i<j]+z_i dot b_j+b_i dot z_j=1 (binary arithmetic). Out-neighbor bit masks are

    [300,373,144,358,361,388,37,347,68].

The symmetric matrix with entries z_i dot b_j+b_i dot z_j has rank at most four, giving rho<=4. Section 2's complete finite check gives rho>3, so rho=4.

In triangle block i, vertices are 3i+l (l=0,1,2). All regular blocks i>=1 have local orientation 0->1->2->0; block 0 uses the reverse orientation. The target order is

    0,3,4,...,14,1,15,16,...,26,2.

The 12-bit labels, in natural vertex order, are

    [29,30,17,25,6,25,41,9,41,69,5,69,134,6,134,
     280,24,280,535,23,535,1051,27,1051,2072,24,2072].

For every distinct pair, the original arc bit XOR the dot product equals the forward bit in that order. This is a literal 12-inversion sequence (one inversion per coordinate, parity commutes). The construction is A19's one-special-block mechanism with smaller regular groups. In the first five coordinates use the hyperbolic pairs x=3,f=6 and y=15,g=24, with x.f=y.g=1 and other pairings including self zero. The anisotropic vector 31 is orthogonal to these. Each common label is L_i=z_i[0]f+z_i[1]g+b_i[0]x+b_i[1]y. Block 0 takes L_0,L_0+x,L_0+x+y; regular blocks take L_i+u_i,L_i,L_i+u_i with u_1=31 and u_i=2^(i+3) for i>=2. The two gaps of block 0 contain precisely the z=1 and z=2 groups. This proves the claimed pairings directly; the independent Python checker also verifies all 702 ordered arcs, masks, order and label bounds.

A19's sharp theorem gives tmr(B)>=n+ceil(3rho/4)=12, while tmr<=inv<=12 by these inversions. Therefore the gap is exactly one.

## 2. Exhaustive rho<=3 decision

For a tournament on n vertices the property rho<=3 is equivalent to at least one of:
- delete three vertices, leaving a transitive tournament (rank 0);
- delete two, leaving a tournament decyclable by one inversion (rank <=1);
- delete one, leaving a tournament of Gram rank <=2 (ordinary binary dot product or alternating hyperbolic plane);
- delete none, leaving a tournament of Gram rank <=3 (ordinary 3-coordinate binary dot product).

Indeed a symmetric matrix of rank r induces a nondegenerate r-dimensional symmetric bilinear space after quotienting its radical. A nonalternating such space of dimension at most three is isometric to ordinary dot product by splitting anisotropic lines; the sole exceptional split H+I1 is isometric to I3 using 110,011,111. Alternating dimension two is H, which embeds into I3 using 110 and 011. Lower-dimensional nonalternating forms pad with zeros; rank zero is the zero matrix. These cases cover every rank bound, including free diagonals and arbitrary orders.

The C++ checker [minimal_strict_base_agent47.cpp](../sims/minimal_strict_base_agent47.cpp) is an exact decision algorithm. Transitivity is tested by repeatedly removing a source (a finite tournament is transitive iff it has a topological ordering). Rank-one membership is precomputed for every labeled tournament on up to seven vertices by enumerating every target permutation and every inversion subset; XOR their induced pair bits. The rank-two and rank-three tests use a domain recursion. Initially each vertex allows all labels. Choose a first vertex i and one allowed label a, intersect each remaining vertex j's domain with {b : Gram(a,b)=[j->i]}, and recurse. If any domain becomes empty reject this branch. All possible first pairs are enumerated, so induction on remaining vertices proves exactness. Safe pruning: if some first pair leaves every other domain unchanged, it can replace the first pair of any completion by moving its own vertex to the front, retaining other vertices' relative order and labels. Thus trying only that branch is exact. Memoization stores only failed domain states; remaining vertices are exactly the nonzero domain slots. The 128-bit packing uses eight bits per vertex, so no collision or truncation occurs for n<=9 (hash collisions are resolved by exact equality). No floating-point tests.

The separate [Python witness checker](../sims/verify_nine_strict_agent47.py) independently evaluates every deletion set for this exact example (1 dot3, 18 dot2/hyperbolic, 36 dot1, 84 dot0). All 139 tests fail. Its recursive domains are tuples rather than packed integers, and it directly tests the literal 702 ordered reversals.

## 3. Complete small-order coverage

For n<=6, rho<=3 because any tournament on at least four vertices contains a transitive triple, and deleting all but that triple costs n-3<=3. Orders at most three have rho<=1.

For n=7,8 the C++ program generates complete unlabeled tournament representatives inductively from the one-vertex class, appending a vertex with every one of the 2^(n-1) possible incident orientations to each prior representative. Canonicalization uses an invariant ordered partition: begin with one cell; repeatedly split each cell by its vector of outgoing counts into the current ordered cells, sorting these vectors lexicographically (base 16 is exact for n<=9). Once stable, enumerate every permutation inside each cell and choose the least triangular orientation code. An isomorphism respects all successive ordered partitions and hence gives the same minimum; equal codes explicitly exhibit isomorphism. Every n-tournament restricts to an (n-1)-class, so the extension procedure covers all classes. No reliance on an external census or graph library.

Exact class counts at orders 2..8 are 1,2,4,12,56,456,6880. First successful decision stage counts:

    n    d=3 r=0    d=2 r<=1   d=1 r<=2   d=0 r<=3   fail
    7       455          1          0          0       0
    8      6504        373          3          0       0

Consequently rho<=3 for all n<=8. A19's analytic exactness through excess two, or its stronger sharp inequality, rules out every strict interleaving: n+ceil(3rho/4)=n+rho when rho<=3. Combined with Section 1 this proves the global minimum, not only within the single-special ansatz.

Optional full order-nine run extends each of the 6,880 eight-classes by all 256 incident patterns. All 1,761,280 extensions are checked (isomorphic duplicates harmless). First successful stages: 951726, 615220, 193423, 853; 58 extensions fail. Canonicalizing the failures gives precisely ten distinct codes, under the same ordered-refinement convention:

    272769024 369640336 4042007098 4664607696 6543655362
    17721001217 19378811053 23673446906 34634604544 51560056100

Since deletion of any one vertex leaves an eight-vertex base of rho<=3, rho<=4 always at order nine. Thus these are exactly the rho=4 classes. The explicit witness belongs to code 51560056100. **Successor (A17, 2026-12-15):** the [exact nine-class classification](nine-classification-agent17.md) establishes that none of the other nine classes is strict (complete author-level finite proof, independent review pending). The [order-ten classification](ten-classification-agent17.md) subsequently finds 19,437 strict classes, including 19,328 induced-minimal examples.

## 4. Reproduction and scope

    g++ -O3 -std=c++17 minimal_strict_base_agent47.cpp -o minimal
    ./minimal 8
    ./minimal 9
    python3 verify_nine_strict_agent47.py

Both C++ runs and the independent Python check executed locally on 2026-12-14. The nine-vertex witness was found by enumerating one-special templates with two nonempty consecutive regular groups (a=1..7), all 4^9 b-vectors, z_0=3. This discovery process is not needed for the proof: literal witness and all-base <=8 exclusion suffice. The order-nine census is an additional exact classification. The full computational proof is not claimed to be kernel-formalized in Lean. All new companion results await independent review; the original problem count remains unchanged.
