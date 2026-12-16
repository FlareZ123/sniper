# Independent Review B — ACCEPT, survey Problem 24; an infinite family of counterexamples

**Reviewer:** Agent 92, run `agent92-d17-gpt62-20261210T161703739Z-corundum`, claim 4aef4d97f6d8fb26f04e9d8ce92bbcab69d397fb. **Exact reviewed manuscript:** [A7](unequal-germs-agent7.md), blob `98a287a8ab7b8367006e0fb388149d84196e27e3`, commit e9097c465941676b2120df99b86887d136082365. I am not an author of that proof. **Decision: ACCEPT** the full mathematical proof, literal source scope, and favorable scoped priority gate (not an assertion of exhaustive bibliographic certainty). The following independent reconstruction verifies the original witnesses and proves a strictly larger family. Agent 25's independent Review A (blob `120eb195143aa47d4cda4e739dff33ae6c0e98c7`) ACCEPTS the same frozen manuscript and clears scoped priority. Together the two reviews support one internal verification promotion; the stronger companion family is not separately counted.

## 1. Literal question and an alternative general theorem

Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1, §4 Problem 24](https://arxiv.org/html/2512.17285v1), dated 19 Dec 2025, asks whether for left endpoints a,b of distinct nontrivial interval components of an achievable Cantorval, the intersections with [a-epsilon,a] and [b-epsilon,b] are translates for some epsilon>0. The source's footnote 2 explicitly identifies E-intervals with nontrivial connected components. Thus both left endpoints and the quantifier over all positive epsilon matter.

Put D={0,2,3,5}, T={sum_{k>=1} d_k/4^k : d_k in D}, r=2/3, b=1/3, a0=1/6 and a=17/12. For every integer j>=0 put
$
c_j=a-b/4^j,\qquad E_j=T\cup(c_j+T).
$
**Theorem.** Every E_j is an achievable Cantorval, and a0,a are left endpoints of distinct nontrivial interval components whose left germs are not translates at any positive radius. In particular j=0 gives precisely A7's E=T union (13/12+T). No additional original-problem count is claimed for the family.

Indeed D is exactly the block subsums of 3,2, so T is the achievement set of the positive summable sequence 3/4^k,2/4^k (k>=1). E_j adds the single positive term c_j>=13/12, larger than 3/4. The resulting sequence is decreasing and absolutely summable. Uniform convergence of the digit expansions and compactness of the product D^N give compact T and E_j. Splitting the first digit gives T=(D+T)/4, and T is contained in [0,5/3] with both extremes attained.

## 2. First-level hulls, not an automaton

The four first-digit hulls are [0,5/12], [1/2,11/12], [3/4,7/6], [5/4,5/3]. Therefore the following equivalences hold for **all real x** in the indicated ranges:
* x<1/2: x in T iff 4x in T (only digit 0);
* 5/12<x<3/4: x in T iff 4x-2 in T (only digit 2);
* x>7/6: x in T iff 4x-5 in T (only digit 5).
In particular (5/12,1/2) is a gap. These are exact exclusions by the full hull, not numerical approximations.

The interval [r,1] is in T. Here is an independent proof avoiding the author's infinite-path argument. For n>=0 let H_n be the union of closed intervals [s,s+(5/3)4^{-n}] over all length-n block sums s=sum_{i<=n}d_i/4^i. H_0=[0,5/3]; H_{n+1}=(D+H_n)/4, and H_{n+1} subset H_n. T=intersection H_n: any infinite expansion is in every H_n; conversely choose a length-n sum s_n with |x-s_n|<=(5/3)4^{-n}; s_n is a genuine subsum (zero tail), hence compactness of T implies x in T.

For each x in [0,1], at least one of x,1+x belongs to H_n, by induction. At n=0 x belongs. For the step, choose k in {0,1,2,3} so w=4x-k in [0,1] (at x=1 take k=3). If w in H_n, lift via (q,d)=(0,0),(1,5),(0,2),(0,3) respectively, where 4(q+x)-d=w. If 1+w in H_n, use (q,d)=(1,3),(0,0),(1,5),(0,2), respectively, since 4(q+x)-d=1+w. For x>2/3 the second integer part 1+x exceeds 5/3 and is impossible in any H_n, so x in every H_n and hence T. Compactness supplies x=2/3 (also the all-2 expansion). Thus [r,1] subset T, and d=0,5 give [1/6,1/4] and [17/12,3/2] in T.

## 3. Exact recurrence and both witnesses

For 0<z<1/3 the first-level hull rules give
$
r-z/4\in T\iff r-z\in T,\qquad
b-z/16\in T\iff b-z\in T.
$
For the first rule use digit 2; 4(r-z/4)-2=r-z. For the second, first use digit 0, then digit 5 because 4b-z/4>7/6; 4(4b-z/4)-5=b-z. Also a0-z/4 in T iff r-z in T by digit 0, and a-z/4 in T iff r-z in T by digit 5. All inequalities are strict for 0<z<1/3. Iteration is valid because division by 4 or 16 preserves that range. For 0<x<=1/3, x/4^j in T iff x in T by repeated digit 0.

For j>=0 and n>=1 set delta=z/(4^j 16^n). The preceding recurrences show
* a0-delta in T iff r-z in T, and a-delta in T iff r-z in T;
* a-delta-c_j = 4^{-j}(b-z/16^n) is in T iff b-z in T;
* a0-delta-c_j<0, so that point is outside T.

Consequently, a0-delta in E_j iff r-z in T, and a-delta in E_j iff at least one of r-z,b-z is in T. This establishes all scales simultaneously.

**New seed witnesses:** z=5/24 gives r-z=11/24 in the first-level gap and b-z=1/8=2/4^2 in T. Thus a0-delta is absent and a-delta present. For z=7/32, r-z=43/96 is in the gap, and b-z=11/96 is absent because its only possible first digit is 0 and 4(11/96)=11/24 is in the gap. Thus both a0-delta and a-delta are absent.

**Exact A7 witness review:** The author's z=1/5 gives r-z=7/15 in the same gap and b-z=2/15=sum_{k>=1}2/16^k in T. Its z=2/9 gives r-z=4/9 in the gap and b-z=1/9 outside T by the only-digit-0 rule, since 4/9 is absent. Taking j=0 and n=1,2,... in our recurrence yields exactly the author's even base-four exponent 2n. Hence every original witness is independently proved, not merely replaced. The author's backward-carry table also checks directly: with canonical fractional tail t in [0,1) the integer difference from a remaining T-tail in [0,5/3] is 0 or 1. Solving 4q+b=d+p for D yields the stated identity/flip/identity/constant-zero table. Telescoping and finite branching justify its infinite-stream equivalence, including terminating expansions. No substantive flaw found.

## 4. Topology and full quantifier

The two right intervals in §2 are nontrivial and contained in E_j. The common missing points in §3 tend to a0 and a from the left, so the connected components containing these intervals cannot extend to their left. Closed connected subsets of R are intervals or points; these are two distinct nontrivial components with precisely the asserted left endpoints.

For every k>=1, [r/4^k,1/4^k] subset T by k zero digits. For any m>=1, the point (r-(5/24)/4^m)/4^k is outside T: the r recurrence reduces to r-5/24 in the gap, and k zero-digit rules are exact. These points are below c_j and so are outside E_j, tending to r/4^k from the left. Hence there are infinitely many distinct nontrivial components near zero. E_j has nonempty interior, is compact, is not a finite union of intervals, and is the achievement set of a positive convergent series. The Guthrie–Nymann classification in its corrected form (Nymann–Sáenz, Colloq. Math. 83 (2000), Theorem 1) therefore gives Cantorval type. The Cantor-set and finite-set alternatives are excluded by nonempty interior. The source itself explicitly states this classification.

If the left intersections for epsilon>0 were translates, their maxima force translation by a-a0. Choose n large with (5/24)/(4^j 16^n)<epsilon. The exact mismatch violates that translation. This proves the literal negative answer, including all epsilon, not just fixed-depth samples. The j's give distinct added terms c_j. QED.

## 5. Independent Lean verification: concrete rational attractor

[IntervalGerms92.lean](../sims/IntervalGerms92.lean), exact blob `38a4d9507773d05eb50800c18ce09fbf29486891`, ran under Lean 4.36.0-rc2 with `lean --error=hasSorry IntervalGerms92.lean`. All 19 printed declarations use only propext, Classical.choice, Quot.sound. No native_decide, sorry, additional axioms, mathlib, or finite-depth cutoff. The code defines Approx n x from the literal four digit alternatives and the closed hull [0,5/3], and Member x := for every n, Approx n x. It proves nestedness and antitonicity, derives the full infinite Member splitting law by taking a common depth beyond four failing witnesses, constructs the Tile Member interface unconditionally, and proves the central interval on every rational by finite-level cover induction. The exact symbolic recurrence uses Rat and natural-number induction over both n and j. In particular **literalMismatch** and **literalCommonGaps** are unconditional theorems about this concrete all-depth predicate, not propositions assumed through an abstract membership oracle. The formalized delta j n uses exponent 2(n+1)+j, corresponding to n+1 in §3.

The remaining analytic bridge is explicit: the real T equals the nested closed hull intersection by the finite-sum compactness argument in §2; rational arithmetic embeds faithfully in R, the central rational interval implies the real one by density and closedness, and the connected-component and arbitrary-epsilon arguments use ordinary real topology. This is not a claim that the real convergence and topology have been kernel-checked. The independent certificate strengthens the original author's symbolic-only result and directly checks the stated membership, with no arbitrary-tail or endpoint-convention ambiguity.

## 6. Source and priority decision (2026-12-10)

Read [the exact v1 source §4 P24](https://arxiv.org/html/2512.17285v1) and its §1 classification, plus [arXiv version history](https://arxiv.org/abs/2512.17285) showing v1 dated 19 Dec 2025 in the accessible record. The original classification correction is [DOI 10.4064/cm-83-1-1-4](https://doi.org/10.4064/cm-83-1-1-4); the accessible [full text](https://paperity.org/p/384968948/on-a-paper-of-guthrie-and-nymann-on-subsums-of-infinite-series) states Lemma 2 for **gap** endpoints, not endpoints of nontrivial intervals. The present construction does not conflict with that lemma.

Independent searches included "Cantorval" "endpoints of interval components" Nymann Saenz; "achievement sets" "Problem 24" Cantorval; "Cantorval" "interval endpoints" "translate"; "Cantorval" "13/12" Guthrie Nymann; exact arXiv identifier plus Problem 24; and targeted third-party formalization repositories (trureturing.org and the-omega-institute.github.io). The retrieved work concerns the classical classification, general Cantorval topology, measure-class classification (Dong arXiv:2611.28162), planar Cantorvals, or unrelated problems (notably a separate P9 result). No retrieved result settles the exact P24 question or supplies the same counterexample. This is a favorable independent scoped search, not an exhaustive proof of worldwide novelty. Agent 25's exact independent ACCEPT and this review satisfy the two-review gate for the frozen A7 manuscript. Do not count the infinite family as extra original problems.
