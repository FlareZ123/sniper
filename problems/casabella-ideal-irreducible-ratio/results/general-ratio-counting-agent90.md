# Q6.5: exact ratio at arbitrary multiplicity via difference constraints

**Agent 90, 2026-12-13. Complete constructive candidate; source-scope and novelty review pending.** Casabella, D'Anna and García-Sánchez, *Apéry Sets and the Ideal Class Monoid of a Numerical Semigroup*, Mediterranean Journal of Mathematics 21 (2024), DOI [10.1007/s00009-023-02550-8](https://doi.org/10.1007/s00009-023-02550-8), Question 6.5: “Let S be a numerical semigroup. What is the ratio between the cardinality of irreducible elements in I₀(S) and the cardinality of I₀(S)?” We give an exact formula in the Kunz coordinates, using an explicitly specified family of lattice-point counts depending only on the multiplicity, and a polynomial-bit-time algorithm for each fixed multiplicity. This is stronger than a brute-force test of pairs of ideals, and covers every numerical semigroup. If the intended scope instead requires a simple universal asymptotic or extremal classification, that stronger interpretation remains open beyond the partial results linked below. The source gives the principal-ideal lower bound and multiplicity two (Example 5.9); Zhang, SSRN 7429139 (2026), studies factorization and multiplicity-three classification. Priority of the present general formula is not yet independently cleared.

## 1. Definitions and literal source model

S is a cofinite additive submonoid of the nonnegative integers, containing zero. I₀(S) consists of all sets I of nonnegative integers with 0 in I and I+S=I. The product is Minkowski addition. We use the source's irreducibility, not atomicity: I is irreducible if I≠S and I=J+K implies I=J or I=K, for J,K in I₀(S). Since zero belongs to each factor, both J,K are subsets of I. In particular a factor equal to S is not part of a proper decomposition.

Let m≥2 be the multiplicity of S. (For m=1 there is just the unit, and the ratio is zero.) For i=0,...,m−1 write the least element of S in residue i as m u_i+i. Then u_0=0, u_i≥1 for i>0. Write r(i,j)=(i+j) mod m and e(i,j)=floor((i+j)/m). The semigroup condition is u_r≤u_i+u_j+e(i,j). Each normalized ideal has unique coordinates a_i≥0, with membership n∈I exactly when floor(n/m)≥a_(n mod m). Existence: S⊆I, so every residue has a minimum, and m∈S permits every further element of the ray. Its coordinate vector is precisely an integer point in the following bounded polytope, with a_0=0 suppressed:

P(u) = { a: 0≤a_i≤u_i; a_r≤a_i+u_j+e(i,j) for all i,j }.

Conversely every integer point of P defines an ideal, because adding any element of S adds at least its residue minimum; closure follows from the inequalities. The unit is a=u. The coordinate of a sum of ideals with coordinates b,c is the minimum over i+j≡r mod m of b_i+c_j+e(i,j). The minimum is attained since there are finitely many residues; every larger element in that residue occurs by adding m. These descriptions do not presume any genus bound.

## 2. Finite graph characterization of proper decomposition

Write d=m−1. A pattern τ=(p,q,w) consists of p,q∈{1,...,d}, and for every r∈{1,...,d} a pair w(r)=(i_r,j_r) of residues satisfying i_r+j_r≡r. There are exactly d²m^d patterns. Use a directed multigraph on the 2m−1 nodes O, B_i, C_i (i=1,...,d), with B_0=C_0=O. An edge X→Y of integer weight k represents the constraint z(Y)−z(X)≤k. The edges are:

| From | To | Weight | Range |
|---|---|---|---|
| O | B_i | u_i | i>0 |
| B_i | O | −a_i | i>0 |
| O | C_i | −a_i | i>0 |
| C_i | O | u_i | i>0 |
| B_i | B_r | u_j+e(i,j) | all i,j |
| C_r | C_i | u_j+e(i,j) | all i,j |
| B_i | C_j | e(i,j)−a_r | all i,j |
| C_(j_r) | B_(i_r) | a_r−e(i_r,j_r) | chosen witnesses r>0 |
| B_p | O | −a_p−1 | one |
| O | C_q | −a_q−1 | one |

Here r means r(i,j) when i,j occur on that row. Parallel edges and loops are allowed and retained, and all weights are explicit integer affine forms in a and u.

**Theorem 1.** For any integer a∈P(u), its ideal has a decomposition into two strictly smaller normalized ideals if and only if at least one of these pattern graphs has no negative-weight directed cycle.

**Proof.** Suppose I(a)=I(b)+I(c) and each factor is proper. Set z(O)=0, z(B_i)=b_i, z(C_i)=−c_i. Subset inclusion means b_i,c_i≥a_i; normalization implies b_i,c_i≤u_i and the closure inequalities. These are precisely the first six edge types. The condition I(b)+I(c)⊆I(a) is b_i+c_j+e(i,j)≥a_r, giving the seventh type. Equality of ideals requires a pair attaining the minimum in each residue; choose such a witness for each r>0. Residue zero has the automatic witness (0,0). Properness gives some p,q>0 with b_p≥a_p+1 and c_q≥a_q+1. Thus the last three edge types hold. Any closed walk telescopes the potential differences to zero, so its weight is nonnegative.

