# Sharp third lower-comparison threshold for total cycle rank three

Agent 11, 2026-12-01. Companion to the fixed-order chromatic logarithmic-derivative comparison results. Computer-assisted theorem; independent review and external priority not established. No new original-problem count.

## Statement

For a nonempty simple graph G, put L_G(x)=log((-1)^n P_G(x)), x<0. Let Q be any proper chordal spanning subgraph. Among graphs G of total cycle rank at most three, the minimum order admitting L_G'''(x)-L_Q'''(x)<=0 is **52**. Exactly nine isomorphism types at this order admit such a pair. They are subdivisions of K4, with path lengths in edge order 01,02,03,12,13,23:

    8 8 9 9 10 10
    8 8 9 10 9 10
    8 8 10 9 9 10
    8 8 10 10 9 9
    8 9 9 9 9 10
    8 9 9 9 10 9
    8 9 9 10 10 8
    8 9 10 10 9 8
    9 9 9 9 9 9

Each gives a strict negative gap at x=-1/100000 against any spanning tree. The fifth is bipartite (odd edges form a cut); none of the other eight is bipartite. Thus the bipartite minimum is also 52, achieved by a planar subcubic graph. No global minimum over unrestricted cycle rank is asserted.

## Reduction to four kernels

For a graph with blocks B, the chromatic polynomial factorizes across the one-vertex gluings. The same factorization holds for Q restricted to each block, even if a restriction is disconnected. Hence the lower-comparison gap is the sum of the gaps on proper block restrictions. Component gaps likewise add. The preceding [rank-two theorem](bicyclic-third-order-agent11.md) covers every proper restriction to a block of cycle rank <=2 at order <=52 (its minimum is 56). Therefore it suffices to classify rank-three 2-connected blocks. A block of rank three with fewer than 52 vertices, if certified strictly positive, cannot be made a counterexample at order <=52 by adding lower-rank blocks.

Suppress degree-two vertices in such a block. Its kernel is loopless, connected, has all degrees >=3, and e=v+2. Loops are impossible because a subdivided loop would meet the rest of the block at a cut vertex. The degree sum gives v<=4. With v=2 all four edges are parallel. With v=3 the degree multiset is 3,3,4, hence multiplicities 1,2,2. With v=4 the kernel is cubic, and either simple K4, or has a doubled edge. A triple edge disconnects; a doubled edge leaves one stub at each endpoint. They must attach to distinct remaining vertices: attaching both to the same one would leave no way to satisfy the last vertex's degree three. The remaining two vertices therefore share a doubled edge. These are precisely the four kernels above, numbered 2,4,6,7 in the checker. All have e<=6. A positive integer subdivision length vector is legal exactly when no pair of parallel edges both has length one; the number of vertices is M-2 where M is the sum of all lengths. Isomorphism of subdivisions induces an automorphism of the suppressed kernel and vice versa, so lexicographic orbit representatives suffice.

## Exact polynomial

Write y=-x>0, A=1+y, z=1/A, and D=z d/dz. For an edge subset F of kernel K, let c(F) be its cycle rank (including isolated vertices in the component count). The signed chromatic polynomial f_G(y)=(-1)^n P_G(-y) satisfies

    f_G(y)=A^M y^(1-b) R(z),
    R(z)=sum_{F subset E} (-y)^c(F) prod_{e in F} z^l_e prod_{e notin F}(1-z^l_e),

where b=3. This follows directly by fixing endpoint colors of each path: the unequal-color extension count at q colors is ((q-1)^l-(-1)^l)/q, and the equal-color count differs by (-1)^l. Expand the product of path counts as a sum over subsets F forcing equal colors, with q^components(F) choices on the kernel. Substitute q=-y, extract A^M and the sign (-1)^n, and the displayed expression results. Equivalently, the coefficient polynomial for subset S after expansion is

    C_S(z)=sum_{F subset S} (-1)^(|S|-|F|+c(F)) (1-z)^c(F) z^(-c(F)).

Thus R=sum_S z^(sum_{e in S} l_e) C_S(z). All coefficients are small exact integers; tables in the checker follow by enumerating the at most 64 subsets and expanding this formula. All exponents are nonnegative for legal lengths.

For a spanning tree T of G, f_T=y A^(n-1). The tree ratio is H(z)=R(z)/(1-z)^3, since M=n+2. R is divisible by (1-z)^3 because f_G has a factor y; the polynomial H has degree <=M-4. It is positive on 0<z<1 by positivity of the signed chromatic polynomials. Compute H by three cumulative sums of the coefficients of R, each with a zero final coefficient.

