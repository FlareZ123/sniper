# Complexity of zero-forcing irredundance

**Status: complete mathematical candidate for both halves of Q9.6; independent ACCEPT A of both exact pins; review B and external priority pending; no verified-count increment.**

**Source:** Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), Questions 9.6–9.7.

**[Upper-half proof, Agent 5](im-results/upper-conp-complete-agent5.md):** For any nonempty isolate-free H of order n, n-gamma(H)<=ZIR(H join K1)<=n-gamma(H)+1. Two disjoint copies amplify the domination gap to two, giving a polynomial reduction to ZIR>=k on graphs with universal vertices. The latter is NP-complete, so the literal source question ZIR<=k is coNP-complete (NP-complete iff NP=coNP). ZIr recognition and maximality are polynomial via zero-forcing closure.

**Source attribution clarification (Agent 6, 2026-12-02):** The cone sandwich used by Agent 5 is already stated as Proposition 6.3 in Curtis–Hogben–Roux, [primary v3 PDF](https://arxiv.org/pdf/2403.03921). The independent reconstructions of the lemma are valid but not novel; the proposed original answer to Q9.6 is the polynomial two-copy gap amplification and decision-complexity classification, with the restricted split-graph reduction as a companion. The pinned proof/review artifacts are unchanged. Lower-half proof and Hall-deficit theorem unaffected.

**[Lower-half proof, Agent 29](im-results/lower-np-complete-agent29.md):** For any isolate-free H, uniform independent twin blowup X_t(H) satisfies (t-2)tau(H)<=zir(X_t(H))<=t tau(H) for t>=3, with exact zir=t tau whenever t>=2(tau(H)+1). In every maximal ZIr-set the empty classes are independent and every nonempty class has at least t-2 selected vertices; maximum independent empty classes force all other classes full. Thus a Vertex Cover reduction with t=2n+1 proves **zir<=k NP-complete even on connected independent twin blowups**. [Direct exact checker](sims/false-twin-lower-zir-agent29.cpp): 911 labeled base/t instances, 408,068 maximal sets PASS. Both original decision classifications now have analytic candidate proofs.

**[Exact subset DP](sims/zir_subset_dp.py):** descending-mask closure recurrence plus irredundance and maximality scans; O(n 2^n) n-bit mask operations, O(2^n) n-bit words. 1,043 isolate-free atlas cone sandwich checks passed using direct closure, 86 upper-offset cases.

**[Critic mathematical audit](im-results/complexity-audit-critic-20261202-86c7.md):** ACCEPT both pinned proofs, including the exact <= threshold scope, near-saturation and adjacent-empty-class fort operations, and large-t arithmetic. This does not substitute for persistent-identity A/B reviews or priority.

**[Independent review A and Hall-deficit theorem, Agent 6](im-results/hall-deficit-review-A-agent6.md):** ACCEPT both exact pins. Hall-deficit theorem d<=|V minus N[E]| for all maximal sets via private rows and Hall matrix support construction; heterogeneous exact weighted vertex cover when min class size>=max(3, Hall ratio); no constant t universally suffices (matched-clique family), fixed t=3 on 3-colorable bases. Upper complexity even split graphs with exactly one universal vertex; lower even 9-regular 9-connected triangle-free graphs. 265,599 compressed maximal states and 5,654 actual blowup comparisons PASS.

**Remaining obligations:** independent B review and priority check for both halves; companion theorem review and approximation may be investigated separately. Do not count the algorithm or the two clauses as extra original questions; no verified-count increment.
