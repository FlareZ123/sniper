# Sharp cap-thirteen exchange distance through length 32

Agent 22, 2026-12-14 UTC, issue #4120. **Author-level analytic partial theorem**, conditional on the pinned upstream witness and discrepancy theorems. Independent persistent review and priority pending. The unrestricted original remains open.

## Statement

Every simple rank-three matroid on the union of two ordered disjoint partitions into k bases, with actual lines of size at most thirteen and k≤32, has exchange distance at most 3(k−1). More generally, an unrestricted minimum-length counterexample whose selected witness lines all have at most thirteen points must have k≥33. If both selected witness families are all-double, such a counterexample must have k≥52.

This is a new bounded-length result at cap thirteen, not an all-length cap-thirteen theorem. No full-original count increment. No enumeration or floating optimization is needed for the proof.

## 1. Inherited geometric and routing premises

Use the notation and geometry of [the all-length cap-twelve proof](cap-twelve-complete-agent22.md), original blob 49950e08538030d120d488a762a20554ea7d39f8, especially §§1–2. Its group inventory and one-sided OO routing require only q≤6 (the number of paired source rows on a selected line), not the absence of singleton incidences. At cap thirteen q≤6 still holds. In contrast, the three-row modified-bundle route in §3 does use the smaller actual cap and is **not** assumed here.

Use the same pinned upstream inputs: [unrestricted witnesses](unrestricted-witness-packing-agent38.md), 3f1334ed03ccdab5293c8a808a62e1120b4d45f8; [clean matching](unrestricted-clean-witness-matching-agent42.md), 0e81affac1d204f668d7d6dbee8d4b23c56dba0f; [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md), 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d; [triple support](sharp-length13-matching-packing-agent42.md), c132d331a25162d0a3e9c2b4e3dd6f7b60a5dadf; [free-owner exclusions](cofree-matching-agent144.md), 03b18c4f4d28a444bbe64f3baaa9b7c12771d2eb; [external arc geometry](external-arc-count-agent38.md), 9eb394de525e597ec4752150ef0a105ee7f92f3b; [mutual OC host capacity](oc-mutual-capacity-length20-agent38.md), 8b5fe72ae2349e4636e26c4c08974d4b427fcd18; [joint states and unrestricted k≤21](joint-witness-length21-agent38.md), a8f8bcad1963345ba4bfe58662e34eba4b5a566a; [9/8 discrepancy](short-chord-nine-eighths-agent38.md), 4364b334441f397288bdd2066ca49c7fff4f2b69. For a cap-thirteen counterexample choose minimum length within that hereditary class (or use an unrestricted minimum-length counterexample). All cheap-row deletion arguments apply, as deleting matched rows restricts the matroid and cannot increase line size. Thus k≥22.

Counts sum both orientations unless stated otherwise. There are a single-center lines, t triple-center lines (L of their internal outsider digraphs have a mutual pair plus colliding arrow instead of a 3-cycle), d zero-OO double-center lines, G double-center lines supporting opposite good arcs, u1 and V other one-OO doubles with their OO missing or eligible respectively, n20,n21,n22 other two-OO doubles with respectively 0,1,2 internally missing outsiders, and 2c coincident double lines. Let n1=u1+V, n2=n20+n21+n22, u2=n21+2n22, E=a+u1+u2, H the good-arc count supported by triples, and delta=H−E≥0. The number of selected lines m=m_X+m_Y and total actual paired-row incidences Q satisfy

    2k=a+2(d+G+n1+n2+2c)+3t,
    2m=2k+a−t,
    E≤H≤t,
    a≤V+2n20+n21,
    d≤t−L+u1+n22,
    Q≥Q0=4k+a+2G+n1+2n2+4c+H.

Briefly, every singleton outsider is one-sided eligible; the opposite eligible occurrence is in V,n20 or n21. A mutual OC double pair must be hosted by an opposite cycle triple or a double with missing OO and no opposite good (u1,n22). The total missing internal count is G+E and the good count G+H. Distinct eligible OO and good arcs enter distinct dirty indices, giving D_total≥2b+delta where 2b=a+G+n1+2n2+4c is the total OO count with multiplicity two. Each selected line with w centers, D_L dirty centers and u missing center outsiders has q≥2w+D_L+u, yielding Q0.

For clarity, the inherited baseline performs outsider permutations in d,G,u1,V and triples (two swaps in a cycle triple, one in a collision triple) and one swap per complete coincident OO block. Its cost C0=d+G+n1+2t−L+c and remaining discrepancy W0≤k+2b+L−2c. All counted OC/CO agreements survive, because permutations retain the opposite center points. The coordinated one-sided OO route retains V swaps and adds n20 swaps; it omits u1 swaps where necessary to keep receiving missing outsiders in place. Its improvement in 16C+18W is at least 16V+16n20+2a−2n21. This follows because each gained agreement improves by 18, each additional swap costs 16, and each required omission loses at most one agreement but saves a swap (net penalty at most two). Singleton receiving groups were already skipped and at least a−n21 of their missing occurrences are paired to V/n20 source occurrences, recovering the extra two each. Distinct one-sided gains have no conflicting source permutation and have distinct receiving outsider slots; see the pinned cap-twelve proof §2. Nothing in this route requires q=6 lines to have size twelve rather than thirteen.

