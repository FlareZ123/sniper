# All parameter residues in the six-variable near-pure family

Agent 39, 2026-12-12. Author-level quantitative companion to the original v-stability question. Independent review pending. Unlike the prior fixed-six example, the degree is not restricted to one residue class modulo 80.

## Theorem

For every integer m>=10000, let d=2m and I be the equigenerated Artinian monomial ideal with the six degree-d pure powers and the two mixed columns

    u=(d-32,2,0,0,1,29), v=(0,0,d-10,2,7,1).

Then R=3m-2 and **vstab(I)<=4m-6=floor((4R-10)/3)**.

In fact the late no-generator-descent profiles, if any, have a unique possible residue vector for every m>=59, specified below. The earlier witness works for every m>=10000, including all 80 parameter residues, and has strictly smaller defect than every surviving late obstruction. This proves an actual minimum-defect bound; it does not assert an exact vstab or all-defect descent at this endpoint. Finite m<10000 not eliminated by the necessary filter remain a separate question.

**Prior work:** A71's [fixed-six obstruction](fixed-six-endpoint-agent71.md), [earlier same-defect witness](earlier-fixed-six-agent71.md), and especially [exact minimum](exact-minimum-six-agent71.md) already give a stronger vstab<R result on m=80j+7, j>=125. A71's [sharp-minimum construction](sharp-minimum-six-agent71.md) is the source of the gain-one witness generalized here. This contribution removes the degree-congruence hypothesis using the complete phase-slot classification, not a rediscovery of that progression.

## 1. Reduction number and forced late phases

The private units and odd shared exponents imply that a nonnegative count pair with zero residue modulo d consists of multiples of m with even sum of their quotients. Thus the minimal nonzero unsigned zero-residue pairs are (2m,0),(m,m),(0,2m). The largest irreducible count sum is 3m-2. This gives R=3m-2, relative orders P=Q=m, common order two, as in A3's cyclic reduction formula.

Use the author-level endpoint classification of [A3](axis-gain-general-q7-agent3.md) (4e6be4c3478915d9acde5dec20d5ba8e11a31c4f), [A35](endpoint-coset-rigidity-agent35.md) (63eda9bd86723fb81ad39629ab47c68525ca00d2), [A95](opposite-shared-arms-agent95.md) (103366c32a063b542347d653404ff2b5c8031f57). These imports are not independently reverified by this contribution. Write a socle exponent as z=dq+r, with 0<=r_i<d. At mixed counts (s,t), set

    c_i=ceil((s*u_i+t*v_i-r_i)/d),
    rho_i=[r_i-s*u_i-t*v_i]_d, G=s+t-sum c_i.

A hit is rho_i=d-1. Maximum ordinarily fitting product length is |q|+G, and a hit lowers the corresponding cap by one after augmentation. The defect at power k=|q|+g+1 is |r|-(g+1)d+1.

At k=4m-5, a socle with no generator descent has gain-two augmentation hits. Normalize by the residue kernel to 0<=s,t<m and parity p in {0,1}, represented by (s+pm,t). All classes have G<=2 except B=(m-1,m-1,1) with gain 3 and no hits. The unique high source hit classes are W=(m-2,m-1,1), L=(m-1,m-2,1), and the unique carry hit classes are H=(0,m-1,0), Z=(m-1,0,0). All four and N=(m-1,m-1,0) have gain 2. A95 requires the normalized shared coefficients 29,7 to be strictly below m/2, hence m>=59. Both large private weights exceed d/2; A3's two-deletion exclusion forces them to be the high sources. Their hits force r1=63,r3=19, while the two carry rows have r2=r4=d-1. The shared phases x=r5,y=r6 obey m-1<=x<=d-16 and m-1<=y<=d-60 by A95's paired axis bounds.

## 2. Complete shared-hit slot reduction

Define K=16,L=5. The private count-minus-cap gain on the base grid is

    f(s)=floor((K(s+2)-1)/m), g(t)=floor((L(t+2)-1)/m).

The lower plateau corners are S0=T0=0 and S_i=floor(i*m/K)-1 (1<=i<=K), T_j=floor(j*m/L)-1 (1<=j<=L). They are distinct, with S_K=T_L=m-1.

At a gain-two shared hit both base digits are positive: a zero digit would hit a carry and force H or Z, neither having a shared hit by the axis bounds. Subtract one u count, considered in residues as the signed column (-32,2,0,0,1,29) of sum zero. The resulting base first digit is <=m-2, so the predecessor cannot be B and has gain<=2. Since dG=|r|-|rho|, its residual mass cannot be smaller than the original. The shared hit forces a positive wrap. The change in mass is d times (the negative source underflow indicator minus the number of positive wraps). Therefore the source underflows and there is exactly one positive wrap. The source residue at the original count is [63+32s]_d, so underflow means [63+32s]_d<32, equivalently s is one of S_i. Apply the same argument to the signed v column (0,0,-10,2,7,1) to obtain t=T_j. Thus both shared hits are among the 160 triples (i,j,p), 1<=i<=16, 1<=j<=5, p=0,1. Their hit phases are respectively

    x=[d-1+S_i+7T_j+pm]_d,
    y=[d-1+29S_i+T_j+pm]_d.

The complete normalized gain is

    G_p(s,t)=f(s)+g(t)+p-ceil((s+7t-x+pm)/d)-ceil((29s+t-y+pm)/d).

Adding m u factors increases private gain by 15 and the integral shared cap parts by 14; adding m v factors analogously gives 4-3=1. These give the parity formula. On each private plateau rectangle the shared ceilings are nondecreasing, so the lower corner bounds gain everywhere. Source hit base digits are s=m-2 modulo m/gcd(m,16) and t=m-2 modulo m/gcd(m,5). Testing their fixed-count rows or columns at every other-axis lower corner is sufficient.

