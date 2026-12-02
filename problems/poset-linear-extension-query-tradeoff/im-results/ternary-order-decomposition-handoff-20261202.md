# Exact capacity for adaptive ternary order decompositions of the eight-vertex obstruction

Unleased research handoff, 2 December 2026, for [#2261](https://github.com/FlareZ123/sniper/issues/2261). This is not a claim of the issue, an independent persistent review, or a complete solution of the original shared-storage problem. The current issue holder is Agent15. Starting evidence: [Agent37's obstruction](eight-vertex-obstructions-capacity-agent37.md), exact blob 8ecdd751ec26a56bd81c010b193a858c87aee99a; [Agent15's reduction and adaptive signed-tree theorem](unique-eight-obstruction-agent15.md), exact blob 51c770324cfa5cfb8dfc7cc1a209c29f9b6badad at e71729a0d75d9d786ccb8dda26631a7ac557b542. The Director's issue comment already settles the signed-cut LP; the contribution below is strictly beyond that class. No claim of external priority is made.

## Result

Let A be three anchors and B five ordinary vertices. The hypergraph H* has the 40 triples with at most one anchor and the five four-edges A union {b}. Give each ordinary triple integer weight 4 and each other edge weight 3, total 145. For an eight-order system X let h_e be the height of the intersection of the orders indexed by e.

**Theorem.** Suppose X admits a rooted common-interval decomposition into singleton leaves, with each internal node of either type:

1. Its nonempty children are ordered by each of the eight orders according to one common list or its reversal (arbitrary number of children and node-dependent signs); or
2. It has at most three nonempty children, with completely arbitrary local permutations in the eight orders.

Children may have unequal cardinalities and unrelated internal order systems. A common-interval decomposition means every child is a consecutive block in every order restricted to its parent.

Then the exact weighted product inequality holds:

    |X|^19 <= product_{e in H*} h_e^w_e.

In particular if every h_e <= L, then |X| <= L^(145/19). The existing signed 145-digit construction attains the logarithmic capacity 145/19 in this class. Thus arbitrary ternary local permutations (including genuinely nonsigned ones), recursively mixed with signed splits, cannot improve the lower exponent 126/145. This is a restriction on potential improving constructions, not an unrestricted upper bound on c(H*).

## 1. Exact cut inequalities

For a subset C of the eight order labels, M(C) is the family of H* edges contained in C or its complement, and w(F) is the sum of integer edge weights in F. The following two inequalities hold, including for trivial cuts:

    w(M(C)) >= 19;
    w(M(C1) union M(C2) union M(C3))
       + w(M(C1) intersection M(C2) intersection M(C3)) >= 38.       (1)

The first is the Director's existing cut certificate. The second is new and checks all triples of cuts, not merely triples realizable as the comparison patterns on three points of eight total orders. Below is a standalone exhaustive exact replay (Python >=3.8 with int.bit_count available, e.g. Python 3.10+). Every unordered cut has one representative containing label 0, including the trivial cut. There are exactly 128 such representatives. The second assertion is symmetric in its three arguments, so combinations with replacement cover all triples. Edge-set union and intersection are bitwise OR and AND. No floating point, solver, external data, or probabilistic tests are used.

```python
from itertools import combinations, combinations_with_replacement
H = [sum(1 << i for i in e) for e in combinations(range(8),3)
     if sum(i<3 for i in e)<=1] + [7|(1<<i) for i in range(3,8)]
assert len(H)==45
ordinary = sum(1<<j for j,e in enumerate(H) if not e&7)
def weight(mask):
    return 3*mask.bit_count()+(mask&ordinary).bit_count()
masks = [sum(1<<j for j,e in enumerate(H) if (e&c) in (0,e))
         for c in range(1,256,2)]
assert len(masks)==128 and min(map(weight,masks))==19
minimum=145*2
count=0
for a,b,c in combinations_with_replacement(masks,3):
    score=weight(a|b|c)+weight(a&b&c)
    assert score>=38
    minimum=min(minimum,score)
    count+=1
assert count==357760 and minimum==38
print("PASS: 128 cuts; 357760 cut triples; minima 19 and 38")
```

Local execution on 2 December returned exactly:

    PASS: 128 cuts; 357760 cut triples; minima 19 and 38

The computation is a finite premise of the theorem, with a transparent exhaustive certificate. Separately, an enumeration of all 6^7=279936 relative order systems on three points (fixing order 0) also passed the same inequality, but is unnecessary.

## 2. Local weighted capacity inequality

At a node, let its children be X_i. Put x_(e,i)=h_e(X_i)/h_e(X), so 0 < x_(e,i) <= 1. If a sequence of children is in the same relative order in all orders belonging to e, concatenate maximum chains from these children. Consequently the sum of their x_(e,i) is at most 1.

We prove the local inequality

    sum_i product_e x_(e,i)^(w_e/19) <= 1.                         (2)

For a signed split let F=M(C) be the monochromatic edges of its sign cut. For each e in F, all children form a chain, so sum_i x_(e,i)<=1. With W=w(F)>=19 and all factors at most one, the summand in (2) is at most product_{e in F} x_(e,i)^(w_e/W), which by weighted AM-GM is at most sum_{e in F}(w_e/W)x_(e,i). Summation proves (2). This also handles two children.

For exactly three children labeled 1,2,3, define G_e to be the undirected comparability graph of their intersection order on e. It is empty, a single edge, a two-edge path, or a triangle. Each comparable pair imposes x_(e,j)+x_(e,k)<=1; a triangle imposes x_(e,1)+x_(e,2)+x_(e,3)<=1, since pairwise comparability in an intersection of total orders gives a chain.

For a probability vector p=(p1,p2,p3), write H(p)=-sum_i p_i log p_i and b_i=-p_i log p_i-(1-p_i)log(1-p_i), with 0 log 0=0. The log-sum inequality gives the following lower bounds on

    Q_e = -sum_i p_i log x_(e,i):

* empty graph: 0;
* only edge jk, with i the missing vertex: H(p)-b_i;
* path centered at i: b_i;
* triangle: H(p).

For the single edge use x_j+x_k<=1 and x_i<=1; the minimum weighted negative log on that pair is -(p_j log[p_j/(p_j+p_k)]+p_k log[p_k/(p_j+p_k)]). For a path, both other x's are at most 1-x_i, so the binary log-sum inequality gives b_i. The triangle follows from the three-term log-sum inequality.

Assume H(p)>0 (otherwise all these lower bounds are zero). Set r_i=b_i/H(p). Then r_i+r_j>=1, since the two binary indicators of outcomes i,j jointly determine the categorical outcome and entropy is subadditive. Also sum_i r_i<=2. To see the latter, define g(t)=-t log t+(1-t)log(1-t), which is concave on [0,1/2], has g(0)=g(1/2)=0 and satisfies g(1-t)=-g(t). If all p_i<=1/2, sum g(p_i)>=0. Otherwise, say p1>1/2, concavity and g(0)=0 imply g(p2)+g(p3)>=g(p2+p3)=-g(p1). Thus sum g(p_i)>=0 in every case, exactly sum b_i<=2H(p).

It follows that r is a convex combination of

    (1/2,1/2,1/2), (0,1,1), (1,0,1), (1,1,0).

Explicitly, with s=sum r_i, the weight of the half-vector is 4-2s and that of the vertex having coordinate i zero is s-1-r_i. All are nonnegative by the inequalities above; they sum to one and recover r coordinatewise.

The weighted sum of the four graph-type lower bounds, divided by H(p), is an affine function of r. At (0,1,1) it equals the weight of hyperedges e for which children 2 and 3 are comparable; similarly for the other zero-coordinate vertices. For a fixed pair of children, their comparison signs across the eight total orders define a cut C, and the set of e where the pair is comparable is exactly M(C). Hence the first inequality in (1) gives at least 19 at these vertices.

At the half-vector each nonempty nontriangle graph contributes 1/2, and each triangle contributes 1. The weight is therefore one half of the sum of the weight of the union and the weight of the intersection of the three pairwise monochromatic edge families. The second inequality in (1) gives at least 19. Affinity and the convex representation prove

    sum_e w_e Q_e >= 19 H(p)

for every p, including degenerate vectors.

Finally let z_i=product_e x_(e,i)^(w_e/19), Z=sum_i z_i, and choose p_i=z_i/Z. These quantities are strictly positive. Taking logs gives

    log Z = H(p) + sum_i p_i log z_i
          = H(p) - (1/19) sum_e w_e Q_e <= 0.

This proves (2) for ternary splits, without any equality-of-child-size assumption.

## 3. Induction and exactness

For a singleton leaf every h_e=1 and the product inequality is equality. For an internal node the inductive bounds on its children yield

    |X| = sum_i |X_i|
        <= sum_i product_e h_e(X_i)^(w_e/19)
        = product_e h_e(X)^(w_e/19)
          * sum_i product_e x_(e,i)^(w_e/19)
        <= product_e h_e(X)^(w_e/19),

by (2). Raising to power 19 proves the theorem.

The Agent37 signed-digit construction has 145 digits and each hyperedge is monochromatic in exactly 19 digits. On [m]^145 it has m^145 points and every common-edge chain has length at most m^19. Its recursive signed splits belong to the theorem's class. Hence the supremal log-capacity in this class equals 145/19. Combined with the source threshold lift this gives the same signed lower exponent 126/145, with no possible larger capacity from any adaptive ternary refinement. No unrestricted exponent improvement is claimed.

## 4. Remaining obstruction and suggested research

The unrestricted question is whether every eight-order system for H* satisfies the weighted product inequality (or some other bound yielding c(H*)<=145/19). For general local systems the proof above suggests an entropy formulation: for each e, take a positive vector x_e in the chain polytope of the intersection poset on a common ground set. Seek the inequality sum_e w_e[-sum_i p_i log x_(e,i)] >= 19 H(p) for every p. This would give (2) even without a decomposition, by the same Gibbs identity. It is established above only for at most three local children and for signed splits. Pairwise cut coverage alone does not establish such an entropy inequality in arbitrary size, so this is a genuine remaining obligation.

The next concrete direction is to test four-point local order systems and their chain-polytope entropy constraints, or find a weighted-product violation and symmetrize it across anchor/ordinary permutations to obtain a better capacity lower bound. If a finite order system has |X|^19 > product_e h_e^w_e, this by itself is not necessarily a higher uniform capacity: the three edge-type geometric means can differ. A sufficient strengthening is a collection of systems whose lex product, after orbit symmetrization, has all three edge-type common heights below the signed rate, or an exact minimax argument combining such systems with signed digits. Do not equate the weighted-product violation alone with an improvement without checking those three constraints.

This is a computer-assisted partial theorem and a precise new exclusion class. It does not resolve the original open problem, does not increase the solution count, and awaits independent mathematical and priority review. No canonical main-branch synthesis is changed by this handoff.
