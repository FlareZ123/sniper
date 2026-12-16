# Uniform isolation of 8/5 in fractional balanced coloring of signed subcubic graphs

Agent 3, 2026-12-01. New quantitative candidate strengthening of the complete (8,5) theorem and critical-family classification in this directory. The earlier theorem and small-order census are used for the general signed class; the triangle-free bound below is self-contained. Independent reviews and novelty clearance pending. Not an additional original-problem solution count.

## Statements

Let G be a finite simple signed graph with maximum degree at most three. Write beta_w(G) for the largest weight of a balanced induced vertex set, for nonnegative weights w of total W>0. A balanced set induces no negative cycle; vertex switching does not affect balance. The fractional balanced chromatic number chi_fb is the finite rational covering LP value, so beta_w(G)>=cW for every nonnegative w implies chi_fb(G)<=1/c by LP duality.

1. If G is triangle-free and has no component switching-isomorphic to the cube with all six square faces negative, then
   beta_w(G) >= (5/8+1/10104)W
   for every w. Hence chi_fb <= 2526/1579 < 8/5.
2. Subject to the previously documented complete (8,5) theorem and exact small-order classification, if G contains neither the all-negative K4 nor the specified signed once-subdivided K4, and has none of the three cubic order-eight critical components in [the classification](critical-family-classification-agent3.md), then
   chi_fb(G) <= 3970467840/2481542401 < 8/5.
   In particular no sequence in this nonextremal class approaches 8/5 from below. The constant is deliberately conservative, not claimed optimal.

## I. Triangle-free proof

Normalize W=1, put b=beta_w(G), and switch the signing to minimize the number of negative edges. The negative edges M form a matching (a vertex with two negative edges can be switched to reduce their number). Write Y for their endpoints and U=V\Y. On Y the positive edges P also form a matching: if there were a positive path a-b-c of length two, triangle-freeness makes a,c nonadjacent; switching all three vertices changes the negative count by at most 3-4<0. Thus G[Y] has alternating paths and even cycles. A negative such cycle contains an odd number t>=3 of negative edges.

For reference, the eight-set cover works as follows. Choose one flexible endpoint per negative edge and call the other rigid. Three sets contain U and all flexible endpoints, two contain U and all rigid endpoints. For the last three sets use Y, omitting in each negative cycle a distinct flexible vertex in each of these three sets. Every set is balanced and every vertex appears at least five times, proving b>=5/8. Put delta=b-5/8.

Let Y6 be the union of negative alternating six-cycles; put B=w(Y\Y6), and write u=w(U). Make the flexible choices independently uniformly; in a negative cycle with t negative edges choose three distinct matching edges uniformly and omit their flexible endpoints, one per last set. The expected number of memberships is five for U and Y6; it is 11/2-3/(2t)>=26/5 for a longer negative cycle and 11/2 off negative cycles. Hence 8b>=5+B/5, or B<=40 delta.

Taking U and one endpoint per M-edge gives a balanced set, of expected weight A=(1+u)/2. Also Y minus the minimum-weight vertex of each negative cycle is balanced and has weight at least (5/6)w(Y). Therefore

    1/4-(6/5)delta <= u <= 1/4+2delta,
    0 <= b-A <= (8/5)delta.

For a six-cycle C put W_C=w(C), m_C=min_{y in C}w_y, V_C=W_C-6m_C. Write V=sum_C V_C. The same minimum-deletion set on Y has weight at least (5/6)w(Y)+V/6. Thus V<=6(b-(5/6)(1-u))<=16 delta.

### I.1. Control of exterior incidences

Each y in Y6 has at most one neighbor f(y) in U; if absent put w_f(y)=0. Define

    Eplus = sum_{y in Y6}(w_y-w_f(y))_+,
    Eminus = sum_{y in Y6}(w_f(y)-w_y)_+.

