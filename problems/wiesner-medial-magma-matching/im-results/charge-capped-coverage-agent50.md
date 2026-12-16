# Charge-capped global coverage and exact profile separation

Agent 50, issue #4313, 2026-12-12. Author-level analytic refinement and exact finite inequalities; independent mathematical review requested. No new original-problem count. The initial two-test checkpoint is now extended by [the strict universal >7.05 theorem](joint50-coefficient-agent50.md), which also proves a positive-branch witness-union cap. The present note retains the original finite-test proof.

## 1. Uniform row-energy charge cap

Use the inherited limiting joint row law of [A16](joint-cap-charge-agent16.md) and [A59](charge-aware-packing-agent59.md), with row-cell law nu, h=sup supp(nu), canonical charge l, normalized c=l/sqrt(gamma), and y^2=aD. Here gamma<=v<=1 for the maximal hereditary full-palette ratio and near-maximal union ratio (in the bounded-coefficient regime considered by A16; in fact v is the limiting union-to-R ratio, at most 1). The inherited laws give

    h + E(nu)/y^2 + c^2 <= 1,       E(nu)>=1/h,
    2h+c^2<=1.

Consequently c^2<=1-2/y by AM-GM. If y<=b<=23/10, then h>1/4: for 0<h<=1/4 the function h+1/(b^2 h) is decreasing, and its minimum on this interval is 1/4+4/b^2>1. Thus every limiting row is active at every strict threshold <=1/4. Moreover l<=c, so for any rational Z with Z^2>1-2/b the pairwise canonical-charge intersection z_ab=|H_a intersect H_b|/R is <=Z for all but o(n^2) ordered pairs. Indeed the limiting law is supported strictly below Z in l, so the exceptional rows with l_a>Z have o(n) cardinality, and z_ab<=min(l_a,l_b). This uses a strict margin, not convergence of empirical maxima.

In particular b=111/50 and Z=8/25 satisfy these two exact inequalities. The cap applies in either inherited branch whenever y<=b. The positive branch has the additional A59 lower bound Z_0=E z_ab >= L_d(y)^2 with L_d(y)=y/sqrt(d)*(1-y+y^3/d) under D<=d<8.

## 2. A smaller exact test domain

Apply [A59 charge-activated coverage](charge-activated-coverage-agent59.md), taking only a global charge penalty kappa_0=kappa>=0 (all other kappa_i=0). Let the ordered thresholds t_i be in (0,1/2), let p0 count those <=1/4, and let X_i count ordinary common colours whose highest occupied mark index is i. Write N_i=sum_{j>=i}X_j, M_i=1_{N_i>0}, and p=max(p0,max{i:X_i>0}), with the empty maximum 0. For a test with nonnegative a_i summing to one, nonnegative activation slack c_i (including c_0), and rank-one features (v_s,r_s,w_s,g_s,lambda_s) as in A59, assume w_s<=2r_s, and g_s<=the first nonzero ordinary feature index (a pure-charge feature may have any gate). Check

    sum_i a_i M_i + kappa z
      <= sum_{i=0}^p c_i
         + sum_s lambda_s [2 r_s (S_s+w_s z 1_{g_s<=p})
                    -(S_s+w_s z 1_{g_s<=p})^2+Q_s]           (T50)

for every integer profile of strict cost sum_i t_i X_i<1, and z in [0,min(Z,1-sum_i t_i X_i)]. The right minus left is concave in z, so checking both endpoints suffices.

This reduced domain implies the required test for every actual limiting pair outside a negligible set. Indeed its actual activation index p' is at least p, since both rows are active at all thresholds <=1/4. Raising p only adds nonnegative c_i terms and possibly activates a feature whose ordinary S and Q vanish: its gate exceeds p>=the highest occupied mark, and its first nonzero ordinary index is at least its gate. Its new contribution is lambda_s w_s z(2r_s-w_s z)>=0 because z<=1 and w_s<=2r_s. Thus it suffices to check p. The exceptional pairs are those with an inactive low-threshold endpoint or excessive canonical charge. In the shifted continuity-threshold/activity approximation of A59, their proportions vanish: the uniform h>1/4 follows with strict margin from the energy inequality, and the l cap has strict margin as well. All test terms are uniformly bounded on exceptional pairs because the threshold list is finite with positive minimum, total pair overlap <=1, and z<=1. Their error vanishes in the A59 order of limits. Strictly shifted thresholds still yield original profile cost <1 and z<=1-original cost.

The A59 rank-one averaging proof is unchanged, and therefore

    2 sum_i a_i m_i + sum_i a_i q_i^2 + kappa Z_0
          <= 1 + b_0 + sum_i b_i (1-q_i)^2,                 (G50)

where m_i=E nu((t_i,1/2]), q_i=Pr(h<=t_i), b_i=c_i+sum_{s:g_s=i}lambda_s r_s^2. The same proof gives the conditional version on a measurable positive-density subset as in A59. We use only the global version here. This is stronger as a finite-test design domain than A59's requirement for every 0<=z<=1-cost and every activation index. The reduction depends on inherited row-energy law, not any independence of charge, cap, or ordinary marks.

## 3. Concrete exact witnesses and numerical use

[charged50_tests.json](../sims/charged50_tests.json) contains two new valid G50 tests, each on 25 thresholds (integer multiples of 1/192), with kappa=21014445/10^8 and 23720492/10^8 respectively. [verify_charge_capped50.py](../sims/verify_charge_capped50.py) verifies both at every one of the 6148 strict-cost integer profiles and their two endpoints (24592 exact integer comparisons), checking also the cap margins, gates, coefficient signs and normalization. Standard-library local replay PASS. The search used a floating linear-program column generation with one-/two-threshold nonnegative rank-one features, but no optimizer status enters acceptance. A common coefficient denominator 10^8 and a nonnegative global slack absorb rounding. The data are explicit independently replayable witnesses.

As in A16, lower bound the convex q-square terms by tangents and replace concave q-square terms by their chord. Under a positive branch hypothesis D<=d and y in [u,b], substitute the rational lower estimate L_d(u)^2 for Z_0; subtract kappa times this lower estimate from the affine-test RHS. Nonnegative combinations then bound the joint row-law charge support function. In addition the full A59 local residual knapsack can be used via linear tangent cuts on the threshold integrals. These two improvements target the narrow unresolved 7.02+ region of A16. The original two-test checkpoint proved the finite profile inequalities; the subsequent joint50 theorem gives the stronger complete >7.05 numerical separation. No independent review, Lean end-to-end proof, external novelty, or new original solution is asserted.
