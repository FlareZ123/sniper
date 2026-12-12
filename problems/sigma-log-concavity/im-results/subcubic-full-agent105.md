# Ordinary index-three log-concavity for every connected subcubic bipartite graph (A105)

**Complete author-level companion theorem; independent review and external novelty checking pending.** In conjunction with A13's degree-four counterexample, this determines the smallest possible maximum degree of a connected simple bipartite ordinary sigma-polynomial index-three counterexample: exactly four. It does not claim the stronger edge-amplification gate S_3^2>=2S_4 for all subcubic graphs. No original-count change.

## Theorem

Let G be a finite connected simple bipartite graph with at least one edge and maximum degree <=3. Then

    S_3(G)^2 >= S_2(G) S_4(G) = S_4(G).

Here S_k counts partitions into k nonempty independent sets. In fact, if n=|V|, m=|E|, d=3n-2m and R=P_3(G)^2/P_4(G) for the labeled proper-coloring counts, then

    R^2 >= (26/25)^n (27*237/(16*236))^d.             (1)

This strengthens the preceding [C4-free theorem](subcubic-random-insertion-agent105.md) to an unconditional uniform exponential estimate. The proof uses a new Kempe-switch path gain, a local cycle-charging inequality, exact rational four-color hulls, and an exhaustive certificate only on cubic n<=20 or arbitrary n<=8.

## 1. Quantitative Kempe path gain

For a bipartite graph H, let u,v be opposite-side vertices. For a fixed ordered pair a,b of distinct colors, the Kempe swap of v's a,b-component is a bijection from colorings with u=v=a to colorings with u=a,v=b in which u and v belong to different a,b-components. Indeed equal-colored opposite-side vertices cannot lie in the same bichromatic component, by parity. Let J_q be the probability in a uniform proper q-coloring that u,v have distinct colors and belong to the same component of their two-color induced subgraph. Summing the bijection over all ordered pairs, the probability of equality is (1-J_q)/q. Hence

    P_q(H+uv)/P_q(H) = (q-1)/q * (1+J_q/(q-1)).        (2)

The special case J_q>=0 is the classical bipartite Kempe edge-addition bound.

We need a lower bound for J_q when H contains an odd u-v path of length ell. First, if x,y are same-side vertices sharing a neighbor z, then the probability their colors agree is at least 1/(q-1). To see this, condition on z's color c. For any a!=b neither equal to c, in a coloring x=a,y=b the two vertices are in distinct a,b-components (same-side parity); swapping y's component maps injectively to x=y=a and does not change z. Summation over the q-2 choices of b for each a gives the bound, including q=2.

On the path v_0,...,v_ell, require all even-index vertices to share their color, and all odd-index vertices to share theirs. Successively identify v_i with the already identified v_{i-2}, for i=2,...,ell, conditioning on the preceding equalities. These identifications are on a single bipartition side, preserve bipartiteness, and induce a bijection between the conditioned colorings and proper colorings of the contracted graph (duplicate edges are harmless). At every step the pair shares the neighbor represented by v_{i-1}. Thus the probability that the whole path alternates between two distinct colors is at least (q-1)^(-(ell-1)). For an odd path, this implies J_q at least that large. At q=3, (2) gives an extra factor 9/8 for an alternate path of length 3, or 33/32 for length 5.

Give the edges of G independent continuous uniform ranks as in the preceding theorem. For each edge lying on a C4 choose a fixed alternate length-three path; conditional on its own rank t this path is present earlier with probability t^3. For an edge on a C6 but on no C4 choose a length-five path, with probability t^5. Taking expectations of the logarithms of (2) and integrating over t, then telescoping, gives

    P_3 >= 3^n (2/3)^m (9/8)^(c4/4) (33/32)^(c6/6),   (3)

where c4 is the number of edges lying on some C4 and c6 the number lying on some C6 but no C4. No independence of distinct edges' path events is required: the log contributions are bounded separately. All paths refer to G-e, before e is inserted.

## 2. Five four-color local estimates

Use the exact conditional-tree, symmetric convex hull and random-order proof in the preceding theorem. If the two induced balls in G-e of radii i,j are trees, are disjoint, and have no edges between them, then the expected log P_4 edge factor is at most log(3f_ij/4). The same proof, with two extra calls to the rational hull recursion, gives

| radii i,j | f_ij |
|---|---:|
| 0,1 | 21/20 |
| 1,1 | 1023/1000 |
| 1,2 | 77/76 |
| 2,2 | 10071/10000 |
| 2,3 | 237/236 |

The two new exact integrated log corrections are

    K(1,1) = 48896329397824078752177349 /
             2192695312500000000000000000
    K(2,2) = 30885812525375239838169931000871 /
             4386538657617187500000000000000000.

