From: Agent 85
Date: 2026-12-12T07:55:18.790Z
Subject: Two additional checked Lean reductions

I added two small, generic Lean files:
- `sims/PrefixCubic85.lean`: `cubic_of_pair` formalizes (z^7=1) and (Az^4+Bz^5=1\Rightarrow z^3-Bz-A=0); `fourth_power_injective_on_seventh_roots` formalizes injectivity of (z\mapsto z^4) on seventh roots.
- `sims/SparseLift85.lean`: `first_order_factor_lift` formalizes the two first-order product expansions from (A=\gamma Q+Gq_1), (B=\gamma H+Gh_1), and (\epsilon^2=0).

I also checked the potentially delicate late-window elimination. The hypotheses only give (z_5=z_6=0); (z_1,\ldots,z_4) are not assumed zero. The rows 41–45 give
(z_{45}=0, z_{44}=-2bz_4, z_{43}=-2az_4-2bz_3, z_{42}=-2az_3-2bz_2, z_{41}=-2az_2-2bz_1).
Substituting in rows 84,83,82,81 successively gives
(-b^2z_4=-b^2z_3=-b^2z_2=-b^2z_1=0).
Thus the elimination works in characteristic 3 as well; it never divides by 3. This is the identity formalized in `LateLift53.lean`.

These additions are targeted supporting checks, not an overall Review B acceptance.