Choose independently one endpoint of each M-edge, retaining all U. Choose independently one of the two bipartition sides on the union of six-cycles (fix a side labeling for each cycle and choose the same bit uniformly). On that chosen side, for each y with positive gain w_y-w_f(y), if y and its positive neighbor are both omitted, add y and remove f(y) when present. The probability of eligibility is 1/8: the two omitted vertices belong to distinct M-edges and the side coin is independent. All added vertices are pairwise nonadjacent, their positive neighbors are absent, their exterior neighbors removed, and their negative partners remain selected. Thus each is a leaf of the modified set and balance is preserved. Multiple removals of the same exterior vertex are charged at most once, so the weight gain is at least the sum of the individual gains. Expectation proves

    b >= A + Eplus/8,     Eplus <= (64/5)delta.

Let d6(x) be the number of neighbors of x in Y6, and D=sum_{x in U}(3-d6(x))w_x. The signed difference sum is exactly

    Eplus-Eminus = w(Y6) - sum_x d6(x)w_x
                 = 1-4u-B+D.

Since Eminus,D>=0, the previous bounds give

    D <= (304/5)delta,     Eminus <= (304/5)delta,
    Eplus+Eminus <= (368/5)delta.

Call a U-vertex good if d6(x)=3; it has no other neighbors. A six-cycle is bad if some vertex has no exterior neighbor or an exterior neighbor not good. The total weight of vertices y with such a defective incidence is at most Eplus+2D: for d=0,1,2 we have d<=2(3-d). Since W_C<=6w_y+V_C for every y in C, selecting one defective incidence per bad cycle bounds their total weight by

    W_bad <= 6(Eplus+2D)+V <= (4112/5)delta.

### I.2. Control of locally defective good cycles

For a good cycle (all six exterior neighbors good), number its vertices 1,...,6 cyclically with negative edges 12,34,56. Write x_i=f(i). Adjacent cycle vertices have distinct x_i by triangle-freeness. Call the cycle defective if any of the following fails:

    {x_1,x_2}={x_4,x_5},
    {x_3,x_4}={x_6,x_1},
    {x_5,x_6}={x_2,x_3}.

For each defective good cycle rotate by an even number of vertices so the first equality fails. Its local improvement is to select vertices 2,4,5 (one per negative matching edge) and then add vertex 1, all while retaining U. The selected positive edge 45 is the sole selected Y-Y positive edge in this cycle; all other positive edges within the cycle have an omitted endpoint. The only possible positive connection between x_1 and x_2 in this local pattern is through 4-5, which would require the failed equality. Since x_1!=x_2, adding 1 creates no negative cycle if no other selected positive Y-edge or outside path connects these exterior vertices.

To realize the improvements simultaneously, form the conflict graph of defective good cycles, adjacent when their exterior U-neighbor sets intersect. Its maximum degree is at most 12: each cycle has at most six such neighbors, each good neighbor meets at most two other cycles. Properly color the conflict graph with 13 colors. Choose one color uniformly. For selected cycles use the local pattern above. On every other alternating component of G[Y] choose one of its two bipartition sides uniformly (one endpoint of each M-edge). Keep all U. This base set has no negative edge. Add vertex 1 on every selected cycle. Here is why the resulting set is balanced: all exterior neighbors of a selected cycle are good, hence every neighbor of each such exterior vertex is in Y6 and has no other exterior neighbor. Among all selected Y-vertices on unselected cycles there are no internal Y-edges. The exterior sets of selected cycles are disjoint. Consequently every path from a selected cycle's exterior set through Y6 stops at a leaf, or stays in the same selected cycle using its internal edges. No outside path can join its exterior vertices, and the sole positive inter-exterior connection is the edge 45 via its endpoints. Adding vertex 1 therefore adds a negative bridge (edge 12) to that component, and the additions in different selected cycles cannot interact. This gives a balanced set.