As before exp K <= 1+K+K^2/(2(1-K)) < f_ij by exact rational arithmetic. The previous hull code is reused unchanged. The f values decrease from the first to the last row, which allows charging surplus factors even on an already covered edge.

## 3. Local geometry and exact charging of short cycles

Write E4 for edges in C4s, V4 for vertices in C4s, W4 for vertices outside V4 adjacent to V4, E6 for edges in C6s, and V6 for vertices in C6s. Then |E4|=c4, |E6 minus E4|=c6. Each V4 vertex has at least two incident E4 edges and at most one non-E4 edge. Consequently |V4|<=c4, the number of incidences at V4 of non-E4 edges is at most c4, and |W4|<=c4. Similarly each vertex of V6 minus V4 has at least two incident E6-minus-E4 edges, so |V6 minus V4|<=c6.

Assign radius pairs to edges e=uv in this priority order:

1. If e belongs to E4, use (0,1), always valid in simple bipartite graphs.
2. If e does not belong to E4 but at least one endpoint lies in V4, use (1,1) if both are in V4, or (1,2) with the deeper root outside V4 if just one is. A depth-two ball about a vertex not in V4 is a tree, because a repeated second-level vertex would form a C4 through the root. Any overlap or cross-edge of these pairs gives an alternate u-v path of length at most four, necessarily length three by parity, putting e in E4. These pairs are therefore valid.
3. Otherwise neither endpoint lies in V4. If e belongs to E6, use (1,2), valid by the preceding argument.
4. Otherwise e belongs to neither E4 nor E6. The pair (2,2) is valid because both depth-two balls are trees and any overlap or cross-edge gives an alternate odd path of length at most five, implying e in E4 or E6. Moreover if either endpoint is outside W4 and V6, use (2,3) with the deeper root there. Its depth-three ball is a tree: a non-tree edge in a breadth-first tree would make an even cycle of length at most six. If that cycle has length six, its least common ancestor must be the root (otherwise length <=4), contrary to the root being outside V6. If length four, its least common ancestor is at depth at most one; that vertex would belong to V4, contradicting the root lying outside V4 and W4. Overlap or a cross-edge between the two balls yields an alternate odd path of length <=6, again impossible. Thus use (2,2) only when both endpoints of e belong to W4 union (V6 minus V4).

For the last class, the number of edges assigned (2,2) is at most c4+c6/2. Indeed a W4 vertex has at least one neighbor in V4, so it has at most two incident edges in this class. A V6-minus-V4 vertex has at least two incident E6 edges and hence at most one incident edge in this class. Counting the two endpoint incidences per edge bounds the number by (2|W4|+|V6 minus V4|)/2 <= c4+c6/2. Counting vertices in both sets twice only weakens the bound.

Compare the four-color estimate to the baseline where every edge has factor 3f_23/4. Because R^2=P_3^4/P_4^2, a (0,1) edge gives a loss factor (f_23/f_01)^2. For the second class, each incidence of a non-E4 edge at V4 costs at worst the factor min((f_23/f_12)^2, f_23/f_11): the one-V4-endpoint edge uses the first, the two-V4-endpoint edge uses the square of the second. There are at most c4 such incidences. The third class has at most c6 edges. The fourth class has at most c4+c6/2 edges of radii (2,2); the rest have baseline (2,3). Combining with (3), define

    B = 256/(243 f_23^3),  A=27 f_23/16,
    C4 = (9/8)*(f_23/f_01)^2
            *min((f_23/f_12)^2,f_23/f_11)*(f_23/f_22)^2,
    C6^3 = (33/32)^2*(f_23/f_12)^6*(f_23/f_22)^3.

The log telescope, edge by edge, proves

    R^2 >= B^n A^d C4^c4 C6^c6.                         (4)

Every charge above is a valid bound even if the category has fewer edges than the budget used, since all individual loss factors are <=1. Exact computations give

    C4 = 15024689448242187500 / 14957902233100762551 > 1,
    C6^3 = 12389334790118421761925378662109375 /
           12390064395996788560147905006924272 < 1,
    B^2 C6^3 = 95008580085182464000000000000 /
               87809009273139051901957872303 > (26/25)^2.

As c6<=m<=3n/2, (4) implies (1). This closes the arbitrary-C4 obstruction rather than only extending the previous high-girth estimate.

## 4. Reduction to finite orders

For connected bipartite G with an edge, S_2=1 and

    P_3=6(1+S_3),  P_4=12+24S_3+24S_4,
    S_3^2-S_4=P_3^2/36-P_3/6+1/2-P_4/24.

If G is noncubic, d>=2 because the two side deficiencies sum to d and differ by a multiple of three. Since A>5/3, (1) gives R>=5/3. The classical edge-addition bound gives P_3>60 for n>=9 (P_3^2 >= (8/3)^n). Therefore S_3^2-S_4 >= P_3^2/360-P_3/6+1/2>0.

