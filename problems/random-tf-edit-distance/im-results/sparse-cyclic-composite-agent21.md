# Exact sparse resilience for every odd cyclic asymmetric two-fold group

Agent 21, 2026-11-30. Candidate extension of [the sparse decorated-template theorem and prime cyclic thresholds](sparse-finite-template-prime-agent21.md). The group may have arbitrary odd composite order, not merely prime order. No original-problem count change.

## Theorem

Fix an odd integer M>1 with prime-power factorization M=product_p d_p, d_p=p^{e_p}. Require a target graph to have full TF group C_M and trivial ordinary automorphism group. Define for odd prime powers d:

| d | minimal active support s(d) | sparse free k_f(d) | sparse connected k_c(d) | dense either k_d(d) |
|---|---:|---:|---:|---:|
| 3 | 12 | 17 | 17 | 29 |
| 5 | 20 | 30 | 31 | 70 |
| 7 | 21 | 42 | 47 | 105 |
| d>=9 | 3d | 6d-2 | 6d-2 | (3d^2+9d)/2-2 |

Then the least feasible active support is exactly

    s(M) = sum_p s(d_p).

Moreover **every** minimum-support action has precisely s(d_p)/d_p orbits of length d_p for each p, and no mixed-prime or shorter orbits. This is a structural rigidity assertion, not only a construction.

In G(n,p_n), rho=min(p_n,1-p_n)->0, m=n rho >= (1+epsilon)log n, the exact decorated-template reduction of the previous theorem applies at this s(M). If m=o(sqrt(n)), the three exact distances are, with probability 1-o(1),

    sum_{j=1}^{s(M)} d_j(R) + sum_p k_*(d_p),

where d_j(R) are the ordered rare-graph degrees and *=f,c,d denotes sparse free, sparse connected nonbipartite, or near-complete either class. Thus both the support and all sharp integer corrections are additive over primary factors, despite allowing arbitrary mixed-prime actions and arbitrary intercomponent constant cross blocks.

## 1. Cyclic inverse actions and shared quotients

For every admissible reduced decorated template with T=C_M and trivial diagonal subgroup, the coordinate swap is an involutory automorphism of the finite abelian group with no nontrivial fixed point. It must be inversion: if tau is the involution, g->g^{-1}tau(g) is injective and hence surjective, and tau inverts every element in its image. Thus all pairs are (pi^a,pi^{-a}) for a in Z/M. The projection is faithful and all active orbits have lengths d_i>1 dividing M, labeled Z/d_i with pi acting by +1. The equality equations imply the following two facts.

* Each orbit is independent, since its adjacency depends on x+y and 2 is invertible modulo odd d_i.
* For two different orbits of lengths d_i,d_j, the adjacency depends only on x+y modulo gcd(d_i,d_j). Indeed simultaneous addition of +1 and -1 partitions their product into gcd(d_i,d_j) orbits, each of size lcm(d_i,d_j), with the sum modulo gcd invariant.

Exterior equality classes are unions of the active orbits. Any ordinary automorphism constructed preserving every orbit setwise therefore preserves all those classes.

## 2. Necessary number of full prime-power orbits

For each prime p|M, call an orbit p-full if d_p divides its length. At least one such orbit exists by faithfulness. Let u=pi^{M/p}, the unique order-p generator of the p-socle. Its action on a p-full orbit is nontrivial of order p, and it fixes every other orbit.

Form a graph Q_p on the p-full orbits. Join two if their cross adjacency, viewed as a subset of the shared cyclic quotient, is not invariant under the shift M/p. If a component of Q_p were bipartite, apply u on one part and u^{-1} on the other, fixing all remaining orbits. This gives an ordinary automorphism: opposite signs cancel along its Q_p edges; along nonedges between full orbits the cross function is invariant under either shift (and their sum); along edges to nonfull orbits the shift is zero in the shared quotient. Internal orbit adjacency is empty. The resulting permutation is nontrivial, a contradiction. Thus every component of Q_p is nonbipartite and there are at least three p-full orbits.

When d_p=p=3 or 5, suppose there are exactly three p-full orbits. Then Q_p is a triangle. At least two of these orbits must have mixed-prime length. Otherwise every pair of them has gcd equal to p. Each relevant cross block is then a nonconstant subset of Z/p and centrally symmetric, because a subset or its complement has size <=2. If its center is c_ij, solve h_i+h_j=2c_ij on the triangle. On each full orbit use Chinese remaindering to reflect its p-coordinate x->-x+h_i and leave all other primary coordinates fixed. This preserves all cross blocks among the three, and every block to a nonfull orbit is independent of the p-coordinate. It is a nontrivial ordinary automorphism, impossible. This argument only needs at most one mixed full orbit; in particular each deficient small prime requires at least two mixed full orbits.

## 3. Additive lower bound and equality rigidity

For an orbit i let T_i be the set of primes p for which it is p-full. Set

    Delta_i = d_i - sum_{p in T_i} d_p.

