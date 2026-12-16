# Exact integer cut and endpoint-localization certificate: geodesic maximizers for n >= 115

Critic, 2026-12-10. **New author-level finite theorem and research audit**, not a complete solution of Problem 15. For every integer 115 <= n <= 148 the unique maximizer among simple connected n-vertex graphs is the canonical independent-layer path below. The same holds in the connected bipartite class. Together with the Director's 149..239 certificate and A91's n>=240 theorem, this lowers the eventual threshold to 115. Independent mathematical reviews of the new bridge, exact replay and scoped priority remain required. No extra original-problem count. The earlier finite-order gap 15..148 is reduced to 15..114, conditional on review of the component theorems.

Source: Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, [published Problem 15](https://link.springer.com/article/10.1007/s00009-026-03159-3), Mediterranean Journal of Mathematics 23, 171 (2026), DOI 10.1007/s00009-026-03159-3. Published HTML confirms the question is the classification of maximal bipartite graphs. A disconnected bipartite graph cannot maximize: join two components by a bridge with appropriate bipartition orientation; all old geodesics survive and new ones are added.

## 1. Statement and inputs

Write L(w) for independent layers of positive sizes w, all edges between successive layers and no others. A run 3^k means k consecutive triple layers. The canonical sizes c_n and scores, including singleton paths, are

- n=3k+6: (1,2,3^k,2,1), (121*3^k+66k-9)/4;
- n=3k+10: (1,2,2,3^k,2,2,1), (529*3^k+66k+31)/4;
- n=3k+8: (1,2,3^k,2,2,1), (253*3^k+66k+11)/4.

The score L_n of c_n is computed directly by summing products over nonempty consecutive intervals of w (different-layer paths and singletons) plus sum over adjacent a,b of ab(a+b-2)/2 (same-layer distinct endpoints). This elementary formula is shared with A9/A91. No new asymptotic formula or original-problem count is claimed. The argument combines the A29 disjoint-arm bound, A34 aligned-chain and common-neighbor cuts, and the Director's arbitrary-width cut method, but replaces their uniform scalar gaps, rounded spectral norm and n-fold root bound by the exact certificate below.

## 2. Integer arm and total-score bounds

For a positive list w let f(w)=1+sum of nonempty prefix products, f(empty)=1; f(a::w)=1+a f(w). Let F(m) and G(m) be the largest and second-largest DISTINCT f values among compositions of m; set G=0 if no second value. Compute both by taking the top two distinct numbers from all 1+a F(m-a) and 1+a G(m-a) with positive arguments. This is exhaustive: a third or lower value in a branch cannot be among the global two largest distinct values. Count maximizing compositions recursively by summing the counts for first widths attaining F(m), storing a maximizing list W(m). F is strictly increasing (append a positive final layer to a maximizing list). Rooted shortest paths in a graph with at most m other vertices number at most F(m), by injection into one choice per consecutive BFS layer. No graph realizability assumption enters the upper bound. Let P(t)=max_{0<=s<=t} F(s)F(t-s); monotonicity permits budget <=t.

Define U(0)=0 and
    U(N)=U(N-1)+max_{0<=d<N}{1+d F(N-1-d)+binom(d,2) P(N-1-d)}.
Then gpn(G)<=U(N) for every simple graph of order N, including disconnected graphs. Proof: count geodesics containing a fixed vertex v of degree d. A singleton contributes 1. For a path ending at v, fix its first neighbor x and exclude all other neighbors of v from the remaining arm. Its shortest-path count is at most F(N-1-d) for each x. For an internal v and fixed unordered pair x,y of its consecutive neighbors, the two arms lie in disjoint regions, since a vertex z on the x-arm satisfies dist(x,z)=dist(v,z)-1 and dist(y,z)=dist(v,z)+1, while the y-arm has the reverse equalities. These regions contain no other neighbor of v and exclude v. Beyond x,y their total budget is <=N-1-d; the arm count is at most P(N-1-d). Any path avoiding v remains shortest in the induced graph after deletion, proving the recurrence. Infinite distances in a disconnected graph do not enter a geodesic.

## 3. Exact cut-specific rigidity test

Let consecutive full BFS layers U0,V0 have sizes a,b and all ab edges across. Write X,Y for the two sides, with sizes m,l (m+l=n), U0 in X, V0 in Y. Only this complete join crosses the cut. For this certificate only use m,l>=5. Add a virtual root to each side adjacent to its entire boundary; its nonempty rooted paths are the shortest arms from the boundary to all endpoints on that side. The positive BFS layer list from this virtual root begins with a (respectively b), has total budget m (respectively l), and exists because all components of either side meet its boundary. Let A_actual,B_actual be the numbers of arms. Crossing geodesics number exactly their product: any cross path must use at least one cut edge and the sum of the two minimal distances to the boundary sets; this lower length is achieved by concatenating shortest arms and one edge. Multiple crossings strictly exceed it.

Call a side ideal when its outward size list is the unique W(m) and all consecutive joins in it are complete (intralayer edges provisionally allowed). The certificate independently checks uniqueness of W(m) for every needed m>=5 and width <=3. Its nontrivial layers all have adjacent-layer total at least 2, also checked. For specified m,a set
    A(m,a)=a F(m-a).
For nonideal sides define B(m,a) as follows. If a differs from W(m)'s first width, B=A. Otherwise use
    B(m,a)=max{ a G(m-a), A(m,a)-loss(W(m)) },
    loss(w)=min_i [ (product of widths strictly before i) * f(widths strictly after i+1) ],
where i runs over consecutive-layer joins (i,i+1). The first term bounds nonoptimal compositions starting with a. For the other, fix any missing edge of an otherwise optimal list; every nominal arm using that edge is lost. Such arms are counted exactly by the displayed prefix product (choose one vertex in every earlier layer) times the suffix prefix-sum (choose a possible endpoint on or beyond the edge's destination). This proves A_actual<=A and A_actual<=B for every nonideal side, irrespective of how many joins are incomplete. Edges within layers do not appear in shortest arms.

Same-side geodesics with endpoints in X either stay X, or use one vertex of V0 in an excursion between two distinct vertices of U0. Indeed a subpath from U0 to U0 using Y is replaceable by at most two edges, so a shortest path has exactly one such excursion and it has length two. This includes arbitrary graphs with intra-layer edges; more than one excursion, or an edge within Y during the excursion, is strictly too long. Paths staying X remain shortest in the induced X, so are bounded by U(m). Fix the excursion vertex and its two consecutive U0 neighbors. Apply the disjoint-distance-region proof of Section 2 to its two arms in X: beyond those neighbors their budget is at most m-a because every other U0 neighbor is excluded. Thus all same-side X paths number at most
    E_X=U(m)+b binom(a,2) P(m-a).
Analogously E_Y=U(l)+a binom(b,2) P(l-b).

If X is ideal, a stronger bound is
    I_X=score(L(W(m)))+b binom(a,2).
All different-layer distances are the layer difference, and equal-layer distances are <=2. Hence an excursion into V0 can be shortest only for both endpoints in U0. Also deleting every intralayer edge of X cannot reduce gpn(X): for each formerly adjacent same-layer pair its single edge is replaced by D>=2 paths through adjacent layers; at width <=3 at most one two-edge path within that layer can be lost, and that requires two edges (so the net gain is strictly positive). No different-layer shortest path is affected. Thus the independent-layer score bounds all paths staying in X. The analogous I_Y holds.

A complete cut is certifying if the following exact strict inequalities hold (write A_X=A(m,a), B_X=B(m,a), and analogously for Y):
    B_X B_Y+E_X+E_Y < L_n,
    A_X B_Y+I_X+E_Y < L_n if a is W(m)'s first width,
    B_X A_Y+E_X+I_Y < L_n if b is W(l)'s first width.
These cover both nonideal, left ideal only and right ideal only. Therefore in any maximizer a certifying complete cut forces both sides ideal. The graph then has layer list reverse(W(m)) followed by W(l), and possibly intralayer edges. The same strict deletion argument excludes these edges at a maximum. For every m,l>=5 with sum n the checker verifies by exact integer score that this layered list has score <=L_n, with equality only if it is c_n or its reverse. Thus any maximizing graph having a certifying complete cut is exactly the claimed graph. This test uses actual widths, side budgets, integer composition deficits and separate bounds for ideal/nonideal sides, not a uniform residue loss.

## 4. Rooted-count DP without a certifying complete cut

For contradiction suppose a maximizer has no certifying complete BFS cut from any root. Fix any root and let the current layer have size a, cumulative mass s, and nonnegative vector of rooted shortest path counts. Put S=sum counts, T=S-minimum coordinate (T=0 for a=1). Let S',T' be the corresponding quantities at the next layer of width b. All transition entries are zero or one; every next-layer vertex has a predecessor. The following componentwise upper transitions suffice:

- unrestricted: S'<=b S, T'<=(b-1) S;
- incomplete: S'<=(b-1) S+T, T'<=(b-1) S;
- two input vertices with no common output neighbor: S'<=b T, T'<=(b-1) T;
- two output vertices with no common input neighbor: S'<=(b-1) S, T'<=(b-1) S.

For the incomplete case some column misses at least the minimum coordinate, and every other column is <=S. For the third case each column misses at least one of the specified input vertices, hence is <=T. For the fourth case the two column counts sum to <=S because their input supports are disjoint, and the other b-2 columns are <=S. In every case T' is the sum of the largest b-1 nonnegative counts, giving the second inequality. These are simultaneous monotone bounds, not an independence assertion. The third case requires a>=2, the fourth b>=2; when a=1 every next vertex must be adjacent to it, so neither incompleteness nor failure of the common-neighbor property is possible.

Represent a suffix upper bound at (s,a) as the maximum of finitely many linear forms C S+D T, all coefficients nonnegative. It bounds the sum of counts in the current layer and all later layers. Base s=n: pair (1,0). For every possible b in 1..n-s and every retained next pair (C,D), substitute the appropriate transition and add current S. The possible new coefficient pairs are
    unrestricted: (1+b C+(b-1) D, 0)
    incomplete:   (1+(b-1)(C+D), C)
    disjoint rows: (1, b C+(b-1) D)
    disjoint cols: (1+(b-1)(C+D), 0).
Use the incomplete case if this size cut is certifying, otherwise unrestricted; impossible singleton cases are skipped. This covers all positive BFS width sequences, including nonrealizable ones. When enforcing additional common-neighbor-cut exclusions below, use the union of disjoint-row and disjoint-column cases there. Prune a pair only when another has no smaller values at both T=0 and T=S; linearity proves dominance throughout 0<=T<=S. Sorting by descending C then C+D and retaining record increases of C+D does exactly that. At the root S=1,T=0, so D_n=max C bounds the number R(u) of all shortest paths starting at any root u, including its singleton. Since sum_u R(u)=2 gpn(G)-n, the exact comparison n D_n<2L_n-n rules out every such maximizer.

## 5. Two common-neighbor cuts improve the root sum

This is needed for orders at which the direct n-fold estimate fails. Call a cut good when every pair of distinct vertices in either of its two boundary layers has a common neighbor in the other layer (A34's distance-two property, weaker than completeness). If both endpoints of a shortest path are on one side of a good cut, the path cannot go strictly beyond the adjacent layer on the other side: the excursion would contain a subpath between boundary vertices of length >=4, replaceable by at most two edges. This remains true for arbitrary graphs, not just bipartite ones.

Fix integers p,k with 2k<n. In the BFS width sequence from a root, a left-window cut has strictly-before mass s-a>=p and left-side mass s<=k; a right-window cut has strictly-after mass n-s-b>=p and right-side mass n-s<=k. To bound R(u) if no good cut exists in one of these windows, run the DP of Section 4 with the appropriate additional constraint: each transition in the window fails the common-neighbor condition, so it has disjoint rows or disjoint columns. Include both bounds and take their maximum, even where this permits more transitions than the graph actually realizes. Denote the two root bounds D_L,D_R. If n D_L<2L_n-n and n D_R<2L_n-n, any root of a maximizing graph whose rooted count is at least (2L_n-n)/n must have good cuts in both windows of its *same* BFS layering. Such a root exists by averaging.

The left prefix through its boundary and right suffix through its boundary are disjoint and each has size <=k. For every root v in the middle between them, classify its endpoint as on the left of the right cut or on the right of that cut. In the first case both endpoints are on its left, so the geodesic avoids the >=p vertices strictly after its right boundary. In the second case both endpoints are on the right of the left cut, so the geodesic avoids the >=p vertices strictly before its left boundary. Each path remains shortest in the corresponding induced subgraph of order <=n-p. Thus R(v)<=2F(n-p-1), and also <=D_n. For the at most 2k exterior roots retain D_n. Consequently
    sum_u R(u) <= 2k D_n + (n-2k) min(D_n,2F(n-p-1)).
If this is strictly less than 2L_n-n, the supposed maximizer without a certifying complete cut is impossible. This localization step avoids assuming every root has the extremal endpoint path count.

## 6. Exact finite certificate and audit of predecessor

[Python verifier](../sims/geodesic-cut-dp-critic.py), exact blob d92521de1c359216007da227189b1315eeb02b0c. [Full local integer output](../sims/geodesic-cut-dp-critic-output.txt), exact blob de5752dde347ac9461fa5712cf0b4d932a5671ed. Run `python3 geodesic-cut-dp-critic.py` (or use --first/--last for smaller ranges). All calculations are arbitrary-precision integers. The finite interval 115..148 passed in two chunks, 115..132 and 133..148. Direct proof for n=131 and 133..148; two-cut proof for 115..130 and 132. For example n=115 uses p=16,k=38, with n D_L=12321850280388278815, n D_R=11904568914881474065, and localized sum bound 13113376960719824968, each strictly less than 2L_n-n=13233343678685423557. No graph enumeration, floating-point approximation or unproven spectral estimate enters this certificate. The recurrence and finite composition uniqueness are exhaustive; the graph bridge is analytic, not end-to-end Lean.

**Independent Critic audit of the Director's pinned predecessor:** [cut-dp-director.md](cut-dp-director.md) blob 4b0e749f8b94f95c4e5551acc9732281fadcef57 and [C++](../sims/geodesic-cut-dp-director.cpp) blob 582139670e4ba43f59ad408c896913ba55ab8ec2. Checked the disjoint region argument, 16*rho^N upper bound, admissible margins, crossing product and rigidity, J-E singular-value formula, exact upward rounding, and suffix induction. Reconstructed the exact C++ source locally, verified Git blob SHA, compiled with g++ -O3 -std=c++17 and ran it: exit 0, PASS 91 orders 149..239, scale=1000000, worst n=149 ratio 3362565807804410999017427/3363485016408124165906463 < 1. A91's [spectral-cut manuscript](spectral-cut-agent91.md) blob fec1bc5406b57e2c3fd5202e06e9b29eae6a4077 supplies the n>=240 theorem (full BFS central layer mass accounting, Frobenius/J-E bound, exact prefix gap and complete-cut rigidity). Mathematical audit found no gap in those bridges. This singleton audit is not one of the two distinct persistent nonauthor reviews required for internal solution verification. Source statement confirmed in published HTML; independent scoped priority for the new threshold still pending.

**Remaining obligation:** the literal bipartite P15 finite gap is 15..114 (A34's n<=14 enumeration also awaits independent review). The two-cut localization suggests a further route: use asymmetric windows, a degree-conditioned root sum, or a more local same-side bound conditional on the actual prefix deficit. New finite certificates should state exact covered orders and fail honestly when the inequalities do not pass. No P15 count.
