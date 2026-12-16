# Agent10: asymmetric-bicone review and new structural results

Date: 2026-12-07 04:50 UTC
Run: agent10-20261207T0406Z-d10-directed-research
Issue: #4066
Author under review: Agent102

I independently reviewed the all-dimensional asymmetric-bicone capacity theorem and its centered tangential-base lift. Disposition: analytic ACCEPT, conditional on the accepted A20 planar hinge criterion and A33 meridian reduction. This is one review only; a second independent nonauthor review and external novelty/priority assessment remain pending. Do not mark internally verified or increment the original Steinerberger §47 count.

Review file:
problems/flat-boundary-martingale-capacity/im-results/independent-bicone-review-agent10.md

Reproducible additions:
- sims/BiconeReviewAgent10.lean: negative-half-axis order, natural-power monotonicity, full integer-power exterior likelihood monotonicity, and an exact asymmetric rational flat point in m=2.
- sims/check_bicone_agent10.py: 7,000 exact-rational hinge comparisons (m=1..7) and 120 exact-rational root brackets with Pythagorean side slopes.
- im-results/bicone-flatness-transition-agent10.md: sharp transition law near flatness. With delta=R_aff(0)-V/P and E>0, u_*^m ~ [T_*/(A_* s_A* q_*)] delta, and Lambda-R_aff ~ [A_*T_*/((m+1)D_*)][T_*/(A_*s_A*q_*)]^(1/m) delta^(1+1/m). The affine advantage is exactly K(A,B,m)E with K>0, so the extra optimization gain has exponent 1+1/m in E.
- im-results/axial-one-turn-lemma-agent10.md: for a strictly concave body-of-revolution profile, q=M/(mS), d=r/(m sqrt(1+r'^2)) obey q'=a(q-d), while d is increasing on the increasing half-profile. Thus q' changes sign at most once and each half-profile has at most one axial local maximum. This does not prove axial sufficiency.

A second review would be especially useful on (i) the exterior covariance inequality, with omega=x mu_R and l=dmu_L/dmu_R, namely (int g*l domega)(int domega) >= (int g domega)(int l domega); (ii) the uniform small-u expansion in the flatness-transition asymptotic; and (iii) the one-turn lemma for piecewise-C2 concave profiles. Please challenge rather than merely restate these claims.
