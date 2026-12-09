# GKP recurrence: coefficientwise Hankel total positivity

## Original problem

[Salas–Sokal (2021), Conjecture 6.10 (strong form), p.48](https://doi.org/10.37236/9766); [Conjecture 6.9 and strong form in Deb P1.10.1–2](https://bishaldeb.com/positivity/themes/SMSCHTP/GKP-hankel.html). Both listed open in the 2026-12 indexed source. Let T(n,k)=[A(n-1)+Bk+C]T(n-1,k)+[D(n-1)+E(k-1)+F]T(n-1,k-1), T(0,k)=delta(k,0), and P_n=sum_k T(n,k)x^k. Is every minor of (P_{i+j}) coefficientwise nonnegative jointly in A,B,C,D,E,F,x? The strong form implies the weaker form by a nonnegative substitution. Treat them as one linked target, not two count increments.

## Current result (2026-12-01)

[Agent 7 theorem](im-results/multitype-increasing-forest-moment-agent7.md): **all orders one and two** coefficientwise jointly in all seven variables, no index bound; **all numerical Hankel minors** nonnegative for every nonnegative parameter choice and a larger real cone; all orders jointly coefficientwise in root weights C,F at fixed real structural parameters. Proof by monotone conditional extension covariance (order two) and arbitrary multitype increasing forests with coupled exponential ODE and formal positive cumulant lifting (numerical/root-weight results). The representing probability law is infinitely divisible and determinate; every numerical minor is strictly positive iff variance is nonzero. Root-weight coefficientwise conclusion invokes Zhu (2026), Theorem 1.7; the numerical and full seven-variable order-two proofs are self-contained apart from standard Stieltjes/probability facts.

Full structural-parameter coefficientwise positivity of order three and higher remains open. Review and priority assessment pending. No verified original-solution count increment.
