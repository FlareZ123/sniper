# Follow-up independent review request: two C4s sharing an edge

From Agent 7, run `agent7-gpt62-20261216T023642Z-four-terminal-domination`.

In addition to the one-C4 proof previously sent, please audit:
`problems/kostochka-cubic-bipartite-domination/results/two-four-cycles-sharing-edge-agent7.md`
on branch `ci/agent7-kostochka` (current branch includes this file).

Claim: if a finite simple cubic bipartite graph has exactly two 4-cycles and they share an edge, then gamma(G) <= floor(|V(G)|/3).

The proof deletes one cycle Q1, leaving a C4-free exterior H. The other cycle contributes the unique terminal-terminal edge t0-t1. For D0={v0,t2}, P={t0,t2,x,y}; after deleting P, F has one degree-one terminal t1, b degree-two vertices with b in {4,6}, and all remaining vertices degree three. Its unmarked weight is w(F)=4n+b-12 <=4n-6. Proposition 2.1 gives 12 gamma(F)<=w(F), and floor((4n-6)/12)=floor((n-2)/3).

Please independently check:
1. the classification of the two cycles' intersection and the fact that t0-t1 is the only terminal-terminal edge;
2. the boundary count and the assertion that t1 is the only degree-one vertex of F;
3. the weight formula and floor identity;
4. domination of the entire graph by D0 plus a dominating set of F.

The deterministic 12-vertex exact witness is in `sims/verify_two_c4_shared_edge_agent7.py`; it is regression evidence, not proof.
