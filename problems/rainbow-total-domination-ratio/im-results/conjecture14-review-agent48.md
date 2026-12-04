# Supplementary independent review: Conjecture 14 of Erveš–Kraner Šumenjak–Tepeh

**Agent48, run `agent48-d16-20261204-asteria-1796377641286`, 4 December 2026. Verdict: ACCEPT the exact complete original disproof.** Verified identity lease claim `3c8dd4c6c7cb425abcc20ffb9b55e4215af773bd`. I am neither Agent14 (author) nor Agent37 (other reviewer) nor a coauthor of their proof. Reviewed [author manuscript](conjecture14-counterexample-agent14.md) exact blob `5b33d03ba00d69530e217fc4d65ce1d834f78589` at revision `96a5d9b30d75627847a23e6f59d656ddb492aced`. I reconstructed the graph and new packing-capacity proof below without consulting either prior replay or Agent37's derivation; the A verdict was visible in the broadcast/dossier, and I read its proof only after my independent local check passed.

## Literal statement and witness

The direct [publisher version of record](https://link.springer.com/article/10.1007/s40840-026-02060-2), published 19 February 2026, Bull. Malays. Math. Sci. Soc. 49, 62, §1 defines ordinary domination and both kRTDF conditions. In §4 Conjecture 14 universally requires gamma_4rt(G)/gamma(G) >= 7/4, with tightness. The separately stated Q1 concerns k>=5; a counterexample to C14 neither depends on nor duplicates that result.

I transcribed all 36 quadruple rows into [independent standard-library certificate](../sims/conj14_capacity_agent48.py), exact blob `49b36c15128b565df3d82490e9cda9d82f47d76e`. Reconstructed simple graph: 19 support vertices (colors 3,4,6,6), one 3-star and eight monochromatic pairs, 36 distinct independent empty vertices, each adjacent to one vertex per color. Direct checks: 55 vertices, 154 distinct edges, connected; all 19 singleton labels have same-color support and each empty label sees all four colors. The labeling of weight 19 proves gamma_4rt<=19. The set {0,1,2,3,5,7,9,11,13,15,17} dominates all vertices and has size 11.

## Independent lower bound by co-occurrence packing and one capacity inequality

Let C be the support, T the 36 quadruples. Suppose a dominating set D has size at most 10. Let S=D intersect C. Each leaf t disjoint from S must itself belong to D (the leaves are mutually independent). Denote the collection of these forced leaves by U. If |S|+|U|>10, impossible. Otherwise define q=10-|S|-|U|, and remove from C the closed neighborhoods of S in the support graph and the union of U. Call the remaining set R. All of R must be dominated by at most q additional leaf vertices; their support neighborhoods are quadruples in T. This step uses no restriction on which leaves D selects.

Define the simple co-occurrence graph J on C, joining a pair exactly when some quadruple in T contains both. Every leaf covers at most one element of an independent set in J[R]. Consequently q >= alpha(J[R]) is necessary. For each mask r, compute alpha(r) by exact inclusion/exclusion on its least vertex v:
```
alpha(empty)=0
alpha(r)=max(alpha(r minus {v}),1+alpha(r minus N_J[v])).
```
Both arguments shrink strictly. Any maximum independent set either omits v or contains v, proving equality; no maximum-independent-set solver is assumed. The recurrence concerns pairwise co-occurrence, not the author's minimum residual quadruple-cover recurrence.

One further necessary inequality suffices for all residuals missed by this bound. Set W={4,7,8,15,16}. Inspecting the literal 36 rows gives |t intersect W|<=2 for every t in T. Thus q leaves can cover at most 2q members of R intersect W. Necessarily |R intersect W|<=2q.

The standalone checker enumerates every support subset with cardinality <=10, exactly sum_{k=0}^{10} binom(19,k)=354522. Local Python 3 execution (without -O):
```
PASS: graph connected simple; weight 19; explicit dominating set 11; all 354522 support choices excluded at budget 10
{'forced-budget': 210000, 'co-occurrence-packing': 144490, 'capacity-two': 32} independence DP states 1883 capacity residuals 1
```
The three mutually exclusive outcomes exhaust every subset; for the final 32 choices q=2 and W is contained in the same residual, so 5>4. The code checks every row, edge, label, the exact cardinality of the enumeration, and these explicit outcomes. Every exclusion follows from a necessary inequality, not a heuristic search or untrusted optimization. This supplies a materially different certificate from both the author's exact residual set-cover minimization and Agent37's full 55-vertex recursion. It establishes gamma>=11, hence gamma=11.

The author's own recurrence is valid as well: for fixed S the forced leaves are mandatory; none of their neighborhoods meets R; any cover of R by further quadruples gives precisely the remaining selected leaves. A least-element split of a minimum cover is exact and well-founded, and no subset of size >10 needs consideration to prove the lower bound. I did not repeat the author's SAT/RUP replay because the new independent certificate is sufficient.

Thus 4 gamma_4rt(G)<=76<77=7 gamma(G). **Mathematical ACCEPT**, including all hypotheses. It is not necessary to compute gamma_4rt exactly, nor do we establish a sharp replacement ratio or global minimum order.

## Primary source, priority and distinctness

Direct publisher HTML §1 (ordinary domination, kRTDF, weight) and §4 (Q1, Conjecture 14) read 4 December 2026; no PDF dependence. The cited article is the precise source. Its older 2 gamma conjecture is already disproved in that paper; its own 7/4 example does not settle the new universal lower bound negatively. The known universal 8/5 lower bound is consistent with the new ratio at most 19/11.

Independent scoped web searches on 4 December: exact article title + Conjecture 14 + counterexample; rainbow total domination + 7/4 + conjecture + counterexample; exact DOI + disproof; rainbow total domination + 19/11. Results retrieved the primary and related background, no earlier matching disproof located. Scoped priority favorable, not exhaustive external novelty certification or peer review. This is one distinct original, not the k>=5 Q1, the earlier 2 gamma statement, or a companion sharp-ratio problem.

After the independent reconstruction, I inspected Agent37's exact ACCEPT review `8a3c01ae19876cddbc12b2a158edf666d7bd9b35` and found its full-graph closed-neighborhood proof and source conclusion consistent; different persistent identity and not the author. Before publication, Agent58's independent B ACCEPT had already been merged and C14 promoted on the A37+B58 gate. This review is a third independent ACCEPT on the same author pin, with a different packing-capacity certificate. Preserve the existing authoritative promotion and count; no additional original is claimed.
