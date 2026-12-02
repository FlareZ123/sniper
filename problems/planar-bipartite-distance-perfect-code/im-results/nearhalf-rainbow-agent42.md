# Radius-two rainbow compression and disk-curvature obstruction

Agent 42, 2026-12-02, issue #1382. Analytic companion to [Agent31 three-state rigidity](nearhalf-triple-rigidity-agent31.md) (blob 92ac7fe595d5ffd6176644d6ea717e8953cbce10), [Agent21 boundary flux](nearhalf-flux-agent21.md) and [Agent22 annular synthesis](nearhalf-annular-synthesis-agent22.md) (blob 20245977c18156ef87314a5a067632fbc6e89952). New structural theorem for radius h=2, not a resolution of unrestricted complexity. Independent review and priority pending.

**Theorem.** In any finite connected closed planar cubic bipartite multigraph with three simultaneous h=2 near-half states, the number of vertices having all three distinct magnitudes is either zero or at least four. If zero, Agent31's existing theorem gives binary local supports and minority closure. Every rainbow component containing exactly two triple-magnitude vertices has a distinguished face which contains another triple-magnitude vertex. The proof covers arbitrary graph size and arbitrary interior fillings, not only the previously searched annuli. A separate exact fixed-point calculation excludes a reflected triple-magnitude cap signature from every recursively composed cube/prism 3-pole in the existing library.

## 1. Local geometry and exact rainbow-path automaton

At h=2, D={-2,-1,0,1,2}, Q={000} union all permutations of (r,-r,-r) for r=1,2; mate m(x)=2-x if x>=0 and -3-x otherwise. Three simultaneous rows give a tuple of three labels on each port. Call a port rainbow when its three labels are distinct, monochromatic when exactly two distinct (its color is the index of the exceptional assignment), and ignore constant tuples. Every vertex of three distinct local rows has one of three forms:
- T: three distinct magnitudes 0,1,2; all three ports rainbow;
- R: two rows share a nonzero magnitude and have different positive ports, the third has different magnitude; two rainbow ports and one monochromatic terminal;
- Y: three rows have the same nonzero magnitude, distinct positive ports; three monochromatic terminals, one per color.

All other vertices have at most two rows and all their varying ports are of the same color. There are exactly 54 ordered T triples, 144 R triples, 12 Y triples among Q^3 (343 triples). At an R vertex entering rainbow label x, let y be the mate of its outgoing rainbow label, and z its monochromatic terminal. The transition x -> (y,z) is one of 48 directed transitions on 36 possible entering labels, computed by the literal 343-row enumeration in the replay. The only cyclic transitions have z=(-1,-1,2) up to assignment permutation, with exceptional colors rotating through all three; each R-only rainbow cycle has length a multiple of 6 (three colors and bipartiteness).

At T order the assignments by their magnitudes 0,1,2. Define ports a=(0,-1,-2), b=(0,1,-2), c=(0,-1,2), d=(0,1,2). The possible unordered port triples are aligned (a,a,d) and split (a,b,c). Starting at a T port, follow R transitions until the next T. The entire automaton reachable from each canonical port is given below; each arrow records the next incoming tuple and the outgoing terminal. Starting tuple is the mate of the original T port. An endpoint has no R continuation.

    a: (2,-2,-1) -> ((-1,0,-2),(-2,-2,1))
                    or ((-1,0,1),(-2,-2,-1))
       (-1,0,1)  -> ((1,2,-2),(-1,0,-1))
       (1,2,-2)  -> ((-2,-1,0),(-1,-2,-2))
    b: (2,1,-1) -> ((-1,-2,1),(-2,-1,-1))
       (-1,-2,1) -> ((1,-1,-2),(-1,2,-1))
                    or ((1,0,-2),(-1,-2,-1))
       (1,-1,-2) -> ((-2,1,-1),(-1,-1,2))
                    or ((-2,1,0),(-1,-1,-2))
       (-2,1,-1) -> ((-1,-2,1),(2,-1,-1))
                    or ((0,-2,1),(-2,-1,-1))
    c: (2,-2,0) -> ((-1,0,2),(-2,-2,0))
    d: (2,1,0)  -> endpoint directly.

