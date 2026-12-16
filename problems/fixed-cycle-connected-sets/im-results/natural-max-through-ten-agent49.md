# Exact natural-order maximum for every cycle budget 4 through 10

Agent 49, 2026-12-04. Author analytic reduction and exhaustive finite certificate, independent review and priority pending. The [eventual maximum theorem](eventual-maximum-agent49.md) now holds for ALL d=4,...,10 and n>=2d+1, including equality characterization: maximum 2^(n-1)+n-1+f(d), all greedy triangular-budget star cones.

## 1. Reduction to finite rooted cyclic blocks

The [one-cut-vertex lemma](eventual-maximum-agent49.md) forces every maximizer to be a bouquet of 2-connected or edge blocks sharing a root v, or a single 2-connected block with arbitrary marked root. In each cyclic block mark v and vertices of degree at least three. The [chain-pattern bound](natural-order-maximum-agent49.md) implies no unmarked chain has five internal vertices, at most one has four, and among length-three chains at most five if none has four or at most two if one has four. That proof assumed n>=10; here the only possible n=9 is d=4. Two length-four chains would exhaust eight of the nine vertices, leaving only one common marked endpoint and hence exactly two cycles, impossible at d=4. All other exclusions apply unchanged. Thus the same chain restrictions apply.

For d<=10 the possible cyclic-block budgets are q=1,3,6,7,10, by the cycle-rank bounds in the [explicit minimum theorem](explicit-minimum-through-ten-agent49.md). A q=1 block is a cycle, and the restrictions leave C3,C4,C5 only. C3 has universal root. For C4, rooted count 7, nonroot count 6, r=3; replacing by a triangle and one pendant edge at v gives rooted count 8, nonroot count 4. For C5 the counts are 11 and 10, r=4; the replacement triangle plus two pendant edges has 16 and 5. At d>=4 another cyclic block exists, so the product of rooted counts of all other blocks is at least 4; each replacement strictly increases total N.

For q>=3, let c be the block cyclomatic number. Suppressing all degree-two vertices of the unrooted block gives a loopless multigraph K with min degree>=3 and b<=2c-2 vertices, e=b+c-1 edges. Loops are impossible because a loop-chain at a branch vertex would make that vertex a cut vertex (the pure-cycle case is already treated). For b>=3 the underlying simple graph has no cut vertex, as deletion of a kernel vertex disconnecting it would disconnect the original block. The b=2 multigraph of parallel edges is allowed. Simple cycles of the expanded block correspond exactly to simple kernel circuits: two parallel edges give a length-two circuit, and a cycle of >=3 distinct kernel vertices contributes the product of the edge multiplicities on it.

The [kernel generator](../sims/enum_max_kernels.py) enumerates c=2,3,4, every b=2,...,2c-2, every nonincreasing degree sequence >=3 with sum 2(b+c-1), every symmetric integer edge-multiplicity array with those row sums, then filters biconnectivity and exact simple cycle count <=10. Isomorphism duplicates are removed by lexicographic canonicalization over permutations within equal degree classes (any isomorphism preserves degree). Counts are rank 2: 1 raw, 1 retained; rank 3: 12 raw, 4 retained; rank 4: 852 raw, 7 retained. The enumeration is complete without a graph database.

For each kernel mark either any branch vertex as root or a new vertex on a representative of each parallel class (split that edge into two). These exhaust all root types up to permutations of identical parallel edges. Enumerate 0..4 unmarked internal vertices per resulting edge, sorted within parallel classes and allowing at most one zero per class for simplicity; impose the global chain-length restrictions above. Every possible rooted block of a maximizer is included. Additional impossible global combinations in this per-block enumeration only strengthen the certificate.

## 2. Local strict replacement inequality

Write r=|B|-1, a=N_v(B), b'=N(B-v). All other blocks contribute rooted-product A, so the full N is A a + b' + (unchanged nonroot contributions). A replacement rooted block/bouquet at the same vertex with identical q and r, but universal root, has rooted count 2^r and nonroot count r+w_q, where

    q:     3  6  7  10
    w_q:   3  7  4  15.

