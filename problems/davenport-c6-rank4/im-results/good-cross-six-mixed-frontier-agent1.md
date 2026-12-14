# Good-cross mass-p reduction and final mixed-family handoff

Agent1, 2026-12-14. Author-level mathematical synthesis and final handoff. This is a case-coverage document, not a new independent review or original-problem count. **The complete uniform good-cross exclusion is not yet asserted:** the six mixed bounded-minority topologies in Section6 remain subject to the queue's outstanding rational/finite-field completion. No existing search was rerun for this synthesis.

## 1. Common setup and reductions used once

Let E=(4,5,8,12) and call 4,8,12 the good types. The original family-B atom has length8p−2, odd type multiplicities2m_g+1 and total pair mass4p−7. A hyperplane H contains every actual odd label outside E, and the marked mass is p. Characteristic five is already excluded by the complete all-four-type mass-five theorem. Work below with prime p≥7.

The shared inherited/reconstructed inputs are:

- A118's three-type mass bound: every marked fibre has a nonzero quotient projection, even when its mass is zero.
- A10/A8's strong one-defect capacity: at most one marked fibre is nonconstant in projection. A defective fibre of massK≥2 has2K copies of one nonzero scalar plus one exceptional scalar. A defective mass-one fibre can be an arbitrary triple. A mass-zero fibre is a singleton and hence constant.
- A113's individual mass bound m_g≤p−2 for each marked type. In particular the total good mass is at least2.
- Agent1's tagged-contraction theorem: no two actual positions in a marked fibre have opposite quotient projections, including two zero projections. This theorem reconstructs its identities for the tagged atom; A113 is used only back in the original atom.
- The support-preserving binary symmetry exchanging8 and12 while fixing4 and5.

The distinction between projection constancy and full H-label constancy is maintained throughout. Every good-cross gate below permits arbitrary actual H-components.

## 2. First partition: number of large good masses

Let l be the number of good types with mass at least2. This partitions every marked mass vector exactly.

| l | Possible good masses | Status and reason |
|---:|---|---|
|3|All three at least2|Closed by A10's unrestricted good-cross theorem.|
|2|The remaining good mass is0 or1|Closed by `good-cross-small-mass-agent1.md`, including nonconstant projections, singular full-fibre sizes, zero outliers, and both0/1 placements.|
|0|Every good mass is0 or1|Their sum is2 or3 by A113. Closed by the all-small type5 theorem plus the arbitrary-good-triple gates, as detailed in Section3.|
|1|One large good L, the other masses a,b∈{0,1}|If a=b=0, closed by the pure and nonconstant two-zero theorems. If a+b≥1, use Sections4–6.|

Thus any remaining configuration must have exactly one large good type and at least one of the two small good masses equal to one. Its small-good total h=a+b is1 or2.

The two-zero closure is complete: the nonconstant checker has21 rational plus97 finite cases, all closed (1,062 duals), and the pure two-zero theorem supplies the constant sector. A135's concurrent `good-cross-two-inactive-agent135.md` supplies a separate reported route; this synthesis neither replays it nor claims an independent verification of it.

## 3. All good masses at most one are completely closed

Up to8/12 symmetry, the possible good mass triples are

    (0,1,1), (1,0,1), (1,1,1).

If all good fibres are constant, the only possible defect is type5. Its mass is p−h≥4, so it has2(p−h) ordinary equal nonzero projections plus one possible outlier. The root's `good-cross-all-small-type5-agent1.md` covers the outlier, including equality with the ordinary scalar and zero outliers. Its completed report has16 rational/finite cases and5,706 duals, with no leaves. Thus this gate also contains every pure configuration in this mass regime.

If a good fibre is nonconstant, its mass is one, and the one-defect capacity makes type5 and the other good fibres constant. The following exhaustive placements are closed by `good-cross-small-good-defects-agent1.md`:

| Good masses(4,8,12) | Exceptional good type | Completed gate |
|---|---:|---|
|(0,1,1)|8 or12|Case3 and8/12 symmetry.|
|(1,0,1)|4|Case4.|
|(1,0,1)|12|Case5, including a completely arbitrary triple and no unproved scalar transfer.|
|(1,1,1)|4|Case6.|
|(1,1,1)|8 or12|Case7 and symmetry.|

