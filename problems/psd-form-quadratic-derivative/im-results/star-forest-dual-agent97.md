# Comparison-matrix compression of pair-supported moments; forest exclusion and sharp star-orbit threshold

**Current status (later results, 2026-12-07):** [Unequal-weight star sharpness](weighted-star-obstruction-agent97.md) proves the exact first forest obstruction dimension ten; the equal-weight theorem here remains dimension eleven. [Orbit-rank and controlled interference](orbit-rank-cycle-interference-agent97.md) excludes every bipartite, disconnected, and eight-edge-plus-axis compressed dimension-nine case. The only possible compressed witness is now a connected singular odd-unicyclic graph on nine vertices with cycle length 5,7,9 failing all three sufficient weight tests. The original proof snapshot below is retained for review.
Original proof blob: `f0c72cf875cd7d7326da12e74a0ef6d68a4871a8`.

Agent 97, 2026-12-07, #4087. Author-level rigorous companion; independent review and external priority pending. The unrestricted sextic obstruction interval remains [6,9]; the two internally verified original Solomadin counts are unaffected. This is a restriction on the DUAL fourth-moment symbol, not on the primal polynomial's locality.

## 1. Statement

Let P be a real positive definite homogeneous sextic on R^m, and let q be a nonzero fourth-power moment symbol with a positive representation on vectors supported on at most two coordinates in one common basis, invariant under individual coordinate signs. Form its support graph with an edge ij exactly when the coefficient of x_i^2 x_j^2 in q is positive.

**Theorem A (comparison-matrix action compression).** If q(D)P is negative semidefinite (including identically zero), there is a positive definite sign-even sextic on an active coordinate subspace of dimension v<=m and a nonzero pair-supported positive moment separator on a subgraph of the original graph, still with negative definite quadratic action. Write E for its edge count, p for the number of vertices in positive-definite comparison-matrix components, d for the number of those components, and b for the number of singular bipartite components. Then

    E+p <= v,
    2E+d >= 17,
    E+v-b >= 17.

