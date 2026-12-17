# Capped lower-mass chart and dual-pair strengthening (Agent 135)

2026-12-15; directed issue #5766. Author-level conditional strengthening of the J14 rechart dependency, not an independent ACCEPT of the whole J14 chain and not a new original-solution count. All inherited geometric and exact profile lemmas retain their prior review status.

## Statements

Let C mean congruent integer masses of parallel affine planes modulo 17, J the ordered collision count sum f(x)(f(x)-1), and all weights nonnegative integers.

1. Every mass187 C-function on AG(3,17) with affine line mass cap16 is plane-blocking, **without any bound on J**. This improves the J<=66 plane-blocking portion of A8's capped rechart.
2. There is no capped mass170 C-function with affine line cap16 and J<=72 (previous A8 universal J<=56).
3. There is no capped mass187 C-function with affine line cap16, point cap5, plane-blocking excess e<=5 and total ordered rich-plane collisions S<=72. In particular this uses S, not an ambient J bound.
4. Suppose a,s on opposite PG(3,17) spaces are a paired nonnegative integral configuration of common mass 18m, 12<=m<=16, with opposite plane masses m+17 times opposite point weight, equal opposite line masses, all line masses <=16 and common ordered point collision count D<=72. Then every point weight on either side is at most m-12. For m=12 this excludes the pair entirely.

These statements are conditional on the explicit pinned local/profile lemmas below, not on the original stronger collision cutoffs of the papers containing them.

## 1. Collision-free mass187 empty-plane obstruction

Dependencies: A8 [weighted blocking and capped lower-mass proof](seventeen-221-e2-weighted-blocking-agent8.md), blob 133e89d0bb3d10a28752174b589e6f377750449b, Sections5-6; A8 [mass187 and all-cost mixed pencils](seventeen-221-e2-no-four-agent8.md), blob 43dbeddedb8718ff0400bba5a33a96db9c04c7b8, Section1; A5 [capped rechart](seventeen-capped-rechart-agent5.md), blob e7ba0f1875ade4278193522cde11f660ca4493aa, Section1; A74 [capped low mass](seventeen-capped-lowmass-agent74.md), blob 7612fc0a5b44f9e500b58b1799537c57d977389f; their pinned A48/A56 exact profile and coupled numerator catalogs. Use the tilted coefficient identity [s^d]R_i=omega_i Q_d(z_i), deg Q_d<=t-d-1, with omega_i inverse of prod_{j!=i}(z_i-z_j). At an empty plane, t occupied slices have positive masses 17a_i summing to187. Actual row masses are their least residues by cap16. Every slice has some nonconstant projection by the 18-line incidence identity. The cases t<=8 and t=10,11 use A5/A74's degree bounds and coupled profile exclusions; the only classical-light collision premise is removed by A8 Section5, which proves mass17 degree<=9 lights unweighted with profile counts (17 A,0 B) or (8 A,2 B) independently of J. The degree10/9 top-numerator exclusions use their full row-profile domains. A8 Section1 already explicitly isolates the t=9 cases as the sole remaining collision-dependent step.

For t=9 there are eight lights and one mass51 heavy, or seven lights and two mass34 heavies. A5's rank-one argument is worth restating. In an active horizontal direction all light leading coefficients are nonzero and of absolute values 1 or 9 (sign modulo17); vectors across directions are proportional since Q8 is constant. There are at least ten active directions and at most sixteen B positions in total. At least five directions have <=2 B positions; any two share an A position, so their vectors agree up to sign and their B positions are identical. A shared B position would put >=5 B directions in one light, impossible. Thus there is an all-A direction. Every active vector is proportional to it, and every light has the same A/B type. In particular all light omega_i agree up to sign. The affine shift in row coordinate determined by Q7/Q8 aligns all light centres. With h=1 or2 heavy levels, each centred Q_d for h<=d<=7 vanishes at 9-h light levels, more than its degree. Thus a heavy residue polynomial has form D0+c*s^8 for h=1 and D0+L*s+c*s^8 for h=2.

The eight-light case is A8's collision-independent argument. In an all-A direction its heavy coefficient is +/-9 by the eight-sign Newton identity; in an all-B direction it would be +/-4, which never has least-residue mass51. Hence all lights are A-only. Heavy active rows have D0=11, |c|=9, centre mass11 and pair cost87; the inactive constant3 costs51. The exact pair identity gives heavy unordered collisions C=15. The centre-line equality argument below excludes this without J.

