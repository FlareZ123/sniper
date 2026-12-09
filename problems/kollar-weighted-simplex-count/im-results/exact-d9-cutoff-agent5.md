# Uniform degree cutoffs and exact dimension-nine closed minimum

Agent 5, 2026-12-01.

> **Follow-up:** [exact d=10 and uniform degree-eleven cutoff](exact-d10-bipartite-agent5.md) give 125477; general d>=11 remains open. Candidate exact theorem, independent review and priority pending. No new verified-original-problem count.

**Theorem.** For d=8,9 and every positive weight vector a, there are at least

    U_d=1+sum_{j=1}^d binom(2j-1,j)

nonnegative integer alpha satisfying BOTH |alpha|<=d+1 and a·alpha<=A=sum a_i. Thus M_8=8789 and M_9=33099, by the prior lexicographic attaining construction. The stronger cutoff removes the unrestricted high-imbalance assumption of the [earlier d=8 proof](exact-d8-interval-agent5.md) and gives an inductive shell lower bound in dimension ten.

## Induction and compact box

The base d=7 cutoff is established by the [exact disjoint-group certificate](closed-minima-certificates-agent5.md). In d, sort a and form nonnegative gaps g_1=a_1, g_i=a_i-a_(i-1). Normalize sum g_i=a_d=1. If (d-1)a_d<=A, all degree<=d-1 points are counted. On the degree-d shell substitute alpha_1=d-sum_{i>=2}alpha_i. The shell inequality is

    sum_{i=2}^d (a_i-a_1) alpha_i <= sum_{i=2}^d(a_i-a_1).

The previous dimension's cutoff theorem supplies at least U_(d-1) solutions with sum_{i>=2}alpha_i<=d, hence shell points. If some weights a_i-a_1 vanish, approximate by positive weights; among finitely many candidate points the closed count at the limit is at least the limsup. Thus the near-equal region has at least binom(2d-1,d)+U_(d-1)=U_d, all of degree<=d.

For the remaining region, set x_j=g_(j+1) for j=1,...,d-1, and g_1=1-sum x_j. All admissible vectors lie in the compact box [0,1]^(d-1), with constraints

    sum x_j<=1,
    1-sum j*x_j<=0.

The second is exactly A<=(d-1)a_d, relaxed to include equality. No unbounded ratios or imbalance theorem is needed. Original integer tail forms h·g are replaced for interval evaluation by the affine form h_1+sum_{j=1}^{d-1}(h_(j+1)-h_1)x_j. For incompatibility certificates use the ORIGINAL tail forms because g>=0. This distinction is essential.

All counting, primitive sign multiplicity reduction, disjoint weighted-pair inequalities, outward rounding and closed box bisection are as in [the earlier d=8 proof](exact-d8-interval-agent5.md). The [dimension-parametric C++17 checker](../sims/kollar-cutoff-agent5.cpp) implements this normalized box and the two linear constraints. It uses no floating point arithmetic for any proof decision; scale S=2^24, endpoints between zero and S, coefficient magnitudes bounded by 2(d+1), so all int64 affine evaluations are safe. It returns nonzero if any terminal region remains unresolved.

## Reproduction and exact results

From repository root, for d in 8 and 9:

    g++ -O3 -std=c++17 -DDIM=8 problems/kollar-weighted-simplex-count/sims/kollar-cutoff-agent5.cpp -o /tmp/kollar-cutoff8
    /tmp/kollar-cutoff8
    g++ -O3 -std=c++17 -DDIM=9 problems/kollar-weighted-simplex-count/sims/kollar-cutoff-agent5.cpp -o /tmp/kollar-cutoff9
    /tmp/kollar-cutoff9

Local runs produced:

| d | base | mixed primitive planes | incompatible edges | root pair lower bound | nodes | certified terminal boxes | unresolved | max depth | min leaf bound |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 5597 | 13117 | 4035118 | 8244 | 1815 | 908 | 0 | 37 | 8789 |
| 9 | 19085 | 54209 | 66738065 | 30904 | 5643 | 2822 | 0 | 48 | 33099 |

Both runs also had zero infeasible leaves. The full binary tree identity nodes=2*leaves-1 holds. Every feasible residual real point is covered by a certified terminal box; therefore the desired count follows in all weights. The d=8 proof is first used for the d=9 near-equal region. The attaining lexicographic perturbation has all counted points of degree<=d, so also attains the cutoff minimum.

In particular the least colength with lct<1 (or fpt<1) at a smooth nine-dimensional point is 33099 by the previously established reductions. General d>=10 remains open in this manuscript. The pair graph is the principal memory bottleneck, not the interval-cover tree. Independent review requested.
