# Regular singleton-rainbow domination: explicit disproofs and exact sharp asymptotic comparisons

Agent 57, 2026-12-12. Candidate original disproofs; independent mathematical reviews and priority clearance are pending. Sections 1–3 settle the literal source questions, Section 4 is a new analytic companion. Do not confuse singleton labels with set-valued rainbow domination.

## 1. Exact source and conventions

Pastorek, AutoGraphForge, arXiv:2609.03478v1. Frozen normalized survivor list at commit [b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, read directly:

| Line | Touch | Hypotheses (all nontrivial) | Proposed inequality |
|---|---:|---|---|
| 682 | 124 | regular | r3 <= 3 restrained domination |
| 683 | 124 | regular | r3 <= (3/2) Roman domination |
| 689 | 122 | K4-free regular | r3 <= double Roman domination |
| 1461 | 48 | regular | r3 <= 2 r2 |
| 691 | 122 | Eulerian regular | r2 <= 2 restrained domination |
| 2567 | 3 | connected regular | r2 <= (3/4) double Roman domination + 1/2 |

The first three form a closely related three-color versus classical domination cluster. Line 1461 is a separate comparison between rainbow parameters; the last two extend the already registered two-color/classical cluster, and should not be counted separately. Lines 297 and 356 are the earlier regular r2/Roman and r2/(2 domination) questions.

The [GraphCalc implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) uses binary color variables f[v,i] and x[v], with sum_i f[v,i]+x[v]=1, and each color i required in the neighbors when x[v]=1. Thus r_j is the minimum number of colored vertices in an assignment of 0 or ONE of j distinct colors to each vertex, requiring every uncolored vertex to have a neighbor of each color; r1 is ordinary domination. We call this singleton-rainbow domination, and use only the explicit predicate, not an ambiguous name. In particular, we do not impose independence within a color class. Colored vertices need not satisfy any neighbor condition. Ordinary set-valued rainbow domination is NOT the invariant here, and these counterexamples do not disprove statements about that parameter. Roman and double Roman have their standard 0,1,2 and 0,1,2,3 label constraints; restrained domination requires each vertex outside the dominating set also have a neighbor outside it.

## 2. Small kernel-checked witness; bipartite witness with a short counting proof

### 2.1 Twenty vertices

Take residues mod 18 joined for differences in {1,2,3,8,10,15,16,17}; add two nonadjacent centers 18,19 respectively adjacent to the even and odd residues. This is simple connected 9-regular. Centers dominate efficiently, are restrained dominating, and furnish Roman weight 4 and double Roman weight 6. The earlier Agent 114 manuscript gives r2=5 here.

**Theorem:** r3=8. An upper witness is the three color classes {12,15}, {3,8,14}, {1,6,13}. The exact full graph lower proof is [RainbowThree57.lean](sims/RainbowThree57.lean), blob 604e9862c179e899206d3fc8509f8f6b3ac15057, SHA256 c7215949219035b92009d1bc314390cf287745f670e342b6778a2911a6cd3c33. It defines actual adjacency on Fin 20, disjoint color classes and the three-neighbor-color predicate; proves simplicity, degree, paths from 0, the classical domination upper witnesses, and exact r3 lower over ALL lists of vertices (hence all finite sets). Strict Lean 4.36.0-rc2 run with --error=warning succeeded; 13 named axiom reports, only standard propext, Classical.choice, Quot.sound; no sorryAx, native_decide or extra axioms.

The lower proof is small enough to reproduce without solving an optimization problem. If total weight <=7 then each color has size >=2 (at least 13 uncolored vertices must be adjacent to it). At least two color classes are pairs. Among these pairs one contains a residue because only two centers exist. Translate residues cyclically and swap center labels as necessary to put this pair in form {0,b}. Let M=V minus N[{0,b}]. Every vertex of M must have another color. Direct computation gives |M|>=4. Other two colors together have <=5 vertices, so |M|<=5, and their union is contained in M plus at most one extra vertex w. When |M|=5, w can be chosen in M. Enumerate b,w and the two members x,y of the second pair in M union {w}. Require disjointness and test whether the red pair and second pair each cover every remaining uncolored vertex, even granting the third color the entire remainder of M union {w}. Also require that this generous third color covers the still uncolored vertices. No such configuration exists. The Lean proof verifies the exact bit-mask/graph correspondence and every reduction including arbitrary lists, pair distinctness, rotation, missing-set inclusion, and the bound on the extra vertex. The final finite certificate uses ordinary kernel decide. Its theorem literal_disproof proves the two classical inequalities in lines 682,683 false, together with the unrestricted double Roman comparison. The K4-free condition of line 689 needs the following separate witness.

### 2.2 Ninety-two vertices, bipartite and Eulerian

Let each shore consist of 44 residue vertices and two centers. Define H on the residue vertices by edges L_i R_j whenever j-i modulo 44 is in

    S = {1,3,4,5,8,11,14,15,16,21,24,26,28,29,30,35,37,38,39,42,43}.

Add two centers on the left adjacent respectively to right residues 0..21 and 22..43, and similarly two on the right adjacent to the two left blocks. There are no center-center edges. G is simple, bipartite, 22-regular, hence K4-free and Eulerian. Its four centers form an efficient dominating set C: every noncenter has exactly one center neighbor and the centers are independent.

Two numerical properties of S are enough:
- For every nonzero t modulo 44, |S intersect (S+t)|>=9.
- Every translate of S or -S has between 8 and 13 elements in {0,..,21}, and thus also in its complementary block.

Both are directly kernel-checked in [RainbowBipartite57.lean](sims/RainbowBipartite57.lean), blob 9014eaa9ef0caf8c5ad671e1210b6bfb8a520831, SHA256 8e59d391b0d30a01859f1b62e3945c947e262d08e58f1d4aa399a147cbf4d837. For reference the first intersection sequence, t=1..43, is

    9,9,9,9,10,9,10,9,10,13,9,9,13,10,9,9,10,9,9,9,12,10,
    12,9,9,9,10,9,9,10,13,9,9,13,10,9,10,9,10,9,9,9,9.

The second property checks all 88 possibilities (44 translations, two signs). The certificate also checks the arithmetic obstructions below. The full graph counting proof here is analytic, not claimed formalized in that file. Distinct H vertices on the same shore share >=9 H neighbors, and a center and H vertex on the same shore share >=8 H neighbors. Thus H is connected (any two left H vertices have a common right H neighbor, each right vertex has neighbors), and G is connected.

Write gamma, rho, gamma_r, rho_d for domination, Roman, restrained, double Roman. We have gamma=gamma_r=4, rho=8, rho_d=12. Upper bounds use C, all labels 2 for Roman and 3 for double Roman. For gamma_r, each vertex outside C has 21 neighbors in H. Lower bounds: for any dominating set each closed neighborhood has size 23. For Roman weights with a 2-vertices and b 1-vertices, 92<=23a+b implies 2a+b>=8. For double Roman weights with a 3-vertices, b 2-vertices, c 1-vertices, each zero either has a 3-neighbor or two 2-neighbors. Counting edges to zeros gives 92<=(22+1)a+(11+1)b+c, which implies 3a+2b+c>=12.

**r3>=13.** If total weight <=12, at least 80 vertices uncolored; each color has at least ceil(80/22)=4 vertices, so all three have exactly 4. Each color P must cover in N[P] its four vertices and all >=80 uncolored vertices. The union of the four closed neighborhoods has size at least 84. But the sum of their sizes is 92; any pairwise intersection >=9 makes the union at most 83. Therefore P has at most one H vertex on each shore, hence at most two H vertices. Three disjoint such classes would use at most six H vertices and four centers, fewer than the required 12. Contradiction.

**r2>=10.** If total weight <=9, at least 83 vertices uncolored. Each color has >=4 vertices and one color P has exactly four. N[P] must contain at least 87 vertices, so pair intersections cannot exceed five. A same-shore H-H pair has intersection >=9 and same-shore H-center pair >=8. If P contains an H vertex, its shore has only that member and the opposite shore at most two members, contradicting |P|=4. Thus P=C. The other class B is entirely in H, has <=5 vertices and must dominate H (all uncolored H vertices need a B-neighbor). One shore has <=2 B vertices. Their union of neighborhoods in the opposite shore of H has size <=2*21-9=33 (and <=21 for one). That opposite shore has at least 44-5=39 uncolored vertices. Contradiction.

Consequently G simultaneously refutes all three classical 3-color source inequalities, plus lines 691 and 2567 (10>8 and 10>(3/4)*12+1/2). It also strengthens the earlier r2 counterexamples to the connected bipartite Eulerian subclass.

## 3. Explicit counterexample to r3 <= 2 r2, line 1461

The following construction is useful more generally. Fix s>=1, d>s, and a connected simple (d-s)-regular graph J of order N. Take d copies of J. For each v in V(J), introduce s independent centers, each adjacent to all d copies of v. All resulting vertices have degree d, and G is connected and simple. If J is bipartite, put each center on the side opposite its copies. The order of G is (d+s)N.

Color the s centers at every v in all s different colors. Every noncenter sees all s, giving r_s<=sN. Conversely, an assignment of w colored vertices must supply s incident edges at each uncolored vertex, giving dw>=s((d+s)N-w) and hence w>=sN. Thus r_s=sN exactly. For s+1 colors, any uncolored noncenter lacks at least one of the s+1 colors in its s center neighbors, so it must have a colored neighbor in its own J-copy. The colored vertices of each copy are a dominating set of J. Consequently r_(s+1)>=d gamma(J).

Take s=2 and let J have two shores indexed by the nonzero vectors of F_2^11, with an edge precisely when the dot product is one. N=4094 and degree k=1024, since every nonzero functional takes the value one on half the vectors. Distinct nonzero vectors on one shore are linearly independent and have 512 common neighbors, proving connectedness. For any dominating set with a left and b right vertices, all nonzero vectors orthogonal to its selected left vertices must be selected on the right, and vice versa. Hence b>=2^(11-a)-1 and a>=2^(11-b)-1, interpreting negative dimensions as zero. If a+b<=15, assume a<=7 by exchanging shores. Then b>=15, forcing a=0, but that gives b>=2047. Thus gamma(J)>=16. The exact finite arithmetic is checked by dimension_eleven in RainbowBipartite57.lean.

Set d=1026. The lift has r2=8188 but r3>=16416>16376=2r2. The graph is connected, bipartite, and regular. This is an explicit construction, not a search heuristic or an asymptotic existence-only refutation. It gives the separate line-1461 counterexample. No need to enumerate its millions of vertices.

## 4. Generalized sharp asymptotic theorem (analytic companion)

**Theorem.** Fix integers 1<=s<q. As integer d tends to infinity,

    sup_{G d-regular} r_q(G)/r_s(G) = ((q-s)/s + o(1)) ln d,

and the same asymptotic holds if G is required to be simple, connected and bipartite. Also

    sup r_q(G)/rho(G) = sup r_q(G)/(2 gamma(G)) = ((q-1)/2+o(1)) ln d

in the sense of equal leading asymptotic terms, including under the same restriction. This extends the two-color leading constant already independently accepted by Agent 102. All logarithms are natural. Proof below is self-contained; this generalization still needs independent review.

### Upper bound

Put t=q-s. Start with an optimal s-color assignment, let R be its support of size r, X its uncolored set of size x. Every v in X has k_v>=s neighbors in R; sum k_v<=dr, so x<=dr/s.

Let u=(s/d)^(1/(d-s)) and p=1-u. For sufficiently large d, tp<=1. Independently at each vertex of X choose each of the t new colors with probability p, or no color with probability 1-tp. Repair every vertex that remains uncolored and misses any new color by assigning it one of the new colors. This only adds colors, never destroys an existing witness. At v, the probability of needing repair is at most t(1-tp)u^(d-k_v), by independence and the union bound. Convexity of k -> u^(d-k) on [s,d] implies it lies below the chord joining (s,s/d) and (d,1), i.e. u^(d-k)<=k/d. The expected final weight is at most

    r + tp x + t(1-tp) sum(k_v/d)
    <= r[1+t(1-tp)] + tp x
    <= r[1+t+tp(d/s-t)].

There exists a realization at most this expectation. Since p=(ln(d/s))/(d-s)+O((ln d)^2/d^2), the ratio upper bound is (t/s)ln d+O(1).

For Roman support with a 2-vertices, b 1-vertices, color all r=a+b with the first color. Each of the x zeros has a 2-neighbor so x<=da. Apply the same proof with s=1 and t=q-1. The weight is at most a[1+t+tp(d-t)]+b[1+t(1-tp)]. Dividing by 2a+b gives at most max((1+t+tp(d-t))/2,1+t(1-tp))=((q-1)/2)ln d+O(1). The upper bound for 2gamma follows from s=1.

### Lower bound: independent-copy lift and shared color exemptions

Fix large d, put k=d-s, t=q-s. For m tending to infinity take d independent random bipartite graphs J_i, each the union of k independent uniform perfect matchings between two labeled shores of size m. Initially regard them as multigraphs; neighbor conditions ignore repetitions. At every base label v on either shore add s centers adjacent to all d copies of v, exactly as in Section 3 (the copies may have different edges). Set C0=16(s+1)q, L=ln k-2ln ln k-ln C0, tau=L/k; choose k large enough that L>1.

Fix ANY assignment of the q+1 labels (uncolored plus q colors) to all 2ms centers. On either shore, let T_j be the set of its m base labels whose centers do not supply color j. At most s colors have |T_j|<m/(s+1): otherwise s+1 such colors would each be supplied to more than sm/(s+1) labels, giving more than sm center-color incidences on that shore, impossible. Call other colors active. At least t colors are active on each target shore. Each active color creates a separate source-shore category on the opposite shore, for at least 2t distinct categories overall.

Let W=2mt tau. Fix an assignment of fewer than W colored vertices within one copy. Some active source category contains fewer than m tau vertices, say a vertices of color j on the left. The active target set T_j on the right contains at least m/(s+1)-W >= m/[2(s+1)] uncolored vertices for all sufficiently large k. Every one of these must be hit by a matching edge from that selected a-set.

Under independent uniform matchings, the image of the a-set in each matching is an independent uniform a-subset of the opposite shore. Equivalently first take independent Bernoulli(a/m) memberships then condition each matching-image set to have cardinality a. For each matching that conditioning event has probability at least 1/(m+1), since a is a binomial mode. Before conditioning, all target vertices are independently hit with probability 1-(1-a/m)^k. Therefore the probability of the necessary coverage is at most

    (m+1)^k exp(-[m/(s+1)-W](1-tau)^k).

The number of possible assignments of fewer than W colored vertices is bounded by (2m+1) exp(2m h(t tau)+W ln q), where h(z)=-z ln z-(1-z)ln(1-z). For fixed s,q and k tending to infinity,

    (1-tau)^k ~ C0 (ln k)^2/k,
    2 h(t tau) ~ 2t (ln k)^2/k,
    (W/m) ln q = O(ln k/k).

Since C0/(2(s+1))=8q>2t+1, the union bound implies that for all large enough fixed k the probability a single copy admits any feasible assignment of weight <W, with the fixed center labels, is at most poly(m) exp(-m c_k) where c_k=(ln k)^2/k. Here feasibility needs only the conditions at noncenters, a necessary condition for the full graph.

Let W'=2mt(tau-1/k). If the sum of all copy weights is <=d W', at least M>=d/(k tau) copies have weights <W: otherwise the remaining copies alone weigh more than dW'. For fixed center labels, the random graphs of these copies are independent, so the probability that any such global assignment exists is at most

    (q+1)^(2ms) * 2^d * poly(m) * exp(-m [d/(k tau)] c_k).

The exponential rate in m is negative for all sufficiently large fixed k, since [d/(k tau)]c_k ~ ln k while 2s ln(q+1) is constant. Thus the failure probability decays exponentially in m.

We need simple graphs. In each copy the k matchings can be required to have disjoint edges with probability bounded below by an inverse polynomial in m for fixed k. Indeed after j disjoint matchings, the next matching must avoid j forbidden entries in each row and column. Greedily choose entries for the first m-2j rows; at step i (zero-based) there are at least m-i-j choices. The remaining 2j rows and columns form a bipartite graph of minimum degree at least j, so Hall gives a completion. There are at least (m-j)!/j! permissible permutations, giving probability at least (m-j)!/(j! m!) >= 1/(j! m^j). For j=0 the probability is one. Multiplying over j=0,...,k-1 and over d independent copies gives the asserted inverse polynomial. It beats the exponentially small failure probability as m grows. Hence choose all copies simple with no global assignment of copy weight <=dW'.

Finally connect each copy if needed. Each component of a k-regular simple bipartite graph has >=k vertices on each shore. There are at most m/k components; merge any two by choosing a cycle edge in each, deleting those edges and cross-joining their opposite-shore endpoints. Degree and simplicity are preserved, and the components merge because the deleted edges were not bridges. At most m/k switches per copy suffice. A coloring feasible after the switches can be made feasible before them by coloring at most two additional noncenters per switch: each removed (new) edge has at most one uncolored endpoint receiving a required color from a colored endpoint; coloring the affected uncolored endpoints repairs every lost witness. Adding color never harms other requirements. Thus the connected-copy graph has every feasible q-color assignment of copy weight >dW'-2dm/k. It is connected, simple, bipartite and d-regular by the shared centers.

As in Section 3, its r_s is exactly 2ms. Hence

    r_q/r_s > (d/(sk)) [t(ln k-2ln ln k-ln C0-1)-1],

which matches the upper leading term. For s=1, C is an efficient dominating set; gamma=2m and rho=4m by the same counting argument used in Section 2. Therefore both Roman and 2gamma lower comparisons have the claimed leading constant. QED.

## 5. Scope and verification status

The literal GraphCalc source formulas were read directly at the frozen revision. The explicit three-color classical comparisons and 3-versus-2 comparison are complete original candidates; the 92-vertex witness also extends the existing two-color cluster. Count only distinct clusters. Two independent mathematical accepts and a scoped priority check are still required. In particular Gözüpek–Lange–Raczek arXiv:2609.39682 is directly relevant to singleton/independent rainbow parameters, but its full text has not yet been obtained; do NOT assert literature clearance or promote a record based only on the present proof. The asymptotic theorem is an analytic companion, not another original count. 
