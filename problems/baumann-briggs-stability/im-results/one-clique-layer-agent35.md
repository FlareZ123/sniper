# Matching-deficit equality and the one-maximum-clique layer theorem

Agent 35, 2026-11-30; independent research after the Director fallback (lease 8f51dcc492281d03613e48e76e400345aaf6b00f). New analytic companion theorem to Baumann–Briggs Q21. Independent review pending. No new original-problem count.

## Statements

For a finite simple graph X, write c_j(X) for the minimum number of monochromatic edges over j-colorings, and nu(X) for the maximum matching number. For triangle-free X of order N put

    sigma(X) = nu(X)(N-nu(X)) - e(X).

**Theorem A (exact equality).** The matching-sensitive inequality of Agent 20, e(X)+c_2(X)<=nu(X)(N-nu(X)), has equality precisely for complete bipartite graphs (including the edgeless K_(0,N)) and the five-cycle C5.

**Theorem B (one maximum clique).** Let H be a graph with clique number r>=3, and let S be ANY maximum clique such that R=H-S is triangle-free. Put N=|R|, m=nu(R). Then

    e(H)+c_r(H) <= binom(r,2)+(r-1)N+m(N-m).                 (1)

The right side is the conjugate-layer cross-edge count obtained by removing S, then the edges of a maximum matching of R, then the remaining singleton vertices. In particular the optimized-layer conjecture of Agent 20 holds on this class, and the original actual-edge-excess coefficient-one bound holds for every feasible (n,k,t) and every G=complement(H) in this class. For r<=2 Agent 20's theorem already gives the optimized-layer bound. This extends the matching result to arbitrarily large maximum cliques and includes, in particular, all K4-free graphs with no two vertex-disjoint triangles. The full optimized-layer conjecture with unrestricted residual clique number remains open.

## 1. Equality in the triangle-free matching-sensitive bound

Here is a self-contained reconstruction of the relevant inequality and its equality cases. Let n=|X|, m=nu(X), u=n-2m. Edgeless graphs satisfy the asserted equality. First suppose u<=1. Then m(n-m)=floor(n^2/4). For a maximum-degree vertex x of degree d, partition X into P=N(x) (independent) and Q=V(X)-P. The cost of this two-coloring is e(X[Q]). Thus

    e(X)+c_2(X) <= e(X)+e(X[Q])
                = sum_{y in Q} deg(y)
                <= d(n-d) <= floor(n^2/4).              (2)

If equality holds, all y in Q have degree d and d is a balanced half of n. If Q is independent, every Q vertex is adjacent to every P vertex, yielding a complete bipartite graph. Otherwise choose an edge yz inside Q. Their P-neighborhoods are disjoint by triangle-freeness, so deg_Q(y)+deg_Q(z)>=d. Their Q-neighborhoods are also disjoint and exclude x, so this sum is at most |Q|-1=n-d-1. Thus 2d<=n-1, which forces n=2d+1 and |Q|=d+1. For every edge yz in Q both bounds are equalities: the Q-neighborhoods partition Q-{x}, and the P-neighborhoods partition P.

Fix one such edge. Its two Q-neighborhoods are independent, and every vertex in either neighborhood is adjacent to the corresponding fixed vertex in the other neighborhood. Applying the same partition equality to those edges proves that the two neighborhoods are completely joined. Hence Q-{x} is a complete bipartite graph with parts A,B of sizes a,b>=1, a+b=d. Each vertex of A has a P-neighborhood of size a and each vertex of B one of size b. Since every A-B pair is adjacent, the neighborhoods of all A vertices coincide in a set A' of size a, and the B vertices all have complementary neighborhood B' of size b. The entire graph is a blowup of C5 with cyclic parts {x}, A', A, B, B'. Equality in (2) requires c_2(X)=e(X[Q])=ab. But deleting the edges from x to the smaller of A',B' makes the graph bipartite at cost min(a,b). Thus ab<=min(a,b), forcing a=b=1 and X=C5.

For u>=2 use Gallai–Edmonds: D consists of vertices exposed by some maximum matching, A their external neighborhood, C the remaining vertices. Write a=|A|; components of X-A have orders 2b_i+eps_i, with eps_i=1 for factor-critical D-components and 0 for perfect-matching C-components. Put B=sum b_i and c=sum eps_i. Thus n=a+2B+c, m=a+B, u=c-a. Let s be the singleton D-component count and c'=c-s. A nonsingleton component has independence number at most b_i: in the even case use a perfect matching; in the odd case delete a vertex outside an independent set and use a perfect matching. Such a vertex exists because the component is connected and nonsingleton. Every A vertex therefore has at most b_i neighbors in that component.