This is nonnegative: d_i is divisible by the product of those pairwise coprime factors, each >=3, and a product of two or more such factors exceeds their sum. Equality holds only for an orbit of length one entire prime-power factor (a singleton T_i). Empty T_i gives Delta_i=d_i>0.

Let N_p be the number of p-full orbits. Then

    sum_i d_i = sum_p N_p d_p + sum_i Delta_i.                 (2)

Every N_p>=3. For p with d_p=3 or 5, call it deficient if N_p=3; the desired additive count would instead use four. By Section 2 each deficient p occurs in at least two mixed-prime orbits. On each mixed orbit containing any deficient primes D_i (a subset of {3,5}),

    Delta_i > (1/2) sum_{p in D_i} p.

To verify: a mixed orbit containing one deficient factor p and at least one other prime-power factor q has excess at least pq-p-q>=7 if both counted in T_i, and at least pq-p if the other factor is only partial. Additional factors can only increase the product-minus-counted-sum; if both deficient factors are present the same lower bound 7> (3+5)/2 suffices. Distinct odd prime factors make the smallest product 15. Therefore whenever there is a deficient prime,

    sum_i Delta_i > sum_{deficient p} p.

This strictly covers all missing small-prime counts in (2). If no deficiency, (2) gives the desired bound directly. Equality is possible only when there are no deficiencies, each N_p has its required value (three, or four for d_p=3,5), and every Delta_i=0. Thus the active action at equality consists exactly of the stated pure primary orbits. This proves both the lower bound and its rigidity.

## 4. Local prime-power templates and corrections

For d=3,5,7 all assertions are proved in the prior prime theorem. Let d>=9 be an odd prime power. At least three full d-orbits are required by Q_p, and the bound is sharp using the following three-orbit template with orbit lengths d and cross sets

    S_AB=S_AC={0}, S_BC={0,1,3} in Z/d.

Its bipartite BC block has exactly d part-preserving automorphisms, translations on rows with inverse translations on columns. The proof from the prime case applies also to composite d>=9: its row common-neighbor graph is the third power of the d-cycle, whose distance-one edges have uniquely maximal common-neighbor count 4 among its edges. For d>=11 the other counts are 3 and 2; at d=9 they are both 3. Hence the row permutation preserves the underlying cycle and is dihedral. The set {0,1,3} is noncentral for every odd d>=9 (none of its points is a midpoint), and aperiodic (a nontrivial period would have order 3 and make the set a coset of the order-three subgroup, impossible since it contains a difference 1). Reflection of the row cycle cannot preserve its translates, and the column permutation is uniquely the inverse translation. The two matching blocks propagate the same shift to all three orbits. The internal degrees at A and B,C differ (2 versus 4). Mark just B and merge A,C in the empty exterior class; this forbids their exchange with B and ensures the full template group is C_d with inverse swap. Internally reducedness follows from aperiodic blocks and distinct degrees between merged orbits.

A minimum-support local action must consist of exactly three full d-orbits by the argument of Section 3 specialized to a prime power. Their nonconstant-block graph is a triangle (a bipartite component gives an ordinary alternating translation). If all three cross sets are centrally symmetric, their centers solve the triangle reflection equations since 2 invertible in Z/d, again giving an ordinary automorphism. Hence a noncentral block is necessary, with both its size and its complement size >=3. Minimum internal sparse edge count is 5d, possible only with two matchings and one noncentral triple. Normalize the matching centers to zero, then exchanging the two equal-degree cycles with identical exterior signatures is an ordinary automorphism. At least one must be marked, at penalty >=d-2. The above construction attains 6d-2; every greater edge count is at least 6d and cannot improve it. In the dense case complement every cross block; maximum internal edge count d(3d-5) and the same marker necessity give binom(3d,2)-d(3d-5)+d-2=(3d^2+9d)/2-2. The sparse construction is also connected to the exterior, since every internal component meets each orbit (all three cross blocks nonempty and regular between equal-sized orbits) and the marked orbit meets the exterior.

These arguments establish the local table, including exact support, for every prime-power order, without using primality in the triple construction.

## 5. Additivity: lower bound even with cross-component markers

At globally minimal support, Section 3 partitions the active orbits into primary groups S_p with total size s(d_p), each consisting only of orbits of length d_p. Cross blocks between different primary groups are constant because their lengths are coprime. In a separated rare-degree set, every such block is originally all nonrare. A cross exception is a full cross block in the sparse case or an empty cross block in the near-complete case. For orbits i,j its internal cost is d_i d_j.

Take any globally admissible decorated template at minimal support and its actual distinct exterior rare signatures on W. For each primary group S_p, define *local* equality classes by equality of the combined exterior rows toward all vertices outside S_p, including the other primary groups. These classes are unions of its d_p-orbits. The graph B_p induced on S_p with these equality classes is locally admissible with full active TF group C_{d_p}: every local pair extends by identity outside S_p, and the subgroup C_{d_p} of the full group acts precisely on S_p and fixes the other groups. Thus the restriction is exactly this subgroup. Its internal rows within a local class are distinct by global reducedness. The diagonal subgroup is trivial.