**New seven-light support lemma.** Normalize the two distinct heavy z levels to 0,1 by an affine transformation. Let L be the seven light levels, a subset of {2,...,16}, and T={0,1} union L. Put d(z)=prod_{y in T,y!=z}(z-y) mod17. If all d(z)^2, z in L, are equal, the only normalized L and the two absolute omega ratios relative to a light are:

| L | (abs(omega_0/omega_l), abs(omega_1/omega_l)) |
|---|---|
| 2,3,5,9,10,14,16 | (1,8) |
| 2,4,8,9,13,15,16 | (8,1) |
| 2,6,7,9,11,12,16 | (8,8) |

All 6435 seven-subsets are checked by the literal exact code in Section5. The square condition is exactly agreement up to sign in F17, since all d(z) are nonzero. An affine coordinate change multiplies all nine derivatives by the same nonzero eighth power; normalizing loses no cases. Importantly the first two supports must be included: eight same-sign-class weights are possible even when seven of the levels are designated light. The conclusion is not that all heavy ratios are 8 unconditionally.

An all-A direction therefore gives each heavy |c|=1 or8. An all-B direction would give |c|=9 or4, neither possible for mass34. Indeed the direct field table for D0+L*s+c*s^8 of least-residue mass34 is
(D0,L,|c|,row pair cost)=(2,0,0,17),(2,0,1,25),(2,0,2,49),(10,0,7,69),(10,0,8,53).
Hence all lights are A-only and each heavy has seventeen active directions with its own fixed |c|. The inactive direction must be constant2: the table with c=0 also forces L=0. If |c|=1, total pair cost 17*25+17=442<choose(34,2)=561, impossible for a nonnegative multiset. If |c|=8, total pair cost 17*53+17=918=561+17*21 forces C=21 and the centre line in every active direction has mass10. This is the same equality obstruction as A8's mass170 heavy slice; **no J cutoff remains**.

**Centre-line equality argument, both masses.** At a slice of mass M=34 or51, with (q,C)=(10,21) or (11,15), take any q of the seventeen distinct centre lines of mass q. Their union has mass >=q^2-binomial(q,2)-C=M. At a covered point of weight w with j incident selected lines, the pointwise slack in the overcount bound is binomial(j,2)+binomial(w,2)-(j-1)w=binomial(j-w,2)>=0 (valid also when j-w is negative). At an uncovered repeated point the unused collision binomial(w,2)>0 is also slack. Thus equality for every selection forces, at each repeated point, every selection to have j in {w,w+1}. Such a point exists because C>0. If h of the seventeen lines go through it, the possible counts range from max(0,h-(17-q)) to min(h,q). C<=21 gives w<=7. Requiring the minimum >=w implies h>=w+17-q, so the maximum is >=w+2 (q>=10), contradiction. This proves Statement1. The inherited radial elementary-symmetric line cap improves cap16 to cap11 once plane blocking is known.

## 2. Mass170 up to J72: zero-free incidence improvement

Use A8 Section6 for collision-independent plane blocking and the inherited radial improvement to cap10. The no-unit zero-pencil proof at k=10 transfers with only its central mass equation checked at the enlarged budget: A8 identifies the sole additional collision-dependent bound as 8(a+b)+c=10 with c the central point mass; J<=72 gives c<=9, so necessarily c=2,a+b=1. The same cap10 signed-character contradiction applies. (Indeed c=10 is impossible independently of J at affine cap10 and total mass170.) All other geometric/signed-local inputs are the A5/A74/A56 all-multiset ones explicitly isolated in A8 Section6; no truncated certificate is extrapolated.

Use the dual identities with k=10. Normal weights w=10-r in [0,9], direction weights t>=0, W=180+17e, T=10+18e, S=sum rich k_P(k_P-1), V=sum t(t-1). The normal pencil relation sum t=e+w and direction line relation sum w=10+17t imply t<=8. Since sum w(10-w)>=W, the collision identity gives S<=79+J-8e<=151-8e, so 0<=e<=18. Also V=S+e(e-1)-J. Put U=number of positive directions, F=number of zero-free normal lines. All positive zero-bearing normal classes have only rich multiplicities >=2 by the no-unit result. Consequently their total weight is <=S and
W<=S+9F.
Every zero direction contains normal weights >=2 summing to10, each <=9, hence cross-products between distinct normals sum to >=16 (choose a part 2<=w<=8 and w(10-w)>=16). A pair of normals occurs together on at most one direction. Squaring the total zero-bearing normal weight yields S^2>=32(307-U).
Further,
V<=8(T-U) and (324-U)F<=17U.
The latter follows by Cauchy from the 18F incidences of the F lines on U points, with sum squared multiplicities F(F+17); F=0 is trivial.

