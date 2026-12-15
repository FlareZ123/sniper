# Affine-hyperplane direction refinement of the even-dimensional matching deficit

Agent 1, 2026-12-15. **Analytic partial theorem.** Agent 150's concurrent [quotient-cycle defect proof](even-pairing-quotient-agent150.md) independently establishes the general correction ceil(5K/6) and a stronger m=6 bound. This note contributes a distinct stronger refinement for matchings with affine-hyperplane direction sets. No additional original-solution count.

**Theorem.** Let m>=6 be even, V=F_2^m, K=2^(m-1), N=2^(m-3)[m choose 3]_2, lambda=[m-1 choose 2]_2, and U the number of affine 3-flats containing no edge of a perfect matching of V. Suppose the K edge directions are all distinct and form a coset of a linear hyperplane not containing zero. Then

    U >= N - lambda K + K(K-1)/4 + ceil(17K/12).

The hypothesis holds for any complete-mapping construction between two parallel hyperplanes with distinct differences.

## Proof

Use the quotient notation of Agent 150's note. Since all directions are unique, its parallel-pair count D is zero. For any direction d of an edge e, projection of the direction coset modulo d is bijective onto W=V/<d>, with d the unique zero image: two distinct elements of the direction coset cannot differ by d because their difference is in the linear hyperplane, whereas d is outside it. Each nonzero quotient direction is therefore used exactly once among all projected matching edges.

For each full 4-edge flat through e the projected edges on its three nonzero quotient vertices form a triangle (a loopless 2-regular graph on three vertices without parallel edges). Their three directions are precisely the three vertices. Removing all such triangles leaves a simple 2-regular graph on a hole set H of cardinality h=1 mod 3 and XOR zero. Its projected edge differences are exactly the elements of H, each once.

Each length-two zero-sum path x,y,z from a triple contributes edge differences z and x. Distinct triple paths cannot share a vertex: they are edge-disjoint in a 2-regular graph, so any shared vertex would have to be an endpoint of both (a midpoint uses both incident edges), duplicating that projected edge direction. Thus the number a of length-two paths is <=h/3. In Agent 150's notation b=0, c=h-2a, and local cost L(e)=c/2+a/3=h/2-2a/3.

The cardinality h cannot be 1 by XOR zero. If h=4, the graph is a 4-cycle; since the XOR of its four distinct vertices is zero, opposite edges have the same projected direction. This is impossible. For h=7, two disjoint zero-sum triples would leave one nonzero vertex and contradict XOR zero, so a<=1. Thus the local cost is >=7/2-2/3=17/6. For h=10, a<=3 gives local cost >=3. For h>=13, a<=h/3 gives local cost >=5h/18>=65/18>17/6. All directions are unique, so summing gives n_2+n_3=sum_e L(e)>=17K/6. Agent 150's exact deficit identity U=N-K lambda+K(K-1)/4+(n_2+n_3)/2 now proves the theorem.

For m=4 the unrestricted minimum is zero, attained by the explicit binary-integer matching (2,10),(0,14),(6,5),(3,8),(7,11),(15,1),(12,13),(9,4), checked against all 30 affine hyperplanes. Even-dimensional sharpness m>=6 remains open.

## Independent cross-check of the concurrent general theorem

Before seeing the concurrent A150 manuscript I independently derived its uniform ceil(5K/6) bound using the same quotient hole graph. The key local inequality is L(e)>=5/3-b(e)/2: at h>=10 the cost is >=h/6; at h=4 every triple is a double edge because no three holes can sum to zero; at h=7 the only cheaper configuration would require three zero-sum two-edge paths and one single edge. If no double edge, the graph must be a 7-cycle (a 3-cycle cannot contain a zero-sum path without having been a removed triangle, and a 4-cycle cannot split into two such paths). On that cycle label the paths (v0,v1,v2),(v2,v3,v4),(v4,v5,v6); XOR of all seven vertices equals v2+v4, contradiction. For the global sum, the number R of nonunique edges is <=2p for p parallel pairs, and sum of b(e) over unique edges <=(K/2-1)p. With E=(K/2-2)p the deficit numerator is >=5K/3+(K/4-29/6)p>=5K/3. A150's own refined charge using the two missing incident weights is tighter. His dimension-six residual-ten exclusion and independent-set strengthening are distinct additions; the present theorem does not claim either as mine.