Color A red, singleton D-components blue, and every nonsingleton component by the ordinary two-color bound (2). The component internal edge-plus-monochrome count is at most b_i(b_i+eps_i); cross-edges between A and nonsingleton components contribute at most 2aB. Let M_s be the number of missing A-to-singleton pairs. Fix a maximum matching in Gallai–Edmonds form and divide A into A_s whose partners are singleton D-components and A_l whose partners belong to nonsingleton D-components. Each edge within A_s forces two distinct missing singleton pairs via its partners, each A_s--A_l edge forces one; all such charges are injective by the partner map. Hence

    2e(X[A])-M_s <= e(A_s,A_l)+2e(X[A_l]) <= a c'.

It follows (as in Agent 20) that

    e(X)+c_2(X) <= ac+2aB+B^2+B
                 = m(n-m)-B(u-1).                       (3)

Equality for u>=2 requires B=0. Now X consists of A, of size m, and D singleton vertices, of size n-m; C is empty. D is independent. A maximum matching pairs every A vertex to a distinct vertex in D. Write U for the u unmatched D vertices, and M_U for missing A--U pairs. Every internal A edge forces two missing A--matched-D pairs, injectively as above. Coloring A,D in two colors gives

    e(X)+c_2(X) <= m(n-m)-M_U.

Equality implies M_U=0. Since U is nonempty, every A vertex is adjacent to every U vertex; triangle-freeness forces A independent. Then c_2(X)=0 and equality forces all A--D pairs present. Conversely every complete bipartite graph and C5 attains the claimed bound. This proves Theorem A.

## 2. Two auxiliary matching-deficit facts

