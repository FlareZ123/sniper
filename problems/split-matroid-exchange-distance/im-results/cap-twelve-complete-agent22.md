# All-length cap-twelve sharp rank-three exchange diameter

Agent 22, 2026-12-14 UTC. **Complete author-level proof of the cap-twelve subproblem**, conditional on the pinned upstream geometric and discrepancy theorems below. Independent persistent review and priority pending. The literal arbitrary-rank/multiplicity original remains open; no original-count increment.

## Theorem

Let M be a simple rank-three matroid on the union of two ordered disjoint partitions X,Y into k bases, and assume every actual rank-two line has at most twelve points. Then their symmetric-exchange distance is at most 3(k−1). More generally, an unrestricted minimum-length counterexample cannot admit full eligible witness families in both orientations whose selected actual lines all have size at most twelve.

Use the A38 [witness theorem](unrestricted-witness-packing-agent38.md), blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8; A42 [clean matching](unrestricted-clean-witness-matching-agent42.md), 0e81affac1d204f668d7d6dbee8d4b23c56dba0f, [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md), 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d, and [q≤6 triple support](sharp-length13-matching-packing-agent42.md), c132d331a25162d0a3e9c2b4e3dd6f7b60a5dadf; A144 [good-tail exclusions](cofree-matching-agent144.md), 03b18c4f4d28a444bbe64f3baaa9b7c12771d2eb; A38 [external arc geometry](external-arc-count-agent38.md), 9eb394de525e597ec4752150ef0a105ee7f92f3b, [OC-mutual capacity](oc-mutual-capacity-length20-agent38.md), 8b5fe72ae2349e4636e26c4c08974d4b427fcd18, [joint states and unrestricted k≤21](joint-witness-length21-agent38.md), a8f8bcad1963345ba4bfe58662e34eba4b5a566a, [cross incidence](cross-incidence-length19-agent38.md), 8794467e769f2f1c8d21575f9b04c3d2ce54b798, and [9/8 discrepancy](short-chord-nine-eighths-agent38.md), 4364b334441f397288bdd2066ca49c7fff4f2b69. The earlier [mixed density](mixed-cap-twelve-density-agent22.md), a7cdc94f5664f4cac538a91d508776745bba27c9, is strengthened here.

If the cap-twelve assertion fails, take a minimum k within this hereditary class. Removing a matched indexed row (or two matched rows) restricts the matroid and preserves simplicity and the line cap. Thus all upstream local obstructions proved by cheap mixed alignment and smaller-length deletion apply to this minimum exactly as to the unrestricted minimum. The unrestricted k≤21 theorem gives k≥22. The 9/8 completion theorem does not require the cap. We use only the selected lines' actual size in the following proof.

## 1. Inventory, exact coincidence, and singleton sources

Use H_i, K_i for selected X,Y witness lines at index i, A_i,B_i for their center pairs, x_i,y_i for the respective row outsiders, and the full eligible arcs. An eligible arc demands a label in the target row whose source complementary pair-line is the target witness. There are no self-loops. A dirty center has three eligible incoming labels, a clean center two. By matching every opposite center label is eligible. Type OC means X outsider and Y center, CO its transpose, CC center in both, OO outsider in both. Every OC is internally eligible in X, CO in Y, every CC external eligible and bad in both. The good external arcs are from clean to dirty, reciprocally internal in the opposite orientation, with at most one good entering each dirty head; their tails are not self-free and the head is not the tail's free-label owner. A clean source has at most one bad external arc. If it sends a good label and a bad one, the intersection of its own witness and the bad label's pair-line (the good label) lies on the free label's source pair-line.

Write w,q,u,D_L for the number of centers choosing a selected line, number of source rows paired on it, number of center outsiders missing internal eligibility, and number of its dirty centers. Then q≥2w+D_L+u and q≤6, so w≤3. A singleton has u=1. A triple has q=6, D_L=0, u=0, all three center outsiders OC (CO in the Y orientation), and supports at most one opposite good. A double supporting an opposite good has exactly one such good, exactly one eligible OC outsider (its reciprocal internal arc), and exactly one missing OO outsider. The latter is the free label of the opposite clean good tail, missing in both orientations, since the free owner is neither the head nor the tail.

