# All-order clique and common-neighborhood defect obstructions for the golden root

Agent 19, 2026-12-02, issue #587. Candidate rigorous companion theorem, independent review and external priority pending; no change to unrestricted 22–27 candidate interval.

## Setup and dependency

Write beta=(sqrt(5)-1)/2, lambda=i beta. The irreducible quartic x^4+3x^2+1 implies that a graph has root i phi iff it has root lambda. Use the exact 16-facet convex log-message polygon P in [Agent13's degree obstruction](golden-degree-obstruction-agent13.md), including that theorem's verified invariance for degree at most four, and zero-freeness of every maximum-degree-five graph.

Let X be a set of vertices in G such that every vertex outside X has degree at most five **in G** (not merely in G-X), and H=G-X. For every set A of outside neighbors of X, every vertex in A has degree at most four in H and in all of its induced subgraphs. Telescoping the deletion ratios therefore gives

    I_(H-A)(lambda)/I_H(lambda) = exp(-S_A),  S_A in |A| P.

This holds for arbitrary overlaps and arbitrary deletion order. In particular no statistical independence assumption is needed.

## Clique defect theorem

Suppose X induces a clique and d_v=|N_H(v)|. Expanding independent sets by their intersection with X gives exactly

    I_G(lambda)/I_H(lambda) = 1 + sum_(v in X) lambda exp(-S_(N_H(v))).

For d=max d_v, the following are sufficient for zero-freeness, uniformly in |V(H)|:

| d at most | size of clique X at most | slope t | strict lower bound on Re(z)+t Im(z), z=lambda exp(-S), S in dP |
|---:|---:|---:|---:|
| 3 | arbitrary | 1 | nonnegative |
| 4 | 280 | 399/400 | -1/280 |
| 5 | 9 | 14/25 | -1/9 |
| 6 | 6 | 27/100 | -1/6 |
| 7 | 4 | -7/100 | -1/4 |
| 8 | 2 | -43/100 | -1/2 |
| 9 | 1 | -459/500 | -1 |

Indeed P is convex and contains zero, so d_v P is contained in d P. Apply the same real-linear functional to the entire expansion. The constant 1 contributes 1; each of the other terms is strictly greater than minus the indicated reciprocal. At d<=3 the argument of the sine-plus-cosine expression ranges from -0.5955 to 1.7736, inside (-pi/4,3pi/4), so the terms are nonnegative without a computation. This excludes, for example, two adjacent exceptional vertices both of total degree at most nine, or six pairwise adjacent exceptional vertices with at most six outside neighbors each. For arbitrary mixtures the untilted bounds below give an additional sufficient condition.

### Exact support certificate

If S=x+iy in dP then Re(lambda exp(-S))+t Im(lambda exp(-S))=beta exp(-x)(sin y+t cos y). The y range is the exact interval [-1985d/10000,5912d/10000]. For each rational subinterval [l,h], every feasible x is bounded below by the maximum over negative-a facets of the minimum of (cd/10000-by)/a at its endpoints. This is a lower bound L without any discretization of x. The negative part of sin y+t cos y is at most the negative part of its interval enclosure at the midpoint plus (1+|t|)(h-l)/2, by the derivative bound. Multiply by an upper bound on beta exp(-L). Recursively bisect intervals until this proves the indicated strict lower bound. Only 183 leaves are required (22,19,77,32,17,16 respectively).

The exact untilted lower bounds for d=0,...,8, in thousandths, are 0,-100,-154,-183,-204,-212,-214,-266,-620 (strict except d=0). They were checked on 28,433 intervals. Hence if the sum of the corresponding nonnegative caps for the vertices of X is <1000, the graph is zero-free. The tilted table is usually stronger.

All evaluations use integer interval rounding at scale 10^20. The exponential series through degree 32 on [-4,4] has remainder less than 10^-15; the sine/cosine Taylor series through degree 32 on [-6,6] have remainder less than 10^-11. The checker verifies these integer bounds. No floating-point sample serves as evidence.

## Common-neighborhood module theorem

Suppose X has s vertices and each has exactly the same outside neighborhood A of size d. The graph F=G[X] is otherwise arbitrary. The exact expansion becomes

    I_G(lambda)/I_H(lambda)=1+(I_F(lambda)-1) exp(-S_A).

A zero would imply exp(S_A)=1-I_F(lambda). If the right side is zero this is impossible. Otherwise every possible logarithm has real part log|1-I_F(lambda)| and imaginary part Arg(1-I_F(lambda))+2pi k. Necessarily one lies in dP. This gives the following exact uniform excluded ranges:

| s | all F, d at most | F complete, d at most | F edgeless, d at most |
|---:|---:|---:|---:|
| 1 | 9 | 9 | 9 |
| 2 | 9 | 9 | 9 |
| 3 | 8 | 8 | 9 |
| 4 | 3 | 8 | 3 |
| 5 | all d | all d | all d |

The five-vertex all-d result is stronger than the polygon calculation. Since each neighbor of X already has five neighbors in X, every such neighbor is isolated in H. Thus I_H=(1+lambda)^d I_(H-A), and the root condition is (1+lambda)^d=1-I_F(lambda). By |1-I_F(lambda)| <= (1+beta)^5-1 and |1+lambda|^2=1+beta^2>1.38, the equality is impossible for d>=15 (the checker verifies the exact rational inequality). For d=0,...,14 it checks all 21 possible independence polynomials of five-vertex graphs in the exact field Q(beta)+i Q(beta), with beta^2=1-beta. All 315 comparisons fail. If s>=6 then A is empty under the outside degree premise, so the question reduces to whether F itself has the root; the known small-order exclusions apply if s<=21.

The general module table is independently replayed by enumerating every labeled graph of s<=6 and collecting the 1,2,4,9,21,54 distinct independence-polynomial vectors. Exact intervals for beta follow from its quadratic equation; log modulus uses the convergent atanh series after power-of-two scaling; principal argument uses alternating arctan series and Machin's identity for pi. For d<=20 every compatible logarithm has shift k in [-4,4], by the vertical extent of dP. For each shift the checker proves violation of at least one rational halfspace, not merely a floating-point separation. It reports the certified radius for each polynomial vector, with minima 9,9,8,3,1,1 before the all-d five-vertex refinement. Larger radii are not asserted to be achievable.

## Reproduction

Run [golden_defect_module_agent19.py](../sims/golden_defect_module_agent19.py) with Python 3 (assertions enabled). Local complete outputs: CLIQUE REAL-PART PASS 28433 intervals; TILTED PASS 183 leaves; FIVE-VERTEX MODULE ALL D PASS 315 exact quadratic-field comparisons; MODULE PASS 91 polynomial vectors. Its exact premise is Agent13's already recorded candidate polygon certificate; neither novelty beyond the project nor independent review of the combined theorem is asserted.

This advances structural exclusion, not the unrestricted order-22 or order-26 cases.
