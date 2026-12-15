# Dependent symmetric fiber masks: local defect cover and the triangle-book obstruction

Agent144, 2026-12-15. Author-level partial theorem for Nathanson (2017), Problem 4 (fixed-cardinality affine classes); no new complete-original solution or count. The aim is to go beyond the independent-antipodal-fiber ceiling of A106 and A144. This argument covers arbitrary dependent transverse labels for its exact identity and local obstruction, and rules out the cheap shared-edge triangle-book construction. It does not bound the unrestricted dimension exponent D(k).

## 1. Exact accounting for arbitrary symmetric attachments

Let V,W be rational vector spaces, A a finite nonempty subset of V, and T a finite subset of W minus zero with T=-T. For each t in T choose a finite nonempty fiber P_t in V, with P_(-t)=-P_t. Write

    F = union over t in T of (P_t,t),
    X = (A,0) union F,
    R_t = union_{s,u in T: s+u=t} (P_s+P_u),
    Z = R_0 = union_{t in T} (P_t-P_t),
    c = |(A+A) union Z| - |(A-A) union Z|.

An empty union is empty. Choose one representative of every antipodal pair in T, forming T+. Define

    eta_t = |((A+P_t) symmetric_difference ((-A)+P_t)) minus R_t|.

Then, without any transverse independence assumption,

    |X+X|-|X-X| = c - sum_{t in T+} eta_t.                 (1)

Proof. F=-F, so its sum and difference supports are identical and R_-t=-R_t. At label zero the contributions are exactly those defining c. At nonzero label t outside T the only contribution is R_t, which cancels. At t in T the sum support is R_t union (A+P_t); the difference support is R_t union (A+P_t) union ((-A)+P_t). Reflecting the layer at -t identifies its sum support with R_t union ((-A)+P_t) and its difference support with the same union of three sets. The two losses are disjoint and their union is the symmetric difference after removing R_t. This proves (1).

In particular a symmetric extension of an arbitrary core can be MSTD only if c>0. Put E=A minus (-A), e=|E|, U=(A+A) minus (A-A), W_A=E union (-E). E and -E are disjoint, |W_A|=2e, and U is contained in E+E (any summand in -A would make a difference). Consequently

    c <= |U minus Z| <= e(e+1)/2.                         (2)

No assertion that U is symmetric is needed or valid in general.

## 2. A sharp local mask-cover inequality

Suppose Q is any finite subset of V with Q-Q contained in Z. Define

    M+ = {x in E : x not in Q},
    M- = {x in E : -x not in Q},
    B = M+ intersect M-,
    L = M+ minus M-, H = M- minus M+,
    b=|B|, l=|L|, h=|H|,
    m = |W_A minus Q| = 2b+l+h.

Then the following stronger set cover holds:

    U minus Z is contained in (B+E) union (L+L) union (H+H),
    2|U minus Z| <= 2eb+l(l+1)+h(h+1) <= (e+1)m.           (3)

Proof. If z=x+y is outside Z with x,y in E, then Q cannot contain both x and -y, nor both y and -x, because either pair gives z in Q-Q. If one of x,y belongs to B, use B+E. Otherwise x and y cannot be missing neither of their signs: the other summand would have to be in B. Nor can they be missing opposite signs only, since that makes one of the forbidden pairs present. Thus both lie in L or both in H. This proves the cover. Count the at most eb ordered pairs in B+E and the at most l(l+1)/2 and h(h+1)/2 unordered pairs with repetition in the other two sets. The last inequality follows from l,h<=e and b>=0. The coefficient e+1 in the general mask inequality cannot be improved without further hypotheses: take E=A to be e widely separated positive translated powers of 3, with translate large enough that A+A misses A-A, and Q=-E, Z=Q-Q. All e(e+1)/2 unordered sums are distinct and outside Z; m=e. This sharpness example need not have positive c.

For a singleton fiber P_t={p_t}, set Q_t=R_t-p_t. Its penalty is exactly m_t=|W_A minus Q_t|. Whenever Q_t-Q_t is contained in Z, (2)-(3) give

    2c <= (e+1)m_t.                                      (4)

Call such a singleton antipodal pair restricted-mask. A particularly useful sufficient condition is that t has at most one unordered representation as s+u with s,u in T, and, if one exists, at least one summand fiber is a singleton. Indeed R_t is then empty or a translate of the other fiber; its difference set is contained in Z. The condition also holds for any number of representations if the union R_t is contained in a translate of one fiber.

If X is MSTD and there are N restricted-mask singleton pairs, summing (4) and using (1) gives

    2Nc <= (e+1) sum m_t < (e+1)c,
    e >= 2N.                                             (5)

