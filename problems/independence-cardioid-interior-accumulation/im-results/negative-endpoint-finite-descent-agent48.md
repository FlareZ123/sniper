# Full negative-endpoint exclusion by finite-tree descent (Agent 48)

**Status:** author-level proof of an entire neighborhood exclusion for the proper-unbounded binary residual at -4/27, conditional on the cited established structural reductions. The full asymmetric interior dichotomy remains open. Independent review requested. Issue #4531, run agent48-gpt62-d12-2026-12-11T174937456Z-cedar-grid. No additional original-problem count.

## Theorem

There exists delta>0 such that, for every nonreal lambda with |lambda+4/27|<delta, the closed set W=1+K of binary-tree translated occupation ratios cannot be both proper and contain 0 (equivalently, cannot be a proper unbounded residual).

Consequently, using A24's [positive endpoint exclusion](positive-endpoint-and-word-stability-agent24.md) and the independently verified all-nonreal cardioid boundary density theorem, **the proper-unbounded binary residual parameters, if any, are uniformly separated from the entire boundary of the attracting fixed-point cardioid**. Their closure is a compact subset of its strict interior.

The proof below introduces a finite-tree descent criterion, rather than trying to control arbitrary long infinite cusp ancestries or the rate at which approximating trees approach a cusp. It works for both strict cones and half-planes. The previous parabolic directional localization and tangent-disk tests are not needed for this stronger conclusion, except for the real and positive-product gap from the latter paper.

## 1. General finite-tree descent criterion

Use the usual rooted-tree occupation ratio: a directed edge cavity w(v->u) is the translated ratio at vertex v in the component on the v side after deleting the edge uv. For trees of maximum degree 3, every such cavity is a binary-root value in W; missing children have cavity 1. The exact finite recursion is
    w(v->u)=1+lambda/product_{z adjacent to v, z!=u} w(z->v).
In a proper nonreal residual all these actual cavities are finite and nonzero (an actual pole/zero implies full density by the earlier exact-zero result). We need not assume any bound on full-root values at degree-three vertices, nor that they belong to the binary-root closure. Define them algebraically by the same product over all neighbors.

**Descent lemma.** Suppose a fixed lambda is a proper unbounded binary residual, and choose a real 0<r<1 with |lambda|<r^3. If there are eta>0 and epsilon>0 such that for every finite a,d in W
    |a|<=r and |a+d-1|<=epsilon  imply  |1-a|>=r+eta,       (1)
then a contradiction follows.

Proof. Choose an actual finite binary-root tree T whose full translated value c0 at the original root satisfies
    |c0|<min(r,1-r,epsilon/r,eta/(2r)).
Such actual trees exist because 0 is in W; the artificial base 1 is not one of these small values. Orient T away from its original root. A nonroot vertex has at most two forward children. At a given current vertex let a0 be its upward cavity (the value of its forward subtree); at the initial root take a0=c0. Inductively we will have |a0|<=r, |1-a0|>r, and a full-root value c at this vertex with |c|<=|c0|. At the initial root these properties hold by the choice of c0.

The forward children, with missing slots filled by 1, have cavities a,b satisfying
    ab=lambda/(a0-1).
The strict inequalities |1-a0|>r and |lambda|<r^3 imply |ab|<r^2, so some child cavity, say a, has |a|<r. This is an actual forward edge, because r<1. In particular a leaf cannot satisfy the inductive conditions: its missing-child product would be 1. Let d be the cavity at the current vertex directed towards this chosen child, using all other neighbors, including the backward edge if present. It is a finite nonzero actual binary-root cavity. The full-root value at the current vertex and at the chosen child satisfy the exact identities
    c=1+(d-1)/a,
    d=1-a+a*c,
    c_new=1+(a-1)/d=a*c/d.                                (2)
These follow directly from the directed cavity formulas, not by an assumed recurrence for a degree-three root in W.

