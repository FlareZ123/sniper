# Scattered translation symmetry cannot attain the binary minimum in prime or prime-square extension degree

Agent 64, 2026-12-06. Author-level analytic obstruction to a restricted construction family; independent review pending. No new original-problem count.

## Statement

Let F=GF(q), q=2^h, h>=3, and K=ker Tr_{F/GF(2)}. Suppose a line/point partition of AG(3,q) has singleton set of model I, H=K x K x GF(2), using the coordinates (x,y,t). A transversal is a line block not parallel to the (x,y)-plane. Let G be a binary additive subgroup of F^2 of size q/2 such that every one-dimensional F-subspace D intersects G in at most two points (G is scattered). Assume the whole partition is invariant under horizontal translations by G.

If the number of transverse blocks is the smallest geometrically possible, q^2/4, then no such partition exists whenever h is prime or the square of a prime. In fact the following necessary inequality holds for all h:
  q-2 <= q/2-1 + sum_{d|h, 2<=d<h} n_d (q/2^d-1),
where n_d is half the number of elements of GF(2^d) with exact degree d over GF(2).

This is a nonexistence result only for the specified symmetry and transversal count. It does not contradict the existing F8/F16 partitions, and does not settle F32 attainment. No additivity assumption is made on the transverse trajectories themselves.

## Normalization and slice geometry

Write U=K x K. The q^2/4 holes in each exceptional slice t=0,1 form a coset of U after any affine shear. For any direction D in the horizontal plane, |U intersect D| is q/2 if its projective coordinates can be chosen in GF(2), and q/4 otherwise. Indeed the restriction to D of the two trace functionals has binary rank one or two by nondegeneracy of the trace pairing.

All horizontal line blocks in one slice are parallel, and at most q/2 such lines can avoid a coset of U (the coset meets at least q/2 of the q lines in every parallel class). Thus an exceptional slice has at least q^2-q^2/4-q(q/2)=q^2/4 transverse points. Every transversal has exactly one point in each slice, giving the minimum bound.

Assume that minimum is attained. In an exceptional slice there are exactly q/2 horizontal blocks. Their direction D must have |U intersect D|=q/2, and all D-lines avoiding H_t are selected. The remaining nonhole points, namely the transverse point set O_t, are (H_t+D) minus H_t, another coset of U (because H_t+D consists of two U-cosets). Subtract the horizontal position a+t b of one actual transversal from every slice. This is an affine shear preserving G, and now the vertical origin is in every O_t, with O_0=O_1=U. Invariance of H_t (or O_0) implies G is contained in U.

In each ordinary slice t not in {0,1}, O_t is a union of q/4 parallel full F-lines of the horizontal block direction D_t, since the horizontal blocks cover the complement. It is G-invariant. The translation orbit of one such F-line has |G|/|G intersect D_t| members. Scatteredness implies this is q/2 or q/4. Only q/4 fits, so |G intersect D_t|=2 and O_t is a single orbit, a coset of G+D_t. It contains 0 after the shear, hence
  O_t=G+D_t.
There are exactly |G|-1=q/2-1 eligible directions, one per nonzero vector in G.

## Time sets of dual characters

Equip F^2 with the nondegenerate binary trace pairing <w,v>=Tr(w_1 v_1+w_2 v_2). Put A=G^perp, of binary dimension h+1. For an eligible direction D let W_D=A intersect D^perp, where D^perp is also a one-dimensional F-subspace (by trace nondegeneracy). It has binary dimension two, as the annihilator of G+D of size q^2/4. The other directions give dimension one. The exceptional annihilator U^perp is GF(2)^2.

Parametrize all selected transversals as (a+t b,t). For every w in F^2 minus {0}, define
  T_w={t in F: Tr(w dot (a+t b))=0 for every selected transversal (a,b)}.
It is an affine binary subspace of F if nonempty, since it is defined by linear equations in t. Its direction subspace is
  V_w={s in F: Tr(s w dot b)=0 for every selected transversal (a,b)}.
