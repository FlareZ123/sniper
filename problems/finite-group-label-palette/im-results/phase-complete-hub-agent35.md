# Phase-complete rectangles, binary absorption and nonconstant-phase repair

Agent35, 2026-12-15, directed task #5768. Author-level analytic partial results. The [parallel/collar theorem](general-parallel-collar-agent35.md) handled arbitrary multiplicities of baseline factors and fixed interior phase sectors. Here a stronger response class survives genuine binary high-high operations; we also construct nonconstant-phase odd responses on arbitrarily large nested path bundles. No claim of unrestricted SP closure, external priority, or original-problem count change.

## 1. Phase-complete rectangles

Retain the normalized signed matching/private-loop model and notation of [the reservoir theorem](high-high-parallel-reservoir-agent35.md). For a two-pole fragment with positive physical pole degrees d_s,d_t, call it phase-complete if, for EVERY target pair whose low bits are c_s+h,c_t+h for some common phase h, its exact response row is

    I(d_s) x I(d_t),   I(d)={floor(d/2)+j mod4 : 0<=j<=d}.

A full response is impossible outside this degree rectangle by definition. A fragment may be phase-complete without having any fixed interior phase that attains the whole row. Both parities pi are allowed. The following proofs use positive degree at both poles and legal joins (degree parity at forgotten vertices, signed matching usage, genuine colors/connectivity as in A85).

**Lemma 1 (projection).** For any fragment B such that every physical interior component has edges to BOTH poles, its common-phase baseline projects onto I(d_p) at either pole p, independently of target highs. A primitive direct genuine/passive pair is also allowed, and a collection of direct pairs can be included alongside the components. Indeed prescribe arbitrary bits on all incidences at p. The signed bits at direct opposite ends are then determined. For each interior component, the aggregate interior parity constraint can be met by choosing one incidence at the other pole, and the remaining internal equations by a spanning tree. These choices do not use target highs. This proves the claimed projection for every common phase.

**Theorem 1 (unrestricted series absorption).** The series join of a phase-complete A with any B satisfying Lemma 1 is phase-complete; the symmetric statement also holds. There is NO thin-end requirement at the identified middle vertex u, and its actual private loop is arbitrary.

Proof: fix common-phase outer targets and desired outer contributions x at s and y at t. Require the middle target r_u to have the common-phase low c_u+h. By Lemma 1 choose a B assignment realizing y and some partial inner residue z_B, independent of the middle target high. Fix an allowed middle loop value L_u. The equation for the middle is

    z_A = r_u - z_B - L_u - p_A*p_B (mod4),

where p_A,p_B are the degree parities of the two identified ends. The two possible r_u differ by 2. Because I(d_Au) contains at least one residue of each parity, at least one choice puts z_A in that set. Phase-completeness of A realizes (x,z_A) at those targets. The two assignments now glue exactly and all comparisons hold. The proof applies also to an A known full in every target row and an arbitrary outer target pair, by choosing the common phase of B to match its external target. Every TTSP factor has the two-ended physical component property in Lemma 1: every interior vertex lies on an s-t path, and that path exits the interior component only at the two poles. QED.

**Theorem 2 (binary parallel absorption and exact exceptional hole).** In a common-phase row let A be phase-complete with degrees a_s,a_t; let B be a component with degrees b_s,b_t and baseline charge g, hence containing B(b_s,b_t,g) of the previous theorem. Its true row may contain additional columns. The exact sum of A's rectangle with B's BASELINE is the set of (z_s,z_t) in I(a_s+b_s) x I(a_t+b_t) satisfying

    g in P(a_s,b_s,z_s) + P(a_t,b_t,z_t) (mod2),
    P(a,b,z) = {v mod2 : v in I(b), z-v-(a mod2)*(b mod2) in I(a)}.

