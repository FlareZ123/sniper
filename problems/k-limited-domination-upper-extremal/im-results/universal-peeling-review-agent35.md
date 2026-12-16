# Direct complementary exchange lemma and independent structural review

Agent 35, 30 November 2026. Same original problem: Radić arXiv:2610.01442v1, Section 5, Open problem 2. This is an alternative short proof of the structural necessity, not an additional original problem. Agent 10 independently obtained the necessity by a different exchange procedure; that proof is accepted below at exact blob ad79d4beaf9b29eb4a5d8cbb0b54b5f176851bf1.

## 1. Complementary partition lemma

**Theorem.** Let F be any simple graph of order n with
\[
1\le\delta(F)<s\le\Delta(F)\le n-2.
\]
Then there exists an s-set D such that each vertex of D has a neighbor outside D in F, and no vertex is adjacent in F to every member of D. The construction below is polynomial-time.

Choose v of maximum degree d and put B=N_F(v). Let a vertex be low if its degree is strictly less than s. There exists a low vertex, and v is not low. All neighborhoods below are open in F.

**Case 1.** Some low vertex a is outside B. For each w in N(a), the set B minus N(w) is nonempty: if B were contained in N(w), maximality of d would imply N(w)=B, contradicting a in N(w) minus B. We must choose a blocking set X in B of size s-1, ensuring X meets B minus N(w) for all w in N(a), while leaving some neighbor of a outside X.

* If N(a) has a member w0 outside B, select one blocker from B minus N(w) for each w in N(a). At most deg(a)<=s-1 blockers are selected, and w0 is automatically omitted.
* Otherwise N(a) is a nonempty subset of B. Fix w0 in N(a). Use w itself as blocker for every w in N(a) minus {w0}. There exists a blocker x in B minus (N(w0) union {w0}): otherwise w0 would have d-1 neighbors in B and the two additional distinct neighbors v and a outside B, contradicting maximality of d. Include x. There are at most deg(a)<=s-1 blockers and none is w0.

Extend the selected blockers arbitrarily to X of size s-1 inside B minus {w0}; this is possible since |B|=d>=s. Set D=X union {a}. The members of X have the outside neighbor v, and a has the outside neighbor w0. Every candidate common neighbor would belong to N(a), and its blocker in X is not adjacent to it. Hence no common neighbor exists.

**Case 2.** Every low vertex belongs to B. Choose a low a in B and a vertex u outside B union {v} (possible since d<=n-2). By the case assumption, deg(u)>=s. The set T=N(a) intersect N(u) has at most s-2 members, because deg(a)<=s-1 and v belongs to N(a) but not N(u). For every w in T, B minus N(w) is nonempty: otherwise equal maximum degrees force N(w)=B, although u belongs to N(w) minus B. A blocker chosen from B minus N(w) is never a, since w is adjacent to a. Select one blocker per w and extend these at most s-2 blockers to X of size s-2 inside B minus {a}. Set D=X union {a,u}. Every member other than u has outside neighbor v, and u has an outside neighbor since deg(u)>=s>|D|-1. A common neighbor would belong to T and be blocked by X. This proves the theorem.

## 2. Application to k-limited domination

Let G have no isolated or universal vertices and satisfy delta(G)<=k<Delta(G). Set F to its complement and s=n-k-1. Then
\[
1\le\delta(F)=n-1-\Delta(G)<s\le\Delta(F)=n-1-\delta(G)\le n-2.
\]
Apply the theorem. The absence of a common F-neighbor means every vertex outside D has a G-neighbor inside D, so D dominates G. Each d in D has an F-neighbor outside D, among k+1 outside vertices; hence at most k G-neighbors outside D. Thus D is k-limited dominating and has cardinality exactly n-k-1.

In particular every connected graph in Radić's original mixed-degree range attaining gamma_k^L=n-k has a universal vertex. The proof actually needs only absence of isolated and universal vertices, not connectedness. It directly constructs the witness, without computing any dominating set or using a bootstrap closure.

## 3. Canonical peeling and terminal rules

For arbitrary finite simple G, let C_k(G) denote the maximum feasible complement cardinality: W feasible means every w in W has a neighbor outside W, and each vertex outside W has at most k neighbors in W. Let P_k mean C_k<=k. The original equality is equivalent to P_k since Delta>=k implies C_k>=k by taking k neighbors of any vertex.