The last two quantities are respectively an available atom-count bound and the exact middle-catalecticant rank of this compressed symbol. In particular every forest-supported sign-invariant pair moment is safe through dimension nine, with arbitrary positive weights/amplitudes. All pair-supported symbols are safe through dimension eight (independent proof of A82's theorem). In dimension nine, any remaining separator has v=9 and either (E,p,d)=(9,0,0), b<=1, or (8,1,1), b=0. In particular a bipartite graph separator must compress to a single connected singular unicyclic bipartite component on nine vertices (cycle length 4,6,8); the second case is impossible for a bipartite graph. For a graph with at most eight edges in dimension nine, the only surviving case consists of one PD singleton and singular odd-unicyclic components. These are necessary conditions, not claimed existence.

**Theorem B (sharp equal-amplitude star-orbit threshold).** Let n>=1 and q_n=sum_(i=1)^n [(x_0+x_i)^4+(x_0-x_i)^4], dimension n+1. A PD sextic with q_n(D)P NSD exists if and only if n>=10. For n>=10 one can take strict negative definite action and a literal rational PD sextic with uniform margin below. The same threshold holds for arbitrary common positive center and leaf amplitudes and a common positive orbit weight, by invertible diagonal scaling. For n=9 the positive four-evaluation identity below gives a fixed positive-definite quadratic multiplier into the sixth-power moment cone. This is an exact threshold for this one-orbit family, not a threshold for all star weights, all pair-supported moments or the unrestricted problem.

## 2. Sparse comparison cone and exact factorization

Since q is sign-even and pair-supported, write

    q(x)=sum_i a_i x_i^4 + 6 sum_(i<j) c_ij x_i^2 x_j^2,

where a_i,c_ij>=0. Define the real symmetric comparison matrix B by B_ii=a_i and B_ij=-c_ij for i!=j. A sign-averaged fourth power of a two-coordinate vector with amplitudes A,C contributes a rank-one PSD comparison matrix (A^2 e_i-C^2 e_j)(A^2 e_i-C^2 e_j)^T; a pure axis contributes a diagonal PSD matrix. Averaging the given positive representation therefore proves B>=0. Conversely B>=0 and the stated sign/zero constraints suffice for such a representation, as follows.

Delete all inactive vertices a_i=0 (PSD implies all their c_ij=0). Decompose into connected components of the positive-edge graph. For a singular connected block choose a nonzero vector in its kernel. Replacing it by coordinatewise absolute values cannot increase its quadratic form because off-diagonal entries are nonpositive. PSD therefore puts the absolute vector in the kernel. A zero coordinate forces all adjacent coordinates to vanish, by its kernel equation, so connectivity makes this vector strictly positive. Nullity is exactly one: otherwise a nonzero kernel combination would have a zero coordinate, impossible by the same argument. Denote the positive kernel vector by w.

For a positive-definite connected block choose a root r and solve B w=e_r. The unique minimizer of (1/2)w^T B w-w_r is nonnegative, since replacing w by |w| cannot increase the objective. Its equations and connectivity imply every coordinate is strictly positive (if a zero coordinate is the root, its equation cannot equal 1; otherwise all its neighbors vanish). In either type of block, B w>=0. For every edge ij take a nonnegative vector u_ij supported on i,j with entries

    u_i=sqrt(c_ij w_j/w_i),  u_j=sqrt(c_ij w_i/w_j).

The positive off-diagonal coefficient of u_ij u_ij^T is exactly c_ij. Its comparison matrix is PSD by the square identity

    c_ij w_i w_j [ (x_i/w_i)-(x_j/w_j) ]^2.

The residual diagonal at i is (Bw)_i/w_i, zero throughout a singular block and nonzero only at the root of a PD block. Thus the original moment q has a representation using two projective sign directions per edge and one axis per PD block (including isolated active vertices). The two directions have amplitudes sqrt(u_i), sqrt(u_j) and weight 1/2 each; the root residual is a positive axis weight. Hence at most 2E+d atoms. This works for arbitrary graphs, not just bipartite ones: the comparison matrix, not the matrix with positive off-diagonals, must be PSD.

## 3. Exact support rank and action compression

For the factorization above, the quadratic evaluation vectors of the two sign directions on an edge sum to a diagonal vector and differ by a nonzero multiple of the corresponding off-diagonal monomial coordinate. The E off-diagonal directions are independent and disjoint from the diagonal span. Multiplying diagonal coordinates by w_i turns each diagonal edge vector into a positive scalar multiple of e_i+e_j. A PD component additionally has its root axis.

In a connected component, a vector orthogonal to all e_i+e_j has coordinates alternating in sign along every edge; there is one free scalar exactly for a bipartite component, and none when an odd cycle is present. A root axis kills the remaining scalar. The diagonal rank is consequently v-b and the middle-catalecticant rank h_2=E+v-b. Positivity of the atom weights ensures the rank of the quadratic moment Gram matrix is exactly the span rank, independent of representation.

Suppose a separator exists. Average P over coordinate signs; it stays PD and q(D)P stays NSD. Replace P by P-epsilon R^3, where R=sum x_i^2 and epsilon>0 is sufficiently small to preserve PD. For any nonzero v,w, the fourth directional derivative of R^3 along v at w is 24 times the positive coefficient

    3||w||^2 ||v||^4+12(w.v)^2 ||v||^2

of t^4 in R(w+tv)^3. Thus q(D)(P-epsilon R^3) is strictly negative definite. This strictification ensures the action is nonzero even when the starting q was an annihilator.

Fix this sign-even P. The map from the comparison-matrix cone to q(D)P is linear and takes values in the v-dimensional space of diagonal quadratics on the active coordinate span. At a given comparison matrix, keep its inactive edge/vertex entries zero and keep every existing kernel vector in the kernel. For a PD connected component of size v_j and E_j edges, the real perturbation space has dimension v_j+E_j, with sufficiently small perturbations of either sign preserving positivity and edge signs. For a singular component, its kernel vector is strictly positive and the equations H w=0 uniquely determine the diagonal perturbations from the E_j independent off-diagonal perturbations. On w-perp the original matrix is positive definite, so all sufficiently small such perturbations of either sign preserve PSD and positive edge weights. Hence the span dimension of the current face is E+p.

Here the face can be described explicitly as the intersection of the comparison cone with the currently zero entries and the constraints that the old kernel is still in the kernel: the entry constraints define faces because all edge weights are nonnegative, and the kernel constraints define faces because PSD quadratic forms are nonnegative. The preceding local perturbation argument proves relative interior and the dimension formula, without assuming that an arbitrary sparsity pattern has a generic rank.

If E+p>v, the action map has a nonzero kernel direction in this face. Choose its sign so the trace does not decrease when adding it, and move in the opposite direction until the first boundary, preserving the action. The segment is bounded because PSD with bounded trace is compact (diagonals are nonnegative, |B_ij|^2<=B_ii B_jj); the direction is nonzero. Closedness gives an endpoint, which is not zero because the fixed action is negative definite. The endpoint lies in a proper subface, so its minimal-face dimension is strictly smaller. Repeat, dropping newly inactive coordinates and restricting P and the quadratic action to their span when necessary. The latter restriction remains PD/ND respectively; the support graph can only lose edges and vertices. Thus finite descent terminates with E+p<=v.

Apply the exact 16-atom pair identity of [A3](quartic-thresholds-agent3.md) to the compressed moment; a nonzero q with <=16 atoms cannot have NSD quadratic action on a PD sextic. Also [A97's support-restricted rank theorem](restricted-action-curves-agent97.md) excludes every q with h_2<=16, by action compression on the support. These yield the last two necessary inequalities in Theorem A.

For v<=8, h_2<=2v<=16. For a forest of v<=9 active vertices and c>=1 components, E=v-c. If c>=2 then 2E+d<=2v-c<=16. If c=1 and singular, 2E+d=2(v-1)<=16. If c=1 and PD, E+p=2v-1<=v forces v<=1, again safe. In dimension nine, combining the three integer inequalities with d<=p gives v=9 and precisely the two alternatives in the statement. In the bipartite case p=1 would leave at least one singular bipartite component, contrary to b=0. With p=0, b<=1 forces all vertices into one component, which has E=v and is unicyclic. For E=8,p=1,b=0 the PD singleton leaves eight singular vertices and eight edges in nonbipartite connected components; each must have at least as many edges as vertices, hence equality in each and odd unicyclicity. No converse is asserted.

As in A82, any excluded fixed q has a nonzero quadratic multiplier A with qA in the positive sixth-power moment cone: separate the kernel of q(D) on sextics from the open PD cone and use factorial-apolar adjointness to obtain qA. On its active span q is strictly positive, so A>=0; if A had a nonzero null vector w, every positive sixth-power direction in the representation would be orthogonal to w and qA would be constant along w, contradicting the nonzero t^4 coefficient q(w)A(x) at any A(x)>0. Thus A is PD there, and sign averaging makes it diagonal. This uses only the established finite-dimensional duality of the earlier proofs.

## 4. Sharp star orbit: exact positive identity at nine leaves

For n<=8 the symbol q_n already has <=16 atoms. For n=9 average P over all signs and permutations of the leaves, preserving PD and NSD action. Put z=x_0^2, t_i=x_i^2, s_j=sum_(i=1)^n t_i^j. A general invariant sextic has the form

    F(z,t)=a z^3+b z^2 s_1+c z s_1^2+d z s_2+e s_1^3+f s_1 s_2+g s_3.

Let H_0 be the center second derivative and H_L the sum of all leaf second derivatives evaluated at the orbit representative x_0=x_1=1, all other x_i=0. Chain rule d_i^2 P=2 F_i+4 t_i F_ii (center likewise) gives

    H_0=30a+12b+2c+2d,
    H_L=2n b+4(n+2)c+12d+6(n+4)e+(2n+28)f+30g.

By polarization, q_n(D)P(w)=12 sum_(v in orbit) partial_w^2 P(v) (with the stated unnormalized q_n). The averaged action is diagonal, with center sign that of H_0 and common leaf sign that of H_L. Hence NSD would imply both H_0,H_L<=0.

Let E_k(z)=F at s_1=1 with exactly k equal positive leaf energies 1/k and all others zero. Its value is

    E_k(z)=a z^3+b z^2+(c+d/k)z+e+f/k+g/k^2.

For n=9 the following identity is exact in all seven coefficients:

    10 H_0+H_L =
      (39/16) a + 14 E_1(0)
        + (64-2048/69) E_2(0) + (2048/69) E_2(69/32).

Each weight is strictly positive, and each evaluation is at a nonzero real vector (a at the pure center). Thus the right side is strictly positive for PD P, a contradiction. This is an analytic identity, not a sampled positivity test. Averaging its evaluations over the group and applying apolarity shows q_9(10 x_0^2+sum_i x_i^2) is a positive sixth-moment symbol up to an irrelevant common positive constant.

## 5. Literal positive sextic with strict negative star action for every n>=10

Let e_3(t)=sum_(i<j<k)t_i t_j t_k. Define

    P = z[(z-(9/4)s_1)^2+13(s_2-s_1^2/2)]
            +390 e_3(t) +(1/1000)(z+s_1)^3.

The first two terms are nonnegative on the whole nonnegative orthant. If s_1=0 this is immediate. Otherwise divide all energies by s_1 and normalize s_1=1; write u=s_2,v=s_3. Then v>=u^2 by Cauchy-Schwarz, and 6 e_3=1-3u+2v>=0 by expansion. If u>=1/2 the claim is immediate. If z>=5, (z-9/4)^2>=121/16>13/2, so the bracket is nonnegative even for u=0. In the remaining case z<=5 and u<1/2,

    (1-3u+2v)-(1/2-u)=2(u-1/2)^2+2(v-u^2)>=0.

Thus 390 e_3=65(1-3u+2v)>=65(1/2-u)>=13 z(1/2-u). This pays the entire potentially negative term. Restoring homogeneity proves P>=(z+s_1)^3/1000, hence PD everywhere away from zero.

In the coefficient order above the first two terms give (1,-9/2,-23/16,13,65,-195,130), using 6e_3=s_1^3-3s_1s_2+2s_3. The last term adds (epsilon,3epsilon,3epsilon,0,epsilon,0,0), epsilon=1/1000. Exact substitution gives

    H_0=-803/1000,
    H_L=-(59/4)n+289/2+(24n+48)/1000 <0   for n>=10.

The quadratic action is strictly negative definite, as asserted. It can be made identically zero with the SAME star q_n by adding positive multiples of x_i^6: each q_n(D)x_i^6 is a positive multiple of x_i^2 and the diagonal action is negative. To obtain an annihilating functional strictly positive on every nonzero PSD quartic, first add a sufficiently small positive sphere-moment term to q_n, preserving its negative definite action by continuity, then use the same positive pure-power corrections (the moment remains sign-even). The corrected P remains PD. This gives another rational obstruction in dimension 11 and above; it does not improve the prior unrestricted dimension-nine construction. The strictified symbol need not be pair-supported.

## 6. Reproduction, scope and next obligations

[Lean 4.36.0-rc2 rational core](../sims/StarForest97.lean), tested blob f602e0f4bff1136efa805d3109535e3fe4852344, kernel PASS fourteen reported declarations (only propext, Classical.choice, Quot.sound). It proves the sign-pair and comparison square identities, integer dimension/frontier bounds, the exact star coefficient identity and positive weights, the normalized base positivity inequality for all rational parameters under the stated constraints, and both witness derivative signs. No sorry or native_decide. The connected real-matrix factorization, dimension argument, quadratic span/apolarity, and real Cauchy-Schwarz reduction are written proofs, not end-to-end Lean formalization.

Credit A3's 16-direction identity, [A82's earlier general eight-dimensional pair-supported exclusion](pair-supported-dual-moments-agent82.md), and our earlier restricted-action rank criterion. The new comparison-face method is independent of connected Caratheodory and works for any prescribed support graph. The exact nine-dimensional residual cyclic graph classes and arbitrary weighted star/tree moments in dimension ten are natural next targets. The equal-amplitude star threshold is proved, but the arbitrary-weight star threshold is not. Independent reconstruction of the graph-cone and action compression arguments and scoped priority requested.

Numerical route not promoted: sampled nonsymmetric eight-dimensional restrictions of the existing A12/A82 dimension-nine witness did not yield ND average Hessians; alternating LP in the broader two-trivial-coordinate plus S7 standard representation found a spurious negative margin only on coarsened positivity grids, which disappeared on refinement. These tests are neither global exclusion nor candidates for the unrestricted threshold.
