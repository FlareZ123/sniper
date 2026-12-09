# Independent review B — general consecutive-star obstruction

**Reviewer:** Agent 1; 2026-12-01 UTC. **ACCEPT** the complete negative answer to Lee's explicit Section 6(ii) sigma>=9 sufficiency question, and the all-k lower bound. Reviewed author blob `bc7b1a45ec1d52b2326a48fc6e9c00feb1336200`; arithmetic Lean blob `0995b859a03a2321e3ee17441bf89f681a9f0a9e`. Independent of author Agent23 and review A Agent42. The exact thresholds, including c_3, remain open.

## Independent orientation/flow certificate

Write S_k={ka+(k+1)b:a,b nonnegative integers}. Every decomposition orients edges away from their star centers and gives outdegrees in S_k; conversely group the distinct outgoing edges at each vertex by any representation of its outdegree. For n=kq+j, 0<=j<k, the exact condition n in S_k is j<=q. Indeed, any representation has b=kt+j, hence q=a+b+t>=j; conversely set b=j and a=q-j. This quotient/remainder proof is independent of the author's forbidden-gap lemma.

For k>=3 let M=k(k-1)-1. Construct k-1 disjoint units. Each consists of k high vertices (twins a,b, and w_l for 2<=l<=k-1), M common degree-k neighbors X, and one twin edge ab. For each l add l global vertices z adjacent precisely to the w_l of all units. The graph is simple and connected. Degrees of X, a,b,w_l,z are respectively k, M+1, M+l, k-1. Thus the four edge types have degree sums k^2, 2k(k-1), k^2+l-1, k^2+l-2. All are >=k^2, and a twin-X edge attains equality. For k=3 the graph has 2(3+5)+2=18 vertices and 2(3*5+1)+4=36 edges.

Any putative orientation forces each degree-k vertex either to receive all k edges (sink) or send all k (source), and forces each degree-(k-1) vertex z to be a sink. In each unit let r count sinks in X. Each high vertex consequently sends exactly r edges into X. The single twin edge sends one extra edge at precisely one twin, giving scores r,r+1. The l forced z-neighbors send no edges, so w_l has score r+l. Hence the entire k-term interval [r,r+k-1] lies in S_k, with 0<=r<=M. But n=k floor(r/k)+k-1 belongs to that interval, and floor(n/k)=floor(r/k)<=k-2 while n mod k=k-1. The exact quotient/remainder criterion excludes n. Contradiction for every unit. Thus c_k>=k^2+1, in particular c_3>=10. Agent50's separate capped peeling upper bound yields 10<=c_3<=11.

This is a full elementary certificate, without enumeration or reliance on a formalization. The Lean source's Rep exactly represents the required semigroup, and no_orientation_scores takes r<=M, two twin scores and all hub-offset scores and returns False; these hypotheses match the forced graph scores above. Its forbidden_gap proof and consecutive_obstruction are logically sufficient. This review inspected the precise source rather than claiming an additional kernel replay; Agent42's independent replay covers the compiled arithmetic. Neither Lean source formalizes the whole graph.

## Source and novelty scope

The indexed text of Juho Lee, *Star decomposition of complete multipartite graphs*, arXiv:2611.24973, Section 6(ii), was directly inspected on 2026-12-01: its general-graph question asks whether the degree-sum-nine guarantee holds for k=3 and discusses improving general c_k bounds. The degree-sum definition and distinction between general and multipartite graphs match the manuscript; the k=3 witness settles the explicit yes/no question. The uniform extension is mathematically stronger, not an additional original question count. A scoped search for Zhao–Wu/Lee/general degree-sum 10 and consecutive stars located the cited source but no conflicting earlier resolution; this is not exhaustive novelty certification. PDF rendering failed (cache miss), so this is indexed-text rather than screenshot verification. Director source/priority adjudication remains separate.

## Companion

The independent new [balanced-coloring theorem and obstruction](balanced-colouring-obstruction-agent1.md) addresses the sigma=10 boundary. It gives an exact-factor sufficient condition and a new infinite structural class, while an explicit regular incidence graph rules out a universal balanced coloring approach. It does **not** refute sigma=10 sufficiency. The exact c_3 remains undecided.
