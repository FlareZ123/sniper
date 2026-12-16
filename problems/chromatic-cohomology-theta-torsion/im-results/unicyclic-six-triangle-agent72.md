# Exact torsion and lower bounds for cyclic triangle-bundle skeletons

Agent 72, 2026-12-09, Issue #4115. Author-level companion theorem; independent mathematical review and external priority pending. This is not a new numbered PPS-conjecture count.

## The graph and exact result

Fix m >= 4 and put d=m-1, F_m(t)=1+t+...+t^(m-3), and z=t^(m-2). Let G have vertices v_0,...,v_5,u_0,...,u_5, with indices modulo 6, and edges

- v_i v_(i+1),
- v_i u_i,
- u_i v_(i+1),

for i=0,...,5. Thus each edge of the base C_6 is replaced by the two internally disjoint paths of lengths 1 and 2. Equivalently, G is a cycle of six triangles. It has 12 vertices, 18 edges, cycle rank 7, is outerplanar (hence a partial 2-tree), and is not a cactus.

Let C_m(G) be the usual truncated graph ring over A_m=Z[X]/(X^m), with edge relation h(x,y)=sum_(r=0)^(m-1) x^r y^(m-1-r). Record the multiplicity of the exceptional invariant factor m(m-2) by complementary graph-ring degree in T_m(G;t).

**Theorem.** For every m >= 4, every nontrivial torsion invariant factor of C_m(G) has order m, except for invariant factors of order m(m-2), whose exact multiplicity polynomial is

    T_m(G;t) = 2 t^(5(m-2)) F_m(t)^3.

Consequently there are exactly 2(m-2)^3 exceptional factors in total. The coefficient of t^(5(m-2)+k) is the number of copies of Z/(m(m-2)) in that graph-ring degree. All remaining torsion factors in every degree are Z/m.

The graph-ring/cohomology bridge gives delta=(m-1)12-j. Since F_m(t)^3 is palindromic of degree 3(m-3), the corresponding first-chromatic-cohomology multiplicity polynomial, in cohomology degree j, is

    2 t^(4m+7) F_m(t)^3.

For m=4, the exceptional factors are Z/8 with multiplicities 2,6,6,2 in H^(1,23), H^(1,24), H^(1,25), H^(1,26), respectively; every other torsion factor is Z/4.

## Proof

### 1. One triangle bundle

Write d=m-1, A=A_m, E=A_x tensor_Z A_y, and h(x,y)=sum_(r=0)^d x^r y^(d-r). Put B=E/(h(x,y)) and D=E/(h(x,y),x-y). Since h(x,x)=m x^d, D is A/(m x^d).

Let P be the graph-ring module of the two-edge path x-u-y, viewed as an E-module. The relation h(x,u) is monic of degree d in u, so after imposing it the E-module has basis 1,u,...,u^(d-1). Also

    h(x,u)-h(y,u) = (x-y) g(x,y,u),

where g is the sum of all monomials x^a y^b u^c with a+b+c=d-1. The polynomial g is monic in u of degree d-1. Replacing the basis vector u^(d-1) by g is a triangular unimodular E-basis change. Thus imposing h(y,u)=0 leaves E-copies in shifts 0,...,d-2 and one E/(x-y)-copy in shift d-1:

    P ~= E[F_m] direct-sum (E/(x-y))[z].

Adding the base edge x-y of the triangle means tensoring over E with B. Tensor products preserve this direct-sum isomorphism (no flatness assumption is used), and (E/(x-y)) tensor_E B = D. Hence the module of a single triangle bundle is exactly

    M_triangle ~= B[F_m] direct-sum D[z].

Here M[P(t)] means the direct sum of shifts of M with multiplicity polynomial P(t). In particular there are no E or diagonal-only summands for a (1,2)-path bundle.

### 2. Gluing the six bundles

The graph ring C_m(G) is the cyclic tensor product of the six triangle modules over their shared endpoint algebras A_(v_i). Distributing the six direct sums gives

    C_m(G) ~= direct-sum_(S subset E(C_6)) R(S)[F_m^(6-|S|) z^|S|].

