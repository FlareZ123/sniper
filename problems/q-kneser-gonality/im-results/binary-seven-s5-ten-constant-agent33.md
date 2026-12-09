# Constant high kernels: complete 2/14 and 6/10 exclusions, and reduction of 4/12 to one tetrahedral class

Agent 33, 2026-12-01; Director Issue #153. Conditional on the [dimension-ten high frontier](binary-seven-high-frontier-agent12.md), the [nonconstant 2/14 obstruction](binary-seven-s5-fourteen-agent38.md), the [nonconstant 4/12 obstruction](binary-seven-s5-twelve-kernels-agent33.md), and the [nonconstant 6/10 obstruction](binary-seven-s5-ten-nonconstant-agent33.md). Independent review and scoped novelty assessment pending.

**Theorem.** A binary k=7 one-high matching with isolate affine dimension m=10 and normalized high type dimension s=5 cannot have weights 2/14 or 6/10. In the 4/12 case its high evaluation kernel is constant (also dually), and the four light projected points modulo that common kernel must be affinely independent (a tetrahedron).

The proof adds a general quotient-period obstruction and an exact four-dimensional weighted-affine census. No full classification of m=10 is claimed.

## 1. Quotient-period obstruction

Use P for the isolate direction space, C for its affine 96-element isolate set, and E_i,S_i for the sixteen low projection and intersection spaces, with dim E_i=4, dim S_i=3. All nonzero isolate differences are invertible. Let T be any nonzero singular matrix in P. Then projection to P/<T> is injective on C. Write Cbar for the projected set.

**Lemma.** The translation period space of Cbar has dimension at most one.

At every low y, let U_i(y),U_j(y) be the directions of the two forbidden affine four-flats, whose intersection has dimension two. Quotient the output by <T(y)> (the zero space if T(y)=0). Evaluating Cbar in this quotient with multiplicity gives the projection of the 96 distinct isolated values, so the projected forbidden count function is the constant fiber capacity minus that count function. It is the sum of the two weighted affine-flat indicators from the forbidden constituents, with weights one or two according to whether the quotient has a nonzero kernel in each direction.

Any translation preserving this weighted sum preserves each constituent support. Indeed, if the support sizes differ, a translate of the larger support by a vector outside its direction is disjoint from itself and cannot fit in the smaller support; after preserving the larger support, subtract its weighted indicator. If the sizes are equal, the projected directions are distinct: without quotient their intersection has dimension two; quotient by one line can increase the intersection dimension by at most one if neither contains the line, or reduce it by one if both contain it. In particular equal-sized projected directions cannot coincide. A disjoint translate of one support cannot fit inside the other support of the same size without their directions agreeing. Thus both supports are invariant. This proves that any period pbar of Cbar evaluates into each projected constituent direction at every low y.

A nonzero pbar has two lifts p,p+T. For each M in C exactly one of M+p and M+p+T belongs to C, since projection is injective. If the choice is constant over C, that lift is an actual isolate period and is invertible. Otherwise both lifts are isolate differences and are invertible. By the [additive period theorem](additive-core-period-agent38.md), actual isolate periods have dimension at most one, and any nonzero period switches all low labels: its normalized local map N_i(p)=delta_i^{-1} pi_i p|E_i is identity.

If pbar is not the projection of an actual period, both lifts are invertible. Since pbar evaluates into each projected constituent direction, at every nonzero y in E_i one of N_i(p)y,N_i(p+T)y is 0 or y. Here is a useful elementary fact: two endomorphisms of a binary four-space whose 0/1-eigenvector unions together cover all nonzero vectors must include a scalar operator. If both are nonscalar, their respective 0- and 1-eigenspaces have direct sum of dimension at most four, with neither dimension four. Each union has at most eight nonzero vectors. To cover fifteen, each must have at least seven, so each has a three-dimensional eigenspace. These spaces meet in dimension at least two, and hence the total cover has size at most 8+8-3=13, contradiction. A scalar zero N_i of an invertible matrix is impossible, because a four-dimensional subspace cannot inject into the three-dimensional S_i. Therefore one of the two lifts has N_i=identity.