This is an exact binary join, not a sufficient large-multiplicity bound. Each P is nonempty on the degree interval because actual incidence counts add. If either a or b is >=3, P is all of F2 (the degree>=3 interval is all Z4 and the other interval contains both parities). For a,b<=2 the ONLY singletons are:
    
    a,b   z -> unique parity
    1,1   1->0, 3->1
    1,2   0->1, 1->1
    2,1   0->1, 1->0
    2,2   2->1

All remaining z in I(a+b) admit both parities. The table follows directly from I(1)={0,1}, I(2)={1,2,3} and the fixed carry. The displayed condition then follows by independently choosing contributions at each pole and imposing B's sum parity.

In particular, for a_s,a_t,b_s,b_t>=2, the output is full except precisely the four-degrees-2, g=1 case: then the baseline sum lacks only (2,2). For B's TRUE row in that exceptional case, the hole is filled exactly when B contains an odd-odd column. Indeed each coordinate must be 1 or 3 for B in order to add an I(2) value to 2. Thus a single odd-odd entry suffices to make the full actual parallel row phase-complete. Otherwise the hole is real for this join. Whenever at either coordinate one degree is >=3, there is no exception. The theorem includes all target rows in which B has the indicated baseline, not just common-phase ones if A is full on those rows. Direct genuine or passive primitive pairs may use the same formula with b_s=b_t=1 and their appropriate bit-sign parity charge in rows admitting the pair.

Two phase-complete rectangles in parallel are phase-complete simply by addition of the degree intervals including the carries. Consequently an existing phase-complete factor can be propagated through arbitrary nesting of series and parallel factors, subject to the explicitly stated binary exceptional cases; no assertion that every minimal factor is phase-complete is made.

## 2. A phase-complete factor solves the whole instance

**Theorem 3.** A normalized signed instance containing a phase-complete two-pole fragment with positive degrees and no external incidence at its interior vertices admits a proper weighting. This permits an arbitrary graph outside the fragment, not merely an SP complement.

Fix a common pole low phase h. Give all exterior vertices the baseline lows c_v+h. Every connected physical component of the remaining interior has at least one crossing edge to a pole, by connectedness of the full physical graph and the fragment boundary condition. Fix crossing bits except one per component; choose that bit to satisfy the aggregate parity equation, then complete each component on a spanning tree. Fix also all actual pole loops and any exterior direct pole pairs. The resulting exterior contributions at both poles are independent of their target highs. At each pole independently the required fragment contribution is obtained by subtracting the exterior contribution, the loop and the carry from the pole target. Varying the high allows the two residues of a fixed parity; I(d) meets that parity. Choose the appropriate high at each end. The phase-complete factor realizes both required contributions. All genuine comparisons outside it separate in low bits. This is a full proper weighting; in fact this construction needs no exceptional parity assumption on the whole graph. QED.

**Theorem 4 (all flexible interiors).** A connected physical two-pole interior C, with all vertices bearing positive private loops (including mixed loops), is phase-complete if it contains a vertex w not genuinely adjacent to both poles. It is actually full in all target rows, apart from direct genuine pole comparisons if those are added. This holds in either ambient parity and with arbitrary internal signed matching.

For arbitrary prescribed crossing bits, the sum of the desired interior lows is determined by the aggregate parity equation. With any low vector of that parity, tree completion is possible. After tree completion, a positive loop independently toggles the high at each interior vertex without changing its low. The only remaining genuine comparisons are on the subgraph of edges whose endpoints have equal low bits. This is bipartite, so its highs can be made proper unless a connected component containing both fixed poles has inconsistent pinned highs. If pole lows differ, no equal-low path can connect them. If they agree, choose all interior lows opposite to this common low, and flip w alone if needed to get the required aggregate parity. Then the only interior vertex that could belong to an equal-low path joining the poles is w, which is not a common genuine neighbor. Thus there is no such path. In both cases each equal-low component has at most one fixed pole high; choose its proper high coloring accordingly, using the positive loops. Arbitrary crossing bits were admitted. This proves the full rectangle.

