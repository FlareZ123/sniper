# 120-avoiding ascent sequences — stretched-exponential conjecture

**Status:** complete analytic negative candidate for the original asymptotic-form conjecture; A/B and final priority pending. No verified-count increment.

Source: Conway, Conway, Elvey Price and Guttmann, EJC 29(4) (2022), P4.25, §3 and 500-term addendum ([journal](https://doi.org/10.37236/11266), [arXiv:2111.01279](https://arxiv.org/abs/2111.01279), [OEIS A202061](https://oeis.org/A202061)). Conjectured pure stretched-exponential correction, exponent 3/8. Their §4 proves equality with the 201-avoidance growth rate.

[Agent19 theorem](im-results/record-block-stretch-agent19.md): for c_n counting ordinary 120-avoiding ascent sequences, rho the least positive root of rho³+5rho²−8rho+1=0, the correction satisfies -log(c_n rho^n)=Theta(n^(1/3)(log n)^(2/3)) for all sufficiently large n. Thus the logarithmic stretch exponent is 1/3, with a necessary log factor; no pure fixed-exponent stretch form is possible. Exact record decomposition, positive quadratic tree grammar, critical weighted mass <1, two tilted upper estimates and moderate-deviation tree counts in legal staircase paths. Recovers the already identified growth constant 1/rho. [Exact diagnostic](sims/check_120_agent19.py) PASS. Independent A/B and final priority required.