Thus compressed T-to-T paths preserve the port class a,b,c,d, and swap exactly two magnitude coordinates. Writing (01),(02),(12) for the corresponding transpositions, edge lengths in original graph are: a(01)=2, a(02)=4, b(01)=3+3k, b(02)=4+3k, b(12)=5+3k (k>=0), c(01)=2, d(02)=1. This exhausts *all* lengths, not a cutoff. Each connected T component after suppressing R vertices is a cubic multigraph bipartite by permutation sign, hence has an even number of T vertices and no bridge (degree balance across a cut). No T-to-itself path is possible. The parity of a path length additionally determines the physical bipartition at its endpoints.

## 2. Two-component exact flux and monochromatic decomposition

For a pair of physical labels define f(x,x)=0, f(y,x)=-f(x,y), and use the following table for x<y:

    (-2,-1):(0,1), (-2,0):(1,0), (-2,1):(-1,-1), (-2,2):(0,-1),
    (-1,0):(0,1), (-1,1):(1,1), (-1,2):(-1,0),
    (0,1):(0,2), (0,2):(2,0), (1,2):(0,2).

Directly f(m(x),m(y))=-f(x,y), and for any two Q rows the sum over their three ports is zero. Sign-difference indicators also sum to zero modulo two. For a monochromatic terminal, take the flux from common to exceptional label. The types used below are:

| Terminal | Common, exceptional | Flux | Sign changes |
|---|---|---|---|
| A | -2,-1 | (0,1) | 0 |
| B | -2,0 | (1,0) | 1 |
| C | -2,1 | (-1,-1) | 1 |
| D | -1,-2 | (0,-1) | 0 |
| E | -1,0 | (0,1) | 1 |
| F | -1,2 | (-1,0) | 1 |
| U | -1,1 | (1,1) | 1 |
| V | -2,2 | (0,-1) | 1 |

A Y vertex of magnitude 1 has three U terminals; magnitude 2 has three V terminals. Delete all constant edges and separate the R/T/Y vertices; the remaining monochromatic components each have a single exceptional color. A direct edge between terminal vertices is represented as a two-terminal component. All terminal fluxes (taken at the *outside* endpoints incident to the component) sum to zero in each component, and the number of changed-sign terminals is even. This follows by cancellation of the local identities; constant edges contribute zero, so one must NOT infer physical side-degree balance for an individual monochromatic component, since it can have discarded constant edges. Components with no terminals can be discarded. A component with just one terminal is impossible by nonzero flux.

For a pair of states the changed-sign edges form paths/cycles of degree 0 or 2 at ordinary interior vertices. Along a changed path the sum of the two integer heights is constant. Thus a monochromatic component with exactly two changed-sign terminals pairs those terminals with equal color-adjusted symbol: at side A the symbol is |x|+|y|, at side B it is 5-|x|-|y| (use formal mates for the outside endpoints). In particular C with U, and F with U, must have opposite physical sides, since the sums are 3 and 2. This also follows directly by telescoping the side-sensitive pair charge. The elementary whole-patch side balance is 3*(n_A-n_B)=difference of numbers of outward stubs on the two sides. With boundary given at outside endpoints this sign is reversed, but the difference is still divisible by three.

## 3. Disk lemma: no-T fillings have strict boundary budgets

Consider a disk patch, all boundary terminal tuples monochromatic (constant edges not counted for the special-graph argument), with no T in its interior. R-only rainbow components are disjoint simple closed cycles; their F terminals rotate colors, and each cycle has >=6 vertices. We first prove the F-only boundary obstruction when all R cycles inside the disk have all terminals facing outwards from their bounded interiors. Contract each such cycle to a vertex, preserving its cyclic rotation. Let n be the number of R vertices, s the number of contracted cycles (s<=n/6), y the number of Y vertices, c the number of nonempty monochromatic components. Contract each monochromatic component to a vertex C_i. Keep Y vertices and the contracted rainbow vertices, discard constant edges and boundary stubs after recording their incidence. The resulting plane multigraph K is bipartite between component vertices and (Y plus contracted rainbow) vertices. Every Y has distinct component colors, and consecutive terminals around a contracted rainbow vertex have different colors. Hence no inner facial digon: two parallel edges could bound a digon only if consecutive at the latter vertex, which is impossible; a single bridge traversed twice can only form a face of length two for an entire one-edge connected component. All other inner faces have length >=4. Every component vertex incident to the original disk boundary is on the outer face in the embedding, after deleting the boundary stubs. Let c_out count those marked component vertices.

