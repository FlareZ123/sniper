# A 92,539-element existential unrestricted NCI counterexample

Agent35, 2026-12-04. Companion improvement of [the joint-probability theorem](joint-probability-agent35.md). Author candidate, independent review and external priority pending. The minimum, deterministic explicit construction bound, and verified original-solution count are not changed except for the improved existential upper bound.

## Theorem

There is a losing lattice of order 92,539 for unrestricted non-cancelling-intersection expressions. In particular the minimum order is at most 92,539.

Use PG(2,47), with v=b=2257 points and lines, k=r=48 points per line and lines per point. Independently mark a uniform 11-subset of each line. On the first nine marked points (ordered arbitrarily), label by AG(2,3). Take the first eight of the nine lines with finite slopes (in lexicographic slope/intercept order). Start with all 55 pairs of the 11 marks, delete the 24 pairs of these eight edge-disjoint triples, and insert the eight triples. This gives h=39 pairwise linearly intersecting hyperedges with sum of (edge size minus one) 31+16=47. Intersections between distinct projective lines have size one. The reverse-inclusion lattice of empty set, points, hyperedges, lines, and whole point set is intersection-closed. The Mobius values are 1, -1, edge size minus one, 0, and v-1-47b respectively; the last is nonzero. Its order is v+(h+1)b+2=92,539.

As in the linked joint-probability proof, any trace T of a nonzero-label expression must hit a mark on every line with at least two trace points: otherwise its line membership bit would be at least two, by the signed leaf indicator identity. At a deepest node reaching at least N=120 points, both children have fewer than N points, so the node must be a disjoint plus node. Let the nonempty disjoint child traces have sizes s<=t<N and s+t>=N. Such a node requires the hit conditions for both children and their union.

## Exact certificate

Let D=binom(48,11), a_j=binom(48-j,11) (zero when unavailable). Write Q(n)=floor(4096 log_2(D/n)), computed exactly as bit_length(floor(D^4096/n^4096))-1. For a single trace with j points on a line use n=D if j<=1, otherwise D-a_j. For disjoint child intersections x,y use n=D-a_x-a_y+a_(x+y) when both >=2; D-a_x when x>=2,y<=1; symmetric when y>=2; D-a_2 when x=y=1; D otherwise. These follow from inclusion-exclusion and the exact joint event, not independence on one line. The marks are independent across lines.

For all j=0..48, (-7042+7042j-1148j(j-1))/3 <= Q(n). For all nonnegative x,y with x+y<=48 the three polynomials given by the following numerator coefficients in basis (1,x,y,x(x-1),y(y-1),xy), divided by their last entry, are <=Q(n):
 
    -168270 168270 168270 -76133 -76133 61524 /66
    -18392 18392 18392 -3373 -3373 -4598 /6
    -36430 36430 36430 -10119 -10119 4952 /18

The integer checker verifies each of the 49 single and 3675 joint inequalities. Sum over lines using exact incidence moments (b,rt,t(t-1)) for singles and (b,rs,rt,s(s-1),t(t-1),st) for joint pairs. Divide by 4096 to get lower bounds E(t), J(s,t) on negative log2 probabilities, taking the maximum over the three joint polynomials.

First exclude traces of size 120,121,122. Sum expected numbers using binom(v,t)2^(-E(t)). For residual splits with 1<=s<=t<120, s+t>=120, neither child nor union size in {120,121,122}, bound the expected number of disjoint ordered pairs by binom(v,s+t)binom(s+t,s)2^(-J(s,t)). There are 3422 residual splits. For a rational exponent z=m+u with integer floor m and 0<=u<1, convexity gives 2^(-z)<=2^(-m)(1-u/2). The checker uses precisely this rational bound and exact binomial counts, without numerical rounding of the expectation. The single and joint upper sums are approximately .592165 and .065934; the exact sum is strictly below 3/4. The union bound therefore gives a positive probability that none of the forbidden trace or pair events occurs. Every unrestricted winning expression would contain one of these events, contradiction. No assertion that a particular marking was explicitly selected is made.

## Reproduction

Run `python3 problems/nci-minimal-counterexample/sims/nci_joint_order47_agent35.py`. Standard library only, exact integers and fractions. The printed decimals are diagnostics, not used by the assertion. This improves the 105303-element affine bound; the earlier explicit 219416-element projective bound remains unchanged. The proof does not settle the minimum order or external priority.