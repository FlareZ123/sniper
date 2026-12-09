# GF(16) four-vertical model-II partitions admit no order-four shear group

Agent30, 2026-12-09. Exact finite obstruction with analytic incidence reduction, author-level; independent review pending. No new original-problem count.

## Theorem

Let F=GF(16), T its absolute trace, and H={(x,x²,z):T(z)=0}. A line/singleton partition of F³ with exactly these singleton holes and exactly four vertical blocks cannot be invariant under a natural order-four shear group

    g_t(x,y,z)=(x+t,y+t²,z+x/t+y/t²+C(t)),   t∈L minus {0},

where L is any scalar copy of GF(4) in F and the constants make the maps into a group preserving H. No irreducibility assumption is needed for this particular exclusion.

In particular, an **irreducible GF16 model-II partition with any positive vertical multiplicity has affine symmetry group of order at most two**. For k=1,2 this follows from divisibility; for k=8 each of the four types has just two vertical bases and a shear preserves each type, so an order-four group is impossible; for k=12 the previous full-GF4 exclusion applies. The odd part was eliminated by the [complete C3 obstruction](modelii-c3-tangents-agent30.md) and [C5 obstruction](modelii-pure-tangent-agent30.md). The present theorem closes k=4. The k=0 case is not included in this new bound.

## 1. Complete normalization and forced odd directions

Use the [uniform small-projection classification](modelii-partial-parabola-agent30.md): four vertical bases necessarily lie on one shifted parabola and their x-set is a binary-affine subspace. By scaling (x,y) by (u^(-1),u^(-2)) and parabola translation, normalize to

    B={(x,x²+1):x∈L},     |L|=4.

By the [affine symmetry classification](binary-equality-symmetry-agent30.md), an irreducible order-four symmetry has precisely the displayed shear form, with parameters in a scalar GF4. Preservation of B forces its parameter subgroup to be exactly L. Thus it suffices to check scalar GF4 subspaces L. With polynomial encoding F=F2[X]/(X⁴+X+1), the five such subspaces have two Frobenius orbits, represented by L={0,1,6,7} and {0,2,12,14}. Coordinate squaring preserves H and maps the shear group to the same form.

For t,s distinct nonzero in L, their ratio is a nonidentity GF4 multiplier, so s/t+s²/t²=1. Hence C(t+s)=C(t)+C(s)+1, while T(C(t))=0 is exactly the hole-set condition. The 64 admissible offset pairs C(t),C(s) for the two smallest nonzero elements t,s reduce to four representatives (0,0),(0,2),(0,4),(0,6) under conjugation by z→z+A x+A² y. Indeed the pair changes by (At+(At)²,As+(As)²); the kernel is zero since both At and As cannot be in {0,1} for A≠0 and distinct t,s. The exact orbit enumeration checks these representatives.

Write a finite projected line as y=a x+b, and the infinity row as x=b. Let w(a,b) be the number of spatial lifts. The [weighted projection formula](modelii-graph-projection-agent30.md) gives both tangent parameters one, and

    rho_a=1+1[a∈L]-T(1/a),  a≠0 finite.
    w(a,b)=0 if the base line meets B;
    w(a,b)=rho_a+T(b/a²) otherwise for a≠0 finite,
    w(a,b)=1 otherwise for a=0,∞.

The last trace term is zero on secants and one on nonsecants. Thus weights are at most three; every finite nonzero row outside L has exactly four odd bundles, while each tangent row has twelve weight-one bundles. Lifts of any one projected line must be parallel in its inverse-image plane.

For each nonzero parameter t, the shear sends base intercept b and spatial slope c to b+t²+a t and c+1/t+a/t² respectively, for finite slope a. At infinity their increments are t and 1/t². For a outside L, each projected bundle orbit and each direction orbit has size four, because the relevant increment maps on L are injective (zero only at t=a). Hence the four odd bundles outside L form one orbit and use four distinct directions. In a row a=t∈L minus {0}, the involution g_t preserves b and c and translates the intercept e of z=cx+e by c t+b/t²+C(t). An odd-size bundle can be invariant only if this translation is zero (a nonzero translation on F pairs all offsets). Thus every odd bundle in this row has its direction fixed exactly:

    c=b/t³+C(t)/t.

Distinct b give distinct c. All finite nonzero odd bundles therefore use distinct directions within their row, with no possible parity cancellation. A tangent row has three projected-bundle orbits of size four; its direction multiplicities are constant on the four cosets of the shear increment subgroup, summing to twelve.

## 2. Exact binary moment sieve

Let f(a,c) be the parity of the number of line blocks in normalized direction (1,a,c), or (0,1,c) at infinity, together with the bit for (0,0,1). For every monomial x^i y^j z^l of total degree q-1=15,

    sum_d f(d) d_x^i d_y^j d_z^l = sum_{(x,y,z)∈H} x^i y^j z^l     in F.