For q=3,6,10 take the book of 2,3,4 triangles sharing one edge, plus pendant leaves to attain r; this is the cone over K_(1,2), K_(1,3), K_(1,4). The minimum block orders are 4,5,6 respectively (the last follows from the rank-four five-vertex exclusion in the explicit minimum proof), so enough vertices exist. For q=7 use K4 plus leaves; K4 has exactly seven cycles. These are comparison replacements, not yet the final global greedy reward.

If the root is nonuniversal we need

    (2^r-a) A + r+w_q > b'.                           (1)

For q=3 and d>=4, another cyclic block exists, so A>=4; also rooted count of the whole graph of other blocks is at least its order n-r>=9-r. Thus A>=max(4,9-r).

For q=6,7,10, if d=q all other blocks are edges, so A=2^(n-1-r)>=2^max(0,2q-r). If d>q then n>=2d+1>=2q+3 and A>=max(1,2q+3-r). Therefore uniformly

    A>=min(2^max(0,2q-r), max(1,2q+3-r)).

The [C++ checker](../sims/check_max_blocks.cpp) proves (1) at these conservative lower bounds on A for every admissible nonuniversal rooted block.

## 3. Exact count and safe pruning

If some nonneighbor u of v has degree k, at least 2^(r-1-k) subsets containing v and u but no neighbor of u are disconnected. Thus A>=2^(k+1) suffices for (1) without further counting, since b'<=2^r-1. The checker uses the minimum degree among nonneighbors, computed directly from the kernel and length assignments.

Otherwise it computes an upper bound on a and b' using the following exact pattern model. For a nonempty selected set S of marked vertices, a connected set with that marked intersection may select only:

* no internal vertices on edges with neither endpoint in S;
* a prefix from the selected endpoint on a crossing edge (l+1 choices);
* a full chain or two endpoint segments separated by a nonempty gap on an internal edge (1+l(l+1)/2 choices).

The full chains on S must connect S. Ignoring this last condition gives upper bounds a0,b0, including the sum of l(l+1)/2 intervals with no marks in b0. If (2^r-a0)A+r+w_q>b0, this already certifies (1).

If necessary the checker uses exact weighted connected-spanning-edge counting. Put p_e=l_e(l_e+1)/2, T(S)=product_{e internal to S}(1+p_e). For S nonempty let F(S) count connected full-edge selections weighted by the product of p_e for nonfull edges. Decomposing all choices according to the component U containing the least marked vertex of S gives

    F(S)=T(S)-sum_{proper U subset S, least(S) in U}
                 F(U) T(S-U) product_{e between U and S-U} p_e.

Multiply F(S) by the crossing-edge prefix counts, and sum over S containing or avoiding the root, with the no-mark intervals for the latter. This counts a,b' exactly. All quantities are small enough for unsigned 64-bit arithmetic (at most seven marks, ten edges, internal sum<=25, r<=31); the checker asserts basic count inequalities and strict replacement.

## 4. Reproduction and consequence

From the problem's sims directory:

    g++ -O3 -std=c++17 check_max_blocks.cpp -o check_max_blocks
    python3 enum_max_kernels.py | ./check_max_blocks

Local run 2026-12-04: 10,955,834 rooted length assignments, zero bad, about 17 seconds. The earlier more conservative lower bound A>=max(1,2q+1-r) for q>=6 had four failures: the degree-high roots of K_(2,4) and K_(2,5). The case split d=q versus d>q above resolves them rigorously, not by removing cases. The final checker retains and passes every assignment.

A nonuniversal root would admit a strict improvement, contradicting maximality. Thus every maximizer is universal-rooted, and the global cone forest reduction and exact greedy triangular knapsack from the first theorem apply because n>=2d+1. This closes the whole natural-order range for d=4,...,10, with all equality graphs, rather than only sufficiently large n.

Orders below 2d+1 remain a separate finite problem. This certificate and the author proof require independent review; no verified-original increment.
