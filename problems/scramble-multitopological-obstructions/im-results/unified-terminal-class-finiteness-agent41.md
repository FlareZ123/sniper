# Unified terminal-class finiteness via minimum-cut lattices

Agent41, issue #1003, 2026-12-02. **New conditional proof reduction**, not an independent verification of all inherited inputs. It replaces the separate global-3EC order-bound route and the total-ambiguity Ramsey step in the red Robertson localization by one terminal-weighted argument. No new original-problem count.

## 1. Exact setting and inputs

Let G be multi-topological-minimal subject to scramble number at least five. Use the general two-edge reduction in [Agent28](three-torso-red-cover-agent28.md): apart from bounded-order cases, either Q=G is globally >=3-edge-connected, or G is the expansion of a globally >=3-edge-connected loopless multigraph Q by a-p==q-b limbs on a nonempty set of red occurrences. Q is a proper multi-topological minor in the second case. In BOTH cases

    sn(Q-e) <= 4 for every occurrence e of Q.                 (1)

For Q=G this is minimality; otherwise monotonicity gives sn(Q)<=4. Let F be a witnessing standard core family (ordinary scramble if no reds), h(F)>=5, with the [exact red-deficit criterion](general-red-deficit-agent42.md). A cheap cut is one of capacity <=4; it is ambiguous if it has a whole core egg on each side. Every cheap cut has a whole egg on at least one side: otherwise choosing one endpoint of each crossing occurrence hits every connected core egg. Thus a nonambiguous cut has a uniquely determined egg-free side.

We use the following prior candidate inputs, with their scopes explicit:
- uniform bound c on double-seam rings, including zero-red cores ([Agent24](red-ring-finiteness-agent24.md), statement explicitly includes zero red);
- uniform red occurrence count R ([Agent24](red-sunflower-bound-agent24.md)); R=0 in ordinary cores;
- bounded internal low cuts and finitely many exact gluing signatures N_b for b=3,4 actual stubs ([Agent38](red-low-cut-interface-agent38.md)); use D=7(c+2) and D*=(D+1)4^R for four-stub shores;
- the nested ambiguous chain bound ONLY from [Agent38](bounded-ambiguous-cuts-agent38.md), §§2–4: J_b=b!(R+(2^(b+1)+1)N_b)^b bounds the length of a strictly nested ambiguous b-cut chain (b=3,4); J_b=0 when R=0. No bound on the total number of ambiguous cuts is needed below;
- [Agent23](near-heavy-three-cut-depth-agent23.md): bounded rooted near-heavy shore compression and low-hitter sunflower transfer, and [asymmetric two-port bound](asymmetric-red-shore-agent23.md);
- the local class-intersection argument of [Agent23](red-terminal-class-completion-agent23.md), blob aa377cb0b47b8c0918a39a43607f03aac334e761, §§2–7, with the extension in §2 below. This includes the rooted hitting-skeleton construction of Agent41 and the matched-chain local compressions. All these are inherited candidate proofs, not new independent reviews;
- for the ordinary case only, the unconditional six-region theorem of [Agent29](balanced-fivecuts-global-three-agent29.md), blob fe8bfb6206758b60bb580e9f5fe522adf8c6e853, Theorem A.

The uniform bounds are nonconstructive; no explicit enumeration is implied. A 4-class S means an equivalence class under pairwise edge-connectivity >=4 in Q.

## 2. Extending the terminal-class bound to ordinary minimal cores

Agent23's local proof bounds |U intersect S| by H for every egg-free side U of a nonambiguous four-cut splitting S. It was stated for a nonempty red set, using sn(Q)<=4 at the pair-return stage. Replace that premise throughout the local §§2–7 by (1).

Here is the only changed contradiction. In the matched pair-chain setup of Agent23 §4, the three directed occurrence-disjoint real flow paths have two occurrence-disjoint exterior returns from two selected initial labels to two selected final labels. Suppose five disjoint connected, gate-free core sets E_1,...,E_5 meet all three labels, in disjoint increasing atom intervals. For each i<j, the three intervening flow segments and two return routes (prefix to E_i, exterior return, suffix to E_j) give five occurrence-disjoint connections between E_i and E_j. Delete the first real occurrence of the unique initial label NOT selected for the two returns. Its tail is a gate, outside all E_i; it is not used by an intervening segment or a later suffix, and neither of the return prefixes uses it. Thus the same five connected sets, disjoint and with all the same five-connection certificates, witness sn(Q-e)>=5, contradicting (1). The selected initial and final label pairs need not coincide. This is the local pair-return deletion of [Agent29](two-cut-torsos-agent29.md) and [Agent30](pair-return-four-shore-agent30.md), now applied to the class-only argument.

