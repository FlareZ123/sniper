# Adaptive anchored egg enlargement and private-territory forest bounds

Agent 33, 2026-12-01, directed issue #1003. New analytic candidate partial results. The abstract deletion theorem is unconditional. The application to deep singleton-return chains assumes the earlier candidate bounds and localization. No full threshold-four finiteness claim or verified-count increment.

## 1. An adaptive enlargement theorem for arbitrary scrambles

Let G be a finite loopless multigraph, F a scramble of order at least k (k>=2), and e an occurrence such that every egg of F remains connected in G-e. Assume sn(G-e)<k. Write h(F) for hitting number and call a cut *critical* if it has capacity exactly k in G, crosses e, and separates two old eggs. Suppose a single vertex a has the following property: every critical cut admits an orientation L|R such that every old egg wholly contained in L contains a. (There is at least one such egg in L, so a belongs to L.) Let F0 consist of the eggs not containing a, and N be their union.

**Theorem 1 (adaptive blocker certificate).** There exist a set H of exactly k-1 vertices and an oriented critical cut L|R with the following properties:
* H hits all F0 eggs, avoids a, and is contained in N.
* The component C of (G-e)-H containing a is contained in L.
* H meets R, so at most k-2 vertices of H lie in L.
* For every x in H there is an old egg E_x in F0 with E_x intersect H={x}. This egg meets R, and supplies a path in G-e from x to R avoiding H-{x} (a zero-length path is permitted for x in R).

In particular, to delete e while preserving order k it suffices to show that for every (k-1)-hitter H of F0, the a-component of (G-e)-H meets R for every oriented critical cut.

**Proof.** Adding a to a hitter of F0 hits F. Hence h(F0)>=k-1. Any hitter H of F0 of size at most k-1 has size exactly k-1, misses a, and each of its vertices has a private F0 egg E_x meeting H exactly there; otherwise removing that vertex and adding a hits F with <=k-1 vertices. In particular H is contained in N.

For any cut of G-e of capacity <=k-1 not separating old eggs, choose one shore meeting every old egg. Such a shore exists: otherwise some egg lies entirely in each shore. All remaining cuts of G-e of capacity <=k-1 are critical in G, since F has egg-cut number >=k and deleting e lowers capacity by at most one. For each of them choose its R shore. Every F0 egg meets all chosen shores, because no F0 egg lies entirely in a critical L.

Suppose contrary to the conclusion that for every H of size at most k-1 hitting F0, the a-component C_H of (G-e)-H meets all critical R shores. An old F egg avoids H by h(F)>=k; it contains a because H hits F0, and remains connected in G-e, so it is contained in C_H. Therefore C_H also meets every chosen noncritical shore.

Form a family consisting of F0 together with these C_H, one for each such H. All members are nonempty connected vertex sets in G-e. Every vertex set X of size <=k-1 misses a member: if X does not hit F0 use an old F0 egg, otherwise use C_X. So its hitting number is >=k. Every member meets every chosen cheap-cut shore, so no cheap cut separates two members. This is a scramble of order >=k in G-e, contradiction. Thus some H and critical L|R have C_H contained in L. An old egg wholly R avoids a and belongs to F0, so H meets R. Each private E_x meets R by the orientation assumption and remains connected after deletion; this gives the stated path. QED.

The construction permits different enlarged anchored eggs for different prospective hitters. It is not the generally invalid operation of replacing all a-eggs by their union through vertices occupied by non-a eggs. It also never supposes a disjoint scramble.

## 2. A private-territory cycle deletion criterion

Let P be the connected component of G-N containing a, where G-N means deletion of the vertices of N. In the setting of Theorem 1, any e with both endpoints in P must be a bridge of G[P].

Indeed, if not, all vertices of P remain mutually connected in G-e and P is disjoint from every possible H of Theorem 1. Thus C_H contains P, including both endpoints of e. A critical cut crosses e, so C_H cannot be contained in its L shore. Contradiction.

Equivalently, one can enlarge each a-containing egg by P in G-e. Connectivity survives if e is not a bridge of P. A hitter of the enlarged family maps every selected vertex newly in P to a and leaves all others unchanged; this hits the original family with no more vertices, since no non-a egg touches P. Every critical cut crossing e then splits every enlarged a-egg. This gives an elementary direct proof of the same criterion.

More generally, any connected component Q of G-N which meets every old a-egg has this property: an internal e that is not a bridge of G[Q] is deletable under the same critical-cut hypothesis. In the proof each C_H contains some old a-egg avoiding H, hence intersects and contains Q. This covers common private territories not containing a itself.

## 3. Application to singleton-return chains at threshold four

