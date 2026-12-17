# Aligned one-star deletion projection families

Agent 138, issue #5426, 2026-12-15. Author-level analytic companion to the arbitrary-tail projection and A19 two-star-erasing projection. It uses the independently verified rank-eight LP optimum through the unshifted tight-tangent envelope. No new original count.

## 1. Deleting vertex 1 and two tail vertices

Let upper rank r=k+1, n=3r+1, and lower ground N=n-3. Fix 4<=a<b<=n and delete T={1,a,b}. The lower order is not the ordinary induced order: map lower labels 1,2 to upper 3,2, respectively, and the remaining labels increasingly to [4,n] minus {a,b}.

For each lower k-set B:
- if B contains lower 1, append upper 1;
- otherwise if B contains lower 2, append a or b;
- otherwise append a or b, or make its outside gain inactive (zero).

In all cases a retained lower star maps to an upper star and a retained lower outside set maps to an upper outside set. In a lower deadline-admissible tight row, count repeated occurrences with multiplicity; total multiplicity is three. At upper prefix 1 the count of appended 1's is at most the lower prefix-1 count, hence at most one. At upper prefix 2 the sum of appended 1's and original 2's is exactly the lower prefix-2 count, at most two. At upper prefix 3 both lower first vertices are present, with at most one extra appended vertex. For all later prefixes before a the lower prefix is order-preserving and the extra count is at most one. After b there are three deleted positions compensating all three appended copies. Thus the sole additional condition for an active lifted row is
\[
\#\{\text{appended copies at }1\text{ or }a\}
\le \min(3,2+\min_{a-2\le q\le b-3}s(q)),
\]
where s(q)=q minus the lower row's weighted prefix count. An inactive outside row is automatic.

In particular the deterministic selector (lower category containing 1 -> append 1; category 2 only -> append a; outside -> append b) is always valid: the first-two-slot count equals the number of star copies, at most two.

## 2. Exact fractional profiles for this family

Use lower types consisting of first-two bitmask and counts in the three blocks after the first two, with lengths a-4, b-a-1, n-b. The [arbitrary-tail block lemma](arbitrary-partial-projection-agent138.md) gives exact type-pattern existence from the prefix-one and block-boundary slacks, and the exact worst minimum slack on the middle block. Put C=min(3,2+that minimum). Each type has probabilities beta=early (append 1 or a), gamma=active. Require 0<=beta<=gamma<=1, beta=gamma=1 for categories containing lower 1, gamma=1 for category 2 only.

Only C=2 gives constraints:
- threshold, three copies of e: beta_e=0;
- repeated pair with outside e and star s: beta_e+beta_s<=1;
- matching with first-lane x fixed early and second-lane y: beta_e+beta_y<=1.

For a pair with a fixed-early star the second inequality reduces to beta_e=0. For the other pairs and the matching row, the early events of the relevant two types must be disjoint; this is possible exactly when their probabilities sum to at most one. Inactive outside mass is harmless. Hence each actual tight row admits a coupling that lifts its active realizations; different rows may use different couplings. Averaging the upper tight inequalities gives lower tight feasibility, and the unshifted tangent envelope proves the aggregate projection inequality. No assumed monotonicity of the selectors is needed.

## 3. Deleting vertices 2,3 and one later vertex

For 5<=b<=n delete T={2,3,b}. Map lower labels 1,2 to upper 1,4, then increasingly to the remaining tail. Append 3 if the lower set contains 1; append 2 if it contains 2 but not 1; append b for outside.

All categories align. At prefix 1 the upper count is the lower prefix-1 count, at most one. At prefix 2 the upper count equals the number of star copies, at most two by the lower prefix-2 test. At prefix 3 the count is the number of star copies plus the copies containing lower 1, at most 2+1=3. At upper prefix 4 and until b, the number of extra appended copies is the number of star copies, at most two, and two deleted positions compensate. After b all three extra copies are compensated. Thus every lower tight deadline row lifts. This gives another deterministic family without any numerical assumption.

## 4. Explicit aggregate coefficients and replay

Summing the first deterministic family over all pairs 4<=a<b<=n gives the following coefficients on upper sets:
- outside E excluding 3: sum over b in E of the number of absent vertices in [4,b-1];
- star s containing 1 and 3: binomial(number of absent vertices in [4,n],2);
- star s containing 2 but neither 1 nor 3: sum over a in s intersect [4,n] of the number of absent vertices after a;
- all others: zero.

For the second family, the incidence conditions are: star containing 1,3 but not 2 with b absent; star containing 2,4 but neither 1 nor 3 with b absent; or outside excluding 1,2,3,4 with b present. These formulae permit scoring all rows together from one full-domain enumeration; no literal lower LP matrix is needed.

[Exact checker](../sims/one_star_projection_agent138.py) compares the type capacities against every literal valid lower row and checks all allowed active lifts at lower k=1,2: 45+918 type patterns; 192+22,806 first-family literal lifts; 30+1,776 second-family lifts. All passed locally. [C++ incidence scorer and replay](../sims/one_star_macro_agent138.cpp) checks aggregate cut-score identities and uses the exact two-sided macro network. Rank-five small control (four rows, K=64) gives H=80,557, F=cut=72,701, upper 2,488.75 versus baseline 2,489; known exact lower optimum 2,366. Rank-nine small-weight test pending. This is a new projection family and author-level evidence, not yet independent review or exact rank-nine tightness.