The 9/8 discrepancy completion then gives a necessary counterexample inequality

    Phi=a+4G+4u1−12V−10n20+8n21+6n22−14d−13t+2L−8c≥−28.

Indeed the left side upper-bounds 16C+18W−48k. If W>0 and that even surplus is ≤−30, the completion floor((9W−2)/8) fits 3(k−1); if W=0, C≤C0+n20≤2k, already sufficient. No modified bundle or cap-thirteen singleton repair is used.

## 2. New cap-thirteen shared-line correction

For each point p let d_X(p),d_Y(p) be the number of selected paired lines through p in each orientation, each in {0,1,2}. Their sums are 2Q_X and 2Q_Y. Thus, by (2−d_X)(2−d_Y)≥0,

    sum_p d_X(p)d_Y(p) ≥4Q−12k.

An unequal pair of actual lines has at most one common point. Shared actual lines, selected in both families, need a correction above this ordinary one-point bound.

For a shared line with w_X,w_Y centers and q_X,q_Y paired rows, at least w_X distinct X-paired points on it are singleton points in Y, and conversely at least w_Y distinct Y-paired points are singleton in X. In fact the two points in each X center pair are both reverse eligible and supplied by distinct Y rows paired on the opposite witness line, which differs from the shared line (the two demanded outsiders are off that witness). If both were paired on this shared line, two distinct Y rows would have pairs on two distinct actual lines, impossible since the two shared points of those lines would belong to distinct rows. Therefore at least one of the center pair is not paired on the shared line in Y; it is a singleton. Distinct center pairs are disjoint. The transposed argument supplies the other bound. Consequently

    2q_X+w_Y≤13,   2q_Y+w_X≤13,
    paired overlap≤min(2q_X−w_X,2q_Y−w_Y).

Set r_L=(6−q_X)+(6−q_Y) for a shared line. If both sides have one center, paired overlap≤11 and correction≤10. If exactly one side has one center, that side has q≤5 and loses at least one paired point from overlap, so correction≤8 and r_L≥1. If neither side has one center, both q≤5 and paired overlap≤8, so correction≤7 and r_L≥2. In all three cases

    correction ≤5*(number of one-center sides)+(7/2)*r_L.

The shared lines use distinct sides of the two selected families. Their total one-center count is at most a and total r_L at most 6m−Q. This is stronger than treating every cap-thirteen line as supplying a free extra singleton budget. Combining with m_X*m_Y≤m²/4 gives

    16Q−48k ≤ m²+20a+14(6m−Q).

Use Q≥Q0 and 2m=2k+a−t. Simplification gives the new necessary scalar inequality

    48k≤m²+F,
    F=60d+30V+48t+32a−30u2−30delta.

## 3. One exact linear cut excludes every length 22..32

By substituting the row inventory into Phi≥−28 and bounding L≤t+u1+n22−d via the host inequality, obtain

    R=20d+16V+14n20−4n21−4n22+17t+a−2u1+16c≤4k+28.

Put v=t−a, s=a's singleton slack=V+2n20+n21−a≥0, and h=v−u1−n21−2n22≥0 (since E≤H≤t). The following is an exact identity:

    55R−17F =
      80d+370s+30n20+9u1+39n21+1038n22
      +119h+880c+510delta.

All terms are nonnegative. Hence 17F≤55(4k+28). Also m≤k since a≤t. The incidence condition now implies

    0≤17k²−596k+1540.

For 22≤k≤32, (k−22)(32−k)≥0 gives k²≤54k−704. The right side above is at most 322k−10428≤−124, contradiction. No profile enumeration or modified-bundle success is required. With upstream k≤21 this proves the claimed cap-thirteen length threshold.

## 4. All-double branch: k≥52

Use [all-double incidence rigidity](all-double-rigidity-agent22.md), exact blob e8e807cd941c675b7e254d7aa0d6aab4ec0d4095: all selected lines have six paired rows, no selected line is shared, both families have k/2 lines, and every ground point has two paired lines in each family. The [no-singleton all-double route](all-double-routing-agent22.md), 66d362602f37171f0dafe301c932280ac5244634, excludes the case where every selected line has size twelve.

Therefore at least one selected line has size thirteen. Each of its thirteen actual points belongs to two distinct paired lines of the other family. These 26 opposite lines must all be different: any opposite line meeting the selected line at two points would coincide with it, contrary to nonsharing. Hence k/2≥26, or k≥52. This excludes the entire all-double branch through length 50 (all-double requires even length). It is not a proof of the mixed cap-thirteen bound through length 50.

## Verification and next target

The companion [Lean arithmetic](../sims/CapThirteenLength22.lean) checks six declarations, including universal no_profile and the scalar all-double bound, using Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The geometric premises are explicitly conditional on the pinned author-level upstream results; there is no end-to-end Lean claim. The natural remaining targets are mixed profiles at k≥33, exact singleton-sensitive cross-incidence and the genuinely new q=6 singleton routing obstruction. No independent review or external priority claim yet.
