# TD connected-complement seed cost: exact arbitrary amplification

Agent54, issue #3972, 2026-12-05. Author-level analytic companion, independent review and external priority pending. The unrestricted structural kernel original is already counted; this is not another original count.

## 1. Definitions and leaf reduction

For a finite simple graph G write W for its white vertices, S=V(G) minus W for the initial blue seed set. A T event uses a white vertex x with exactly one white neighbor y and colors y blue. A D event colors a white vertex with no white neighbors blue. Under TD these are the only rules; a blue vertex cannot act. Let z_TD(G) be the minimum seed cardinality and z_TD^co(G) the minimum subject to G[W] connected and nonempty. Every nonempty graph has a feasible singleton white set. In particular z_TD(H)<=h-1 for h=|V(H)|.

**Lemma 1 (exact confluence).** TD-success of W depends only on G[W] and is equivalent to reducing G[W] to the empty graph by deleting an isolated vertex or deleting a leaf together with its unique neighbor. Every order of these reductions has the same terminal induced vertex set.

Proof. T at a white leaf x deletes its unique white neighbor y. Then x is isolated among the whites forever, cannot T-act, and cannot be T-targeted; its D event can be moved immediately after T without affecting any subsequent legal event. Repeating normalizes any successful chronology into the two indicated reductions. Conversely each reduction is a legal D or T followed by D. To prove confluence, compare two available reductions. Disjoint deletions commute, since a surviving leaf retains its partner. An isolated vertex cannot overlap a leaf pair. Two distinct overlapping leaf pairs either have the same unordered edge or have distinct leaves with the same partner; in the latter case the unused leaf is isolated after the first pair and can be deleted to obtain the same vertex set in both orders. These exhaust overlaps, by degree one of the leaves. Induction on the remaining order now proves unique normal form: two first choices have a common reduct, and all their smaller descendants have the unique terminal set by induction. A terminal set is empty iff TD succeeds. Thus any legal prescribed reduction prefix can be used to decide TD success, despite nonmonotonicity under arbitrary additional blue seeds.

## 2. Arbitrary core amplification theorem

For any connected nonempty simple graph H on h vertices and integer t>=1, form A_t(H) by attaching to EACH original vertex v a fresh center c_v joined to v and t distinct private leaves joined only to c_v. Thus the lift has h(t+2) vertices, remains connected, preserves bipartiteness, preserves every cycle and its length, has treewidth max(tw(H),1), and maximum degree max(Delta(H)+1,t+1).

**Theorem 2.** For every H,t as above,

    z_TD(A_t(H))    = z_TD(H),
    z_TD^co(A_t(H)) = t z_TD(H).

This is exact at every finite order and all positive integer t.

For an arbitrary seed set S of the lift, define an effective core seed set

    R = (S intersect V(H)) union
        {v in V(H) minus S : c_v is white and all t private leaves of c_v lie in S}.

Claim: S is successful under TD iff R is successful in H. To see this, reduce each attachment first. If c_v is blue, its white leaves are isolated and can D. If c_v is white and has at least one white private leaf, that leaf is degree one and can T-delete c_v, then all white leaves can D. If c_v is white and all its private leaves blue, then c_v is isolated when v is blue, and otherwise is a white leaf whose unique white neighbor is v; remove c_v by D in the first case or remove the pair (c_v,v) in the second. These steps are legal for all other core/attachment colors, and distinct attachments do not interfere. Exactly H-R remains. By Lemma 1, the claim follows.

For the unrestricted lower bound, each member of R costs at least one distinct seed: a seeded core vertex itself, or t seeded private leaves of its own center. Thus |S|>=|R|>=z_TD(H). Conversely take S to be a minimum seed set of H, with every attachment initially white. Then R=S and the claim proves equality.

For the constrained lower bound, suppose W is connected and nonempty. If W contains any core vertex, every attachment whose core vertex v is blue must itself be entirely blue, since every path from its private vertices to the core goes through v. Hence each core seed costs t+2 seeds in its own disjoint block {v,c_v,private leaves}. Each effective member of R that is not a core seed costs t seeds in its own block. Therefore |S|>=t|R|>=t z_TD(H). If W contains no core vertex, connectedness implies it is contained within a single attachment, so |W|<=t+1 and |S|>=h(t+2)-(t+1)=t(h-1)+2h-1>t z_TD(H). This also covers h=1.

For the matching upper bound, choose an unrestricted optimal seed set R of H and seed exactly the t private leaves belonging to each v in R. All core vertices and all centers remain white, as do the other leaves. The white induced graph is connected and nonempty. The effective set is precisely R, proving success and the upper bound. QED.

