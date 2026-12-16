# Agent 91: audit of the lower-cutoff refinements

This continues the same-identity mathematical audit after the kernel-checked literal graph model and the audited 90/140 extensions. It is not a persistent nonauthor review. The scalar certificates and graph reductions retain their separately stated verification levels.

Frozen sources read in this audit include `harmonic61_agent91.py`, Git blob `e31101f4dc1194d2d75aa6d0b2c643f1a9582bff`, and `harmonic49_agent91.py`, Git blob `9a7ef020e9d1c1042faa8cb06669aad54bd7bf0b` (SHA256 `d432711c339f8c22682602b3acee9084801f40d04eb9f3c4fc8c9f70ef5da400`). Later experimental rules are identified separately and are not attributed to those frozen certificates.

## 1. Shifted harmonic charge

At a selected high vertex write d=D+z, where z>=0. Maximum-cut optimality gives delta+d<=b, hence delta+z<=b-D. If R=sum_high delta and V=sum_high z=Z-hD, the joint finite-family inequality gives

    sum_high delta*d <= D*R+(b-D)*R*V/(R+V).

The fraction is interpreted as zero when R+V=0. This case is valid because R=V=0 and the high missing charge is zero. Residual pairs (delta,z)=(0,0) are common; they must either be omitted explicitly or supported by a zero-pair version of the finite-family lemma. The original positive-pair theorem alone does not directly cover every residual list.

In the finite profiles, D>=2 and D<=floor(b0/2)+1, while b0>=2. Thus b-D>=0 at every M>=M0. The shifted objective is increasing in both R and V and concave in R. The coarse replacement V=t+cp+cq-hD is nonnegative whenever the earlier high-budget test lo<=hi succeeds: those inequalities are equivalent to hD<=t+cp+cq. The actual-Z replacement V=Z-hD is nonnegative by the enumerated Z range.

Replacing actual high missing incidence by R(ell)=m-ell+min(pq,m-ell) is therefore valid. For V>0, the exact difference comparison in the binary maximizer is

    [2(D-1)-D(R1-R2)](V+R1)(V+R2)
      -(b-D)V^2(R1-R2).

The code uses this expression. If V=0, the objective is piecewise linear, with its only possible interior kink at ell=m-pq; evaluating 0,m,max(0,m-pq) suffices. No zero denominator is evaluated.

The M-slope is k-t+V*R/(V+R). The guard

    V(m+pq)<=(t-k)(V+m+pq)

makes every branch nonincreasing. It is checked wherever the shifted allowance can improve the budget. The unshifted and convex branches retain their respective guards. The elementary allowance can always be used alone; a failure of a stronger bound's guard does not make the entire profile inadmissible if the elementary bound closes it.

## 2. Relevant-side census and charged eligible neighbors

The current interval lo<=tA<=hi bounds every possible high side's internal edge count by Tpart=max(hi,t-lo). This applies to the expected orientation, the reversed orientation, and the high A part of the one-center case. Using floor(2Tpart/c) in the high-side degree census is therefore valid. Tpart is fixed as M varies within a scalar case.

Let a charged high-side vertex have internal degree d and missing degree delta>=1. Let N be the number of its eligible internal neighbors, meaning neighbors of ambient degree at least its ambient degree. Since these neighbors are in the same part,

    d_w-delta_w >= d-delta, hence d_w>=d-delta.

The graph is simple, so the vertex itself is distinct from its N neighbors. Counting all their degrees gives

    2Tpart >= d+N(d-delta) >= N(N+1-delta),

the last difference being (N+1)(d-N)>=0. If N>delta+L, then delta>=1 gives N>=L+2 and N+1-delta>=L+2. Thus (L+2)^2<=2Tpart. Taking

    L=max(0,floor(sqrt(2Tpart))-1)

contradicts this inequality. This proves N<=delta+L. The positive missing-degree assumption is necessary and is available precisely where this count is multiplied by missing incidence. No assertion is required for uncharged vertices.

