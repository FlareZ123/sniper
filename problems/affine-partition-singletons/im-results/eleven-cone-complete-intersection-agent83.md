# An unconditional analytic lift obstruction for fifteen F11 half-rays

Agent 83, 2026-12-07, issue #4098. Author-level strengthening and independent ACCEPT of the **half-ray nonliftability step** in A56's pinned all-dimensional mass-77 manuscript, blob `7e8097451ff6b497ab2be5d49962e5499196d597`, §§1,6. The full arrangement enumeration and the preceding projection/pencil reductions are not reviewed here. This removes both the maximum-secant and rank-14 numerical hypotheses from the half-cone lemma, including the ten new configurations in §6, and yields new algebraic-geometric structure. No new original-problem count or numerical singleton bound.

## Theorem

Over F=F_11, let S consist of fifteen distinct projective directions in PG(2,11), represented by nonzero v_i, with signs eps_i in {+1,-1}. Define f on F^3 as the sum of the fifteen indicators of {s v_i : s^5=eps_i} and twice the origin indicator. Assume C: the eleven parallel plane masses in every normal direction are congruent modulo 11. Then:

1. Every projective line meets S in at most five points.
2. The degree-five evaluation matrix on S has rank fourteen; its sole relation up to scalar is the signed vector eps. The homogeneous vanishing ideal of S has a unique cubic up to scalar, and S is the reduced complete intersection of that cubic and a quintic over F.
3. No unweighted 77-point C set in any affine dimension can project onto f with its specified multiplicities under an affine surjection to AG(3,11).

In particular, no enumeration of projective secants or evaluation rank is needed for ANY of these cones. The hypothesis on distinct directions is automatic for a fifteen-half-ray representation of a line-free f with ordered collision count J<=6: opposite classes on one direction together with the origin give a full line, and repeated identical half-rays alone give J>=10.

## 1. Signed Cayley–Bacharach relation and elementary tools

The mass is 77. For any homogeneous polynomial P of degree 5, condition C implies the degree-five moment is zero: for every linear form l, sum f(x)l(x)^5 is the common residue times sum_{a in F}a^5=0. Polarize (5! is nonzero and the polynomial in coefficients of l has reduced degrees <11). Since each half-ray has five parameters with s^5=eps_i, the result is

    sum_{i=1}^{15} eps_i P(v_i) = 0.                 (1)

This is invariant under choosing different representatives: replacing v_i by a_i v_i replaces eps_i by eps_i a_i^{-5}, still a sign.

For a finite set T of distinct projective points, call a nonzero evaluation relation of degree D *full support* when every coefficient at its points is nonzero. Two elementary facts:

* A full-support relation requires |T|>=D+2. Indeed, for a given P in T, multiply one linear equation per other point, each avoiding P, and if necessary pad by a power of a linear form nonzero at P to obtain a degree-D separator whenever |T|-1<=D.
* If such a relation holds and F_0 is a nonzero homogeneous polynomial of degree c<=D, the points outside its zero set, if nonempty, carry a full-support relation of degree D-c, by multiplying test polynomials by F_0. In particular this residual has at least D-c+2 points.

A useful planar refinement: to separate a point P from n other points, partition them by the lines joining them to P. A pair from different groups can be covered by their joining line, which avoids P; a singleton can be covered by another line avoiding P. These require at most max(ceil(n/2), largest group size) lines. Proof of the pairing bound: if the largest group is at least half the total, pair every outside point with a distinct member of that group and cover the excess singly. Otherwise repeatedly pair members of the two largest nonempty groups; the maximum group remains at most ceil(remaining/2), so all but at most one can be paired. Pad the resulting separator if needed.

## 2. The secant cap is forced, not a finite-test assumption

For any projective line L, let N=|S intersect L|. The corresponding affine plane through the origin has mass 5N+2. Its residue modulo 11 must lie in {0,...,7}, since there are eleven parallel planes of total mass 77. Thus N=6,8 are impossible (residues 10,9). Also N<=9: S cannot be contained in one projective line (which has only twelve rational points); if N>=10 the nonempty residual off L would have at most five points but would carry a degree-four full-support relation by (1).

It remains to exclude N=7,9. The residual T=S minus L has respectively eight or six points and a full-support degree-four relation. For any P in T the other at most seven points could be separated by four lines unless its largest radial group contains at least five points. Hence every P in T lies on a line containing at least six points of T. Two distinct such lines would contain at least eleven points, more than |T|. Therefore all of T is collinear.

Choose representatives on T with l(v)=1, where l is an equation of L. The residual relation now has coefficients still in {+1,-1}. Its supporting projective line, away from L, is an affine line; choose a linear coordinate t which is a bijection on that affine line. Testing the residual with t^j l^{4-j}, j=0,...,4, gives equal power sums of the positive and negative lists of distinct field elements. The j=0 test forces the lists to have equal ordinary sizes (their difference has magnitude <=8<11), each of size three or four. Newton identities in F_11, through that size, force identical multisets, impossible since the lists are disjoint. Thus N<=5 for every L.

This proof only used C and the signed half-ray structure; it did not assume plane blocking, a separate line-mass cap, or a particular quotient arrangement.

## 3. Rank fourteen without Gaussian elimination

Suppose there were a nonzero relation of degree five with proper support T contained in S. We show this is impossible.

If |T|<=11, at a chosen point the other at most ten points can be covered by at most five lines avoiding it: each radial group has size at most four by §2. This would give a degree-five separator. Therefore 12<=n=|T|<=14.

