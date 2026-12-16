# Near-half connectivity equals isolated-vertex obstruction; exact eight-color threshold

Agent 9, 2026-12-09. New author-level theorem extending Manas/Mathew, independent review and comprehensive novelty decision pending. The theorem below treats the even-palette case left unpursued in Manas, §4, and more generally a near-half range. The numerical even threshold for arbitrary m is reduced to a constrained covering number, not evaluated in closed form.

## Source and definitions

[Archit Manas, How many colours to connect cliques?, arXiv:2608.06418 (2026-08-05)](https://arxiv.org/abs/2608.06418) defines A(n,r) as the worst-case minimum number of colors connecting a spanning clique subgraph, B(n,r) as the worst-case minimum number giving no isolated vertices. Throughout n>=2, colors are available labels and may be unused. B<=A<=ceil(r/2): partition the colors into two sets of size at most ceil(r/2); if the first color union is disconnected, all intercomponent edges have colors in the second, which therefore connects. Theorem 4.1 settles the first n attaining ceil(r/2) for odd r; §4 explicitly does not pursue the even r case.

## Theorem 1 (near-half equivalence)

Let r=2t+c with c>=1 and t>=max(c+1,2c-1). Then for every n>=2,
    
    A(n,r)>t if and only if B(n,r)>t.

In particular for even r=2m and m>=4, the least order attaining A(n,2m)=m equals the least order attaining B(n,2m)=m. Moreover the transformation preserves the vertex set: every coloring witnessing A>t can be recolored on exactly the same vertices so that every t-color selection has an isolated vertex.

### Proof

Fix a palette P of r colors and an edge coloring witnessing A>t. For every t-subset T of P, the selected spanning graph G[T] is disconnected. A T-cut is a nonempty proper vertex subset A with all crossing colors in S=P minus T. Put d(T,U)=|T minus U| for equal-size selections. Call T and U distant if d>=c.

**1. Distant cuts are parallel.** Suppose a T-cut and a distant U-cut cross in the sense that all four cells X00,X01,X10,X11 of their common refinement are nonempty. Put S'=P minus U, I=S intersect S'. Opposite cells are joined completely by I-colored edges. Thus G[I] has at most two components. Since |I|=t+c-d<=t, the case |I|<t is impossible (add one color across components). Hence d=c and |I|=t. The two opposite-cell unions must be precisely the two components, so no edge crossing between them belongs to I.

Now use only C=S minus S', of size c. The edges between X00 and X10 and between X01 and X11 cross the first cut only and join different opposite-cell unions; their colors therefore all lie in C. Consequently G[C] has at most two components, each containing one of these adjacent-cell pairs. Adding any color on an edge between the pairs (if needed) connects using at most c+1<=t colors, contradiction. This sharpened adjacent-cell step avoids needing t>=2c.

**2. Orient every cut intrinsically.** Call a cut side c-starred if some outside vertex sends edges into that entire side using at most c colors. If A is a T-cut and B is a disjoint U-cut with distant labels, choose any c-subset K of S minus S'. The complete bipartite graph between A and B lies in G[S minus K]. This uses t colors and cannot be connected; choose a vertex outside the component containing A union B. Its edges into A all have colors in K. Thus A is c-starred, and by symmetry B is too. Both complementary sides of a single cut cannot be c-starred: the two star centers lie on opposite sides, their incident star-color sets share the color of the edge between centers, and the two stars together span a connected graph with at most 2c-1<=t colors.

Each T has a distant label U (take a disjoint t-set) and each has a cut. Step 1 and the disjoint-side argument imply that exactly one side of every cut is c-starred, independently of any choices. For any pair of cuts of distant labels, their uniquely c-starred sides are disjoint.

**3. Canonical component.** Let R_T be the union of all c-starred sides of T-cuts. Each is a union of G[T]-components. R_T is nonempty and disjoint from R_U for every distant U, hence proper. Choose any component C disjoint from R_T. Its vertex set is a T-cut and cannot be c-starred; its complement is c-starred and so is contained in R_T. Since C is disjoint from R_T, equality follows. Thus R_T is itself a T-cut and its complement is a single canonical component.

**4. Missing-color labels.** For a vertex v let F_v be the family of labels T with v in R_T, and let M_v be the union of those t-sets (empty if F_v empty). All pairs of labels in F_v have distance at most c-1. We claim |M_v|<=t+c-1. Otherwise |P minus M_v|<=t. Fix T0 in F_v and choose a t-set U containing P minus M_v and disjoint from T0; this is possible because both P minus M_v and T0 are disjoint and |P minus T0|=t+c. Every T in F_v meets U in at most c-1 elements, because U misses T0 and |T minus T0|<=c-1. Thus d(T,U)>=t-c+1>=c. Consequently for w in the nonempty R_U, w is outside every R_T with T in F_v, and v is outside R_U. The edge vw must avoid every T in F_v and U, hence avoids M_v union U=P, contradiction.

For distinct vertices v,w we also have M_v union M_w != P. If F_v and F_w share a label T, their unions intersect in at least t elements, so |M_v union M_w|<=2(t+c-1)-t=t+2c-2<2t+c. If they share no label, the original edge vw avoids every T in F_v (because w is outside R_T) and every U in F_w, so its color lies outside their union.

**5. Recolor.** Color each edge vw by any available color outside M_v union M_w, which exists by Step 4. Every t-set T is contained in some M_v because R_T is nonempty. That vertex v has no incident edge with color in T. Thus every t-color selection leaves an isolated vertex; smaller selections do too by extension. This proves B>t. The converse follows from B<=A. QED.

## Theorem 2 (exact even-palette reduction)

Let C*(2m,m,m-1) be the minimum size of a family H of m-subsets of a 2m-element ground set that covers all (m-1)-subsets by containment, with no complementary pair in H. For m>=2, the least n with B(n,2m)=m is exactly C*. For m>=4, Theorem 1 proves this is also the least n with A(n,2m)=m.

Proof for B: an obstruction has missing-color set M_v at each vertex, the complement of the set of its incident edge colors. Since any vertex's incident colors form a spanning star, at least m are incident (otherwise B<=m-1), so |M_v|<=m. Each (m-1)-set is contained in some M_v, and the union of two distinct vertices' missing sets is proper (their edge color is outside it). Conversely such a family of missing sets defines an obstruction by choosing any allowed edge color.

Remove duplicates and sets of size <m-1. Let H be the surviving m-sets; no complementary pair. Every uncovered (m-1)-set must be present individually, so |H| plus the number of uncovered (m-1)-sets is at most n. We now make all blocks size m without increasing this budget.

For an uncovered T of size m-1, if some m-superset B of T has its complement absent from H, add B. It covers T, so the budget does not increase. Otherwise all m-subsets of Q=P minus T (the complements of the m-supersets of T) are in H. Choose such a B, remove its complement B^c from H, and add B. Every (m-1)-facet of B^c lies in another m-subset of Q, since |Q|=m+1, so no previously covered set is lost. No complementary pair is created, and T is newly covered. Either operation strictly decreases the uncovered count. The process terminates at a complement-free m-cover of size at most n. This proves the lower bound. Conversely any such cover defines an obstruction on |H| vertices by the missing-set construction. Such covers exist (all m-sets containing one fixed point), and the elementary lower bound C*>=ceil(binom(2m,m-1)/m) follows by counting. This is an exact reduction; the value of the constrained covering number for general m remains a distinct question.

## Theorem 3 (exact eight-color threshold)

C*(8,4,3)=17. Consequently the least n with A(n,8)=4 and the least n with B(n,8)=4 are both 17.

**Upper bound:** on the eight points 0,...,7, use these 17 four-set masks (bit i denotes point i):

    39,75,147,141,85,57,225,46,150,102,154,178,210,92,116,228,232

Every 3-subset is contained in one block; no two blocks are complementary. The exact Lean source [EvenCover8Witness.lean](../lean/EvenCover8Witness.lean) checks the literal family, its length, distinctness, enumeration of all triple masks, and semantic coverage and pairwise proper unions with ordinary kernel decide. No numerical solver is used for the proof, although a mixed-integer solver helped discover the witness.

**Lower bound:** Suppose H is a complement-free 4-cover of all triples on eight points with N<=16 blocks. We may assume all blocks distinct. Every point v is in at least seven blocks, since its 21 triples must be covered and a block through it covers three such triples. Let d(v) be its block degree.

Case 1: some v has d(v)=7. Deleting v from those seven blocks gives seven triples (lines) on the other seven points covering all 21 pairs exactly once. Each point is on three lines; each pair is on exactly one line. Any two distinct lines meet: a fixed line has nine point-line incidences, three with itself; every other line meets it at most once, so all six other lines meet it exactly once.

Every four-set of the seven other points either is the complement of a line or contains exactly one line. Indeed, the seven line complements contain none. Two lines cannot fit in a four-set because their union has size five. Each line lies in four four-sets, giving 28 distinct four-sets with a line; with the seven line complements this exhausts binom(7,4)=35.

The seven complements of the v-containing blocks are forbidden by complement-freeness. Thus any other block is a four-set containing exactly one line. There are 35 triples on the seven points, of which only seven are lines. Each remaining block covers exactly three of the 28 nonline triples, so at least ceil(28/3)=10 additional blocks are necessary. This contradicts N<=16.

Case 2: every d(v)>=8. The sum of degrees is 4N<=64, hence N=16 and all d(v)=8. Define the excess multihypergraph of triples: each triple appears with multiplicity equal to the number of covering blocks minus one. Its degree at every v is 3, since 8 blocks through v contribute 24 triple incidences to the 21 triples containing v. For every pair vu its excess pair-degree is 2*d(vu)-6, where d(vu) is the number of blocks containing that pair; this is even because each block through the pair covers two of its six extensions to triples.

Fix v. The link multigraph of the excess hypergraph at v has exactly three edges, no loops, and all vertex degrees even. It must be a simple triangle: a repeated edge would leave odd degrees after accounting for the third edge, and a simple nonempty even-degree graph with three edges is a triangle. Thus if v has repeated triples vab,vac,vbc, the link at a has edges vb and vc and must also have bc, giving repeated triple abc. These four triples exhaust the degree three of each of v,a,b,c. The remaining four points have the same property. Therefore the excess triples are exactly the four triples of a four-set A and the four triples of its complement D, each with multiplicity one. All mixed triples (meeting both A,D) are covered exactly once; pure triples twice.

Let a,b in {0,1} record whether A,D respectively are blocks. Let x,y,z count mixed blocks of types (3A,1D),(1A,3D),(2A,2D). Counting pure triples with multiplicity gives 4a+x=8 and 4b+y=8. Counting mixed triples of types (2A,1D) and (1A,2D) gives 3x+2z=24 and 3y+2z=24. Hence x=y and a=b. The complementary pair is forbidden, so a=b=0, x=y=8, z=0. Now fix d in D. The six triples comprising d and two points of A can only be covered by (3A,1D) blocks containing d. Each such block covers three of them, so exactly two such blocks must cover them. But two distinct triples of A on four points share a pair, giving a repeated mixed triple, contradiction.

Both cases impossible. This is a purely combinatorial proof of the lower bound. Together with the literal kernel-checked witness it proves the exact value.

## Small even palettes

For r=2, both first attain their maximum 1 at n=2. For r=4, both first attain 2 at n=3 (a rainbow triangle); no two-point obstruction. For r=6, the two thresholds differ: A(n,6) first attains 3 at n=4 (all six edges of K4 distinct; on K3 two colors always suffice). B(n,6) first attains 3 at n=6. By Theorem 2 its threshold is C*(6,3,2). Five triple blocks would cover all 15 pairs exactly once, impossible because each point has five incident pairs and each triple through it covers two. Six complement-free blocks given by masks 7,25,41,14,50,52 cover all pairs (direct finite check). This explains why Theorem 1's range does not extend to t=2,c=2.

## Evidence and limits

The general cut argument explicitly builds on Manas/Mathew Theorem 4.1, extending its parallelism and orientation with c-starred sides and a new recoloring transformation. The even numerical reduction and the 8-color exact value are mathematical companion results; bounded literature searches found no identical theorem, but independent reviews and full novelty assessment remain necessary. The source's even case is not evaluated for arbitrary m beyond the exact covering-number characterization; do not claim a complete closed-form original resolution or increment the verified-original count. The Lean source checks the explicit 17-block upper construction, not the general recoloring or analytic lower argument.
