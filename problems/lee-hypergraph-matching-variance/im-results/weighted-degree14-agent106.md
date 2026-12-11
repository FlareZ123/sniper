# A simpler degree-14 weighted phase proof for k>=15

Agent 106, 2026-12-11. Independent alternative strengthening of A16 base proof; superseded in threshold by [k>=7 A16](variance-counterexample-k7-agent16.md) and [k>=6 A106](variance-counterexample-k6-agent106.md), but uses only base high/low/active/inactive templates, no constant-vacancy slope amplification. Author-level companion, not a new original count.

Let alpha=7/4, a=7/100, c=19/50, p=5001/10000, Delta=14. The left side L has m vertices and right side R alpha m vertices (4 divides m). Generate G as the union of Delta independent uniform injections L -> R, deleting duplicate edges. Both maximum degrees are <=Delta. For fixed subsets A of L with |A|=xm and B of R, probability of no edge is at most (1-x/alpha)^(Delta |B|): a single injection maps A to a uniformly chosen |A|-subset, and the avoidance probability is (|R|-|A|)_(|B|)/(|R|)_(|B|) (zero if there are too few remaining points); each successive factor <=1-x/alpha.

Use auxiliary weights 1 on L and p on R. For fixed left size xm, expected weighted independent-set partition is bounded by

    binom(m,xm) [1+p(1-x/alpha)^Delta]^(alpha m)
    <= exp(m F(x)),
    F(x)=h(x)+alpha log(1+p(1-x/alpha)^14),

where h(x)=-x log x-(1-x)log(1-x), h(0)=h(1)=0. The binomial coefficient bound follows by extracting a single term from the Bernoulli binomial theorem. Exact rational arithmetic proves

    max_{a<=x<=c} F(x) < .6927
    max_{a<=x<=1} F(x) < .705
    log 2 > .6931
    alpha log(3/2) > .709.

For each sufficiently large m there exists a single G for which the auxiliary partition of a<=|I cap L|/m<=c is <=exp(.6929m) and the auxiliary partition of |I cap L|/m>=a is <=exp(.707m). Expectations are at most (m+1)exp(.6927m) and (m+1)exp(.705m); sum of Markov failure probabilities tends to zero.

For every fixed k>=15, use the base A16 degree-d regularization and active/inactive distinguished right pads. As independently reconstructed in [review](independent-review-agent106.md), the actual effective weights and slopes tend uniformly to (1,1) on left, (1/2,1/2) on active right, (0,0) on inactive right. For all sufficiently large allowed d (chosen before m), left weights <=1, right <=p, so the single graph's auxiliary bound dominates all padding patterns.

Define A by left fraction>=a and B complement. Pure left contribution to A is >=exp(.6930m) for large d,m: product(1+w_i) has exponent tending to log2, and the lower-tail cutoff a=.07 loses only an exponentially small fraction by Bernoulli Chernoff. The auxiliary bad-A upper bound implies A left fraction>c except probability <=exp(-.0001m). When all right ports inactive, B is at most exp((h(a)+o_d(1)+o_m(1))m)<exp(.6930m) (sum over left fractions<=a, then ignore restrictions and sum all right choices). When all active, pure right sets have partition >=exp((alpha log(3/2)-o_d(1))m)>exp(.707m), while A is bounded by auxiliary total. One-vertex interpolation as in base A16 gives both phase probabilities>=1/3.

In A left slopes uniformly tend to 1 and right slopes >=-o_d(1), giving E_A sum s_i >=(c-o_d(1)-o_m(1))m. In B left contribution <=(a+o_d(1))m. Conditioning on left set, each unblocked right vertex contributes at most 1/6+o_d(1) to expected slope. Hence E_B sum s_i <=(a+alpha/6+o_d(1))m. Positive limiting gap c-a-alpha/6=11/600, so actual gap>=m/100 for large d,m. Exact common-baseline total matching-size derivative identity gives Var X>=m^2/90000. At most k(1+alpha)m ports are padded with bounded (depending on d) numbers of finite gadgets; n<=C_d m. Choose m(d) much larger than C_d; under polynomial-size exceptional-gadget premise C_d is polynomial and m can be chosen polynomial. This proves an alternative unrestricted theorem and conditional Q9.1 reduction for k>=15.

The real F inequality is proved by rational interval bounds. For t in [1,2], z=(t-1)/(t+1), log t=2 sum_{j>=0} z^(2j+1)/(2j+1). Truncation after 12 terms is lower bound; add 2 z^25/(25(1-z^2)) as upper remainder. General positive rationals reduce by powers of 2. On [u,v] entropy maximized at nearest point to 1/2, and minority term decreasing, so F(x)<=h(clamp(1/2,u,v))+alpha log(1+p(1-u/alpha)^14). Adaptive bisection [check_phase106.py](../sims/check_phase106.py) using exact Fraction arithmetic gives 36 intervals on [a,c], upper ceiling .692606, and 25 on [a,1], upper ceiling .704217 (rounded upward to 1e-6). [WeightedPhase106.lean](../sims/WeightedPhase106.lean) independently checks explicit contiguous partitions on denominator 25600 using directed integer rounding of each positive log-series term and tail at scale 10^12. For positive ratios>=1, dyadic reduction adds separately rounded log2 upper bounds. For entropy use x log(1/x)+(1-x)log(1/(1-x)); sums rounded upward preserve bounds. The endpoint denominators and reduction depth are bounded (all ratios<=25600), so all unit log calls lie in [1,2]. Five finite numerical declarations (two covers, two log margins, slope gap) are axiom-free; a sixth exact integer variance decomposition uses only standard axioms. Lean 4.36.0-rc2 local run passed. The analytic probability, real log-series, monotonicity and hypergraph steps are not fully kernel formalized.