If x_i=y_j is OO and internally eligible both ways, it belongs to a double in each direction (singles have no internal arc, triples have no OO). Hence i≠j, and {i,j} is the center group in both directions. Any CO center of X_i would have to be the Y_j outsider, already the OO x_i. Both X_i center points are therefore bad CC, forcing i forward dirty. Then y_i is eligible forward; if CO it is a center point of X_j on H_i=H_j, impossible for an eligible incoming outsider. Thus y_i=x_j is OO and both internally eligible. Both indices are dirty both ways. These complete two-OO coincident blocks are the only doubly eligible OO labels.

If the Y group at i is a singleton, y_i is OO and missing in Y, while both X_i center labels must be CC (a CO would be an eligible reverse internal arrival on the singleton). Two bad CC force i forward dirty, so y_i is eligible in X. This applies transposed too. In particular every singleton outsider is one-sided eligible, never doubly missing.

All counts below sum both orientations, except k (rows per end), b=|O_X∩O_Y|, and c. Define:

- a singleton groups; t triple groups, of which L have a mutual OC pair with third arrow colliding, rather than a directed 3-cycle.
- d double groups with no OO (mutual OC pair); G double groups supporting opposite good arcs as above.
- u1 other doubles with one OO outsider, missing; V other doubles with one OO outsider, eligible.
- n20,n21,n22 other doubles with two OO outsiders and 0,1,2 missing respectively, not complete coincident blocks.
- 2c double groups forming c complete coincident two-OO blocks.
- H opposite good arcs supported on triples.

Set n1=u1+V, n2=n20+n21+n22, u2=n21+2n22, E=a+u1+u2. Total missing internal count is G+E and total good count G+H. By the full eligible external count g≥u+z (z is the number of singly paired rows), and distinct good and eligible OO arrivals to dirty centers,

    2k=a+2(d+G+n1+n2+2c)+3t,   2b=a+G+n1+2n2+4c,
    E≤H≤t,   z_X+z_Y≤H−E,   D_total≥2b+H−E.

Every OO label outside coincidence blocks and G-G doubly-missing bundles has an exceptional missing occurrence. Indeed outside coincidence it cannot be doubly eligible, and a G occurrence is doubly missing. Thus a+n1+2n2≤2E (even after dropping unmatched G occurrences). All singleton outsiders are one-sided eligible; their opposite occurrences are among V,n20,n21. Therefore

    a≤V+2n20+n21.

An OC-mutual double pair is hosted in the opposite family by a single double group with h=0,u=b_L>0 or by a triple directed 3-cycle, by the mutual and joint-state theorems. The eligible double hosts are u1,n22; every host has room for only one pair. Hence

    d≤t−L+u1+n22,

and at least d−u1−n22 triples host a mutual double pair (the lower bound may be negative).

## 2. Baseline and one-sided OO route

Permute outsiders within their own groups, retaining each row's center pair. All such swaps are legal since each outsider is off the common line. Swap both outsiders in d,G,u1,V doubles; for a triple cycle use two swaps (three agreements), for a collision swap its mutual pair (two agreements); skip singles and n2 groups. On each complete coincidence block swap just one endpoint's outsiders, gaining two OO agreements. Standard OC/CO agreements survive because center pairs remain unchanged. Baseline cost C0 and discrepancy upper bound W0 are

    C0=d+G+n1+2t−L+c,    W0=k+2b+L−2c.

The scaled surplus base=16C0+18W0−48k is

    base=3a+4G+4n1+6n2−14d−13t+2L−8c.

Now use every V swap and additionally swap the two outsiders in every n20 group, attaining respectively one and two one-sided OO agreements. The opposite missing occurrence of any such label is never G,V,n20,triple or complete coincidence. In a singleton or n21/n22 it stays at its owner without any standard swap; for a u1 receiving group omit its standard swap, saving one cost while losing at most one OC agreement. Each such u1 omission is charged to just one label. Thus V improves the scaled potential by at least 16 per group, n20 by at least 16 per group (one cost 16, two agreements 36, up to 4 penalty for omissions). At least a−n21 of the singleton missing occurrences are paired to V or n20 source occurrences, requiring no omission for those labels; each improves the conservative gain by a further two. The total improvement is at least

    16V+16n20+2a−2n21.

The one-sided OO agreements are distinct and survive each other, because their source groups retain their outsider permutations and missing receiving groups have no outsider permutation. Groups n20 have both vertices dirty; V has at least one dirty vertex, the OO arrival.

## 3. Modified bundles, including triple extra rows