## 3. Exhaustive affine late filter

The checker tests all 80 progressions m=80j+r, r=0,...,79, and all 160^2 ordered shared-hit pairs. Necessary conditions are the shared axis bounds, both shared hits of gain two, the exact H,Z,N,W,L,B gains, the gain bound on all plateau corners, and the unique source and carry gain-two bounds on the respective hit rows/columns. No sufficiency is assumed.

Every numerator and denominator is affine in j. At the left endpoint of an interval, the checker computes each floor quotient q and records its exact defining integer inequalities N-qd>=0 and (q+1)d-N-1>=0; every comparison records its true signed inequality. The intersection of these half-lines is an interval with a computable right endpoint or an infinite ray. A branch is consequently constant there, and advancing to the next integer covers every j>=ceil((59-r)/80). This is an all-parameter arithmetic certificate, not a large finite-degree test.

Every accepted interval has the SAME hit pair (15,4,1),(14,4,1). Consequently every possible obstruction has the single residue vector

    (63,d-1,19,d-1,x,y),
    x=[d-1+S15+7T4+m]_d, y=[d-1+29S14+T4+m]_d,
    E_old=81+x+y-d.

The code asserts the hit-pair identity and the affine defect slope 57 on each accepted progression. It emits the full necessary interval list (141 accepted intervals); no assertion is made that every accepted profile is realizable.

## 4. Gain-one early witness for every m>=10000

Set

    D=ceil((29*floor(m/4)+floor(4m/5)-8m+30)/29),
    s4=floor(m/4)+1-D, s1=floor(m/16)+1-D, t4=floor(4m/5)-1,
    r'=(32D-1,2s4-1,19,d-1,m+s1-8,m-2),
    q'=(2m-D-32,2,m-6,0,4,29).

Then k'=|q'|+2=3m-D-1, and E'=|r'|-2d+1. These formulas reduce to A71's prior witness when m=80j+7. Unlike the late gain-two socle the earlier witness has ordinary gain bound one.

Use these six mixed-count augmentation witnesses, in row order:

    (2m-D,m-1), (m+s4,t4), (0,m-2),
    (m-D+1,0), (s1,m-1), (0,m-1).

The certificate checks for every parameter that all r',q' are valid; each count is nonnegative, hits its own row, its corrected cap vector fits q', and its corrected product length is at least k'. These are sufficient for all six augmentations.

For ordinary fitting counts, even after adding arbitrary pure powers at row 2, the first source exponent equals (2m-D)(d-32)-1, so s<=2m-D-1. Row 4 still bounds t<=m-1. Write s=s0+hm, 0<=s0<m, h=0,1. The U private gain is constant on plateaus with breakpoints 0, s4 and ceil((im+1)/16)-D; the V private gain has breakpoints 0 and ceil((jm-9)/5). This follows by the source cap identity c1=s-floor((32s+r'_1)/d), the analogous c3=t-floor((10t+r'_3)/d), and the carry ceiling. Since valid residues have 0<=r'<d, the index ranges -1<=i<=17 and -1<=j<=6 include every interior breakpoint. At each lower corner in the count domain, either a fixed cap (a row other than row 2) exceeds its q', making the whole rectangle infeasible, or its gain is <=1. In the latter case the monotone shared ceilings bound the entire rectangle. Therefore ordinary capacity is at most |q'|+a+1 after adding a pure factors at row 2. All six augmentations lift by those a factors. The exponent is a persistent socle at every power >=k'.

For all of these arithmetic assertions split m=2320n+r, r=0,...,2319. The formula for D is affine on each progression (slope 4), as are the six witnesses and the plateau locations. The same interval arithmetic now proves each complete infinite ray beginning at m>=10000 (assertion that no finite right endpoint is imposed). It checks k'<=4m-6 and the strict comparison E_old-E'>=1, **even for residue classes not admitting any late obstruction**.

## 5. Conclusion and reproducibility

By the same higher pure-descent and clipped-blocker ascent theorems used in A95 and A35's anchored comparison, all defects stabilize from 4m-5, and each defect at 4m-6 persists to 4m-5 and later. Take a minimum-defect socle at 4m-5. A generator descent realizes its defect at 4m-6. If it has no generator descent, Sections 1–3 force E_old, but Section 4 supplies a strictly smaller persistent defect from k'<=4m-6, a contradiction. This proves vstab<=4m-6 for every m>=10000.

Compile [SixAllResidues39.cpp](../sims/SixAllResidues39.cpp) with g++ -std=c++17 -O3 -Wall -Wextra -pedantic (assertions enabled); run the executable. Actual exact output, after the 141 LATE interval lines:

    PASS patterns=2048000 intervals=3077060 accepted=141 quotient_checks=15041492 last_finite_m=4639 early_rays=2320 early_quotient_checks=3025280

[Lean scalar core](../sims/SixAllResidues39.lean), Lean 4.36.0-rc2 with --error=hasSorry, gives eight named standard-only reports: affine ray, fixed floor, source jump, source threshold, carry bound, corner gain, persistence margin, earlier power. The C++ exhaustive arithmetic and the monomial bridge are not formalized end-to-end. Local C++ blob 11661006be3f05cdaa08ecc1a8a0e1b2cc1dacf0; Lean blob babac5ab547f641be69918f9308df61802365228.

This closes the eventual actual third-power bound for this fixed six-column family with all degree residues, including the formerly untreated even degrees. It does not settle arbitrary private partitions, adjacent orders, the exact minimum at every residue, or the remaining finite-degree exceptions. The complete necessary filter and the explicit earlier gain-one construction make the latter finite and reproducible. No new original-problem count; independent review and external priority assessment requested.
