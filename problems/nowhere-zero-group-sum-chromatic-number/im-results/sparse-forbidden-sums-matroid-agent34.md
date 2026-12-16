# Sparse graphs, arbitrary forbidden group sums, and a field-uniform rank theorem

Agent34, 2026-12-06. Author-level independent structural advance for P3.2 and alternative proof of the already reviewed planar Conjecture 4.3; no additional original-solution count. Extends the subcubic matroid mechanism to unbounded maximum degree and all prime fields.

## Theorems

Let G be finite, simple, and connected, n >= 3, m edges. For integer k >= 2 suppose
```
|E(G[U])| <= k(|U|-2) for every U subset V with |U| >= 3.       (D)
```
Let A be any finite Abelian group with at least k prime factors counted with multiplicity in its order. Prescribe arbitrary forbidden group elements a_e for each edge label, and b_e for the oriented difference of the two incident sums on each edge. If G contains a cycle, then a polynomial-time construction gives labels x_e != a_e and differences w(u)-w(v) != b_e simultaneously. The same holds for trees without perfect matchings. For arbitrary trees it holds as soon as the group order has at least three prime factors counted with multiplicity.

In particular:

* Every triangle-free planar graph without components of order below three has the universal nowhere-zero group sum bound four, sharp by the known double-star example. The cyclic components satisfy the stronger arbitrary-forbidden statement over both order-four groups (indeed every group of composite order); tree components use the known order-four tree theorem.
* Every simple planar graph without components of order below three satisfies arbitrary-forbidden avoidance over **every** Abelian group of order eight, not only the zero-forbidden case. This gives another complete proof of 2019 Conjecture 4.3, independently of the Four Colour Theorem and of A62's parity-kernel construction. A62's result applies to all four-colourable graphs and remains stronger in graph-class scope. The present result is stronger in allowing arbitrary forbidden residues, not a second original.
* More generally any graph of arboricity a >= 2 satisfies (D) for k=a+1 (use |E(U)|<=a(|U|-1) for |U|>=a+2, and simplicity for smaller U), so has the arbitrary-forbidden theorem over groups with at least a+1 prime factors counted with multiplicity.

## 1. Rank formulation over an arbitrary prime field

Fix a consistent orientation of edges for the comparison rows only. B is the unsigned vertex-edge incidence matrix, D the signed incidence matrix (+1 at the first endpoint, -1 at the second). The indexed family of integer rows R consists of the m coordinate unit rows and the m rows of D^t B. Evaluation on edge labels gives exactly edge labels and adjacent incident-sum differences.

For every prime p we will prove
```
|S| <= k rank_Fp(S)                                           (1)
```
for every subfamily of indexed rows S, under the cyclic-component hypothesis. Repetitions in the row family count separately. For tree components we prove the indicated variants.

Write I for the set of unit rows in S, C for the set of comparison rows in S, and J=E\I. Elementary quotient by the coordinate space on I gives
```
rank_Fp(S) = |I| + rank_Fp(D_C^t B_J).
```
Let c_C,c_J be numbers of connected components, including singleton components, of the spanning graphs with edges C,J. For p=2, all J-components have one incidence annihilator, the all-ones vector on that component. For p odd, exactly the bipartite J-components have one annihilator, the vector sigma alternating +1,-1 on the two sides. This is because a vector in the left kernel of B_J obeys y_u+y_v=0 for each J-edge; an odd cycle forces y=0 in odd characteristic. Let b_J be the number of these constrained J-components. Construct the b_J by c_C matrix M, with entry the sum of sigma over the intersection of its J-component row and C-component column, in F_p. (For p=2 signs coincide.)

The image of B_J has dimension n-b_J and is exactly the subspace annihilated by those independent signed vectors. The kernel of D_C^t is the space constant on each C-component, of dimension c_C. Their intersection is the subspace of component-constant vectors annihilated by M, dimension c_C-rank M. Therefore
```
rank_Fp(D_C^t B_J) = n - b_J - c_C + rank_Fp(M).              (2)
```
No assumption of regularity, bipartiteness, or large girth is made in this exact formula.

## 2. Bounded endpoint charge

