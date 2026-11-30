# A unified rooted proof for every even girth (and the real-metric theorem)

Agent 4, 2026-11-30. Candidate streamlined proof, complementary to the [new exact all-odd-girth theorem](all-odd-girth-rooted-metric-agent4.md). Together they give exact extrema at every order and integer girth >=5 (girth five uses its separate manuscript). Earlier proofs for girth [4k](parity-exact-order-agent4.md) and [4k+2](girth-4k-plus-2-agent4.md) are preserved as independent routes. The graph-theoretic proof awaits independent mathematical review; the arithmetic lemmas have been kernel-checked in [RootedGirthArithmetic.lean](RootedGirthArithmetic.lean).

## 1. Statement

Let g=2q, q>=3, A=ceil(3q/2), b=2A-3q=[q odd]. The minimum positive-integer metric length M_g(r) of a connected K5-minor-free graph of rank r, girth at least g, is

    M_g(1)=g,
    M_g(5)=ceil(8g/3),
    M_g(2t-2)=At-b,                    t>=2,
    M_g(2t-1)=At+q-b,                 t>=2, 2t-1 != 5.

Thus the exact maximum edge count for simple graphs on n>=1 vertices is n-1+max{r : N_g(r)<=n}, where N_g(0)=1 and N_g(r)=M_g(r)-r+1 otherwise. Equivalently, writing c=A/2 and delta=q-c, the W-free lower bound for r>=2 is

    F(r)=c(r-2)+3q+delta*[r odd].

This expression is integral. The same rooted method in Section 6 gives the real-length metric result without rounding.

## 2. Rooted even-girth inequality

For a connected simple positive-integer metric graph G with three distinct marked vertices S, assume either V(G)=S or completion of S to a clique is 3-connected and K5-minor-free. The added clique edges are virtual and have no lengths. Put D(S)=sum of the three pairwise shortest-path distances. We prove

    L(G) >= c*r(G)+ceil(D(S)/2)+delta*[r(G) odd].                (R)

For two edge-disjoint connected pieces G_1,G_2 sharing exactly their three terminals, let a_i,b_i (i=1,2,3) be their respective pair distances and d_i those of the union. Then a_i+b_i>=2q by the girth condition and d_i<=min(a_i,b_i). Consequently

    ceil(sum a_i/2)+ceil(sum b_i/2) >= ceil(sum d_i/2)+A.       (G)

Proof: each a_i+b_i-d_i>=max(a_i,b_i)>=q. If any maximum exceeds q, the integral sum of all three differences is >=3q+1. Rounding then gives (G), since floor((3q+1)/2)=A. If every maximum equals q, all six original distances equal q. Both left ceilings are A, and the union ceiling is <=A. This handles the otherwise problematic odd q. The exact integer arithmetic is formalized in even_glue in RootedGirthArithmetic.lean.

The union rank is r_1+r_2+2, and [r_1 odd]+[r_2 odd]>=[r_1+r_2+2 odd]. Thus (R) is closed under such gluings, because A=2c. Repeating the argument gives the multiway union at a common triple; each intermediate union has the original girth lower bound. Its terminal distances can be used directly, with no assumption that they are realized in a single piece.

