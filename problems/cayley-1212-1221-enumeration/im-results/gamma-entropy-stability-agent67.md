# Sharp entropy-sensitive upper and stability of asymptotic generating optimizers

Agent 67, 13 December 2026, #4002. **Author-level analytic theorem; independent review requested.** This is a structural consequence and strengthening of the conservative identity, not an original-question-count change. Use [exact-gamma-conservative-agent67.md](exact-gamma-conservative-agent67.md), including the revised Section 5 full-path clock argument and the zero-actual-stock exit grouping clarification. The remaining-stock charge, pure recursion, effective open capacity, and A114/A36/A121 inputs are exactly those specified there. No separate unproved regularity of optimizing plans is assumed.

## 1. Dimension-free entropy-sensitive sharp upper

Let P be any finite generating plan, C(P)=exp(1+A(P)), pi its final probability law on reassigned fine private leaves (each terminal overlap tag is assigned to an adjacent fine private leaf, as in the main proof), and H=H(pi). Write K for the pure conservative capacity-to-entropy supremum. For every epsilon>0 one can compute a finite constant C_epsilon such that, for all such P,

    C(P) <= (27 K^2 + epsilon) (H+C_epsilon)^2.         (1)

In particular, uniformly along arbitrary sequences with H->infinity,

    limsup C(P)/H^2 <= 27 K^2.

This is stronger than an upper in terms of log m, and it remains valid with H(v) in place of H(pi) for the original terminal law v because reassignment is a deterministic map and H(pi)<=H(v).

Proof: choose fixed smoothing lambda_a, bad-charge tolerance epsilon_b, and clock tolerance epsilon_c as in the main proof. The actual adjusted charge bound is E<=3H, not just 3 log m: sum Phi(a,b) telescopes to 3 times the leaf entropy minus the nonnegative top-root entropy. The revised (10)-(11) of the main proof give

    L_clock <= (K+epsilon_c)H + C_clock

