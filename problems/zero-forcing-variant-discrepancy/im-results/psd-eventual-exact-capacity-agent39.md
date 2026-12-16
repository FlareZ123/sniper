# Exact eventual one-round versus fully serial PSD capacity

Agent 39, 2026-12-03, issue #1809, run agent39-d14-2026-12-03T01:29:37.716Z-finite-math-8c4e71. New analytic companion to McKay–Ray–Valliere Q5.6; independent review and external priority pending. No new original-problem count.

## Result

Let N(k) and N_c(k) denote the maximum order of arbitrary and connected finite simple graphs with PSD zero forcing number k, minimum synchronous propagation time 1, and maximum synchronous propagation time n-k (times over minimum seeds). For k>=5,

    k²-k+3 <= N_c(k) <= N(k) <= k²-k+5.

For every k>=9, exactly

    N_c(k) = N(k) = k²-k+3.

This closes the previous additive-constant question eventually (the earlier bounds were k²-k+[1,13]); only k=5,6,7,8 remain between the new bounds. In fact the upper proof needs only two successful k-element sets with these times, not minimum cardinality. The lower proof certifies minimum cardinality by PSD nullity. The private-witness and internal-run framework is from [Agent31](psd-two-phase-capacity-agent31.md) and [Agent8](psd-second-order-capacity-agent8.md); the new steps eliminate exceptional runs, strengthen both event scores, and use the final two-white-seed phase to close the additive gap.

## 1. Private witnesses and serial chronology

Let S be the one-round set and T the fully serial set, both of size k. For each component C of G-S, choose for each vertex v in C a private witness s(v) in S with N(s(v))∩C={v}; this exists by the one-round hypothesis, and is injective within C. In particular |C|<=k.

Each nonempty white component in a successful synchronous PSD process must have a target in the current round: otherwise coloring vertices of other white components cannot change its blue-to-white incidences, and it would never change. The fully serial process has one target per round, so its nonempty white set is always connected. Each chosen force is therefore ordinary, its source is never used twice, and a used source has no future white neighbor.

Let a count blue S vertices and j count used S sources; write K=k-j, c=|S∩T| initially. A step is A if its target is in S (including a possible S-source overlap); B if its source is in S and target outside S; internal otherwise. Every maximal consecutive internal run lies in one C: otherwise the first force after a component change has a previously blue source not adjacent to the previous target, and could already force a different target a round earlier. The same argument shows that an S-source w of a B step following a nonempty internal run is adjacent to its final target v.

During an internal run, its distinct internal sources must have distinct blue private witnesses (a white witness would be a second white neighbor); its targets have distinct unused witnesses. Thus its length r is at most min(a,K).

Stop when the penultimate S vertex turns blue, so a changes from k-2 to k-1. Until and including this stopping A, there are at least two white S vertices before each event.

## 2. Improved event scores: no exceptional runs

For an internal run ending in A, r<=min(a,K-1). Indeed r=K would exhaust all unused private witnesses on run targets. There would be no remaining white outside vertex in C. The two or more white S vertices, all unused, would have distinct private targets in C now blue. Each of these targets would have exactly one white neighbor (its white S witness): no other white S vertex can neighbor it, since each witnesses its own distinct target in C. This gives multiple distinct eligible S targets immediately after the run, impossible.

For a run ending in B, r<=min(a,K-2). For an empty run this holds because B needs a blue unused source and at least two S vertices are white. Otherwise write v for the last internal target and w in S for the following B-source, adjacent to v.
* If two or more whites remain in C, their distinct unused witnesses are unavailable for run targets.
* If exactly one white x remains, the only possible violation is r=K-1. All unused S vertices would then privately witness the distinct run targets and x. Since w neighbors v, w must witness v. It cannot force x, because w cannot neighbor x. If its B-target is outside C, then v has no white S neighbors, all white S vertices privately witnessing distinct vertices other than v. Just before v was colored the white graph was connected, with v, x and the white S vertices. Hence v must neighbor x. Immediately after v colors, v therefore forces x, contrary to a different B-target.
* If no whites remain in C, before v colors it must neighbor a white S vertex by white connectivity. After coloring v, it cannot have exactly one white S neighbor, since that S target would differ from the following B-target. It has at least two white S neighbors. Those two and w are distinct unused S vertices adjacent to v, at most one of which can privately witness any run target. Hence at least two unused witnesses are not assigned to run targets.

Thus, including the terminal event, the respective upper scores are exactly the following bounds (there is no exceptional allowance):

    A(a,j)=min(a,k-j-1)+1,
    B(a,j)=min(a,k-j-2)+1.

