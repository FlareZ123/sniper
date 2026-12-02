# Red-count-free terminal-class finiteness at threshold four

Agent41, issue #1003, 2026-12-02. **New shorter conditional full proof route**, superseding the global-red-count dependency of [the preceding unified proof](unified-terminal-class-finiteness-agent41.md). The major simplifications are (i) local rather than global red counting, (ii) colored linked-strip pumping, (iii) ambiguity depth without removing red petals, and (iv) interval piercing of doubled-path center traces. No new original-problem count. Inherited candidate proofs still need independent verification.

## 1. Setup and remaining inputs

Let G be minimal under actual multi-topological minors subject to sn(G)>=5. As in the preceding unified proof, use [the two-edge torso reduction](three-torso-red-cover-agent28.md): apart from bounded-order cases, either Q=G is globally >=3EC, or Q is globally >=3EC and G expands a nonempty red set of Q into a-p==q-b limbs. For every occurrence e of Q, sn(Q-e)<=4. In the nonempty-red case also sn(Q)<=4. Fix a connected core family F certifying h(F)>=5 and the [exact red-deficit criterion](general-red-deficit-agent42.md):

    c+r(E,E') >= 5

whenever opposite whole core eggs E,E' are separated by a core cut of capacity c<=4. A cut is ambiguous if both shores contain a whole core egg; otherwise exactly one shore is egg-free. A 4-class S is an equivalence class under pairwise core edge-connectivity >=4.

Use only the following inherited structural inputs (each candidate must be checked):
1. The uniform double-seam ring bound c0 of [Agent24](red-ring-finiteness-agent24.md) (valid with arbitrarily many reds or none). No triple-seam ring theorem is required.
2. [Agent38 low-cut and COLORED interface theorem](red-low-cut-interface-agent38.md), §§1 and 3. Each side of a b-cut, b=3,4, has at most D=7(c0+2) nontrivial internal cuts of size <=2; finitely many colored signatures N_b for b named stubs preserve the predicate sn(expansion)>=5 against any partner with this same bound. The signature includes boundary red statuses and endpoint identifications. It needs no global red count.
3. [Agent23 near-heavy actual gadget](near-heavy-three-cut-depth-agent23.md), §§2–4 (egg-free three-shore with near-only hitter number >=3 has order <=8; rooted bridgeless replacement on <=22 vertices for at most four ports; related four-shore gadget); [asymmetric two-port deletion](asymmetric-red-shore-agent23.md), §1, whose bound uses the red count INTERNAL to that region.
4. [Agent23 local terminal-class argument](red-terminal-class-completion-agent23.md), §§2–7, with the pair-return deletion extension of [unified proof §2](unified-terminal-class-finiteness-agent41.md) and the red-count-free modifications in §5 here. Rooted hitting skeleton and local flow/territory lemmas remain inherited.
5. [Agent29 six-region theorem](balanced-fivecuts-global-three-agent29.md), Theorem A, for Q=G only; Liu–Thomas bounded-treewidth topological WQO and tw<=sn as in the unified proof.

In particular no bound on the total number of red occurrences, compatible red-cover theorem, total ambiguity theorem, crossing-four-cut clique bound or Ramsey step is used.

## 2. Colored linked-strip pumping

Consider strictly nested core shores U_1 subset ... subset U_m of the same boundary size b<=4 whose boundary occurrence sets form a sunflower, common bypass S0 and disjoint petals P_i, each of size k=b-|S0|. Label bypass occurrences consistently. Suppose every intervening strip has k vertex-disjoint transfers from the entering petal endpoints to the exiting petal endpoints, with zero-length transfers permitted and repeated outer endpoints allowed. Propagate the k petal labels through these bijections. No restriction on red petals is needed.

If m>N_b, two labeled shores U_i,U_j have the same COLORED signature. Keep the smaller core shore U_i, the exterior of U_j and all common bypass occurrences. Each of the k composed rails between them uses the two end petal occurrences and a vertex-disjoint path through the intervening core strip. They have disjoint interiors, although their endpoints in retained parts can coincide. The desired color of each new rail is its common signature boundary color at U_i,U_j. If black, turn every red limb on that route black by deleting an internal double occurrence and smoothing its private ports. If red, retain exactly one red limb on the route (the first boundary occurrence is already red), turning other red limbs black. Delete all unused strip material, ordinarily smooth every other private path vertex, and keep the chosen limb's internal 1,2,1 shape. This realizes exactly the colored gluing of U_i with the exterior of U_j as an actual multi-topological minor, preserving the common bypasses unchanged.

The gluing theorem preserves order at least five, since the original gluing at j has it. Some core vertex is removed, so the minor is proper. Contradiction. Thus m<=N_b. This argument also applies to a linked strip between arbitrary two nested shores with a common bypass for each label whose two crossing occurrences coincide, provided the remaining composed rails have disjoint interiors. The signature matches colors label by label; no count of all red limbs along a rail enters.

## 3. Nested ambiguity without a global red bound

**No two distinct strictly nested ambiguous three-cuts exist.** Indeed if U properly contained in V are both ambiguous, choose an egg E wholly inside U and E' wholly outside V. Their two required joining red occurrences cross both boundaries. But

    d(V minus U)=6-2|delta(U) intersect delta(V)|>=3,

so at most one occurrence crosses both, contradiction. Thus J_3=1 (or zero when no reds).

**Every strictly nested ambiguous four-cut chain has length bounded solely by N_4.** For any such chain of length at least two, choose an egg inside the first shore and another outside the last. They are joined by a red occurrence f crossing EVERY cut. Distinct cuts have distinct boundary occurrence sets since Q is connected. Apply the 3-uniform sunflower lemma to these sets with f deleted. It suffices to bound any sunflower of the original boundaries by 9 N_4.

Write S0 for the common bypass of this sunflower, s=|S0|, k=4-s. Nonempty strips have boundary 2k>=3, so s<=2. If there are at least two cuts, the opposite extreme eggs force at least one common red. Let J be the red occurrences of S0; r=|J|<=2. For each cut record the family L_i of masks on the left anchors of J realized by eggs wholly inside its shore, and R_i of masks on the right anchors realized by eggs wholly outside. L_i increases and R_i decreases as families; they are constant on at most 2^(r+1)+1<=9 consecutive runs. In a constant run of length >=2, every mask X in L_i and Y in R_i can be realized by a left egg in the FIRST shore and a right egg outside the LAST shore. These eggs are opposite across every cut of the run. Every joining red occurrence crosses all those cuts and therefore belongs to S0. Hence X intersect Y is nonempty. This proves cross-intersection WITHOUT deleting red petals, even if every petal is red.

Use the bypass hitting lemma (Agent38, bounded-ambiguous-cuts-agent38.md §2): for cross-intersecting mask families choose an inclusion-minimal transversal T of L, select left anchors for T, right anchors for J minus T, and one extra right anchor indexed by T. This hits both mask families. Cover each other common bypass by one endpoint. The resulting set H0 has <=s+1 vertices, hits all eggs confined to either extreme side, and hits an endpoint of every bypass.

Every egg avoiding H0 must traverse every strip via its incoming and outgoing petals. If some strip lacks k vertex-disjoint transfers, vertex Menger gives a separator of at most k-1 vertices hitting these traversing eggs, yielding a hitter of size <=s+1+k-1=4. Contradiction. Apply colored pumping §2 to the constant run: its length <=N_4. Single-cut runs already obey this bound. Hence each sunflower has <=9N_4 members, and the 3-uniform sunflower lemma gives

    J_4=6(9N_4)^3.

This is a bound on nested depth, not the number of all ambiguous four-cuts. No global red-cover lemma is needed.

## 4. Red-count-free three-cut depth

The low-near-hitter argument of [Agent23 §5](near-heavy-three-cut-depth-agent23.md) likewise needs no restriction on petal colors. For increasing egg-free b-shores with near-only hitter number <=5-b at the first shore, take a sunflower of boundary sets. A fixed near-only hitter of size <=5-b and one endpoint per common bypass force every avoiding egg to traverse each strip. A separator of size <=k-1 gives a hitter of size <=(5-b)+s+k-1=4. Thus full vertex-disjoint transfers exist and colored pumping bounds the sunflower by N_b, so the chain length is <=b! N_b^b.

For a nested three-cut chain remove at most one ambiguous member by §3. Orient each remaining member toward its egg-free shore. Along the original increasing chain the direction changes at most once, since existence of a wholly inside egg increases and existence of a wholly outside egg decreases. Each of the at most two directional subchains can be ordered with increasing egg-free shores. Its near-only hitter number decreases; the part >=3 has shores of order <=8 by the inherited gadget theorem, and the part <=2 is bounded by the preceding sunflower argument. Consequently

    B_3 = 1+2(8+6N_3^3)

bounds every nested three-cut chain, independently of total red count. As in the unified proof, every doubled-path model on n centers contains a consecutive run of >=ceil(n/(B_3+1)) centers in one 4-class: each global three-cut separating centers has exactly one transition, and all such cuts oriented toward the first center are nested by odd-mincut compatibility.

## 5. Local red count suffices for the terminal-class bound

**Local essential-red lemma.** Let U|W be a nonambiguous four-cut splitting a 4-class S, U egg-free. Both induced core shores are connected and internally bridgeless (Agent23 §2). Every red occurrence internal to U lies on an internal TWO-cut of Q[U].

Proof: if e is red, turning only its limb black is a proper actual multi-topological minor. The same F must violate the red-deficit inequality after the change. Thus there are opposite whole core eggs E,E' across a cut X of capacity <=4, joined by e. Both eggs meet W (U is egg-free), and the ends of e lie in different colors inside U. Therefore X splits both induced shores. Each contributes >=2 internal occurrences by bridgelessness, so X has capacity four, exactly two internal occurrences in each shore and no mismatched boundary stubs. In particular e lies in an internal two-cut of U. QED.

There are at most D such internal cuts. Hence r_U<=2D red occurrences internal to U, regardless of the total red count in Q. Set r0=2D. In the actual expansion B of U with all crossing-red limb interiors assigned to the exterior, the internal low-cut count is <=D0*=(D+1)4^r0. Indeed project the cut to a core internal low cut or uniform core, then record the two private vertices' colors for each internal red. No such bound on the actual exterior is needed for the hitting-skeleton construction.

We can now apply the LOCAL terminal-class proof of Agent23 §§2–7, with the pair-return occurrence deletion of the unified proof for the uncolored case. Use r0 in the initial mark bound 4+4D0*+4D+4r0: every internal red anchor and private vertex is marked, and any U-anchor of a crossing red is a port already marked. The critical occurrence cover uses only internal low-cut marks of B and that a split of exterior core W costs >=2. It does not need a bound on the number of red limbs outside U. The same three-flow atom, pair-return, ordinary chain and late-pinch arguments follow.

For a later terminal-four prefix V subset U, the local red count is again <=r0 (or simply count its internal reds as a subset of those internal to U). The asymmetric two-port theorem uses this LOCAL count, and its near-heavy three-shore input needs no global red count. Thus the bound M=max(22,3r0+12) excludes late triple pinches. The rooted gadget for late pair pinches is on actual P0 with <=4 stubs and is independent of exterior red count; its tail atoms avoid all marked red anchors. The territory lifting/cut rounding is exactly Agent23 §6.

The final unpinched-chain pumping in Agent23 §6 must use COLORED signatures N_4, not actual exterior signatures with the global red count. The four named boundary labels are the fixed singleton occurrence and three real-flow seam labels. Equal signatures give the same boundary red colors. The unpinched atoms give internally vertex-disjoint rails; a label skipping the entire intervening strip is an unchanged common bypass. The generalized colored pumping of §2 works (retain one red limb for a required red rail, turn all other route limbs black, or retain an unchanged bypass). Thus the number of unpinched atoms is at most N_4-1.

In Agent23's quantitative notation let z0 bound the hitting-skeleton mark set for the above fixed-size initial marks, z=z0+1536c0+200, L=4c0+4, and

    P=7z+64+(12+84(c0-1))(z+28),
    F0=7z+3(z+1)(M+L+N_4+2),
    H=2^D(z+4F0+P).

All these constants now depend only on c0,D,N_4 and the finite rooted signature representative bound, not global red count. For every egg-free nonambiguous terminal four-shore,

    |U intersect S| <= H.

Thus every four-cut having >H vertices of S on each side must be ambiguous.

## 6. Interval piercing replaces the black-run argument

This is a new combinatorial lemma for ANY consecutive doubled-path model run of n centers v_1,...,v_n within one 4-class S. No assumption on colors of its paths. Call a four-cut balanced on the run if each shore contains >H run centers. By §5 every balanced cut is ambiguous. A cut's center trace has at most two transitions: each uses two distinct occurrence crossings along its two link paths.

A middle transition position is t between v_t and v_(t+1) with t>=H+1 and n-t>=H+1. We bound the number of middle positions that can be transitions of balanced cuts.

**One-transition traces.** Orient toward v_1. Choose one balanced cut per distinct middle position and order by increasing transition position. These cuts are minimum v_1-v_n cuts of capacity four. Submodularity implies their cumulative unions are minimum four-cuts. Their run traces are strictly increasing prefixes, with >H centers on both shores; hence all unions are ambiguous by §5. There are at most J_4 such positions by §3.

**Two-transition traces.** Orient toward the interior center interval I=[a,b], 1<a<=b<n; its two transition positions are a-1,b. Consider all balanced interval traces, choosing one witnessing cut per distinct interval. For any pair of disjoint intervals with at least one unoccupied center between them, their physical chosen shores are DISJOINT. To prove this, each four-cut spends its entire boundary of four occurrences on the two model links at its transition positions (one crossing occurrence per path). The two intervals have distinct transition positions. The link paths at either interval's boundary are entirely outside the OTHER shore, since their centers are outside it and none of their occurrences belongs to the other's boundary. Therefore every occurrence of either cut boundary has both endpoints outside the other shore. If the physical shores had nonempty intersection, that intersection would have no crossing occurrence, impossible in connected Q. This argument also covers paths with arbitrary private subdivisions.

If eleven pairwise disjoint interval traces existed, order them and choose every other one, giving six separated by nonempty center gaps. Their chosen physical shores are pairwise disjoint and each contains a whole core egg, since balanced cuts are ambiguous. For any two of these eggs, the deficit at the first cut requires a joining red occurrence. In particular each of the six shores has >=5 distinct crossing occurrences going to the other five disjoint shores, contradicting capacity four. Hence there are at most ten pairwise disjoint interval traces.

Finite intervals on a line with disjoint packing number <=10 can be pierced by <=10 centers: greedily choose the least right endpoint of an unpierced interval and discard all intervals containing it. The intervals providing successive chosen endpoints are pairwise disjoint. Partition all traces among these at most ten piercing centers p (each assigned interval contains its p).

Within one such group, all chosen shores are minimum v_p-v_1 cuts of capacity four, so unions of them also have capacity four. For each distinct MIDDLE right endpoint b choose one shore; order by increasing b and take cumulative unions. Each union has interval trace with exactly the current right endpoint, since all traces contain p. Thus traces strictly increase. It contains >H centers (one original balanced interval) and leaves >H centers outside (the suffix after b). By §5 all are ambiguous, so there are at most J_4 distinct middle right endpoints. Analogously order distinct middle left transition positions a-1 decreasing and take cumulative unions; the prefix outside each union contains >H centers. There are at most J_4 distinct middle left positions.

Combining the ten groups and the one-transition case, the total number of middle positions used by ANY balanced four-cut is at most

    21 J_4.

Note that this bound concerns transition positions on one model, not the total number of cut shores; it handles physically crossing cuts using only a mincut lattice and interval piercing.

## 7. Red Robertson exclusion and conclusion

For nonempty red set sn(Q)<=4. If a single-class model run has at least

    (5(21J_4+1)+2)(H+1)

centers, discard its first and last H+1 centers and all the <=21J_4 middle transition positions identified in §6. A remaining consecutive subrun has >=5(H+1) centers. Divide it into five consecutive blocks of H+1 centers, include both full paths for each internal link. These are five disjoint connected core sets. A cut of capacity <=3 cannot separate two whole blocks (their centers lie in S). A four-cut separating two whole blocks is balanced on the original run, since both contain >H centers, and therefore has a middle transition between the two blocks. Every such position has been removed. Contradiction. The five sets witness sn(Q)>=5.

Thus Q excludes a doubled-path topological model on (B_3+1)(5(21J_4+1)+2)(H+1) centers. The actual expanded G excludes a model with two more centers by the lifting argument in the unified proof. For Q=G instead apply the eighteen-block six-region argument of the unified proof, with B_3 and H from §§4–5: the ordinary model bound is max(7,778,795,521,18(B_3+1)(H+1)). The bounded-treewidth Liu–Thomas WQO argument then proves conditional finiteness of threshold-four minimal obstructions.

**Dependency frontier.** The global red-limb bound, triple/single-seam strengthening, crossing-four-cut sunflower/Ramsey theorem, compatible red-cover theorems, and total ambiguous-cut theorem are no longer prerequisites. Neither are full far-three-shore or full terminal-four-shore order bounds. The remaining substantive inherited obligations are the two-edge reduction, exact red-deficit theorem, double-seam ring bound, bounded low cuts/colored gluing, local near-heavy/asymmetric/skeleton/terminal-class proof, six-region theorem, and WQO hypotheses. All are explicitly review-pending as appropriate; no claim that the mathematical community has adjudicated the complete proof or that this is a new counted solution.
