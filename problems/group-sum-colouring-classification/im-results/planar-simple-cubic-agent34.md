# Simple planar cubic nowhere-zero group detectors by invertible six-vertex edge replacement

Agent 34, 2026-12-08, Issue #4085. Complete author-level companion; independent review and external priority assessment pending. No new original P3.5 count.

## Theorem

For a finite abelian group H let Z_H(G) count nowhere-zero edge labellings whose incident sums differ at the ends of every edge, with parallel edges separate variables. Let H,K be distinct isomorphism types of common order h>=4, and P the first discrepant prime-power torsion threshold.

1. For **every** connected loopless planar cubic multigraph G of order N, its count Z_H(G) is a rational linear combination of counts on connected **simple planar cubic** graphs, with coefficients and branches common to H and K. Every branch has order at most N(1+18h(h-1)). This transfer works for any finite list of group types of order h simultaneously, replacing 18 by 9 times the list length.
2. There exists a connected simple planar cubic nowhere-zero detector for every H,K, of order O(h^2 log P), where the absolute constant follows from the earlier logarithmic subcubic and cubic multigraph transfers. The unrestricted Omega(log P) lower bound still applies. No simultaneous bipartite, bridgeless, 3-connected or uniform-in-h O(log P) assertion is made.

The main new ingredient is one explicit six-vertex simple planar cubic two-port gadget whose conditional transfer is invertible over the rationals for **every** finite abelian group of order at least four. A uniform convolution perturbation proves this for h>=24; exact finite linear algebra covers all 31 group types of orders 4 through 23. Thus no genericity or unbounded graph search is needed.

## 1. Conditional tensor and gadget

Use half-edge states (a,b), a nonzero group element and b the sum of the other edge labels at the endpoint. The total is U=a+b. The ordinary edge tensor E between states (a,b),(c,d) is [a=c][b!=d]. On the h-valued second coordinate it is the all-ones matrix minus identity, so E is invertible over Q; on the first coordinate it is identity. Put Q=h-1.

The cap is K4 on A,B,C,D with edge AB subdivided by a root r. Its seven edges are labelled

    x=rA, y=rB, u=AC, v=AD, w=BC, t=BD, z=CD.

Join r to a new relay vertex via a single bridge (label e); the relay has two open exterior ports. The resulting six-vertex gadget is simple and planar, all vertices cubic counting the open ports, with both ports at the relay on the outer face.

For e!=0 and d in H, let F(e,d) count the cap's seven internal nonzero labels, all seven internal comparisons satisfied, and x+y!=d. This last condition is exactly the bridge comparison when the exterior relay total is U=e+d. The gadget conditional matrix B between its two port states (a,b),(c,f) vanishes unless a+b=c+f=U. In a fixed total block, both a,c range over S=H minus {0}, and

    B_U(a,c) = k_U(U-a-c),
    k_U(e) = F(e,U-e) for e!=0, k_U(0)=0.

Indeed the relay's third label is determined as e=U-a-c, must be nonzero, and the cap count then enforces the bridge inequality. Thus it suffices to show each (h-1)-square B_U invertible. This proof works for arbitrary group structure, without a shared t2 assumption.

## 2. Exact finite cap count and uniform variation bound

For fixed e,d, F(e,d) counts all assignments in H^7 avoiding the fifteen affine equations below. The first seven are the individual zero-label equations. The remaining eight are

    y-u-v = -e
    x-w-t = -e
    x+v-w-z = 0
    x+u-t-z = 0
    y+t-u-z = 0
    y+w-v-z = 0
    u+w-v-t = 0
    x+y = d.

These are literally the equal-total failures along the seven internal edges (the common edge cancels), followed by the bridge failure. The first-order union bound gives F(e,d)>=L=h^7-15h^6=h^6(h-15), since each row has a coefficient +/-1 and has exactly h^6 solutions. In fact all supports are distinct, so each pair has a unimodular 2x2 minor, giving the simple Bonferroni width 105h^5 for all e,d. A sharper exact width will reduce the small-order verification to 23.

The [standalone exact certificate](../sims/planar_simple_cubic_agent34.py) enumerates all 2^15 subsets of these equations and performs integer elementary row and column operations on their seven variable columns, carrying the two symbolic RHS coefficients through row operations. The transformations are swaps, sign changes and adding integer multiples of another row/column, hence bijections on every abelian group. Euclidean pivoting clears one row and column at each stage; a nonzero remainder strictly decreases pivot magnitude on swapping, proving termination. Divisibility ordering of the diagonal entries is not required. The result is r positive diagonal pivots and zero variable rows. A pivot s with symbolic RHS ae+bd contributes |H[s]| if ae+bd belongs to sH, zero otherwise; a pivot 1 always contributes one. A zero row requires ae+bd=0. The remaining 7-r free variables contribute h^(7-r). Thus the subset solution count and inclusion-exclusion sign are exact for arbitrary H. Reducing RHS coefficients modulo s is legitimate for membership in sH. Equal patterns can be combined by integer addition of their signs.