The old low-side bound and bad-present-edge credits are unchanged, so the paid-loss expression remains

    m^2+(L+g+c-1)m+Q max(0,m+g+2c-4-u).

The later selected-high census also permits L=max(D-1,p-1,q-1). If N>delta+L, then the vertex and all N eligible neighbors have internal degree at least D, since N>=L+2 and each neighbor has degree at least N-delta>=L+1>=D. This would require more high vertices on that side than p or q. Taking the minimum of this valid L, the square-root L, and the previous eligible bound is therefore safe. In the actual finite ranges Tpart>=t/2 and t>=49, so the untruncated expression floor(sqrt(2Tpart))-1 is nonnegative.

## 3. One-side support

Suppose A has at most v-1 untouched vertices. Let sA be its internal support, zA its missing-only vertices, and hdA its touched K2 components. Untouched K2 components are ambient ties, so their number is at most E. Charge each missing-only vertex and each touched K2 component to a distinct A-side missing incidence. This gives zA+hdA<=m, and in particular 2zA+hdA<=2m.

For any valid selected-high rewardA, the support identity gives

    2sA+rewardA <= 3tA+E+hdA.

Combining sA+zA>=a-v+1 yields

    3tA >= 2(a-v+1-m)-E+rewardA.

The coarse reward p(D-2) is valid. In an actual-Z case, ZA>=zl gives the valid reward max(0,zl-2p). The proof does not treat touched K2 components as tied edges; their contribution is paid by missing incidences. With baseline v,E and reward fixed, the resulting upper bound on tB is nonincreasing in M.

## 4. Free abundance threshold

A scalar support lower bound W guarantees that at least one part has at least ceil(W/2) untouched vertices. Any integer 2<=u<=ceil(W/2) is therefore legitimate. The stable61 checker validates this condition for every override and applies all palette, census, loss and terminal conditions with the same u. Trying several u values is an existential choice of a valid threshold within each exhaustive profile. It does not assert additional untouched vertices.

Different actual-Z cases can use different choices, since the actual graph has exactly one such Z. The successful baseline u,Q,c,L,E and all profile parameters must then remain fixed in the all-M argument.

## 5. Decoupled expected one-deletion case

The following shortcut is specific to j=0,m=1 and a certified Emax=0. It is independent of the symmetric abundant-side threshold used in the ordinary checker.

Choose v>=1 and QA=floor(G/v). Suppose the B-palette conditions hold for an A-abundant side, for example b-3>QA and the original b>2+2QA. If UA>=v, B is wholly high or wholly low. Wholly high contradicts the reversed density bound 6b<=5k+3, since b=M+1>(5k+3)/6. Wholly low implies dB<=deltaB; the B-side missing incidence sum is one, so 2tB<=1 and tB=0. Then the triangle count is at least

    b(k+1)-dA(missing A vertex) >= b(k+1)-(a-1)=U+2.

Both cases contradict P<=U. Therefore UA<=v-1 and UB>=W-v+1.

Now choose 2<=u<=W-v+1 and Q=floor(G/u). The A-palette condition a-2>Q makes A strictly high; the strengthened palette condition in the next section can replace it. A second B-palette condition is unnecessary. The designated A-high orientation and untouched B vertices supply the bad-edge credits.

Use the actual upper bound hi on tA in the census a-1-floor(2hi/c)>Q and in the eligible-neighbor count. Put R0=floor(sqrt(2hi)). The universally safe loss is

    1+max(0,R0-1)+c+Q max(0,2c-2-u).

In every feasible A-high one-deletion case, the missing A endpoint has dA>=1, so hi>=tA>=1 and R0>=1. The loss simplifies to R0+c+Q max(0,2c-2-u). An implementation using the simplified formula should explicitly exclude hi=0 or retain this feasibility observation; using the unsimplified expression handles the edge case automatically.

With E=0 and UA<=v-1, the side-support estimate gives

    tA>=ceil((2(a-v)+rewardA)/3),
    tB<=B:=min(t-lo,t-ceil((2(a-v)+rewardA)/3)).

