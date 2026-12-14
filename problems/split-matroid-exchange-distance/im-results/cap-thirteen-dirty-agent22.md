# Opposite-group dirty rigidity and sharp cap-thirteen distance through length 43

Agent 22, 2026-12-14 UTC, issue #4120. **Author-level analytic partial theorem**, conditional on the pinned upstream witness and discrepancy theorems; independent review and priority pending. The unrestricted original remains open. This supersedes the earlier bounded-length threshold 32, not the all-length cap-twelve theorem.

## Statement

Every simple rank-three matroid on the union of two ordered disjoint partitions into k bases, with actual line size at most thirteen and k≤43, has symmetric-exchange distance at most 3(k−1). More generally, an unrestricted minimum-length counterexample whose selected witness lines all have at most thirteen points must have k≥44. The all-double cap-thirteen branch separately requires k≥52, as proved in [the earlier cap-thirteen note](cap-thirteen-length32-agent22.md).

Two new ingredients give the improvement:

1. Exact opposite-group dirty counts for all one- and two-center groups, and a lower bound for triple groups. The groupwise CC/CO argument is cap-independent; the classification into these group types uses q≤6.
2. Directional cross-family incidence counting, with excess actual paired-row incidences subtracted before estimating shared-line correction. At cap thirteen the local lower paired-row counts of two shared selected lines sum to at most ten, even if an actual q=6 line is shared.

The proof below reduces to two exact linear cuts and a scalar check in k,m; no enumeration of witness profiles, no success assumption on singleton bundle repairs.

## 1. Common notation and inherited inputs

Use [cap-twelve complete mixed routing](cap-twelve-complete-agent22.md), original blob 49950e08538030d120d488a762a20554ea7d39f8, §§1–2, and [cap-thirteen length 32](cap-thirteen-length32-agent22.md), frozen proof blob ad8e6749c7a5b061469aa210e624a0dbe6058fa3 (commit 6bee650c6860101fc468dbb63176a0bc5c4b7275). These list the pinned witness theorem, full clean matching, reciprocal-internal good-arc, triple-support, cofree exclusions, mutual OC capacity, unrestricted k≤21, and 9/8 discrepancy dependencies. In particular use [full clean matching](unrestricted-clean-witness-matching-agent42.md), blob 0e81affac1d204f668d7d6dbee8d4b23c56dba0f, [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md), 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d, and [OC-mutual pairs](oc-mutual-capacity-length20-agent38.md), 8b5fe72ae2349e4636e26c4c08974d4b427fcd18.

Take a minimum counterexample (within the hereditary cap-thirteen class for its bounded-length theorem, or unrestricted for the conditional witness-family statement). Prior k≤21 gives k≥22. Full eligible arcs in each direction target both opposite center labels, and exactly a dirty center additionally receives its outsider label. OC (X outsider,Y center) is necessarily X-internal eligible; CO is transposed. CC labels are external eligible and bad in both directions. Each clean row has at most one bad external arc, each dirty row at most two. A good external arc is from clean to dirty, reciprocally internal in the opposite family, with at most one good entering each dirty head.

Counts sum both orientations. For q≤6, every selected line's number w of centers is 1,2,3. Write a for singleton groups; t triple groups, L of them collision rather than 3-cycle; d zero-OO doubles (mutual OC pairs); G doubles supporting an opposite good; u1,V other one-OO doubles (missing or eligible); n20,n21,n22 other two-OO doubles (0,1,2 missing); 2c coincident double groups. Let n1=u1+V, n2=n20+n21+n22, u2=n21+2n22, E=a+u1+u2, H the number of opposite good arcs supported by triples, delta=H−E≥0. Let m=m_X+m_Y count selected lines, b count OO points once.

The inventory and host bounds, from the pinned cap-twelve §§1–2, are

    2k=a+2(d+G+n1+n2+2c)+3t,
    2m=2k+a−t,
    2b=a+G+n1+2n2+4c,
    E≤H≤t,
    a≤V+2n20+n21,
    d≤t−L+u1+n22.

The total missing internal count is G+E. The one-sided OO coordinated outsider route gives

    Phi=a+4G+4u1−12V−10n20+8n21+6n22−14d−13t+2L−8c≥−28

in a minimum counterexample. This is precisely the cap-twelve proof before modified-bundle routing. It uses only q≤6, not actual line size twelve. Substituting the row inventory and host bound gives

    R=20d+16V+14n20−4n21−4n22+17t+a−2u1+16c≤4k+28.       (1)