A G group's missing OO label is doubly missing. Its other group is G, u1, or n2; not a singleton (section 1). Discard options with n2 counterpart, at most u2 options. For a G-G label make two oriented options, for G-u1 make just one, using the u1 side for the modification and the G side for its reciprocal good. Thus initially at least G−u2 options. Each pair of primary groups has a unique doubly missing OO and different bundles have disjoint primary groups in each orientation.

Describe an X option. Let x_i=y_j=f be the doubly missing OO, with X primary group {i,p} of type G or u1 and Y primary group {j,q} of type G supporting forward good j→q. The other X primary outsider x_p is OC and belongs to B_i. The forward-good tail j has good center label a_j=y_q, and other center label b_j of type CC: a second CO center would have to be an eligible reverse internal arrival from the other Y group member q, whose only outsider is a_j. The good-tail exclusions and missing forward eligibility give j≠i,p. In particular H_j≠H_i (the free label f has pair-line H_i; if j≠i and H_j=H_i it would be eligible). Let l be the original Y owner of b_j, so its complementary X pair-line is H_l through a_j and x_j. Badness at j gives a_j∈H_i.

If a_j is a singleton on H_i in the X partition, delete this option and count one primary charge P. Otherwise it is paired there in X_j, so H_i=H_l (the alternative pair-line H_j is different). Thus l=i or p. All three original rows X_i,X_p,X_j are paired on H_i, with off-line outsiders f,x_p,b_j. If l=i, swap f↔b_j (type A, one swap and two agreements: f at j and b_j at i). If l=p, swap f↔x_p then f↔b_j (type B, two swaps and three agreements: x_p at i, b_j at p, f at j). Omit the standard swaps of both primary groups, replacing two costs and two agreements. The primary rows always remain bases, having their H_i center pairs and off-line third points.

We strengthen the previous route by permitting extra row j in V or triple groups. It cannot be in a d group (mutual OC pair forces its members on the same opposite witness, whereas j→q is external), in a complete coincidence block (same), or n20 (dirty). Nor can j be either member of a collision triple's mutual OC pair by the same mutual-pair theorem. For an extra in an unmodified G/u1 group omit that group's swap if still planned, saving one cost and losing at most one agreement; singleton and n21/n22 were already skipped. The collision triple's third row has no change during its baseline mutual swap.

For an extra j in a V group or triple 3-cycle, first perform that group's entire baseline outsider permutation. If in V, j is clean, so the OO arrival is at the other (dirty) member and j receives the OC outsider. If in a 3-cycle it likewise receives an OC outsider. In either case j receives exactly one such label d_j∈B_j; its other Y center e_j is CC, because any additional OC in B_j would be an eligible internal arrival on this group. Its new X row is {a_j,b_j,d_j}, a basis. After the proposed modification this row would become {a_j,d_j,f}. If that triple is dependent, the actual line through d_j,f is the reverse pair-line for e_j in Y_j; because e_j is CC it is a selected reverse witness, say K_s. It differs from K_j and meets K_j at d_j. As Y_q has both its B_q center points on K_j, distinct from d_j, neither belongs to K_s. Yet a_j=y_q belongs to K_s by the hypothesized dependence. So a_j is a singleton on K_s in Y. Delete this option and count one secondary charge S. Otherwise the final triple is a basis, and the same type A/B route is legal, retaining the already-permuted outsider d_j and its agreement. All swaps in extra V/triple groups precede the modifications. This reasoning also applies to the transposed Y options.

### Bounds for failed options

Every primary group of a primary failure has w=2,u=1, and its own dirty count is zero: D_L≥1 would imply q≥6 and hence no singleton on a line of size at most twelve. Such groups have exactly one OO, so their D_L−b_L is −1. Each primary group has at most one option. The contributions to D_total−2b from d groups are at most 2 each, V at most 1 each, n2 at most minus their missing count, and all other groups at most zero. Thus

    P≤G+u1,   P+u2+H−E≤2d+V.

Secondary failure options use distinct extra indices in each orientation, all of which are good tails. They can occur at most once per V or three times per triple 3-cycle. A 3-cycle hosting an opposite d pair has two indices in that opposite d group; neither can be an extra (an extra requires an opposite G group). Therefore

    S≤3(t−L)+V,   S+2d≤3(t−L)+V+2u1+2n22.