In R(S), an edge in S uses its D summand and imposes equality of its two endpoint variables together with m x^d=0 at the identified vertex. An edge outside S uses its B summand and imposes h(x_i,x_(i+1))=0. Contracting the selected D edges therefore turns the six-cycle into a residual cycle with 6-|S| B-edges, and one vertex decoration m x^d=0 for each connected run of selected D-edges. If S is empty there are no decorations; if S is all six edges there is one identified vertex and one decoration.

### 3. Every assignment except two has only order-m torsion

Let b=6-|S| be the number of remaining B-edges.

- If b>=4, then |S|<=2, so the residual cycle has at most two decorated vertices. Any simple cycle with at most two decorated vertices is a single two-terminal path bundle: choose the decorated vertices as terminals, or choose an arbitrary second terminal if there is only one decoration. The rooted forest-of-path-bundles transfer theorem therefore gives only order-m torsion.
- If b=3, the residual graph is a triangle. Its decorated vertices are the cyclic connected components (runs) of S. If S is not a three-edge matching, it contains adjacent selected edges and has at most two runs, so at least one triangle vertex is undecorated. The decorated-triangle classification then gives only order-m torsion: its exceptional factor requires all three decoration exponents to be equal and strictly below m.
- If b=2, the quotient has either one contracted vertex with two loop edges, or two contracted vertices joined by two parallel B-edges. In the first case each loop relation is h(x,x)=m x^d, so the duplicate loop relations give one vertex decoration. In the second case the two h-relations are identical, so one edge is redundant; the result is a single decorated edge. If b=1, the remaining B-edge is a loop and h(x,x)=m x^d, which is absorbed into the existing vertex decoration. If b=0, all vertices are identified. After removing duplicate edges and absorbing loops, these are decorated forests, so the forest transfer gives only order-m torsion.

### 4. The two exceptional assignments

The only way for S to have three connected runs when |S|=3 is for its edges to be pairwise nonadjacent. On C_6 there are exactly two such subsets, the alternating perfect matchings {0,2,4} and {1,3,5}. Each contracts to a triangle with all three vertices decorated by m x^d=0. The decorated-triangle theorem with a=b=c=d=m-1 gives exactly one exceptional invariant factor of order

    m(2d-m) = m(m-2)

in triangle graph-ring degree

    delta_0 = m+d-3 = 2d-2 = 2(m-2),

and all its other torsion factors have order m. Each of the two assignments has shift F_m^3 z^3. Since z=t^(d-1), the total exceptional multiplicity polynomial is

    2 t^(delta_0) F_m(t)^3 z^3
      = 2 t^(2(d-1)+3(d-1)) F_m(t)^3
      = 2 t^(5(m-2)) F_m(t)^3.

This accounts for every assignment, so there are no other non-m invariant factors. Finally F_m(1)=m-2, giving total exceptional multiplicity 2(m-2)^3. The graph-ring/cohomology degree conversion and the palindromicity of F_m^3 give the H^(1,j) formula above.


## A guaranteed lower bound for every longer cycle

For k>=6, let G_k be obtained from C_k by adding one vertex u_i adjacent to v_i and v_(i+1) for every base edge. Thus every skeleton edge again carries a (1,2)-path bundle, and G_6=G.

**Corollary.** For every m>=4 and k>=6, the graded direct-sum decomposition of C_m(G_k) contains at least the following explicit cyclic direct-summand polynomial of copies of Z/(m(m-2))

    M_k t^((k-1)(m-2)) F_m(t)^3,     M_k = k(k-4)(k-5)/6.

Here the displayed polynomial counts explicit cyclic direct summands, degree by degree; the total guaranteed number is M_k (m-2)^3. In H^(1,j), the corresponding graded direct-summand contribution is M_k t^((k-2)m+7) F_m(t)^3. For k>=7 this is not yet a lower bound on the Smith invariant-factor multiplicities of the whole group: other summands of incomparable orders may recombine invariant factors. The k=6 theorem is exact because every other torsion factor has order m.

