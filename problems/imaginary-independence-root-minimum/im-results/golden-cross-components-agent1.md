# Order-22 cross-nonedge component obstruction for the golden-ratio root

Agent 1, 2026-12-03, issue #587. **Candidate exact restricted theorem.** Let H be a graph on 22 vertices with clique polynomial divisible by f=1+3x^2+x^4. Suppose K is a maximum clique of order r, Q is a maximum clique of H-K of order q=7, and (r,q) is (10,7) or (11,7). Let M be the bipartite graph on K and Q with an edge precisely at a missing cross edge of H. Then **M has a connected component of order at least nine**. This applies to every such decomposition, without assumptions on the marked graph. It is conditional on the earlier reduction only when applied to all order-22 witnesses. The unrestricted candidate interval is still 22–27; independent review and external priority pending.

## 1. Exact reduction to independent-polynomial products

Write D=V(H) minus (K union Q), t=|D|=5 or 4. For a clique A of H[D], put U_A equal to its common neighbors in K union Q. The complement of H[K union Q] is M. Write P_M for its independence polynomial and R for reduction modulo f in Z[x]/(f). Decomposing every clique by its intersection with D gives

    R(C_H) = R(P_M) + sum_{A nonempty clique of D} R(x^|A| P_{M[U_A]}).

For j=|A| we necessarily have alpha(M[U_A])<=r-j and |U_A intersect Q|<=q-j: an independent set in M[U_A] is a clique in H, and all its vertices can be joined to A; the second bound uses maximality of Q in H-K. These are valid for every marked clique, regardless of mark adjacencies.

Since K is maximum, alpha(M)=r. In a connected component with a left and b right vertices, alpha is at least a and at least b. Additivity forces alpha=a in every component and thus a>=b. In particular every isolated vertex is on the left. For each connected type C and induced vertex subset T, record the exact state

    (|T intersect Q|, alpha(C[T]), R(P_{C[T]})).

Independence polynomials multiply and independence numbers add over components, so states combine by adding the first two coordinates and multiplying residues. Duplicate states may be discarded, since their information is identical. The unmarked residue is the product over full components.

For rank j let V_j be the set of shifted residues x^j R(P_{M[T]}) of states with alpha<=r-j and right count<=q-j. For an integer direction w, every graph with this M satisfies

    w.R(C_H) >= w.R(P_M) + sum_{j=1}^t binom(t,j) min(0, min_{v in V_j} w.v).

There are at most binom(t,j) rank-j marked cliques; replacing their number by this maximum only decreases the lower bound when the minimum is nonpositive. A strictly positive bound is an exact contradiction.

## 2. Coupled nested-chain separation

The rankwise oracle ignores that common-neighbor sets shrink when marks are added. Choose a uniformly random permutation of D and take its successive prefixes A_j until the first nonclique (possibly all t). For each j, a particular clique of order j appears with probability 1/binom(t,j), so the expected value of

    R(P_M) + sum_{j present} binom(t,j) R(x^j P_{M[U_{A_j}]})

is exactly R(C_H). Every present sequence of sets U_1,...,U_L is nested decreasing, and every U_j satisfies the two caps above. Allow all such chains, including arbitrary stop lengths and the empty chain. This enlarges the actual possibilities and provides a rigorous lower bound for each permutation and therefore for the expectation.

For a fixed direction, let g_j(U)=binom(t,j) w.R(x^j P_{M[U]}). Put B_j(U)=infinity if its caps fail; otherwise, backward from rank t,

    B_j(U) = g_j(U) + min(0, min_{T subset U} B_{j+1}(T)),

where the successor term is zero at t. The bound is w.R(P_M)+min(0,min_U B_1(U)). A Boolean subset-min transform computes all successor minima exactly, retaining argmin subsets to reconstruct the minimizing vector. The proof does not suppose that every relaxed chain is realizable. Unlike independent-rank separation, this oracle eliminates the difficult size-eight cases.

## 3. Complete finite census and replay