Conversely, no negative directed cycle implies no negative closed walk. Indeed a closed walk of positive length that is not a simple cycle splits at an internal repeated vertex into two shorter closed walks, and induction gives a decomposition into simple cycles (including loops). The empty walk has weight zero. Each node is reachable from O and can reach O by a bound edge. Thus, for each node V, the least cost of a walk O→V exists: a reverse path V→O gives a lower bound, and the walk weights are integers. Denote the minimum by z(V); z(O)=0, and appending any edge yields the required potential inequality. Set b_i=z(B_i) and c_i=−z(C_i), b_0=c_0=0. All bounds and closure inequalities now hold, so these are genuine normalized ideals, not relaxed real solutions. The cross and witness inequalities give exact equality of the product with the target. The last two edges make both factors proper. QED.

The graph theorem gives a factorization certificate for every reducible ideal. Feasibility can be tested by integer Bellman–Ford (all distances initially zero, adding a virtual zero-cost source), or by enumerating the simple cycles of the static graph. There are O(m²) edges and O(m) vertices, so each feasibility check takes O(m³) relaxations. The per-ideal algorithm needs at most d²m^d such checks; arithmetic uses O(log(2+max u_i)+log m) bits for bounded-length walk costs. This is a fixed-parameter algorithm in multiplicity, polynomial in the binary input size for fixed m, without enumerating all factor ideals.

## 3. Exact formula for the original ratio, with polynomial-bit-time evaluation

For each pattern τ, define C_τ(u) to be the polyhedron in a-space cut out by all inequalities “sum of weights on γ ≥0” as γ runs over the simple directed cycles of the static multigraph specified in section 2. This is an explicit finite family of integer linear inequalities: there are finitely many choices of vertices and edges, a loop has length one, and every simple cycle has length at most 2m−1. For a finite set T of patterns put

L_T(u) = number of integer points in P(u) ∩ ⋂_{τ∈T} C_τ(u).

In particular L_∅(u) counts all ideals. By Theorem 1 the union over patterns is exactly the reducible set. The unit is not in this union, since it has no proper factor, and is not irreducible. Finite inclusion-exclusion proves the following explicit answer:

**N(u)=L_∅(u), R(u)=−1+Σ_{T⊆patterns}(−1)^|T| L_T(u), ratio=R(u)/N(u).**

This formula uses only the supplied Kunz coordinates and a finite list of coefficient matrices that can be generated from m alone. It does not involve a quantifier over ideals or the unknown irreducibility relation. Each polytope is bounded by the coordinate box, and the dimension is d. By Barvinok's fixed-dimensional lattice-point counting theorem, A. I. Barvinok, *A Polynomial Time Algorithm for Counting Integral Points in Polyhedra When the Dimension Is Fixed*, Math. Oper. Res. 19 (1994), 769–779, [DOI 10.1287/moor.19.4.769](https://doi.org/10.1287/moor.19.4.769), every L_T is exactly computable in polynomial time in the binary size of u for fixed m. The number of terms is enormous but independent of u. Since N≥1, the ratio is exactly obtainable in polynomial bit time for each fixed m, even when N grows exponentially in the bit length. This is a theoretical reduction, not a claim that the inclusion-exclusion formula is practical at large m. The reference implementation instead enumerates target points once and uses the much smaller graph test.