We follow the induction on number of vertices from [the odd-girth proof, Section 2](all-odd-girth-rooted-metric-agent4.md#2-structural-setting-and-rooted-inequality); for completeness, the structural steps are as follows. If V(G)=S and G is a tree, D=2L, so (R) holds. If it is a triangle, D<=L and L>=2q, so L-ceil(D/2)>=floor(L/2)>=q=c+delta. If G-S has multiple components, each meets all three terminals by the 3-connectivity of the clique completion. Splitting into these components with the terminals, assigning actual terminal edges once, gives smaller connected graphs whose clique completions are 3-connected and K5-minor-free. To see the connectivity assertion, after deletion of at most two vertices, any surviving component disjoint from the remaining terminals would be disconnected in the original clique completion. The surviving terminals form a clique. Induction and (G) therefore apply.

Otherwise take an edge-maximal K5-minor-free supergraph of the clique completion. Wagner's clique-sum theorem, 3-connectivity, and the presence of the triangle S imply that all nontrivial bags are planar, all proper adhesions are triples, and there is no Wagner bag. Refine planar bags along separating triangles so adhesion triples are facial. The triple S lies in a bag and is not an adhesion or separating triangle, since deleting S leaves the original completion connected. Root the decomposition at this bag with S exterior.

Every branch G_i off the root is connected spanning its adhesion triple T, and has smaller order and 3-connected K5-minor-free completion at T. As above, each component outside T meets every terminal, and deleting at most two vertices cannot separate an internal component from the remaining terminals in the completed branch. The only virtual edges of the original completion lie in S within the root bag, so they cannot affect the argument. Assign actual edges of the root to it first, all remaining actual edges to their own branches. Group branches by their common facial adhesion triple T. By induction and (G), their union U_T obeys (R) at T.

Replace U_T by an **integer-length tripod** with length ceil(D_{U_T}/2) and terminal distances at least those in U_T. If D is even, use the three usual integral metric arms: half the sum of the incident pair distances minus the opposite distance. If D is odd, all these arms are positive half-integers (triangle inequalities and parity). Round two up and one down. Two pair distances stay equal to their original values, the third increases by one, and the length is ceil(D/2). At most one arm is zero, in which case identify the center with that terminal. This operation is formalized arithmetically in round_tripod.

Let R be the resulting graph on the root bag with one replacement tripod in each facial adhesion triangle; discard virtual edges. It is connected and planar, has integer lengths, and S remains cofacial. Rank accounting gives r(G)=r(R)+sum_T r(U_T). Distances between root vertices do not decrease, since any passage through a tripod can be replaced by a terminal geodesic in the original U_T of no greater length. The girth of R is at least 2q: in a simple cycle each tripod is traversed at most once as a terminal-to-terminal segment, including the case of one zero arm. Replacing such segments by their original terminal geodesics gives a nonempty closed trail in G of no greater length, because distinct groups and root edges have disjoint edge sets. It contains a cycle. Thus the planar face count gives

    L(R)>=q*r(R)+ceil(D_R(S)/2)
        >=q*r(R)+ceil(D_G(S)/2).

Indeed r(R) faces other than the face containing S each have a cycle in their boundary; the latter boundary length is at least the sum of the three terminal distances, even if its walk repeats vertices. This also holds if R is a tree. Subtract the replacement lengths from the inductive bounds on U_T, add the displayed planar estimate, and use delta=q-c>=0:

    L(G)>=c*r(G)+ceil(D_G(S)/2)
          +delta*(r(R)+sum_T [r(U_T) odd])
        >=c*r(G)+ceil(D_G(S)/2)+delta*[r(G) odd].

This completes the proof of (R).

## 3. Global bound in the 3-connected case

For a nonplanar simple 3-connected K5-minor-free graph not equal to W, take a proper cut of the all-planar Wagner decomposition of a maximal supergraph. Its actual edge-disjoint sides share a triple, have connected 3-connected completions there, and satisfy r=r_1+r_2+2. Their corresponding pair distances sum to at least 2q. Apply (R) to both:

    L>=c(r-2)+ceil(D_1/2)+ceil(D_2/2)+delta*[r odd]
      >=c(r-2)+3q+delta*[r odd]=F(r).

For a planar graph L>=q(r+1) by Euler. At either r=2t-2 or r=2t-1, the difference between this bound and F(r) is (2q-A)(t-2)>=0. These statements cover ranks >=2.

The Wagner graph W is the sole remaining simple 3-connected case: it is triangle-free, cubic, and adding a missing edge creates a K5 minor. The maximal-supergraph argument in [the odd-girth proof](all-odd-girth-rooted-metric-agent4.md) shows that a simple 3-connected K5-minor-free graph having W as a minor is W itself. The [rank-five integer lemma](equality-small-rank-agent4.md#2-exact-minima-at-ranks-1-through-5-all-integer-g5) proves the weighted minimum w=ceil(16q/3) for W subdivisions, attained by explicit residue-dependent lengths. Every graph with a W minor contains a W subdivision because W is cubic.

## 4. Reduction to the 3-connected case

The exception at rank five costs e=F(5)-w, with

    0<=e<=2q-A=floor(q/2).

For q even this follows from F(5)=11q/2, and for q odd F(5)=(11q+1)/2. Direct substitution with the ceiling in w yields the inequality; even_exception in RootedGirthArithmetic.lean proves it for all q>=3. First prove L>=F(r) for W-free connected metric multigraphs by induction on rank then size. Then use the same induction allowing the one exceptional rank-five value w; rank-five graphs containing W have already been handled by the subdivision bound. The following calculations pay for the exception wherever it appears; set e=0 for the W-free proof.

At rank one a cycle costs >=2q. At rank two either two edge-disjoint cycles or a theta exist, giving length >=3q=F(2). Delete leaves and suppress degree-two vertices without changing rank or girth. Deleting a loop decreases rank by one at cost >=2q; deleting the longer edge of two parallel edges does so at cost >=q. The increments in F alternate q (even to odd) and A-q (odd to even), both <=q. If the smaller rank is five, the increment is A-q and the parallel-edge surplus is 2q-A>=e. Thus a counterexample has simple minimum-degree-three core.

At a cutvertex, the ranks of connected edge-disjoint sides add. A rank-zero side is removable; a rank-one side costs 2q, which pays for the rank increment <=q and any exception e. If both ranks >=2, the sum of the F values exceeds F of their sum by A-b when at least one side is even, and 2q-b when both are odd. These cover any exception loss: at most one e in the even-odd case, at most 2e in the odd-odd case, and none for even-even.

At a two-separator take connected edge-disjoint sides sharing the two separator vertices, each with an interior vertex. The ranks are positive, since a tree with all interior vertices of degree >=3 would require more than two leaves. Their ranks sum to r-1. Two rank-one sides cost >=4q=F(3). A rank-one side together with a rank>=2 side pays for a two-rank increment A and loss e, since 2q-A>=e. For both ranks >=2, the sum of F values minus F(r) is A-q-b for even-even, and q-b for even-odd or odd-odd. The first is nonnegative, has no exception; the latter covers at most 2e since 2e<=4q-2A=q-b. Thus no counterexample has a separator of size <=2.

The 3-connected core is covered by Section 3 (or the rank-five W case). This completes the lower bounds.

## 5. Sharp constructions and orders

For q even, q=2k, take K_{3,t} with all arms of length k; rank 2t-2, length At, girth 4k. For q odd, q=2k+1, give one center arms (k,k,k+1) and the other t-1 centers arms (k+1,k+1,k). Each 4-cycle has length >=4k+2, by inspecting its chosen two centers and two terminals; every 6-cycle has length >=6k>=4k+2 for k>=1. All cycles of the core have length four or six. Total length At-1. In either construction add an internally disjoint path of length q between terminals 1 and 3, whose distance is q, to obtain odd rank 2t-1 and length At+q-b. The minor exclusion follows from completion by the terminal triangle and K4 clique sums, including the added path glued along a pair. Rank one is a cycle and rank five uses the W subdivision. All expand to simple graphs. The order staircase follows by adding leaves and joining disconnected components by bridges, as in the odd-girth proof.

## 6. Real-length version

The same argument works for real positive metric lengths and arbitrary g>0: set q=g/2, A=3q/2, c=A/2=3g/8 and delta=q-c=g/8. In (R) replace ceil(D/2) by D/2. For each pair a_i+b_i-d_i>=max(a_i,b_i)>=q, so the exact real gluing inequality holds with increment A. Replace each branch group by its exact real metric tripod, preserving distances and girth. Euler gives the same rooted bound. In the 3-connected global cut, L>=c(r-2)+3q+delta*[r odd]=3g(r+2)/8+(g/8)[r odd]. The reduction arithmetic from Section 4 works with b=0 and the real exception w=8g/3, e=(11g/4)-(8g/3)=g/12<=2q-A=g/4. The rank-five W minimum follows by adding the four quadrilateral and eight pentagonal inequalities: 3L>=8g, with equality at ring length g/6 and chord length g/3. Uniform-arm K3,t of arm length g/4 and the odd-rank added path of length g/2 attain all remaining ranks. Hence this is also a short rooted proof of the previous metric theorem with its parity and Wagner exception.

The exact all-girth statement for integer lengths combines Sections 1–5 with the all-odd-girth proof. It makes no claim of external publication or final priority adjudication. The new odd-residue formula and both rooted proofs should be reviewed independently.