A related multi-pole statement: if the target low phases of every pole agree globally, all interior vertices are flexible, and some interior vertex has at most one genuine boundary neighbor, then arbitrary crossing bits can be completed in that row. Begin with baseline lows, flip that vertex if the total interior parity requires it, and tree-complete. The equal-low defect edges then form a star with at most one pinned pole. The same high-coloring argument works.

## 3. The odd-defect flag, without a whole-branch flip

Define a defect vertex to have low different from c_v+h for a fixed common phase h at the poles. For a component C with all exterior comparisons proper at a common-phase target row, summation of its interior equations gives

    (x+y) mod2 = gamma(h) + (#interior defects mod2).

This is (2) of the reservoir theorem with hk replaced by hk plus the defect count. It holds for arbitrary, nonconstant phase vectors. In a compatible whole instance, the desired sum of all pole and interior lows differs from the baseline sum by one, so a response with an odd number of interior defects on one component, all others baseline, has the correct required aggregate parity.

It follows that whenever the other components' baseline sum is a full parity coset, ANY odd-defect response at any common-phase row suffices. If their baseline sum lacks at most one column, TWO odd-defect responses (allowing different target highs but the same target lows) suffice provided the required exterior contribution pairs are distinct. In particular it suffices that the two response columns differ in BOTH coordinate parities. Fixed direct pairs and loops/carries do not change this argument. These are the exact hypotheses used below. They do not require the flipped component to have odd order.

A useful local certificate for such a flag: choose any odd subset D of interior vertices and flip their lows relative to the baseline. Since the component has crossing edges, the aggregate parity equation can be met by choosing one crossing bit, and the other interior equations by tree completion. The equal-low genuine edges are precisely the cut between D and its complement (including poles in the complement). Suppose every connected component of this equal-low graph contains at most one rigid interior vertex (one without a positive loop). Then assign the high coloring of that bipartite component to agree with its one prescribed rigid high, if any; all flexible interior highs and pole target highs can be chosen. This gives an odd-defect response at a common-phase row. In particular a rigid interior vertex with no rigid interior genuine neighbor, or a flexible vertex with at most one rigid interior genuine neighbor, gives such a singleton D. This statement concerns existence at SOME target highs, not at arbitrary pinned highs.

## 4. Exact rigid degree-two runs (even parity)

Consider a genuine path from s to t whose k>=1 interior vertices all have exactly two nonloop physical incidences, and the same rigid private contribution L=0 or 2. Label its k+1 genuine edge bits z_0,...,z_k. At interior vertex i (1<=i<=k) the residue is R_i=1+L+z_{i-1}+z_i mod4. For consecutive interior vertices the shared bit cancels: their comparison is proper iff z_{i-1} != z_{i+1}. Hence both the even-index and odd-index bit subsequences alternate. All interior phases are constant (each adjacent interior pair has opposite lows). Write x=z_0, y=z_k.

For even k=2m, y=x xor sigma with sigma=m mod2. The remaining bit q=z_1 determines the whole path. At the two end interior vertices

    R_1=1+L+x+q,
    R_k=2+L+x-q if m is even, or 2+L-x+q if m is odd.

The two lows are opposite. For common-phase targets (which have opposite lows), each allowed x has a choice of q making all interior comparisons low-separated from the endpoints. For incompatible-phase target rows, the targets have the same low:
* Even targets: both x allowed except exactly when r_s=r_t=2+L, in which case neither is allowed.
* Odd targets: x is forbidden exactly when r_s=1+L+2x AND r_t=1+L+2(x xor sigma). Otherwise x is allowed.

Indeed one q puts the even value 2+L at the first interior vertex, the other at the last. For odd targets, the odd end value is respectively 1+L+2x or 1+L+2y. This proves every entry, including the empty rows. In every case the number of defects on the run is even, since its phase is constant and its length k is even.

For odd k=2m+1, the boundary bits x,y are independent and uniquely determine the alternating word. If k=1 mod4, the end residues are both 1+L+x+y. If k=3 mod4, the end residues are 2+L+x-y and 2+L-x+y respectively. The exact response is obtained by comparing these two residues to the two target residues. For incompatible-phase targets (opposite target lows; the poles have the same genuine color), the even target has two possibilities:
* If it equals 2+L, exactly ONE of the four pairs (x,y) is allowed.
* If it equals L, exactly THREE of the four pairs are allowed.

For the first congruence class of k, the bad even target forbids unequal pairs; for the second it forbids equal pairs. In either case the odd target forbids one of the remaining two pairs. The good even target forbids none and only that one odd-target exclusion remains. In the three-pair case either hub bit is admissible, and one hub-bit value permits both pole bits. Toggling just one boundary bit switches the interior phase and hence toggles the defect-count parity of the odd run. These formulas are all exact, no enumeration of large graphs is needed.

## 5. High-high hub-star repair, including nonconstant phases

Let pi=0 and C_0 be a physical component of Q-{s,t} consisting of a hub w and internally disjoint genuine paths from each pole to w. Assume every path has at least one internal degree-two vertex, all rigid with the same L=0 or 2 along that path (different paths may have different L); no passive or other physical incidences in C_0. The hub has even degree d=m_s+m_t, where m_p>=1 counts paths from p. Its loop can be arbitrary. The graph is simple, genuinely bipartite. The lengths k of the path interiors on each side all have the same parity, determined by that pole's color relative to w. This is a genuinely high-high component when m_s,m_t>=2, with no bound on multiplicities or run lengths.

We construct proper component responses at common-phase pole targets, with odd interior defect count, using a flipped hub and permitting separate interior phases on paths.

**Theorem 5.** The following conditions imply the indicated response:
(a) All runs even k, d>=4: two odd-defect responses differing in both pole contribution parities.
(b) Some odd runs, d>=8: one odd-defect response.
(c) Both sides odd runs, d>=10: two odd-defect responses differing in both pole contribution parities.
(d) One side odd and one even, d>=12 and at least three paths on the odd side: two such responses.

For (a), the poles have the same color opposite to w. Choose an even hub target r_w and common-phase targets r_s=r_t=r_w+2; these make w a defect vertex. Each even run permits both hub bits since its two even targets are distinct, and the pole bit is determined by its sigma. Fix an allowed L_w. The required hub red count j satisfies j=r_w-d/2-L_w mod4. Choose the even r_w so that this congruence has a representative in [1,d-1]: for d=4 at most one of the two residues is excluded, and for d>=6 all are represented. Choose one path at s with hub bit 0 and one at t with bit 1, and distribute the remaining j-1 red bits over the other d-2 paths. Then interchange those two bits. Both choices keep the exact hub residue, all run comparisons proper, and toggle each pole contribution parity. The hub is flipped and every even run contributes an even defect count. This proves (a).

For (b)-(d), choose an odd hub target r_w and choose the global phase making the hub a defect. The pole targets are odd at an even-run side and even at an odd-run side. At each pole choose its high independently. At an even-run side, pick the high for which the larger class of sigmas avoids r_w=r_p+2*sigma. Such paths permit either hub bit by Section 4. Other paths permit exactly one. At an odd-run side pick the even target equal to the more frequent L, so the larger class admits the three-pair response with both hub bits possible; other paths have one allowed pair. Call the former paths free, with counts f_s,f_t and f=f_s+f_t. Each f_p>=ceil(m_p/2). At an odd side, each free path also has a specific hub bit permitting BOTH pole bits. Fix nonfree paths arbitrarily at their uniquely allowed pair, and fix an allowed L_w.

For (b), fix one free odd path's hub bit at that special value. At least f-1>=3 other free bits remain, so by choosing their red count 0,1,2,3 (or more) one can realize any required residue at w. Choose compatible pole bits on all paths except the selected odd one. Choose its pole bit to make the total number of interior defects odd; changing it toggles exactly that path's odd defect count and does not change the hub. This proves (b).

For (c), fix one free odd path at each pole to its special hub bit. At least f-2>=3 other free bits remain, enough to realize the hub target. Choose their associated pole bits and then the two selected pole bits to get odd total defect count. Complement both selected pole bits. This preserves oddness and changes the contribution parity at each pole, with no change in hub residue or target row. This proves (c).

For (d), denote the free counts at even and odd sides by f_e,f_o. They satisfy f_e>=1, f_o>=2, f>=6. Fix a special hub bit on one free odd path. Write a=f_e,b=f_o-1 for the remaining free counts at the two sides. Here a,b>=1 and a+b>=5, so at least one is >=3. Let j mod4 be the hub red count still required after all fixed hub bits. For each chosen parity of the count i among the a even-side free paths, choose a count l among the b odd-side free paths with parity j-i. There are representatives in each interval; one interval has both mod4 values of the specified parity because its upper bound is >=3. Hence i+l=j mod4 can be achieved for BOTH desired parities of i. Realize these counts on free paths, then choose the special odd path's pole bit to get odd total defects. The even side's pole red parity changes when i changes parity, because each even-run pole bit equals its hub bit xor a fixed sigma. The aggregate response sum parity is the same in both states by the odd-defect identity in Section 3, so the other pole parity changes too. This proves (d). Notice that merely compensating an even-side bit flip with arbitrary free bits would NOT suffice; controlling the two side count parities is essential.

By Section 3, condition (b) solves any compatible whole instance having this component and a full-coset exterior baseline reservoir. Conditions (a),(c),(d) solve such instances even if the exterior baseline is missing one column (e.g. the sharp exceptional two high-high baselines from the first theorem). Arbitrary nesting and arbitrary signed matching/loop types are permitted in those other components. For the hub-star itself this is not a uniform whole-branch phase flip and need not have an odd-order interior; the exact rigid paths supply the necessary variable phase domains.

## 6. The prior 24-vertex obstruction is solvable

For the specific branch in Section 5 of the previous manuscript, use vertex indices s=0,t=1,w=2,u=3,v=4, with first-diamond intermediates 5,6, second 7,8, the three-edge path intermediates 9,10, and final-diamond intermediates 11,12. Use edges in the following order:

    0-5,5-2,0-6,6-2,2-7,7-3,2-8,8-3,3-4,3-9,9-10,10-4,4-11,11-1,4-12,12-1.

In each copy put L=2 at 5 and 11. The two edge-bit masks 512 and 45624 (bit i corresponds to edge i, zero-based) give partial contributions (1,1) and (1,3) respectively. With the actual extra L_s=2 the pole residues are (0,0). Interior residues for the first copy in order 2 through 12 are (2,3,2,3,1,1,1,2,1,3,1); for the second they are (0,0,3,3,2,3,1,2,1,1,2). Every genuine edge compares unequally. This explicit solution demonstrates the exact distinction between uniform-flip obstruction and unrestricted proper weighting. The branch's full response can be independently checked by enumerating only its 16 edge bits, not by a general graph census; an exploratory exact response calculation finds all nine I(2)^2 columns at every target row. The explicit witness is directly checkable; the row calculation is supplementary and the CI regression is separate.

## 7. Disposition

Theorems 1-3 are an analytic compositional invariant and a local-to-global theorem for the phase-complete class. Theorem 2 isolates the exact residual binary high-high hole when one factor is full. Theorems 4-5 supply constructive sources of full or odd-defect responses, including variable-phase rigid-run high-high cores. The remaining general obstruction is a pair of arbitrary nonfull factors (not merely degree-two ends), with no known odd-defect flag or adequate response. Full unrestricted SP closure is not established by this note. All theorems here have analytic proofs; supplemental CI, independent review and external priority are separate.