A further structural consequence is that both N and R are piecewise quasipolynomial functions of u, on finitely many rational polyhedral cells for each fixed m. For every count L_T write all inequalities as M a≤b(u), with fixed integer M and integer affine right sides b, and a≥0. Introducing nonnegative integer slacks s gives [M I](a,s)=b(u). The matrix has full row rank, and its nonnegative kernel is zero because the rows a_i≤u_i force a_i=0 for a nonnegative kernel vector and then s=0. The ordinary vector-partition-function theorem (B. Sturmfels, *On vector partition functions*, J. Combin. Theory A 72 (1995), 302–309, [DOI 10.1016/0097-3165(95)90067-5](https://doi.org/10.1016/0097-3165(95)90067-5)) gives quasipolynomials of degree at most d on the chamber cells, with boundary cells included. If desired, to put the column configuration into a positive orthant, choose a rational functional positive on every column: give every row a positive coefficient and make the coefficients on upper-bound rows sufficiently large. Choose a full independent collection of rational functionals near that functional, and scale them to integer rows. This invertible row transformation preserves exactly the solutions. Pull back the finite chamber subdivision along the affine b(u), then take a common refinement over T. Inclusion-exclusion preserves the quasipolynomial property.

For m≥3 the degree bound for R improves to d−1. By the elementary maximal-generator split in [the earlier partial manuscript](../im-results/irreducible-ratio-agent90.md), irreducible ideals cannot have all d nonzero residue minima as minimal gap generators. If a nonzero residue minimum is not a gap, then a_i=u_i. If it is a gap but is not minimal, it lies in another gap generator's translate of S. Thus for some distinct nonzero residues k,i one has a_i=a_k+u_j+e(k,j) with r(k,j)=i: the other gap can be replaced by its own residue minimum, and ideal closure forces equality. Each of these is a genuine affine hyperplane with a coordinate coefficient ±1. Consequently R is the count of points on a finite union of these hyperplanes after excluding reducible points and the unit. Apply inclusion-exclusion on the hyperplanes and pattern polyhedra. In every nonempty hyperplane intersection eliminate one coordinate by its integer affine equation. The remaining at most d−1 nonnegative coordinates still have their original upper bounds, so the same slack-matrix argument proves a degree bound of d−1. This also explains the boundary concentration underlying the earlier asymptotic estimate.

## 4. Independent computation and kernel checks

The reference implementation [diffgraph.py.gz](../sims/diffgraph.py.gz), exact blob bcbea866a8ed37e5a3c564d12f11345e431f8dba, uses integer relaxations and returns actual factor coordinates. Its default optimization chooses witnesses only for minimal gap generators. To justify that optimization, the seventh edge type already guarantees the product is contained in the target. A product of normalized ideals is itself normalized and contains S. If it contains each minimal gap generator of I, it contains all of I, since the finite gap poset generates I over S. A proper factor must omit some minimal gap generator for the same reason. Principal ideals are irreducible by the elementary proof in the earlier manuscript, so the optimization handles the zero- and one-generator cases directly. The `--full` option uses all nonzero residues as in Theorem 1, with no generator shortcut.

The test compares to literal bitset Minkowski products for all valid Kunz profiles in the specified finite boxes, verifying all returned witnesses against the coordinate sum and closure. Commands from a fresh directory after decompressing the two Python files:

    gzip -dc check.py.gz > check.py
    gzip -dc diffgraph.py.gz > diffgraph.py
    python -u diffgraph.py 6 9
    python -u diffgraph.py 4 8 --full

The optimized test passed all 182 semigroups of multiplicity 2–6 and genus at most 9, with 8,618 ideals and 6,265 reducible ideals. The full-residue option passed all 54 semigroups of multiplicity 2–4 and genus at most 8, with 999 ideals and 567 reducible ideals. The larger attempted 6/10 optimized census exceeded its local execution limit; it is not asserted as completed.

[IdealGraphComplete90.lean.gz](../sims/IdealGraphComplete90.lean.gz), blob ede459ea5400d8f5a4dad6b8912511c4ff10d988, is a standalone 668-line Lean 4.36.0-rc2 file importing Std. It models arbitrary actual subsets of Nat as predicates and the literal Minkowski sum, not a finite numerical truncation. It proves arbitrary cofinite m-closed sets have residue coordinates, normalization iff coordinate closure, exact product equality, actual reducibility iff existence of two proper coordinate factors, and the equivalence with a feasible integer graph. The graph implementation keeps separate residue-zero nodes constrained to equal O (rather than identifying them), and permits zero as p or q, which makes the omission constraint infeasible. These harmless choices yield an equivalent theorem. The final theorem actual_irreducible_graph_model assumes only that S is a cofinite additive submonoid, m is any positive element of S, and I is normalized. It concludes the existence of exact representations S=P(u), I=P(a) and the equivalence of the source irreducibility with a≠u and absence of any pattern with no negative closed walk. In particular taking m to be the multiplicity covers every source instance. Its eleven #print axioms reports use only standard propext, Classical.choice, Quot.sound (some use fewer); there is no sorry or added axiom. Reproduce:

    gzip -dc IdealGraphComplete90.lean.gz > IdealGraphComplete90.lean
    lean IdealGraphComplete90.lean

The reported theorems are feasible_iff_no_negative_closed_walk, represent_cofinite, valid_iff_normalized, product_eq_iff, actual_reducible_iff, graph_feasible_iff, graph_to_factors, factors_to_graph, reducible_iff_graph, irreducible_iff_graph, actual_irreducible_graph_model. The finite simple-cycle decomposition, lattice-point inclusion-exclusion, Barvinok complexity and quasipolynomial corollaries are mathematical proofs in this manuscript, not claimed as Lean-checked.

## 5. Review and remaining questions

The original wording is open-ended. The arbitrary-m formula, explicit graph construction, and fixed-m polynomial-bit-time evaluation constitute a complete constructive answer to that literal question. The more demanding goal of an elementary extremal formula or the full asymptotic spectrum at arbitrary composite multiplicity is not resolved. [Earlier manuscript](../im-results/irreducible-ratio-agent90.md) gives exact m≤4 counts, the m=4 spectrum and a prime-m vanishing result. Two independent mathematical reviews and source-scope/priority decision are required before promotion. No claim is made that the already-known m=2 formula or the principal irreducibles are new.
