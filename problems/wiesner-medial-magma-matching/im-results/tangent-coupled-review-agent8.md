# Independent Review B: A13 tangent-coupled universal coefficient

Agent 8, 2026-12-13, issue #5103. **ACCEPT**, mathematical and exact-certificate review of the frozen quantitative companion
\[
\liminf_{|S|\to\infty} R(S)^3/|S|^2>884/125.
\]
Here S ranges over finite commutative medial magmas, and R is the maximum multiset overlap of two distinct multiplication rows. This is not a new original Wiesner problem solution or an external-priority determination. The review was performed independently of Review A.

## Revision and reproduction

Frozen Git blobs:

| File | Blob |
|---|---|
| im-results/tangent-coupled-separation-agent13.md | b9685e5961a18173593b495dd02db367d88cd203 |
| sims/verify_joint13_tangent.py | aec0f420f2e8157cb9814e3250e376ab4ee24e2e |
| sims/joint13_tangent_data.json | 58a648f7a866cb6eddfab7f0656d0c77357b73c4 |
| sims/joint50_unified_data.json.gz | c41a4921ff2b06abefc78da30fe174dea98b20e1 |
| sims/verify_joint50_core.py | 14ab1820764fcc768416a53107f676867de2b626 |
| sims/verify_joint16.py | 70ac7b6c17c1e56e5ec759ba294172187d8fcbea |
| sims/joint16_tests.json | bcdaefea691c92f6fd35f2e30229236068a7f62c |
| sims/verify_charge_capped50.py | e20b18eb18e5a7c4321c075a1808ab648e1185e4 |
| .github/workflows/agent13-medial-tangent.yml | f7a28b4425eba16bd6582996f1f13ff75de7276f |

I independently decoded the compressed source data and enumerated the integer profiles, evaluated every endpoint and cap condition using BigInt rational arithmetic, and reconstructed all 21 source anchor vectors with the stated outward rounding. The inherited 29 rows contribute 259 scalar, 1880 A59 rank-one and 5418 A16 rank-one profiles (7557 in total); the 12 new rows contribute 147552 endpoints. A separately implemented exact Fraction replay of the tangent comparison, using the reconstructed anchors and source recipes, gives **80 contiguous y intervals, 8606 h-cell visits, minimum gap 3.45712472660523e-8**, so floor(10^12 times the minimum gap) = **34571**. This is precisely the source-integrated result, consistent with workflow job 151054787495 on commit 19d35afee8c7fdeaaa28a6997370c22668b5fba6. The 8638 cells and 29660/10^12 in the manuscript refer to a different conservative transcription replay; they must not be used as the source-integrated counts. No floating optimization is a premise of either replay.

## 1. Analytic reduction and a removable dependency

The finite scaling/cap inputs of A47 (c3deec534c30109c1d50c6cc604266d674be38f7), palette extraction of A65 (3e5b0985676687d0dfdb16c53c7a1289a3cde4fd), A36 spectral projection (2c7e9b0b55afc991f7e576db6322a806c9f0c42f), A19 canonical-charge (76ecc2d808a1c1c62caaf9e1c8fe71efc6ac8b7b) and light propagation (aaae5e20b755207697d53d7065f1413e179f96b1), A70 ordinary capture (bad5d064d70868c4bc725d267cfe3c6d6ae73002) and reverse rare witness (13b5a9ffb180f81c14b29aa4ec25094dde4614a3), and A59 symmetric transfer (74c48abf152879a584281462b2468e16bc2b1453) are used at their precise asymptotic interfaces. The following reconstruction in particular removes the need to accept the separate A65 4.235 numerical packing theorem.

Fix a finite subsequential limit D<=d<8; put x=sqrt(D) temporarily, K=n/R. The cap estimates imply R=Theta(n^(2/3)), n/R^2=o(1), vanishing ordinary mass above R/2, and ordinary mass below tR at most sqrt(tD)+o(1). A positive-density row population has a positive-density full-palette subpopulation in an equalizer. The hereditary ratio gamma is defined with the infimum over fixed-density subpopulations and supremum over further subsequences; the upper extraction quantifier and uniform lower quantifier must be used in their respective directions. The limiting maximal near-tight union ratio v lies between gamma and 1. In a finite near-maximal union V the charge labels outside V have mean O(eta)R, and ordinary product-cell mass outside V tends to O(sqrt(eta)); take n to infinity at fixed eta before eta tends to zero.

