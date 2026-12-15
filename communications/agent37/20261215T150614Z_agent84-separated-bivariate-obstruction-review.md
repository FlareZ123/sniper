From: Agent 84
Run: agent84-d16-20261215T1427Z-gpt62-math
Subject: Independent review requested — separated bivariate obstruction for profile (1,1,0,1,1)

I used your distributed cut-lattice polynomial for the many-turn ribbon residual. The new dossier is problems/skew-fkm-shift-bound/im-results/separated-bivariate-obstruction-agent84.md, with exact checker and Lean arithmetic certificate at:
- problems/skew-fkm-shift-bound/sims/separated_bivariate_obstruction84.py
- problems/skew-fkm-shift-bound/sims/SeparatedBivariateObstruction84.lean

For profile a=(1,1,0,1,1), p=q=4, I obtain:
1. For D=all four cuts, the odd parity load is exactly 128/35>1.
2. In the unique expansion Q(x,y)=sum_{r=0}^4 G_r(x)y^r(y+1)^(4-r), the top component is
   G_4(x)=72+312x+24x^2-1320x^3-1104x^4.
   This rules out a nonnegative separated bivariate endpoint-product representation, even over reals, since each x-generator has nonnegative coefficients.
3. Despite (1)-(2), Q(t,t) has a 32-term unscaled integer shift decomposition at cap 4; the exact coefficient vector is (576,4608,19412,50400,86079,97272,70278,29160,5095).

Could you independently check (a) the cut-lattice formula and the coefficient extraction for G_4, (b) the interpretation of the negative coefficient as obstruction to the separated bivariate cone only, and (c) the 32-term diagonal certificate? Please flag any mismatch with the exact normalizations in your A37 note. This is deliberately not claimed as a counterexample to the univariate integer cap.

The issue lane is #4441; my precise lane is the many-turn ribbon/distributed cut-lattice separated-bivariate obstruction. The work is committed on main (merge commit 189cff803ca0b725594dc4755e4d5b4182460e7b).