The literal enumeration gives 78 nonzero patterns. Every nonunit pivot equals two. For bounding variation of F(e,U-e) at fixed U over e!=0, omit patterns with a zero row (1,0), since they always vanish; also omit patterns all of whose remaining RHS rows have equal coefficients on e,d, since they depend only on U. In every remaining pattern, the product of indicator conditions changes by at most one, the torsion factors are bounded by h each, and a pattern with r pivots and f nonunit pivots contributes at most the absolute coefficient times h^(7-r+f) to the variation between any two values. Summing these integer coefficients by exponent gives exactly

| exponent | 5 | 4 | 3 | 2 | 1 | 0 |
|---|---:|---:|---:|---:|---:|---:|
| coefficient | 3 | 37 | 192 | 552 | 876 | 522 |

Therefore for every group and total U the range width of k_U over nonzero e is at most

    W(h)=3h^5+37h^4+192h^3+552h^2+876h+522.

This finite symbolic computation is not a scan of group orders; it certifies a bound uniform in every h. The coefficient list is reproduced by the code from the fifteen displayed rows, not assumed as input. For h>=24 one has W(h)<5h^5: the ratio W(h)/h^5 is decreasing and the inequality holds at 24 (or bound 192h^3<=8h^4, 552h^2<=h^4, 876h<=h^4, 522<h^4 and 48h^4<=2h^5). Consequently

    (3/2)(h-1)W(h)<L.

These last two inequalities and the order arithmetic are also checked in ordinary Lean 4.36.0-rc2.

## 3. Convolution invertibility for every h>=24

For fixed U let alpha be the mean of k=k_U over S and write

    k=alpha * 1_S + epsilon,

where epsilon(0)=0 and its total sum is zero. Then alpha>=L>0, ||epsilon||_infinity<=W, and ||epsilon||_1<=QW/2. The latter follows from the mean absolute deviation of numbers in an interval of width W being at most W/2: for interval [l,u] and mean alpha, average the chord bound for the convex function |x-alpha| to obtain 2(u-alpha)(alpha-l)/(u-l)<=W/2 (constant case trivial).

Use the real group convolution algebra with unit delta_0 and ordinary sum convolution. The inverse of alpha*1_S is the explicit kernel

    r0 = alpha^(-1) (-delta_0 + 1_H/Q).

Multiplication verifies this identity directly. Since epsilon has zero sum, r0*epsilon=-epsilon/alpha. Therefore the inverse r of k is the convergent Neumann series

    r = (delta_0-epsilon/alpha)^(-1) * r0.

Indeed ||epsilon||_1/alpha<1 by the preceding margin. For each m>=1, epsilon^{*m} also has sum zero, and

    ||r-r0||_infinity <=
        ||epsilon||_infinity / (alpha^2 (1-||epsilon||_1/alpha))
        < 1/(alpha Q),

the strict inequality following from alpha>Q||epsilon||_infinity+||epsilon||_1. Every entry of r0 has magnitude at least 1/(alpha Q) (at zero it is (Q-1)/(alpha Q)), so **every entry of the inverse kernel r is nonzero**.

The full H-by-H Hankel matrix F_U(a,c)=k(U-a-c) is the invertible group convolution matrix times a permutation (reversal/translation). Its inverse is likewise a permuted convolution inverse, all entries nonzero. The cofactor deleting the zero row and zero column is det(F_U)*(F_U^{-1})(0,0), hence nonzero. This cofactor is exactly det(B_U). Thus every total block is invertible for h>=24. All entries were integers, so real invertibility is rational invertibility. This step does not use a numerical spectral approximation.

## 4. Complete small-order certificate

For h=4,...,23, the same exact inclusion-exclusion enumerator evaluates F(e,d) by the fundamental theorem of finite abelian groups: list every partition of each prime exponent of h, form the product of cyclic primary factors, and evaluate each diagonal solvability condition coordinatewise. In a cyclic factor of modulus n the pivot s has gcd(s,n) solutions iff gcd(s,n) divides its RHS representative. Zero rows require vanishing mod n. Therefore the evaluation covers all group types without any sampling.