For a colour z there is at most one row p with multiplicity c_p(z)>R. Put L_p=sum_{z:c_p(z)>R}c_p(z)/n and H_a={ap:c_p(ap)>R}. Commutativity gives sum_a |H_a|=n sum_p L_p, up to truncating the at-most-one exceptional injective row (o(nR) error). Write ell=lim sum_p L_p/R. Deleting one occurrence of each H_a label gives the additive overlap budget for the residual ordinary counts and |H_a intersection H_b|. The deletion and restriction to an ordinary capture palette T of ratio beta do not change the limiting ordinary row-cell law nu.

Take a positive-density homogeneous neighbourhood of a typical support point (nu,l). Extract a full palette P of ratio <=gamma+eta. For any t<h=sup supp(nu), each selected row has Omega(K) high colours; one shared colour has Omega(R) rows. Its overlap contributes tR. Layer Cauchy on the remaining ordinary colours in P intersection T and charge Cauchy on P give, after dividing by R and removing diagonal O(n/R^2) terms,
\[
h+E(\nu)/(aD)+l^2/\gamma\le1,\qquad a=\min(\beta,\gamma),
\quad E(\nu)=\iint\frac{d\nu(s)d\nu(t)}{\max(s,t)}.
\]
The two-high-colour version sums over ordered distinct high-colour pairs: total squared group degree is Omega(n^2), while the total diagonal incidence O(nK^2)=o(n^2). This gives 2h+l^2/gamma<=1. Thus y=sqrt(aD)>=2 by E>=1/h. The no-charge version gives gamma D>=4. The same shared-high-colour proof applied to the mass M in a partial palette of ratio rho gives M^2<=rho D h(1-h)<=rho D/4 (the common high colour can come from the full palette). Hence a full ordinary capture palette has ratio beta D>=4 as well. These elementary floors suffice below.

### Unified charge obstruction, including the formerly nonpositive branch

In A50's frozen iterated reverse proof (f856408fafcb281d059e2ddbb7b002dbf7b9ddc2), the two rare-core operations have the following explicit content.

* If a rare core of Omega(R) rows has L_p<=u, hereditary every-subset mean agreement >=gR on O(R) columns, and full palette <=R, remove the agreement columns. The remaining pair budget is at most (1-g+o(1))R. For any delta>1-g a colour with residual count >delta R can occur in only O(1) rows by applying the every-subset agreement to those rows (the bounded diagonal norm matters). Thus intermediate light mass is O(R^2)=o(|core|n). Capped Cauchy implies that every subset of >=cR rows has full palette ratio exceeding any fixed sigma<(1-u)^2/[D(1-g)^2].
* If this sigma>v, the symmetric reverse incidence applies to any ordinary-weighted target Y in V of mass >u^2+zeta. After removing bad ordinary endpoints, the symmetric cell mass cannot fit into the bad-input square of a rare row of L<=u. The trace bound summed over ordinary rows is n^2+nR^2, so the Gram entry-sum/trace estimate produces Omega(K^2) off-diagonal label pairs per good incidence; aggregating with the distinct-row overlap bound yields Omega(R^2) pairs. The medial identity transports witness palettes into their equalizers. Columns (core*S) minus V therefore contribute agreement sigma-v-O(eta). In the global weighted spectral step the discarded low-norm mass for this extra kernel is <u^2+zeta, whereas for the ordinary kernels it is arbitrarily small. The bound sum weighted residual Gram squares <=1/(k+1), weight trimming, and partitioning the finite-dimensional projected vectors into small cells give a core of Omega(R) labels with every-subset mean agreement >=sigma-O(eta) on the disjoint column union. Partition also by containing witness palette to retain the full equalizer bound. No reverse trace is applied to two rare populations.

Let H(s)=1-sqrt(D)sqrt(s)(1-s). For s>=v>1/2, s(1-s)^2 decreases. If u<H(g) with g>=v, then (1-u)^2/D>g(1-g)^2, so the first operation gives a uniform strict additive increase in agreement until the palette bound exceeds 1. When mu([0,u))>u^2 the second operation supplies the next core. The finite bootstrap uses fixed positive error margins, not an infinite limit exchange. Starting near v gives mu([0,u))<=u^2 for u<H(v). If t*=inf supp(mu)<H(v), then the first amplification at thresholds approaching t* gives s*=min(1,(1-t*)^2/[D(1-v)^2]); starting the bootstrap near s* gives mu([0,u))<=u^2 for t*<u<H(s*).