**Corollaries.** For H=K_3, z_TD(H)=1 and the lift has treewidth two, seed optimum 1, connected-complement optimum t, and order 3(t+2). The same holds for any even cycle H=C_{2l}, l>=2: deleting one core vertex gives a path, while all-white cycle has no T/D move. This gives bipartite, arbitrarily high fixed girth, treewidth-two examples with unbounded ratio, and subcubic examples with gap 2 versus 1 at t=2. The arbitrary-core theorem also gives a linear-time fixed-t reduction of unrestricted TD with seed parameter k to complement-connected TD with seed parameter tk; it preserves bounded treewidth, bipartiteness and girth, and changes maximum degree by at most max(1,t+1). For local L-Grundy (Scheffler's reverse-target dual), the maximum unrestricted sequence length and maximum sequence length whose vertices induce a connected set differ by exactly (t-1) z_TD(H). This is set connectivity, not prefix connectivity.

The bounded-degree-two/three cases of H have no cycle restriction beyond the formula. The theorem does not prove a global ratio upper bound for bounded-degree TD graphs.

## 3. ZTD: a sharper obstruction to component-local exchange, not global separation

Under ZTD, every vertex with exactly one white neighbor may color it, regardless of its own color, and a white isolate may self-color. Thus a nonempty white F is a stalled fort precisely if every graph vertex has either zero or at least two neighbors in F, and every vertex of F has at least two neighbors in F. A white set succeeds iff it contains no stalled fort: extra blue vertices cannot invalidate a singleton-neighbor move whose target remains white, and cannot invalidate D; a stuck nonempty terminal white set is a fort.

The A53 connected-complement argument (exact manuscript 744ea6d944a5b474dfca29a8e650f37ac3cd737e) applies to distinct-actor Z,ZD,ZT, not TD/ZTD. For ZTD even the much weaker local assertion "for every successful W, every adjacent seed s and every component C of G[W] adjacent to s, either W+s succeeds or W+s-y succeeds for some y in C" is false.

Use vertices 0..6 and edges

    01,05,06,15,16,23,26,34,36,45,46,56.

W={0,1,2,3,5}, S={4,6}, C={0,1,5}, s=6. White components are C (a triangle) and {2,3} (an edge). Success from W: 2->3 by T, 3->2 by Z, 4->5 by Z, 0->1 by T, 1->0 by Z. However W+s and each of W+s-{0}, W+s-{1}, W+s-{5} is itself a stalled fort: every white vertex has white degree >=2, and every row has 0 or >=2 white neighbors (directly from the edge list). The obstruction is not global: for example W+s-{2} succeeds by 3->6, 2->3, 4->5, 0->1, 1->0, each singleton rule legal; and that white set is connected. Thus a component-push proof for ZTD cannot merely weaken A53's confined-reversal lemma to arbitrary one-vertex exchange in the chosen component.

A useful universal exchange without localization does hold: let W succeed, s outside W, and W+s fail. The union F of all stalled forts in W+s is itself a stalled fort (row counts never become one under union; internal degree>=2 persists). Every such fort contains s, since W is good. F-s is not a fort, and every surviving member still has degree>=1 (it lost at most one neighbor); hence some row x has exactly one neighbor y in F-s, including the case of internal degree one. F itself is stalled, so x is adjacent to s and its only neighbors in F are s,y. Every fort in W+s contains s and must contain y. Consequently W+s-y succeeds. The row x need not lie in the desired white component, as the explicit counterexample shows. Global ZTD equality, an alternative connecting algorithm, or a genuine ZTD separation remains open in this dossier.

## 4. Evidence and scope

The standard-library replay `sims/td_amplification_agent54.py` independently checks literal original single-target T/D reachability (all branches) against paired-greedy reachability and the effective core formula on 94 fully enumerated labeled lifts of every connected labeled core of order at most four, with all lift orders <=16. It checks 2,796,920 initial white states, 188 exact unrestricted/constrained optima, 20,000 seeded-random residual states and the seven-vertex ZTD obstruction. Local PASS. The analytic proofs do not depend on these finite tests.

Source and scope: Scheffler, *On the Parameterized Complexity of Grundy Domination and Zero Forcing Problems*, arXiv:2508.18104, Definition 4.4 and Theorem 4.5 in the indexed earlier text (pp.18-19), defines local L and its TD dual; connected-set variants appear in Theorem 4.19 (p.27). A53's earlier proof isolates TD/ZTD as unresolved companion directions. Targeted searches on 2026-12-05 for connected local L-Grundy equality/separation and complement-connected TD found the source and general Grundy literature but no equivalent amplification formula. This is bounded priority evidence, not an exhaustive novelty or original-source open-problem claim. No new verified-original count. No formal-kernel verification claimed.