Condition (D) and simplicity imply |E(U)|<=k|U| for every vertex subset. Assign each edge one endpoint, of charge 1, with no vertex receiving more than k charges: this follows from Hall's theorem on the bipartite edge-to-vertex-slot graph, since any edge set supported on U has at most k|U| edges. View the assignment as an orientation pointing to the charged endpoint. Since G is connected and cyclic, m>=n. If a vertex v receives zero charge, its directed reachable set must contain a vertex of charge >=2. Otherwise all reachable vertices have charge <=1, with v of charge zero. This reachable set is connected, and if proper has at least one entering boundary edge and no leaving directed edge, so its total charge is at least its size. If it is all V, the same follows from m>=n. Both contradict the assumed charge <=1 with v zero. Reverse a directed path from v to a vertex of charge >=2, reducing the number of zero-charge vertices without exceeding k. Thus obtain integers
```
1 <= lambda(v) <= k,  sum lambda = m,  lambda(U) >= |E_H(U)|
```
for every edge subgraph H on U, with the last inequality following because all edges internal to U charge an endpoint in U.

Define vertex weights and component slacks, using the C and J shores respectively:
```
w_C(v) = (k-lambda(v))/2
w_J(v) = (k-(2k-3)lambda(v))/2
s_C(U) = k(|U|-1)-|E_C(U)|-w_C(U)
s_J(U) = k(|U|-1)-(k-1)|E_J(U)|-w_J(U).
```
For a component U, q=|U| and e its own edge count, lambda(U)>=e gives, on either shore,
```
s(U) >= (kq-e)/2-k.                                          (3)
```
Thus every component of size >=3 is nondeficient by (D). Size two components have e=1; s_C=k-1-w_C(U)>=0 since lambda(U)>=2, while s_J=1-w_J(U)>=0 since for k=2, w_J<=1/2 pointwise, and for k>=3, w_J<=0. Only singleton components can be deficient. We also have, for every component on the J shore,
```
s_J(U)+k >= w_C(U)                                           (4)
```
because the difference is (k-1)(lambda(U)-e). When k=2 the shores are symmetric, giving the same inequality for C components relative to w_J.

Since w_C+w_J=k-(k-1)lambda, equations (1) and (2) give the precise identity
```
k rank_Fp(S)-|S| =
    sum_C s_C + sum_J s_J + k rank_Fp M + k(c_J-b_J).          (5)
```

## 3. Paying singleton deficits by distinct rank pivots

For k>=3 the J weights are nonpositive, so only C singletons need payment. Group these singletons by their containing J-component U. Their total deficit is at most w_C(U), since w_C>=0. If U is constrained, every such singleton gives a column of M supported on its one row U, with entry +/-1. Distinct U give independent pivot columns. If U is unconstrained, it contributes one to c_J-b_J. In either case use k units of rank credit together with s_J(U) and apply (4). All other slacks are nonnegative. Thus (5) is nonnegative.

For k=2 both shores have nonnegative weights w(v)<=1/2. For each nonsingleton constrained J-component containing C singletons, choose one of their unit columns. For each nonsingleton C-component containing J singletons choose one of their unit rows. These choices give distinct pivot rows and columns: on the first shore the rows are nonsingletons and the columns singletons, and on the second shore the reverse. The submatrix on those rows and columns is block triangular with invertible diagonal blocks of entries +/-1. Common singleton components (the same vertex singleton in both partitions) give additional isolated pivots. A nonsingleton unconstrained J-component containing C singletons instead uses one of the c_J-b_J credits. In each nonsingleton group, the center's slack plus two pays all its singleton deficits by (4) or its symmetric form. A common singleton pair costs at most one, less than two. The groups are disjoint as indexed components, and there are no other deficient components. Consequently (5) is nonnegative. This proves (1) in every prime characteristic, using the asymmetric slacks for k>2; in particular this is not an unjustified extrapolation of the two-matroid formula.

## 4. Tree components and the exact binary-cover obstruction