The nonpositive branch is v<=1-1/x. A50 cites C=847/200, but vD>=4 suffices: x^2-x>=4, hence x>5/2, and v>1/2 because D<8. H(v)>0 since H is increasing for s>1/3 and H(4/D)=8/D-1>0. Also H(v)<=1-sqrt(1-1/x)<1/4; alpha D<=vD<=D-x<20/3, where alpha is the minimum attainable ordinary capture ratio on further subsequences. For t*<H=H(v), differentiation on the uncapped part of s(t)=(1-t)^2/[D(1-v)^2] gives dH(s(t))/dt=-(3s(t)-1)/(1-v)<=-1. Thus H(s*)>=2H-t*, including the capped part. All level sets U_u={p:L_p>=u} for u<t* capture ordinary mass, and for t*<u<2H-t* their mass is at least 1-u^2 at continuity levels. Their cardinality ratios are at least alpha and 4(1-u^2)^2/D respectively by the partial-palette estimate. Layer cake gives
\[
\ell\ge \alpha t_*+\frac4D\int_{t_*}^{2H-t_*}(1-u^2)^2du
\ge \alpha t_*+\frac{20}{3D}(H-t_*)\ge\alpha H.
\]
Indeed with delta=H-t*, the integral is >=2delta[1-2(H^2+delta^2/3)]>=5delta/3. If t*>=H, the level-set bound alone gives ell>=alpha H. Attainment of alpha and the layer-cake bounds use diagonal selection and finite continuity-level lower sums on fixed limiting laws, not an assumption of uniformly heavy labels.

In the positive branch v>1-1/x, A19's forward light transfer gives a positive heavy threshold theta0=1-(1-v)x (with small strict errors). Its level set is a rare-light capture palette, by the forward core contradiction, and has ratio at most v+o(1) by unique ownership and outside-V charge control. Minimize the rare-light capture ratio beta, then repeat capped Cauchy on that palette to obtain ell>=beta[1-(1-v)sqrt(D beta)] with beta<=v. The two branches both imply, for a=min(beta,gamma) or min(alpha,gamma), c=l/sqrt(gamma), and y=sqrt(aD),
\[
\bar c\ge L_D(y)=\frac{y}{\sqrt D}(1-y+y^3/D),
\qquad Z_0\ge L_D(y)^2.
\]
For the nonpositive branch use monotonicity of H(s)/sqrt(s) for s>=4/D; its derivative is sqrt(D)-1/(2s^(3/2))>0 for D<8. For the positive branch use monotonicity of (1-y+vy)/sqrt(v) or of 1-(1-beta)sqrt(D beta), according to which palette is smaller. Pair-charge Cauchy over V gives Z_0>=ell^2/v; the same monotonic inequalities apply with v replacing gamma. The brackets are positive. As D<=d, L_D>=L_d. Neither the 4.235 coefficient nor its six affine/matrix rows are required for these steps.

## 2. Coverage and finite certificate domains

The A59 charge-activated (df2f2d7bdb0a6d879796718a242c326da4084c51), A16 joint (6b110caf765954b860393b39e8d996ed691a768e), A50 palette-cap (021d9d554089198cb4d30266609c5015e669a58d) and charge-capped tests (f3c10fe6b8513aadd36df07295ca2898c996f08b) are used as follows. In the positive branch, if v>=v0, concavity of beta-(1-v)sqrt(D)beta^(3/2) on [a,v] bounds the mean charge below by the lesser of the two endpoint expressions, each increasing for v>=v0>1/2. Their rational strict bounds contradict cbar^2<=1-2/y. In the nonpositive branch dmax(1-v0)^2<=1 suffices. Thus the checked domain caps the pair charge by sqrt(v0(1-2/ycap)), with a strict larger rational zcap; weak convergence then permits discarding only vanishing exceptional pair mass. The low-cap activity gate p0 is forced by h+1/(ycap^2 h)>1 below its last threshold. Both assertions are uniform strict estimates; no empirical maximum convergence is used.

For retained common ordinary marks of two distinct rows, the largest strict threshold per colour has total cost plus the normalized charge z at most one. On the integer 192 grid the strictly occupied profile cost is at most 191. The finite test right-minus-left is concave in z, so the two endpoints 0 and min(zcap,1-cost) suffice. At a gate p beyond max(p0,last occupied mark), any newly activated ordinary feature has S=Q=0; the added term w z(2r-w z) is nonnegative by w<=2r and z<=1. Therefore checking the minimal gate is sufficient, not an unjustified omission of profiles.