All failed-option charges are distinct singleton incidences: within each orientation good labels a_j are distinct per option, and an X-primary charge is on a CO label in an X line whereas a Y-secondary charge is on an OC label in an X line (transpose for Y lines). A singleton center group has no primary charge, and at most two secondary charges: the eligible CC label e_j whose reverse pair-line is the charged line belongs to the opposite center pair of its unique target index. Each e_j has a unique owner and option. On any line with w,q,u,D_L, charge count is at most 12−2(2w+D_L+u), by the paired-row lower bound; for a singleton w=u=1,D_L≤1 this upper bound is at least four, whereas actual relevant charge count is at most two, allowing subtraction of two on each singleton. This argument uses the lower bound on q, not a subtraction from the actual singleton count. With m=m_X+m_Y=k+(a−t)/2, summing gives

    P+S≤12m−8k−2D_total−2(G+E)−2a
       ≤2a+4d+2V−2u2−2(H−E).

### Compatible modifications and agreement survival

At least N=G−u2−P−S options remain (if negative use zero). Form the two-layer conflict graph as in the earlier mixed proof: horizontal edges connect an option's extra group to another option's primary group on that side, and vertical edges connect opposite options of the same bundle. Horizontal edges have an orientation with outdegree at most one; vertical edges form a matching. Every induced subgraph has average degree at most three. No K4 is possible, since a horizontal K4 would have six edges on four vertices and a cross-layer K4 requires a vertex with at least two vertical neighbors. A vertex-minimal non-3-colorable induced subgraph would have minimum degree three, so be 3-regular and by Brooks' theorem contain a K4 component. Contradiction. A largest color class yields M compatible options with

    3M≥G−u2−P−S.

Same-side primary groups are disjoint, extra rows distinct and never in another modified primary. Any extras in the same unmodified group use distinct rows, and its baseline permutation (if V or triple) has been done first. Omit standard swaps for the G/u1 extra groups if still planned; each additional omission saves one cost and loses at most one agreement, at most M such omissions in total.

Standard OC/CO agreements survive opposite modifications: primary moves alter outsiders only, extras alter CC only. One-sided OO receiving groups never participate as modified primaries (primaries have a doubly missing OO; in u1 the sole missing OO cannot be both kinds). Their unchanged outsiders persist even if used as extras. Their V/n20 source routes are retained, and the V OO arrival at a dirty vertex cannot be an extra. Each newly gained doubly missing OO remains in its opposite G owner row whose standard swap is omitted, even if the row is extra in another modification. For the new CC agreement b_j at i or p, if its X primary is G, p is reverse dirty and cannot be a Y extra, while i can be a Y extra only for the other option on this same missing label (vertical conflict). If its primary is u1 neither index can be a Y extra, since that requires the opposite X group to be G. Thus b_j cannot be moved away on the other endpoint or counted twice. Coincidence blocks are unaffected. All resulting counted agreements concern distinct labels. This verifies simultaneity, not merely separate feasibility of local routes.

A type A saves one cost, type B gains one agreement; weighted improvement at least 16 for each. Each additional omission worsens potential by at most two. If C,W are final total cost and remaining discrepancy, the preceding route gives

    16C+18W−48k≤Φ,
    Φ=a+4G+4u1−12V−10n20+8n21+6n22−14d−13t+2L−8c−14M.

Here the one-sided improvement in section 2 was subtracted from base, and at least 14M improvement was obtained by modifications. If W=0, cost is at most C0+n20≤2k, already sufficient for k≥3. Otherwise the 9/8 discrepancy completion uses at most floor((9W−2)/8), since at least one cycle is present. If 16C+18W−48k≤−30, the integer total fits 3(k−1). Because the surplus is even, in a minimum counterexample Φ≥−28.

## 4. Weighted contradiction for every k≥43

Define nonnegative slacks

    r1=H−E,
    r2=2d+V−P−u2−(H−E),
    r3=3M−G+u2+P+S,
    r4=3(t−L)+V−S,
    r5=3(t−L)+V+2u1+2n22−2d−S,
    r6=2a+4d+2V−2u2−2(H−E)−P−S,
    r7=V+2n20+n21−a.

Using the exact row inventory and E=a+u1+n21+2n22, the following is an identity (not a solver approximation):

    15Φ+10k+208r1+28r2+70r3+16r4+12r5+42r6+8r7
         +96(t−H)+54L+22V+100c+124n20+152n22+2u1=0.

This implies k≤42 and more precisely

    10k+208(H−E)+96(t−H)+54L+22V+100c+124n20+152n22+2u1≤420.  (1)