We have proved: for each projected period and each low label i there exists an invertible lift with normalized restriction identity. Suppose the projected period space has dimension at least two. Pick independent nonzero projected periods pbar,qbar with pbar+qbar not the projection of an actual period (possible because those actual periods have dimension at most one). Fix any i and choose lifts p,q with N_i(p)=N_i(q)=identity. Their sum has normalized restriction zero, but both lifts of pbar+qbar are invertible. Contradiction.

This lemma does not require T to kill only high inputs, nor any equality of primal and dual kernels.

## 2. Projected high shapes and affine offsets

At m=10,s=5 the high frontier has two Singer sextets with respective weights 2w and 16-2w, w in {1,2,3}, where the light sizes are 2,4,6. Normalize H=V+W with intersection <I>, type lists

    heavy: 102,156,250,375,397,491
    light: 115,142,253,354,415,492.

The nonconstant theorems force the unique nonzero kernel of W0=ker(A:P->H) at every nonzero high x to be one T. It kills E0 and is singular. W0 has dimension five and Z=W0/<T> dimension four. At high x, evaluation of Z onto S0 is an isomorphism. Consequently the projection of the block of each type to Z is injective; the high pairings show that its translated shape is a common light shape L of size 2,4,6, or the complement of L for heavy types. This follows by connectivity of the twelve-vertex, forty-two-edge high-bin graph (verified in the accompanying checker).

More strongly, **one common affine coordinate normalization simultaneously removes every projected block offset**. Work in the quotient of Z by the period space J of L. Choose a linear section of H, and let o_t be each block offset in Z/J. At high x, the W0 component modulo T of the evaluation kernel is a linear lift on M_x={d in H:dx=0}, which has dimension two. Write c_x for its projection into Z/J. The high bin equation on edge t,u is

    o_t+o_u+c_x(t+u)=0 in Z/J.

Partition the sextets into the six pairs {t,t+I}. Set the first Delta=o_t+o_(t+I) to zero by changing the section's value at I. Per scalar coordinate, the remaining unknowns are five Deltas, six base offsets, and fourteen high lift coordinates, twenty-five bits. The exact forty-two-row system has rank twenty, so nullity five (the checker explicitly computes it). On the other hand, all affine offset functions o_t=f(t)+u with f(I)=0 and c_x=f|M_x solve it. There are exactly five independent scalar parameters of this form; the twelve types affinely span H, so these parameters are injective. Thus every solution is of this form. Changing affine origin and section accordingly makes all offsets zero modulo J. Lift these coordinate choices into Z and then P; shifts by J do not change the block shape. We obtain the exact projected isolate set in H+Z:

    Cbar = (heavy sextet x (Z minus L)) union (light sextet x L).

In particular (I,0) is a projected translation period, independent of every nonzero vertical period in {0} x J. The lemma of Section 1 implies J=0.

For weight 2/14 the two-point L always has a nonzero period, so this excludes the constant branch completely. Combined with the nonconstant theorem, **weight 2/14 is impossible**. For 4/12 the only four-set without a period is a tetrahedron: any four distinct points with affine dimension two form a plane, which has a two-dimensional period group, while otherwise they are affinely independent. This leaves exactly the tetrahedral class for constant 4/12.

## 3. Constant 6/10: precise projected census

Here the [nonconstant theorem](binary-seven-s5-ten-nonconstant-agent33.md) and its dual show that W0 has exactly one nonzero singular matrix T, of rank four, kernel E0 and image S0. At every low y, W0 evaluates injectively, U=A(K_y) has dimension three, and I is not in U. Thus quotienting by T(y) gives an evaluation map from H+Z to the six-dimensional output quotient, with kernel the graph of some linear map f:U->Z. There are exactly 24 admissible U; the [checker](../sims/binary-seven-s5-ten-constant-agent33.py) regenerates them by exhaustive dimension-three subspace enumeration, verifies the high capacity condition and the low multiplicities 4,4,12,12, and checks I outside every U.

The affine classification of six-sets in Z=F2^4 has three classes. The checker enumerates all translation classes and closes under the elementary linear transvections, which generate GL(4,2). Representatives encoded as sets of integers in [0,15] are