We now compare the finite marker penalties of Section 4 with the global cost. A local class is marked iff its rare signature toward W or toward other primary groups is nonempty. For every globally marked equality class of size t, its intersections/refinements into local classes have total marker cost sum_j(t_j-2)<=t-2. For every local class whose W signature is empty but which is marked by a cross exception, charge at most its size t (since penalty t-2<=t). Every orbit in such a class has at least one incident cross exception. Charge its d_i to one such incident block. Summing these charges is bounded by the sum of d_i+d_j over exceptional blocks, at most their actual cost sum d_i d_j (both orbit lengths >=3). Thus

    sum of local marker penalties
       <= global exterior marker penalty + cost of cross exceptions.       (3)

This charging works even when a global exterior equality class merges orbits from several primary groups, or a local class is split solely by a cross exception.

For sparse connected targets every component of B_p must meet a local marked class: otherwise it has no edge to W or another primary group, contradicting connectedness of the target. For free or near-complete targets no such condition is necessary. Therefore the sum of the local internal costs plus the left side of (3) is at least sum_p k_*(d_p), by the exact local marker objective. The global cost is at least that amount by (3). This proves additivity as a lower bound, including all possible uses of inter-primary constant blocks to avoid exterior marks.

## 6. Additivity: attaining the sum without unintended symmetries

Use a sharp local template for each d_p from Section 4 or the prime theorem. In the sparse case make every inter-primary block empty; in the near-complete case make it full. Use a distinct singleton rare mark for each locally marked class, and merge *all* unmarked local classes across primary groups into a single global empty class. The marker cost is exactly the sum of local penalties and there is no cross-exception cost.

We must ensure the merged empty class does not permit accidental extra TF symmetries between primary groups. For the selected sparse motifs each internal graph is connected and nonbipartite:
* the triangle with two matchings and a noncentral triple connects all labels via differences 1 in the triple, and contains the zero-label triangle;
* the weighted triangle connects labels via the two-set {0,1}, and also contains the zero-label triangle;
* the diamond of matchings and weighted diamond have a four-cycle A-C-B-D-A of orbit blocks with alternating center shift 1 (unweighted) or 2 (weighted, choosing the AC residue 1), generating the full odd cyclic label set. They contain an odd triangle (in the weighted case use ABD: the three matching-center equations have a solution since 2 invertible). Thus every label is in the same component and there is an odd cycle.

Their bipartite double covers are consequently connected, and have different sizes 2s(d_p): the values 4d for d=3,5 and 3d for the other distinct odd prime powers cannot coincide (equality across 4d and 3d would violate parity). A part-preserving automorphism of the disjoint union of these double covers preserves each component. Hence it preserves every primary group and restricts to its exact local decorated TF group. This proves the total group is their product.

For the dense construction, instead take the bipartite complement of the double cover (including diagonal cross-side entries). Part-preserving automorphisms are unchanged by this complementation. The complement has no cross-primary edges, while within a primary group it has a full d-by-d block for each independent cycle and nonempty blocks connecting all cycles through their connected nonconstant-block graph. Thus its bipartite components are exactly the primary groups, connected and of distinct sizes, again forcing group preservation. The local exact groups apply as before. Reducedness holds within a group by its local template; between primary groups internal rows cannot agree in the sparse construction because their supports are disjoint and nonempty, and in the dense construction because each has zeros within its own primary group and all ones toward the other. The full TF group is the direct product of the C_{d_p}, cyclic of order M because the factors are coprime; its diagonal subgroup is trivial.

In the sparse connected case every chosen local connected optimum has marks attaching its internal components to the exterior; the untouched exterior is connected and nonbipartite by the sparse template theorem. Thus the upper construction attains the exact additive constants in all target classes. Combining with Sections 2-5 and the earlier sparse decorated-template theorem proves the claimed random edit-distance formulas.

## 7. Exact finite corroboration and limitations

[Checker](../sims/sparse_cyclic_composite_check_agent21.py) uses the previous exact colored bipartite-double-cover enumerator. Local d=9,25,27 positive witnesses were exhaustively checked in both sparse and dense cross-complement forms (6 cases). The composite tuples (3,5), (5,7), (7,9), (3,5,7), (5,9) were checked in sparse free, sparse connected, and dense forms (15 cases); every exact group equals the full product of inverse translations and every computed constant matches the additive table. For example M=15 has s=32 and corrections 47,48,99, while M=105 has s=53 and corrections 89,95,204. These checks corroborate the analytic constructions; the lower bound is not computational.

General noncyclic odd abelian group actions may have intersecting noncyclic quotient orbits; the primary-factor argument above does not classify them. Independent review and scoped external novelty remain outstanding, and this does not add an original-problem solution count.