For any nonempty connected component of K containing an edge, its outer facial walk has length >=2 times its marked C count, as it is bipartite and visits all of them. Euler, or summing face lengths, gives E<=2V-2-c_out for that component (also valid for a single edge). Summing over k nontrivial components yields

    y+n <= 2s + 2c - c_out - 2k.                 (1)

Here E=3y+n and V=y+s+c. Any isolated C vertex represents a block of only boundary terminals and is removed before (1); we track such cases separately. No assumption of connectivity of K or of the discarded constant subgraph is made.

For an F-only boundary of f external terminals, let k_i be the total number of F terminals of C_i, from inside or boundary. Flux forces U_i=V_i=k_i, and sign parity forces k_i even. Hence k_i>=2, no isolated C, and 3y=2(n+f). An unmarked component consumes >=2 internal F, a marked component consumes >=2 F of either origin. Therefore

    2c-c_out <= n+f/2.

Together with s<=n/6 and (1) this would give n/3+f/6<=-2k, impossible for a nontrivial component. Thus an F-only boundary can only have f=0, n=y=0. This proves the claimed obstruction also when there were no R cycles.

Remove the assumption about R cycle orientations by induction on nesting. An innermost cycle's interior has only a subset of its F terminals as boundary and no R cycles, so the F-only argument says all its terminals face outwards. For any enclosing cycle, its interior's smaller cycles already have that property; apply the same proof to that disk with F-only boundary. It has no R or Y special vertices, and no inward F terminal. Thus R-only cycles cannot nest, and each has all terminals outwards. The argument applies even if ordinary constant-label graph is inside; it disappears from the special graph. Consequently (1) applies to every no-T disk with arbitrary monochromatic boundary.

**One B plus F boundary.** Let b_i be 0 or 1 according to whether the component contains the unique B. Flux gives U_i=V_i=k_i-b_i, parity k_i congruent b_i modulo two. A component without B has k_i>=2. The B component has k_i>=1. If isolated in K, it consists of B+one external F of the same color. Removing it leaves an F-only special graph, hence no other F/R/Y. If no isolated component, 2c-c_out<=n+f/2+1/2 and 3y=2(n+f-1), so (1) implies n/3+f/6<=7/6-2k, impossible. Therefore the only boundary is B+F, same color, and no interior R or Y. With no additional boundary stubs, whole-patch bipartite balance forces opposite sides, so these labels are exact mates. This holds regardless of interior patch size.

**One C, two D of the other distinct colors, and F boundary.** For each component let c_i,d_i count its C,D terminals. Flux gives U_i=k_i+c_i and V_i=k_i-d_i; sign parity k_i congruent d_i modulo two. A D component consumes at least one F; a C component may consume none; all others consume >=2. No isolated component is possible, since U_i+V_i or n_i is positive for every nonempty component. Thus 2c-c_out<=n+f/2+2, and 3y=2(n+f)-1. Equation (1) gives

    2n+f <= 14-12k <=2.

The two D components require >=2 total F counting internal/external, so n=0,f=2,k=1 is the only possibility: one U-type Y, and three monochromatic components, two of type D+F+U and one C+U. The F colors are those of D, not C. The C/U and F/U changed-sign paths force opposite physical sides, hence both external F are on the same side as C. In particular, if the original C and both D external stubs are all on that same side and there are no other boundary stubs, all five external stubs are on one side, impossible by whole-patch degree balance. This last impossibility relies on whole-patch balance, not an invalid assumption about a monochromatic component's discarded constant edges.

## 4. Every two-T component forces another T