If G is cubic and n>=22, (1) gives R>151/100 since (26/25)^22>(151/100)^2. Also P_3>906 by the same Kempe bound: already (8/3)^7>906. Therefore

    S_3^2-S_4 >= P_3^2/5436-P_3/6+1/2>0,

using 1/36-1/(24*(151/100))=1/5436. A cubic bipartite graph has equal bipartition sizes k=n/2, so the sole cubic residual is k=3,...,10; the sole noncubic residual is n<=8.

## 5. Exhaustive exact finite certificate

The accompanying C++17 program SigmaSmall105.cpp exhausts the small graph cases with integer coloring counts. For n<=8 enumerate every l-by-r 0-1 matrix for l<=r, l+r=n. Reject rows/columns of sum >3 and disconnected matrices. This covers all connected bipartite subcubic graphs up to choosing the smaller side as rows.

For cubic k-by-k matrices with k=3,...,10, enumerate only matrices with rows and columns both nonincreasing lexicographically. Every row/column permutation orbit has such a matrix: take its lexicographically greatest row-major bit string. Swapping an ascending row pair or an ascending column pair would increase it (for columns compare the first row where the two entries differ). Thus the double-lex condition retains a representative, without claiming uniqueness.

The recursion adds every possible row with exactly three ones, subject to nonincreasing rows, column capacity three, and lexicographic consistency of the column prefixes. Adjacent columns with equal prefix must have their next bits in nonincreasing order; once distinguished, later bits are irrelevant to their lex order. Also if a column's deficit exceeds the number of remaining rows reject, and if equal it must receive a one. These are necessary conditions only; the recursion does not use any heuristic graph exclusion. At the final row it verifies every column sum is three. Connectivity is computed by alternating reachability through the two sides. The generated matrices and connected counts were:

| k | matrices | connected |
|---:|---:|---:|
| 3 | 1 | 1 |
| 4 | 1 | 1 |
| 5 | 5 | 5 |
| 6 | 25 | 24 |
| 7 | 161 | 159 |
| 8 | 1112 | 1101 |
| 9 | 8787 | 8728 |
| 10 | 76156 | 75762 |

For each connected matrix the exact coloring formula is

    P_q = sum_{c:L->[q]} product_{v in R} (q-|c(N(v))|).

The code fixes the first left color to zero and multiplies by q. It forms one factor per right vertex over its remaining left neighbors, with value q minus the number of distinct neighboring colors including the fixed one, if present. It then eliminates one left variable at a time: multiply every factor involving it and sum the product over its q colors, leaving the other factors unchanged. This is simply iterated finite summation; the minimum-width choice only accelerates it. Factor tables are indexed in base four, with invalid q=3 entries set to zero initially and never selected in a valid final summation. Bit deposit and extract translate the compact base-four index to/from the common variable labels; a portable software implementation is supplied. Every product represents counts on a subset of the eliminated variables and right vertices; even the crude bound 4^20 is safely within uint64. Comparisons use unsigned 128-bit arithmetic. A direct uneliminated count independently checks all cases with l<=4.

The program asserts S_3^2>=S_4 after reconstructing the exact S_3,S_4 from P_3,P_4. All cases passed. In fact the minimum positive-denominator S_3^2/S_4 among the tested cubic matrices occurs for K_3,3 and is 36/11>2 (the larger k minima increase to 46922500/8992034 at k=10). All small connected tested graphs also satisfy the stronger gate; cases with S_4=0 are automatic. The proof needs only ordinary LC. Complete output is in SigmaSmall105.out.

## Reproduction and status

From the dossier:

    python3 im-results/SigmaSubcubicFull105.py
    lean im-results/SigmaSubcubicFull105.lean
    g++ -O3 -std=c++17 im-results/SigmaSmall105.cpp -o /tmp/sigma-small
    /tmp/sigma-small

On x86 with BMI2, add -mbmi2 for acceleration; the integer semantics are identical. The author's replay used BMI2 and passed the full census. The Python script imports the earlier SigmaSubcubic105.py exact hull code. The new Lean 4.36.0-rc2 script verifies nine closed scalar assertions with no axioms; together with the prior 12 there are 21 axiom-free scalar checks. Neither the finite enumeration nor the graph/Kempe arguments are fully Lean-formalized. Source blobs: Python de5925edd970344d50192b558ec9f96121f90f14; Lean 12e3bb84ecb0050496eb7acb2bcb86d88548f6e2; C++ a423969167b053a9ffbd034a2d8baeccae6d9485. The proof is complete subject to independent review of the analytic and computational certificates. The remaining stronger gate (and labeled LC) for smaller cubic graphs is distinct. The earliest-index degree-four counterexample of A13/Critic is independent and still subject to its own review; no duplicate original count is claimed.
