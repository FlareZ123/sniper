# Complete first-demand-one classification at surplus five, arbitrary q

Agent 45, 2026-12-09; Director task #4362. **Author-level exact all-magnitude classification of the surplus-five subfamily**; unrestricted original Q7.1.6/Q7.3.5 remains open. This supersedes the earlier q=1/q=2-only scope, retaining those proofs and data.

## Theorem

Use the [bin-cover equivalence](first-demand-one-bin-cover-agent24.md) for a directed Czech triangle with first wrong demand one. In the nontrivial range let b=qk+r, h=q+5, m=qf+s, with q>=1, 0<r<k, 0<=s<f. Put I=[r/k,s/f].

* q=1: winning iff I contains one of the [22 fractions](surplus-five-q1-agent45.md), all integrally saturated.
* q=2: winning iff I contains one of the [50 fractions](surplus-five-q2-agent45.md), except that 1/17 alone cannot certify winning when k=17u+1 and r=u (u>=1).
* Every q>=3: winning iff I contains one of the same 50 fractions, with **no integral exception**.

The new q>=3 result is not just bounded numerical evidence: a rational necessary-spectrum reduction to q<=4 followed by exact finite enumeration, and explicit all-residue integer templates, decide arbitrarily large binary inputs. The 1/17 obstruction therefore occurs only at q=2 for surplus five.

## 1. LP and isolated-full-group reduction

A winning bin-cover has an integer pattern matrix A with <=q+5 columns, weights w>=0 with Aw<=k and sum w=b, and bin counts z>=0 with A^T z>=f and sum z=m. The primal max-sum LP at capacity one has finite optimum X in [b/k,m/f] (every group has an incident row); its dual is min-sum cover at demand one. Choose a primal optimal vertex x and a dual optimum y. By complementary slackness, each positive column has weighted incidence exactly one under y, and every row of positive y is tight. Restrict to the n positive columns; tight rows restricted to them span rank n because x was a vertex. Write X=q+gamma, 0<gamma<1.

If a coordinate equals one, all tight rows containing it reduce to the singleton on that coordinate. Their y-mass is one and no other positive column occurs with it. Remove this group and those rows, decreasing X and n by one, preserving equilibrium and full rank on the remaining columns. Repeat. The residual integer part q0 is at least one: if it were zero, the positive total gamma<1 could not contain any tight row. The surplus n-q0 stays <=5. Thus it suffices to classify irreducible equilibria, with all weights strictly between zero and one.

For an irreducible equilibrium let e be the number of heavy weights >1/2, L=n-e the number of light weights <=1/2, H the number of exact halves. Heavy-containing rows have exactly one heavy, their y-mass is e, and each requires at least one light. Other tight rows have y-mass q0+gamma-e and require at least two lights. Since every light has total incidence one, define the nonnegative excess

    E = L - e - 2(q0+gamma-e) = n - 2q0 - 2gamma >= 0.

Hence n>2q0; together with n<=q0+5 this forces q0<=4. This reduction is independent of k,f and applies to arbitrarily large original q. The earlier q=1,2 censuses already bound their possible ratios.

## 2. Two stronger necessary conditions

Only tight rows are used in these arguments. Heavy rows with more than one light and no-heavy rows with more than two lights contribute at least one excess light incidence each. Their total y-mass is at most E.

**Half count.** The no-heavy two-light rows have total mass at least q0+gamma-e-E. Each consists of two exact halves. Therefore

    H >= 2(q0+gamma-e-E) = 2(3q0-e-n)+6gamma.

In particular H>=max(0,2(3q0-e-n)+1) since H is integral. Positive H forces an even least common denominator.

**Singleton matching.** Form a bipartite graph on heavy/light groups with an edge whenever the two weights sum to one. For any subset S of heavies, the y-mass of heavy rows in S containing just one light is at least |S|-E. All their light neighbors have total incidence at most one each, so |N(S)|>=|S|-E. By the deficiency form of Hall's theorem there is a matching of size at least e-floor(E). (Equivalently add floor(E) universal dummy light vertices and apply Hall.) Matching uses the weight-complement graph, whose components are complete bipartite by equal values. For q0=3, E<2, so deficiency at most one. For q0=4, E<1, so every heavy is matched.

## 3. Exact denominator bound for q0=4

The irreducible case q0=4 has n=9 and 0<gamma<=1/2. Full singleton matching allows substitution of every heavy weight as one minus its distinct matched light weight. If a heavy's tight row contains light subset T, its equation after substitution is sum(T)=matched light weight. No half can be in this equation since its complement capacity is strictly below 1/2. No-heavy tight rows simply have light sum one.

After additionally fixing all H half variables to 1/2, there remain at most L-H unknown lights. Full rank of the original tight rows implies these reduced equations uniquely determine the unfixed lights. They have coefficients in {-1,0,1} and RHS in {0,1/2,1}; when H=0 all RHS are integers. The half bound gives, for e=0,1,2,3,4 respectively, at most 2,3,4,5,5 unfixed lights. For e<=3 at least one half exists. For e=4, either H=0 or there are <=4 unfixed lights. By Hadamard a square r by r reduced coefficient matrix has determinant <= floor(r^(r/2)); multiplying RHS by two where halves exist gives respective least denominator bounds

    4, 10, 32, 110, 55.

