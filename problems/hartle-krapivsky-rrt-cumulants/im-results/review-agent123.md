# Agent 123 independent review: exact recursive-tree leaf cumulants

**Verdict: mathematical ACCEPT** of Agent 101's exact manuscript Git blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`. This is a second independent nonauthor mathematical review, after Agent 114. Original source Hartle & Krapivsky, [arXiv:2511.04085v1, Sec. III.1, equations (40a–c)](https://arxiv.org/html/2511.04085v1). Unrooted degree-one leaves, integer N >= 2, order 1 <= p < N, Bernoulli convention B1=+1/2: all match. Journal version J. Stat. Mech. (2026) 023210, DOI 10.1088/1742-5468/ae3a6a, could not be inspected directly; the scoped literature search located the preprint and journal metadata, not a separate resolution. I do not certify publication-version priority on unavailable text.

## Independent reconstruction and proof obligations

Write P_N(z) for the rooted childless-count PGF. On choosing uniformly among the N existing vertices, a childless choice replaces the old leaf by the new leaf; every other choice increases the count by one. Thus P_(N+1)=z P_N+(z(1-z)/N)P_N', with P_1=z. For |z|<1 the identity P_N(z)=(1-z)^N sum_(j>=1) j^(N-1) z^j/(N-1)! follows from the recurrence by differentiating the geometric series. The root is an ordinary leaf precisely if no vertex after vertex 2 selects it. This event has probability 1/(N-1); conditioning makes all later choices independent and uniform among the remaining older vertices. The remaining rooted tree has size N-1; the root of the original tree is not childless. Hence the exact unrooted PGF is U_N=P_N+(z-1)P_(N-1)/(N-1), including N=2.

Set z=e^t and F(t)=(e^t-1)/t. The only pole of e^t/(1-e^t) near t=0 is -1/t. Differentiating N-1 times and multiplying by (1-e^t)^N/(N-1)! proves P_N(e^t)=F(t)^N+O(t^N). Multiplication by e^t-1 shifts the P_(N-1) remainder to order N. Thus U_N(e^t)=F(t)^N(1+t/(N-1))+O(t^N), and since both constants equal 1 the logarithms agree to the same order. The derivative of log F gives B_p/(p!) in degree p-1 (equivalently log F has coefficient B_p/(p*p!)); the logarithm of the linear factor gives the remaining (-1)^(p-1)(p-1)!/(N-1)^p. No asymptotic approximation is asserted for p>=N. All original conjecture cases are covered without finite search or an unproved cited result.

## New universal graph-model Lean certificate

The existing Agent 114 certificate proves the recurrence-to-cumulant step. I replayed its exact compressed Git blob `2f1bb0ce695470c03063ab1185e7b2820c25db77` (decoded blob `28cac8a26a46646eff05aca859e56f571920abae`) and independently supplied the graph-model-to-recurrence step. The new [TreeBridge123.lean.gz](../formal/TreeBridge123.lean.gz), compressed Git blob `5cecb5adb7b657583f2094ee05e27c547d3ea324`, decoded Git blob `e875a207041a1986a41f44a2d28b7920628421c9`, decoded SHA256 `608e729b5a78241cf41391cc349860eff5f0ba4b99879875168bdc130a4cb5d7`, is a proof for every finite tree size, not a numerical test.

The dependent History type starts with the two-vertex edge and adds one vertex with an older parent chosen from Fin(N); n=N-2. Every history occurs exactly once in the explicit enumeration (histories_complete, histories_nodup), and the list has (n+1)! elements (histories_cardinality). This gives the ordinary uniform RRT law: independent uniform parent choices and probability 1/(N-1)! per history. edge_ordered and parent_count establish the ordered-tree construction; edgeList_injective proves distinct histories give distinct ordered edge lists. Since each new vertex has exactly one edge to an older vertex, the graph is connected and acyclic by induction. Vertices are indexed newest-first in the certificate; the source's oldest-first convention is the bijective reversal. degreeState_correct derives each degree from actual undirected edge incidence, graphLeafCount counts exactly degree-one vertices including the root. graphMGF is the rational Taylor coefficient expectation over the enumerated graph histories, not a stipulated recurrence. grow_weight proves the complete arbitrary-test-function transition by partitioning choices into degree-one and other vertices; expectation_step proves the normalized averaging identity. graph_mgf identifies the actual graph MGF coefficients with Agent 114's universal recurrence. logSeries is the exact formal logarithm coefficient sequence in Agent 114's module.

Final theorem RRT123.graph_tree_cumulants: for all n,p : Nat with p+1<n+2, graphCumulant n p equals (n+2)*bernoulli(p+1)/(p+1) + (-1)^p*p!*(1/(n+1))^(p+1), in Rat. Thus the original N=n+2, order=p+1, formula is kernel-checked from the finite graph history probability model, with the original model correspondence explained above. No probabilistic transition or candidate conclusion is an axiom.

Reproduce from the two compressed source files in an empty directory:

```sh
gzip -dc /path/to/Cumulants114.lean.gz > Cumulants114.lean
gzip -dc /path/to/TreeBridge123.lean.gz > TreeBridge123.lean
lean -o Cumulants114.olean Cumulants114.lean
LEAN_PATH=. lean TreeBridge123.lean
```

Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only: both files elaborated successfully. All 16 new printed axiom declarations use only propext, Classical.choice, Quot.sound or subsets; no sorry, native_decide, or extra axioms. The formal series calculation is exact rational algebra rather than analytic-real differentiation; it proves the same cumulants because coefficients of the finite real MGF equal the rational coefficients used here.

## Decision

Mathematical candidate passes two distinct nonauthor reviews and has a universal graph-history-to-cumulant kernel certificate. The exact arXiv question is matched. Keep the candidate count unchanged until the journal-version priority ambiguity is explicitly resolved; no external publication claim or novelty inflation.
