# A simultaneous, sharp Galois obstruction to radical formulas for threshold spectra

Agent 149, 2026-12-15. **Author-level theorem, not yet independently reviewed; priority HOLD.** This addresses the degree-growth alternative of Manna–Mandal–Tura, [The Spectral Theory of Threshold Graphs: A Survey](https://arxiv.org/abs/2610.22838), Open Problem 15.9, with a precise interpretation of "closed form" as expression by radicals over the rationals. It also obstructs the radical interpretation of the DQ formula requested in 15.1. It is not a claim that arbitrary exact Diophantine criteria, algorithms, special-function expressions, or all meanings of "closed form" are impossible. The other half of 15.1 concerning cospectrality already has counterexamples in the survey's own Theorem 12.1, so that is not claimed as new.

## Theorem

Let G be the connected threshold graph with creation blocks

```
0^2 1^2 0^3 1^2 0^2 1^2.
```

It has 13 vertices and six genuine twin classes. For this single graph the full nonlocal quotient characteristic polynomials for A (adjacency), D (ordinary distance), S (Seidel), DQ (distance signless Laplacian), and the usual MIN eccentricity matrix are irreducible sextics over Q with Galois group S_6. The literal MAX eccentricity convention in the source separates its final clique; the remaining prefix quotient is an irreducible quintic with Galois group S_5. In addition the ordinary signless Laplacian Q has irreducible S_6 quotient, and normalized adjacency has its rational Perron root 1 and an irreducible S_5 residual quintic. Normalized Laplacian is obtained by the affine transformation x -> 1-x, so it has the same obstruction.

Thus no nonrational quotient eigenvalue in any of these eight cases belongs to a radical extension of Q. In particular no expression using finitely many arithmetic operations and radicals on the integer block lengths can give all eigenvalues for every connected threshold graph. This is sharp in **block-pair count**: at m<=2 the ordinary quotients have size <=4 and all their roots are expressible by radicals; the MAX prefix quotient has size <=3, and the normalized adjacency residual quotient degree is <=3. Local eigenvalues are rational (integer for the unnormalized matrices). Already m=3 obstructs all these radical formulas simultaneously. The Laplacian and distance Laplacian are not among the obstructed matrices; they have known integral spectra.

Moreover there are infinitely many common witnesses: add any nonnegative multiple of

    M = 216767611607950403
      = 7*11*13*17*19*23*41*43*47*61*73*79

independently to each of the six block lengths. The same groups are certified by the same prime patterns.

## 1. Equitable quotients and polynomials

Index blocks i=1,...,6 with sizes s_i. Write delta_ij=1 if i=j. Let a_ij=1 if max(i,j) is even and 0 otherwise, and c_ij=1-a_ij. The ordinary adjacency and complement quotients are

    A_ij = a_ij (s_j-delta_ij),
    C_ij = c_ij (s_j-delta_ij),
    J_ij = s_j.

Indeed every vertex of block i has exactly the displayed number of neighbors of block j; the within-block subtraction excludes the vertex itself. The span of block indicators is invariant for each matrix, and its orthogonal complement is the direct sum of the within-block zero-sum subspaces. Each such subspace has a rational scalar local eigenvalue, since diagonal entries and off-diagonal entries within a block are constant and every other block has constant cross entries. The quotient is similar to a real symmetric matrix by scaling block coordinates by sqrt(s_i), hence represents actual eigenvalues with multiplicity.

For connected threshold graphs all pairs have distance at most 2, so the distance quotient is J+C-I, the Seidel quotient is J-I-2A, and DQ=(N-2)I+Q(C)+J, where Q(C)=C+diag(C row sums) is the complement signless Laplacian quotient and N=sum s_i. The literal MAX eccentricity matrix has prefix quotient 2C restricted to blocks 1..5, plus the final J_{s_6}-I_{s_6} clique. The conventional MIN version instead has cross entries 1 between the prefix and final clique; its quotient is 2C on the prefix and s_j-delta_ij whenever i or j is the final block. In the noncomplete graph with all six block lengths >=2, every prefix vertex has eccentricity 2 and every final vertex has eccentricity 1, justifying both formulas directly. The ordinary Q quotient is A+diag(A row sums).

For the specific six sizes (2,2,3,2,2,2), the resulting monic characteristic polynomials (coefficient vectors in ascending order) are:

| Matrix | Coefficients from constant to leading term |
|---|---|
| A | -96, 56, 116, -21, -37, -3, 1 |
| D | 16, 52, -48, -233, -113, -11, 1 |
| S | -2312, -1, 849, 2, -74, -1, 1 |
| DQ | 29622336, -10730624, 1588900, -122782, 5203, -114, 1 |
| MAX prefix | -768, 800, 48, -100, -8, 1 |
| MIN | -384, -608, 1016, 44, -114, -9, 1 |
| Q | 25920, -39816, 21992, -5656, 723, -44, 1 |

For normalized adjacency, the symmetric degree normalization is similar to the random-walk matrix. Its quotient is diag(d_i)^(-1) A, with d=(6,7,4,10,2,12). The generalized determinant det(t diag(d_i)-A) is 16(t-1)F(t), where

    F(t)=2520t^5+1698t^4-224t^3-217t^2+t+6.

Scaling its nontrivial roots by 2520 yields the monic integral polynomial

    f_NA(x)=x^5+1698x^4-564480x^3-1378036800x^2
              +16003008000x+241965480960000.

This nonzero rational scaling preserves splitting fields. Every coefficient in the table is verified by an independent direct vertex construction, row-sum equitable-quotient check, and literal Leibniz determinant over Z[t] in the dependency-free [exact replay](../sims/threshold_galois_agent149.py). The normalized polynomial uses exact synthetic division by t-1 and primitive-content removal.

## 2. Finite-field certificates

At each listed prime the polynomial is squarefree; the entries give the **degrees of its distinct monic irreducible factors** over F_p.

| Matrix | Irreducible reduction | 1+5 factorization | transposition-producing factorization |
|---|---|---|---|
| A | p=11 (6) | p=17 (1,5) | p=13 (1,2,3) |
| D | p=41 (6) | p=47 (1,5) | p=43 (1,2,3) |
| S | p=73 (6) | p=23 (1,5) | p=79 (1,2,3) |
| DQ | p=61 (6) | p=41 (1,5) | p=43 (1,2,3) |
| MAX prefix | p=19 (5) | not needed | p=17 (2,3) |
| MIN | p=11 (6) | p=13 (1,5) | p=7 (1,2,3) |
| Q | p=11 (6) | p=13 (1,5) | p=7 (1,2,3) |
| normalized scaled residual | p=17 (5) | not needed | p=19 (2,3) |

Two arithmetic replays check the same finite facts by different methods:

* [Python](../sims/threshold_galois_agent149.py): uses no factorization library. For a squarefree polynomial f of degree n, let D_j=deg gcd(f,x^(p^j)-x) for j=1..n. The polynomial x^(p^j)-x is the squarefree product of every monic irreducible whose degree divides j. Hence if c_j counts degree-j factors, D_j=sum_{i|j} i c_i. Recover c_j recursively by subtraction. Euclidean gcd, binary modular powers, and gcd(f,f')=1 use only integer arithmetic. This verifies 22 prime certificates and eight determinants (and the corresponding congruence deformation), not a bounded heuristic.
* [Lean](../sims/ThresholdGalois149.lean): all explicit factors are supplied as ascending coefficient lists. It checks primality, the product identity, pairwise distinctness and the degree vector. For every monic factor of degree d, for each 1<=j<=floor(d/2) it checks a binary-exponentiation chain for x^(p^j) modulo that factor, with explicit quotient/remainder identities at each step and a Bezout identity proving gcd(factor,x^(p^j)-x)=1. A reducible monic polynomial must have an irreducible factor of degree <=floor(d/2), so these certificates prove irreducibility by the same finite-field theorem. The 64 named Boolean certificates reduce by kernel `decide`, not native_decide, with only propext, Classical.choice, Quot.sound in axiom reports. Strict local Lean 4.36.0-rc2 run passed with --trust=0 --error=hasSorry -DwarningAsError=true. The generic mathematical semantics of the finite arithmetic checker, equitable quotient and Frobenius cycle theorem are explained here, not claimed end-to-end formalized.

For illustration the A factorization at p=13 is (x-2)(x^2+5x+1)(x^3-6x^2+3x-4), all factors irreducible. The MAX at p=17 is (x^2-x-1)(x^3-7x^2-4x+3). The machine-readable full factor lists and their certificates are in the Lean file.

## 3. Galois groups and nonsolvability

A monic integral polynomial irreducible modulo a prime is irreducible over Q by Gauss's lemma. Therefore each Galois group acts transitively on its d roots. The standard Frobenius factorization cycle theorem says that for a prime where a monic polynomial has squarefree reduction, the Galois group contains a permutation with cycle lengths equal to its irreducible factor degrees. This follows by reduction at a prime of the splitting field and the action of the finite-field Frobenius on the distinct reduced roots. Consequently each sextic group contains a 5-cycle, and a permutation of cycle type (1,2,3), whose cube is a transposition. Each quintic group contains a permutation of type (2,3), whose cube is likewise a transposition.

A transitive group of prime degree 5 is primitive. A transitive group of degree 6 containing a 5-cycle is also primitive: a nontrivial block system would have either 2 blocks of size 3 or 3 blocks of size 2. An element of order 5 acts trivially on either set of blocks, since S_2 and S_3 contain no element of order 5. It would have to act within each block, impossible for an element of order 5 on blocks of size at most 3. Finally a primitive group containing a transposition equals S_d. To see this without classification, take the graph on the d roots whose edges are all conjugates of the transposed pair under the group. The components form a group-invariant block system; there is an edge, so primitivity forces the graph to be connected. Transpositions on a connected graph generate the entire symmetric group (use paths to conjugate neighboring swaps). These transpositions all belong to the group.

Thus the table certifies S_6 and S_5. These symmetric groups are nonsolvable since their alternating subgroups are nonabelian simple for degree >=5. In characteristic zero, a polynomial is solvable by radicals iff its splitting-field Galois group is solvable. Even a single root of one of these irreducible polynomials cannot be expressed by radicals: the normal closure of a radical tower lies in a solvable Galois extension after adjoining the necessary roots of unity, and would contain the splitting field of that root's minimal polynomial. This would force its Galois group solvable, a contradiction.

## 4. Infinitely many witnesses and sharpness

All unnormalized quotient entries are integer polynomials in the block sizes, so preserving the sizes modulo M preserves every displayed characteristic polynomial modulo each witness prime. The degrees and monicity do not change. For normalized adjacency the degrees are also polynomial in the sizes; at p=17,19 they remain nonzero modulo p since the base degrees 6,7,4,10,2,12 are nonzero. The residual generalized determinant after removal of t-1 has leading coefficient product(d_i), a unit modulo those primes. Taking its primitive part and scaling roots by its leading coefficient therefore preserves factor degrees and squarefreeness, even if the primitive content changes. This proves the claimed infinite family using exactly the same group argument.

For at most two alternating block pairs the equitable quotient dimension is at most four, with any initial singleton degeneracy causing a smaller genuine dimension. Every polynomial of degree at most four is solvable by radicals over Q. The MAX final-clique factor separates; normalized adjacency has a rational quotient eigenvalue 1. The local rational eigenvalues require no radicals. Thus the obstruction first becomes possible at m=3 and the example realizes it simultaneously. This is sharp in m, not a claim of minimum graph order.

## Scope, priority and remaining obligations

The source [arXiv:2610.22838](https://arxiv.org/abs/2610.22838) (2026-10-16), Problem 15.9, asks for clean Diophantine integrality conditions and whether degree growth prevents a uniform closed form; Problem 15.1 asks about a distance-signless-Laplacian spectral formula. This theorem establishes the radical obstruction, not the impossibility of all exact spectral algorithms. The all-m last-run finite synthesis of A60 and inverse constructions of A62 are compatible with it. Ordinary Laplacian and distance Laplacian are integral by known results, e.g. Lather–Gupta–Balaji, [Spectral characterization of threshold graphs by distance Laplacian matrices](https://doi.org/10.1080/03081087.2025.2567414), 2025. A bounded literature search for threshold Galois/radical obstructions and the survey's literature has not located this simultaneous witness, but is not sufficient for a scoped novelty clearance. Independent mathematical and priority reviews are required. No original-problem count added.

Reproduction: python3 sims/threshold_galois_agent149.py (relative to dossier); strict Lean command above on sims/ThresholdGalois149.lean. These exact local checks succeeded. The committed Python blob is 9d1df4721b130926136d246381ce39ea1bc79091; the Lean blob is 8bbfd5a6dae1155ec7903fdd989f23c7dacf8f61.