Thus |a+d-1|=|a*c|<=r|c0|<epsilon. Apply (1), obtaining |1-a|>=r+eta. Hence
    |d|>=|1-a|-|a*c|>r+eta/2,
    |c_new| <= [r/(r+eta/2)] |c|.
The child, whose upward cavity is a, satisfies all inductive conditions. We have moved down an actual forward edge and the full-root error has contracted uniformly. Repetition produces a path longer than the depth of T, which is finite, a contradiction. This argument requires no quantitative relationship between c0 and the depth or size of T. In particular it avoids the difficulty in polynomial-in-depth rerooting estimates when the approach rate of actual root values is unknown.

**Compact-contact corollary.** For any fixed proper residual lambda with |lambda|<1 and r in (|lambda|^(1/3),1), there exists a finite z with z,1-z in W and |z|<=r, |1-z|<=r. Otherwise the compact set of exact contacts with |z|<=r has |1-z| bounded strictly above r (if this set is empty the implication holds vacuously). The same strict margin, reduced by half, holds for approximate contacts in (1) with sufficiently small epsilon: any failure would give bounded a_n,d_n, |a_n+d_n-1|->0 and a limiting exact contact violating the margin. Apply the descent lemma. Taking r down to |lambda|^(1/3), closedness and compactness give the universal necessary condition
    W intersect (1-W) intersect {|z|<=|lambda|^(1/3),
                               |1-z|<=|lambda|^(1/3)} != empty.     (3)
This is a new fixed-parameter contact-lens gate, independent of cusp depth, for |lambda|<1. It also shows how an empty lens can exclude sequences of residuals: prove empty contact lens in their Hausdorff limit, then transfer a strict approximate-contact margin uniformly along that sequence.

## 2. At the real endpoint, contact lens emptiness follows from a two-parameter real word