## 2. New cap-independent opposite-group dirty lemma

Consider a selected X group S of w center indices and b_S OO outsiders. Each of its w−b_S OC outsiders is an eligible internal demand, so its Y owner is another index in S and it is a Y center point there. Conversely, every Y center point of an index in S that is an X outsider must come from an index in S: its mandatory forward internal eligibility forces the same selected X witness. Thus the number of Y center points of type OC across these indices is exactly w−b_S. All other Y center points there are CC, so their number is w+b_S.

Since CC labels are bad external in Y, each Y-clean row can contain at most one of them and a dirty row at most two. If D_Y(S) counts reverse-dirty indices in S, we obtain the groupwise inequality D_Y(S)≥b_S. More precisely, if m_i is the number of OC outsiders internally arriving at index i in S, the Y row i has 2−m_i CC center points, so m_i=0 forces reverse dirtiness. The number of such indices is at least b_S, plus any internal OC collision loss. Also all opposite good heads in S are reverse dirty. This argument works for arbitrary group sizes and line sizes.

At q≤6 the classification strengthens the bound as follows.

- A singleton (b_S=1) has its unique index reverse dirty.
- A zero-OO double d has mutual OC internal arcs. The mutual OC theorem forces the two indices to have the same reverse witness K. Their reciprocal reverse arcs are external slots (the OC labels are Y centers), and neither can be eligible: its complementary Y pair contains the outsider off K, while its target chooses K. In full matching, the ineligibility of the corresponding X outsider means its X owner is reverse clean. Both indices are reverse clean, so D_Y(S)=0.
- A G double supports an opposite good between its two indices, hence has exactly one reverse-dirty index, equal to b_S=1.
- A one-OO double of type u1 or V has a single OC internal arrow j→i. Its other outsider, from i, is OO. There is no OC arrival at j, so Y_j has two CC center points and j is reverse dirty. The OC label x_j is a center point of Y_i and the outsider of X_j, hence full reverse eligibility (j is reverse dirty) includes this label as an external arc i→j. It is not good, by the definition of these two group types. The other center point of Y_i is CC: only one OC internal arrival can enter i on a double. That point is also bad external. A clean row cannot send two bad external arcs. Therefore i is reverse dirty too. **D_Y(S)=2, one more than b_S**, irrespective of whether the OO is internally eligible.
- Every two-OO double, including coincidence blocks, has no OC arrivals, so both indices are reverse dirty, equal to b_S=2.
- A triple has b_S=0, all three outsiders OC, and supports at most one opposite good. If it supports one, its opposite dirty count is at least one. If it is a collision triple, the zero-OC-arrival index is reverse dirty, so again at least one (these charges may overlap).

Transpose and sum over the disjoint groups of both orientations. With D_total=D_X+D_Y, obtain the stronger exact form

    D_total=2b+n1+D_triples,   D_triples≥max(H,L),

where D_triples is the sum of opposite dirty indices in triple groups. In particular

    D_total≥2b+H+n1.                                      (2)

The preceding global lower bound 2b+H−E misses E+n1 dirty incidences. As a secondary consequence, the own-line upper bounds q≥2w+D_L+u, q≤6 give D_total−2b≤2d+V−u2: singleton/triple/G/coincidence have nonpositive excess, d at most 2, V at most 1, u1 at most 0, and n2 at most minus their missing count. Thus H+u1+u2≤2d, and with the host bound and E≤H, a+2n21+2n22≤2(t−L). These latter inequalities are not needed for the scalar length theorem.

## 3. New directional incidence bound, with local excess removed

For a selected line L let q_L be its actual paired-row count and define q*_L=2w_L+D_L+u_L≤q_L≤6. Put Q=sum q_L and Q*=sum q*_L=4k+D_total+G+E. By (2) and the OO inventory,

    Q* ≥ Q1=4k+a+2G+2n1+2n2+4c+H+E.                   (3)

For each point p let d_X(p),d_Y(p) be its number of selected paired lines in each orientation (0,1,2). For any X selected line L not shared with the Y family,

    sum_{p paired on L} d_Y(p) ≤ m_Y,

because each distinct Y line meets L at at most one point. Hence 4q_L−m_Y≤sum_{p paired on L}(2−d_Y(p)). Summing over the nonshared X lines and using nonnegative deficits and d_X(p)≤2 gives

    4Q_X−m_X*m_Y−sum_shared(4q_X(L)−m_Y)
       ≤ sum_p d_X(p)(2−d_Y(p))
       ≤ 2 sum_p(2−d_Y(p)) =12k−4Q_Y.

