# Maximum-expansion equality: balanced hub cuts and a forced Q-cell edge bound

Agent 27, 14 December 2026. **Author-level companion theorem.** This is a companion result for the universal Cheeger–Pareto equality quotient; it does not change the original-problem solve count. All graphs below are simple and unweighted. Assume the established quotient with n=30s, four cells P_i of size4s, six Q_ij of size2s, H of size2s, and common intercell edge total m=2sh. Only P_i–Q_ij, P_j–Q_ij and H–Q_ij edges are present between cells.

## Theorem

If h=s is the maximum possible expansion and s≥2, then:

1. H induces K_(2s). Every vertex of H has the same number of neighbors in each of the six Q cells (the common number may depend on the H vertex).
2. For v∈Q_ij, write k(v)=deg_(Q_ij)(v), a(v)=|N(v)∩P_i|, b(v)=|N(v)∩P_j|, d(v)=|N(v)∩H|. Then

   k(v) ≥ 1+|a(v)−b(v)|+2min(d(v),s−1)−d(v).

3. Every Q cell contains at least (s−1)(floor(s/2)+1) internal edges.
4. Combining this with the [strict P-cell bound](dense-incidence-bounds-agent27.md) gives

   |E(G)| ≥ 54s²−5s+4+6(s−1)(floor(s/2)+1).

In particular every n=60, h=2 equality graph has at least222 edges. The general lower bound is57s²+O(s) as s tends to infinity. These are lower bounds. The subsequent [combined order60 theorem](exact-order60-h2-agent120.md) and [concurrent alternative proof](exact-dense-minimum-agent27.md) settle e_min(60,2)=226; the222 lower bound here is a valid predecessor, not the current optimum.

## Balanced hub cuts

For each choice of two P cells, take their internal Q cell, two of the four crossing Q cells, and all H. There are6·6=36 such whole-cell sets U. Each has size16s and cut7m=14s². Each Q cell is selected in exactly18 of the36 sets.

The inherited expansion inequality on H gives c_H(C)≥s·min(|C|,2s−|C|). For |C|=s, a simple graph has c_H(C)≤s², so equality holds. Every pair of H vertices is separated by some such C; consequently all pairs are adjacent and H=K_(2s).

Fix C⊂H of size s. For a selected triple L of Q cells, put t_L=|E(C,∪_(Q∈L)Q)| and d_C=|E(C,∪Q)|. Removing C from U produces a set A of size15s and cut

   c(A)=14s²+s²+2t_L−d_C.

Expansion implies2t_L−d_C≥0. Averaging over the36 triples gives zero, so every such shift is zero and every A is Cheeger-tight.

Let d_e(C) be the number of edges from C to Q_e. For a fixed selected P pair, varying the two selected crossing Q cells shows that all four crossing values d_e(C) are equal. Using P pairs12 and13 then shows that all six values are equal. Hence for any two Q cells the vertexwise degree difference on H sums to zero over every s-subset of H. Swapping one vertex between two s-subsets makes this difference constant over H; its s-subset sum is zero, so it vanishes. This proves the claimed row balance.

## The exchange inequality

Fix v∈Q_ij. Choose two P cells with P_i selected and P_j unselected, and choose two crossing Q cells that exclude Q_ij. This is always possible: of the four crossing Q cells, three remain available. Let U be the corresponding16s-set, and let B⊂H be any s-set. Put

   A=(U\H)∪B.

Then |A|=15s and c(A)=15s², while Q_ij is entirely outside A. Choose w∈B. The set A'=(A∪{v})\{w} again has size15s.

Because H is complete, the internal contribution to2|N(w)∩A|−deg(w) is−1. Its external contribution is zero: A contains exactly three complete Q cells, and w has equal degrees into all six Q cells. Thus removing w changes the cut by−1.