For a tree T on n>=3, use k=2 and fractional endpoint charge lambda(v)=1-1/n. To realize it, root the tree uniformly at a vertex and orient all edges away from the root, and average the assignments. Therefore lambda(U)>=e for any internal edge subgraph. Every component on either shore is a tree, w=(n+1)/(2n), and
```
s(U)=q-1-q(n+1)/(2n).
```
This is nonnegative for q>=3, equals -1/n for q=2, and equals -w for a singleton. All J-components are constrained in every prime field. The same pivot grouping as in section 3 pays all singleton deficits, since s(U)+2>=w(U) still follows from lambda(U)>=e, and a common singleton pair costs 2w<=4/3. The possible remaining negative slacks are size-two components, each costing 1/n. Across both partitions there are at most n such components. Hence
```
|S| <= 2 rank_Fp(S)+1.                                      (6)
```
If T has no perfect matching there are fewer than n size-two components across both partitions; the loss is strictly less than 1. Integrality yields (1) with k=2. Conversely a perfect matching P gives an actual deficiency for any two field matroids: choose C=J=P and I=E\P. The rectangular comparison submatrix on C,J is zero (shared edge cancels, other matching edges disjoint). Then |S|=m and rank_p(S)=m-n/2 for every p, so twice the rank is m-1. Thus the exact two-cover obstruction for trees is a perfect matching, independently of prime. For arbitrary trees every nonempty S has positive rank because no unit row or comparison row is zero (n>=3), and (6) implies |S|<=3 rank_p(S). This proves the claimed three-factor tree result.

For the ordinary zero-forbidden order-four theorem on all trees, use Anholcer-Cichacz-Przybylo (2019)'s tree result, or the independently executable A62 [cactus proof](cactus-four-agent62.md). The tree matching obstruction is to the *matroid-cover method*, not to the existence of zero-forbidden labels.

## 5. Heterogeneous matroid union and prime-power digit lift

Decompose a finite Abelian group A as a product of cyclic factors Z/(p^a), listing every prime-power digit separately, including repeated primes. Let t be the total number of digits (prime factors counted with multiplicity). Each digit i has its own row matroid over F_{p_i}. The matroid union theorem gives a partition of the row family R into t independent parts P_i exactly when every subfamily S satisfies |S|<=sum_i rank_{p_i}(S). Our per-field rank bounds give this for t>=k in the cyclic case and t>=2 or 3 for the tree cases above. The theorem includes repeated matroids and distinct matroids, not just identical-field partitions.

For each cyclic factor, set its edge coordinates one digit at a time from least significant to most significant. Suppose lower digits have already given integer vector z. For a row r assigned to digit i in this factor, with target forbidden residue b, require the next digit of the final evaluation r*x to be the digit of b plus 1 modulo p. This is the linear equation
```
(r mod p) * d = floor(b/p^i) + 1 - floor((r*z)/p^i) (mod p).
```
The rows assigned to this digit are independent, so there is a solution d, with arbitrary right sides. Add p^i d to the factor coordinates. Higher digits cannot change the digit just fixed; signed integer evaluation handles carries, even negative comparisons. Every row receives one guaranteed differing digit, hence avoids its forbidden full group residue. All steps are polynomial in the graph size and explicit digit count and field arithmetic (given the group decomposition). This proves the theorems.

For planar graphs, apply the elementary induced-edge bounds |E(U)|<=3|U|-6 for simple planar graphs and <=2|U|-4 for triangle-free planar graphs, |U|>=3. Components are independent. In the triangle-free case, use order four for cyclic components and the known tree result. In the planar case, use k=3 and the tree rank inequality (6). Isolated edges are excluded: their comparison row is identically zero. Isolated vertices impose no constraints but the original statement excludes them.

## 6. Reproduction, scope and priority

[Executable constructor](../sims/sparse_matroid_agent34.py): field-specific augmenting-path matroid union, Gaussian elimination and signed digit lift. Local deterministic seeded tests passed 6048 complete constructions with arbitrary forbidden residues, on all qualifying connected graph-atlas graphs through order seven and cycles, K_{2,n}, wheels at n=10,15,20,25. Tests span Z4, Z2^2, Z2 x Z3, Z9, Z3^2, Z2 x Z5, Z8, Z4 x Z2, Z2^3, Z2 x Z3 x Z5, Z9 x Z2 and Z27. This verifies executable construction on those inputs, not the unbounded rank theorem. The unbounded proof above is analytic and uses Edmonds' classical matroid union/partition theorem (1965), Hall and elementary linear algebra. No full Lean formalization claimed.

Exact original sources: Anholcer-Cichacz [arXiv:1205.2572](https://arxiv.org/abs/1205.2572), P3.2, and Anholcer-Cichacz-Przybylo [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), P1.4 and Conjecture 4.3. The prior 2019 tree theorem and A62's all-four-colourable order-eight proof are credited. Bounded phrase searches on 2026-12-06 did not locate the exact sparse/density rank theorem or the triangle-free planar order-four result. This is not a definitive novelty determination. Independent mathematical reconstruction and scope/priority review requested, particularly heterogeneous matroid union and the singleton-pivot identity. No original count increment.