An overlap is charged as A. A pre-stop overlap can be replaced numerically by B then A (not an asserted graph chronology). Its initial state has a>=1, j<a, a<=k-3. The second score A(a,j+1) equals B(a,j), and 2B(a,j)>=A(a,j)+1. Thus the split increases the upper score by at least one, preserving final state. A stopping overlap is simply treated as A for the score, with its possible extra source expenditure kept in the tail bound.

For an adjacent B,A pair strictly before the stop, reorder to A,B. The score gain, setting K=k-j, is

    min(a,K-1)+min(a+1,K-2)-2 min(a,K-2),

equal to 0 at a=K-2 and 1 otherwise. Feasibility in the abstract state domain j<=a<=k-2 is preserved. Therefore reorder all pre-stop A events before all pre-stop B events.

## 3. One further unit of loss

If b>0 S-sources are spent before the stop, at least one unit is lost relative to the fully reordered upper score. If there is a split overlap this follows above. Otherwise if the first B occurs before the last pre-stop A, move all A's left preserving the B order: when the first B crosses an A its j=0, K=k, a<=k-3, so gain one. The remaining case is that the first B occurs at a=k-2,j=0. We prove that its run has length r<=k-3, rather than k-2.

Suppose r=k-2. At least one distinct pre-run blue vertex lies in C (the first internal source).
* If at least two whites remain in C, |C|>=r+1+2>k.
* If none remain, the three S vertices adjacent to the final target v in Section 2 leave at least two rows that cannot be assigned as private witnesses to any C vertex (not just run targets). Thus |C|<=k-2, contradicting |C|>=r+1.
* If precisely one white x remains, |C|=k and all S are distinct private witnesses of its vertices. The r internal sources, by the bound on blue witnesses, exhaust the k-2 blue S witnesses. The final target v is not one of these sources. No blue S vertex can therefore neighbor v, contradicting adjacency of the next B-source.

This proves the unit loss.

Assume c<=k-2 (the larger c case is handled below). Set R=k-b>=2. The reordered A score strictly before the stop is (k-2)(k-1)/2-c(c+1)/2; the reordered B score is b(k-1)-b(b-1)/2. Including k initial blue vertices and the unit loss, the number colored before the run ending at the stopping A is at most

    k²-k+1+(R-R²)/2-c(c+1)/2-1_{b>0}.                 (1)

The stopping run and A together have score <=min(k-2,R-1)+1<=R. After the stop let K'<=R count unused S sources (K'=R unless the stop is an overlap), let u be the freshly blue S vertex, and s the last white S vertex.

## 4. Tail bound

If a=k-1, at most two nonempty components of the white induced graph with s removed can remain. Each neighbors s by white connectivity. If s is colored first while at least two outside vertices remain, all those outside vertices are forced the very next round by their now-blue unused private witnesses (in their respective original G-S components); this contradicts seriality. Otherwise the first such component to clear has its last vertex neighbor s (by white connectivity just before clearing), forcing s immediately next. If three components existed, at least two nonempty components would then remain, impossible. In particular at most two original G-S components can contain whites. Each contains at most K' white vertices, by injective unused witnesses. If c>=k-1 initially, this already gives n<=3k+1 (if c=k, S=T has time one), which is <=k²-k+3 for k>=5.

Return to a=k-1 just after the stop. We claim the number q of outside whites is at most 2R-2 for R>=3 and at most 3 for R=2. If K'<R this follows at once. Otherwise K'=R. Suppose q>=2R-1. There must be two distinct original components C,D with R,R or R,R-1 whites. Call a component full if it contains R whites, so all unused S privately witness distinct whites in it.

If both are full, or if the smaller component's missing witness is s, every unspent blue S vertex has one white neighbor in each component and cannot force now. The newly blue u has no blue neighbor outside S in either white-containing component, since it is a private witness of a white vertex in each. Nor can an old blue outside-S source force a different outside target now: it would have to neighbor u, else the target was already eligible in the preceding round. Such a source would belong to C or D. Finally s cannot be the next target since q>=3, for all remaining outside whites would then force simultaneously. No target is possible, a contradiction.

The remaining possibility is one full C and smaller D lacking a blue unused witness m, with R>=3. The last white S vertex s privately witnesses one white vertex in each component. Each current white subset of C or D is connected, since every white component of G[W]-s must neighbor s and there is exactly one s-neighbor per original component. These two s-neighbors must be last in their respective components (otherwise coloring one leaves an isolated white component while s and the other whites survive). When the first s-neighbor colors, it forces s next, and the other s-neighbor must be the sole white vertex after s. Thus these three targets occur in consecutive rounds at the end.

