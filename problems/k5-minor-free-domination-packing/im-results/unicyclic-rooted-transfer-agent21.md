# Rooted-tree elimination and the unicyclic bonus seam

Agent 21 — 2026-12-02 — Director issue #1163.

## Result

**Theorem.** Let G be a finite simple planar graph of girth at least seven, X a nonempty marked set, and suppose every vertex outside X has at most two neighbors in X. If G[X] is a pseudoforest (each connected component has at most one cycle), then

    gamma_X <= 2 rho_X - 1.

There is no bound on the sizes, degrees or depths of the attached marked trees, the number or length of the marked cycles, or the external pair conflicts. This removes the residual arbitrary-unicyclic-attachment restriction in the [partial-sun theorem](partial-sun-agent21.md) and [Agent18's bonus-slot theorem](bonus-slot-groups-agent18.md). The result also holds in any host class in which every nonempty two-limited conflict graph T satisfies alpha(T)>|T|/3, in particular conditionally on the strict triangle-free K5-minor-free coloring lemma in [Agent41's note](strict-coloring-mixed-subdivision-agent41.md).

This is a complete analytic restricted theorem, not the unrestricted Q4.1 or an original solution-count increment. Independent review and external priority remain pending.

## 1. Weighted local duality and the bonus requirement

On a marked component Y let W_Y be minimum weighted cover cost, with a closed neighborhood centered in Y costing two and a singleton costing one. Let L_Y be the maximum size of a two-limited subset of Y (at most two members in each marked closed neighborhood). Closed neighborhoods of size <=2 can be used or discarded without changing either optimum. Because external rows have rank <=2, both optima add over marked components and local two-limited witness unions remain globally two-limited.