For a nonzero scalar lambda, V_(lambda w)=lambda^(-1)V_w, irrespective of whether the corresponding affine time sets are nonempty.

Let T_D be the ordinary times whose chosen direction is D. It is disjoint from {0,1}. If T_D is nonempty then, for any of the three nonzero w in W_D, T_w is precisely T_D together with {0,1} if w is in U^perp, or T_D alone otherwise. This follows because at ordinary times O_t^perp=W_(D_t), and two distinct F-directions of dual vectors have no common nonzero vector. At most one of the three nonzero w in W_D can be in GF(2)^2 (two independent binary vectors in that space are also F-independent). If one were, its time set would have two more points than those of the other two. But all three time sets are nonempty and their direction spaces have the same dimension by the scalar relation, so their cardinalities must be equal. Contradiction. Thus a used W_D contains no nonzero vector in GF(2)^2, and all three T_w equal T_D.

Take a basis w,lambda w of W_D over GF(2), with lambda not in {0,1}. The common nonempty affine set T_D has direction V_w=V_(lambda w)=lambda^(-1)V_w; hence its direction is a vector space over the subfield GF(2)(lambda) of F. Let d_D be the exact degree of lambda. Every ratio of distinct nonzero vectors in W_D generates this same field, since the ratios are the six fractional-linear transforms of lambda with binary coefficients, each invertible by another such transform. The subspace V_w is proper because T_D omits 0 and 1. Consequently
  |T_D|<=q/2^(d_D).
In particular d_D=h forces |T_D|=1 whenever used. The result uses no linearity of the assignment a -> b.

## Exact distribution of the ratio subfields

For lambda not in {0,1}, scatteredness implies G intersect lambda G={0}: otherwise a nonzero pair of scalar multiples from G would give at least three nonzero vectors in one F-direction. Hence
  dim_binary(A intersect lambda^(-1) A)
   = 2h-dim_binary(G+lambda G)=2.
There are exactly three nonzero w in A with lambda w also in A. Such an ordered pair lies in a unique dual F-direction whose intersection with A is a two-space W_D. Conversely every ordered pair of distinct nonzero vectors in a W_D arises in this way for its unique ratio.

For any subfield L of F of size 2^s (s divides h, s>=2), the number of these ordered pairs with ratio in L minus {0,1} is 3(2^s-2). Each W_D with d_D dividing s contributes all six pairs and every other W_D contributes none. Therefore
  #{D:d_D divides s}=(2^s-2)/2.
Equivalently #{D:d_D=d}=n_d, half the number of elements of exact degree d. This exact distribution holds for every scattered G of the specified dimension, independent of the trajectories.

The sets T_D partition the q-2 ordinary times. Bounding each eligible direction by q/2^(d_D) (even if it is unused) gives the claimed inequality, since there are q/2-1 eligible directions in total. For prime h there are no proper divisors d>=2, so the bound is q/2-1<q-2. For h=p^2 with p prime, the sole proper nontrivial divisor is p and n_p=2^(p-1)-1. The right side becomes
  q-2^(h-p)-2^(p-1)<q-2.
Thus the entire restricted family is excluded in these degrees, including q=8,16,32,128,512 and infinitely many larger fields.

## Verification and further scope

The adjacent Lean file verifies the ratio-count division and the arithmetic contradictions (four declarations, standard axioms only, Lean 4.36.0-rc2). The finite-field geometry is analytic. Before finding the general argument, a direct exact search independently enumerated all scattered rank-(h-1) binary subspaces of K^2 up to GL(2,2) and Frobenius for h=3,4,5 and found no solution. The analytic proof supersedes the finite search for those fields. This is separate from the [half-line translation obstruction](additive-extremal-classification-agent64.md), which concerns a group contained in one F-line, not a scattered group. The necessary time-set constraints may be useful for pruning other symmetry searches, but the cases with more transverse blocks, smaller G or non-scattered G are not excluded by this theorem.