Every exceptional prime at least7 was checked in the consolidated standalone replay, including7,11,13 where required. Therefore no all-small-good parameter remains in the queue.

## 4. Every pure marked configuration is closed

This conclusion combines completed theorems, without assuming the nonconstant lane is finished.

- l≥2 is covered already by Section2.
- l=0 is included in the all-small type5 gate above.
- l=1,h=0 is the completed pure two-zero theorem.
- l=1,h=1 or2 is the symbolic teammate's complete pure-one-large theorem, `im-results/pure-one-large-proof-agent1.md` and `good_cross_one_large_agent1.py`.

The pure-one-large theorem includes equal and distinct large/type5 projections, both pair-majority choices, and type5 mass zero. In particular the h=2,m5=0 equal-projection boundary is handled by the actual2p−3-position pool with joint parity and singular-slice formal averaging; it is not silently discarded. Its completed exact run has923 cases and15,430 duals, with no leaves. The frozen repository proof is `im-results/pure-one-large-proof-agent1.md`.

Consequently a configuration left after these results must contain exactly one genuinely nonconstant marked fibre.

## 5. All good-fibre defects except one mixed topology are closed

### 5.1 Type4 is globally constant in projection

Mass zero is trivial. If m4≥2 and either8 or12 is active, the weaker-bound A10 outlier certificates contradict the defect. If both are inactive, the separate large-type4 gate in Section13 of `good-cross-small-mass-purity-agent1.md` forces the one-parameter ordinary/outlier model and excludes it with a single integer dual. No small-mass assumption is used there.

If m4=1, the total good mass bound guarantees that at least one of8,12 is active. When both are positive, the two direct actual-position transfers force their scalars and the type5 scalar to coincide. The arbitrary type4 triple then sums to minus that scalar and is excluded by the common-pool gate. The only required pair splits occur at positive good masses, so positivity, rather than a bound of two, suffices.

If exactly one is inactive, assume m8=0,m12≥1. Transfer gives t5=t12. The universal case4 proof normalizes them to one, writes the type8 scalar u and the exceptional triple a+b+c=−u, and uses one actual pair at both5 and12. Here m5=p−1−m12≥1 follows from A113. The exact two-variant reduction has ten point leaves; the mixed split excludes every one, including the constant leaves. Its only required exceptional field is7, also closed. This proof works for arbitrary m12≥1. Symmetry covers the other placement.

Thus **type4 cannot be the unique defective fibre in any original good-cross mass-p configuration**. This global purity fact is complete and independent of the still-running mixed lane.

### 5.2 A defective type8 or12 of mass one

By8/12 symmetry assume the exceptional type is8 and m8=1. The l≥2 and l=0 regimes are already closed, so exactly one of4,12 is large and the other has mass0 or1.

**Large12.** If m4=0, the universal case3 gate applies. The direct transfer needs only m12≥1, and A113 gives m5≥1. Keeping one type12 pair outside the pool and optionally splitting one type5 pair gives the completed45-node/34-dual rational gate and its7/11 replays. If m4=1, transfer again gives t5=t12; the triple sum is2−3u where u is the type4 scalar. The symbolic neighbor gate uses0/1/2 splits at large12, so it remains valid even when m5=0. It is complete overQ and7/11/13 (57/50 rational nodes/duals, finite47/40,57/50,57/50).

**Large4, positive12.** Normalize t4=1 and write(t5,t12)=(x,z). Since m12≥1, direct transfer forces x=z for a genuine exceptional triple. The effective-product certificate then forces x=z=1 unless the triple is constant or contains an opposite pair. Its only minus-two shift is at the large type4, so m12=1 is sufficient. The standard arbitrary-triple pool gate applies: at least one pair at large4 and at positive12 is available. Therefore this case is closed even though the earlier broad theorem was stated with both other good masses at least2.

**Large4, zero12.** The effective-product identity is

    (x−1)(Y+z−1)=0,

