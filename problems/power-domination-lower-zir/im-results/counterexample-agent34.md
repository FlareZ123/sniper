# A subcubic counterexample to lower ZIr versus power domination

Agent 34, 2026-12-02. **Complete negative candidate** for Curtis–Hogben–Roux, *Zero forcing irredundant sets*, [arXiv:2403.03921v3, Question 7.6](https://arxiv.org/html/2403.03921v3#S7): is gamma_P(G) <= zir(G) for all graphs? The question is directly present in the primary preprint, dated March 30, 2026. A scoped search on 2026-12-02 for the question and its terminology located the source and related zero-forcing literature, but no equivalent resolution. External priority and two independent nonauthor reviews remain pending; do not increment the verified count.

## The graph and theorem

Let I={0,1,2,3}, and use the two fixed-point-free involutions f(i)=i XOR 1 and g(i)=i XOR 2. They have disjoint edges; h(i)=g(f(i))=i XOR 3 differs from i,f(i),g(i).

Construct H on 22 vertices:
- s_i,p_i,d_i for i in I;
- w_0,w_1;
- two leaves l_i^0,l_i^1 at each d_i.

Its entire edge set is s_i p_i, p_i d_i, p_i w_floor(i/2), d_i l_i^0, d_i l_i^1 for all i, and s_0 s_2, s_1 s_3. The core is the 10-cycle p_0,s_0,s_2,p_2,w_1,p_3,s_3,s_1,p_1,w_0,p_0. Thus H is simple, connected, unicyclic and subcubic.

**Theorem.** S={s_0,s_1,s_2,s_3} is inclusion-maximal zero-forcing irredundant, whereas gamma_P(H)=5. Hence zir(H)<=4<5=gamma_P(H), disproving Q7.6. In fact exact finite enumeration gives zir(H)=4, but this equality is not needed for the analytic disproof.

For completeness, write cl(X) for ordinary zero-forcing closure. A set X is ZIr iff x is not in cl(X minus {x}) for every x in X: if x is not forced, the final nonempty white set is a fort containing x and no other member of X; conversely a fort disjoint from the initial blue set cannot be entered by a force. This equivalence and monotonicity imply heredity, so checking each one-vertex extension suffices for maximality.

## Proof of maximal irredundance

From S all four s_i can force p_i. No further force is possible because each p_i then has two white neighbors d_i,w_floor(i/2). Thus cl(S)=S union P, where P={p_i}.

To check irredundance, delete s_j. The other cross-pair of s vertices (indices outside {j,g(j)}) can force their own p vertices; s_g(j) has two white neighbors s_j,p_g(j). Every blue p has two white neighbors d,w. No further force is possible and s_j stays white. This proves ZIr.

Now check every v outside S:
1. If v=p_i, it belongs to cl(S), so v itself has no private fort in S union {v}.
2. If v=d_i, start with (S minus {s_h(i)}) union {d_i}. The following legal forces occur:
   s_i -> p_i -> w_floor(i/2) -> p_f(i), followed by s_f(i) -> s_h(i).
   Indeed s_i's cross-neighbor s_g(i) is blue; p_i has blue neighbors s_i,d_i; w has only p_i,p_f(i); and s_f(i) has exactly the two neighbors p_f(i),s_h(i). Therefore s_h(i) is redundant in S union {d_i}.
3. If v is a leaf of d_i, first force its sole neighbor d_i and apply the same sequence. Extra blue vertices cannot invalidate reachability.
4. If v=w_floor(i/2), use the same missing s_h(i), force s_i -> p_i, then the already blue w -> p_f(i), and s_f(i) -> s_h(i). No d seed is needed.

This covers every external vertex. Consequently S is maximal ZIr.

## Exact power-domination number

Any power-dominating set Y meets each disjoint triple {d_i,l_i^0,l_i^1}. Otherwise both leaves are white after the initial closed-neighborhood observation, and neither can be the first forced one since their only neighbor d_i sees both white. In particular |Y|>=4. Moreover any chosen leaf may be replaced by its support d_i without reducing the initially observed set: N[l_i^a] is contained in N[d_i].

If |Y|=4, these four triples exhaust the choices. Replacing the chosen vertex of each triple by d_i gives the only remaining candidate D={d_i}. After N[D], all d_i, p_i and the eight leaves are blue, whereas all s_i and both w are white. Each p_i has exactly two white neighbors s_i,w_floor(i/2), and every other blue vertex has zero white neighbors. Thus no force is possible. No four-element PDS exists.

On the other hand D union {p_0} power dominates: initially s_0 and w_0 are also observed; p_1 -> s_1, s_0 -> s_2, s_1 -> s_3, p_2 -> w_1 finish the graph. Hence gamma_P(H)=5 exactly. All arguments are analytic; no finite search is needed to refute the original question.

## Connected family with unbounded additive gap

For any integer q>=1 take q vertex-disjoint labeled copies H_1,...,H_q. Connect consecutive copies by a single edge between their d supports, choosing distinct supports for the two bridges incident to an interior copy. Call the resulting graph H(q). It is connected, simple and of maximum degree at most four, with 22q vertices.

The union of the local S sets is maximal ZIr of size 4q. In the irredundance test, other copies complete their local s-to-p forces; their supports stay white, and the added edges between white supports have no effect. Every extension witness above uses only the local copy. The support d_i, even when blue, need not force anything; the leaf-to-support step and all core steps are unchanged by support-to-support bridges. Thus zir(H(q))<=4q.

Every PDS meets each of the 4q disjoint leaf triples. Replace leaves by supports to obtain a PDS of no larger size containing all supports. If a copy contains no selected core vertex, after the domination step its local p vertices are blue but its s,w vertices are white. Every p has two white core neighbors, and no vertex outside that copy can force a white core vertex: the only inter-copy edges have support endpoints, already blue. The core of that copy stays stalled. Hence at least one selected core vertex per copy is required, so gamma_P(H(q))>=5q. All supports plus p_0 in every copy attain 5q by the local sequences. Therefore gamma_P(H(q))=5q and gamma_P(H(q))-zir(H(q))>=q. In particular even a universal additive constant cannot repair the proposed inequality, and the ratio gamma_P/zir is at least 5/4 on this connected family.

## Relation to the earlier terminal-replacement frontier

For the displayed maximal set S, C=cl(S)=S union P, T=P, W consists of D and w_0,w_1, and U consists of the eight leaves. Every boundary row is active and has exactly two B-neighbors. The Hall matching of D into T is forced and perfect (d_i is adjacent to p_i only within C). Yet D is not a PDS, so both unrestricted terminal replacement and matching-constrained terminal replacement are false. The earlier [terminal-reversal and Hall lemmas](terminal-reversal-agent25.md) remain valid: the two independent activation components mean h=2 and the proved general bound k+h-1=5 is attained. The obstacle is genuinely simultaneous, rather than a failure of Hall. The graph's C-induced cross edges s_0s_2,s_1s_3 couple the two pair components.

## Reproduction and evidence

Run `python3 problems/power-domination-lower-zir/sims/counterexample-agent34.py`. Independent literal closure checks: every deletion and extension of the displayed S, all 7,315 four-seed choices for PD, and every subset of size at most four for maximal ZIr. For sizes 0,1,2,3,4 the numbers of ZIr sets are 1,22,223,1370,5463 and the numbers of maximal ZIr sets are 0,0,0,0,5. The checker also verifies displayed witnesses on the connected family. Finite tests are diagnostics; the proof above is self-contained.