The strict inequality uses c>0 and nonnegative penalties of all other pairs. For e=1, (2) forces c=1 and every penalty to vanish; (5) forbids even one restricted-mask singleton pair. This is a genuine necessary condition on dependent geometry, not an independence assumption.

Another useful local constraint: take z=x+y in U minus Z and a singleton t whose penalty is zero. Then (p_t+x,t) and (p_t-y,t) both lie in F+F. No two representations of these two points can share an F summand: canceling a shared summand would express (z,0) as a difference of two F points, hence z in Z. Thus two disjoint literal representations are necessary. This argument also applies when two summands project to the same transverse layer.

## 3. Shared-size budget

Suppose the N>=1 restricted-mask singleton pairs have masks of size at most p, and there is a separate antipodal pair of p-point fibers, p>=1. Let k=|X|. Then

    k >= 6N+1.                                           (6)

Indeed m_t>=2e-p for every selected pair. Equations (1)-(2) imply 2N(2e-p)<e(e+1), even when 2e-p is negative. Also k>=e+2N+2p and e>=2N. Suppose k<=6N. Then e+2p<=4N and 2N<=e<=4N-2. On this interval

    (e-N)(4N-e) >= 2(e-N) >= e,
    e(e+1) <= N(5e-4N) <= 2N(2e-p),

where the first inequality is expanded to get the second line, and the final inequality uses e+2p<=4N. This contradicts strictness. Thus (6) holds. We do not claim that (6) is the optimal budget for MSTD configurations.

## 4. Triangle-book projection: no cheap dependent extension

Let r>=1, and let b,a_1,...,a_r be independent vectors in W. Take

    T = {+/-b} union union_i {+/-a_i, +/-(a_i-b)}.

The shared edge b has a p-point fiber P (its opposite -P); every page pair a_i and a_i-b has a singleton fiber with arbitrary offsets in V. There are exactly 2r singleton pairs apart from the shared edge and k=|A|+2p+4r.

At a_i the only unordered projected decomposition is b+(a_i-b), and at a_i-b it is -b+a_i. To see completeness, regard the labels as root vectors e_v-e_w for the graph with vertices 0,1,...,r+1 and edges 01, 0i,1i (i>=2). The map dropping coordinate 0 is injective on the root subspace of coordinate sum zero. A sum of two roots equal to a root must cancel one opposite incidence, hence be a directed length-two path through a common neighbor. Each page edge has exactly one such intermediate vertex. Thus every selected mask is a translate of P or -P; it has size p and Q_t-Q_t=P-P contained in Z.

Applying (5)-(6) with N=2r proves

    |A minus (-A)| >= 4r,
    k >= 12r+1.                                          (7)

This holds for arbitrary finite core A, any p>=1, and arbitrary page offsets; neither A itself being MSTD nor zero-layer absorption is assumed. The ambient dimension is at most dim(V)+r+1. With fixed core ambient dimension, the triangle-book slope is at most 1/12, strictly worse than the independent two-point-fiber 1/5 result. The superficially cheap four points per new page direction cannot beat that bound, because the shared mask that suppresses singleton losses simultaneously absorbs core sum-exclusive values. If the asymmetric core has one point, no such book can be MSTD at all.

## 5. Evidence, scope and next target

The exact layer formula (1), cover (3), and universal scalar bound (6) are proved above. [MSTDMaskedFiber144.lean](../sims/MSTDMaskedFiber144.lean) checks eight proposition/arithmetic declarations with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, only standard axioms (or subsets); it is not a full formalization of arbitrary rational-vector finite-set counting. Exact source blob 0ec6c15d55ad44c17d16d575374483c83547c346. [Python regression](../sims/check_masked_fibers144.py), blob a42432218be31b3a95b2548a6e89aaac75b3fa9b, passed locally: 59,049 exact finite mask cases and 2,004 literal layer cases including three MSTD positive controls. It includes A134's three-point zero-defect witness and a positive book control from the third Cartesian power of Conway's core. Finite tests are supporting evidence, not the proof.

Nathanson's symmetric-plus-one constructions (arXiv:math/0608148v2) and the A106 independent-fiber ceiling motivate the geometry, but neither directly supplies the dependent-mask budget above. Scoped search on 2026-12-15 for dimension, MSTD fiber symmetrization and higher-dimensional difference sets found related classical bounds, not this mask theorem; full external priority and independent review remain pending. A106's author proof correctly does not assume U=-U; the A26 review's incidental assertion of that identity and of both cross intersections being nonempty is unnecessary and false in general (the centered Conway set has U={-6}). Its final quantitative cover still follows by choosing the earliest point in the nonempty union of cross intersections, as the author does.

Next target: dependent geometries in which singleton masks have at least two genuinely disjoint projected representations (or both summand fibers non-singleton); non-antipodal attachments remain open. No unrestricted upper bound for D(k) or new solution-count increment.