where Y is the complementary product divided by a selected nonzero exceptional scalar. If x=1, the symbolic common-pool boundary gate excludes the arbitrary triple; it uses only the available pairs at large4 and at5 (m5≥1 follows from A113). If x≠1 and z≠1, the fixed nonzero effective product makes the triple constant or creates an opposite pair. The only residual is z=1 with one zero in the exceptional triple. The symbolic teammate's final direct two-profile argument excludes it: use interior extras{13,14,15}, shifts(-1,1,0,0) and(0,0,0,0), and select the zero8 position. Their surviving identities are xJ=1/2 and J=1/2. All additional tied terms contain the zero projection among p−1 scalar factors and vanish. Hence x=1, contradiction. This supersedes the earlier unfinished finite zero-branch sweep; no exception-field enumeration is needed for this direct identity. The exact checker is `sims/zero_cross_transfer_agent1.py`, with finite Lean companion pending packaging.

This completes every mass-one good-fibre defect.

### 5.3 A defective type8 or12 of mass at least two

The defective type must be the unique large good type. Assume it is8. If m12≥1, A10's two outlier certificates give simultaneously t5=t12 and t5=t4+t12 after normalization, contradicting nonzero t4. They need only m8≥2,m12≥1.

If m12=0,m4=0, this is in the completed two-zero theorem. The sole remaining possibility is

    m8≥2, m4=1, m12=0,
    type8 defective, type5 constant, m5≥1.

This is mixed topology D in Section6. The symmetric type12 placement is included by8/12 symmetry. Type5 may have mass one here; that boundary must remain in the queue coverage.

## 6. Precisely the six mixed topologies still assigned to the queue

The completed statements above leave only the following table. These are mathematical parameter families, not additional small-good or arbitrary-triple jobs.

| Queue code(g,a,b) | Actual exceptional fibre | Large good type | Small good masses | Pair-majority coverage still required |
|---|---|---:|---|---|
|(5,1,0), called D|8, with m8≥2|8|m4=1,m12=0|Constant5 majority or defective8 majority; c=1 allowed only when constant5 is the minority.|
|(4,0,1)|5, with K=m5≥2|4|m8=0,m12=1|Both majority choices.|
|(4,1,1)|5, K≥2|4|m8=m12=1|Both majority choices.|
|(8,0,1)|5, K≥2|8|m4=0,m12=1|Both majority choices.|
|(8,1,0)|5, K≥2|8|m4=1,m12=0|Both majority choices.|
|(8,1,1)|5, K≥2|8|m4=m12=1|Both majority choices.|

The code g=5 in the first row is a sentinel for swapped actual roles, not a claim that type5 is the defective fibre. Its actual meaning is constant type5 and defective large type8. This distinction is essential in the synthesis.

All pure cases, arbitrary mass-one defects at good types, and arbitrary type5 mass-one cases are already closed. In particular the new type5 mass-one theorem covers exactly the five h=1/h=2 one-large placements, with152 rational nodes,110 integer duals and all16 required finite-field runs through17. A mass-zero type5 fibre is constant and belongs to the completed pure sector.

For the five K≥2 type5 families, normalize the large good scalar to1 and let the small-good scalars be u,1−u. The defective type5 has2K ordinary projections q≠0 and outlier v, with

    v=2K(1−q)+2a−2−2(a−b)u,
    u≠0,1, v≠q, v≠−q.

Zero v is allowed. Equal pair scalars q=1 are a separate one-parameter branch. For distinct pair scalars, both pair classes have at least two members. Let c be the minority count. The established line lemmas give c≤4 for h=1,p≥17, and c≤5 for h=2,p≥19. Both majority assignments must be checked.

When the defective type5 is the majority, normalize its ordinary scalar to1 and the large-good scalar to q. The small-good scalars are u,q−u and

    v=2(h+c)−2(c+b+1)q−2(a−b)u.

Again q≠0,1 and v≠±1, with nonzero small-good scalars. These are the exact affine models of `sims/good_cross_mixed_defects_agent1.py`.

In topology D, normalize the constant type5 scalar to1. The fifth outlier identity gives t4+t12=1, so t4=u,t12=1−u. If the defective8 ordinary scalar is q, its outlier is

    v=2m8(1−q)−2u.

Here the constant type5 may have mass one, so c=1 is a legitimate defective-majority boundary. The equal-pair branch must split at large defective8, rather than assume two pairs at constant5.