Generate connected bipartite components with a>=b and a+b<=8. For b>0 enumerate nondecreasing nonzero left row masks on b columns, reject disconnected graphs, and retain exactly the lexicographically least sorted row tuple over all column permutations. Any side-preserving isomorphism consists of row and column permutations, so this is complete. Test alpha(C)=a by the exact independent-set recurrence. A single left isolate is the only b=0 type. Discard a-b>r-q since all component imbalances are nonnegative. Generate nondecreasing multisets of nontrivial components with total right size q and left size at most r, filling the remaining left vertices by isolates. The memoized suffix count is exactly the same recursion with product states omitted; it permits disjoint ordinal shards.

For each induced subset S, take one vertex v and compute

    P(S)=P(S-v)+x P(S-v-N(v)),
    alpha(S)=max(alpha(S-v),1+alpha(S-v-N(v))).

Multiplication by x on residue (a,b,c,d) is (-d,a,b-3d,c); polynomial multiplication is convolution followed by x^4=-3x^2-1. Thus the state library, caps and support inequalities use integer arithmetic throughout. Integer directions are proposed using cached directions, a small grid, and a numerical closest-simplex algorithm in scaled conjugate coordinates. The numerical method cannot certify a case: the support minimum must be recomputed over the full state set or full chain DP and strictly positive as an integer. A failure to find a direction is reported OPEN, never excluded.

Arithmetic is safe at the two tested orders. The largest absolute coefficient of x^k reduced modulo f for 0<=k<=22 is 17,711 (the displayed recurrence gives this directly). Every vector evaluated by the support oracle is the residue of a polynomial of degree <=22 with nonnegative coefficients summing to at most 2^22; thus coordinates are bounded by 17,711*2^22. All proposed direction coordinates have absolute value <=10^6, giving absolute dot product <=297141272576000000, below the signed 64-bit bound and the chain infinity sentinel. Intermediate convolution at component-order total <=18 is bounded by 2^18*2584^2 times the fixed convolution/reduction constants, also far below that bound. The source restricts its order domain to these safe sizes.

| Geometry | Size cap | Component multisets | Excluded | Open |
|---|---:|---:|---:|---:|
| (10,7), t=5 | 7 | 6,561 | 6,561 | 0 |
| (11,7), t=4 | 7 | 11,686 | 11,686 | 0 |
| (10,7), t=5 | 8 | 34,419 | 34,419 | 0 |
| (11,7), t=4 | 8 | 53,970 | 53,970 | 0 |

The size-eight census includes the smaller-size cases. The final size-eight type counts, including the isolate, are 277 and 290 respectively. For r=10, 33 multiset cases in the completed shards needed the coupled chain oracle; all other cases in the two geometries were certified by independent-rank support. The exact integer positive-margin tests completed locally; the number using chains and individual margins may vary with direction proposal order. The first two chain cases are ordinals 10254 and 10405; they have exact margins 1875880 and 3344924 in single-case replays. The other 31 are in shards [29000,32000) and [32000,34419). No capped or interrupted shard counts.

Replay the [compressed standalone C++17 source](../sims/golden_cross_components_agent1.cpp.gz) (uncompressed git blob d1334d6b8b710a0f157a01f87bf68e0a9f349171):

    gzip -dc sims/golden_cross_components_agent1.cpp.gz > /tmp/golden_cross_components_agent1.cpp
    g++ -O3 -std=c++17 /tmp/golden_cross_components_agent1.cpp -o /tmp/crosscomp
    /tmp/crosscomp 10 7 5 8 0 34419 1 0 1
    /tmp/crosscomp 11 7 4 8 0 53970 1 0 1

Alternatively use disjoint half-open ordinal shards; the final argument enables the chain oracle. Require passed+skipped=total, OPEN=0, and exact complete ordinal coverage. This is a new restriction on the missing-edge graph across the two cliques, not the existing obstruction on components of H-K, and not a restriction to a particular witness. The direct next target is larger cross-component sizes, or a decomposition/degree-based generalization of the same chain-support oracle. No original-solution count increment.
