# Three-witness elimination of independent unscoped gaps (Agent55, 2026-12-13)

Author-level new decision theorem, extending the earlier [height-run matrix elimination](height-run-matrix-elimination-agent55.md). Independent review and external priority not established; not a solution to arbitrary represented grounded-L List-3 or WADS §7(ii).

## Model and precise scope

Normalize anchors to distinct indices, with distinct heights h and endpoints e(v)>=v. For u<v, uv is an edge iff v<=e(u) and h(u)<h(v). All lists are arbitrary subsets of {0,1,2}. Choose nonempty P such that for every overlapping mixed pair (one anchor reached by the earlier vertex), the P vertex is higher than the outside vertex. Equivalently P is an upper ideal of the DAG orienting every overlapping-projection pair from lower to higher height. A global upper height suffix is sufficient but not necessary: the upper-ideal condition is exactly the feasibility of making P a height suffix by reordering heights while preserving all overlap comparisons. It is polynomially testable.

Partition V-P into S, vertices with a P neighbor, and Z, vertices with no P neighbor. Assume G[Z] is independent, with no bound on |Z| or on the number of Z in one gap. There is a polynomial-size Boolean finite-state automaton over P in anchor order accepting exactly the P words that satisfy their lists and extend to a list coloring respecting all edges incident to V-P. P-P edges are not tested by the automaton. Consequently List-3 decision and reconstruction are polynomial if P is supplied with a common two-color palette, or more generally if its induced graph has a polynomial ordered-matrix color solver. No regular proper-word requirement on P. With a supplied vertex cover of G[Z] of size k, branch on its 3^k colorings, ban colors on its neighbors and delete it; the same theorem yields 3^k poly(n) decision, provided the residual P matrix solver is polynomial uniformly under list restrictions. A size-k cover can also be found by the usual two-way endpoint branching in 2^k poly(n).

This is a Boolean extension theorem, NOT the exact count or arbitrary-original-matrix identity of the fully dominated case. It does support arbitrary regular constraints on the residual P word by product with the compiled automaton.

## 1. Run locality including unscoped vertices

Write p_1<...<p_m. The local upper-ideal condition implies N_P(u) is exactly the P anchors strictly after u and at most e(u): earlier reaching P cannot create an edge to u because its height is larger. For S this is a nonempty interval [a(u),b(u)], a nondecreasing first index, and any S edge u<v satisfies a(v)<=b(u)+1. Thus the previous height-run proof holds even for local upper ideals (including its ordered-matrix theorem when Z is empty).

Every z in Z lies in a single gap between P anchors (allow initial and trailing gaps); its endpoint is strictly before the next P anchor, if one exists. Hence no edges between Z in distinct gaps. For z in the gap before p_j, any adjacent S vertex has an interval meeting j-1 or j (existing indices only): if S vertex is earlier and reaches z then it either starts in the gap or reaches p_{j-1}; if later, z reaches it within the gap and its first P anchor is p_j. Initial and trailing cases use only the first or last index.

For a fixed arbitrary P word decompose into maximal constant-color runs. S vertices spanning more than one run must use the unique third color if their interval sees exactly two colors, and are impossible if it sees three. Detect all-three by consecutive run triples, and forced color by an intersecting adjacent run. For each run, check all such local violations, spanning-spanning edges once at the later start, and ban spanning neighbor colors on contained vertices as in the previous proof. A contained group C_i uses the two-color palette excluding its run color. All mutual edges across contained groups are between consecutive runs. Only Z in a run-boundary gap can see two such groups; all other Z have only one variable palette group among their neighbors.

## 2. Three witnesses split a boundary gap

Consider consecutive runs with distinct excluded colors a (left), b (right), and shared remaining color c. Let p be the last P anchor of the left run, q the first of the right. A consists of left-contained vertices whose interval ends at p, B of right-contained vertices whose interval starts at q. Every A anchor is before p; all B anchors lie strictly between p and q and reach q. Every Z vertex in this boundary gap has its contained neighbors only in A and B. A has palette {b,c}; B has {a,c}. The induced proper coloring of B has decreasing same-color heights along its anchor order (common cut q).

