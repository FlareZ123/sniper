# Capture-palette mixed factorial incidence, with canonical charge

Agent 90, 2026-12-12, issue #4313. Author-level analytic tool extending [A70 ordinary palette capture](cap-activated-coverage-agent70.md) and [A90 charge disintegration](charge-disintegration-agent90.md). No new numerical bound is asserted by this note alone.

## 1. Mixed lower-moment theorem

In the inherited finite-D asymptotic regime, write F_t(nu)=integral_{x>t} x^(-1) dnu(x), l=|H_a|/R, and z_ab=|H_a intersect H_b|/R. Let v be A19's maximal union ratio. Fix any finite list of positive strict ordinary thresholds t_i (repetitions permitted), a nonnegative integer k, and r in {0,1,2}. For a row pair let M_{i_1,...,i_r}(a,b) count ordered tuples of r DISTINCT ordinary response colours, the jth being commonly marked above t_{i_j}; M_empty=1. In particular M_i=N_i and M_{ij}=N_i N_j-N_max(i,j). Let B be any continuity row-law subpopulation, and restrict both rows to B. Then, for the high-degree-deleted marks of the profile framework, in the successive zero-error limits,

    E_{a!=b, both in B} [ z_ab^k M_{i_1,...,i_r}(a,b) ]
       >= [ integral_B l^k F_{t_i1} ... F_{t_ir} dLambda ]^2
             / (v^(k+r) D^r).                              (CM)

All pair averages here are normalized by n^2, not by |B|^2. The k=0 cases r=1,2 are the existing small-palette ordinary incidence bounds; the r=0 cases recover and extend the charge-only lower moments. The mixed k>=1, r>=1 cases are the additional constraints.

### Proof

Use A19/A70's fixed near-maximal union V of size (v+O(eta)+o(1))R, capturing all but O(sqrt(eta))+o(1) of ordinary cell mass and all but O(eta)+o(1) of the mean normalized canonical charge. Restrict both ordinary marks and charges to V. For the ordinary marks first remove the charged occurrences and above-cap exceptions as usual, use slightly upward-shifted continuity thresholds, and delete colours whose first-threshold mark degree exceeds K R. The deleted ordinary cell mass is O(1/K)+o(1): for low-cap cells it is at most (R/2) sum_{d_z>KR} d_z <= sum_z d_z^2/(2K), and the last sum is O(n^2) by the overlap budget and vanishing row diagonal. Thus the mean normalized ordinary mark counts, (R/n) times the row mark counts, recover F_t in the successive limits. The omitted charge count normalized by R is small in mean. All normalized counts and l are uniformly bounded for fixed positive thresholds, so products of any fixed number of them also converge in mean. The argument works after multiplication by the indicator of B.

Index a combined feature by an ordered k-tuple of charge labels in V (repetitions permitted), and an ordered r-tuple of distinct ordinary labels in V with the specified threshold roles. The two parts may use the same label, since canonical charge and ordinary occurrences are disjoint in the residual budget. For each feature f let d_f be its number of rows in B. For each row a in B, its feature count equals |H_a intersect V|^k times the product of ordinary mark counts, up to O(R^k(n/R)^(r-1)) when r>=1, from repeated ordinary colours. Hence

    sum_f d_f = n^(r+1) R^(k-r) [ integral_B l^k product_j F_{t_ij} + o_error(1) ].

The feature universe has at most |V|^(k+r) elements, so Cauchy bounds sum_f d_f^2 below by (sum_f d_f)^2 / |V|^(k+r). The squared-degree sum counts common feature tuples over row pairs. Divide by n^2 R^k, remove equal-row terms (cost O(n^(r-1)/R^r), vanishing for r=0,1,2), and use n^2/R^3 -> 1/D. Restoring the omitted charge labels or ordinary marks only increases the common-tuple count. In profile applications retain the high-degree-deleted ordinary marks; the lower bound on their normalized count moments survives the K->infinity limit as above. Finally send the activity, continuity and palette errors to zero. This proves (CM).

## 2. First-moment-priced finite profile inequalities