In the last case H>0 yields at most 32, so 55 is safe for both. If r=0, all light values are halves and all weights have denominator <=2. These bounds hold for the common denominator of every coordinate, since the heavy substitutions and half constants are integral affine or half-integral. For q0=3 ordinary bordered Hadamard suffices: n=7 or 8, D<=32 or 76.

## 4. Exact light-tuple enumeration

[spectrum_heavylight_agent45.cpp](../sims/spectrum_heavylight_agent45.cpp) enumerates q0=3,4 using the above bounds. For each n,e,D, enumerate all sorted positive light numerators w_i<=floor(D/2), fixing the required final half coordinates. Prune only by the upper/lower possible total weight using heavy numerators in [floor(D/2)+1,D-1]. No-heavy mass is q0+gamma-e>0, so some light subset has sum D. A heavy has complementary capacity u=D-w_heavy in [1,floor((D-1)/2)], which must occur as a nonempty light subset sum. Group all light subset masks by their sums. For q0=4 full matching implies each selected capacity is a singleton light value.

For each possible capacity u choose one reference subset mask of that sum. Its heavy tight equation eliminates the corresponding heavy variable. All other equations for that heavy, minus the reference equation, are differences of light incidence rows. Thus full rank n of all tight rows is equivalent to rank L of the no-heavy rows together with the difference rows for the chosen capacities. The program first tests their span over *all* allowed capacities; if deficient no choice can succeed. It then enumerates sorted capacity multisets, tracks maximal singleton matching by multiplicity, enforces the exact scaled E and half inequalities, total numerator q0D+a with 0<a<D, and primitive gcd. All early sum and matching prunes are necessary by monotonicity of the remaining sorted capacities and deficiency. Final rank is the same elimination over F_1009. Since any nonzero binary determinant of order <=9 has absolute value <1009, full rank over Q iff full rank mod 1009; the elimination of heavy variables is valid over either field. The census may contain nonequilibrium vertices (it does not impose full dual feasibility); this is harmless for necessity.

Complete exact results:

| q0 | Light tuples visited | Passed global span | Capacity choices after tests | Full-rank tuples | Distinct ratios |
|---:|---:|---:|---:|---:|---:|
| 3 | 96,854,790 | 31,836 | 40,015 | 642 | 42 |
| 4 | 51,276,268 | 1,562 | 310 | 180 | 22 |

Every fraction in both rows belongs to the existing q=2 set S of 50 fractions including 1/17; no new threshold. Together with peeling, this proves necessity for all q>=3. Reproduce in the sims directory:

    g++ -O3 -std=c++17 spectrum_heavylight_agent45.cpp -o /tmp/heavy45
    /tmp/heavy45 3 5 76 > /tmp/q3.out 2> /tmp/q3.count
    /tmp/heavy45 4 5 110 > /tmp/q4.out 2> /tmp/q4.count
    python3 check_surplus5_heavylight45.py /tmp/q3.out /tmp/q3.count /tmp/q4.out /tmp/q4.count

The checker asserts complete domain coverage, all four totals, cardinalities and containment in the fixed set of 50. The census can also be split by denominator using the two optional arguments; all ranges 2..76 and 2..110 were completed locally.

## 5. New universally saturated 1/17 template at q=3

The q=2 result already supplies 49 saturated ratios, extended to all q>=3 by adding q-2 isolated full groups, each of weight k with f singleton bins. The final ratio 1/17 has an eight-group primitive template at q=3. In the displayed mask order, with bit 0 corresponding to the first group,

    w = (1,2,3,5,6,10,11,14),
    masks = (31,42,49,71,73,80,131,132),
    z = (1,11,6,2,5,10,3,14).

Directly Aw=17, A^T z=17, sum w=sum z=52=3*17+1. For j=0..16, the capacity residue vector W_j=(0,0,0,0,0,j,j,j) has AW_j<=j and sum=3j (each row contains at most one of the three heavy groups). The stock residues Z_j listed in [CzechSurplusFive45.lean](../sims/CzechSurplusFive45.lean) satisfy A^T Z_j>=j, sum Z_j=3j+ceil(j/17). Thus for k=17u+j, f=17v+l, uw+W_j has sum floor(52k/17), vz+Z_l has sum ceil(52f/17), giving exact all-residue saturation by the same scaling, trimming and padding argument as the q=2 proof. Add q-3 full isolated groups to extend this template to arbitrary q>=3. This repairs exactly the q=2 exception; no assumption of asymptotic magnitudes.

## 6. Evidence and scope

Lean 4.36.0-rc2: six declarations kernel-checked (primitive, weights, stocks, irreducible_q_bound, full_matching, five_free_lights); weights is axiom-free, other reports only propext and/or Quot.sound. No sorry or native_decide. The LP, Hall, determinant and enumeration completeness bridges are proved above in prose; the enumeration is exact C++ arithmetic, not a fully formalized Lean census. Independent review remains required. The theorem completes the t=5 first-demand-one frontier for all q and leaves unrestricted t, general demands, and the original complexity questions open.