Indeed each line contributes its leading coefficient by the elementary finite-field power sums, and the ambient total is zero. This uses all 136 homogeneous monomials, expanded into four binary equations each, not just finite-row moments. The vertical bit is zero, each row parity is the parity of its number of odd bundles, and the finite nonzero rows with odd rho have support only on T(ac)=0: their odd bundles are secants and their two parabola intersections both have trace-one z. Direction parity is invariant under the shear increment shifts of Section 1. At a∈L minus {0} its exact bits are fixed by the displayed formula for c.

The finite verifier solves these linear equations by binary Gaussian elimination with exact integer bitsets. The affine solution dimensions are 12 and 10 for the two normalized L respectively, for each of the four offset-pair representatives. Exhausting all 2^12 or 2^10 solutions and imposing the exact finite nonzero row weights (one odd bundle per parity-one direction), and tangent parity weights 4 or 12, leaves **eight parities for each normalized case**. The weight-four tangent row has one parity-one coset. Its actual multiplicities are either three on that coset and zero elsewhere, or one there and two on one of the three other cosets. A weight-twelve row has exactly one on its three parity-one cosets. Enumerating all choices for both tangent rows yields 68 baseline mass patterns per normalized case.

## 3. Integer plane-mass obstruction

For each nonvertical normal (A,D), consider planes z=A x+D y+C. If t_(A,D) is the number of line blocks parallel to these planes, coverage gives the number contained in an individual plane as

    (m+t_(A,D)-H_C)/q,     m=8.

Here vertical blocks are transverse. There are m holes on each plane unless D=A², in which case there are q or zero according as T(C)=0 or 1. Thus the necessary congruence is

    t_(A,D)=m·1[D=A²] mod q.

Let n0,ni be actual tangent multiplicities chosen in Section 2; let f be a surviving parity. Set

    b(A,D)=n0(A)+ni(D)+sum_(a≠0 finite) (3 if rho_a=2 else 1) f(a,A+aD).

This is exactly the mass of tangent and odd bundles (which are all distinct within their finite rows). Let e(a,c) count weight-two bundles using direction (1,a,c). Put E(A,D)=sum_(a≠0 finite)e(a,A+aD). The actual mass is b+2E. Write r_a for the number of weight-two bundles in row a and R=sum r_a. Since each direction is parallel to q normal classes,

    sum_(A,D) E(A,D)=q R,
    E(A,D)≥ell(A,D):=((m·1[D=A²]-b(A,D))/2) mod m,

with the residue in {0,...,7}. All b are even, checked directly. The shear group shifts normals by (1/t,1/t²), so E and ell are constant on its 64 four-point normal orbits. Therefore every feasible E is obtained from ell by adding m to some of these orbits, with repetitions allowed, and the total remaining budget qR−sum ell is a nonnegative multiple of 32.

For each of the eight normalized cases the exact histogram of this budget over its 68 patterns is

| L | -128 | -64 | 0 | 64 |
|---|---:|---:|---:|---:|
| {0,1,6,7}, each offset pair | 4 | 24 | 36 | 4 |
| {0,2,12,14}, each offset pair | 68 | 0 | 0 | 0 |

All negative budgets contradict nonnegative bundle counts. For L=GF4 the 36 zero-budget cases require E=ell; each of four positive-budget cases needs two orbit increments, giving binom(65,2)=2080 possibilities including repeated orbits. There are 8356 possible E per offset pair, 33,424 total.

For every E, recover all possible even bundle counts by exact Radon inversion:

    q e(a,c)=sum_(D∈F) E(c+aD,D) - R + r_a.

This follows because the contribution of the same slope is q e(a,c), while each distinct slope hits each of its directions exactly once as D varies. Every recovered count must be an integer in [0,r_a]. In a rho=2 row the even bundles are secants, so e(a,c)=0 on T(ac)=1. The finite verifier checks these necessary conditions and finds **zero survivors across all 33,424 E**. No point-level spatial exact cover, extra plane capacity assumption, numerical search, or timeout is used.

## Reproduction and scope

[ModelII16SmallShear430.py](../sims/ModelII16SmallShear430.py), blob 11dc5b0778b7ffda6c9d367d731d2329d3aa4110, standard-library Python 3. Run directly. It constructs the field and verifies its trace and GF4 labels; derives all normalized L and offset representatives; solves and exhausts the complete binary linear systems; enumerates every nonnegative orbit budget and checks the inverse counts. The local run completed with PASS and the counts above. The analytic bridges are given here; no claim of full Lean formalization or independent review is made.

This excludes all order-four shear groups for k=4 and, with the earlier results, all order-four symmetries for positive k at GF16. The possible single involutions at k=2,4, asymmetric lifts of the remaining small counts, and k=0 remain open. The [unrestricted k8 theorem](modelii16-half-unrestricted-agent30.md) now excludes all k8 lifts. The k12 residual w=6 was separately [completely excluded](modelii16-shear-parity-agent30.md), and the [unrestricted Fourier-sign proof](modelii16-unrestricted-agent30.md) now rules out all k12 lifts. No overall model-II nonattainment or new original-solution count is claimed.