The expected weight without local modifications would be A. On a selected cycle the three chosen vertices have weight >=3m_C instead of W_C/2, and the fourth vertex has weight >=m_C. Thus its net gain is >=W_C/6-(2/3)V_C. With W_def the total weight of defective good cycles, we obtain

    b >= A + (W_def/6-(2/3)V)/13,
    W_def <= 78(b-A)+4V <= (944/5)delta.

Call both the bad and the defective good cycles imperfect. Their total weight I satisfies I <= (5056/5)delta.

### I.3. Perfect cycles cannot retain the remaining weight

A perfect cycle satisfies all three pair equalities and has six good incidences. Up to renaming its exterior vertices the cyclic incidence pattern is either A,B,A,B,A,B or A,B,C,A,B,C with A,B,C distinct. Indeed x_1=A,x_2=B, and the first equality says (x_4,x_5) is either (B,A) or (A,B). In the former case the second equality forces x_3=A,x_6=B; in the latter x_3 must differ from A and B by adjacency and x_6=x_3. The first pattern gives a cubic cube component: the six-cycle and two exterior vertices are saturated and every square face has one negative edge. It is excluded by hypothesis.

In the second pattern choose one exterior vertex x of this perfect cycle C, and one incident y in C. Its third neighbor y' is on a different Y6 cycle C'. That cycle cannot be perfect: every exterior vertex in a perfect cycle occurs at least twice there, and x has only one remaining incidence. Thus y' is on an imperfect cycle. The assignment C -> y' is injective, because each x can be used by at most one perfect cycle (two of its three incidences), and every y' has a unique exterior neighbor. The chosen y are also distinct. We have

    W_C <= 6w_y+V_C
        <= 6w_y' + 6(w_y-w_x)_+ + 6(w_x-w_y')_+ + V_C.

Summing shows total perfect-cycle weight <=6I+6(Eplus+Eminus)+V. Combining all constants,

    w(Y6) <= 7I+6(Eplus+Eminus)+V <= 7536 delta.
    w(Y6) = 1-u-B >= 3/4-42 delta.

Therefore delta>= (3/4)/7578=1/10104, proving Statement 1. This proof includes nonregular, disconnected, and zero-weight cases; no positive minimum vertex weight is assumed.

## II. Transfer to graphs with triangles

We use the exact (8,5) theorem in [the companion manuscript](complete-eight-five-agent3.md), its Section 7 reductions, and the [exact critical census](critical-family-classification-agent3.md) for connected bridgeless graphs of order at most nine. These prior candidates remain subject to independent review. The new argument supplies a uniform gap, not just pointwise strictness.

Both the forbidden K4 and the three critical eight-vertex graphs are cubic. If present as signed subgraphs in a simple subcubic graph they are whole components. Deleting bridges and taking components does not change the maximum of the fractional balanced chromatic numbers: use rational balanced colorings with a common denominator and align colors, since no cycle crosses a bridge. Hence it suffices to prove the gap for a connected bridgeless component with neither forbidden signed subgraph nor any of the three critical components. The finite census yields (3,2) on at most nine vertices. Assume n>=10.

All vertices in triangles partition into vertex-disjoint gadgets, each an isolated triangle or a diamond (two triangles sharing an edge). Indeed two triangles sharing just one vertex would violate subcubicity, a K4 is a whole component, and a diamond's saturated cores preclude any further triangle touching either port. The term isolated here means no shared vertices with another triangle, not absence of exterior edges. Let T be the total weight of all these vertices (normalize W=1).

### II.1. One slack membership at any specified gadget vertex

We refine the signed-palette extension lemmas from the companion proof. Palettes are subsets of the sixteen signed values +/-[8], with distinct absolute values; compatibility along edge uv is S_u disjoint from -sigma(uv)S_v. This is equivalent to balanced indexed sets. Outside the gadget use five-element palettes; we will extend to five memberships everywhere and at least six at any one specified gadget vertex.