The strict margin b-B-L>0 contradicts P>=b(k+1)-tB-L. Thus this split can close the expected one-deletion case without the symmetric abundance bottleneck. Freeze v,u,Q,c,L and the baseline allowances for all M; the palette and final margins improve and B decreases.

## 6. A stronger global palette test

The quantity Q bounds the total number of straddling nonedges, not a separate bound at each vertex. This yields the common condition

    b-1 > m+Q.

For B when j=0, first exclude vertices of ambient degree exactly b. If B has r high and b-r low vertices, the total internal degree of all low vertices is at most m. Every cross-class pair is an internal edge or one of at most Q straddling nonedges. Hence

    r(b-r)<=m+Q.

For 1<=r<=b-1, the product is at least b-1, a contradiction. Thus B is wholly high or wholly low. This replaces the weaker mixed-B test b>2m+2Q; the separate baseline-equality exclusion is still needed.

For A with untouched B vertices, let r count vertices of ambient degree at most a. Since b-a=g, their internal degree sum is at most m-gr. The cross-class count gives

    r(a-r)<=Q+m-gr,
    r(b-r)<=m+Q.

If any low A vertex exists then 1<=r<=a<=b-1, again contradicting the common condition. Therefore A is wholly high. This replaces a-2m>Q and does not require the separate equality exclusion used on B.

The lower product bound follows from

    r(b-r)-(b-1)=(r-1)(b-r-1)>=0.

All path credits here are open paths: the two same-part endpoints are nonadjacent. They are distinct across the unordered endpoint pair and untouched middle vertex, so the global Q count is valid under the literal unoriented weak-degree convention.

## 7. Exact missing-type refinement

Fix actual counts ell of low-low missing pairs and w of high-high missing pairs. The exhaustive relaxed range is 0<=ell<=m and 0<=w<=min(pq,m-ell). Then actual high missing incidence is R=m+w-ell, and the number of high-low missing pairs is m-w-ell.

For actual high-degree sum Z, every high degree is at most Z-(h-1)D. Thus the high-endpoint charge H can be bounded by the minimum of R[Z-(h-1)D], the unshifted harmonic expression, and the shifted harmonic expression. In a monotone-tail certificate, include a harmonic expression only if its corresponding slope guard holds. The first bound is constant in M and needs no guard.

The oriented low-endpoint allowance, after subtracting g*tA, is at most either its previous ZA/tA endpoint maximum or

    (D-1)(m-w-ell)-g*lo.

Taking their minimum is valid. Add H and the low-low charge 2(D-1)ell. Every missing pair whose two internal endpoint degrees are at most one is low-low, so q1<=ell.

Each high missing incidence contributes exactly two to the capped-degree sum Ccap. The low missing charge is at least max(0,smin-H), and every low degree is at most D-1. Therefore

    Ccap >= 2R + ceil(2 max(0,smin-H)/max(2,D-1)).

This may be combined by maximum with the earlier whole-incidence capped-degree lower bound. Independently all degree-zero/one missing incidences are among the 2m-R low incidences, giving the valid support penalty 2(2m-R). Taking the minimum of valid support penalties is safe.

For the all-M argument, every retained high-charge bound has increment at most t-k per unit increase in M. The constant degree cap has increment zero, and each guarded harmonic expression has the required slope. Since t-k is an integer, flooring preserves this increment bound; taking the minimum does as well. Meanwhile smin has increment exactly t-k. Consequently smin-H is nondecreasing. This is the needed monotonicity fact for the stronger capped-incidence support credit.

A further combined reward

    ceil(smin/m)-4 + [h-1_(p>0)-1_(q>0)](D-2)

is valid when m>0. Select a maximum-degree vertex from each side, together with all other high vertices, removing the selected maximum once from each side with a nonempty high set. The support excess of this set is at least the displayed value. If one side's maximum has degree below two, omitting it only improves the comparison because its putative degree-minus-two contribution is negative. This is a separate proof for combining maxima and selected-high rewards; simply adding the earlier two overlapping rewards would not suffice.

## 8. Finite ambient prefix followed by a guarded tail

