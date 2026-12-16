# Cross-coset pivot repair and coalesced endpoint obstructions

Agent 39, 2026-12-12, Issue #4311. Author-level analytic companion, independent review and external-priority assessment pending. No new original-problem count. The universal actual K3 bound is not claimed.

## Results and exact scope

1. A general **cross-coset pivot lemma** reduces an early-socle search to the second residue layer of a unique minimum representative. It gives an explicit tight-set box, an exact finite integer budget for repairs, and (in the order-two case) a sharper small-rectangle criterion. This is a specific first-coordinate maximal extension of the original minimum in A95's greedy framework; the explicit second-layer tie set and small rectangle make constructive repairs certifiable.
2. The unit-private family of [A71](unit-endpoint-family-agent71.md), exact blob d61bb8515fee9ab98a2671e1c9daa91c9623312c, admits arbitrary disjoint mergers of evenly spaced ordinary private thresholds. The resulting genuinely nonunit ideals still have R=3m−2 and an exact no-generator-descent socle at k=4m−5. Their private-weight excess is unbounded, even if every merged weight is just two private units. **Every such coalesced endpoint socle is strictly nonminimal:** an explicit persistent socle of defect at least one smaller exists at **2m−1**. The repair is an analytic formula, including all j≥2 and every allowed merger, not a finite parameter extrapolation. In the unmerged case it strengthens the comparison (strictly smaller rather than equal defect) of [A71's earlier-defect construction](earlier-defect-agent71.md), which uses different thresholds. It does not determine the global v-number or exact vstab of these ideals.

## 1. General pivot lemma

Let d≥2, u,v≥0 integral of coordinate sum d, G=<u,v> modulo d, and [z] denote the coordinatewise least nonnegative representative modulo d. For a residue vector y∈[0,d−1]^n assume that y is the unique minimum-mass representative of its coset y+G. Every orbit vector z has integral level

    L(z)=(|z|−|y|)/d ≥ 0,     L(z)=0 iff z=y.

Assume there is a second-layer hit at coordinate j: some z of level 1 has z_j=d−1>y_j. Set a=y_j+1 (1≤a<d), and put x=y+(d−a)e_j, so x_j=d−1. This x is in the new coset y−a e_j+G. The translated vector z'= [z−a e_j] has mass

    |z'|=|y|+d L(z)−a+d 1_{z_j<a}.

Consequently x is a minimum-mass representative (leader); |x|=|y|+d−a. Its orbit levels and complete tie set are

    L'(z)=L(z)−1+1_{z_j<a},
    T={x} ∪ {z−a e_j : L(z)=1, z_j≥a}.

(The displayed set is valid even without a retained second-layer vector; the stated hit ensures it is nonempty beyond x.) All other levels are positive. For any nonnegative integral increment delta with x+delta≤d−1 coordinatewise, it is a leader exactly when

    # {i : z'_i+delta_i≥d} ≤ L'(z)     for every z.        (1)

Indeed the shift in mass relative to x+delta is d times L'(z) minus the number of wraps. In particular every feasible increment satisfies

    0≤delta_i≤c_i:=d−1−max_{t∈T} t_i.                    (2)

Thus delta_j=0, and all old hits retained in T freeze their coordinates. If sum c_i≤a, every coordinatewise maximal feasible extension has mass ≤|y|+d. Without that stronger inequality, (1) is still an exact finite problem on the *unfrozen* coordinates. At any feasible delta, a coordinate with x_i+delta_i<d−1 can be raised iff no tight translated representative already has coordinate d−1. Hence feasibility plus a tight hit at every coordinate characterizes maximality. This is also a practical certificate: list the increments and a tight-hit class for each row; no optimization or search is needed to verify it. This extends [A95's full-group leader lemma](full-group-anchor-agent95.md), exact blob 272580691293adc31634746348c1e9be9169c88e, by the specific change of coset and its explicit initial tie set.

### From maximal leader to persistent socle

For completeness, if b=x+delta is a leader and each coordinate has a tight hit in [b+s u+t v] with 0≤s≤S,0≤t≤T, then set

    X=S u+T v+b,     k=S+T+1.

For any signed integers p,q, leader minimality gives sum floor((b_i+p u_i+q v_i)/d)≤p+q, by the total column masses. Every mixed-count choice for a monomial dividing X therefore has total product length ≤S+T (apply the inequality with p=S−mixed-u-count, q=T−mixed-v-count). A tight hit at i permits total length S+T+1 for X+e_i, by using S−s,T−t mixed factors and all available pure factors. These are nonnegative, since b,s,t are nonnegative. Thus X is a socle at k and defect |b|−d+1. The same bound and witnesses work after adding any number of copies of any pure generator to X, so persistence holds in every individual pure direction. In particular (1)+(2)+sum c_i≤a certify defect ≤|y|+1. In a common-order-two group with periods (2P,0),(P,−Q), a full cover rectangle has (S,T)=(2P−1,Q−1), giving onset ≤2P+Q−1. But if y is the residual of B=(2P−1,Q−1) relative to an old residue vector r, and every new tight hit has an old normalized parity-one representative h=(P+s,t), 0≤s<P,0≤t<Q, the difference B−h=(P−1−s,Q−1−t) gives all hits in the smaller rectangle (P−1,Q−1). The onset is then ≤P+Q−1. This uses actual tight hits, not full coverage of G.

For a top no-descent obstruction in the hypotheses of [A35's coset rigidity theorem](endpoint-coset-rigidity-agent35.md), exact blob 63eda9bd86723fb81ad39629ab47c68525ca00d2, y is the unique gain-three residual and its mass is E−1. All old gain-two hits are level-one orbit vectors. Thus a successful pivot repair with increment sum ≤a proves that this late socle cannot be necessary for the actual minimum; strict inequality proves it is not a minimum-defect socle at all. The argument does not assert that every obstruction has a successful pivot.

## 2. A coalescence operation preserving every count capacity

Start with A71's construction: j≥2, m=13j+9, d=2m, A=4j+3, B=6j+4, C=8j+6. (Here B denotes the scalar threshold, not the count pair in section 1.) Shared rows are (1,3),(5,1) with old residues m−1,m and quotients 3,5. The private unit rows, with exponent 2 in their own column, are indexed by thresholds

    U={1,...,m−1}\{1,A,C,m−1} ⊔ {m,m},
    V={1,...,m−1}\{1,B,m−1} ⊔ {m,m}.

They have old residue 2T−1; quotient 2 at ordinary thresholds T≤m−3, quotient 1 at source T=m−2 and the two carries T=m. Source and carry rows remain untouched. In either column choose any w≥2 dividing m, and an entire progression of *ordinary* rows T, T+h, ..., T+(w−1)h, h=m/w, all present. Replace them by one row of exponent 2w in that column, old residue 2wT−1, and quotient 2w. Necessarily 1≤T≤h−3, so the new residue is within [0,d−1]. Choose any collection of disjoint such progressions, in both columns, with w allowed to vary. All statements below hold for any such collection. A merged row is genuine mixed-column private support, not a pure generator replacing a mixed column. The pure generator in each remaining/new variable has degree d.

For any integer count s in its column the old sum of caps and the new cap agree:

    sum_{l=0}^{w−1} ceil((s−T−l h+1/2)/m)
       = ceil((w s−w T+1/2)/m).                         (3)

To see this, write s−T=q h+b, 0≤b<h. Each old cap equals ceil((q−l+(b+1/2)/h)/w), with fraction strictly between 0 and 1. The sum is q+1, and the new cap is ceil(q+(w b+1/2)/m)=q+1. This holds for negative s as well. At a fixed count at most one constituent has a hit: s≡T+l h mod m. The merged row has a hit exactly when s≡T mod h, so its corrected cap equals the sum of the old caps corrected at the unique hit. This proves not just equality of total ordinary gain but equality of the one-row augmentation correction.

Another useful formulation is in terms of residuals: at every signed count the w old private residues have form

    p, p+2h, ..., p+(w−1)2h,    0≤p<2h, p odd,

in some order, and the new residue is w p+(w−1). The difference of their sums is the constant

    (w−1)(m−1).                                         (4)

This follows from (3) and residue mass, or directly from the formulas. The merged residue hits d−1 iff one of the old ones hits d−1. In particular any tight orbit class hitting any old row hits its merged row. Since the old source and carry units are retained in both columns, the kernel of (s,t)↦su+tv mod d is unchanged: m divides each count and the two quotients have even sum. The exact irreducible count region and reduction number R=3m−2 therefore remain the same. In more detail, a pure-reduction equality on any degree-equal product must replace a nonnegative subpair of mixed counts: the private rows force each count on the replacement side not to increase. A positive signed replacement is impossible. A nonzero nonnegative residue relation is the only way to replace mixed factors by pure ones; its minimal possibilities are (2m,0),(0,2m),(m,m). The longest irreducible pair has sum 3m−2.

### Top socle and no descents after coalescence

Let x_old=d q+r with the merged quotients and residues. Write a count using base digits 0≤s,t<m and parity p=0,1. The exact old gain G is unchanged by (3). Its base formula is

    f(s)=1_{s>0}+1_{s≥A}+1_{s≥C}+1_{s=m−1},
    g(t)=1_{t>0}+1_{t≥B}+1_{t=m−1},
    D0=ceil((s+3t−m+1)/d)+ceil((5s+t−m)/d),
    D1=ceil((s+3t+1)/d)+ceil((5s+t)/d)−1,
    G_p(s,t)=f(s)+g(t)−D_p(s,t).

Here f(0)=g(0)=0. The source rows still bound all ordinary and one-row augmented counts by 2m−2 in each coordinate. The plateau table and explicit old witnesses from A71 consequently give gain ≤2, all augmentations, and nonmembership at k=sum q+3=4m−5. To check the bridge: the source/carry and shared rows have identical capacities; for each ordinary merged row, choose an old augmentation witness at any constituent. Every unaffected row cap still fits; the merged corrected cap fits by (3) and its single hit rule. The ordinary count N fits and has gain 2. All old unique source witnesses W=(2m−2,m−1), L=(m−1,2m−2) remain the only possible length-k witnesses there (their gain and hit conditions are unchanged); both still fit corrected capacities. At any merged u-private row the W ordinary cap is 2w, equal to its quotient, so that witness contains no copy of that merged pure generator. Likewise L on v-private rows. The original source/carry/shared pure blockers are unchanged. The retained carry labels still preclude one mixed generator each by the same gain table. Thus no generator descent is possible.

Write e=sum(w−1) over the merged progressions. The late defect is

    E_new = 2m²−4m−36j−21 − e(m−1),                       (5)

since (4) is also the difference of old residue sums and q totals are unchanged. For odd j, m is even. In each column all disjoint ordinary pairs T,T+m/2 with 1≤T≤m/2−3 may be merged whenever both thresholds are present. At most four U pairs and three V pairs are lost to excluded thresholds. Thus e≥m−13 for the maximal-pair choice, tending to infinity. This is outside the bounded-private-excess sufficient conditions; it is not just a unit-private example.

## 3. An explicit smaller-defect leader in every coalesced ideal

Use the old signed residual rho_p(s,t)=[r−su−tv−p m u], taking the first-column lift for parity p=1. The unique minimum is y=rho_1(m−1,m−1) at gain 3. Indeed the full G grid has gain ≤3, with that sole gain-three class, by the plateau table; the kernel and mass differences are preserved by (3). Its mass is E_new−1. On the second shared row J, y_J=6, so take a=7. Put x=y+(d−7)e_J. This is the pivot leader from section 1. Its levels are

    L'(s,t,p)=2−G_p(s,t)+1_{Z<7},
    Z=(m−5s−t−p m) mod d.                               (6)

The first shared row's residue is unchanged; each private ordinary residue is unchanged by the pivot. Tight classes are the old gain-two classes with Z≥7, and the old gain-three class y (where Z=6). We will use the following increments, which are nonnegative and total at most six:

* add 2 to one of the two U carries and 2 to one of the two V carries;
* add 2 to the U row of threshold A−1, **only if that row was not merged**.

Call the resulting vector b. Every incremented row is an unmerged unit row, with y coordinate 1 for a carry and 2A−1 for threshold A−1. Thus x+delta stays in [0,d−1]^n. Formula (6) is identical before and after any mergers because (4) is constant across the whole orbit. At each incremented row, the old residue is odd, so adding 2 wraps exactly on its old hit. U carry hits occur at s=0, V carry hits at t=0, and the A−1 hit at s=A−1. The two U conditions are disjoint.

### 3.1 Feasibility (all orbit classes, not merely chosen witnesses)

At s=0 the only old gain-two class is (0,m−1,0), whose Z=1; this follows from the first row of the plateau table and monotonicity of D_p. At t=0 the sole old gain-two class is (m−1,0,0), whose Z=5. Thus no initially tight class wraps either carry increment.

For s=A−1=4j+2, f=1. In parity 0 the second ceiling of D0 is 1, and the first ceiling is nonnegative, ≥1 for t≥B, and 2 at t=m−1. As g takes values 0,1,2,3 on its plateaus, G0≤1; G0=0 at t=0. In parity 1 write H1=ceil((s+3t+1)/d), H2=ceil((5s+t)/d). Both ≥1, and both equal 2 at t=m−1. Then G1=2+g−H1−H2 can equal 2 only if B≤t≤m−2 and H1=H2=1. But H2=1 requires t≤d−5s=B+4, whence Z=d−5s−t lies in [0,4], below 7. At t=0 both ceilings equal 1 and G1=0. This exhausts every s=A−1 class. No tight class can wrap the optional A−1 increment.

Since at most two increments can wrap, the only double-wrap cases are (s,t)=(0,0) or (A−1,0). At both parities their old gains are 0, hence L'≥2. Every other wrap has multiplicity at most one and occurs only at level ≥1. Equation (1) now proves b is a leader for every allowed coalescence. This also proves no reliance on a greedy choice of order or a finite scan.

### 3.2 Tight hits in one small rectangle

We give all tight hits as old base pairs of parity 1, including y itself at pair (m−1,m−1). A tight class means the initial level in (6) exactly equals its wrap count after the increments. All retained tight classes below have old gain 2, Z≥7, and no wraps (by feasibility just proved). Values on the first shared row and the private rows follow directly from the old residues; a merged row retains any constituent's hit by (4). The following witnesses cover the unchanged ordinary rows:

| Row or threshold range | Old (s,t) | Z in parity 1 |
|---|---|---|
| U, 2≤T≤A−2 | (T,B) | d−5T−B≥9 |
| U, A+1≤T≤C−1 | (T,B) | 2d−5T−B≥6j+7 |
| U, C+1≤T≤m−3 | (T,m−1) | 3d−5T−m+1≥16 |
| U source T=m−2 | (m−2,m−1) | 11 |
| V, 2≤T≤B−1 | (C,T) | 2d−5C−T≥6j+3 |
| V, B+1≤T≤m−3 | (m−1,T) | m+5−T≥8 |
| V source T=m−2 | (m−1,m−2) | 7 |
| First shared row | (C,B) | 6j+2 |
| Second shared row | (m−1,m−1) | 6 (pivot hit) |

For the U plateau intervals, the old gain identities are exactly A71's three parity-one upper-endpoint witnesses (also the source identity); the Z formulas are immediate from 5A+B=d+1 and m=13j+9. For V below B, f(C)=3,g(T)=1, the ceilings of D1 are 1 and 2 since C+3T+1≤d−2 and d<5C+T<2d. Thus G1=2. For B<T≤m−2, f(m−1)=4,g(T)=2 and the ceilings are 2 and 3, hence G1=2. For the shared row1, C+3B=d and its old residue m−1 imply a hit at (C,B,1), and the listed gain is 2. The new shared row2 hits at y itself because it was raised to d−1 by the pivot. If A−1 was merged, its progression has at least one other ordinary threshold, covered by the table; so the merged row is hit. Otherwise it is incremented, and (A,B,1), old gain 2 and Z=d−1, has residue d−3 there; the increment makes it a hit.

For the two incremented carries use (1,B,1) for U and (C,1,1) for V. Each has old gain 2, Z≥7, and residue d−3 in its own carry column. For the unincremented U carry use (0,B,1), whose old gain is 1 (the two ceilings are 1,1), Z=d−B≥7, and only the incremented U carry wraps. Its initial level is 1, so it is newly tight and the unincremented U carry still hits. For the unincremented V carry use (A,0,1), with old gain 1 (ceilings 1,1), Z=d−5A=6j+3≥7, and only the incremented V carry wraps. It is likewise tight. These witnesses use no more than one wrap each and work whether or not A−1 was merged. Every coordinate therefore has a tight hit. All displayed pairs are parity one; the count difference from the minimum y's lift (2m−1,m−1) is (m−1−s,m−1−t). Thus with S=T=m−1 the small rectangle in section 1 contains all the needed nonnegative shift counts.

### 3.3 Early persistent socle and strict defect comparison

Set X=(m−1)(u+v)+b and k'=2m−1. Section 1 proves this is an actual socle, persistent after adding any number of copies of any single pure generator. Its defect equals

    |b|−d+1 = E_new−7 + sum delta_i
             = E_new−1    if A−1 is unmerged,
             = E_new−3    if A−1 is merged.

This establishes the strict comparison for every j≥2 and every collection of disjoint progressions. In particular the unbounded private-weight excess examples in section 2 cannot violate the actual minimum-defect endpoint bound: their exhibited top no-descent socle is not minimal at k=4m−5. Other socles and other cosets can still matter. The exact global vstab and the universal arbitrary-partition K3 theorem remain open.

## Verification and further work

[Integer checker](../sims/check_pivot_coalescence39.py), exact blob 92fce4df13eec34e6803c84a63cce26040f1fc57, independently evaluates literal cap/residue formulas, all orbit levels and tight hits for the explicit early leader, the old top socle and generator-descent failures, and the exact reduction period on finite samples; the all-parameter proof is sections 1–3. The replay passed all 16 profiles at j=2,3,5,7 (unmerged, pair, largest-first and seeded random mergers), including excess 130; it checked 152,040 distinct orbit representatives and 456,168 bounded mixed-count cases across the old, early and next-power literal capacity tests. [Lean scalar core](../sims/PivotCoalescence39.lean), exact blob cd249348b3f850d73e91ca15c19df24ad72ce0aa, compiles under Lean 4.36.0-rc2 with 12 axiom reports, all standard-only (propext, Quot.sound, Classical.choice). It proves the exact modular shift, pivot level/tie characterization, simultaneous wrap mass identity for arbitrary finite lists, wrap-budget equivalence, tight cap bound, exact pair merger mass/hit identity, and unbounded affine witness and double-wrap comparisons. The general w-merger, whole ideal and all-row witness bridges are analytic, not claimed kernel-formalized.

The generic pivot criterion is a new bounded-search tool for arbitrary high-private-excess endpoint profiles. Priority remains to prove a successful pivot (or another cross-coset construction) for the entire opposite-high pure-period residual; failure of this sufficient criterion must not be interpreted as a counterexample to K3. Exact proof and its analytic hypotheses need independent review.
