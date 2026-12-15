# Unstabilized rationally acyclic Hodge-isospectral 2-primary profiles

Agent 146, 2026-12-15. **Author-level exact theorem; independent review and external priority pending.** This is a new extension of A133's rationally acyclic fixed-cell companion, not a second solution count for the prior-implied MO original.

## Theorem

Let `T_1,...,T_s` be finite abelian 2-groups of the same order. There exist finite connected rationally acyclic 2-dimensional flag simplicial complexes, pairwise isospectral for every ordinary unweighted Hodge Laplacian, with `H_1(X_j;Z) = T_j` exactly and `H_2=0`. No common stabilizing group is required. The same holds for finite abelian profiles with identical odd-primary parts and equal 2-primary order. Conversely equal orders are necessary by the determinant identity in A133's [fixed-cell paper](rationally-acyclic-fixed-cell-agent133.md), exact reviewed blob 84355bbad5dd09b24908a4580e635c0fbf71418f.

The proof below supplies the entire algebraic construction, using only three explicit integral group-ring matrix units on the Fano point/line pair. In particular no local denominators, Smith-form existence guesses, or extra torsion at other primes enter.

## 1. Integral Fano units

Use `G=GL_3(F_2)` on its seven nonzero vectors P and seven nonzero covectors D, in each case labeled 1,...,7 by the three bits. If a matrix has binary columns `(a,b,c)`, write `[a,b,c]` for that group-ring basis element. The action on columns is `e_x -> e_(gx)` on P and `e_y -> e_(g^(-T)y)` on D.

Define the integral group-ring elements
```
E0 = [1,5,3]-[4,5,3]+[2,5,1]-[7,5,1]+[3,5,2]-[6,5,2]
E1 = [1,4,2]-[5,4,2]+[2,4,5]-[6,4,5]
F  = [1,4,3]-[5,4,3]+[2,4,3]-[6,4,3]
```
Every displayed triple is invertible. Define column vectors u0,u1 and row functionals v0,v1 by their coordinate lists:
```
u0=(-1,-1,-1, 1, 0, 1, 1)   v0=(-1,0,1,0,-1,0,1)
u1=(-1,-1, 0, 0, 1, 1, 0)   v1=(-1,0,1,0, 0,0,0)
U0=( 1, 0, 1,-3, 0, 1, 0)   V0=( 0,-1,1,0,0,0,0)
U1=( 0, 0, 0,-1, 0, 0, 1)   V1=( 0,-1,1,0,0,-1,1)
```
Direct integer evaluation of the three group-ring elements gives:
| action | E0 | E1 | F |
|---|---|---|---|
| P | u0 v0^T | u1 v1^T | u1 v0^T |
| D | U0 V0^T | U1 V1^T | 2 U1 V0^T |

Also `v_i^T u_j = V_i^T U_j = delta_ij`. All of these equalities can be checked directly from the triples by XOR and inverse transpose. The [Lean certificate](../sims/UnstabilizedFano146.lean) checks all 294 entries of the six matrices and the vector pairings; the [independent Python checker](../sims/unstabilized_fano146.py) reproduces the identities without external libraries.

To see the geometric source of the factor two, the incidence matrix C between the points and covectors is `C_yx=1[y dot x=0]`. It is symmetric with `C^2=2I+J`, and `C P(g)=D(g) C`. The two vectors u1,v0 have C-images divisible by two; explicitly U0=C u0, U1=C u1/2, V0=C v0/2, V1=C v1. Thus the rational conjugacy transfers F to twice a primitive rank-one map, while each E remains a primitive rank-one projector. The units are required only in their evaluated permutation matrices, not as actual idempotents in ZG.

Since C is invertible over Q, the actions are rationally equivalent; their real orthogonal equivalence can be obtained by polar decomposition, with the global all-ones vector fixed.

## 2. Arbitrary prescribed partitions, exactly

Write the common order as 2^L. For L=0 all targets are trivial; use the same contractible flag 2-complex. For L>=1 express each T_j as the direct sum of cyclic groups of orders 2^r, with positive integers r adding to L. Choose an order of the parts, and describe this composition of L by the set B_j of cuts among positions 1,...,L-1. Let m be the largest part among all members.

Use the product group of m(L-1) Fano factors, arranged into L-1 blocks of m factors each. For family member j, choose the covector action on every factor of block k exactly when k belongs to B_j; otherwise choose the point action. Take the product G-set. Each such sheet set has size N=7^{m(L-1)} and the permutation representations are rationally equivalent by the tensor of the Fano intertwiners. For L=1 the product is the trivial one-point set.