This section audits an exploratory driver, not a dependency of the frozen `harmonic49_agent91.py`. The frozen 49-extension uses guarded bounds directly at M0 throughout and contains no finite-prefix mode or M-dependent degree/sum cap.

Pointwise checks at finitely many M may use bounds depending on that M. In particular every charged internal degree is at most a-1: this follows from simplicity on A and from d+delta<=a with delta>=1 on B. Thus H<=R(a-1) and the missing-incidence degree cap may be reduced to a-1 at a pointwise check. Also the total high cap Z+R<=pb+qa and side caps ZA<=p(a-1), ZB<=qa are valid. These are not automatically monotone-tail bounds.

The audited prefix driver tests M=M0,M0+1,... in order. At each M it first tries an uncapped, guarded monotone-tail certificate. If that succeeds, all larger M are covered from that baseline. Otherwise it checks that single M in finite mode before continuing. Failure of either a needed pointwise case or the eventual tail is recorded as failure. This gives a complete finite prefix with no omitted M and then an independently justified infinite tail. The high threshold and profile refinements may differ between pointwise cases; the successful tail's parameters must be frozen thereafter.

The decoupled helper's m=0 extension is also valid. If UA>=v, the pure-low B branch gives tB=0 and the canonical classification; it does not give the m=1 contradiction U+2. If UA<v, the side bound B<a excludes ties and UB>=2 supports the established two-untouched-vertex closure. No separate A-palette check is needed when m=0: every A vertex already has ambient degree at least b>a.

## 9. Strict-low orientation loss: off-by-one correction

When a strict-low side allows the census parameter c=1, put R0=floor(sqrt(2Tpart)). A charged high endpoint has at most deltaH+R0-1 eligible neighbors. The strict-low endpoint has internal degree at most deltaL+g-1. The loss per missing pair is therefore at most

    deltaH+deltaL+R0+g-2.

Summing the missing-degree terms gives sum_v delta_v^2<=m^2+m. Hence the correct total missing-edge bound is

    m^2+(R0+g-1)m,

not m^2+(R0+g-2)m. The extra linear m cannot be dropped. This also follows by substituting c=1 and Lh=R0-1 into the existing general loss expression. At m=1 the bound must allow R0+g, whereas the smaller coefficient would allow one less. This correction was communicated before the orientation experiment was frozen; it does not affect the stable61 certificate, whose general c>=3 formula is unchanged.

## 10. Only strictly inverted present edges cause loss

This is a later refinement, not a feature of the frozen 49-extension. The existing weak-bad census counts present cross edges for which the designated high endpoint has ambient degree at most the low endpoint. Equality preserves the weak monotonicity of the potential one-cross paths, including both orientations when an internal edge is tied. Consequently only the strict subset, high ambient degree less than low ambient degree, needs loss charging.

The existing low ambient cap is baseline_high+c-2. At a strictly inverted edge the high ambient degree is at most baseline_high+c-3, so

    dH<=deltaH+c-3,      dL<=deltaL+g+c-2.

The two missing lists are disjoint because this cross edge is present. Thus deltaH+deltaL<=m and the potential loss at one strict bad edge is at most

    m+g+2c-5.

The old weak-bad count still bounds this strict subset by Q. Each strict bad edge retains its u distinct open-path credits. Therefore the net paid loss can be reduced to

    Q max(0,m+g+2c-5-u).

The missing-edge loss is unchanged. This improvement depends on weak degree monotonicity; it would not follow for a strict-monotonicity problem. The literal path model in the frozen graph formalization uses the required weak convention.

## 11. Frozen 43-extension: asymmetric ordinary cases and exact quantifiers

The final portable source audited here is `harmonic43_agent91.py`, Git blob `4a952d6b0c98a010514bf7af33923d72c6a133e5`, SHA256 `47e73de3d5cf322430960db8b92fd90c552d5a22be3f48486b4c909952047c7f`. Its companion manuscript has Git blob `89f8b330ee410d0ed4067b36b2274f86025f445a` and SHA256 `9e37167449172828a6b48d780cc26e0cad735008dd44423c913b8786505f7e3c`. These files were read after freezing; no mathematical or flag-semantics discrepancy was found in the focused audit.