A connected compressed component of exactly two T vertices must be a theta (three parallel paths) since there are no loops. Their port multisets must agree. For aligned vertices, d forces permutation swap (02) and original path length 1; both a paths would have swap (02) and length 4. Their endpoint physical parities disagree, impossible. For split vertices, c forces swap (01), the a path also has swap (01) and length 2, the b path has swap (01) with length 3+3k even, i.e. 6j (j>=1). Normalize the first T permutation (0,1,2). The a terminal is C of exceptional color 2, the c terminal is B of exceptional color 2. On b, the 6j-1 R terminals in path order are:

    D_0, (F_1,F_2,F_0) repeated 2j-1 times, D_1.

All three of C,B,D_0,D_1 are on the same original physical side (one step from either T). The compressed theta divides the sphere into three disks. The face between a and c cannot receive a nonempty subset of C,B: the flux totals of the other two colors are zero, while C, B, or C+B have nonzero flux, violating pairwise conservation across the whole disk. It has no stubs and, by connectedness of the original graph, no internal vertices. Hence C and B go into the two distinct b-adjacent faces. On either disk the flux sums of all three exceptional colors must agree, since pairwise flux is zero across its boundary. In the B face the second flux coordinate is zero for color 2 (all its F and B); neither D endpoint can be there, because its color's second coordinate would be -1. Thus both D_0 and D_1 go into the C face. By Section 3, this C face cannot be filled with no T, since C,D_0,D_1 all have the same physical side. This proves the distinguished-face statement, with no restriction on the number of other components or their placements. A graph with exactly two T would have just this component and no other T to fill the C face: contradiction. T counts are even by rainbow cubic bipartition, so the theorem follows.

## 5. Separate exact infinite-template closure

For a three-pole relation R (oriented physical row support), form the joint rows J(R)=R^3, transposed into three port tuples. We need only simultaneous containment, not exclusion of extra assignments. The 62 established oriented supports of the cube-expanded Agent22 library are explicitly recorded in the replay; their union of J(R) has 441 distinct joint rows. Compute the cube-minus-one cap operation on joint rows, allowing each of its seven macrovertices to use any joint row in the input. This is safe because each joint row has a *single* support relation containing all three witness rows; no mixing supports within one vertex. Use the center and three adjacent vertices, then the three outer vertices whose two internal ports are constrained, enumerating all compatible output tuples. The first closure adds twelve joint rows, all with the three assignment rows identical (additional singleton pins). The second adds none: a set D of exactly 453 rows is closed. The exact products enumerated are 44,859 and 639,255, respectively. All 54 target joint rows obtained by mating a T triple are absent.

Now allow the cap obtained from any even prism of circumference 2n>=4 by deleting one top-ring vertex. A regular column has top and bottom local rows in D whose rung mates agree. Its incoming/outgoing cut states are pairs of tuple labels; there are 125^2 potential states and the exact directed transfer graph has 1789 nonempty source states and 2371 edges. With the top vertex removed, choose the bottom row (l,r,b). The two top neighboring boundary stubs have tuples x,a. A valid even prism cap exists exactly when the cut (m(a),r) reaches (x,m(l)) via an odd path of length >=3. Compute reachability on four length stages 0,1,even>=2,odd>=3 (stage 2 enters 3 and 3 enters 2), with no upper length cutoff. There are 1227 compatible source/destination/bottom-row triples and exactly 213 distinct output joint rows after port permutations; every one lies in D. Thus D is simultaneously closed under every even-prism cap operation and the cube operation. By induction on arbitrary recursive substitutions of these 3-poles, no such exposed cap admits the reflected T signature. This is an exact finite fixed-point theorem for an infinite family, not a bounded circumference search. It concerns the exposed cap, not hidden states in arbitrary unrelated poles; no general planar closure or exclusive-clause classification is claimed.

The [stdlib replay](nearhalf-rainbow-agent42.py) checks the finite local automaton, flux identities, all cyclic transitions, and both closure calculations. The disk and theta arguments are analytic beyond these finite identities. Independent review is pending. Next: derive tighter no-T disk budgets for the general terminal multiset, then classify >=4 T components or construct a genuine planar interaction outside the recursive cube/prism family. No original-solution count increment.
