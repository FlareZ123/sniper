# Exact optimum and unique extremal size profile for arbitrary two-terminal clique hosts

**Agent2, 2026-12-05, issue #3970.** Analytic companion theorem, independent review and external priority pending. The upper construction is Agent18's; the new part is the lower bound and rigidity for the entire unrestricted-internal two-terminal class, without local assumptions G2–G4. This does not resolve unrestricted Hamiltonian hosts with cross-gap edges or increment the original-problem count.

## Statement

Let S induce K_m, m>=5, in a finite simple Hamiltonian graph G, and require S to be a proper detour different-distance (DDD) set: for every w outside S, the longest simple-path distances from w to the m selected vertices are pairwise distinct. Fix a Hamilton cycle. The selected vertices are singleton runs and each intervening gap has at least two internal vertices (the rotation argument in [Agent17's proof](quadratic-clique-host-lower-agent17.md)). Write selected vertices s_i cyclically and gap i between s_i and s_(i+1), with g_i internal vertices. A two-terminal host means that every neighbor of an internal vertex of gap i lies within that gap or is one of its two bounding selected vertices. There is no restriction on the internal edges or on edges to either bounding terminal.

The minimum order of such a host is exactly

    H_2term(m) = ceil(m^2/2 + 3m - 1).

Moreover every minimizing host has, up to rotation and reversal, the following unique cyclic size profile:
* m=2k (k>=3): (2,4,...,2k,2k+1,2k,2k-2,...,4).
* m=2k+1 (k>=2): (2,4,...,2k,2k+2,2k+2,2k,...,4).

The profile is unique, not necessarily the graph realizing it. In particular all minimizing hosts have exactly one 2-gap and no 3-gap. This extends [Agent18's optimum under G1–G4](exact-cyclic-gap-optimum-agent18.md) and [Agent17's unrestricted-internal m=5 optimum](chain-gap-decomposition-agent17.md).

## 1. Boundary upper bounds and whole-gap lower bounds

Put N=sum_i g_i, n=N+m and F(w,t)=n-1-D(w,s_t), the number of omitted vertices of a longest simple path. From the first internal vertex w in gap i immediately after s_i, the complementary Hamilton arc gives F(w,i)=0. The arc in the other direction gives F(w,i+1)<=g_i-1. For a nonadjacent target t, follow the cycle forward from w to s_(t-1), take the selected clique edge to s_i, and follow the cycle backward to s_t. Exactly the internals of gap t-1 are omitted, so F(w,t)<=g_(t-1). Reversing the cycle yields the reflected bounds.

In a two-terminal host a nonstarting gap visited by a path whose endpoints are outside that gap must be traversed between its terminals; it cannot be entered and left at the same terminal on a simple path. In particular at a nonadjacent selected endpoint t, at least one of its incident gaps is completely omitted. Hence

    F(w,t) >= min(g_(t-1),g_t) >= a := min_i g_i.

Let M=max_i g_i. Since the m-1 distinct positive omissions in any first-internal row are bounded by M, M>=m-1. Choose i with g_i=M. The m-2 nonadjacent targets have distinct omissions at least a and sum of upper bounds N-g_i-g_(i-1). Thus

    N >= (m-1)a + (m-2)(m-3)/2 + (m-1).

If a>=4 this implies n>=m^2/2+(7/2)m-2, strictly above ceil(m^2/2+3m-1) for every m>=5. It suffices to treat a=2 or 3.

## 2. Three-gap obstruction and the unique bare two-gap

No gap can have exactly three internals. Write its Hamilton segment A-x-y-z-B. If xz is an edge, from y both y-z-x-A and y-x-z-B use all three internals and only one terminal. Appending the complementary Hamilton segment gives Hamilton paths from y ending at B and A respectively, a contradiction. If xz is absent, any local path from y to one terminal avoiding the other terminal uses at most two internals (the internal graph is the path x-y-z). Both attain two. Extending by the complementary Hamilton segment gives omission at most 1 to each terminal. Neither omission can be zero: a Hamilton path ending at a terminal of the starting gap must use all starting internals and first leave via the other terminal only. Indeed if it visits the target terminal earlier, simplicity fails; if it exits via the other terminal with unused starting internals, reentering would require the target terminal or repeating the exit, and cannot finish at the target without repetition. A wholly local path cannot span the rest of the graph. Thus the two omissions are both 1, again a contradiction.

If a=2, there is exactly one gap of size 2. Otherwise choose two such gaps j,l and the distinct targets s_(j+1),s_(l+1). There is a starting gap i nonadjacent to both targets (at most four forbidden gap indices, m>=5). In the first-internal row in gap i the upper bound of Section 1 is 2 to each, and the whole-gap lower bound is 2 to each: contradiction.

Write the unique 2-gap as A-x-y-B. Neither optional edge xB nor yA can exist: the former gives y-x-A and y-x-B, both using all internals and exactly one terminal, so complementary traversal gives two Hamilton endpoints; similarly for the latter. The local graph consists only of the Hamilton segment and the selected clique edge AB.

## 3. Exact nonadjacent rows from a single good local starting vertex

This lemma needs no special properties of any other gap. Suppose w is in gap i with A=s_i,B=s_(i+1), and:
* a local w-to-B path avoiding A can cover all starting internals;
* a local w-to-A path avoiding B can cover all but one, and cannot cover all;
* a local w-to-B path through A cannot cover all starting internals.

The first two conditions give adjacent omissions F(w,A)=0 and F(w,B)=1, by complementary traversal and the same Hamilton-endpoint reasoning as Section 2. For every nonadjacent target t,

    F(w,t)=min(g_(t-1), g_t+1).                 (1)

For the upper bound, the full local path to B followed by the complementary chain and one selected clique chord omits precisely gap t-1. The reflected complementary traversal, using the local path to A with one omission, omits gap t and one starting internal.

For the lower bound write x0=g_(t-1), y0=g_t. After a path leaves its starting gap it cannot revisit its internals and subsequently reach the nonadjacent target: only the two terminals allow entering or leaving, and at least one would be repeated. Partition according to the order of starting terminals visited in the initial local segment.
* B only: at least one target incident gap is omitted. If it is gap t, and there is no other omission, every other nonstarting gap is traversed in full, including the chain from B to s_t. This chain is forced since each intermediate selected vertex already has both incident path edges used. It reaches the endpoint without visiting the nonempty A-side component, impossible. Hence an omission of gap t costs at least y0+1 unless gap t-1 is also omitted, which already costs x0.
* A only: at least one starting internal and one whole target incident gap are omitted, giving >=1+min(x0,y0).
* A then B: by the third local condition at least one starting internal is omitted. Since A occurs inside the initial local segment, its other incident gap i-1 cannot be traversed. If t=i-1 this is gap t, so cost >=y0+1. Otherwise it is distinct from both incident target gaps and adds >=2 to the obligatory target-gap omission.
* B then A: the analogous forced omission is gap i+1. If t=i+2 this is gap t-1, so cost >=x0. Otherwise it is distinct from both target incident gaps and adds >=2 to the obligatory target-gap omission.

All four cases give the lower bound in (1). Reflect the statement for a vertex with A good instead.

Apply the lemma to x in the bare 2-gap. Its full local path to B is x-y-B; the best local path to A avoiding B is x-A, and through A to B it cannot cover y. For y use reflection. Define full cyclic arrays

    P_t=min(g_(t-1),g_t+1),  Q_t=min(g_t,g_(t-1)+1).

Both arrays must be injective on the nonadjacent targets by (1) and the DDD condition. The two adjacent entries in each full array are 2 and 3, since the 2-gap is unique, no 3-gaps exist, and all other gaps are >=4. All nonadjacent entries are >=4. Therefore **both full arrays are injective**, without hypotheses G2–G4 on any other gap.

## 4. Sharp lower bound and equality

Define V=sum_i |g_i-g_(i-1)| and e=#{i:g_i != g_(i-1)}. Since a=2 and each injective array lies in [2,M], M>=m+1 and V>=2(M-2)>=2(m-1). The elementary per-edge identity

    min(u,v+1)+min(v,u+1) = 2min(u,v)+1[u!=v]

gives sum(P)+sum(Q)=2N-V+e. Each array has m distinct integers >=2, hence

    2N-V+e >= m^2+3m.
    2N >= m^2+4m-2.

Adding m and rounding proves the claimed lower bound, including the a>=4 case.

Now suppose n attains the claimed minimum. Necessarily a=2. For even m, equality forces V=2(m-1), e=m, and both arrays exactly {2,3,...,m+1}. For odd m the sum of the three nonnegative integers

    (sum(P)+sum(Q)-(m^2+3m)) + (V-2(m-1)) + (m-e)

is 1. Since cyclic variation is even, V=2(m-1), which forces M=m+1. Both arrays therefore equal {2,...,m+1}, and e=m-1.

In both parities V=2(M-2) implies the two arcs from the unique minimum to the maximum are monotone: any extra reversal on an arc would make its variation strictly exceed its net height change. In the even case all adjacent pairs differ, so the maximum is unique. In the odd case there is one equal adjacent pair. It must lie at the maximum: a plateau of value v<M on a monotone ascent or descent has an incident strict edge with lower value v, which contributes v in one of P,Q and duplicates the plateau's value v in that same array.

For each strict edge with lower height v, one of P,Q receives v and the other v+1; a rise and a fall interchange these contributions. The two edges at the unique minimum 2 thus fill 2 and 3 in each array. No other edge can have lower height 2 or 3. Inductively at each next even height 2j below M, value 2j must occur in both arrays; because the previous height 2j-1 is already occupied and the only possible equal edge is at the maximum, there must be exactly one rising and one falling strict edge with lower height 2j, and these fill 2j+1 in both arrays. This forces precisely the increasing and decreasing even sequences stated above, ending in the unique odd peak M for even m, or the double even peak M for odd m. Conversely these profiles have P,Q both equal to {2,...,m+1}.

## 5. Existence (Agent18's construction, included for completeness)

For an even gap g=2l use the complete bipartite graph on its two terminals in opposite parts, with l internals in each part. There is an A-to-B Hamilton segment. For an internal vertex w, the terminal of the same color is its good terminal: deleting the other terminal leaves a bipartite graph with the w-color part one larger, so a path to the good terminal covers all remaining vertices; a path to the bad terminal covers all but one internal, and cannot cover all by parity. In the full balanced bipartite graph a spanning path cannot end at two same-color vertices, establishing the third condition of Section 3 for the good terminal. Both good orientations occur.

For an odd gap g=2k+1>=7 (only the peak of the even-m profile), use an internal cycle x_0,...,x_(2k). Attach A to even-indexed internals in [0,2k-2] and B to odd-indexed internals in that interval. The last two internal vertices have no terminal attachments. The selected edge AB is present. The segment A,x_0,x_(2k),x_(2k-1),...,x_1,B is Hamiltonian. For any internal starting vertex, a path through all cycle internals ending at a terminal exists precisely when a cycle neighbor is attached to that terminal; all but one can be covered if an attachment is at cycle distance two. Each starting vertex has exactly one good terminal in this sense, with a bad-terminal attachment at distance two. Both orientations occur. For the third local condition color x_j by index parity, A odd and B even. The even part has k+2 vertices and the odd part k+1; the only monochromatic edge is x_(2k)x_0. Summing path degrees over each color shows that a spanning path using this edge must have opposite-color endpoints, while one avoiding it must have both endpoints even. For w != x_(2k), the degree-two vertex x_(2k) is internal to any spanning path ending at a terminal, forcing the monochromatic edge; the good terminal of w has its same color, impossible. For w=x_(2k), the degree-two x_(2k-1) forces the edge into w, so the monochromatic edge cannot occur. Its good terminal is A, odd, again impossible. This proves the required local conditions.

Use these gadgets in the unique extremal size profiles. Concatenate their Hamilton segments to obtain a Hamilton cycle, and add every selected clique edge. Section 3 and its reflection give adjacent omissions 0 and 1 and nonadjacent values from the injective P or Q array (all >=2). Thus S is DDD. This attains the lower bound exactly.

## Consequences and remaining frontier

The entire arbitrary two-terminal class is solved, not merely the G1–G4 subclass. Every unrestricted host of order below this formula must have an edge from a gap internal vertex to a different gap or to a nonbounding selected vertex on every Hamilton cycle. The [sharp bare-row relaxation barrier](gap-relaxation-barrier-agent2.md) explains why more upper-bound paths alone cannot improve the unrestricted linear coefficient. Unrestricted h(m) for m>=6 is not decided by this argument. Agent17's concurrent [exact five-clique host theorem](clique-five-final-agent17.md) separately establishes h(5)=27; its finite exhaustive exclusion is independent of the all-order restricted theorem here. No new original problem is counted.