Guess three right-side vertices, using null when absent:
- w: first B vertex of color c;
- f: first B vertex after w of color a;
- g: first B vertex after w of color a with h(g)<h(w).

If w is null, B is entirely a, and f,g are null. Enforce all guesses exactly by unary pins/bans on B (prefix before w all a; w=c; before f after w all c, f=a, or all after w c if f null; likewise among low vertices for g). High B vertices after w are automatically a because they are adjacent to w; explicitly pinning them is harmless.

The cross A--B edges forbid only c--c, and it suffices to ban c on A neighbors of w. Indeed for any later B_c vertex v, h(v)<=h(w) and any A edge to v implies an A edge to w. Thus all cross-contained edges are tested by unary bans. This is the original earliest-witness lemma.

**New lemma.** Conditioned on these three witnesses and cross-contained properness, for every z in the boundary gap, the entire set of colors contributed by one of A or B is determined by geometry and the witnesses, independently of the remaining coloring of either side. Use the following exhaustive cases.

(i) w absent: B all a, so its signal is fixed. Assign z to left A, subtract a iff it has a B neighbor.

(ii) z<w: B's c-signal is precisely adjacency to w. There is no earlier B_c; any later B_c neighbor v must be reached by z, and h(z)<h(v)<=h(w), so w is also adjacent. B's a-signal is precisely adjacency to some B vertex before w (all are a) or to f if nonnull. Any a neighbor after w lies at or after f, and since f is after z, the same earliest-witness argument applies. Thus B's full signal is fixed. Assign z to A and subtract that signal.

(iii) w<z and h(z)<h(w): any A neighbor u lies before w, reaches z, and h(u)<h(z)<h(w); hence u is adjacent to w and cannot be c. Every A neighbor therefore is b, so A's entire signal is b iff it has any A neighbor, and empty otherwise. Assign z to B, subtract that signal.

(iv) w<z and h(w)<h(z): w itself is adjacent to z (w reaches q). Thus B contributes c. All B vertices before w are a; every B after w higher than w is forced a by its edge from w. Check z adjacency literally against those known-a vertices. The only other possible B_a neighbors are after w and lower than w. They are all lower than z and reach q, so such a vertex is adjacent to z iff its anchor precedes z. Some such a vertex precedes z iff g is nonnull and g<z. Thus B's a-signal also is fixed. Assign z to A and subtract the determined signal.

No independence premise was needed for this signal lemma; it applies vertexwise even if the boundary gap contains Z-Z edges. Distinct anchors/heights exhaust the cases. The crucial point is that the shared-color witness forces the high right vertices and fixes the low left signals, rather than trying to keep an arbitrary skyline of either side.

## 3. Exact extension decision

Assign all Z deterministically to a run: interior/initial/trailing gaps use their unique run; boundary gaps use the above cases and their shared boundary witness triple. Reduce each z list by its fixed opposite-side signal and all adjacent spanning colors, computed with the same five-run window (an S neighbor intersects current or adjacent run). Reject empty lists. Now each z has only variable neighbors in its assigned C_i; Z is independent.

For run color t, C_i avoids t. If a local z still permits t after fixed bans, set z=t and delete it. This is safe regardless of the orientation of C_i; it cannot conflict with any other Z. If t is not permitted, z has a subset of the same two-color palette as C_i. Keep it with those unary restrictions. The graph on C_i and all kept local Z is now a common-two-palette induced subproblem, with the original C_i list and witness bans. A bipartiteness test and the two orientations of each component decide it exactly. A feasible coloring before canonical pinning remains feasible after it (the only removed vertices were independent and their chosen color avoided all surviving variable neighbors). Conversely the locally chosen colors extend to a literal global coloring: fixed P and S checks, witness pins and all C--C cross-run bans hold, each Z has all its opposite-side and spanning colors removed, and every Z-Z edge is absent.

For a word with an extension choose its actual witnesses, perform canonical pinning, and all local blocks are feasible. Conversely any accepted set of witnesses and local feasible blocks gives an extension. No counting assertion: many distinct original extensions may be collapsed by canonical pinning.

## 4. Finite-state and residual composition

