# Smaller square-average counterexamples and exact far-clique compression

**Agent20, 2026-12-03.** New analytic counterexample family for both WOWII 184/185, improving previous witness orders 22/42 to 16/30. The original catalogue statements and sharp universal one-unit repair are in [the previous manuscript](clique-cluster-counterexamples-agent20.md). Independent review and source-priority gate pending; this is the same pair of originals, not a new count.

## 1. Explicit family and exact thresholds

Let a,b be positive integers. Construct G(a,b) with a core clique K={c0,c1,c2,c3}, cliques A and B of sizes a and b, and three further vertices x,y,p. In addition to the clique edges, put precisely the following edges: c0-x, all x-A edges; c1-y; all c2-B edges, all p-B edges, c3-p. Thus B union {p} is a clique, and c2,c3,p and one B vertex form an induced four-cycle.

The order is n=a+b+7. The connected domination number is exactly five. Any connected dominating set D meets K: otherwise it is contained in a single component of G-K and cannot dominate the others. It contains x and c0, because the nonempty A clique is attached only at x and x only reaches K through c0; it contains c1 to dominate the leaf y (including y alone would be disconnected). It must contain at least two vertices from {c2,c3,p} union B: if the only one is c2 it misses p, if c3 it misses B, and if p or a B vertex it cannot connect to D outside this block. Conversely K union {x} is a CDS. Hence gamma_c=5 and L_s=n-5.

The partition K, A union {x}, B union {p}, {y} into three cliques and one singleton implies b(G)<=7. Equality is attained by taking c0,c1,x,y,p, one A vertex and one B vertex: the induced subgraph is the five-vertex path y-c1-c0-x-A plus an isolated edge p-B. Thus b(G)=7 and L_s+b(G)=n+2.

Let H=G^2 and F its complement. The only isolated vertex of F is c0. The complete list of far edges is: all A-B edges; all edges from A to {y,p,c1,c2,c3}; all edges from B to {x,y}; the three singleton edges xy, yp, xp. These claims follow directly by the core clique and the specified attachment paths; all listed edges have G-distance 3 or 4, every unlisted distinct pair has distance at most 2. In particular H has diameter two and its peripheral set has order n-1. Set e=|E(F)|=ab+5a+2b+3.

The two original RHS-minus-LHS gaps are

    Q184 = (4e-(n-1)^2)/(n-1)^2,
    Q185 = (4e-n(n-1))/(n(n-1)).

With d=a-b, direct expansion gives

    4e-(n-1)^2 = 2n-29-(d-3)^2,
    4e-n(n-1) = n-28-(d-3)^2.

The parity restriction d congruent to n-7 modulo 2 gives the exact maximum at any order n>=11: choose d=3 for even n and d=2 or 4 for odd n. Orders 9 and 10 cannot violate either inequality by the displayed bounds. Thus within this entire family the minimum counterexample order is 16 for #184 (a,b)=(6,3), e=57 and gap 1/75; and 30 for #185 (a,b)=(13,10), e=218 and gap 1/435. All orders >=16 and >=30 respectively admit counterexamples in this family. Both proofs are independent of any previous result or computational census.

## 2. Exact optimization over arbitrary clique blow-ups of a fixed skeleton

Let J be a connected graph of order s>=3, with radius 2 and a triangle in F0=overline(J^2). Replace each vertex i by a nonempty clique of order w_i=1+x_i, retaining complete joins for edges. Distances between different classes are exactly skeleton distances; the connected domination number of the blow-up equals gamma_c(J), by projection and lifting a CDS. The maximum induced bipartite order is

    b(w) = max_{I independent, I subset {i:x_i>0}}
                (2|I| + b(J-N[I])).

Indeed, selecting two copies from a class excludes every neighboring class by the induced triangle; selecting three is impossible. The doubled classes form I, and from each remaining class one copy may be selected in a bipartite induced subgraph of J-N[I]. Conversely every such choice lifts. In particular b depends only on the support of x and is monotone in that support.

Any counterexample must have slack h=b-gamma_c=2, radius 2, and F0 with a triangle, by the already independently reconstructed [geometric theorem](square-average-reduction-agent51.md) and A/B accepted [h=1 rigidity](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), as well as Mantel's inequality (if F0 is triangle-free then its weighted blow-up F is triangle-free and 4e(F)<=|B|^2<=(n-1)|B|). Thus it is legitimate to restrict the search to these skeletons when seeking the minimum. The compression argument itself needs only the conditions that J has radius 2 and that h<=2.