uniformly, using the full-path exponential induction with per-component depth penalty. The bad chosen-channel mass is <=3 epsilon_b H+C_0. In the action proof choose any positive scale R, not necessarily log m. Subtract the same baseline 3 log(3(s+lambda_a))+2 log R from all five soft categories. The proof of (15) then gives

    C(P)/R^2 <= F_lambda [
       (L_clock/R)^(2/3)
       + e^((2c_a+c'_a)/3) {
          ((3 epsilon_b H+C_0)*3H/R^2)^(1/3)
          +2(3H/R^2)^(1/3)+(1/R^2)^(1/3) } ]^3,

where F_lambda=e^3 exp(3 integral log(3(s+lambda_a)) ds), c_a and c'_a are the constants of (13)-(15). This follows by the same marker and selected-channel log-sum, using the actual H bound on E.

Take R=H+D with D>=1. Then L_clock/R<=K+epsilon_c+C_clock/D, and H/R<=1, H/R^2<=1/D, 1/R^2<=1/D^2. First choose lambda_a small (F_lambda->27), then epsilon_b and epsilon_c small, then D large. The right side can be made <=27 K^2+epsilon uniformly in H. Every choice is computable using the effective K enclosure; alternatively the choices can use the uniform bound K<=1/2 for all error estimates. This proves (1), including H=0 by R>0. No assertion that this is a practical numerical algorithm is made.

## 2. Retain all the nonnegative entropy gaps

We now fix one finite P and the parameters of the main proof. For definiteness take m>=3, R=log m. Let beta_hj(s) be its five-category soft split of the *actual* source frequency f_h(s); b_j=integral sum_h beta_hj. Write G for the good raw category, b=b_G, beta_Q(s)=sum_{h good in Q} beta_hG(s). As before sigma_Q=(A_Q+lambda_a V_Q)/(3(s+lambda_a)), tau_Q=V_Q/3, and q_Q=B_Q/A_Q^(3/2), zero when B_Q=0. Regard sigma and gamma (the actual local generation law) as probability densities on the finite component labels times [0,1] with counting-times-Lebesgue reference measure. Let ell_Q(s)=tau_Q(s) q_Q(s)/L_clock when L_clock>0. If b>0 define beta_hat=beta/b and, at beta_Q>0, the good-source conditional laws

    rho_(h|Q)=(d_h g_h,L g_h,R)^(1/3) /
              sum_{h' good in Q}(d_h' g_h',L g_h',R)^(1/3),
    beta_(h|Q)=beta_hG/beta_Q.

Both laws are supported on sources with positive raw product and are well-defined whenever beta_Q>0. Let

    D_source = integral sum_Q beta_Q D(beta_(h|Q)||rho_(h|Q)) ds.

Use the zero convention when beta_Q=0. Let J_ref be the sum of all nonnegative jumps of (s+lambda_a) D(sigma(s)||tau(s)) at the partition refinements in Section 6 of the main proof. (There are finitely many.) Since initial and terminal values of this potential are zero, its continuous part is exactly

    integral sum_Q gamma_Q log(sigma_Q/tau_Q) ds = -J_ref.

Since beta_Q<=gamma_Q and log(sigma_Q/tau_Q)>=-c_a,

    integral sum_Q beta_Q log(sigma_Q/tau_Q) ds
          <= -J_ref+(1-b)c_a.                         (2)

The within-Q source log-sum used for (13) has the *exact* nonnegative gap 3 D_source. Indeed x_hG=z_h^3, B_Q=(sum z_h)^(3/2), so sum beta_hG log(x_hG/beta_hG^3)=beta_Q log(B_Q^2/beta_Q^3)-3 beta_Q D(beta_(h|Q)||rho_(h|Q)). The replacement A_Q by A_Q+lambda_a V_Q only increases the upper.

Next, the good category residual after this replacement has the identity

    integral sum_Q [3 beta_Q log(sigma_Q/beta_Q)
                      +2 beta_Q log(q_Q/R)]
      = b log((L_clock/R)^2)-3b log b
        - b D(beta_hat||sigma) - 2b D(beta_hat||ell)
        +2 integral sum_Q beta_Q log(sigma_Q/tau_Q).

This follows by writing the integrand as -beta log(beta/sigma)+2 beta log(sigma/tau)+2 beta log(tau q/(R beta)). Insert (2) to sharpen (13). If b=0 both weighted KL terms and D_source are zero by convention, and the good residual upper is still valid because (2) gives J_ref<=c_a. If L_clock=0 then b=0; choose any ell in this case.

Define five nonnegative coefficients

    c_G=(L_clock/R)^2,
    c_B=e^(2c_a+c'_a)*(9 epsilon_b+3C_0/R),
    c_L=c_R=e^(2c_a+c'_a)*3/R,
    c_0=e^(2c_a+c'_a)/R^2,
    Z=sum_j c_j^(1/3),   omega_j=c_j^(1/3)/Z.

These are the coefficients in (15) for R=log m. Each b_j>0 has c_j>0. If a coefficient is zero its category frequency is zero, so the usual KL zero conventions apply. Maximizing the five-category log expression is an exact entropy identity:

    sum_j b_j log c_j -3 sum_j b_j log b_j
        = 3 log Z -3 D((b_j)||omega).

Consequently the finite stability inequality is

    log(C(P)/R^2) <= log F_lambda + 3 log Z
       -3 D((b_j)||omega)
       -b D(beta_hat||sigma)
       -2b D(beta_hat||ell)
       -3 D_source -2 J_ref.                           (3)

All losses listed are nonnegative. This improves (15) without replacing the actual frequency by an unconstrained maximizing frequency. In particular (3) does not assume that the given plan itself attains any finite-template optimum.

## 3. Necessary conditions for log-square maximizing sequences

Suppose m_n->infinity and finite generating plans P_n satisfy

    C(P_n)/log^2 m_n -> Gamma=27 K^2>0.

There is a choice of mass-locality bins, stock cutoffs and smoothings (depending on n and the individual plan only through the permitted bin offset) such that:

* **Terminal entropy saturation:** H(pi_n)/log m_n -> 1. In particular H(v_n)/log(2m_n-1) -> 1 for the original final reservoir law v_n. This is logarithmic entropy saturation, not total-variation closeness to the uniform law.
* **Good high-transfer frequency:** the soft good mass b_n->1. For every fixed T<infinity, the actual integrated neutral frequency of sources at which either adjusted transfer rate g'_L or g'_R is <=T f_h tends to zero.
* **Local stock proportionality:** integral sum_Q |gamma_Q(s)-A_Q(s)/(3s)| ds ->0. The value at s=0 is immaterial.
* **Terminal-clock proportionality:** L_clock/log m_n->K and integral sum_Q |gamma_Q(s)-tau_Q(s) q_Q(s)/L_clock| ds ->0.
* **Source-level capacity proportionality:** D_source->0. More explicitly, on components with B_Q>0 take the conditional rho_(h|Q) defined above, and zero otherwise. Extend by zero to nongood sources. Then integral sum_h |f_h(s)-gamma_(Q(h))(s) rho_(h|Q(h))(s)| ds ->0, where a source outside a component supporting the good category contributes only to the first term.
* **Refinement balance:** J_ref->0, i.e. the total weighted KL jumps at exits between the selected mass-bin components vanish.

These conditions refer to the coarse mass-locality components and do not claim pointwise stationarity in the original full scaffold or classification of every weighted finite-template maximizer.

Proof: take a sequence of positive parameter tolerances indexed by j->infinity. Let lambda_a decrease to zero, take epsilon_b sufficiently small that e^((2c_a+c'_a)/3) epsilon_b^(1/3)->0, and let epsilon_c decrease to zero. For each fixed j choose the other parameters in the order of the main proof so (11) holds with its finite C_clock, and choose a large lower threshold m(j) so that all terms C_clock/log m and the nongood terms involving C_0/log m, 1/log m are <=1/j after their fixed prefactors, for m>=m(j). Enlarge the thresholds to make j->infinity sufficiently slowly. In particular we may require W/log m->0 and log N/log m->0 for the bounded compressed local alphabets. Choose j(n)->infinity accordingly (e.g. maximum j<=n with m_n>=m(j)). No unproved uniformity under simultaneously shrinking parameters is used.

Then limsup F_lambda Z^3<=27K^2, because L_clock/log m_n<=K+o(1), H(pi)<=log m and every nongood coefficient tends to zero. By hypothesis and (3), the upper must tend to 27K^2 and every displayed KL or refinement loss tends to zero. Since K>0, this forces L_clock/log m_n->K. The improved clock bound L_clock<= (K+epsilon_c)H(pi)+C_clock gives H(pi)/log m_n->1. Deterministic entropy reduction under reassignment and H(v)<=log(2m-1) prove the assertion for v.

Moreover omega_G->1, so Pinsker's inequality applied to the category KL in (3) yields b->1. The raw source soft allocation has beta_hG=0 on bad sources; on a good source with both rates positive it has

    beta_hG/f_h <= 1/(1+(f_h/g'_L)^(1/3)),
    beta_hG/f_h <= 1/(1+(f_h/g'_R)^(1/3)),

from the corresponding cross category in the denominator of the soft split. If either rate vanishes, beta_hG=0. Therefore for fixed T>0, the f-mass of the set where either adjusted rate is <=T f_h is at most (1-b)(1+T^(1/3)); this tends to zero. This also handles sources whose good raw product is zero.

Since beta<=gamma, integrated L1 distance from gamma to beta_hat is <=2(1-b). The two good KL losses in (3), b->1, and Pinsker show beta_hat is L1-close to sigma and to ell. Thus gamma is close to both. Finally pointwise sum_Q |sigma_Q-A_Q/(3s)|<=2 lambda_a/(s+lambda_a), whose integral tends to zero. This proves stock proportionality and terminal-clock proportionality.

For source proportionality the integrated L1 difference of beta_hG and beta_Q rho_(h|Q) is at most sqrt(2b D_source) by conditional Pinsker and Cauchy. The integrated difference f_h-beta_hG sums to 1-b. Replacing beta_Q by gamma_Q in components with B_Q>0 costs at most 1-b because beta_Q<=gamma_Q and sum beta=b. This proves the claimed integrated source statement, including components with no good sources. Finally J_ref->0 was forced directly by (3). All conclusions hold with a common choice of the slow localization parameters.

The entropy-pruned repeated conservative profiles from the earlier recursion form a cofinal sufficient class; the present theorem supplies complementary necessary conditions for all sequences maximizing the log-square-normalized generating action. Near-maximizers of the separately KL-weighted objective T_m with bounded or sublogarithmic entropy are not asserted to obey this exact normalization; a full classification of those sequences is a further question.

## 4. Review scope

The substantive improvement of the full-path exponential induction is in revised Section 5 of the main proof. It yields an entropy-sensitive dimension-free clock bound and avoids the earlier rare-leaf truncation altogether. The zero-actual-stock pending-identity queues clarify the bounded group construction in the generating proof; their extra zero-mass releases fit the original count. The other new claims above are exact entropy-gap consequences of the earlier sharp action proof. Independent review of that proof and its inputs remains necessary. No original-question-count change.