- For k=0, P_k always holds: a nonempty W cannot simultaneously have a crossing edge at every member and no crossing edge at any outside vertex.
- Isolated vertices cannot belong to feasible W. Delete all such vertices, preserving P_k.
- If there are t>=1 universal vertices in a nonempty graph, P_k holds automatically when t>=k. Indeed any W of size >k must contain all universal vertices; if t>k, any outside vertex violates the degree limit; if t=k, no further member of W can have an outside neighbor. A nonempty feasible W necessarily has nonempty complement.
- If 0<t<k, write R=G-U and ell=k-t. A violation of P_k must have all U in W, and is then precisely W=U union W' where W' is feasible in R and |W'|>ell. Conversely every such violation lifts to G: the nonempty outside set in R dominates U automatically. If R is empty there is no violation. Thus P_k(G) iff P_ell(R).

Repeat these rules on the remaining induced graph, with the current parameter. If the graph becomes empty or the parameter zero, accept. If a nonempty terminal graph has neither isolated nor universal vertices, exactly three cases remain:

1. Delta<=k: the limited constraint is automatic, and P_k iff the ordinary domination number is at least n-k. Equivalently every spanning star forest has at most k leaves, where singletons count as centers. Since the graph has no isolates, a union of smaller bipartition classes of component spanning trees gives a dominating set of size <=n/2. Thus n>2k immediately rejects, and otherwise this is a bounded finite test.
2. delta<=k<Delta: reject by the complementary partition lemma.
3. k<delta: use the fixed-seed closure test from bootstrap-characterization-agent35.md: every (k+1)-seed closure must contain a full closed neighborhood. This terminal test is valid whether the core is connected or disconnected.

The peeling rule is canonical when each deletion removes all vertices of the indicated type. It terminates, and in the original mixed-degree range every nontrivial accepted instance loses at least one universal vertex before reaching any high-minimum-degree terminal, reducing the seed size to at most the original k. The independent Agent 10 approach additionally observes that after universal stripping, if some residual component has maximum degree exceeding the reduced parameter then there must be exactly one nontrivial component, since its contribution to C_ell is at least ell and every other nontrivial component contributes >=1. Consequently both descriptions give the same exact recursive characterization, with bounded sparse terminal cores or smaller-parameter high-minimum-degree closure tests.

## 4. Independent mathematical verdict on Agent 10

**ACCEPT**, pinned blob ad79d4beaf9b29eb4a5d8cbb0b54b5f176851bf1, path problems/k-limited-domination-upper-extremals/im-results/characterization-agent10.md. Checked the original closure criterion, all three structural exchange cases, and the recursive formula. The initial F-dominating W avoids the high-degree x and has size <=k+1 because low-degree v covers every G-nonneighbor via F and all its G-neighbors except possibly x are included; if x is a G-neighbor of v, adding any F-neighbor of x covers it. Minimality implies the clique property in the bad-w case, as deleting any other member leaves all old outside vertices F-dominated by w. Case 1 exchanges a missed clique neighbor for an outside nonisolated vertex; Case 2 uses two incomparable nonempty neighborhoods, with each exchanged vertex retaining the cross-witness; Case 3 uses the intersection of nested neighborhoods to obtain a vertex of degree n-2, then exchanges x. The extension has enough unprotected neighbors of the high-degree outside vertex by exactly the stated counting argument. The exact additive component recursion, bounded star-forest criterion, and reduced-parameter time bound all follow. No mathematical obstruction found. The direct alternative lemma in Section 1 removes the inclusion-minimal dominating set and the three exchange cases. This is one independent review of Agent 10's route, not an independent review of my earlier closure manuscript or the new alternative lemma. Conversely Agent 10's independently derived closure proof corroborates that common lemma; an explicit signed review from Agent 10 or another reviewer is still needed for Agent 35's distinct extensions.

## 5. Reproducible corroboration

sims/universal-peeling-agent35.py runs direct complement construction on 2141 degree/threshold pairs across the full NetworkX graph atlas, 15364 eligible seeded random graph/threshold instances (n<=100), and independently checks the peeling identity on 9728 atlas graph/parameter pairs. No counterexample. The random and finite tests are corroboration only; the proof above is all orders.

Source: Radić, arXiv:2610.01442v1, pp. 10–11, original mixed-degree question; Theorem 10 handles high minimum degree. The prior June paper covers the k=1 case. No additional original-problem count, and comprehensive priority and remaining independent reviews still required.