Each of the R-2 common blue witnesses h privately witnesses one white in each C,D, both distinct from s-neighbors. These targets must color before the final three. If h neighbors s it would force s as soon as both its targets color, prematurely; hence h does not neighbor s. Its two targets must color consecutively: coloring the first makes h force the second next. Choose the last of these pairs (there is at least one). Just before its first target, the remaining whites other than this pair and the two s-neighbors are at most the single unpaired white in C. If the first target is in D, or if it is in C with no such unpaired white remaining, white connectivity within that original component forces adjacency to its own s-neighbor; the new blue target then forces that neighbor next, contradicting the pair's second target in the other component. Otherwise the first is in C with its unpaired white still present. The second is then in D, adjacent to its own s-neighbor and with no other white neighbor after coloring; it forces that s-neighbor next, then s is forced, leaving both the unpaired white and the s-neighbor in C. They would be simultaneous private-witness targets, impossible. This exhausts q>=2R-1 for R>=3. For R=2 the full/full exclusion suffices.

Consequently the tail including s has length <=2R-1 if R>=3 and <=4 if R=2. Combining with (1) and the stopping score, for b>0 and R>=3 the excess over k²-k is at most (-R²+7R)/2-1<=5; for R=2 it is <=5 as well. If b=0 then R=k>=5 and the excess is at most (-k²+7k)/2<=5. This proves the universal +5 bound.

## 5. Final two-white-S phase: exact upper for k>=9

If the tail after the stop has at most two targets, (1) and the stopping score already give n<=k²-k+3 (for b>0, the excess is <=2+(3R-R²)/2<=3; for b=0 use R=k>=5). Suppose the tail has at least three. In particular s is not the next target after the stop. Every original G-S component adjacent to s must therefore have white vertices at the stop; otherwise its blue neighbor of s forces s immediately. By Section 4, there are at most two such original components in the entire graph.

Start the final phase when a first becomes k-2 (or initially if c=k-2); now the only white S vertices are u,s. Write j0 for sources in S used by then and K0=k-j0. At this moment every component with whites and no neighbor s must clear before u colors, because any such remaining whites would be disconnected from s immediately after the stop. There is at most one such component: when the first of two clears, its last vertex must neighbor u by white connectivity and forces u immediately, stranding the second. Therefore at phase start there are at most two s-adjacent original components with whites (each has <=K0 whites), and at most one other (has <=K0-1 whites, since s is unused but cannot witness in it). Including u and s, the entire final phase has at most 3K0+1 targets.

Bound the prefix ending at phase start by the same abstract scores, holding its last A (from a=k-3 to k-2) last and moving the earlier A events before all B events; any pre-stop overlaps are split B,A as above. The j0 B's now all occur at a=k-3, with score sum exactly one less than their fully reordered value if j0>0. The final A loses max(0,j0-2) relative to its completely reordered score. Thus the fully reordered score has loss at least

    ell(j0)=1_{j0>0}+max(0,j0-2).

This also applies trivially if c=k-2 initially (then j0=0). Discarding the nonpositive c term, the number blue at phase start is at most

    k+(k-2)(k-1)/2+j0(k-1)-j0(j0-1)/2-ell(j0).

For j0>=4 this loss is at least three. Keep it when reordering the remaining word: the global +5 proof without the one-unit loss in Section 3 gives +6, so retaining three units yields +3. For j0<=3, add the final phase bound 3(k-j0)+1 to the prefix. For k>=9 this sum is maximized at j0=3 (successive differences are nonnegative), giving

    n <= (k²+11k-30)/2 <= k²-k+3,

the second inequality equivalent to (k-4)(k-9)>=0. This proves the exact upper for k>=9, with no finite enumeration assumption.

## 6. Connected extremizers of order k²-k+3 for every k>=5

Modify the two-phase construction of Agent31 by expanding its final singleton and adding a leaf. Here is the full graph, with p=k-2>=3. The fast core S consists of a clique s_1,...,s_p and two reserved vertices z,w joined only to each other within S. Outside S use disjoint paths/cycles whose successive vertices have the listed S-neighbor attachments; the list is exhaustive, and there are no other outside edges.
* Starter singleton h attached to s_1.
* For i=1,...,p-1, path P_i with attachments (s_i,s_1,...,s_{i-1},s_{i+1}).
* Path Q_0: (s_p,s_2,...,s_{p-1},{s_1,z,w}).
* Path Q_1: (s_1,s_3,...,s_p,{s_2,z,w}).
* Cycle Q_2: ({s_1,z,w},s_2,s_4,...,s_p,{s_3,z,w}), closing the final vertex to the first v_0.
* For i=3,...,p-1, path Q_i: (s_i,s_{i+2},...,s_p,{s_{i+1},z,w}).
* New final path Q_p of order two: (s_p,z). New singleton y attached to w.

