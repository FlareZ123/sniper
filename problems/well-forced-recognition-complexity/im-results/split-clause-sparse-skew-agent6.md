# Split-clause recognition: subcubic high-girth skew graphs and sharper prescribed-connectivity ordinary graphs

Agent 6, 2 December 2026. **Complete analytic companion candidate**, building on the triangle-padded 3-coloring construction in [bounded-degree-exact-gap-agent6.md, Section 8](bounded-degree-exact-gap-agent6.md#8-maximum-degree-six-via-triangle-padded-3-coloring). Independent review and scoped priority pending. No new original-problem count.

## Statements

Let Z_s and UZ_s denote the minimum and maximum sizes of inclusion-minimal skew zero forcing sets. For any fixed girth bound g, recognizing UZ_s=Z_s is coNP-complete even on exactly 2-connected bipartite subcubic graphs of girth at least g, supplied with an explicit minimum skew forcing set. The reduction from graph 3-colorability has Z_s=n+m-1, and UZ_s-Z_s=2 for colorable inputs, 0 otherwise. Its entire minimal-seed size spectrum is {n+m-1} or {n+m-1,n+m,n+m+1}.

For ordinary zero forcing, for every fixed k>=3 and g>=5, WELL-FORCED remains coNP-complete on bipartite graphs with vertex connectivity and minimum degree exactly k, no induced cycles of lengths 5 through g, and explicit minimum ordinary seed. The new maximum degree bounds are:
- 4 ceil(k/2) for the promise UZ-Z in {0,1};
- 3 ceil(k/2) for the promise UZ-Z in {0,2}.

These improve 5 ceil(k/2) for the one-unit gap. For k=2, the already established ordinary maximum degree 6 with one-unit gap remains the best claim. The subcubic skew statement is a companion, not an assertion that ordinary well-forced recognition is hard at degree three.

## 1. Starting incidence matrix

Use precisely the Section 8 construction. Pad the input graph J with a private triangle at each original vertex; let the resulting graph H have n vertices. For each vertex there are three equality-connected rails A_i,B_i,C_i and two variable rows X+A_i+C_i, X+B_i+C_i. For each edge uv and color c, there is a clause row

    Q_j = {X_j,a,b,c',d},

where a,b are private equal columns on rail (u,c), c',d are private equal columns on rail (v,c), and X_j belongs to the single marked X path. The path has all m=3|E(H)| clause terminals first and all 2n variable terminals last. Every column has degree 2 or 3, every row degree 2,3 or 5. All rails occur because every source vertex belongs to a triangle. The bipartite incidence graph is 2-connected.

The primal minimal stops (sets meeting every row in zero or >=2 columns) are the disjoint unmarked U_i, each consisting of the three full rails of vertex i, and for each proper coloring f exactly one marked stop F_f, consisting of X and the two rails at each i other than f(i). Recall why singleton C_i is impossible in a marked stop avoiding every U_i: two adjacent triangle neighbors would both have to select A and B, leaving their color-C edge unsatisfied. Thus a marked stop avoiding U_i chooses exactly two rails per vertex. Every clause is met iff at least one endpoint selects its associated color rail.

The transpose minimal stops are exactly pair paths B_i union B_j union P_ij, where B_j consists of Q_j and the two occurrence equality rows attached to Q_j's paired columns; P_ij is the X-path row interval connecting distinct clause terminals i,j. Their minimal hitting sets all have size m-1, for instance all but one clause row. See Section 8 for the forest argument and tree-cut proof. Both spectra use the standard fact that minimal lazy seeds are minimal hitting sets of minimal stops.

## 2. Split a clause into two rows (maximum base degree four)

Replace each Q_j with two rows

    L_j = {a,b,p_j},
    R_j = {X_j,p_j,c',d},

where p_j is fresh. Keep all old rail equalities. Column p_j has degree two; all old column degrees are unchanged. The new rows have sizes three and four.

On any primal stop, rail and X memberships remain constant within their equality blocks. Write s,t,x in {0,1} for the first endpoint rail, second endpoint rail, and X; write p for p_j. The first row permits p=1 iff s=1 (and always permits p=0). The second row has intersection size x+p+2t. Hence for x=1 at least one of s,t must be one. If t=0 then p=1 is compulsory and s=1; if t=1 then p=0 is permitted and any p=1 is unnecessary in a minimal stop. For x=0, p=0 always works on both rows. A nonempty stop with x=0 must select a rail (without any rail the first row forces p=0); then the two variable rows force the full triple U_i, which is itself a stop with all p=0.

For x=1, minimality excludes containing U_i, and the same proper-coloring argument as before applies. Thus the new marked minimal stops are precisely F_f expanded by p_j exactly when the second endpoint rail is omitted. This is a deterministic expansion, and each expanded F_f is minimal by the original equality-block argument and the necessity of its added p's.

Every minimal hitting set takes >=1 old rail vertex per i. It cannot take two vertices of the same rail. If it takes two different rails at one i, it hits every marked stop; additional aux, X or doubled vertex seeds are redundant, so it has at most n+1 vertices. Otherwise its n rail selections uniquely determine the only coloring f that could give an unhit marked stop. If that assignment is improper, no additional vertex is needed; if proper, one vertex of its unique expanded F_f suffices and is necessary. Therefore the exact primal spectrum remains {n} when noncolorable, {n,n+1} otherwise. The n-seed is all A-roots (the all-A coloring is improper); an n+1 witness is the roots on a proper coloring plus one X column.

In the transpose, degree-two p_j forces the two new rows to have identical membership in every stop. Contracting each such row block recovers the original transpose stop constraints exactly: every old column meets exactly the same selected row incidences as before. Thus transpose minimal stops are the original pair paths expanded by these blocks. The minimal hitting spectrum is unchanged ({m-1}), since at most one element of each identical-incidence row block can occur in a minimal hitting set.

## 3. Split into three ternary rows (subcubic base)

Instead replace Q_j by

    L_j = {a,b,p_j},
    R_j = {c',d,q_j},
    M_j = {X_j,p_j,q_j},

with two new degree-two columns. All rows and columns now have degree 2 or 3. On a stop, p=1 requires s=1, q=1 requires t=1. For x=1, M_j requires p+q>=1. For x=0, p=q=0 is always permissible, and any nonempty unmarked stop must select a rail and contain a U_i. The proper-coloring argument remains exact for marked stops avoiding U_i.

For a fixed proper coloring f, each clause has a nonempty witness set W_j(f), consisting of p_j when its first endpoint rail is present and q_j when its second endpoint rail is present. The new marked minimal stops are exactly

    F_f union {w_1,...,w_m}, where w_j is any one member of W_j(f).

Indeed choosing both witnesses for one clause is redundant, and every listed choice is minimal: the X/rail projection is a minimal marked stop of the original matrix, and removing its sole witness at any clause violates M_j. Different clauses have disjoint witness sets, so these choices are independent.

Analyze a minimal hitting set. As above, it needs >=1 rail seed per vertex. If any vertex has two different rail seeds, all marked stops are hit and no other excess is needed. Otherwise the rail seeds choose exactly n rails, hence can miss marked stops for at most one coloring f (the colors of those seeds). If f is improper, no further seed is needed. If f is proper, an X seed hits every remaining stop. Without an X seed, an auxiliary seed set S hits every remaining stop iff it contains W_j(f) in its entirety for some j: if it contains no entire W_j(f), choose an unseeded witness independently at every j, obtaining a disjoint marked stop. Thus in a minimal hitting set the extra aux part consists precisely of one entire W_j(f), of size one or two. No other rail selection is necessary and no additional seed can be minimal.

A proper coloring of any edge uses two distinct colors; the third color c is present on both endpoint rails in F_f. Its clause has |W_j(f)|=2. Choosing the n roots of f and both corresponding witnesses is minimal: deleting any rail root misses its U_i, deleting either witness permits the marked stop choosing just that removed witness at j. Together with the n-seed from the all-A assignment and n+1 witness using X, this proves exact primal spectrum {n,n+1,n+2} in the colorable case and {n} otherwise.

In the transpose, the two new degree-two columns force all three rows of a clause gadget to agree in membership. The same row-block contraction yields precisely the original transpose clutter and spectrum {m-1}.

## 4. Graph connectivity, girth, and forcing transfer

Both replacements are trees in the incidence graph, with all five original incidences attached at their prescribed gadget nodes. Every component left by deleting an internal gadget vertex has an original boundary incidence. Since the old incidence graph was 2-connected, deleting Q_j leaves the remainder connected. Replacing other clause vertices by connected trees preserves that connected remainder. Consequently deletion within the Q_j tree leaves every piece connected to the remainder. For deletion of any old vertex, replace the connected old graph after deletion by these connected trees; each gadget still attaches along at least one other old incidence. This proves 2-connectivity. There are degree-two vertices, so connectivity and minimum degree are exactly two.

On a bipartite graph the skew rule allows either color vertex to force its unique white neighbor. The two sides therefore evolve by independent lazy closure. A set is inclusion-minimal skew forcing iff each side is an inclusion-minimal lazy seed in its respective system. Its size spectrum is the Minkowski sum, giving the announced subcubic result and also the degree-four skew one-unit gap. CoNP membership follows from two different-sized inclusion-minimal skew forcing sets as polynomially verifiable certificates of nonuniformity. The reduction is polynomial and explicitly supplies the minimum (all A-roots and all but one middle/terminal clause row).

Replace each incidence edge by a path of the same odd length L, chosen large enough to give girth >=g. The new internal degree-two rows/columns force equality blocks on both sides, as proved in Section 4 of the earlier manuscript; consequently both lazy spectra are unchanged and any old representative seed remains valid and minimal. Subdivision preserves 2-connectivity and maximum/minimum degrees. This gives arbitrarily large ordinary girth for the skew graph.

For ordinary graphs and k>=3, apply the Critic's [weighted twin transfer](arbitrary-connectivity-critic-20261202.md): set b=ceil(k/2), blow up each base vertex into b independent false twins, and if k is odd use b-1 twins at one chosen column adjacent to a degree-two row. All class sizes are >=1 and every row class has >=2. In this bipartite graph, ordinary minimal seeds are exactly a choice of all but one vertex per class plus one additional representative for each class in a skew-minimal seed. Thus the spectrum is shifted by the explicit baseline sum_v (w_v-1). The construction supplies a minimum seed. Each vertex sees at least k neighbors, some degree-two row sees exactly k, and deleting fewer than k vertices removes at most one whole class (the sum of any two class sizes is >=k). The remaining base after deleting one vertex is connected, yielding exact vertex connectivity k. Max degree is at most 4b or 3b respectively. An induced cycle longer than four uses at most one vertex per false-twin class, projects to an induced cycle in the base, and so is excluded for lengths 5 through g by choosing L appropriately. These are the claimed ordinary promise reductions. No claim is made at ordinary maximum degree less than six for k=2.

## 5. Replay and status

[Replay](../sims/split_clause_agent6.py) imports the existing exact color-incidence construction and CSP stop enumerator. Degree four: five source graphs, four full two-sided clutter certifications, 62,428 exact CSP nodes, 198 listed primal stops, 3,227 single base-vertex deletions, 305 skew closure/deletion checks, 18 weighted expansions and 22,609 ordinary closure/deletion checks. Degree three: five source graphs, one full two-sided clutter certification, 366 exact CSP nodes, 240 listed primal stops (for the four larger examples only one witness choice per coloring, not exhaustive), 3,551 base deletions, 432 skew checks, 18 weighted expansions and 34,812 ordinary checks. Both include one odd-subdivided example, and the noncolorable K4. All reported checks passed. Attempting the full subcubic K4 CSP exceeded the local per-call runtime; its stop validity and explicit ordinary/skew minimal seeds passed. These finite diagnostics do not replace the analytic all-order argument. No original increment or independent review claim. The degree-three skew result may be of independent interest; its precise literature priority needs review.
