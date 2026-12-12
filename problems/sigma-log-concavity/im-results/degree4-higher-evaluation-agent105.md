# Chromatic-evaluation log-concavity for maximum degree four at every index q>=7 (A105)

**Author-level partial companion theorem.** Every nonempty finite simple bipartite graph G with maximum degree at most four satisfies

    P_G(q)^2 > P_G(q-1) P_G(q+1)     for every integer q>=7.    (1)

Here P_G is the labeled chromatic count. The proof does not assume connectedness, high girth, or regularity. At q=3 there are verified degree-four counterexamples; q=4,5,6 in the degree-four class remain separate questions. This is not a theorem about ordinary sigma coefficients. Independent review and external priority assessment pending; no new original-problem count.

For q>=10 the degree-local repeated Holder bound closes the inequality. The new ingredient for q=7,8,9 is a combined local calculation with all 3-by-3 cross-edge patterns near the two roots, conditioning on a vertex cover instead of sacrificing an entire root neighborhood, and a multiple-path Kempe lower gain.

## 1. Large indices

Let n,m be vertex and edge counts, d_v<=4. Define

    N(p,d) = sum_{j=0}^d Stirling(d,j) (p)_j (p-j)^4,
    M(p,d) = N(p,d)/p^d.

The coefficients Stirling(d,j) are ordinary set-partition counts; (p)_j is the falling factorial. These are the fourth moments of available colors when d neighbors are independently uniformly colored. Conditional on the colors of one bipartition side, the other side contributes the product of available-color counts. Repeated Holder with exponent four, padding each variable's factors to four using factors 1, gives

    P(p) <= p^(n/2) product_v M(p,d_v)^(1/8).

This follows by integrating the independent variables one at a time; each appears in at most four factors. Integrating a variable replaces each factor depending on it by its fourth-power average to the one-fourth power, and successive integrations give the corresponding fourth-power full average. Apply with both sides and multiply square roots. The bipartite Kempe insertion lower bound is P(q)>=q^n((q-1)/q)^m. Hence the ratio in (1) is bounded below by the product of vertex factors

    H(q,d)=q^2 ((q-1)/q)^d /
             (sqrt((q-1)(q+1)) (M(q-1,d)M(q+1,d))^(1/8)).

Raising to the eighth power and clearing positive denominators, H(q,d)>1 iff

    q^16 (q-1)^(9d) (q+1)^d
      - q^(8d)(q-1)^4(q+1)^4 N(q-1,d)N(q+1,d) > 0.

After q=x+10, for each d=0,...,4 the resulting polynomial has strictly positive coefficients after trimming leading zeros. Degrees are respectively 14,24,34,44,54; the minimum nonzero coefficient is 8 in each case. This is computed by exact integer convolutions in [Python](SigmaDegree4Higher105.py) and independently checked by axiom-free [Lean](SigmaDegree4Higher105.lean). This proves (1) for q>=10.

## 2. Local conditional-cover upper bound

Fix an edge e=uv and use random independent uniform ranks for edge insertion. Let H be the earlier graph when inserting e. There are up to three other neighbor slots on each side of e, denoted a_i adjacent to u and b_j adjacent to v (i,j=0,1,2). Pad missing slots by fictitious vertices/edges. Real edges among the six leaves can only be cross edges a_i b_j. Let C be their 9-bit geometric pattern, and X subset C the active (earlier) cross edges. Let S be the six-bit active spoke pattern. Conditional on rank t of e, active indicators are independent Bernoulli(t). For each leaf pad its exterior slots to capacity c_i=3-deg_C(i) with independent fictitious indicators; let b_i be their active counts. A missing actual spoke acts as a neutral uniform child message, regardless of fictitious activity. No cross edge touches a missing slot.

We will bound the probability color(u)=color(v) in a uniform proper p-coloring of H. Consider any independent subset U of the active-spoke leaves in X. Condition on colors of all vertices other than u,v and the real leaves in U. Thus every active cross edge among active-spoke leaves has at least one endpoint fixed; inactive-spoke leaves are fixed as well. The remaining graph is a disjoint pair of stars. An unfixed active child has a list of allowed colors of size at least p-b_i-deg_X(i), since all active cross neighbors are fixed. A fixed active child contributes a point mass at its color. A missing child or inactive spoke is neutral.

