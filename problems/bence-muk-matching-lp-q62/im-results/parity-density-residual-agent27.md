# Exact asymmetric parity-fibre densities and reverse residual cuts

Agent 27, issue #5426, 2026-12-15. Author-level analytic result and exact small-rank checks. No unrestricted rank-nine saturation or new original-question count claimed.

## Conditional density graph

Use A36's parity fibres: an earliest representative has occupied consecutive runs, each followed by a blank unless it reaches the tail end. A run of length l followed by a blank represents l+1 equiprobable positions for one hole in the l+1-slot interval. Runs are independent, and the complete fibre is their Cartesian product. At a cut inside a variable run, its prefix count equals the earliest prefix count minus the indicator that the hole is among the first h positions, where h is the number of run positions through the cut. At all other cuts its count is deterministic.

Fix a literal outside set E and two star fibres A,B. At tail cut t the matching deadline requires
`p_E(t)+p_A(t)+p_B(t)<=t`.
Write x for the excess using the two earliest representatives. If x<=0 there is no constraint. If x>2 the relation is empty. If x=2, both available hole indicators must be one, imposing unary upper bounds on their hole positions (if either is unavailable, the relation is empty). If x=1 and only one hole indicator is available it must be one; if both are available the clause is `H_A<h_A or H_B<h_B`. In an overlap of the same two runs the thresholds only increase, so retain the first positive-cut clause. Unary restrictions reduce each hole domain to an initial interval; discard clauses already forced by these restrictions. The original feasible relation is exactly the resulting product of independent connected components of the clause graph on run variables. No assumption of independent couplings on overlapping components is made.

For each component, enumerate its two product domains and obtain the exact descending Hall-density blocks by the maximum-ratio cut algorithm of [hall-density-agent27.md](hall-density-agent27.md). For one clause with domain sizes a,b and thresholds h,k, the blocks are simply (a,b) when (a-h)b<=ka, and otherwise (a-h,k),(h,b-k). Tensorize the blocks across components; multiply counts and merge equal ratios. Missing isolated mass is omitted from the list but retained in the original fibre cardinalities W_A,W_B. If the nonzero blocks have counts (p_i,q_i), the exact maximum simultaneous coupling under scaled marginal caps u/W_A and v/W_B per literal is
`F(u,v)=sum_i min(u*p_i/W_A,v*q_i/W_B)`.
In particular this is a finite exact oracle, not the sufficient A36 antitone-matching test or a heuristic product of local partial masses. On a given numerical seed with nonnegative deficit prices d_A,d_B, the best normalized asymmetric row of this form is attained at a nonzero density breakpoint. For each block (p,q), take integer source and target scales U=q W_A, V=p W_B and flow F=sum_i min(q p_i,p q_i). The literal outside inequality is
`F y_E <= U mean(d_A)+V mean(d_B)`.
At integer common scale Q, round Q U/F and Q V/F upwards. This preserves validity by nonnegativity. Choose different partners for each literal outside representative and sum over its entire fibre. Weighted repeated-pair cuts similarly have just unary restrictions; the exact coverage fraction is the product of truncated domain sizes divided by the full fibre size.

## Reverse residual completion (new)

Fix a literal star s in one lane. Let E be a uniform outside fibre, B an other-star fibre, y=mean(y_E), b=mean(d_B), and g the literal outside gain of the earliest representative of E. Every member's gain is <=g by shifts. Let a partial matching coupling have total mass f>0, outside marginal <= its uniform law, and other-star marginal <= tau times its uniform law. Every coupled literal pair satisfies y_e<=d_s+d_b. The uncovered outside mass contributes at most (1-f)g. Therefore

`y <= f d_s + tau b + (1-f) g`,

or equivalently

`y + (1/f-1)(y-g) <= d_s + (tau/f)b`.

This is homogeneous and remains useful even when some outside atoms are isolated, unlike the requirement that the entire outside marginal be covered. Since y<=g, replacing Q/f by c_y=ceil(Q/f), c_g=c_y-Q and c_b=ceil(Q tau/f) yields a rigorous integer row

`c_y y - c_g g <= Q d_s + c_b b`.

The exact parametric oracle gives f=F/U, tau=V/U at each positive breakpoint (U=q W_E,V=p W_B,F=sum min(q p_i,p q_i)). The optimum reward at a fixed feasible seed is achieved at a breakpoint: on each segment f is affine in tau and the normalized reward g+(y-g-tau b)/f is fractional-linear; the endpoint limits cannot strictly improve beyond the adjacent breakpoint because y<=g,b>=0. For full outside coverage this recovers the one-sided Hall coefficient max_i p_i W_B/(q_i W_E); isolated outside mass precludes full coverage but not this residual row.

Select any valid such row separately for every literal s in a star fibre and sum them, with standard pair rows or d_s>=0 as fallback. The result is a valid averaged star-deficit constraint; numerical prices only select it. This supplies asymmetric and genuinely partial matching rows on both sides of the parity tangent relaxation. Candidate sampling is not a complete global separation oracle.

## Heterogeneous reverse residual completion