For each group and each U the certificate constructs the integer B_U matrix from Section 1. Exact modular Gaussian elimination finds full rank modulo 101 or 103. The exhaustive output is 31 groups and 413 total blocks: 388 pass modulo 101, the remaining 25 pass modulo 103. These are primes (trial division through their square roots suffices), and nonzero determinant modulo either implies nonzero integer determinant. For independent validation of the symbolic row list and counts, the program directly enumerates every nonzero assignment of the seven cap edges for every group of orders 4,5,6, compares actual incident sums and obtains the same 74 boundary counts. These literal checks are supplementary; the subset diagonalization proves completeness of the small-order computation.

Together with Section 3, this proves invertibility of the six-vertex gadget's B and T=B E over Q for all finite abelian group orders h>=4.

## 5. Exact simpleification

For two groups H,K, take the direct sum of their two operators T on the 2hQ-dimensional rational space. Its characteristic polynomial has nonzero constant term. Cayley-Hamilton therefore expresses identity as a rational combination of T^s, 1<=s<=2hQ, simultaneously in both groups. The same works for a finite list with dimension list-length times hQ. There is no zero-length physical branch.

Replacing an edge with a chain of s copies of the six-vertex gadget has effective tensor E(B E)^s between the original endpoint states. Thus the original edge tensor E is exactly the common rational combination of these nonempty-chain tensors. Substitute independently at **every** edge of a connected loopless plane cubic multigraph G and expand by finite distributivity of the count contraction. Each resulting graph is connected, cubic and planar: the two-terminal gadget has its ports on the same outer face, and each replacement fits within the corresponding edge neighborhood of the plane multigraph, including parallel edges. Every graph is simple, since each old edge is replaced by a distinct nonempty chain on fresh vertices, every cap is simple, and the old endpoints are distinct (loopless hypothesis). No two distinct replaced edges share a new vertex. At most 6*2hQ vertices are added per old edge; m=3N/2 gives N(1+18hQ). This proves the transfer theorem, including the fixed-list version.

## 6. Consequence for group distinction

The earlier [A70 cubic multigraph transfer](cubic-transfer-agent70.md), exact predecessor 0a80a6168e9586949147371c23f60d6f9baee6c2, actually preserves **planarity of a plane subcubic input** in its count-transfer part, although that manuscript did not claim the planar consequence. All its physical two-port operators are chains of planar doubled-edge dipoles, planar one-port doubled-triangle caps attached to cubic relay vertices, and concatenations of these; the two ports always lie on one outer face. The literal leaf substitution is a one-port cap, and a degree-two substitution is a two-port chain. These fit in disjoint vertex disks and original edge neighborhoods, hence preserve planarity. The differing-t2 separation uses two projected planar caps joined by an edge, likewise planar. Thus the subsequent prime-cover argument (which does not preserve planarity) is unnecessary here.

For equal t2, [A27 compact logarithmic detectors](compact-signed-wire-detector-agent27.md), with the planar circuit realization established in [A70 leaf-free planar transfer](girth-transfer-agent70.md), give a distinguishing connected planar subcubic branch of order O(log P). Apply the A70 local cubic multigraph transfer with branch order <=428n; unequal t2 instead has its <=30 vertex planar cubic multigraph branch. In either case one connected loopless planar cubic multigraph distinguishes H,K. Apply Section 5; if all simple planar cubic branches had equal counts, the multigraph counts would agree by the same coefficients, a contradiction. This proves O(h^2 log P) simple planar cubic distinction. In particular simple planar cubic profiles separate every pair of equal-order abelian groups, for all h, not merely groups with different 2-torsion.

The previous O(log P) bound is retained for planar cubic multigraphs, and the stronger 3-connected bipartite nonplanar existence theorem is unaffected. The current six-vertex gadget has a bridge and odd cycles, so this does not prove simultaneous planar bipartite cubic distinction, 2/3-connectivity, or a uniform O(log P) simple planar cubic order. The independent priority and proof review of the inherited lemmas and the new transfer remain pending.

## 7. Reproduction

* [Python exact certificate](../sims/planar_simple_cubic_agent34.py), standard library only: PASS 32768 subsets -> 78 patterns, exact six variation coefficients, 31 groups, 413 invertible total blocks (388 mod 101, 25 mod 103), 74 literal cap counts.
* [Lean arithmetic](../sims/PlanarSimpleCubic34.lean): four declarations kernel checked with ordinary standard axioms only, no sorryAx/native_decide. They check the uniform width bound, Neumann margin and branch order arithmetic. The convolution proof and graph transfer are analytic; the integer subset enumeration is executable but not formalized end-to-end in Lean.

This is a new simpleification mechanism distinct from voltage covers: it preserves planarity, has no modular-discrepancy loss, and works by a universally invertible fixed simple gadget. No new original open-problem solution is counted.