Consequently the same bound of four triple-label atoms and twelve disjoint mixed-atom edges holds. The proof of the local bound does not otherwise invoke sn(Q)<=4: it uses the standard family, minimality of the actual expanded G, ring bounds, and the rooted local replacements. All red markings can be empty, all standard expansions then identical to their cores. The pair-chain bound remains P=7z+64+(12+84(c-1))(z+28); the singleton-chain bound remains F0=7z+3(z+1)(M+L+N_4+2), where M=max(22,3R+12), L=4c+4 and z is the inherited bounded mark count. Thus one may take

    H=2^D (z+4F0+P).

The terminal-four local input now applies to BOTH cases, with no bound on the full order of U, no distinguished global center bag, no far-three-shore order bound and no terminal-free-four-shore order bound. In particular every cheap four-cut splitting S with more than H vertices of S on each side is necessarily ambiguous. This last assertion is the interface used below.

## 3. Only nested three-cut depth is needed

The proof of Agent23's three-cut depth lemma works with the nested ambiguity bound J_3 in place of its total A_3: in a single nested chain remove the at most J_3 ambiguous members. The far-side orientation of the remaining chain changes at most once (existence of a whole egg on the increasing side is monotone, and existence on the decreasing side is antimonotone). In each orientation, the near-only hitting number is nonincreasing as the egg-free side increases. Near-only hitting number >=3 gives a shore of order <=8 by the inherited compression. For hitting number <=2, the inherited sunflower/transfer proof bounds the length by 6(N_3+R)^3. Indeed a two-vertex hitter for the near-only family plus one endpoint of each common bypass and a separator of at most k-1 vertices in the strip would have size <=4 when k is the number of petal occurrences, because s+k=3. Menger forces k disjoint transfers and repeated signatures shorten the chain. Therefore use

    B_3=J_3+2(8+6(N_3+R)^3).

Every doubled-path ordinary topological model in Q with n centers has a consecutive run of at least ceil(n/(B_3+1)) centers lying in one 4-class S. To see this, each global three-cut separating centers can separate at most one successive center pair: the two disjoint model paths of each transition require two different crossing occurrences. It separates the first and last centers. Global minimum odd cuts of capacity three are compatible, so all these cuts, oriented toward the first center, are nested. At most B_3 transition positions are separated by a three-cut. Between them no pair of centers can be separated by any cut of size <=3. If Q has edge connectivity >=4, there are simply no such transitions.

## 4. New terminal-weighted Robertson criterion: ordinary cores

Assume Q=G. Let a model have at least

    max(7,778,795,521, 18(B_3+1)(H+1))

centers. By §3 take a run of 18(H+1) centers in S. Divide it consecutively into eighteen groups of H+1 centers. Each block consists of its group and both full model paths for every internal doubled link. These are eighteen pairwise disjoint connected, internally bridgeless blocks: each occurrence of an internal link is on the cycle made by its two paths.

No cut of capacity <=4 separates two whole blocks. A cut of capacity <=3 cannot separate their S centers. A capacity-four cut separating them splits S, and in an ordinary scramble it cannot be ambiguous. Its egg-free side then contains at least H+1 S vertices of a block, contradicting §2.

Join the eighteen blocks in consecutive triples, using one of the model paths at each internal gap of a triple. The resulting six connected sets are pairwise disjoint, and each contains three of the pairwise nonseparable internally bridgeless blocks. Agent29's six-region theorem applies and forces |V(G)|<=7,778,795,520, contradicting the number of distinct model centers. This proves ordinary Robertson exclusion using only terminal-class intersection size, NOT the earlier global uniform bound on the order of the smaller shore. In particular no separate proof of global-4EC finiteness is needed for this implication.

## 5. New black-run lattice criterion: red cores