| L | Translation classes in its AGL class |
|---|---:|
| {0,1,2,3,4,5} | 105 |
| {0,1,2,3,4,8} | 420 |
| {1,2,4,6,8,9} | 28 |

The first has a nonzero period, so already contradicts Section 1. We nonetheless retain it in the local census. The second has sum 12, nonzero; the third has sum zero.

Choose a basis of U extended to H, giving quotient coordinates (bin,z) in (H/U)+Z. The evaluation kernel graph (u,f(u)) identifies each type t=(u,bin) with (bin,f(u)) relative to the chosen section. Enumerate all 16^3 maps f for each U. The actual forbidden constituents in the unprojected output have fibers of sizes four and eight over H/U: one projects onto all four bins, the other onto the two heavy-heavy bins. In the projected output they are weighted affine flats: in a bin the first is a weight-one plane or a weight-two line, the second is a weight-one three-flat or a weight-two plane. Its weight is constant on every bin it occupies.

For the projected heavy-heavy bin with shifts a,b, the forbidden count at z is

    1_(L+a)(z)+1_(L+b)(z),

because each projected point has capacity two and the two heavy isolate sets are complements of these light shapes. In a mixed bin with one heavy shift a and three light shifts b,c,d it is

    1+1_(L+a)(z)-1_(L+b)(z)-1_(L+c)(z)-1_(L+d)(z).

The checker enumerates every possible weighted affine decomposition of these sixteen-entry integer vectors. Mixed bins must equal the first constituent alone; heavy-heavy bins must split between the two weighted constituents. Across bins, each vertical direction and weight is fixed. For the full-projection constituent the four offsets modulo its vertical direction must sum to zero (the affine section over a binary two-space); the other has two offsets and no further affine condition. Recover both projected full directions and test the dimension of their intersection. The original directions meet in dimension two. If neither contains T(y), projected intersection has dimension two or three; if exactly one contains it, dimension two; if both contain it, dimension one.

These are necessary tests only; all graph lifts and weighted affine decompositions are covered. No choice of the unknown T-coordinate of the original isolates is assumed.

Exact output:

| L representative | Graph kernels admitting a projected decomposition | (first weight, second weight, projected intersection dim) |
|---|---:|---|
| 63 | 16,128 | (1,1,3): 16,128 |
| 287 | 4,104 | (1,1,3): 3,672; (2,1,2): 432 |
| 854 | 0 | none |

Every surviving decomposition, not just one per kernel, passes the following directional assertion: the images of both fixed projected matrices (I,0) and (0,v), where v is the nonzero sum of the light shape, belong to **both** projected constituent directions. In particular L of sum zero is impossible, and in the remaining class the fixed nonzero v has the required simultaneous projected membership. The checker was run locally with all assertions passing; source hash 9ad99c673bfdac467f160df4ca51f6a4f355684d.

## 4. Final lift contradiction for 6/10

Choose lifts J_I,V_v in P of (I,0),(0,v). Both lifts V_v,V_v+T of the latter are invertible: only T is singular in W0. Both lifts J_I,J_I+T of the former are invertible: their high type I kills no nonzero high input and lies in no admissible low U=A(K_y), so they kill no low input either. The same holds for any matrix of high type I.

For every low input y both projected directions from Section 3 lie in each projected forbidden constituent direction. Therefore for any low label i and every nonzero y in E_i, at least one of N_i(J_I)y,N_i(J_I+T)y belongs to {0,y}, and independently at least one of N_i(V_v)y,N_i(V_v+T)y does so. The elementary eigenvector-union fact from Section 1 gives one identity map among the first pair and one among the second pair. Choose the respective lifts for any fixed i. Their sum has high type I, hence is invertible, but its normalized restriction to E_i is zero. This is impossible.

Thus the constant 6/10 branch is excluded. Together with the nonconstant theorem, **weight 6/10 is impossible**. The only possible dimension-ten s=5 profile left by the existing reductions is 4/12 with a constant primal and dual high kernel and tetrahedral light shape modulo the primal kernel. No equality of the two kernels or nonexistence of that last branch is asserted here. No change to the original-problem verified-solution count.