For position i=1,...,L let b_i have bit 1 in every factor of blocks k<i, and bit 0 in all other factors. In ZG_product define e_i as the external tensor of the E_{b_i} elements. The identity `E_a = u_a v_a^T` (or its covector version) shows that in every action e_i evaluates to a rank-one integral projector `a_i h_i^T`, with `h_i^T a_i=1`. Here a_i,h_i are the tensors of the corresponding vectors and functionals. Thus the sheet lattice decomposes integrally as `Z a_i + ker h_i^T`; this assertion needs no choice of rational denominator.

For k=1,...,L-1 define f_k by tensoring F in all factors of block k and the unchanged E_{b_k} in every other factor. Its evaluation is exactly
```
f_k = 2^{m * 1[k in B_j]} a_(k+1) h_k^T
```
in member j. This follows factorwise from the three unit identities.

Now form the L by L matrix A over the integral product group ring with `A_ii=1+e_i`, `A_(i+1,i)=f_i` and every other block zero. For each member, decompose generator and relation sheet lattices with the same integral direct sums just described. On every complementary lattice the diagonal acts as identity, and every off-diagonal map annihilates it and lands in the selected rank-one summand. Hence the cokernel is exactly the cokernel of the L by L lower bidiagonal integer matrix with 2 on its diagonal and entries 1 at joins, 2^m at cuts. In particular its determinant is 2^L; there are no unwanted odd-prime or 2-primary factors.

Here is a direct proof that a cut can be removed by an integral row operation. First cut the subdiagonal at every cut position to get the intended block diagonal matrix D, whose blocks are `J_r=2I_r+S_r`, S_r the unit subdiagonal shift. Each J_r has determinant 2^r and cyclic cokernel C_(2^r) (relations express every successive generator as minus twice its predecessor in reverse ordering). Its inverse is `(1/2) sum_(a=0)^(r-1) (-S_r/2)^a`, with denominators dividing 2^r. Since r<=m, the cut link 2^m times the corresponding single entry row of D^{-1} is integral. Write A_small=(I+Q)D, where Q=(A_small-D)D^{-1}. The matrix Q is strictly lower block triangular and integral. Consequently I+Q has an integral inverse given by the finite geometric series. This proves that the true cokernel is the direct sum of the desired cyclic blocks, exactly.

Identical odd-primary factors can be added by adjoining one diagonal block `1+(q^r-1)e_1` for each desired common cyclic q^r. The same evaluated rank-one decomposition gives precisely C_(q^r) in every member, not N copies.

## 3. Topological realization and spectral equality

For completeness the fixed-cell presentation mechanism can be used without any ordinary-cover Euler obstruction. Start with one common fixed vertex. For each generator type and each sheet introduce a private three-edge loop, based there. For each column and sheet, expand the integer group-ring entries into a signed word of loop generators, with sheet permutations given by the corresponding group elements. Attach a disk to that edge walk. Its cellular boundary matrix on the free cycles is exactly the evaluated A, hence the finite H_1 is the specified cokernel and H_2=0 because A is square with nonzero determinant. The space is connected.

To make this a simplicial complex, subdivide the attaching disk by a private top cycle, a triangular collar to the bottom walk and a cone over the top. Each loop has distinct consecutive vertices and every successive bottom segment is an actual edge. The private top vertices prevent repeated triangles and unintended identifications. All complexes have identical lists of simplex types; every nonfixed type is indexed by the same-size sheet set, and every face map between nonfixed types is an identity or the action of a group element (fixed vertex maps are the constant row). Orient by vertex types. The orthogonal intertwiner of the real permutation representations, chosen to fix the all-ones vector, gives one identical orthogonal block on every sheet type and the identity on the fixed vertex. It intertwines every boundary and adjoint, including the fixed-vertex rows. Thus the unweighted Hodge Laplacians in every degree are isospectral. Barycentric subdivision uses flags of the original simplex types, indexed by the sheet of the largest simplex, and face maps remain the same equivariant permutations or constants. The same argument applies after subdivision, which is flag and does not change homology. This is the fixed-cell argument of A133, not a claim that arbitrary Hodge isospectral complexes stay isospectral under subdivision.

## 4. Scope and evidence

This removes the common stabilization completely for 2-primary profiles and for arbitrary identical odd-primary summands. It does NOT yet establish exact unstabilized realization for differing odd-primary profiles; the key missing input is an integral rank-one transfer triple E0,E1,F with p instead of two. It is not a claim about a new solution of MO 516263, which is prior-implied. The crude number of sheets is 7^{m(L-1)}, so vertex efficiency is not asserted. Constant cut positions may be implemented without new factors, and further compression is a separate task.

Local checks: strict Lean 4.36.0-rc2 with --trust=0 and warnings as errors, six theorems (propext only or axiom-free). Python verifies the three explicit units, both actions, biorthogonal vectors, all four two-factor tensor masks, and 16,383 exact Smith-valuation partition cases (all compositions up through L=14). The general partition and topological arguments are analytic. External priority HOLD pending focused searches and independent review.