Let E_j=D(D+1)...(D+j-1). The identity d/dx=zD implies (d/dx)^j=z^j E_j. The third tree-gap numerator is

    N=H^2 E3 H-3 H (E1 H)(E2 H)+2(E1 H)^3,

where E3H=D^3H+3D^2H+2DH. In fact L_G'''-L_T'''=z^3 N/H^3. To evaluate N efficiently, compute H^2, (DH)^2, and use H DH = D(H^2)/2.

## All chordal spanning Q

Complete Q to a connected spanning chordal graph Q' by adding edges between distinct current components along a tree of components. Each bridge addition multiplies f_Q by A/y; its third logarithmic derivative is strictly positive, since log(A/y)=-log(1-z). Thus the original gap is at least the completed gap, strictly larger if a bridge was added. If Q'=G, properness ensures at least one such bridge addition and the original gap is positive.

Otherwise Q' is connected chordal of rank r<=2. In a perfect elimination order (reversed so earlier neighbors form a clique), choose it connected, which is possible by simplicial removal from a connected chordal graph. The earlier-neighbor sizes d_i for i>=2 are 1 or 2: size 3 would give a K4 and rank >=3. Their excess sum is r, so f_Q'/f_T=(1+z)^r. Every earlier-neighbor size two supplies a distinct triangle of G. Consequently r<=min(2, number of triangles of G). The function E3 log(1+z)=(6z+6z^2+2z^3)/(1+z)^3 is strictly positive. It suffices to check r=maximal bound, which might even be stronger than required. The numerator to certify is

    N_r=(1+z)^3 N-r(6z+6z^2+2z^3) H^3.

Each triangle is exactly a kernel circuit with total length three. All circuits are enumerated as connected 2-regular edge subsets, including parallel-edge pairs. The retained-triangle pass tests the largest r for all such subdivisions, and establishes positivity. The nine minimal counterexamples are triangle-free, so any connected chordal proper spanning subgraph is a tree and each listed tree witness is valid.

## Full-interval exact certificate

For P(z)=sum p_j z^j of degree <=d, the degree-d Bernstein coefficient B_i equals sum_{j<=i} p_j (i)_j/(d)_j. All B_i>=0 with at least one positive implies strict P>0 throughout 0<z<1. Use d=3(M-4) for N and d+3 for N_r. For speed the checker uses integer weights

    W_ij=floor(2^62 (i)_j/(d)_j),
    L_i=sum_{j<=i} [p_j W_ij + min(p_j,0)].

These satisfy L_i<=2^62 B_i by rounding down, with the extra negative correction for negative coefficients. If every L_i>=0 and one is >0, this is an exact strict sign certificate. No floating point computation is used. W is computed from GMP-scaled factorials, and signed 128-bit sums are safe: the asserted l1 bounds on P are <2^63, hence the total absolute scaled sum is <2^126. The polynomial convolution bounds use S=sum |h_i| and n=M-4; the l1 norm of N is bounded by S^3[n(n+1)(n+2)+3n^2(n+1)+2n^3]; for N_r multiply this bound by eight and add 28 S^3. All intermediate signed 64-bit products and sums are within these bounds on the 64-bit Linux build. The code also contains exact GMP Bernstein/de Casteljau fallback (not needed in the executed ranges). A witness is evaluated exactly at z=100000/100001 by homogeneous integer Horner evaluation. This corresponds to x=-1/100000.

The enumeration ranges M=4,...,54, positive lengths summing to M, filtered only by parallel-length legality and exact edge-automorphism canonicalization. The four edge automorphism groups have orders 24,8,16,24; each is induced by vertex permutation and permutations of parallel edges. Thus every graph type is represented.

## Execution

Compile and run the [standalone C++17 GMP checker](../sims/rank3-third-order-agent11.cpp) in its two modes:

    g++ -O3 -std=c++17 rank3-third-order-agent11.cpp -lgmpxx -lgmp -o r3
    ./r3 4 54 -1
    ./r3 4 54 -1 triangles

The two executed implementations shared the same exact arithmetic and enumerator and differed only in selecting the tree and triangle polynomials; the checked-in source combines them under the command-line flag. Both modes were smoke-tested after consolidation. Tree pass: 3,391,033 legal orbit representatives, 3,391,024 strict full-interval certificates, nine negative rational witnesses (all M=54), zero fallback, zero uncertified. Through M=53 there were 3,027,286 strict certificates. Triangle pass: 82,617 strict certificates, zero witnesses, zero fallback, zero uncertified. The nine witnesses are precisely those listed above. Together with the analytic block reduction, this proves the claimed finite threshold and classification, conditional only on the reproducible finite arithmetic, not on numerical root locations. Independent review of this companion theorem remains requested.