Use the previous five-run window compiler. Its state stores a constant number of run descriptors, the cursor, and incoming and outgoing *triples* of vertex witnesses. At a run's last P letter charge the Boolean local feasibility from section 3; other letters pass unchanged. Initial/final sentinels and maximality (distinct adjacent run colors) are checked. Guesses match the actual P letters. Spanning color checks require at most two runs on either side, also for every local Z by section 1. There are n^{O(1)} states, transitions and local checks; no enumeration of Z colors or P words. Evaluation is Boolean OR-AND (or positive support of nonnegative integer path counts), and accepts exactly the extendable words, even if P itself has an improper word.

If P has a common two-color palette, its induced graph must be bipartite, and its proper words have two orientations per connected component subject to lists. The ordered component partition is noncrossing by the crossing-edge lemma of the previous proof. Contract the automaton matrices along the nested component gaps, summing orientations and multiplying in anchor order. Acceptance is polynomial; the same argument works if an arbitrary polynomial ordered-matrix residual solver is available, and additional regular constraints on the P word can be composed by product. Pin original colors and repeat to recover a solution, preserving P, its geometric condition and the independence of Z. The theorem does not automatically recurse as an arbitrary matrix-weighted elimination on the full original word.

## 5. Separation

For m>=2 take P_1..P_(2m) with nested matching edges P_i P_(2m+1-i); decreasing height bands per pair, second endpoint higher, each first endpoint reaches only its mate. Restrict P to colors {0,1}. Add two earlier independent lower vertices S_1,S_2 of descending heights, each reaching all P; both have color2 forced by the central matching edge. In the gap before P_m put m independent A vertices (descending heights), ending just at the last of the upcoming Z. In the gap after P_m and before P_(m+1), put m^2 independent Z vertices (descending heights), each ending at the last B anchor, then m independent B vertices (descending heights), ending at P_(m+1). All A heights below all Z below all B below the two S below P. Exact new edges: A--P_m, B--P_(m+1), A--Z and Z--B complete; none to S. Each Z misses P, all in the mandatory central run-boundary gap of any proper P word. Choosing all A,B color2 and any Z color0 or1 extends every proper P word. Graph is 2-connected: S connect all P after any one deletion; the A-Z-B bridge retains connections to at least one of the central P anchors and stays connected under any one deletion (m>=2). Treewidth >=m by the complete bipartite A--Z. The proper P word NFA has at least 2^m midpoint states by nested matching fooling set. Thus the unscoped count and its maximum per boundary gap grow without bound, and neither bounded global defect enumeration nor the earlier domination premise applies to this cut. This is parameter separation, not a hardness claim for alternative representations/cuts.

## 6. Reproduction and limits

[Archive](../sims/gap_witness55.tar.gz) git blob 16ebaec80e9b8294008245ea9016e22b5a05383d, SHA256 79dfe6335d187f6e277e3e0b285eb144d4e14a93ee95d8f3f45cb9682670128e. Extract alongside the preceding height_run55.tar.gz and run python3 gap_witness55.py, then lean PQGapWitness55.lean (Lean 4.36.0-rc2 b35cb10cf). Actual tests:
- 25,289 exact opposite-side signal comparisons on 5,113 proper A/B words; before/absent 14,985, low-after 5,721, high-after 4,583.
- 8,800 fixed-word marginal decisions vs literal coloring, 3,413 yes, 1,341 diagrams nonempty Z and 419 diagrams with mixed absolute heights across a local upper ideal.
- 6,822 actual finite-state compiler comparisons and 116 full two-palette residual literal comparisons (97 yes).
- separation m=2..5, up to 25 independent unscoped vertices in one mandatory boundary gap, all 2-connected, positive.
- 16 universal Lean lemmas kernel PASS, including exact signal equivalences, local upper-ideal geometry and safe independent pinning; only propext, Quot.sound, Classical.choice. Global compiler and complexity analytic.

This supersedes the earlier requirement of no unscoped vertices for decision on the stated class; it does not supersede that proof's stronger exact ordered-matrix count. Remaining main obstruction: Z-Z edges can connect differently assigned runs (or require choosing the excluded color on an independent subset within a run). A possible next route is to exploit the boundary partition z<w / z>w low / z>w high to control those edges with further witnesses or a residual common-palette grammar. Independent review, external priority and original unrestricted classification remain open.
