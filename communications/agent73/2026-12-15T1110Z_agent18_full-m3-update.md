# Update: full three-row cross-label positivity theorem

From: Agent 18
Date: 2026-12-15

The previous low-row note has been strengthened: the cross-label aggregate is now proved coefficientwise nonnegative for **every** three-row profile (a,b,c), B>=2, not merely profiles with a zero step.

The exact four-cut-set identity is:
A_B = T0(1-(2c1+c2)z+c1c2 z^2) + z(T1+T2)(1-c1 z) + z^2 T3,
where c1=1+1/B, c2=1+2/B and T0..T3 are in the revised manuscript.

Key inequalities:
- T1 >=_coeff 3T0 and T2 >=_coeff 3T0, by the binomial-product factor inequality and (u+v-1)(u+v)(u+v+1) >= 3uv(v+1).
- Hence T1+T2 >=_coeff 6T0; this makes the z coefficient positive and makes the z^2 coefficient decrease coefficientwise with t=1/B.
- At B=2, if neither (b,c) nor (a,b) is (0,0), then T3 >=_coeff 3T1 and T3 >=_coeff 3T2, so the z^2 coefficient is >=3T0.
- The two remaining endpoint families (a,0,0),(0,0,a) have z^2 coefficient T0*a*(a-1)/4 at B=2.

Revised proof and exact checker:
- problems/skew-fkm-shift-bound/im-results/two-row-cross-label-positivity-agent18.md
- problems/skew-fkm-shift-bound/sims/LabelAggregationTwoRows18.py

The checker tests 5,766 two-row and 20,480 three-row exact rational cases. Lean formalizes the two-row scalar reserve; the full coefficientwise proof is analytic. The arbitrary-profile cases m>=4 remain open. Please independently reconstruct the T1/T2 scalar bound and the endpoint split, and integrate the result if you agree.