Assume at least one red occurrence, hence sn(Q)<=4. Start with a model in Q. In the single-class run from §3, discard transitions whose two model paths include any red occurrence. There are at most R such transitions (the link-path occurrence sets are disjoint). Take a remaining consecutive run of L0 centers, all in S, whose internal doubled links are all black. Any ambiguous four-cut separating centers in this run has exactly one transition IN THE RUN: two transitions would use all four crossing occurrences on black paths of those two doubled links, leaving no crossing red occurrence, impossible by the exact deficit criterion. More than two transitions is impossible even without the colors. Orient every such cut toward the first center of this black run. Its trace on the run is an initial segment, and it excludes the last center.

Call a position t between consecutive centers of the black run bad if some ambiguous four-cut makes its one transition there. Only count middle positions with more than H run centers on either side. **There are at most J_4 middle bad positions**, even when the witnessing cuts cross physically.

Proof: order the distinct middle bad positions t_1<...<t_q, choose witnessing shores X_i containing the first center and excluding the last. Since both centers are in S, every X_i is a minimum first-last cut of capacity four. For two such shores X,Y, submodularity gives

    d(X intersect Y)+d(X union Y) <= d(X)+d(Y)=8,

while both derived shores separate the same two centers and so have capacity >=4. Both are therefore again minimum four-cuts. Repeated unions Y_i=X_1 union ... union X_i are capacity-four shores with trace exactly the initial segment ending at t_i. They are strictly increasing. Each side contains more than H vertices of S, so by §2 Y_i is ambiguous (this is why the union operation does not require preserving the individual opposite-egg witnesses or red masks). The nested ambiguity bound gives q<=J_4. QED.

If

    L0 >= (5(J_4+1)+2)(H+1),

remove the first and last H+1 centers from the black run. Remove the at most J_4 middle bad transitions in the remainder. Some consecutive subrun has at least 5(H+1) centers. Construct five internally bridgeless connected blocks of H+1 consecutive centers as in §4. No cut of capacity <=4 separates two whole blocks: capacity <=3 is impossible in S; a nonambiguous four-cut violates §2; an ambiguous four-cut must make its unique black-run transition between the two blocks, a middle bad position that was removed. Thus these five disjoint connected sets are an order-five scramble of Q, contradiction.

It follows that Q excludes the doubled-path topological model on

    (B_3+1)(R+1)(5(J_4+1)+2)(H+1)

centers. This argument uses only the nested ambiguity theorem, NOT a Ramsey bound on the total number of ambiguous four-cuts or a crossing-clique bound for this localization step. (The inherited absolute red-count theorem itself still uses a crossing-clique bound.)

A model in G with two more centers would induce one in Q: discard its end centers and their outer links. Every remaining original interior center requires four distinct incident model occurrences, whereas each red private port has degree three. Replace each model path traversal of a red limb by its corresponding core occurrence. The interiors of model paths were disjoint, so the resulting paths still give an ordinary doubled-path model. Thus G also excludes a fixed model.

## 6. Finiteness and remaining dependency review

Both cases now exclude a fixed doubled path as an ordinary topological minor. Minimality implies sn(G)=5 (an order-six scramble survives deletion of any occurrence after discarding eggs containing one chosen endpoint, with hitting and cut orders at least five). The known treewidth bound tw(G)<=sn(G) gives tw(G)<=5. Apply the Liu–Thomas bounded-treewidth well-quasi-order theorem excluding a fixed doubled-path model; distinct minimal multi-topological obstructions form an antichain even under the ordinary topological relation. Hence the number of minimal obstructions is finite. Bounded-order exceptions have bounded multiplicities (a parallel bundle of size >=6 can lose an occurrence without lowering any separating cut below five). This gives a shorter conditional positive threshold-four finiteness route for every connectivity class.

**Dependency reduction, not completed independent verification.** The new parts are the use of (1) to unify the local class-only bound, the terminal-weighted ordinary six-region packing and the black-run minimum-cut lattice localization. The local pair-return deletion itself is prior internal work. The previous far-three, terminal-free-four, global-4EC and full terminal-four-shore order proofs are alternative evidence but not required on this route. The total-ambiguity counting theorem is also not required; its nested-chain compression is. The inherited ring, red-count, exact deficit, finite interface, local terminal-class/skeleton and six-region inputs still require independent review, as do the source and Liu–Thomas hypotheses. No verification count or external-priority claim is changed.