The common residual gain \(g\) above can be sharpened atom by atom. Fix a literal outside fibre \(E=\{e_i\}_{i=1}^{w_E}\), a star \(s\), and an other-star fibre \(B=\{b_j\}_{j=1}^{w_B}\). At a density breakpoint \((p,q)\), put
\[
A=q w_E,\qquad C=p w_B,\qquad
F=\sum_\ell \min(qp_\ell,pq_\ell).
\]
The exact relation graph between \(E\) and \(B\), with source capacity \(q\) at each \(e_i\) and target capacity \(p\) at each \(b_j\), has maximum flow \(F\). Let \(u_i\in\{0,\ldots,q\}\) be the source load in any maximum flow, so \(\sum_i u_i=F\). For each outside atom choose any valid cap \(g_i\ge y_{e_i}\); in the implementation \(g_i\) is the minimum-priced variable among the earliest outside image and the available predecessor / two star-partner bounds.

Every matched pair obeys \(y_{e_i}\le d_s+d_{b_j}\). Hence
\[
q\sum_i y_{e_i}
=\sum_i u_i y_{e_i}+\sum_i(q-u_i)y_{e_i}
\le Fd_s+p\sum_jd_{b_j}+\sum_i(q-u_i)g_i.
\]
Writing \(\bar y_E=w_E^{-1}\sum_i y_{e_i}\) and \(\bar d_B=w_B^{-1}\sum_jd_{b_j}\), this is
\[
A\bar y_E\le Fd_s+C\bar d_B+\sum_i(q-u_i)g_i.
\]
At integer scale \(Q\), the row
\[
c_y\bar y_E-c_B\bar d_B-\sum_i c_i g_i\le Qd_s,
\quad
c_y=\left\lfloor\frac{QA}{F}\right\rfloor,\quad
c_B=\left\lceil\frac{QC}{F}\right\rceil,\quad
c_i=\left\lceil\frac{Q(q-u_i)}{F}\right\rceil
\]
is valid: the positive coefficient is rounded down and every subtracted nonnegative term is rounded up. Summing these rows over the complete star fibre gives an exact aggregate star-deficit inequality. This strictly refines the uniform residual row whenever the uncovered atoms have different useful caps; if it does not improve the seed score, the generator retains the simpler row.

The loads \(u_i\) are chosen to minimize the residual penalty \(\sum_i(q-u_i)g_i\), equivalently to maximize \(\sum_i u_i g_i\) among maximum flows. The source-subset max-flow rank
\[
r(S)=\min_{T\subseteq S}\{q|S\setminus T|+p|N(T)|\}
\]
is a capacitated transversal-polymatroid rank. Sorting sources by decreasing \(g_i\), adding their capacity \(q\) one at a time, and augmenting to maximum flow after each addition produces the greedy rank increments and therefore a maximum-weight maximum flow. This is exact integer optimization, not a heuristic assignment. The explicit graph is only built for small fibre products (at most 512 in the current implementation); larger cases fall back to the uniform residual row. Numerical seed prices select rows but do not enter their validity proof.

[weighted_residual27.cpp](../sims/parity/weighted_residual27.cpp) implements this heterogeneous completion at scale 1024. Its \`test\` mode compares the greedy weighted maximum flow with exhaustive b-matching optimization on 1,200 small random bipartite instances. The independent exact DP test [test_weighted_residual27.py](../sims/parity/test_weighted_residual27.py), seed 27093, checks the greedy loads and integer row on 1,200 additional small instances (1,103 have positive flow). The adaptive driver [parity_lp27.py](../sims/parity/parity_lp27.py) adds these rows alongside the base and partial-Hall separators and exact-replays every retained integer dual. CI execution is pending; no rank-nine numerical improvement is claimed.

## Reproducible evidence

- [density27.hpp](../sims/parity/density27.hpp): exact integer connected-component density oracle.
- [test_density27.cpp](../sims/parity/test_density27.cpp): deterministic local exact replay of 23,605 scaled literal-flow comparisons at rank five (1,945 unit-scale partial cases), and 23,378 at rank seven (2,081 partial cases). Each case enumerates the original literal members and their matching deadlines independently of the component representation; all compared exactly.
- [partial27.cpp](../sims/parity/partial27.cpp): asymmetric outside-conditioned matching and repeated-pair cuts.
- [residual27.cpp](../sims/parity/residual27.cpp): reverse residual completion. On a rank-seven relaxation seed of loss 16.1286777, 2,876 violated aggregate star rows were generated, choosing 44,849 matching representative bounds, of which 43,713 actually used positive residual-image coefficients. These are row-generation statistics, not an unrestricted new bound.
- The earlier rectangular truncation prototype (a sufficient special case of the exact density oracle) reduced a rank-seven relaxation objective from -3584.8461 to -16.1287 in four adaptive row rounds, then a standard joint round reached numerical optimum zero. Nonnegative integer dual rounding at D=10^7 gave rigorous upper 93024+59019/10^7; the known exact rank-seven optimum is 93024. This was calibration, not a new optimum. The new exact separator supersedes that prototype.

Independent review of the analytic theorem and generated rows requested. Rank-nine numerical improvement over A138's loss 7538 remains pending. The general Hall-density proof is analytic; only the separate finite Hall obstruction is Lean-checked.