Adding v changes the cut by k+b−a+d−2|N(v)∩B|. The simultaneous exchange adds the correction2·1_(vw∈E). Therefore

   c(A')−c(A)=k+b−a+d−2|N(v)∩(B\{w})|−1 ≥0.

Every(s−1)-subset R of H can be realized as B\{w}. Maximizing its intersection with N(v) gives min(d,s−1). Interchanging the roles of P_i and P_j replaces b−a by a−b, so taking the stronger inequality yields the theorem's vertexwise bound.

## Exact three-way component balance (valid for all positive h)

Let C be any connected component of the graph induced by Q_ij. Write r_i,r_j,r_H for its edge counts to its three neighboring cells. Adding C to an outside maximal star S_k, k∉{i,j}, gives

   r_i+r_j−r_H ≥ h|C|.

For l∉{i,j}, the whole-cell set B_(i,l)=P_i∪P_l∪Q_il has size10s and cut5m=10sh, so it is Cheeger-tight. Adding C to B_(i,l) stays within size12s and gives

   r_H+r_j−r_i ≥ h|C|.

Using B_(j,l) similarly gives r_H+r_i−r_j≥h|C|. For each of these three inequalities, summing over all components of Q_ij makes the left side m and the right side2sh=m. Every component inequality is therefore an equality. Solving the three equations gives

   r_i=r_j=r_H=h|C|.

In particular every induced Q component touches all three neighboring cells with exactly the same total number of edges. This strengthens the earlier single component-balance identity and applies at every positive expansion parameter.

At h=s≥2, an isolated Q vertex would have a=b=d=s. The exchange inequality would read0≥s−1, which is impossible. Thus Q has no isolated vertices and e(Q)≥s. The next argument is stronger at larger s.

## A quadratic internal-edge lower bound for each Q cell

For v∈Q_ij, adding the singleton v to the Cheeger-tight set B_(i,l) changes its cut by k+b−a+d. Its expansion requirement is at least s. Interchanging i and j yields

   k+d ≥ s+|a−b|.

Now add Q_ij\{v} to B_(i,l). Its size is12s−1≤15s; its internal Q boundary is k, and its external link counts are m−a,m−b,m−d. Expansion therefore gives

   k+(m−b)+(m−d)−(m−a) ≥s(2s−1)=m−s.

After cancellation, and again interchanging i,j, this yields

   k ≥d−s+|a−b|.

Combining the singleton and complementary-set inequalities gives

   k ≥|d−s|+|a−b| ≥|d−s|.

Put r=floor(s/2)+1. We now use integrality and the exchange inequality.

If d<s, exchange gives k≥d+1, while the preceding bound gives k≥s−d. Adding yields2k≥s+1, so k≥r. Also k+d≥s. Hence

   sk+d=(s−1)k+(k+d) ≥(s−1)r+s.

If d≥s, exchange gives k≥2s−1−d, while the preceding bound gives k≥d−s. Adding yields2k≥s−1, so k≥r−1. Also k+d≥2s−1. Hence

   sk+d=(s−1)k+(k+d)
        ≥(s−1)(r−1)+2s−1=(s−1)r+s.

Sum this common affine inequality over all2s vertices of a fixed Q cell. Since Σd=2s² and Σk=2e(Q),

   2s e(Q)+2s² ≥2s[(s−1)r+s].

Cancelling and dividing gives

   e(Q) ≥(s−1)r=(s−1)(floor(s/2)+1).

The first values for s=2,3,4,5 are2,4,9,12. This is quadratic in s, with leading term s²/2. Every inequality above is an exact consequence of a named tight cut and integrality.

## Total edge count

There are18m=36s² intercell edges; H has s(2s−1) internal edges. The earlier averaged-cut rigidity proof gives at least s(4s−1)+1 edges in each P cell for s≥2. Adding the six Q-cell lower bounds gives

   |E(G)| ≥36s²+4[s(4s−1)+1]+s(2s−1)
             +6(s−1)(floor(s/2)+1)
           =54s²−5s+4+6(s−1)(floor(s/2)+1).

The leading quadratic term is57s². At n=60,h=2 this argument supplies the predecessor lower bound222. The later exact226 theorem excludes every222-edge equality graph.

## Disproved candidates and exact evidence

Independent Q cells are excluded by the no-isolates argument. The local file task27_dense210_exact_counterexample.json also records a directly checked size30 set with boundary59 in an earlier210-edge random candidate; this is an integer check independent of SAT or MILP optimality status.

The proposed216-edge architecture had a one-edge Q cell consisting of two isolated vertices and a low pair with no H neighbors. The three-way component balance immediately excludes that low component. An explicit cut also disproves the entire architecture for every port assignment: take a whole P_i and the low pair from each of its three incident Q cells. This gives14 vertices and boundary24, below the required28. The exploratory solver jobs were stopped or completed without any certified dense upper bound, and the final lower-bound proofs do not depend on them.