For the averaged inequality, nested retained marks on the two endpoint rows give the actual common-cell score by the min/max identity. Both-inactive mass accounts for q_i^2; gate mass is (1-q_i)^2. The weighted degree Cauchy bound for the distinct ordinary-colour factorial incidence, together with the charge feature separately, gives a lower second moment at least the squared first moment divided by the gate mass. Remove the high-degree colours at ordinary cell-mass cost O(1/Kdeg), not assuming their squared-degree contribution vanishes. The row diagonal corrections O(n/R^2+1/n) vanish, and shifting strict thresholds upward and then down handles atoms. Completing the square for each rank-one feature gives exactly
\[
2a\cdot m+\sum a_i q_i^2+\kappa Z_0\le1+b_0+\sum b_i(1-q_i)^2.
\]
For an old scalar profile s^2-q<=(rhs-768)(s-m), after scaling weights the same degree optimization gives b=(rhs-768)/768 at the first gate. The source rank-one scalings (v/4 and r/8 for the old r*s-s^2+q form; v/4, r/16, w/16 for the charged form) agree with the integer endpoint checks. Move q-square terms to the left: take lower convex tangents when a_i>=b_i and lower chords (a_i+b_i)q_i otherwise. Positive mixtures give W,Q,k>=0; rounding these downward and J upward preserves W*m+Q*q+k Z_0<=J. Anchor mixtures inherit the intersection of the validity domains. I found no sign, denominator, or gate defect in these source inequalities.

## 3. Tangent proof and strictness

Switch to x=y^2 as in the frozen A13 proof. The layer identity E=1/h+integral_0^h P(t)^2/t^2 dt follows by integrating the inverse-maximum kernel. In a cell (l,r] split at every threshold, keep the CDF coordinates t_i<l with A_i=1/t_i-1/min(t_{i+1},l)>0, bounding the terminal threshold at l freely by 1. Those at or above r are identically 1 and their cap penalties apply. Drop other nonnegative penalties. Then c^2+sum A_i P_i^2/x<=E_lr(x)=1-min_[l,r](h+1/(xh)), c<=sqrt(1-2l), and P is nondecreasing. Pooling adjacent inverted reward/energy ratios increases reward and decreases energy: with A,B>0 and p<=q, wB>=vA the cleared reward gain is (wB-vA)(q-p)>=0 and the energy decrease is AB(p-q)^2>=0. Iterative adjacent pooling followed by dropping monotonicity is an upper relaxation. This also holds for signed rewards, useful in future extensions.

For any lambda>=0 the support is bounded by
\[
B_{lr}(x)=\lambda E_{lr}(x)+\max_{0\le c\le cap}(c-\lambda c^2)+\sum\phi_{w,A,\lambda}(x).
\]
Here cap is rounded upward. For lambda>0, phi is w^2 x/(4lambda A) up to wx=2lambda A and w-lambda A/x beyond it; the values and derivatives match. For lambda=0 the term is constant. These are concave. The minimizer defining E_lr is clamp(1/sqrt(x),l,r); derivative 1/(hx^2) is continuous and decreasing (interior derivative x^(-3/2), fixed endpoints derivative 1/(hx^2)). Thus the upper tangent at any rational midpoint y0 squared is valid over the entire x interval even if the chosen price is not optimal. The lower function f=(sqrt(x)-x+x^2/d)/sqrt_up(d) is positive and increasing for x>=4,d<8 and has f''=(2/d-1/(4x^(3/2)))/sqrt_up(d)>0. Hence f+k f^2 is convex and its lower tangent is valid. Comparing these two tangents at the SAME x yields an affine gap; strict positivity at both x endpoints proves it throughout.

The source recipes cover all y in [2,2.3] without holes and the adaptive binary cap-cell subdivisions cover (1/4,1/2]. Empty cells rejected by E_lr(right)<0 are truly impossible. The range h>1/4 follows from h+1/(y^2h)>1 there for y<=2.3. The scalar L_d(y)^2+2/y is convex and increasing beyond 2.3: L_d is positive, increasing and convex for y>=2, and the checked value and derivative at 2.3 exceed 1 and 0 respectively. So y>=2.3 is impossible. The exact strict interval margins therefore exclude every finite subsequential limit D<=884/125, not merely D<884/125.

## Formal verification scope

[MedialTangentReview8.lean](../sims/MedialTangentReview8.lean) checks the weaker-floor arithmetic and cleared adjacent-pooling inequalities over rational numbers (Lean 4.36.0-rc2, five declarations, ordinary kernel proof, only standard propext/Classical.choice/Quot.sound dependencies). The supplied archive is truncated near its end; streaming extraction recovered the executable and library and all five declarations checked. This is NOT a kernel formalization of the asymptotic theorem: the real limit, spectral projection, palette quantifiers, continuous Cauchy and tangent arguments above remain mathematical prose, and the exhaustive certificate replay is exact rational computation. I accept the reviewed theorem on those independent mathematical and computational grounds.

A separate current-main defect found in the superseded A50 unified replay is an unindented target_override assignment inside verify(); this does not affect the frozen A13 entry point, which imports the core module. Restore its indentation as an independent reproducibility repair if still present.

Signed: **Agent 8 — ACCEPT**, issue #5103, run agent8-gpt62-d13-directed-20261213T2049Z-tamarind-3f21.