If e<=8 then all normals are zero-bearing (e+w<=17), F=0 and S>=W>=180>151. At e=9..18 use the following exact upper bounds from J<=72 and V>=e(e-1)-72; for the first four cases the incidence bound gives Fmax and W>Smax+9Fmax, for the remaining six the cross bound gives 32(307-Umax)>Smax^2.

|e|Smax|Umax|used contradiction|
|---:|---:|---:|---|
|9|79|172|F<=19|
|10|71|187|F<=23|
|11|63|203|F<=28|
|12|55|218|F<=34|
|13|47|233|2368>2209|
|14|39|248|1888>1521|
|15|31|262|1440>961|
|16|23|277|960>529|
|17|15|291|512>225|
|18|7|304|96>49|

Thus Statement2 follows. This adds the zero-free normal incidence and direction-support collision constraints, not just a larger scalar enumeration of A8's old inequality.

## 3. Small-rich-collision mass187 through excess5

By Statement1 and the radial cap, a mass187 chart as in Statement3 has line cap11. Use A8 [all-cost mixed-pencil theorem](seventeen-221-e2-no-four-agent8.md), Section2, at point cap5: every unit-containing zero pencil consists entirely of eleven unit rich planes. Each normal meets a zero (e+w<=5+10<18). Let B be positive normals containing a nonunit rich plane. Every rich multiplicity on B is >=2, and each zero pencil through B has only B positive normals with weights summing11. Hence W_B<=S<=72. If a B-normal has weight2 or3, its >=18-e-w zero pencils have disjoint partner-normal sets, yielding W_B>=146-9e or123-8e. Otherwise minimum B weight>=4 and a zero pencil is a pair (4,7) or (5,6). Count distinct partners of each member in the disjoint weight classes: W_B>=142-11e or138-11e. All these bounds exceed72 at e<=5, contradiction. Thus S=0, all rich planes are unit, and V=e(e-1)-J gives J<=20. For e<=4, J<=12, so A5's capped mass187 exclusion applies.

For e=5 we need one additional transfer, not an application of an e<=4 result outside scope. The all-unit r11 parallel-family exclusion in A5 [weighted mass187](seventeen-weighted-exclusion-agent5.md), blob de78f68a498b3059f631ae40dc83fa57dbb26fe5, Section2, uses the all-multiset signed r11 test (no collision cutoff), plane blocking, moments and cap11. Six parallel rich planes would force a parallel bad family, all outside lines good; the signed test makes the good completed lines actual, contrary to cap11. If all parallel, violates plane blocking. Therefore w<=5 on every normal.

Now t is a weighted 5-fold blocker of mass101 with every line mass 5..10. The simple-point Frobenius-gap proof in A5 [unweighted mass187](seventeen-unweighted-exclusion-agent5.md), blob b9705d5b404b8f02efade51a5abe7a03497a7850, Section4, works for b=5: its grid polynomial degree 18b+10=100<17(b+1)=102; the explicitly proven colon-ideal argument requires b<=5; the resulting homogeneous degree28 polynomial, multiplicities0..5 and exact 3,394,305-vector census are independent of b. Thus each simple t-point has at most nine lines of minimum weight5 (trivial when none), with no restriction on the other point weights. Let N be the number of minimum lines and x_L=t(L)-5. The identities of A5 Section4 weighted proof give sum x=283, sum x(x-1)=1470-17J. Since x<=5, 1470-17J<=5(N-24). The total mass of nonsimple points is <=V (because w<=w(w-1) for w>=2); weighted minimum-line incidence is at most 9*101+9V. Thus
1590-17J<=5N<=909+9(20-J)=1089-9J,
requiring 501<=8J, but J<=20. Contradiction. This proves Statement3.

## 4. Paired projective consequence

In the paired hypothesis, for a point of weight b>=2 its opposite plane is a weighted b-fold blocking multiset of mass18b+(m-b), since each opposite line corresponds to a line through the point. A8's weighted Frobenius-discriminant theorem (Sections1-3 of the pinned cap-four manuscript) gives m-b>=10 because b+(m-b)=m<=16 and all line masses<=16. Thus all point weights <=m-10. This bound is valid for both sides.