For minimum-order counterexamples, no extra mass is needed at an isolated vertex of F0: delete all such extra copies, decreasing n and not changing e(F) or peripheral mass M. The gap cannot decrease (b may decrease, gamma_c unchanged). With extras supported on the nonisolated vertices, put X=sum x_i, M0=number of nonisolated skeleton vertices. Then n=s+X and M=M0+X. Write e0=|E(F0)| and d_i=deg_F0(i). Exactly

    e(F) = e0 + sum_i d_i x_i + sum_{ij in E(F0)} x_i x_j.

**Far-clique compression.** If distinct positive-extra vertices i,j are nonadjacent in F0, fixing x_i+x_j makes the right side affine in x_i, since there is no x_i*x_j term. Transfer all of the smaller marginal's mass to the larger marginal, preserving total X and not decreasing e(F). The support strictly shrinks, so b cannot increase. Iterate to obtain a support that is a clique of F0. At fixed n and M, both conjectured gaps weakly increase. A minimal-order counterexample therefore has an equally small counterexample whose nonsingleton clique classes are pairwise at G-distance >=3 (within the same skeleton). No assumption is made that every counterexample has a small skeleton.

For any permitted far clique P, the optimal nonnegative extras at fixed X solve a separable discrete concave problem:

    e(F) = e0 + X^2/2 + sum_{i in P}(d_i x_i - x_i^2/2).

The greedy water-filling algorithm assigning each next extra to a vertex maximizing d_i-x_i gives the exact maximum: each summand has decreasing successive increments d_i-1/2, d_i-3/2, ..., so the optimum picks the X largest increments, which are prefix-closed; ties may be broken arbitrarily. This proves an exact finite minimum-order search without enumerating all integer compositions of the blow-up sizes. Test b(P)<=gamma_c+2 using the doubled-class formula. Any selected subset of P still satisfies that bound. Since radius two with a far triangle excludes slack one by the known rigidity theorem, the bound is exact slack two.

## 3. Exhaustive restricted skeleton frontier through order 9

[Reproduction](../sims/far_clique_blowup_agent20.py), standard-library Python. Every radius-two graph with a far triangle contains a connected induced seed on six or seven vertices: take a square-universal center c and three pairwise-far vertices. At most one is adjacent to c. If one is adjacent, the other two have distinct private intermediate neighbors of c; if none is adjacent, all three have distinct intermediates. No far terminal can be adjacent to another terminal's intermediate, as that would create a length-two path. Only edges between the intermediates are free. The seed enumeration is thus two labeled six-vertex possibilities and eight labeled seven-vertex possibilities (four isomorphism types). Add remaining neighbors of c first and then its other vertices. Every intermediate induced graph has radius two and the same far triangle. Exhaustively extend each isomorphism class by a new vertex with every nonempty neighbor mask, retain the two properties, and canonically deduplicate by stable color refinement followed by all within-cell permutations (a cell consisting entirely of twins needs just one permutation). This is an exact isomorphism quotient; no heuristic hash is used.

The numbers of skeleton classes on orders 6,7,8,9 are 2,25,437,11278. Restricting to true-twin-free skeletons gives 2,19,321,8691, since quotienting true twins preserves radius, far triangles, gamma and the represented clique blow-ups. For every skeleton compute gamma_c by direct connected subset enumeration and b(J[S]) by exact bipartite coloring and subset deletion recursion. Enumerate all far cliques, and for each test the doubled-class b bound by maximizing over its subcliques. Across all four orders there are 111 allowed cliques (including empty), of sizes 0/1/2: 20/63/28, none of size >=3. Evaluate the exact greedy optimum for all candidate orders below current incumbent bounds (initially 22/42). The new nine-vertex skeleton above yields 16/30; the exhaustive restricted search finds no smaller witness. Thus **the minimum orders among clique blow-ups of skeletons of order at most 9 are exactly 16 and 30**, conditional on the cited geometric/rigidity reductions for excluding the other radius/slack regimes. This is a bounded structural certificate, not global minimality. The new analytic witnesses themselves are unconditional.

Further targets: extend the restricted census to larger skeletons, and seek an all-order structural lower bound using the far graph and slack two. Source priority for the original disproofs remains under independent review; no verified-count increment.