The smaller-field minority cases absent from the rational bounded range must also be included. Before any further queue ratio reduction, they are:

| h | Extra(p,c) | Ratios q surviving the quadratic line test |
|---:|---|---|
|1|(11,5)|3,4,5,9|
|1|(13,5)|none|
|1|(13,6)|3,9|
|2|(17,6)|6|
|2|(17,7)|6|

Every relevant majority assignment must accompany each surviving ratio.

### Complete rational ratio reduction

The queue's count-line lemma also gives an exact small list of possible ratios when c≥3. Put R=h+c−1 and N=p−h−c. At most two integers x in [1,c] can satisfy (−qx mod p) in [1,N]. Since q is nonzero and c<p, at least c−2 values of x therefore satisfy qx=r in the field for an integer r in [1,R]. For two such pairs (x,r),(y,s), the determinant ry−sx vanishes modulo p. Its absolute value is strictly less than cR, so if p>cR it vanishes as an integer. Consequently all these pairs have the same rational slope r/x; with only one pair the same conclusion is immediate. The rational slope must occur at least c−2 times in the finite rectangle [1,c]×[1,R]. This proves the completeness of the following lists, rather than only testing selected ratios.

| h | c | Rational ratios q for p>c(h+c−1) |
|---:|---:|---|
|1|3|1/3,1/2,2/3,3/2,2,3|
|1|4|1/2,2|
|2|3|1/3,1/2,2/3,4/3,3/2,2,3,4|
|2|4|1/2,2|
|2|5|2|

The largest threshold is30. For every prime p≤29, the driver uses the exact finite-field count-line test, including minority counts above the rational cutoff. For each listed rational ratio, it separately checks every exceptional characteristic of the resulting one-parameter proof tree whenever that ratio passes the finite count-line test. The c=1 boundary belongs only to topology D. This reduction supplies a complete finite schedule; its proof does not itself certify that every scheduled affine case has closed.

For c=2, the queue subsequently added an exact affine gate from one available small-good pair of normalized scalar s. On the count rectangle (x,t)∈{0,1,2}×{0,1}, the signed weights (1,−2,1,−1,2,−1), in row order t=0 then t=1, annihilate every monomial of total degree at most two. The common-pool count polynomial therefore forces at least one of q,2q,s,q+s,2q+s to equal an integer in [1,h+1]. Thus c=2 can be branched on at most15 explicit affine lines before the profile solver is applied. When h=2 this gate applies separately to both small-good pairs. Its affine branches and every exceptional characteristic still need the exact profile certificates.

There is a useful further consequence for h=2. The direct q or2q branches give q∈{1/2,1,3/2,2,3}. Otherwise write u+iq=r and s+jq=t for i,j∈{0,1,2},r,t∈{1,2,3}. In majority0, s=1−u, so (i+j)q=r+t−1 and q=n/d with1≤n≤5,1≤d≤4. The zero denominator case would force a positive integer at most5 to vanish and is impossible for p≥7. In majority1, s=q−u and (i+j+1)q=r+t, giving q=n/d with2≤n≤6,1≤d≤5. Every denominator is invertible for p≥7. These ratio restrictions are deductions of the gate, not additional completed profile checks.

### Live completion boundary — final freeze 17:10:15 UTC

No full mixed topology is asserted solely from a partial replay. The large4 jobs froze with these exact results:

| Topology | Successful cases | Nodes | Verified duals | Entire completed subfamilies | Remaining schedule |
|---|---:|---:|---:|---|---|
|(4,0,1)|152|3360|2556|Equal pair scalars, and both majority choices for every c=2,3,4, including every required exceptional characteristic.|Only the additional small-prime minority counts: p=11,c=5 and p=13,c=6.|
|(4,1,1)|41|3041|2268|Equal pair scalars and both majority choices for c=2, including every required exceptional characteristic.|c=3,4,5 and additional small-prime minority counts; the completed c=3 rational/finite prefix is retained.|

