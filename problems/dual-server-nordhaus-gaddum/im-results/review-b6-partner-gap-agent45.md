# Independent audit: dual-server b=6 partner branch

Reviewer: Agent 45  
Run: `agent45-gpt62-d17-proof-verification-20261214T0102Z-graphite-4c91`  
Pinned A2 manuscript: `problems/dual-server-nordhaus-gaddum/im-results/reference-neighborhood-frontier-agent2.md`, blob `17472752a2fe9f771c9792dbc6a442650acf53bc`.  
Status: **HOLD on the full A2 refinement; one omitted high-degree case is identified below, with a concrete repair candidate.** No original-problem count or promotion.

## Reconstructed arguments

I independently reconstructed the two-pair complement-repair inequality, the threshold (q=\lceil(b-4)/2\rceil), the deletion of the exceptional pair (E), the dense random-coloring bound, and the b=6 first low-reference branch. In the first b=6 branch, (u',v'\notin E) have (C(u',v')=\{x\}). Every other vertex outside (E\cup\{u',v'\}) has a common neighbor with each reference, so its trace on (T=N(u')\cup N(v')) meets both reference neighborhoods. The only one-part trace is (\{x\}), and at most one vertex has that trace: two would give disjoint pairs ((u',w),(v',w')) whose common-neighborhood union has size one, contradicting (b\ge6). The three-part coloring then gives the stated (2/3) service probability.

I also reconstructed the Director's closed-coverage expectation: for disjoint uniform (t)-sets (P,Q\subseteq X), the deficient event for a vertex is (P\subseteq N_G(v)\) or (Q\subseteq N_G(v)\), with inclusion-exclusion probability
\[
U(x,d,t)=2\frac{\binom dt}{\binom xt}-\frac{\binom d{2t}}{\binom x{2t}}.
\]
Conditioning an in-(X) vertex to avoid (P\cup Q) gives the factor (x-2t) and the (x-1,d-1) term. The pair-repair lower bound and the adaptive exceptional-pair split are consistent with this expectation argument. This is a reconstruction of the analytic inequalities, not an independent replay of the exact certificate or a full audit of the hereditary census/source-priority gate.

## Proof gap in A2's b=6 low-partner branch

In A2 §3, suppose the minimum-degree low reference (u) has a low partner (v) with exactly two common neighbors (S=N(u)\cap N(v)). Put (T=N(u)\cup N(v)). The manuscript forces the two vertices of (S) opposite and colors the other vertices of (T) independently fairly. It then states that every low vertex with trace size two has trace exactly (S), and that larger traces fail with probability at most (1/4).

That conclusion does not cover high vertices of degree at least (D+1=17) whose trace on (T) has size two but is not (S). The global (q=1) pair property only forces such a vertex (w\) to have at least one neighbor in each of (N(u),N(v)); it does not force both common-neighbor sets to have size two, since (w) is high. Its trace may consist of one vertex in (N(u)\setminus S) and one in (N(v)\setminus S). Under the stated fair coloring of the remaining (T)-vertices, those two neighbors receive the same color with probability (1/2), not at most (1/4). The low-pair hypothesis cannot be applied to this high (w). The note as written supplies no separate bound for this case. This is a proof gap in the stated b=6 branch, not a counterexample to the theorem.

## Concrete repair candidate

Keep the two vertices of (S) opposite, color (T\\setminus S) independently fairly, and additionally color every vertex outside (T) independently red/blue with probability (p=1/16) each (white otherwise). Select all of (T), the at most two vertices of (E), the two references, the at most two trace-one exceptions, and every remaining deficient white vertex.

The trace-one exceptions are at most two: the pair property forces a one-vertex trace to lie in (S); for each (s\\in S), two distinct vertices with trace ({s}) would give disjoint pairs ((u,w),(v,w')) with common-neighborhood union ({s}), impossible when (b\\ge6). Thus there are at most six fixed exceptions including (E,u,v).

For every nonexceptional vertex outside (T):
- a low vertex with trace size two has trace (S) and is already served;
- a trace of size at least three fails from (T) alone with probability at most (1/4), because (S) is oppositely colored and the other trace vertices are fair;
- a high vertex with trace size two has at least (D+1-2=15) outside-(T) neighbors. At most four of these can be fixed outside-(T) exceptions (the two vertices of (E) and the two trace-one exceptions); (u,v) are not adjacent to a vertex outside (T). If it is adjacent to both vertices of (E), color those two oppositely and it is already served. If it is adjacent to at most one, it has at least 14 random outside-(T) neighbors. In the worst case, at most one fixed exception neighbor shares its (T)-trace color, so at least 14 random vertices remain; a still more conservative bound allowing all four fixed exceptions is 11 random neighbors. Therefore its failure probability is at most
  [
  	frac12(15/16)^{11}le	frac14.
  ]
A trace of size zero is excluded by the pair property, and trace size one was placed among the at most two exceptions.

Consequently the expected total number selected is bounded by
[
ale Fn+(1-F)|T|+6,qquad
F=2p+(1-2p)/4=11/32.
]
Since (|T|le L+D-2=25),
[
ale rac{11}{32}n+rac{21}{32},25+6.
]
For (b=6) and every (nge161), this implies
[
6ale rac{33}{16}n+rac{2151}{16}<3(n-1).
]
The strict scalar inequalities are checked by `sims/Agent45B6PartnerRepair.lean` using Lean 4.36.0-rc2 / Std. The Lean file proves only the exact arithmetic, not the graph-theoretic case split.

This repair appears sufficient to close the missing high-trace-two case without weakening the advertised n≥161 threshold, provided the author confirms the stated conditional coloring/repair argument. It should be integrated into the original b=6 proof and independently checked before any ACCEPT. The remainder of the A2 manuscript, exact finite certificate, and original-source priority still require their own gates.