Given child lists of exact sizes p-B_j (j<=3), the unnormalized root color weight at color c equals product_j (p-B_j - 1_{c in list_j}). If actual lists are larger, uniform distribution on each is a convex combination of uniform distributions on its sublists of size p-B_j. A neutral uniform child also belongs to this symmetric hull, and a fixed child has B_j=p-1. The root distribution, normalized product of child factors, lies in the convex hull of permutations of the profiles generated for exact list sizes. This uses multiaffinity of the unnormalized product and positive normalizers; p>=4 and at most three active children ensure positivity. All profiles can be enumerated without explicit color labels: group colors by their membership mask in the excluded sets, enumerate all nonnegative counts of the 2^k masks with total p and each column marginal B_j. The weight of a mask is product_j (p-B_j) for excluded positions and (p-B_j-1) for others.

The profile enumerator [SigmaDegree4Local105.py](SigmaDegree4Local105.py) uses exact fractions and prunes profiles majorized by another profile. The latter is valid because a majorized vector is in the convex hull of permutations of its majorizer (or directly by the prefix-sum rearrangement inequality when minimizing a dot product). For two independent roots with profile hulls A,B, their equality probability is at least

    L(A,B)=min_{a in A,b in B} sum_i a_i b_{p+1-i},

with each profile sorted decreasingly (rearrangement). This holds for every admissible conditioning, so also unconditionally. We can maximize the lower bound over independent U; restricting to maximal independent subsets is sufficient even without proving monotonicity, since each is individually a valid choice. The table [SigmaDegree4CoverTable105.py](SigmaDegree4CoverTable105.py) stores floors of 10^6 times these dot minima. Its root codes are three base-six digits: 0..3 mean B exclusions, 4 means fixed (B=p-1), 5 means absent. For a state (C,X,S,b), the digits at active unfixed leaves are b_i+deg_X(i), at active fixed leaves 4, elsewhere 5. Take L to be the maximum table entry over the chosen subsets U. Then actual equality probability is at least L/10^6.

The edge insertion factor P_p(H+e)/P_p(H) is at most (p-1)/p*(1+x), where x=(10^6-pL)/((p-1)10^6)>=0. Use the elementary log upper x-x^2/2+x^3/3. The [C++ checker](SigmaDegree4Cover105.cpp) enumerates the geometric pattern up to row and column permutations and transpose (26 canonical patterns of the 512), all X subset C, all S, and active exterior counts b_i only for active-spoke leaves. Unused ranks integrate out. Write N=6+|C|+sum_{i in S} c_i and a=|X|+|S|+sum b_i. The rank probability integrated over t is

    product_{i in S} binom(c_i,b_i) / ((N+1) binom(N,a)).

Thus the C++ integer accumulator groups the numerators of the cubic upper bound by N,a with common denominator 6*((p-1)*10^6)^3; Python integrates these exactly. Every pattern's integrated probabilities sum to one. The integer accumulators are well within signed 128-bit (at most 2^24 terms, each numerator below 6*((p-1)*10^6)^3 for p<=10). Let K(p,C) be the resulting bound on the expected logarithmic correction. The rational upper

    F(p,C)=1+K+K^2/(2(1-K)) >= exp(K)

is valid for 0<=K<1 by termwise exponential series comparison, already used in the subcubic theorem. All range checks are in the replay. Hence the expected log insertion factor is <= log((p-1)/p)+log F(p,C).

## 3. Multiple alternating paths: quantitative lower gain

The bipartite Kempe identity in the [preceding subcubic manuscript](subcubic-full-agent105.md) says

    P_q(H+e)/P_q(H)=(q-1)/q*(1+J/(q-1)),

where J is the probability that u,v are in the same component induced by their two distinct colors. Each active cross edge a_i b_j with both incident spokes active gives an alternate path of length three. Let A_{ij} be the event that it is bichromatic: color(a_i)=color(v) and color(b_j)=color(u). This implies the connection event. Its probability is at least 1/(q-1)^2 by two common-neighbor same-side identifications. (Conditional on a same-side equality, identify those vertices to obtain exactly the uniform coloring of the contracted bipartite graph.) All such paths have distinct interior vertices as indexed by the cross pattern, though two paths may share one interior vertex.

We also bound conditional intersections. Given A_{ij}, contract a_i with v and b_j with u. A different path sharing an interior vertex requires one new leaf equality. That leaf has at least one duplicate neighbor after contraction (its spoke and the active cross edge to the contracted leaf), so its remaining degree is at most three. In a uniform proper q-coloring, a vertex of degree d, conditional on all other colors, has at least q-d available colors, so probability of equaling a prescribed other color is <=1/(q-d); the same remains true after averaging. Thus the conditional intersection probability is <=1/(q-3).

A disjoint path requires two new leaf equalities. The first has degree at most four, the second loses at least one duplicate neighbor after imposing the first, so the bound is 1/((q-4)(q-3)). If either cross between the old and new paths is active, choose the new leaf with the corresponding duplicate neighbor first; both then have degree at most three, giving 1/(q-3)^2. These bounds use q>=7 and are valid even if the contraction raises degrees at the roots; the newly constrained leaf has not yet been contracted and its degree only decreases.