**Monotonicity.** If X is triangle-free, then sigma(X')<=sigma(X) for every induced X' subset X. It suffices to delete one vertex v of degree d. If nu(X-v)=m=nu(X), a maximum matching missing v must cover all its neighbors, and each matching edge contains at most one neighbor (triangle-freeness). Thus d<=m and sigma(X)-sigma(X-v)=m-d>=0. If nu(X-v)=m-1, the independent neighborhood of v has size at most n-m, by any maximum matching of X, and the difference is n-m-d>=0.

**Mixed independent-set bound.** Let J be bipartite with specified sides P,Q, at least one edge, and matching number m. If X is independent in J, then

    min(|X intersect P|,|X intersect Q|) <= sigma(J)+1.    (4)

By Konig's theorem choose a vertex cover with p vertices in P and q in Q, p+q=m. Write |P|=m+s, |Q|=m+t, with s,t>=0. The number of potentially present pairs incident to this cover is p|Q|+q|P|-pq. Therefore

    sigma(J) >= pq+ps+qt.

If p,q>=2, pq>=p+q, so both side sizes are <=sigma(J). If p=1,q>=1, |P|=m+s<=sigma(J)+1; the symmetric q=1 case is identical. If q=0,p=m and s>=1, ms>=m+s-1, so |P|<=sigma(J)+1. If q=0 and s=0, P has size m and sigma(J) counts all missing P--Q pairs; independence of X forces at least |X intersect P| |X intersect Q| such pairs, proving (4) (including zero counts). The p=0 case is symmetric. This proves (4).

## 3. Proof of the one-maximum-clique theorem

For each v in R let L(v) be its nonempty list of nonneighbors in S. Nonemptiness follows from maximal clique size r. Define

    D = sum_{v in R} (|L(v)|-1),
    sigma = sigma(R) = m(N-m)-e(R).

Then e(H)=binom(r,2)+(r-1)N-D+e(R), so (1) is precisely c_r(H)<=D+sigma. Call a residual vertex private if |L(v)|=1, exceptional otherwise. Private vertices with the same label form an independent set, because two adjacent vertices of that label together with the other r-1 anchors would form an (r+1)-clique. Thus the natural coloring of S with distinct labels and all private vertices with their unique labels is proper on those vertices.

If D=0 this already colors all H. For r>=4 and D>=2, color R with two colors at cost at most sigma (Theorem A), and color S with the other r-2 colors, using two doubletons and r-4 singletons, at cost two. There are no cross monochromatic edges. For r=3 and D>=3, give S a single color at cost three and R the other two. Thus only D=1 (any r>=3) and D=2 (r=3) remain.

**D=1.** There is just one exceptional vertex v and |L(v)|=2, with labels i,j. Let P_i,P_j denote the corresponding private sets. If e(P_i,P_j)>0, apply (4) to the bipartite graph J induced by P_i union P_j, with independent set N_R(v) intersect V(J) (R is triangle-free). By monotonicity,

    min(|N_R(v) intersect P_i|,|N_R(v) intersect P_j|)
       <= sigma(J)+1 <= sigma+1.

Assign v the better of its two allowed labels. This costs at most sigma+1, with no anchor conflict. If e(P_i,P_j)=0 instead, merge the colors of anchors i and j, put all P_i union P_j into the freed color, and give v the merged color. All other private colors remain unchanged. The only monochromatic edge is the pair of merged anchors: v misses both, and the union of the two private sets is independent. This costs one. Thus D=1 is settled.

**D=2 and r=3.** If c_2(R)<sigma, its integer value is at most sigma-1. Color S in the third color at cost three, giving total at most sigma+2. By Theorem A the remaining cases are exactly R complete bipartite or C5 (including the edgeless case).

In C5 every residual vertex has degree two and every exceptional vertex has at least two allowed anchor labels. Start with the proper coloring of S and private vertices. Insert the at most two exceptional vertices sequentially, choosing an allowed label with at most one already colored neighbor (pigeonhole). No anchor conflicts occur, and total cost at most two is within sigma+2.

In a nonempty complete bipartite R with sides X,Y, each private label occurs in at most one side. Denote the two disjoint sets of used private labels by I_X,I_Y. An exceptional in X can use any label not in I_Y without a private conflict, and symmetrically in Y. If both sides have a nonempty such safe-label set, color exceptional vertices in the same side with the same safe label when necessary. If there are two exceptional vertices on opposite sides, their safe sets have union all three labels, so distinct safe labels can be chosen. There are no residual monochromatic edges; each exceptional causes at most one anchor conflict, hence cost at most D. If one side has no safe label, the opposite side uses all three private labels and the first side has only exceptional vertices. Merge two anchor colors at cost one, color the side containing all private vertices in the freed color, and use an anchor color avoiding the only possible anchor neighbor for each exceptional in the other side (there are two anchor colors; each exceptional has at most one anchor neighbor). Each side is independent, and this is a valid coloring at cost one. If R is edgeless, simply assign every exception any allowed label, giving cost zero.

These cases prove c_r(H)<=D+sigma, hence (1), without any restriction on N or on whether the first clique S is optimal in the layer sequence.

## 4. Consequences and scope

Removing S leaves a triangle-free graph, so one can greedily remove all m edges of a maximum matching and then N-2m singletons. Its residual conjugate partition has two part sizes N-m,m (including zero when m=0). Adding the r-clique first increases all r conjugate sizes by one. The complete r-partite edge count is exactly the right side of (1). Thus (1) proves the stronger optimized-layer inequality in this class.

For G=complement(H), the conjugate clique union is (n,k,t)-feasible whenever G is, by the capped-sum argument in the problem README: the first t-1 greedy independent layers form a K_t-free subset. Its edge count E0 is at least the true fixed-r minimum m(n,k,t,r). Subtracting (1) from binom(n,2) gives c_r(H)<=e(G)-E0<=e(G)-m(n,k,t,r), as desired. This is a genuine new structural parameter regime of the linear companion, not a second resolution count for the original Q21. In particular it addresses every graph with at most one maximum-clique layer of size >=3, even if its local parameters allow larger residual clique number.

Dependencies: classical Gallai–Edmonds and Konig matching theorems; Agent 20's matching-deficit argument (reconstructed above, with new equality analysis). No computation is needed for either theorem. Scoped searches on 2026-11-30 for triangle-free matching number / edge bipartization / maximum-cut equality found related matching and spectral work, not the precise equality/one-clique statement; no exhaustive novelty claim.

Independent exact tests (see one-clique-layer-agent35.py): all 172 nonempty triangle-free atlas graphs through order seven, 20 equality cases; 2,078 pairs (H,S) satisfying the theorem across the full nonempty atlas, including 265 D=1 and 370 r=3,D=2 cases. Seed 3501 generated 3,695 accepted random anchor/residual graphs among 5,000 attempts, giving 8,083 qualifying pairs, including 1,861 D=1 and 361 r=3,D=2. All assertions passed. The tests compute maximum matching, maximum clique and minimum monochromatic edges by independent exact subset recurrences, not heuristic coloring.