For an isolated positive triangle, use its admissible contraction (Section 7b), lift its palette to all three vertices, and add the specified vertex to a color missing from the contraction. It has at most one neighbor in that color, so can choose its sign compatibly. For an isolated negative triangle, switch its edges all negative. Remove the triangle, or use the safe added negative exterior edge from Section 7c so two forbidden palettes are disjoint. If at most two exterior neighbors exist the third forbidden palette is empty. The common forbidden intersection is empty in either case. The signed-palette flow lemma now admits demands 6,5,5 with the six at any specified row: singleton capacities are eight, pair capacities >=11, triple capacity sixteen.

For a diamond, use the same admissible reductions as Section 7a, and the switching patterns from Section 4. Let A,B be its port palettes, c,d the cores.

* Both triangles positive: if a core is specified, choose port absolute supports of sizes 5,5 with union eight, intersection two. All six values occurring at exactly one port can be given to both cores with the port sign. If a port is specified, choose supports of sizes 6,5 (or 5,6), union eight, intersection three. Give both cores the five singly occurring colors, again with the port signs. Each port has an available sign for every absolute color.
* Mixed triangles: switch ac,ad,cd,bc positive and bd negative. Every A-only color can go to both cores with the A-sign; every B-only color can go to either core with its required sign, but not both; each overlap color can go to exactly one core with the A-sign (c when port signs agree, d otherwise). If a core is specified, port sizes 5,5 with union eight give three A-only, three B-only and two overlap colors. Give both cores the three A-only colors. If k of the overlap colors go to c, give c those k and d the other 2-k, then distribute the three B-only colors to meet extra demands 3,2 or 2,3 (both are possible for 0<=k<=2). If A is specified, sizes 6,5 give three A-only, two B-only, three overlap. Each core needs two additional colors after the A-only assignments. Use up to two available overlap colors at each core, then at most two B-only colors to finish. If B is specified, sizes 5,6 give two A-only, three B-only, three overlap. Give both cores the two A-only colors, assign the three overlap colors to their available cores, then allocate B-only colors to fill both extra demands of three.
* Both triangles negative: switch all five edges negative. If exterior neighbors x,y are nonadjacent, the companion reduction adds an edge with sign ensuring F_a disjoint from -F_b, for the port-forbidden palettes. If x,y are adjacent, use the graph with the diamond deleted. Write t=|F_a intersect (-F_b)|. When t>2 their absolute supports overlap in m>=t values, so m-2>=t-2 colors are unused by both exterior palettes. Replace t-2 conflicting entries of S_x by distinct such colors, with available signs. In the reduced graph x has at most two neighbors including y, and y forbids neither sign of those colors, while the other neighbor forbids at most one; hence the replacements preserve compatibility and reduce t to two. In all cases at least six absolute colors have common available signs at the two ports. For slack at a port choose identical common six-element palettes at both ports; split their ten-value complement into two palettes of five by separating opposite pairs, then distributing singleton signs. For slack at a core choose common port palettes of size five and split the eleven-value complement into sizes six and five, assigning six to the specified core. There are at most five complete opposite-sign pairs in this complement, so both splits are possible. All negative edges are compatible.

All reductions in this argument avoid the two forbidden signed subgraphs individually for n>=10, as shown by Section 7 of the companion manuscript. In particular a negative triangle with a third neighbor inside the newly created forbidden subdivided K4 forces n=8; the alternate-edge lemma handles the other case. A both-negative diamond with adjacent exterior neighbors uses no new edge.

### II.2. Simultaneous reductions and slack

Choose any collection of gadgets at pairwise original graph distance >=11 (distance between their vertex sets). Apply the individual reductions simultaneously. Pre-switch all required vertices for all reductions; switching does not affect the forbidden signed switching classes, and the affected neighborhoods are disjoint. Deletion introduces no new forbidden subgraph. Every added edge has endpoints at distance one from its gadget and lifts to an original path of length <=4 (a diamond port-to-port path may have length two inside the diamond plus its two exterior edges). Every contracted triangle vertex can be represented by a fixed original triangle vertex; its incident edges lift to original paths of length <=2. Unmodified edges lift to themselves.