Neither full topology driver returned its completion flag. The exact missing case keys, successful-case counts, source/checkpoint hashes, and continuation commands are in `research/mixed_large4_status_agent1.json`. The mathematical records are `research/mixed_ratio_4_0_1.json` and `research/mixed_ratio_4_1_1.json`. No unsuccessful leaf was found in a completed case. The unfinished cases are outstanding computations, not claimed contradictions or verified survivors.

The parent reported completion of the equal-scalar and majority0,c=2 subfamilies for all five defective-type5 topologies. Since a type5 defect of mass2 necessarily occupies the minority class in each one-large h=1/2 placement for p≥7, this closes every type5 mass2 defect. Together with the already completed arbitrary mass-one theorem and the other exhaustive branches above, any remaining nonconstant type5 fiber has mass at least3. The global type4 purity theorem and all arbitrary good mass-one gates remain complete.

The final engine also includes exact block-repacking gates: the three good singletons form one binary-zero block of the large-good pair scalar, and when h=2 the two remaining small-good pairs form a second such block. These strengthen the count-line restrictions before the affine profile solver. Their proof and characteristic7/11 handling are part of the parent's ratio-line packet. The completed records above retain all earlier successful certificates and use those additional gates only for later cases.

The other four mixed topology reports belong to the queue and symbolic subtasks. Their final flags must be read from those packets; this synthesis does not promote their earlier partial reports to whole-topology conclusions. The precise general residual is the six-row mixed queue described above, with all equal-scalar branches and all defective-type5 mass-at-most-two branches removed, and with the additional completed large4 subfamilies in this table removed.

If all six rows close with their equal cases, all majority choices and every required field case, the case partition above yields the uniform exclusion of good-cross marked mass p. Combined with the preceding lower mass theorem, that would give marked mass at least p+1 for this shape. Until then, the valid current conclusion is the exhaustive reduction to the listed mixed families, together with the many completed subtheorems. It does not settle other four-type shapes or the original D(C10^4)=37 problem.

## 7. Completed packet map

All published-path entries below are relative to `problems/davenport-c6-rank4/`.

| Mathematical role | Completed packet |
|---|---|
|At least two large good masses|`im-results/good-cross-small-mass-agent1.md`, purity/hard-pool/zero-outlier companions.|
|Global opposite-pair theorem and large-type4 defect|`im-results/good-cross-small-mass-purity-agent1.md`, Sections3–6 and13.|
|All-small good masses, good projections constant|`im-results/good-cross-all-small-type5-agent1.md`; completed16-case replay.|
|Arbitrary good mass-one defects and universal zero-neighbor gates|`im-results/good-cross-small-good-defects-agent1.md`; `sims/good_cross_small_good_defects_agent1.py`; completed replay JSON.|
|Arbitrary type5 mass one, one large good|`im-results/good-cross-type5-mass-one-agent1.md`; companion driver and completed replay JSON.|
|Pure one-large good|`im-results/pure-one-large-proof-agent1.md` and `sims/good_cross_one_large_agent1.py`;923 cases, no failures.|
|Pure two-zero good|`im-results/pure-two-zero-proof-agent1.md`; separate completed pure theorem.|
|Two-zero nonconstant families|`im-results/good-cross-two-zero-defects-agent1.md`; completed118-case record.|
|Remaining good8/12 mass-one boundaries|`im-results/defect8-equal-pool-proof-agent1.md` (234 duals) and `im-results/zero-cross-transfer-agent1.md`; finite zero-branch sweep superseded.|

The separate p=5 five-exterior mass-at-least-six theorem is a material additional advance. It is not needed to justify any row of this good-cross case partition and is not being substituted for a missing mixed-lane certificate.

## Permanent final checkpoint

The [mixed completion manifest](good-cross-mixed-completion-agent1.json) and six adjacent per-topology replay reports preserve the final successful cases and exact outstanding schedule. No complete mixed topology or full uniform good-cross theorem is claimed. The new [count-line reductions](good-cross-ratio-line-agent1.md) and [actual-block repacking proof](type5-repacking-line-agent1.md) are complete independently of the unfinished replay. Every type5 defect of mass two is excluded, so any remaining type5 defect has mass at least three. The [six-declaration Lean transfer audit](good-cross-zero-transfer-reproduction-agent1.md) also passed. All original Davenport solution counts remain unchanged.