Let k be the number of active alternate paths, and for each i let c_i be 1 plus the sum of the above conditional intersection bounds against all other paths. If Z counts the bichromatic paths then E[Z^2]<=max_i c_i * E[Z]. Cauchy-Schwarz yields

    J >= Pr(Z>0) >= E[Z]/max_i c_i
      >= k/((q-1)^2 max_i c_i).

For q=7 and the three dense non-complete cross patterns with canonical codes 238,239,255 a stronger estimate is needed. Expose active exterior counts for all leaves belonging to an active path, so their active degrees are bounded above by d_i=1+deg_X(i)+b_i. The padded counts only weaken the estimate. For a shared-path new leaf j, replace 1/(q-3) by 1/(q-d_j+1). For disjoint new leaves a,b, set x=q-d_a+1_{a adjacent to old b in X}, y=q-d_b+1_{b adjacent to old a in X}. The first equality has at least x (or y) colors available, and the second has an additional duplicate neighbor because the new cross edge is active. The conditional intersection is therefore bounded by 1/max(x(y+1),y(x+1)). No other possible duplicate is needed.

With these tighter c_i, use

    Pr(Z>0) = sum_i Pr(A_i) E[1/Z | A_i]
            >= (1/(q-1)^2) sum_i 1/c_i,

by convexity of the reciprocal, and also the two-term Bonferroni bound

    Pr(Z>0) >= sum_i Pr(A_i)(3/2-c_i/2)
             >= (1/(q-1)^2) sum_i (3/2-c_i/2)

when all c_i<=3. Take the maximum of these two lower bounds (omit Bonferroni if any coefficient is negative). These inequalities do not assume independence of coloring events.

For each rank state use the applicable lower J0; if k=0 set J0=0. Then log(1+J/(q-1))>=x-x^2/2 for x=J0/(q-1), since log is monotone and the quadratic bound is valid for nonnegative x. Integrate exactly over rank states by the same beta formula. The coarser estimate needs only X,S; the refined one uses exterior binomial counts for leaves in active paths. Denote the lower integrated log correction by G0(q,C). Its square-ratio gain is at least G(q,C)=1+2G0+2G0^2 <= exp(2G0). The [Python checker](SigmaDegree4Higher105.py) implements both lower estimates in exact rational arithmetic.

## 4. Telescoping and all remaining patterns

For q=7,8,9 let

    E=(q-1)^3(q+1)/(q^3(q-2)),
    Q^2=E^2 q^2/(q^2-1).

The insertion identity and bounds above, summed over all edges and averaged over independent random ranks, give the evaluation ratio bounded below by

    (q^2/(q^2-1))^n E^m
       product_{e} G(q,C_e)/(F(q-1,C_e) F(q+1,C_e)).

Every ordering telescopes to the same final polynomial value, so averaging log inequalities is legitimate. Since m<=2n, a sufficient edgewise inequality is

    (F(q-1,C) F(q+1,C))^2 < Q^2 G(q,C)^2.

For all 25 canonical non-complete cross patterns this holds by exact rational computation at q=7,8,9; the worst ratios of the left to right side (diagnostic decimals only) are respectively 0.9995175674,0.9949277263,0.9928294938. Thus the ratio is strictly >1 for a nonempty graph with at least one edge and no K44 component, since the base factor (q^2/(q^2-1))^(n-m/2)>=1. For edgeless graphs the ratio is (q^2/(q^2-1))^n>1 directly.

The complete pattern C=511 means the eight neighborhood vertices form a saturated K44, hence an entire component. Its chromatic count is N(q,4), and the three strict inequalities are directly checked in Python and Lean. Multiplication over components proves the result for every nonempty graph. No bound is asserted at q=4,5,6.

## Replay

From the dossier (Python 3.10+ and C++17; do not define NDEBUG):

    g++ -O3 -std=c++17 im-results/SigmaDegree4Cover105.cpp -o /tmp/cover105
    python3 im-results/SigmaDegree4Higher105.py /tmp/cover105
    lean im-results/SigmaDegree4Higher105.lean

The Python driver regenerates all exact profile tables, calls the C++ exhaustive state enumerator, integrates and checks all comparisons, and verifies the shifted-polynomial coefficients. [Local stdout](SigmaDegree4Higher105.out) is retained. The two Lean declarations are axiom-free; the analytic graph arguments and local enumeration are not fully Lean-formalized. The prior SigmaSubcubic105.py provides exact polynomial and exponential-bound helpers. This theorem and all new finite computations are author-level pending independent review; priority not comprehensively cleared.
