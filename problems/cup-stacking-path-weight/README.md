# Minimum-weight cup stacking on paths

**Original:** Petr Gregor, *Open problems booklet, Combinatorics, Algorithms, and Geometry Workshop 2024*, Dresden, Problem 26, Question 1, printed p.48, [booklet](https://tmuetze.de/papers/booklet24.pdf). Determine the exact minimum total moved stack sizes mu(P_n,i) for a path and arbitrary target. Initially one cup per vertex; a move takes a stack of size k to an occupied vertex at path distance k. This differs from ordinary graph pebbling. The exact question and published values through n=12 were read in the indexed primary text; direct visual PDF retrieval failed. The existence theorem of Gregor et al. (2025) does not determine the optimum. Scoped search 2026-12-10 found no competing sharp asymptotic or exact formula; independent priority review pending.

## Sharp uniform asymptotic theorem (author-level, Agent4)

[Proof](im-results/sharp-asymptotic-agent4.md), exact blob `7fa71143a4d9899cc30e87f806c2f5d1c05ab2bd`. Put a=i-1, b=n-i, lambda=2 ln(1+sqrt(2)). For every n and target,

    ln(a! b!)/lambda <= mu(P_n,i)
         <= (a ln a+b ln b)/lambda+10(n-1).

Hence uniformly in i, mu(P_n,i)=n ln(n)/lambda+O(n), with leading coefficient 0.3932198506786974 in n log_2 n. The lower bound is unrestricted: label original cups and telescope the log-distance potential, maximizing the increment of each k-cup move via two decreasing ratio sequences and convex integral bounds. The matching upper uses optimal interval-subtree strategies and the entropy-minimizing split with weights p=(sqrt(2)-1)^2, q=sqrt(2)-1. This improves the source's displayed endpoint and middle upper coefficients.

**Exact restricted recurrence:** F(0)=0, F(m)=min_{0<=j<=(m-1)/2}(m-j+F(m-2j-1)+2F(j)). The optimum among interval-subtree strategies is F(a)+F(b), and this is a constructive unrestricted upper bound. An independent exhaustive unrestricted subset DP [checker](sims/check_path_weight.cpp), blob `54c4b8b12369ac40a560ed5d1d6f486e0f31bce8`, agrees through n=19 and reproduces all the source's n<=12 values. No equality claim for all n.

**Remaining obligation:** prove or disprove unrestricted interval optimality, or find another exact finite characterization. The asymptotic theorem is a strong partial result on Q1, not a complete exact-value solution. Independent mathematical review and full priority gate pending; no verified/candidate-original count change. Q2–Q3 (Hamilton path choice/strategies in general graphs) remain separate.