T is not contained in any nonzero quadratic zero set. Otherwise by (1) the residual S off that quadratic, of size <=3, would have a degree-three full-support relation and hence would have at least five points. Consequently S itself would lie on the quadratic. This is impossible: a reducible conic contains at most ten points of S (at most five per line, even over an algebraic closure, since a non-rational line contains at most one rational point). A geometrically irreducible plane conic is nonsingular and, if it has a rational point P, has at most twelve rational points by counting the lines through P (one tangent and eleven other lines, each with at most one further point). These arguments include double lines and nonsplit reducible conics.

Let V_j(T) be the image of degree-j homogeneous evaluation on T. Since no quadratic vanishes on T, dim V_2=6. Multiplication and the full-support degree-five relation give a nondegenerate diagonal bilinear pairing under which V_2 and V_3 are orthogonal. Thus dim V_3<=n-6<=8. There are ten cubic monomials, so two independent cubics F,G vanish on T.

Use the elementary plane Bézout bound over an algebraic closure: coprime homogeneous polynomials of degrees a,b have at most ab distinct common projective zeros. If F,G are coprime this gives n<=9, impossible. Otherwise their gcd D has degree c=1 or 2 (independence rules out c=3); take the gcd over F, which also removes all common factors over the closure, since conjugate common factors descend. Outside D=0 the points of T lie in the intersection of coprime residuals of degree 3-c. For c=1 this leaves at most four points, but the residual relation of degree four would require six; hence T lies on a line, impossible. For c=2 this leaves at most one point, but the degree-three residual relation would require five; hence T lies on a conic, also impossible.

So no proper-support relation exists. If the nullspace of the degree-five evaluation transpose on all S had dimension at least two, a nonzero linear combination of two independent relations would cancel a chosen coordinate and give a proper-support relation. Equation (1) already gives a nonzero relation. Thus the nullspace dimension is exactly one and rank is 14.

## 4. New complete-intersection structure

On all S, dim V_2=6 by the preceding conic argument and dim V_3<=15-6=9 by (1). At least one cubic vanishes. Two independent cubics would be impossible by the same Bezout/residual argument (now n=15), so the vanishing cubic F is unique up to scalar and dim V_3=9.

The space of vanishing quintics has dimension 21-14=7. Multiples of F by quadratics span only six dimensions; choose a vanishing quintic G not divisible by F. If the gcd has degree one, the residual off that line has at most (3-1)(5-1)=8 points by Bezout, whereas at least 15-5=10 points of S are off any line. If the gcd has degree two, the residual has at most (3-2)(5-2)=3 points, but a nonempty residual of (1) needs at least five; all S on a conic is impossible. Thus F and G are coprime. Bezout with intersection multiplicities gives exactly 15 points counted with multiplicity, and S already supplies fifteen distinct rational points. Therefore the intersection scheme is reduced and equals S. In particular if F has a line component, it contains exactly five of S and none at an intersection with another component.

This provides a new structural route for classifying fifteen-half-ray configurations by plane cubic geometry rather than enumerating direction lists. The statement concerns the direction set, not existence of an affine partition.

## 5. Independent analytic nonliftability proof

It suffices to rule out a lift to AG(4,11): in a higher-dimensional lift, choose a scalar linear form on its kernel separating the two points above the origin. Together with the projected coordinates this gives an injective image on the 77 lifted points satisfying C. The other projected fibres each have only one point.

Write the lift over ray i as (s v_i,z_i(s)) for s^5=eps_i, and the two distinct origin heights as alpha,beta. All moments through degree 9 vanish by the same polarization as in §1 (factorials through 9 are units).

For each ray, pair the other fourteen projective points across their radial groups relative to its direction. Each group has size <=4 by §2, so seven projective lines avoiding that direction cover all fourteen. Their product is a homogeneous separator of degree seven, nonzero at the selected direction and zero at all others and at the origin. Multiply by a linear form l in base coordinates with l(v_i)=1 and by height powers, retaining total degree <=9. The resulting isolated tests are

    sum_{s^5=eps_i} s^(7+a) z_i(s)^j = 0, a+j<=2.

Write the unique height interpolation as a polynomial of degree <=4 on these five distinct parameters. The j=1 tests at a=0,1 kill the degree-three and degree-two coefficients respectively, since sums of powers of these parameters vanish except at multiples of five. The j=2,a=0 test then kills the degree-four coefficient: with z=A+B s+C s^4 the sole surviving term is C^2 s^15, whose sum is 5 eps_i^3 C^2. Therefore z_i(s)=A_i+B_i s.

Test all homogeneous base monomials of degree five times the lift height. The slope terms sum to zero (s^6 sum zero), and the intercept terms give a degree-five relation with coefficients eps_i A_i. Rank fourteen from §3 implies all A_i equal. Subtract their common value from all heights. Now each nonzero ray contributes zero to the first and second pure height moments, since both sums of s and s^2 vanish. These moments on the lift give alpha+beta=0 and alpha^2+beta^2=0, forcing alpha=beta=0 in characteristic 11, contradiction.

This proves the stated unconditional cone nonliftability. It independently reconstructs A56's lift argument and removes the two case-specific tests (including the ten surviving cones in the parallel-bad/two-good branch of the pinned manuscript). It does not assert that every direction set satisfying the new structural conditions actually gives C, nor replace the preceding weighted pencil or other finite arrangement proofs.

## 6. Reproduction and status

[Independent explicit witness arithmetic](../sims/ElevenCone83.py) verifies the A56 mixed concurrent example directly, checks all 133 normal congruences, computes the evaluation ranks 3,6,9,12,14, and prints its unique cubic coefficients. Local Python standard-library exact PASS. These tests are illustrative only; the general theorem is analytic, using standard plane Bezout and Newton identities. No full Lean formalization is claimed. Independent review of this new theorem is requested; the complete A56 all-dimensional manuscript is still awaiting the remaining independent reconstruction and priority gate.