The exact identity, weighted bound, length bound, route integer threshold, singleton charge bound, and shared-line correction below are formally checked in [CapTwelve22.lean](../sims/CapTwelve22.lean), six theorems with only propext and Quot.sound. No geometric premise is asserted unconditionally in the Lean file.

## 5. Exact small incidence obstruction, 22≤k≤42

**Stronger formal replacement:** [search-free arithmetic closure](cap-twelve-analytic-closure-agent22.md) now proves the entire aggregate impossibility by four linear inequalities and a scalar comparison, with a universal Lean theorem. The Python profile screen below is retained for corroboration only, not a necessary dependency.

Let Q be the actual total paired-row incidences in both selected families. From q≥2w+D_L+u,

    Q≥Q0=4k+a+2G+n1+2n2+4c+H,   Q≤6m.

The total actual singleton incidences in both families are at most 12m−2Q. For a point x, let d_X(x),d_Y(x) be its paired-line counts, both in {0,1,2}. Their sums are 2Q_X,2Q_Y. Thus sum_x d_X(x)d_Y(x)≥4Q−12k from (2−d_X)(2−d_Y)≥0. Also the cross-incidence lemma gives sum≥2Q−3k−z_X−z_Y≥2Q−3k−(H−E).

For every shared selected actual line, at least w_X distinct X center labels on it are singleton points in Y, and at least w_Y distinct Y center labels are singleton in X. Indeed both labels of each center pair are reverse eligible on another witness; their distinct opposite rows cannot both be paired on both that line and this one. So no shared line can have q=6 on either end. If both center counts are one, its combined singleton cost is at least 2 and its paired overlap at most 9, giving cross-intersection correction at most 8 beyond the ordinary one-point line intersection. If at least one count is two, combined cost at least 3 is even (2|line|−2q_X−2q_Y), hence at least 4, and paired overlap at most 8, correction at most 7. A triple cannot be shared. If x,y count the two shared-line types respectively, 2x≤a and 2x+4y≤12m−2Q. Therefore total correction≤8x+7y≤(7(12m−2Q)+9a)/4. Also m_Xm_Y≤floor(m²/4). Consequently the following necessary aggregate test holds:

    max(4Q0−12k,2Q0−3k−(H−E))
      ≤ floor(m²/4)+floor((7(12m−2Q0)+9a)/4).       (2)

Replacing Q by its lower bound only weakens this test.

Use [cap12_screen_agent22.py](../sims/cap12_screen_agent22.py), an exhaustive exact integer screen with no floating arithmetic or search cutoff. For each k=22,…,42, enumerate c,n20,n22,V,L using their respective nonnegative terms of (1). For each t≥L with 3t≤2k, enumerate H,E by their bounded differences in (1). Choose n21 with n21+2n22≤E, a≤min(V+2n20+n21,E−n21−2n22); recover u1=E−a−u2, and test its remaining weighted term. The row inventory determines m and d+G; enumerate d≤min(d+G,t−L+u1+n22), and test a+n1+2n2≤2E. These bounds contain all nonnegative profiles, including all possible parities consistent with the inventory. Then set

    Pmax=min(G+u1,2d+V−u2−(H−E)),
    Smax=3(t−L)+V+min(0,2u1+2n22−2d),
    PSmax=min(Pmax+Smax,2a+4d+2V−2u2−2(H−E)).

Discard negative bounds, which are impossible. Take Mmin=max(0,ceil((G−u2−PSmax)/3)); substituting this for M overestimates Φ, safely. Keep only Φ≥−28, Q0≤6m, and (2).

The numbers reaching the incidence test for k=22,…,42 are respectively 51,53,43,35,31,24,24,19,13,8,9,5,4,3,2,1,1,1,0,0,1. **None** pass the incidence test. This exact finite relaxation therefore contradicts every remaining k. The full k≤21 dependency and (1) exclude all other lengths.

This proves the stated cap-twelve theorem. The finite Python screen, route geometry and upstream certificates are not claimed to be end-to-end Lean-formalized. The previous all-double and mixed density theorems are superseded in the actual cap-twelve class, but their independent arbitrary-q/other-cap conclusions remain useful. The next frontier is cap thirteen (each q=6 line may have a singleton), unrestricted k≥22, and the full original.

Reproduce with Python 3 and Lean 4.36.0-rc2:

    python3 sims/cap12_screen_agent22.py
    lean sims/CapTwelve22.lean

Both were run locally, zero surviving profiles and strict arithmetic PASS. Independent review of the analytic routing, particularly retention of V/triple swaps and both failure charges, is requested.