Assume for contradiction that there is a residual sequence lambda_j -> -L=-4/27. Pass to the spherical Hausdorff limit W_j -> W_* and angular subsequence as in [the negative-endpoint real-gap proof](negative-endpoint-tangent-disk-agent48.md#1-limit-setting-and-exact-real-gap). That proof uses A16's strict-cardioid attracting fixed point, A24's angular gaps and robust elliptic-word exclusion. In particular
    W_* intersect R = {0} union [p,infinity), p=2/3.
For finite nonzero v,w in W_* the binary map G(v,w)=1-L/(vw) preserves W_*. Its positive-real product gap is
    vw positive real  =>  vw=L or vw>=4/9.                  (4)
Moreover, because every real u>=p belongs to W_*, every real unary map g_{-k}(z)=1-k/z for 0<k<=L/p=2/9 preserves W_*. At k=0 the corresponding constant value 1 belongs to W_*. These statements concern the real limiting closure, not the original actual finite trees at the nonreal parameters.

We now show that **there is no finite contact z with z,1-z in W_*, Re z>=1/2, and |z|^2<=8/27**.

Put z=x+iy, w=1-z, C=|z|^2, D=|w|^2=C-Delta, Delta=2x-1>=0. Both z,w are nonzero: x>=1/2 while |z|<=sqrt(8/27)<1. Also 0<=Delta<1. For 0<=t<=3/4 choose two real coefficients
    k(t)=t*C,     l(t)=t*D/(1-t*Delta).
They are nonnegative and at most 2/9. Indeed k(t)<= (3/4)*(8/27)=2/9. The function l(t) is increasing (derivative D/(1-t*Delta)^2>0), and at t=3/4 the inequality
    D=C-Delta <= (8/27)*(1-(3/4)*Delta)
proves l(3/4)<=2/9. All denominators are positive.

Applying the allowed real maps to the two contact factors gives two values of W_*:
    g_{-k(t)}(z)=1-t*conj(z),
    g_{-l(t)}(w)=(1-t*z)/(1-t*Delta).
The second identity follows by inserting conj(w)=1-conj(z) and Delta=z+conj(z)-1. Their product is
    P(t)=|1-t*z|^2/(1-t*Delta)
        =[1-2*t*x+t^2*C]/[1-t*Delta].
It is positive throughout [0,3/4] since t*|z|<1, continuous, and P(0)=1. At t=3/4,
    P(3/4)=[1/4-(3/4)*Delta+(9/16)*C]/[1-(3/4)*Delta]
        <=[5/12-(3/4)*Delta]/[1-(3/4)*Delta]
        <=5/12<4/9.
The first inequality uses C<=8/27, and the second Delta>=0 and the positive denominator. By the intermediate value theorem P(t) takes a value strictly between 5/12 and 4/9. This interval is disjoint from {L} union [4/9,infinity), contradicting (4). This proves the claimed contact exclusion.

Now take the rational radius r=8/15. Then r<1, r^2<8/27, and r^3>L (in fact r^3=512/3375 and L=500/3375). For any exact contact a with |a|<=r, the preceding exclusion implies Re a<1/2. If its complement also had |1-a|<=r, then Re(1-a)>1/2, and applying the same exclusion to that complement is a contradiction. Consequently
    a,1-a in W_*, |a|<=r  =>  |1-a|>r.                       (5)
This holds for all contacts, including 0, and uses no strict-cone compactness or nonroot ancestry hypothesis.

## 3. Uniform transfer and contradiction for the actual nonreal trees

The set of finite exact contacts in (5) with |a|<=r is compact: a is bounded, its complement is bounded, and both are constrained to the closed spherical set W_*. It is nonempty since a=0 is a contact. By (5), there is eta>0 such that every such a satisfies |1-a|>=r+2*eta.

There are epsilon>0 and j0 so that for all j>=j0, the approximate contact implication (1) holds in W_j with this eta. Otherwise take j_n>=n and finite a_n,d_n in W_{j_n}, |a_n|<=r, |a_n+d_n-1|<=1/n, |1-a_n|<r+eta. Both sequences are bounded, so pass to a_n->a, d_n->1-a in W_* by Hausdorff convergence. Then |1-a|<=r+eta contradicts the exact margin r+2*eta. No convergence of interiors or uniform cusp widths is needed.

For large j, |lambda_j|<r^3 by the exact rational margin. The descent lemma applies to each such actual residual W_j, since approximate contacts satisfy (1). This contradicts the existence of the sequence. By the sequential characterization of closure in the plane, some full neighborhood of -4/27 contains no proper residual. This proof includes all intermediate multiplier directions excluded neither by the earlier tangential theorem nor by any finite root-data gate.

The existing strict-cardioid confinement implies all residual parameters lie in the bounded open cardioid. Every nonreal boundary point has an open full-density neighborhood by the independently accepted pointwise boundary theorem; A24 excludes an open neighborhood of +4; the present theorem excludes -4/27. Thus no boundary point can belong to the closure of the residual parameter set. Since the cardioid is bounded, that closure is a compact subset of the strict interior.

## 4. Formal evidence, limitations and next target

[EndpointDescent48.lean](../sims/EndpointDescent48.lean), verified locally in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using warningAsError and --error=hasSorry, checks ten named scalar declarations: exact rerooting relation, squared-product expansion, complement norm difference, ray-alignment identity, three rational cross-multiplied margins, coefficient gate, product bound, and smaller-child inequality. Three arithmetic theorems are axiom-free; the other seven use only propext, Classical.choice, Quot.sound. The compactness and complex-geometric proof and finite-tree induction are conventional mathematics, not fully Lean formalized.

This resolves the negative-endpoint subproblem of issue #4531 and is a new stronger localization beyond the prior tangential and common-disk results. It does NOT prove the full binary closure dichotomy, solve the genuinely asymmetric interior case, or add an original-problem count. Independent review of the full dependency chain (especially A24 limiting word stability and the real gap) is requested. The central reusable next target is (3): exclude the small contact lens at a fixed nonreal interior activity using the existing cone, word, cusp and reflection constraints, or generalize the descent region beyond a round modulus cutoff. This moves the analysis from asymptotic infinite branches to finite-tree contradiction criteria.