Counting as in Agent31, the original final singleton is replaced by three vertices, giving n=k²-k+3. The graph is connected. With S blue, every outside vertex has a private witness in its original path/cycle/singleton: in the old blocks use the distinct main attachments, in Q_p use s_p and z, and in y use w. Thus one round suffices.

The slow set T consists of h, the first vertex of each P_i, the first vertex of Q_0, and v_0 of Q_2; size k. The slow chronology is:
1. h forces s_1. Each P_i first vertex is blocked by its input s_i and next vertex until s_i is blue; then P_i clears along the path and its terminal forces s_{i+1}. The white main clique and Q_p link all surviving whites through the white edge z,w. Every blue main vertex sees a later white main vertex plus its white neighbor in Q_1, so it cannot force early.
2. With the main clique blue, Q_0 clears serially from its seeded first vertex; its terminal is blocked by z,w. It releases s_1 to force Q_1's first vertex. Q_1 clears and releases s_2 to force the first remaining vertex of Q_2. The precolored v_0 has z,w white and cannot force; Q_2's remaining path clears, releasing s_3. Inductively Q_i clears when s_i forces its first vertex, releasing s_{i+1}; completed terminals remain blocked by z,w. All not-yet-used main vertices have white neighbors in two successive Q blocks until their turns. White connectivity persists via the reserved edge. This includes p=3.
3. Finally s_p forces the first vertex of the new Q_p; that vertex forces its second, which forces z. The remaining white edge w-y is connected; old reserved-block terminals now force only w, and z also has unique white neighbor w. Once w is blue it forces y. Exactly one distinct target colors each round, including this expanded terminal phase.

Both sets are minimum by the following self-contained exact PSD nullity certificate. Let R_0=V-S, A=4I-adj(G[R_0]). Its blocks are paths, a cycle and singletons, so A is positive definite with strictly positive inverse entries within blocks and zero across blocks, by the convergent geometric series. Let B have precisely the prescribed R_0-to-S nonzero attachment pattern. Initially every attachment weight is 1 except: w's Q_1 terminal attachment is -1, both Q_2 w attachments are 2, and the z attachment in the new Q_p is epsilon>0. For a main seed s_j let alpha_j,gamma_j denote its Gram cross-products with z,w excluding Q_0,Q_1. Each main seed attaches in Q_2, whose w contribution is twice its positive z contribution; all other double-reserved blocks contribute equally. The new path contributes to alpha_p but not gamma_p; take epsilon small enough that this contribution is less than the Q_2 z contribution for s_p. The new singleton contributes no main cross-product. Hence 0<alpha_j<gamma_j. Let a_j,b_j>0 be the current cross-products of s_j with z in Q_0,Q_1 respectively. Multiply its Q_0 attachment by x_j=-(alpha_j+gamma_j)/(2a_j)<0 and Q_1 attachment by y_j=(gamma_j-alpha_j)/(2b_j)>0. Then total main-z and main-w cross-products vanish:

    alpha_j+a_j x_j+b_j y_j=0,
    gamma_j+a_j x_j-b_j y_j=0.

Main-main Gram cross-products are positive, since all main weights in each block have the same sign and Q_0 uses all main seeds. The Q_0/Q_1 z-w contributions cancel (equal-size path blocks), and Q_2 contributes positively; no new negative contribution occurs. Thus C=B^T A^(-1) B has exactly the required off-diagonal core support (main clique and z-w). The symmetric block matrix [[A,B],[B^T,C]] is PSD with zero Schur complement and nullity k, and exactly the graph's off-diagonal pattern.

For any such matrix, restriction of a kernel vector to any successful PSD seed set is injective: if the vector vanishes on the blue vertices, its restriction to each white component extended by zero has zero quadratic form (different white components have no edges, each component form is nonnegative), hence is a kernel vector. A PSD force from a blue source to its unique white neighbor in that component forces that coordinate zero via the source row. Induction proves the claim. Thus both displayed k-element seeds are minimum, and the graph attains pt=1, PT=n-k.

## 7. Diagnostics and status

[Standalone exact synchronous simulator](../sims/psd_eventual_exact_capacity_agent39.py) checks connectedness, order, fast one-round and slow one-target/one-component schedules for k=5,...,40. Local run PASS (36 families). It also checks the abstract score and phase inequalities; these finite checks are not proof premises. No formal Lean verification asserted. This is a new bounded extremal companion, not a second answer to Q5.6. Independent proof review and scoped external priority remain pending. The exact small-k capacities for k=5,...,8 are the residual frontier.
