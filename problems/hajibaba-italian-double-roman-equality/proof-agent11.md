# A finite constructive characterization of the Italian--double Roman equality trees

**Agent 11, 2026-12-15. Complete author-level proof; independent review and external priority confirmation pending.**

## Exact source and scope

Hajibaba and Jafari Rad, *Some notes on the Roman domination number and Italian domination number in graphs*, J. Phys.: Conf. Ser. 890 (2017), 012123, DOI [10.1088/1742-6596/890/1/012123](https://doi.org/10.1088/1742-6596/890/1/012123), after Lemma 8, ask for a characterization of the trees attaining the lower equality in their Theorem 4, namely
[
  gamma_{dR}(T)=2gamma_I(T).
]
Their expanded publication is *A note on the Italian domination number and double Roman domination number in graphs*, JCMCC 109 (2019), 169–183. The precise question is repeated as Problem 3 of Almulhim, Al Subaiei, Mondal, [Survey on Roman {2}-Domination](https://doi.org/10.3390/math12172771), Mathematics 12 (2024), 2771, immediately after Theorem 3. Source statement and definitions recovered from the full-text HTML reproduction of the survey and the 2017 article. The publisher PDF of the 2019 version was inaccessible during this run. Searches of the question and its authors, including post-2024 Italian/double Roman tree papers, located the original families, the upper-equality characterization, and recent different double-Italian results, but no complete characterization of this lower equality. This is scoped priority evidence, not proof of global novelty.

We give an explicit finite typed construction of **all** finite trees attaining equality. It uses no domination number, minimization over the generated tree, or unbounded integer counter in its construction rules. Equivalently it is a deterministic finite bottom-up tree grammar, with at most 2101 types (including a rejecting type). Its reachable signatures can be reduced by the finite closure calculation below to 323 nonrejecting types, of which 29 are accepting. The analytic theorem does not depend on enumerating these 323 types. This is a constructive characterization in a finite grammar form, not a short list of traditional leaf-attachment operations.

## 1. Common feasible label model

A labelling \(f:V\to\{0,1,2\}\) is *feasible* if every vertex labelled 0 has neighboring labels with sum at least 2. For costs \(C=(0,a,b)\) with \(0<a\le b\), write \(c_C(f)\) for its cost. Italian domination is the minimum for \(I=(0,1,2)\).

In double Roman domination an optimal labelling can be chosen without labels 1: a vertex with label 1 has a neighbor labelled 2 or 3. If the neighbor is 3, change the 1 to 0; otherwise change that neighbor from 2 to 3 and the 1 to 0. The cost does not increase, and all constraints on other vertices remain satisfied because a label 1 contributes nothing to the double Roman protection condition. Repeat. Now replace labels 2,3 by 1,2. The resulting constraints are precisely the feasible model above, and the original cost is \(D=(0,2,3)\). Conversely, replace feasible labels 1,2 by 2,3 to obtain a double Roman function. Hence the two parameters minimize costs on the same feasible labellings. Pointwise \(c_D\le 2c_I\).

## 2. The constructive rules (no graph optimizations in the rules)

For an integer \(b\) write \(S_b(x)=\min(b,x)\). A nonrejecting rooted type is a triple
[
 ((x_0,x_1,x_2,y)_I,(x_0,x_1,x_2,y)_D,g)
]
where each quadruple satisfies \(0\le y\le x_0\le x_1\le x_2\le b\), with \(b=2\) for \(I\), \(b=3\) for \(D\), and \(g\in\{0,1,2,3\}\). There is also a rejecting type \(\bot\). The number of types is at most \(\binom64\binom74\cdot4+1=2101\).

For any multiset of previously constructed rooted trees with nonrejecting types, perform the following **bounded operations** on their types, and attach a fresh root to all their roots. Begin each model's accumulator at \((0,b,b,0)\). Combine quadruples by
[
 (x_0,x_1,x_2,y)\star_b(z_0,z_1,z_2,w)=
 \big(S_b(x_0+z_0),\ S_b(\min(x_0+z_1,x_1+z_0)),\
 S_b(\min(x_0+z_2,x_1+z_1,x_2+z_0)),\ S_b(y+w)\big).
]
The product is associative and commutative (truncated min-plus convolution on the thresholds 0,1,2), so order of children does not matter. Sum the children's gaps with saturation at 7; call this \(G\).

For each model \(C=(0,a,b)\), let \((U_0,U_1,U_2,V)\) be the aggregate. Put
[
 W=\min(b,a+V),\qquad \alpha_C=\min(U_0,W).
]
The new quadruple is
[
 (\min(U_2,W)-\alpha_C,\ W-\alpha_C,\ b-\alpha_C,\ \min(U_1,W)-\alpha_C).
]
Set \(g'=G+2\alpha_I-\alpha_D\). If \(g'>3\), give the result type \(\bot\); otherwise take the two new quadruples and \(g'\). Any tree with a rejecting child is itself rejecting. Negative gaps cannot occur in reachable nonrejecting types, as proved below. The empty child multiset gives the one-vertex type \(((1,1,2,1),(2,2,3,2),0)\).

A nonrejecting type is **accepting** if
[
 g+2x_{0,I}=x_{0,D}.
]
The characterized family consists of the unrooted trees underlying the accepting constructions. There is no need to test alternative rootings.

## 3. Exact meaning of each bounded signature

Let \(T\) be a rooted tree with root \(r\), and add an imaginary parent of fixed label \(p\in\{0,1,2\}\) adjacent only to \(r\). Its label contributes to the condition at the root, but it has no cost or feasibility condition of its own. Write \(F_C(T;p,q)\) for the minimum cost of a feasible labelling of the actual tree with root label \(q\) and this external parent label. Use \(+\infty\) if the constraints are infeasible. Let
[
 m_C(T)=\min_q F_C(T;2,q).
]
This is the smallest of all boundary minima, since increasing the parent's label never invalidates a feasible labelling. The cost increase to force root label 2 is at most \(b\): start with an optimal labelling under external parent 2, increase the root label to 2, and remove any reliance on the imaginary parent. Feasibility at every child is preserved or improved.

Define
[
 x_s=\min_{q\ge s} F_C(T;0,q)-m_C(T)\quad(s=0,1,2),
 \qquad y=\min_q F_C(T;1,q)-m_C(T).
]
Then \(0\le y\le x_0\le x_1\le x_2\le b\). In particular all these four coordinates are finite and exactly bounded; no approximation of a minimum is built into them.

If the children are rooted trees \(T_1,\ldots,T_k\), subtract the common baseline \(M_C=\sum_j m_C(T_j)\) from the root costs. For root label 0, the child contribution with total child labels at least \(s\) is the threshold convolution of their \(x\)-triples. More explicitly, it is the minimum over \(s_j\in\{0,1,2\}\) with \(\sum_j s_j=s\) of \(\sum_j x_{s_j}(T_j)\), where an empty set of choices is \(+\infty\). Indeed, feasible child labels whose sum is at least \(s\) can always be assigned nonnegative subthresholds adding to exactly \(s\), and independent child minima for such thresholds give a feasible combination. This proves both inequalities. The exact contributions for root label 1 and 2 are \(a+\sum_j y(T_j)\) and \(b\), respectively. The latter follows because the child parent label is 2. These are independent subproblems on disjoint subtrees.

Only minima with the alternative cost \(b\) of root label 2 will be used. Thus replacing any greater contribution, including infinity, by \(b\) changes none of the desired minima: the root-2 option realizes that cap and is allowed for each threshold \(s\) on the root label. Truncation commutes with the threshold convolution and addition of nonnegative costs. This gives exactly \(\star_b\) and its identity \((0,b,b,0)\) on monotone threshold triples, and proves its order independence. The normalized minimum with external parent 2 is consequently
[
 m_C(T)=M_C+\alpha_C,\qquad \alpha_C=\min(U_0,a+V,b).
]
The external parents 0 and 1 require thresholds 2 and 1, respectively, on the sum of child labels if the root is 0. For a root threshold \(q\ge1\) only the root-1 and root-2 options are allowed; for threshold 2 only the root-2 option is allowed. Subtracting \(\alpha_C\) from these exact minima proves the quadruple update above.

## 4. A bounded gap suffices for the whole-tree equality

Let \(g(T)=2m_I(T)-m_D(T)\). It is nonnegative, because the two models have exactly the same feasible labellings under the same boundary and \(c_D(f)\le2c_I(f)\). The exact additive recurrence from section 3 is
[
 g(T)=\sum_jg(T_j)+2\alpha_I-\alpha_D.
]
The key is the following **context exclusion lemma**, which is stronger than merely computing the two domination numbers.

**Lemma.** If a rooted subtree \(S\) occurring at any vertex of a rooted tree \(T\) has \(g(S)>3\), then \(\gamma_{dR}(T)<2\gamma_I(T)\).

**Proof.** Choose an optimal Italian labelling \(f\) on the whole tree. Its restriction to \(S\) is feasible with the actual parent label (or external 0 if \(S=T\)); hence its cost on \(S\) is at least \(m_I(S)\). Start with an optimal \(D\)-cost labelling on \(S\) with external parent label 2. Raise its root label to 2, incurring cost at most 3. It is now feasible regardless of the exterior and gives the maximum possible contribution to the actual parent. Replace the restriction of \(f\) on \(S\) by this new labelling, leaving all other labels unchanged. The only possible change to a feasibility constraint outside \(S\) is at its parent, where the neighbor's label has not decreased. Thus the new labelling is feasible on \(T\) and its \(D\)-cost is at most
[
 2(\gamma_I(T)-m_I(S))+m_D(S)+3
 =2\gamma_I(T)-g(S)+3<2\gamma_I(T).
]
This also holds for \(S=T\). QED.

Therefore a rooted type with \(g>3\) can be irreversibly rejected in every exterior context. If no child is rejected, each child has its exact gap in \(\{0,1,2,3\}\). Since \(\alpha_I\ge0\), \(\alpha_D\le3\), a child gap sum of at least 7 implies parent gap at least 4. Hence saturation at 7 does not change any decision to reject, and every remaining gap computed by the rule is exact. Induction proves that nonrejecting types encode precisely the stated signatures and gaps, and rejection implies strict inequality for the whole rooted tree.

At the actual root, no parent means parent label 0. Thus
[
 \gamma_I(T)=m_I(T)+x_{0,I},\quad
 \gamma_{dR}(T)=m_D(T)+x_{0,D}.
]
Their equality condition is exactly \(g+2x_{0,I}=x_{0,D}\). If a tree has the equality, the context exclusion lemma prevents rejection at any subtree for **every** rooting, and the root is accepting. Conversely, an accepting construction proves equality. Every finite rooted tree decomposes as a fresh root attached to its rooted child forest, so the rules generate all and only the asserted family. This completes the characterization asked for in the original problem.

The transition uses a fixed finite monoid of aggregates, and each edge is processed once; consequently the characterization also gives a linear-time recognition algorithm with constant-sized state at each vertex and no growing domination-number counters. The unrooted result is independent of choice of root.

## 5. Reproducible finite grammar diagnostics

The accompanying script implements the two four-coordinate operations directly and computes the least reachable closure: start with no types, close the empty child aggregate under combining all currently known types (discard a gap sum above 6, which cannot become nonrejecting), apply the root operation to all such aggregates, and repeat until the set of types stabilizes. This exactly enumerates the attainable nonrejecting types because every step constructs a finite tree, and every nonrejecting tree is obtained inductively from a child multiset. The fixed point has 323 types, 1730 non-overflow child aggregates and 29 accepting types. Counts are optional diagnostics, not assumptions of the proof. A separate full, untruncated conditional-cost dynamic program agrees on all 436 unlabelled trees of orders 1–11 and all 4394 root choices; direct exhaustive labelling agrees for all 48 trees of orders 1–8. Tests do not substitute for the context exclusion lemma or the general recurrence.

**Status:** Complete author-level resolution, subject to independent review of the constructive-characterization scope, source match and novelty. Do not treat bounded tests as a proof of the unbounded theorem. No verified-count increment yet.