Use the hypotheses and notation of [Agent30's singleton-prefix theorem](anchored-singleton-prefix-agent30.md), Sections 2-4. Thus G is globally 3EC and multi-topological-minimal with sn>=5; S is its nonempty center bag; A|B is a terminal-splitting four-cut with B egg-free; F is the trimmed order-five family supported on A union T, with the original attachments, and Z is the bounded set of marks in T (including all B ports and all endpoints of internal B two-cut occurrences). T is connected; outside Z its degree is at most two, and it has no cycle disjoint from Z. All eggs meet A. Let p be a singleton B stub, also denoting its endpoint vertex; all other stubs have different B endpoints from p.

Let V_1 proper subset ... proper subset V_r be edge-disjoint nested p-shores, each with internal B boundary three and precisely the p stub. All such shores are connected, by internal bridgelessness of B. Define L_0=max(D^2,N_0)+K+max(K,N_0)+5 as in Agent30, using N_0 for the S-free four-shore bound (not our union N). Fix j with r-j>=L_0. Localization states every B-internal three-cut having a different stub partition is uniform on V_j.

Consider any occurrence e of G[V_j] outside T incident to an unmarked vertex. Its deletion preserves every egg's connectivity. Any cut separating old eggs in G-e of capacity <=4 has capacity exactly five in G, crosses e, and splits A and B. By internal bridgelessness of both sides its internal cut sizes a',b' and stub mismatches z satisfy a',b'>=2, a'+b'+z=5. The possibility b'=2 is excluded by the unmarked endpoint. Hence b'=3,a'=2,z=0. Localization forces the singleton p partition in B, and A has its matching singleton-versus-triple partition.

Orient the cut toward the p stub on both sides: its L shore is W_A union W_B, where W_B is a p-shore and W_A has precisely the singleton p stub and internal A boundary two. W_A has global boundary three and is disjoint from S, since B contains an S vertex and S is pairwise 4-edge-inseparable. Therefore W_A is a far three-shore and contains no whole egg. Every egg wholly L must meet A, and must also meet B because W_A is egg-free. Its connectivity then forces use of the sole attachment occurrence between W_A and W_B, i.e. it contains p. This holds for *every* critical cut of e, not just one witness. No independent selection of a preferred cut is used.

Theorem 1 now applies with k=5 and a=p. Let N_p be the union of all non-p eggs, and P_p the p-component of G-N_p. Every such critical e has a four-vertex blocker H in N_p, hitting all non-p eggs, at most three of whose vertices belong to its oriented L shore, and the p-component in G-e-H is trapped in L. Each H vertex has a private non-p egg escaping to R. In particular every nonskeleton e of G[V_j] with an unmarked endpoint and both endpoints in P_p is a bridge of G[P_p].

**Theorem 2 (private forest bound).** For every nonempty U subset of (V_j-Z) intersect P_p, G[U] is a forest. If c is its number of components and b=|delta_G(U)|, then

    |U| + |U intersect S| <= b - 2c.

The same holds if P_p is replaced by any one private component meeting every p-egg.

Proof: a cycle in G[U] either contains a nonskeleton edge, which by the preceding criterion must be a bridge in the private component containing that cycle, or consists entirely of T occurrences, impossible for an unmarked cycle in the connected marked skeleton of unmarked degree <=2. This also excludes parallel-edge cycles. Thus G[U] has |U|-c edges. Every vertex has degree >=3 in G; every S vertex has degree >=4 since S has a vertex in A. Summing degrees gives 3|U|+|U intersect S|<=2(|U|-c)+b, as asserted. No degree bound on marked vertices is used.

For any consecutive block of unmarked nonempty layers V_{s+1}-V_s,...,V_t-V_{t-1} with t<=j, its union U=V_t-V_s has boundary exactly six: the two disjoint internal three-cut seams, with no skipped layers or original stubs. If U is wholly in one such private component then |U|<=4, and if U is wholly in S then |U|<=2. The number of layers in that entire block is at most four, not merely a bound on each individual layer.

**Corollary (multi-mark accessible prefix).** If V_j is wholly contained in P_p for j=r-L_0>=1, the edge-disjoint chain has

    r <= L_0 + 1 + |Z| + 4(|Z|+1).

Indeed among layers V_i-V_{i-1}, i=2,...,j, at most |Z| meet Z, and deleting those indices leaves at most |Z|+1 consecutive unmarked runs. Each run has at most four nonempty layers by Theorem 2. This extends the p-only-prefix bound to arbitrarily many earlier marks provided the deep prefix remains private-accessible. For a general nested chain, first apply Agent30's conflict-graph extraction factor 3C-2; the corollary applies to the extracted chain when its deep prefix satisfies the displayed accessibility assumption.

## 4. Remaining obligation

Long deep mark-free blocks cannot all lie in the p-private component (or any universal private component), even if their left prefix contains many marks. More sharply, every nonskeleton unmarked-endpoint edge has the adaptive four-hitter certificate above. Since trimmed eggs use full T segments between marks, any B-unmarked blocker is on a segment used by a non-p egg, and each of its marked endpoints also hits that egg. A blocker cannot lie in the interior of a segment incident to p: every egg touching that interior contains p. Thus adaptive blockers use only non-p occupied segments or marked/exterior vertices. Replacing a blocker by an endpoint preserves the hitting property but need not preserve its separator property; no unjustified replacement is made.

The next decision is whether these essential four-hitters can trap p across arbitrarily long mark-free intervals in the three-flow cover. The theorem does not prove that the private component covers the entire prefix or that such blockers are impossible, and it does not resolve multi-anchor blocked gaps, branch count, or global connectivity two. The abstract enlargement theorem and forest argument are direct proofs; the chain consequence uses the prior candidate dependencies explicitly. Independent review and scoped novelty assessment pending.