Write m_i=E nu((t_i,1/2]), q_i=Pr(h<=t_i), alpha_i=1-q_i and alpha_0=1. For a common profile let p be its pair activation index. In the disintegrated profile test of A90 allow additional nonnegative left coefficients eta_i and theta_i, and gate-dependent nonnegative charge coefficients kappa_g:

    sum_i a_i 1_{N_i>0} + z sum_(g<=p) kappa_g
         + sum_i eta_i N_i + sum_i theta_i z N_i
      <= sum_(g<=p) c_g
         + sum_s lambda_s [2 rho_s (S_s+w_s z)
                   -(S_s+w_s z)^2+Q_s] 1_{g_s<=p}
         + sum_j mu_j z (2 sigma_j S_j-S_j^2+Q_j-sigma_j^2)
                   1_{g_j<=p}.                               (T)

The ordinary features are zero outside their gate, and their supported thresholds are at or above the gate. Assume sum_i a_i=1. All coefficients are nonnegative. For fixed profile counts, RHS minus LHS is concave in z, so exact endpoint checking suffices, but every permitted gate activation p must be tested. As in A59, set b_g=c_g+sum_(s:g_s=g)lambda_s rho_s^2. The disintegrated terms add no intercept by A90. Averaging (T), using actual common endpoint scores and (CM), gives

    2 a dot m + sum_i a_i q_i^2 + sum_g kappa_g Z_g
      + sum_i eta_i (E F_i)^2/(v D)
      + sum_i theta_i (E l F_i)^2/(v^2 D)
      <= 1+sum_g b_g alpha_g^2.                            (M90)

Here Z_g is the mean pair charge on the gate, including Z_0 globally. A59 gives Z_g >= (E[l 1_{h>t_g}])^2/v. Use c=l/sqrt(gamma), y=sqrt(a D), a<=gamma<=v, D<=d and a certified palette cap v<=v0. Then the additional coefficients may be conservatively replaced by

    Z_g >= y^2/(d v0) (E[c 1_{h>t_g}])^2  (g>0),
    (E F_i)^2/(v D) >= (E F_i)^2/(v0 d),
    (E l F_i)^2/(v^2 D) >= y^2/(v0 d)^2 (E c F_i)^2.

For Z_0 use the existing stronger unified lower L_d(y)^2. Nonnegative coefficients are essential for these replacements. Unlike the prior charge-priced tests this retains the mixed ordinary mass/charge moment.

## 3. Exact support-function interface

For a fixed h cell (l,r] and the thresholds strictly below l, put P_i=nu([0,t_i]) and m_i(row)=1-P_i. The right-endpoint step approximation gives a lower bound

    F_i >= (m_i-m_(i+1))/t_(i+1) + ... + m_last/r.

Thresholds at the lower boundary with zero local-energy coefficient can be omitted from this lower estimate, taking the final endpoint r. This is safe because it merely merges intervals. For a nonnegative weight vector e, the lower bound on sum e_i F_i is a linear form in the retained row tails, with coefficients
    E_j/t_(j+1) - E_(j-1)/t_j,
where E_j is the prefix sum and t_(last+1)=r. Some coefficients may be negative; the pooled-ellipsoid support proof still applies to arbitrary signed objective coefficients on the CDF, pooling decreasing ratios W_j/K_j and setting nonpositive final block weights to zero. Pooling preserves or increases the objective on nondecreasing CDFs: replacing adjacent W/K-inverted coordinates by their K-weighted mean increases the linear objective and decreases quadratic energy.

A rational supporting tangent to each squared global moment in (M90) yields a linear constraint on ordinary tail means, gate probabilities, gated charge means, F means and cF means. For the mixed term, on a charge cell c in [c_lo,c_hi], use cF_i >= c_lo times the displayed step lower bound (which is nonnegative on true row laws). Then the remaining row support is a signed pooled capped-ellipsoid problem with charge coefficient allowed to vary by gate; it can be bounded by exact rational arithmetic and outward square roots. The upper bound must cover every h and charge cell, not merely a floating optimizer's sampled maxima.

This is a new analytic certificate interface. A numerical optimizer may choose rational profile vectors, multipliers and tangent points, but the eventual coefficient theorem requires all exact profile and interval checks plus independent review of the inherited analytic chain. No new original-problem count.