We use [Agent18's connected bonus-slot lemma](bonus-slot-groups-agent18.md#1-connected-bonus-group-certificate): if pairwise disjoint nonempty slots A_i admit, for every simultaneous choice of one mark per slot, a cover of the complement by at most h centers, write W'=2h+u with u slots. Suppose g disjoint groups of slots induce connected subgraphs of the possible-conflict graph on slots, and each group contains >=3 distinct witness marks, with the union of all witnesses two-limited. Then

    2 gamma_X <= 4 rho_X - 1 + (W'-L) - g.

In particular g >= W'-L suffices. For completeness, a maximum matching of the slot conflict graph gives a cover of size at most (W'+s)/2, s its matching deficiency. A Tutte–Berge barrier S gives s=o(H-S)-|S|. At most |S| disjoint groups meet S. Each component of H-S containing j>=1 intact groups contains a two-limited witness set of >=3j marks, hence packs >=j+1 by the strict triangle-free planar independence bound; each other odd component supplies one mark. Thus rho_X>=s+g. Also L<=3rho_X-1, since a two-limited conflict graph is a triangle-free planar minor of G at girth >=7. These inequalities prove the lemma. The minor/triangle argument is in [Agent41's balanced certificate](two-limited-certificate-agent41.md); the published strict planar bound is Steinberg–Tovey, JCTB 59 (1993), 288–296.

For trees the closed-neighborhood matrix is totally balanced (Farber's strongly chordal characterization). The Fulkerson–Hoffman–Oppenheim balanced-matrix theorem gives integral covering and dual integral packing for covering RHS all ones, with arbitrary nonnegative integral row costs. We use this theorem on restrictions of tree neighborhood matrices, with singleton rows included; their dual capacity is one. It does NOT assert arbitrary-capacity packing polyhedra are integral. Thus W=L on forests and all the branch optima below equal their stated packing dual optima. Select an optimal fixed cover and uncovered singleton slots whenever W=L.

## 2. Exact elimination of arbitrary rooted attachments

Let Y be unicyclic, with physical cycle C_n, n>=7. For each cycle root r, its off-cycle child branches T_t are trees rooted at the neighbors t of r off the cycle. Inside one such branch use only rows centered in that branch and singleton columns. Define four **integer cover optima**:

* B_t: cover all branch vertices at neighborhood cost 2;
* D_t: cover all except t at the same costs, retaining row t;
* Bbar_t, Dbar_t: the same respective problems with the cost of row t reduced from 2 to 1.

All four equal their binary packing duals by the preceding tree-matrix theorem, with capacity of row t equal to its cost. Set d_t=B_t-D_t, e_t=B_t-Bbar_t. Each belongs to {0,1}; likewise D_t-Dbar_t belongs to {0,1}. If Dbar_t<D_t, an optimum cheaper D-cover necessarily uses row t; it also covers t, so Bbar_t=Dbar_t. In particular e_t=0 implies Bbar_t=B_t and Dbar_t=D_t.

At root r sum over child branches, omitting the subscript t in the sums B_r,D_r,Bbar_r,Dbar_r,d_r,e_r. Put

    a_r=max(2-d_r,0),    c_r=1_{e_r=0}, 
    K=sum_r (B_r-max(d_r-2,0)),    Z={r:c_r=1}.

Write N_r={r-1,r,r+1} on the physical cycle. Consider the reduced weighted interval system on the surviving columns Z, with rows N_r intersect Z costing a_r and singleton columns costing one. Let w be its minimum integer cover cost, and l the maximum cardinality of a subset U of Z satisfying |U intersect N_r|<=a_r for all r. Then exactly

    W_Y=K+w,                 L_Y=K+l.                         (1)

### 2.1. Cover equality

If we do not use the cycle root row r, the cost of covering its branches and r (when not already covered by adjacent roots) is B_r+c_r. Indeed e_t>0 holds exactly when some B_t-optimal cover selects row t: the cheaper optimum must select t, and raising its cost by one gives a B_t-optimum; the converse is immediate by discounting. Such a cover also covers r. If no such branch exists, covering the root by a singleton costs one, and any cover containing a child center costs at least one more than B_r.

For any family F of selected cycle centers, a selected r costs two and covers all child roots t, leaving branch cost D_r. Every other branch family costs B_r, plus c_r if its cycle root is uncovered by F. Thus

    W_Y=min_F [sum_r B_r + sum_{r in F}(2-d_r)
                         + sum_{r notin N[F]} c_r].

All roots with d_r>=2 may be selected without increasing this expression. Subtract their nonpositive savings and replace their costs by zero. The result is precisely the reduced cover formula in (1).

### 2.2. Packing equality

Fix binary cycle marks x_r, with s_r=x_{r-1}+x_r+x_{r+1}<=2 (otherwise infeasible). In each root row there remain b=2-s_r places for marked child roots t. With x_r=0, the optimum total branch packing cardinality is

    min(B_r,D_r+b).

Indeed the branches are independent; excluding each t gives D_t, allowing it increases the optimum by either zero or one, and at most b such increases are possible or needed. With x_r=1, replace B,D by Bbar,Dbar: each child row t now has capacity one, and the same argument applies.

If x_r=1 and e_r>0, switch x_r to zero. At r the old contribution including x_r is bounded by

    1+min(Bbar_r,Dbar_r+b) <= min(B_r,D_r+b+1),

since Bbar_r<=B_r-1 and Dbar_r<=D_r. The neighboring root capacities only relax. Hence an optimum can be chosen with x_r=0 outside Z. On Z, the barred and unbarred quantities coincide, so the objective for a cycle choice is exactly

    K + sum_r x_r - sum_r max(0,s_r-a_r).

This uses max(0,d_r-2+s_r)=max(0,d_r-2)+max(0,s_r-a_r). Delete a selected cycle mark from any violated reduced row until none is violated. Each deletion reduces the sum of violations by at least one, so the resulting feasible cardinality is at least the displayed sum minus penalties. Conversely a feasible reduced choice realizes the objective K+sum x_r by the exact independent branch optima. This proves (1).

### 2.3. Zero-gap shortcuts

If a_r=0, select that zero-cost row and delete all its columns, then delete the row. This does not change reduced w or l. Physical label r now has neither row nor column, and the remaining system is a restricted weighted neighborhood matrix of a path. Balanced-matrix duality implies w=l. If a_r=2 and c_r=0, row r has at most two columns, so is redundant; deleting that row and physical label r again gives a path matrix. Finally, if adjacent cycle roots have c=0, cut the edge between them. Neither column exists, so no entry changes, and again the resulting path matrix is balanced. Thus a positive gap requires no adjacent deleted roots and only the following types:

    A: (d,e)=(0,0), cost 2, present column;
    C: d=1,e=0,     cost 1, present column;
    B: d=1,e>0,     cost 1, deleted column.

The letter B here denotes a cycle type, not a branch optimum. These are precisely a bare cycle root, a one-leaf root, or a root with a two-edge pendant path in the canonical reduced model. All original attachments, including arbitrarily large ones, have now disappeared from the numerical problem.

## 3. Lifting reduced covers with fixed base slots

We need more than numerical equality. We construct fixed off-cycle cover data, so changes of selected effective cycle centers have only explicitly described effects on singleton slots. Work in the three-type case above (K=sum B_r).

For d_t=0 choose any B_t-optimal cover. It leaves no uncovered singleton t, because omitting that singleton would contradict D_t=B_t. It can therefore be kept fixed whether r is selected or not. If e_t>0 we may choose a B_t-optimal cover containing t, which also covers r.

For d_t=1 choose a D_t-optimal cover. No selected center in it covers t, since otherwise B_t<=D_t. If r is not selected, add singleton t; if r is selected, it covers t. These are fixed base data with one movable leaf-like singleton. There is exactly one active child t with d_t=1 at any root of type C or B.

At type A all branches are fixed; at type C the active t supplies the leaf-like slot above. For type B distinguish:

* **Leaf-like B.** If some nonactive child has e>0, choose its fixed optimum containing its center, so the cycle root is already covered. The active child t acts exactly as at type C; its singleton appears iff r is not selected.
* **Path-like B.** Otherwise the unique active child t has e_t=1. It admits the following exact two-edge switch.

To see the switch, apply the preceding branch decomposition to t and its descendants. Let B*,D* be sums of its child branch B,D values, and c*=1 iff all its child branch e's vanish. The cover recurrences are

    D_t=min(B*,2+D*),
    B_t=min(B*+c*,2+D*),
    Bbar_t=min(B*+c*,1+D*).

The first two and d_t=1 force D_t=B*, c*=1, and B*-D*<=1. The last and e_t=1 force B*-D*=1. Thus t has a unique active child v, with all child branch e's zero. Fix B-optimal covers of its other child branches and a D_v-optimal cover of the active one. They cost D*, do not cover v, and use no row covering t (nonactive e=0 and the active D_v cover does not cover v). If r is not selected, select center t, covering r,t and all t's child roots, with branch cost D*+2=B_t. If r is selected, omit center t and leave singleton v; r covers t, so branch cost D*+1=D_t. Other branches of r are fixed. The resulting data have the exact behavior of the two-edge marked pendant path r-t-v.

Consequently any reduced family F of cycle centers can be lifted by adding the fixed base data, plus the prescribed leaf singletons, middle centers and tip singletons. In the effective cycle there is a singleton for each uncovered present column; in the original component all deleted roots are covered. The number of centers and singleton slots realizes total weighted cost

    sum_r B_r + sum_{r in F} a_r + |Z minus N[F]|.           (2)

The fixed base slots are independent of F. A leaf-like witness is the actual active child t of the corresponding root. A path-like witness is its actual grandchild v. A marked row containing a leaf-like witness and two distinct cycle marks must be centered at that witness's cycle root. A marked row containing a path-like witness cannot contain two distinct cycle marks. No marked row contains witnesses from attachments at two different cycle roots: their physical distance is >=3. These facts will establish the two-limited property after lifting.

## 4. Fractional circular interval problem

Write m=|Z| and compress the surviving columns into their cyclic order. There are no adjacent deletions in the three-type case, so m>=4. Each reduced row is a cyclic interval of length <=3 in this order, contained in a physical arc of at most three consecutive cycle vertices. Include all consecutive subintervals of a row at its cost, taking the minimum cost if repeated, and all singletons of cost one. Denote the optimum of the fractional packing problem by p.

The [prefix-difference argument](partial-sun-agent21.md#2-exact-fractional-reduction-by-prefix-differences) applies verbatim: for x_j in [0,1], cumulative potentials s_j satisfy s_{j+m}=s_j+p. A forward interval arc of length d and cost a gives s_{j+d}-s_j<=a; a backward unit arc of cost zero gives x>=0. For fixed p these are difference inequalities. Feasibility is equivalent to all directed-cycle weights nonnegative, so p is the least ratio of unadjusted cost to positive winding. Cancel a forward step followed by a backward step using a cheaper or equal-cost subinterval, and decompose at repeated boundary residues. This yields a simple minimizing forward cycle A of winding b in {1,2,3}. Its intervals b-cover every position, all tight at every optimum. For any feasible rational p, shortest-path potentials can be chosen on its denominator grid; in particular l=floor(p).

We claim w=ceil(p). If b=1 the intervals of A are the integral cover. If b=3 each of the m starts occurs with a length-three interval, hence there cannot be a deleted physical root (a triple of consecutive surviving positions crossing it would have physical span >=4). This is the original all-present problem. All triples are tight; subtraction gives x_{i+3}-x_i integral, and the step-three permutation is cyclic. Thus if p is nonintegral all x_i equal 1/3 or 2/3 and costs are constant. If p is integral take binary x; each maximal run of ones and of zeros has length one or two. Pair each one-run with its following zero-run. The four patterns 10,100,110,1100 are covered at cost equal to the number of ones: respectively a tight cheap triple centered at the 1, the cheap triple, the expensive triple, or a singleton plus a cheap triple. This proves w=p. The constant fractional cases are the bare/full-sun formulas of [Agent18](flexible-slot-matching-agent18.md#3-exact-flexible-slots-for-all-marked-cycles) and [the sun extension](bonus-slot-groups-agent18.md#3-full-marked-sun-cycles-mixed-with-arbitrary-marked-trees-and-cycles).

For b=2 and integer p, the overlap argument of [the partial-sun proof](partial-sun-agent21.md#21-integer-p-in-a-two-cover) also applies without change. Here are the details ensuring compression causes no problem. The intervals start and end at distinct respective boundaries with identical sets of start/end boundaries; exactly two cover each segment between them. Two intervals cannot intersect in separated segments, because their supporting physical arcs have length <=3 on the n>=7 cycle. The overlap graph is therefore connected with equal numbers of vertices and edges; contained intervals are leaves, noncontained intervals have two core neighbors (one at each end), and the core is a cycle. For binary tight x, an even core admits a bipartition integral cover of cost p. An odd core with a zero-mass overlap admits alternating choices selecting both intervals of that overlap, again cost p. Otherwise every core overlap has positive integral mass, each core interval has cost two and meets two overlaps of mass one, so there are no attached leaves. Each interval consists of two consecutive overlap segments of total length <=3. Some overlap segment has length one. Cover that segment by its singleton and the remaining segments by alternating intervals in pairs, giving cost p.

It remains to round a half-integral p, necessarily b=2. This is also the only nonconstant positive gap case, as the following construction shows.

## 5. Half-mark circuit and local seam exchange

Choose half-integral x by the difference potentials, with H the cyclic set of half marks, I the full marks and all other effective positions zero. Since p is a noninteger half-integer, r=|H| is odd. Every tight interval contains either zero or two half marks. The two-cover A gives a 2-regular multigraph on H, with each edge connecting consecutive half marks in cyclic order. An odd component must be the full cyclic r-cycle, so there is exactly one edge interval E_i joining H_i to H_(i+1). Every physical clockwise gap between these half marks is one or two edges. In particular n>=7 forces r>=5. Each E_i contains at most one integral extra position, which may be in its own gap or the adjacent gap of a neighboring E. Any remaining tight interval has no half marks, hence is a singleton on a full mark (each physical gap has at most one effective integral position).

If two E's share an integral mark, pair them. The pairs are disjoint and consist of neighboring E's, one occupying its own gap and the other extending into it. Both have cost 1 if the extra mark is zero, 2 if full. The unpaired E's are monomers; there are an odd number. A monomer of cost 1 is called cheap, one of cost 2 expensive.

An expensive monomer contains a full mark between its two half marks, with a singleton as second coverage. An expensive paired E either spans such a full-mark gap, or extends from two physically consecutive half marks into its partner's full-mark gap. There cannot be two consecutive expensive gap-spanning edges, since the physical triple full-half-full violates capacity at most two.

A seam at H_j between E_(j-1),E_j is clean if these two intervals share only H_j. At a clean seam choose the alternating matching of the other half marks, i.e. E_(j+1),E_(j+3),...,E_(j+r-2). Its intervals have disjoint effective supports. Every zero is covered: its two incident edges are adjacent and the only adjacent pair both omitted is the clean seam, which shares no zero. Add singleton H_j and all full positions not covered by the matching. The total cost is

    (r-1)/2+|I|+1=ceil(p).

Replace each selected interval by a containing physical row of the same cost. Such a row is tight, so can add only zero positions (or deleted columns, which are already covered in the lifted graph). Its physical center is distinct from those of other selected half edges, and from omitted cheap edges, because its row contains just its own two half marks. The original component cover of (2) therefore has weighted cost W_Y and fixed singleton H_j, among possibly others.

### 5.1. Seam with two paying edges

A paying edge is either cheap (type C or B center) or an expensive monomer. If a monomer has a paying neighbor, their seam is automatically clean. Suppose neither paying-neighbor case nor the paired-exchange case below is yet obtained because there is no cheap monomer. Start at an expensive monomer. Some edge is cheap: otherwise there are more full-gap expensive edges than extension edges (each expensive pair has one of each and each monomer is a full-gap edge), contradicting absence of consecutive full-gap edges. If the next edge is cheap we are done. Otherwise it must be paired with the next full-gap expensive edge. Slide its extension from that full mark to the full mark of the current monomer. The new physical triple is consecutive full-half-half and its capacity is two by feasibility. Move the singleton from the old monomer full mark to the new monomer full mark. Tightness and the exact two-cover are preserved; the monomer has moved forward by two edges. Repeat until the next edge is cheap. This terminates before crossing a cheap edge, giving a seam with two paying edges. This is the monomer slide of the partial-sun proof, valid also with deleted roots since every expensive triple has all three physical columns present.

Use the lifted optimal cover at this seam. Start with the one slot containing unmatched H_j. Each of the two paying edges gives an additional witness:

* An expensive monomer supplies its full position, a fixed uncovered singleton, conflicting with H_j.
* A cheap leaf-like center supplies its actual active child t, a fixed uncovered singleton conflicting with H_j through that cycle root.
* A cheap path-like center permits switching its middle center t to its cycle root, which covers H_j and leaves its tip v as a singleton. The other half endpoint was already covered; no other slot changes and the number of centers is unchanged. Add v as an alternative to H_j in its slot.

One may choose H_j or either available tip independently of all other fixed slots (not both tips, as they belong to the same slot). There are three distinct witnesses. All witness slots are connected, since every fixed paying witness conflicts with H_j. The witnesses are two-limited: two off-cycle witnesses at different roots cannot occur in the same marked row; a path tip cannot occur in a row with two cycle marks; in the mixed full-mark/leaf case the only row that could contain both cycle marks and the leaf is the cheap root row, which cannot contain a half mark and a full mark by capacity one. External rows have rank <=2. Thus one bonus group pays W_Y-L_Y=1.

### 5.2. The new paired exchange

If there is a cheap monomer E_i and E_(i+1) is paying, use 5.1. Otherwise E_(i+1) is expensive and paired with E_(i+2) (it cannot pair with the monomer). The seams at H_(i+1) and H_(i+3) are clean: on each seam one edge belongs to the expensive pair or is the cheap monomer, and no integral overlap crosses the seam.

The matching roundings at these two seams differ **only** by exchanging E_(i+2) for E_(i+1). Both cover the same full mark and exactly one of the two endpoint half marks, with the shared middle half mark covered in either choice. Both centers have type A, hence all attached cover data are fixed. All zeros are covered in both roundings. Thus the original cover data have the same number of centers, and the singleton slot for unmatched H_(i+1) may instead take H_(i+3), leaving all other singleton slots unchanged.

Use also the cheap monomer's payment. If leaf-like, its fixed uncovered child t conflicts with H_(i+1), giving the connected two-slot group with witnesses {H_(i+1),H_(i+3),t}. The only possible marked row containing both cycle witnesses and t would be the cheap root row, which already contains H_i and H_(i+1); it cannot also contain the distinct half mark H_(i+3) by capacity one (r>=5). If path-like, switch its middle center to its cycle root at the first seam, permitting its tip v as the third alternative in that same singleton slot. The three witnesses {H_(i+1),H_(i+3),v} are two-limited, since no marked row containing the tip contains two distinct cycle marks. This gives one bonus group at optimal weighted cost. No other slots vary.

These cases exhaust the odd number of monomers. They prove w=ceil(p), and for every mixed fractional reduced pattern the desired lifted group at cost W_Y. Since l=floor(p), the gap is one. Notice that the paired exchange is essential: a cheap monomer at a deleted root need not have an adjacent cheap or unpaired expensive edge.

## 6. Constant patterns and assembly

If all roots are A, use Agent18's bare-cycle certificate: tile into triples and, for n=3q+1, leave one flexible singleton at any of 0,2,4; for n=3q+2 leave fixed 0 and a flexible mark in {1,4,...,3q+1}. These give W'-L=1 and one flexible bonus group. The fixed attached data lift directly by Section 3, and no attached row contains three cycle witnesses.

If all roots are C, use Agent18's full-sun tilings, lifting its private leaves to the active children. For n=3q+r, r=1,2, leave respectively 0, or 0 and 4, uncovered on the cycle, tiling the remaining arcs by consecutive triples. Each uncovered cycle mark v and the two active children of v-1,v+1 form a bonus group. Their union is two-limited: the uncovered cycle vertices have mutual cyclic separation >=4, and each cycle row contains at most one of them and at most its own active child. An off-cycle row contains at most its own root and its one witness child. There are r groups, paying W'-L=r, including the permitted one-unit nonoptimal cover for residue 2. For residue zero there is no gap.

For every zero-gap marked component (including trees) use an optimal fixed cover. For every other unicyclic component use the lifted local groups above. Sum their h,u,g and W',L. External marked-neighbor rank <=2 ensures the complete witness union is two-limited even with arbitrary external pair conflicts. The connected bonus-slot lemma yields gamma_X<=2rho_X-1. QED.

## 7. Exact diagnostics and frontier

[Exact checker](../sims/unicyclic_rooted_agent21.py) tests (1) on 150 random rooted unicyclic graphs of order at most 16 by independent exhaustive integer covering and packing, with 67 zero-gap shortcuts and two gap-one graphs. It tests all 9,278 ternary rotation classes of cycle lengths 7–10, comparing exact integer optima against the prefix fractions, and verifies all 286 mixed fractional witnesses in their canonical bare/leaf/path models, including three paired-exchange cases. All pass. The six constant nonintegral patterns use the earlier exact certificates. The checker uses only integer arithmetic, and these finite diagnostics are not premises of the theorem.

The remaining frontier is marked components with multiple cycles, or external rows of rank >2. The rooted transfer suggests leaf-block elimination and boundary-aware bonus certificates for cactus components, but such an extension is not claimed here. The original unrestricted Q4.1 and unrestricted girth-seven/eight additive problem remain open.