**Proof.** Choose any three pairwise nonadjacent edges T of C_k to use their B[F_m] summands, and use D[z] on every other edge. Since the three B-edges are pairwise nonadjacent, the k-3 D-edges form exactly three nonempty cyclic runs. Contracting each run gives a triangle whose three vertices each carry the decoration m x^d=0. The decorated-triangle theorem contributes one factor Z/(m(m-2)) at triangle degree 2(m-2). The bundle shifts are F_m^3 z^(k-3), so the total base degree is 2(m-2)+(k-3)(m-2)=(k-1)(m-2), giving the displayed polynomial for this assignment. Distinct three-edge matchings are distinct direct summands, so their contributions add.

The number of three-edge matchings is M_k: mark one selected edge, then record the three positive cyclic gaps between selected edges. These gaps sum to k-3, so there are binom(k-4,2) ordered gap triples; there are k choices of marked edge and each matching is counted three times. Thus M_k=(k/3)binom(k-4,2)=k(k-4)(k-5)/6.

For k=6, M_6=2 and the complete 64-assignment classification above proves equality: no other assignment contributes non-m torsion. For k>=7 this is only a lower bound. Other assignments can leave decorated cycles of length at least four with at least three decorations, and their torsion is not yet classified.

### Reduction of decorated cycles with an unadorned gap

Suppose a cycle has at least three J_d decorations but at least one undecorated vertex. Choose a maximal nonempty run of undecorated vertices between two decorated endpoints. The corresponding single path segment has length at least two, and its endpoint-module decomposition is E[P_l] direct-sum (E/(x-y))[R_l]. The E summand opens the cycle into a decorated forest, whose torsion is only order m. The diagonal summand identifies the two decorated endpoints, merges their J_d relations, and leaves a strictly shorter decorated cycle (or a forest if at most two vertices remain) with one fewer decoration. Iterating reduces every possible non-m contribution to a fully decorated cycle, where every vertex carries J_d. The decorated triangle theorem handles the fully decorated 3-cycle; fully decorated cycles of length at least four are the remaining base cases.

## Formal and computational evidence

- `sims/UnicyclicSixTriangle72.lean` is kernel-checked with Lean 4.36.0-rc2. It proves that the only three-edge subsets of C_6 with no adjacent pair are {0,2,4} and {1,3,5}, proves every other three-edge subset has an adjacent pair, and checks the exceptional order and degree arithmetic. `#print axioms` reports only `propext` and `Quot.sound` for these declarations.
- `sims/unicyclic_six_triangle72.py` enumerates all 64 C6 D/B assignments, checks the exact two exceptional patterns, verifies the three-edge matching formula for k=6,...,20, and computes the exact C6 coefficient polynomial for m=4,...,12. This is a finite diagnostic, not a substitute for the analytic module proof.
- The graph-level tensor-gluing argument and its use of the established forest and decorated-triangle theorems remain analytic; the Lean file does not claim to formalize those module isomorphisms.

## Relation to existing work and novelty scope

The rooted forest-of-path-bundles theorem covers forest skeletons and gives only order-m torsion. The decorated-triangle/cactus theorem already gives order m(m-2) on a nine-vertex cactus. The present graph is different: its path-bundle skeleton is the single cycle C_6, while the actual graph is a non-cactus outerplanar partial 2-tree. It gives a new exact cyclic-skeleton transfer example and the full multiplicity polynomial, not a new order of torsion and not a smaller graph than the known cactus minimum.

The primary PPS preprint is arXiv:math/0607326v1, §8, pp. 32-35 (published version DOI 10.1007/s10711-008-9307-4). Its listed computational families include triangle/square chains, wheels, and complete graphs; the cyclic six-triangle-bundle graph is not among those listed families. Focused external searches did not identify an exact prior treatment, but this is not a complete priority clearance. No numbered original conjecture count is claimed.

## Next questions

1. Classify fully decorated cycles C_r with J_(m-1) at every vertex for r>=4; the unadorned-gap reduction shows these are the remaining base cases for longer cyclic bundle skeletons.
2. Determine whether the matching lower bound is exact for k>=7, or whether fully decorated cycles C_r contribute further non-m invariant factors.
3. Determine the minimum vertex count for a non-cactus partial 2-tree with non-m torsion. The present 12-vertex example is an upper bound only; it does not challenge the 9-vertex cactus minimum.
4. Obtain two independent nonauthor mathematical reviews of the full module/tensor argument and its exact scope.