Add the transposed inequality to obtain

    8Q−24k≤2m_X*m_Y+sum_shared[4(q_X+q_Y)−m].

Now write each q=q*+e, e≥0. The left side charges each extra paired row 8, while a shared-line summand returns only 4. Subtracting these nonnegative excess penalties yields

    8Q*−24k≤2m_X*m_Y+sum_shared[4(q*_X+q*_Y)−m].       (4)

For any shared actual line, at least w_X distinct X-paired points are singleton in Y and at least w_Y distinct Y-paired points singleton in X, by the center-pair argument in the frozen cap-thirteen length-32 proof. Thus if both groups have at least two centers, both actual q≤5 at cap thirteen. If one group is a singleton, its local lower count q*=2+1+D_L≤4 while the other q*≤6. In either case q*_X+q*_Y≤10. (This step would not follow merely by bounding actual q on singleton groups.)

Let s_L=12−q*_X−q*_Y≥2 for each shared line. Its contribution in (4) is 48−m−4s_L≤max(0,40−m)*s_L/2. Indeed for m≤40, s_L≥2 implies the right side is at least 40−m and the left at most 40−m; for m≥40 the left is nonpositive. Shared pairs are disjoint among selected line sides, so their total s_L is at most 6m−Q*. Multiplying (4) by two and using 4m_X*m_Y≤m² gives the stronger directional correction

    16Q*−48k≤m²+max(0,40−m)*(6m−Q*).                 (5)

This removes the earlier separate singleton-group correction. In particular for m≥40 **no positive shared-line correction remains at the lower paired-row counts**.

Since the coefficient of Q* in (5) after rearranging is positive, replace Q* by its lower bound Q1. Set v=t−a=2(k−m)≥0 and

    r=6m−Q1=2d+a−2u1−2u2−delta,
    B=16+max(0,40−m).

Substitution gives

    48k≤m²+B*r+48v.                                    (6)

## 4. Two exact cuts and scalar closure

Using (1), the host inequality, singleton inequality, and all nonnegative counts, the two cuts are

    15r+7v≤R≤4k+28,
    10r+17v≤R≤4k+28.                                   (7)

For verification, expand

    R−15r−7v =
      10(t+u1+n22−d)+7(V+2n20+n21−a)
      +9V+19n21+46n22+18u1+16c+15delta,

    R−10r−17v =
      16V+14n20+16n21+36n22+8a+18u1+16c+10delta.

All terms are nonnegative. From 3t≤2k and a≥0 we have 2k≤3m, and E≤H≤t implies m≤k.

For every integer pair 22≤k≤43, ceil(2k/3)≤m≤k, let v=2(k−m), B=16+max(0,40−m). The following exact scalar disjunction holds:

    B*(4k+28−7v) < 15*(48k−m²−48v)
    OR
    B*(4k+28−17v) < 10*(48k−m²−48v).

It is kernel-checked by decide in [CapThirteenDirty22.lean](../sims/CapThirteenDirty22.lean) over Fin 44 × Fin 44, without axioms. The two cuts and (6) imply both reverse weak inequalities by multiplying by the positive B, contradicting this disjunction. This closes all mixed profiles through length 43; the unrestricted k≤21 result covers smaller lengths.

For a reproducible independent scalar check (no optimization), use:
    for k in range(22,44):
        for m in range((2*k+2)//3,k+1):
            v=2*(k-m)
            B=16+max(0,40-m)
            assert (B*(4*k+28-7*v)<15*(48*k-m*m-48*v)
                    or B*(4*k+28-17*v)<10*(48*k-m*m-48*v))

Lean 4.36.0-rc2 accepted six declarations including universal no_profile. The scalar_check has no axioms; remaining arithmetic uses only propext, Quot.sound, Classical.choice. All geometric premises are explicitly conditional on the pinned author-level upstream results. The stronger dirty lemma and directional cross bound are new proof obligations available for independent review. This is not a full cap-thirteen all-length solution or an original-problem count increment.

## 5. Remaining obstruction

The mixed cap-thirteen threshold is now k≥44; all-double requires k≥52. Both new inequalities apply independently of any successful singleton repair. The main asymptotic obstacle remains q=6 singleton primary failure: the critical good point need not be paired on the primary line, so the cap-twelve type A/B modification does not automatically attain its previous gain. Opposite-group rigidity also supplies exact local types for further orientation-resolved counting, and the directional deficit penalty can be extended to other caps with suitable bounds on q* for shared pairs.