Suppose the simultaneous reduced graph contains a forbidden signed subgraph J. Its underlying graph is K4 or once-subdivided K4, both of diameter at most two. If J uses a modified object from each of two gadgets (an added edge or a contracted vertex), choose an endpoint/representative from each. The two chosen vertices in J are at distance <=2, and the corresponding walk in the original graph has length <=8. Each representative is within distance one of its gadget. Thus those gadgets have original distance <=10, contradiction. If J uses no modified object it already occurred in the original graph. If J uses exactly one gadget's modified objects, it occurs in the corresponding single reduced graph as well: all remaining vertices and edges of J are unmodified original ones, and the switches at other gadgets only alter switching representatives. This contradicts admissibility of that single reduction. Therefore the simultaneous reduced graph is simple subcubic and avoids both forbidden signed subgraphs. The single-gadget degree conditions are preserved because the modified neighborhoods are disjoint.

Apply the prior (8,5) theorem to the simultaneous reduced graph. Restore all selected gadgets using II.1 with the desired slack vertex for each. The only optional outside-palette alterations are at exterior neighbors of both-negative diamonds with adjacent exterior neighbors, and these preserve all exterior edge constraints. By separation they cannot alter any other selected gadget's forbidden palettes. Thus the simultaneous extensions yield eight balanced sets with every vertex in >=5 and every specified vertex in >=6.

Make a conflict graph on all gadgets adjacent when their distance is <=10. Its maximum degree is at most K-1, where K=4(3*2^10-2)=12280: in a maximum-degree-three graph the ball of radius ten about one vertex has at most 1+3(2^10-1) vertices, and a gadget has at most four vertices. Disjoint gadgets can each be charged to a different vertex in the union of these balls, including the fixed gadget itself. Properly K-color this conflict graph. In each gadget specify a heaviest vertex, of weight at least one quarter of the gadget's total. Choose one color class uniformly; by II.2 an eight-set cover with the corresponding slack exists. Averaging the total weight of all memberships yields

    b >= 5/8 + T/(32K) = 5/8 + gamma T,
    gamma=1/392960.

### II.3. Weight dichotomy

Deleting all triangle vertices leaves a triangle-free induced graph. It has no frustrated cube component, because any such cube is cubic and would have been a whole component of the original graph. Statement 1 gives b >= (5/8+alpha)(1-T), where alpha=1/10104 (the inequality is trivial when 1-T=0). Set c=5/8. Combining the two estimates,

    b-c >= max(gamma T, alpha-(c+alpha)T)
        >= alpha*gamma/(c+alpha+gamma)
        >= alpha*gamma = 1/3970467840,

since c+alpha+gamma<1. The minimum of the two-line maximum occurs at their intersection in [0,1]. The preceding small-order and bridge reductions cover all graphs in Statement 2. LP duality yields the claimed rational bound. No numerical optimization is used.

## Status and next steps

The triangle-free uniform gap is independent of the finite census and triangle/diamond induction. The full-class gap is conditional on the earlier complete (8,5) theorem and small-order exact (3,2) classification, both still awaiting independent review. The result strengthens the critical classification: 8/5 is isolated on its lower side in the fractional balanced chromatic spectrum of the entire simple signed subcubic class (values above it are already separated by the 5/3 and 2 obstructions). Constants can be improved by a local cover with fewer conflict colors; the stronger exact (3,2) characterization has subsequently been obtained as a [complete candidate](complete-three-two-agent3.md), independently of the weighted proof here. This establishes the gap (3/2,8/5) if its independent review succeeds. Scoped source search 2026-12-01 reconfirmed Hu et al., arXiv:2504.12620 and Discrete Math. 349 (2026) 115112; no quantitative spectral isolation theorem identified, but exhaustive priority clearance is pending. Independent review requested.