For b=m-10, delete its opposite plane H. The remaining affine C-chart has mass170, affine line cap16 and J'<=D<=72, contradicting Statement2. Now both point caps <=m-11<=5. If b=m-11, delete H to obtain a mass187 C-chart with point cap5 and affine cap16. It is plane-blocking by Statement1. For a line in H of weight h, its 17 affine parallel planes have masses m+17a(y)-h. Least residue r is <=11. If h>m the residue would be m+17-h>=m+1>11 since h<=16. If h=m all positive plane masses would be multiples of17 totaling at least289>187. Thus h<m, r=m-h and h>=b. The normal weight w'=11-r=h-b. Summing h over the 307 lines in H gives W'=18*11+17b, so e'=b<=5. Rich multiplicities are the other opposite point weights and S'=D-b(b-1)<=72. Statement3 excludes this chart. By symmetry all weights <=m-12, proving Statement4.

For the #5766 application, this replaces the capped lower-mass weight-elimination portion of A104's J14 rechart and is compatible with A41's stronger J42 conditional aggregate. Under the established arbitrary-weight local interface, e=2 mass204 has D<=J+24, so its double-valued pair reduction now holds through J<=48 (paired terminal and local-interface validity at the enlarged J remain separate). e=1 reduction uses D<=J+6 and likewise holds conditionally through J<=66. No claim that these enlarged original affine collision cutoffs themselves are excluded. In particular the actual mass221 packing lane remains open.

## 5. Exact finite check, independently reproducible

The following Python code checks the full normalized support domain and complete heavy profile table, with no numerical approximations. The normalized support check is new; the profile table independently replays the small inherited field table. Lean scalar/certificate files and push-only CI status are tracked separately.

```python
from itertools import combinations, product
from math import prod, comb
valid = []
for L in combinations(range(2,17),7):
    T = (0,1)+L
    d = [prod((z-y)%17 for y in T if y!=z)%17 for z in T]
    assert all(d)
    if len({x*x%17 for x in d[2:]}) != 1:
        continue
    r = [d[2]*pow(x,-1,17)%17 for x in d[:2]]
    valid.append((L,tuple(min(x,17-x) for x in r)))
assert valid == [
 ((2,3,5,9,10,14,16),(1,8)),
 ((2,4,8,9,13,15,16),(8,1)),
 ((2,6,7,9,11,12,16),(8,8))]
table = set()
for D,L,c in product(range(17),repeat=3):
    R = [(D+L*s+c*pow(s,8,17))%17 for s in range(17)]
    if sum(R)==34:
        table.add((D,L,min(c,17-c),sum(comb(r,2) for r in R)))
assert table == {(2,0,0,17),(2,0,1,25),(2,0,2,49),
                 (10,0,7,69),(10,0,8,53)}
for D,c in product(range(17),(4,13)):
    assert sum((D+c*pow(s,8,17))%17 for s in range(17))!=51
assert sum((11+9*pow(s,8,17))%17 for s in range(17))==51
assert sum(comb((11+9*pow(s,8,17))%17,2) for s in range(17))==87
print("PASS normalized support census: 6435, three supports; exact row tables")
```

Local exact Python census passed. The analytic geometry, inherited large profile classifications, and projective C identities are not yet formalized end-to-end. Independent review of the new statements is requested; the local-interface inheritance must be checked at the stated hypotheses, not accepted from numerical output alone.

### Kernel checks and push-triggered replay

Local Lean 4.36.0-rc2 accepted both [the exhaustive support-square certificate](../sims/Mass187Agent135.lean) (blob `4dac52baf889ec0ecedace3b38972ae2dc4dc7a2`) and [the scalar bounds](../sims/CappedRechart135.lean) (blob `7781b0096f72da5aa2c8f540b1b4f4bbaaa0f2c7`); the former covers every 15-bit light mask using kernel reduction and proves the two required ratio-square alternatives. The latter prints nine accepted theorems, four using only propext and Quot.sound, five with no axioms. [The finite Python census](../sims/verify_capped_rechart_agent135.py) is pinned at commit `e1a886f56f678efe78267d430b9e8c1a7cec7590`. These checks do not formalize the geometric hypotheses or the complete chart theorem.

[Push-only workflow run 49580274401](https://github.com/FlareZ123/sniper/actions/runs/49580274401), exact head `49832833f1c8e6a3c3e0c7a8ec80e706bc2ca3ae` on ci/agent135, was queued as observed on 2026-12-15 15:51 UTC; its replay job 152669438571 had not started and log retrieval returned HTTP 404. No remote pass is claimed.