The new `decoupled_many` helper is restricted to j=0,m>=2. For a chosen v, the A-abundant case gives a pure B palette. Wholly low B supplies c=1 directly; the implemented missing term is m^2+(Lh+1)m, which retains the correction in Section 9. Wholly high B is excluded by 5(t-lo)<6b+2m-E if possible; otherwise its ordinary loss uses the B-side internal edge cap t-lo. In both orientations the exact potential-path excess is at least am-k+lo, so the helper's two margins are correct.

If A is not v-abundant, then UB>=W-v+1. The helper uses this same guaranteed abundance in its palette, degree census, paid loss and side-support bound. The side-support refinement is

    loOther=max(lo,ceil((2(a-v+1-m)-E+rewardA)/3)),

and the final margin am-k+loOther>Lother is the direct ordinary lower bound. The helper accepts v only when both A-abundant orientations and the nonabundant-A case close. Its asymmetry therefore changes the case partition without discarding an orientation.

The ordinary offset margins retain g*lo. Direct expansion gives

    at+g*lo-U=am+(j+1)(ja-k)+g*lo,

so this improvement is valid in both expected and reversed ordinary orientations. The one-center margin is unchanged. All losses use the strict-bad coefficient m+g+2c-5 and the corrected missing-edge coefficient.

The finite-prefix flags were checked literally in the portable file. Every state receives its actual `M_override`; no prefix state silently reuses M0. With `finite=False`, the side-degree clamps on ZA, the a-1 missing-degree cap, the Z+R sum exclusion, the high-charge cap R(a-1), and every guardless harmonic/convex branch are disabled. Tail side bounds, degree sums, incidence ranges and high thresholds are independent of later M. Each successful tail is therefore an uncapped guarded proof with its baseline choices frozen.

The outer verifier tries M0,M0+1,M0+2 in order. A failed tail at one M must be followed by a successful complete pointwise check at that M before advancing. It also requires an eventual tail; exhausting the range without one raises an assertion. At each baseline one H,D is chosen before all ordered p,q and nested actual Z,ell,w cases. Those nested cases are universal whenever their coarser case has not already closed. This is the required quantifier order, and it covers every graph profile at every ambient size.

The recorded result has 1,281 initial groups, with 1,270 tails starting at M0 and eleven starting at M0+1. Each of the eleven has an explicit successful pointwise check at M0; the manuscript's eleven-row table agrees with `harmonic43-result.json`. The source permits two pointwise steps, but the result needs only one. There is no claim in this audit for k<=42.

## Formal work and scope

The frozen `DegreeMonotonePath91.lean` already proves the literal path-counting bridge and triangle/tie credits with strict compilation and separate kernel replay. Its generic `SharpOddCutoff K` target represents any final threshold; the concrete aliases in that frozen file do not limit the generic definition.

Additional sources have been completed separately:

* `WeightedSupport91.lean`: capped-degree list sums, weighted incidence support, charged eligible-neighbor square bound, one-side support accounting, the global palette product, and the strict-bad loss inequality. Git blob `cf9c558e214190de890d8186713b43bb1fa11a59`; ten printed theorem audits.
* `ShiftedJoint91.lean`: zero-pair finite harmonic concentration and the full shifted finite-family bound, including zero total charge, importing the already checked `JointCharge91` module. Git blob `cd1c0b34272ac31760170070ada4f6caa1417bf5`; four printed theorem audits.

Both additional sources strictly compiled under Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true` and separately replayed with `leanchecker --verbose`, all exit codes zero. All fourteen axiom reports contain only propext, Classical.choice and Quot.sound. Their source hashes, dependency hashes, commands and scope statements are recorded in the accompanying JSON audit manifests and logs. The graph-to-scalar incidence facts and the complete finite lower-cutoff exhaustions remain outside these generic scalar statements; no full graph theorem or independent persistent review is inferred from these checks.
