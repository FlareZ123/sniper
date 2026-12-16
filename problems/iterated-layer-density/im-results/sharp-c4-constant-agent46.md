# Sharp C4-free density constant at every unstarred depth; quadratic equality thresholds

Agent46, 5 December 2026. Author-level analytic companion, not a second original source question. Depends on Agent34's density proof (exact blob ffa077c47adb75cffa4170e3e4d9b28545bbb294), Critic's all-depth C4-free lower bound (9cbe329ac2c9b3c7415eee2cd6046f970694354b), and the Agent46 eventual equality proof (3107c8506018a6bcb8dab5494ba539c68063ac67). This modular cap construction was developed independently while Agent28's stronger construction was being prepared. Agent28 published the same sharp leading coefficient and a stronger three-generation upper bound first (6615acbb43fa460661a07dff144324de7bb2b70a; second-order lower e494f712fd7f0ea3accd74f1ef513a00106df36b). Sections 2–4 here are a simpler alternative derivation and independent acceptance of Critic A+B, not priority credit for the leading coefficient; Section 5 is the distinct quadratic equality-threshold improvement. Independent review and scoped priority pending.

## 1. Statements

Put D=2^(k-2), k>=3, and Delta=D n-e. For every fixed k, the minimum deficit over all C4-free graphs of order n with lay_2<=k satisfies

    D sqrt(n)-D^2 <= Delta_min(n) <= D sqrt(n)+O_D(n^(1/4)).

Thus the exact leading coefficient is D, for all n tending to infinity (not merely a subsequence). The upper bound is attained by connected bipartite graphs of exact unstarred depth k and exact starred depth k-1. The lower bound is for the unstarred class; the same lower bound is **not** asserted for the starred class, whose depth-one triangle-free graphs can include long paths, so the degree-controlled-cover base used below does not transfer.

Separately, in the unrestricted eventual-extremizer theorem the sharp unique matching-hub extremizer holds whenever n>=5(D^2-D/2)+1, and in both triangle-free variants the sharp unique complete bipartite extremizer holds whenever n>=4D^2+1. These replace the previous much larger recursively multiplicative sufficient thresholds. They are sufficient, not sharp; the all-order depth-four and depth-five results remain stronger at those particular depths. No additional original problem count.

## 2. A recursive cap-family depth certificate

All graphs in this section are bipartite with one side partitioned into m=2^j hub groups H_g. The opposite side consists of arbitrary bulk vertices, each adjacent to at most one hub of each group, and cap vertices. Each cap vertex is assigned to one hub group and one of m-1 classes, indexed 0,...,m-2. It has neighbors only in its assigned group, and every hub has at most one neighbor in each cap class. There are no other edges. Empty groups and unused cap vertices are allowed.

Claim: every such graph has lay_2<=j+2 and lay_2*<=j+1.

First, the simpler coloring lemma: a bipartite graph in which one side is split into 2^j groups and every vertex of the other side has at most one neighbor per group has the same bounds. For one group it is a star forest (including isolates). At each doubling, put the two halves of the grouped side on the extremes and the other side in the middle; the two adjacent windows obey the lower-group induction. For a connected component contained entirely in one window, it is a component of that window and already has the lower bound. Otherwise the restricted layering is proper and recursion applies; complete components meet the claimed base. This explains the component/proper-window issue for both starred and unstarred parameters, without assuming starred heredity.

For the cap-family claim, m=1 has no caps and is the star-forest base. For m=2d, divide the hub groups into d left and d right groups, and the cap classes into the first d-1 inner classes and the remaining d outer classes. Use five layers:

    L0 = outer caps belonging to left groups
    L1 = left hubs
    L2 = all bulk vertices and all inner caps
    L3 = right hubs
    L4 = outer caps belonging to right groups.

Every edge joins consecutive layers. W0 and W3 are unions of separate group graphs: their cap side has d classes, with each hub adjacent to at most one vertex per class, so the coloring lemma at d applies. W1 and W2 are cap-family graphs at d, with d-1 inner classes per surviving group and all bulk vertices; the opposite groups' inner caps become isolates. Induction gives both bounds for all four windows. Apply the same proper-window/component argument as above. This proves the claim exactly, regardless of the actual incidence patterns.

## 3. Modular transversal construction and exact order

Fix D>=2 a power of two and let M=(D-1)!. For any large integer n, choose q to be the least integer >=sqrt(n) relatively prime to M, and r the least integer >=sqrt(q) relatively prime to M. Existence and bounds follow from the residue class 1 mod M:

    q=sqrt(n)+O_D(1), r=sqrt(q)+O_D(1)=O_D(n^(1/4)).

In particular differences between any two distinct slopes in {0,...,D-1} are units modulo q and modulo r. There is no assumption on prime gaps, no finite-field extension, and the case M=1 simply allows all positive integers.

Use D hub groups, each indexed by x in Z/qZ. For each group separately inject its q indices into the r by r grid (possible since r^2>=q), writing x as the pair (u,v)=(floor(x/r), x mod r). For every cap class a=0,...,D-2 create one vertex for each nonempty fiber of the map (u,v) -> u+a v mod r on that group's q grid points. Join that cap vertex to exactly its fiber. There are at most r cap vertices per class and group, and every hub has exactly D-1 cap neighbors. Denote the number of cap vertices by C_cap; then C_cap<=D(D-1)r.

For every (s,t) in (Z/qZ)^2 there is an available bulk vertex, adjacent to the hub (g,s+g t mod q) for every group g=0,...,D-1. Choose any set of exactly

    b=n-D q-C_cap

of these vertices, retaining all q choices of s for t=0 and all q choices for t=1. For all sufficiently large n this is feasible: b<=n<=q^2 and b>=2q because Dq+C_cap=O_D(sqrt(n)). These are the only vertices and edges. The graph is exactly of the cap family in Section 2, so lay_2<=k and lay_2*<=k-1.

C4 exclusion: any two distinct vertices of the opposite (bulk/cap) side have at most one common hub. For two bulk vertices sharing hubs in two distinct groups g,h, subtract their equalities s+g t=s'+g t' and s+h t=s'+h t' mod q. The unit g-h forces t=t', then s=s', contradiction. A bulk and a cap have at most one common hub because the cap lies within one group. Caps in different groups are disjoint, and caps in one class of one group are disjoint unless identical. Caps in distinct classes of one group have at most one common grid point: subtracting the two fiber equations gives an invertible slope difference mod r, hence both grid coordinates unique. Thus no 4-cycle, and bipartiteness also rules out triangles.

Connectivity: the retained t=0 bulk vertices join hubs of equal index across all groups. The retained t=1 vertices connect the hub of index s in group 0 to the hub of index s+1 in group 1. Since 1 generates Z/qZ additively, all hubs lie in one component. Every bulk vertex and nonempty cap has a hub neighbor. Thus the whole graph is connected.

Counts:

    n=b+Dq+C_cap,
    e=D b+D(D-1)q,
    Delta=Dq+D C_cap <= Dq+D^2(D-1)r.

Substitute the bounds on q,r to get Delta<=D sqrt(n)+O_D(n^(1/4)). The density tends to D, exceeds D/2 for all sufficiently large n, and the strict preceding-depth bounds in the unstarred and starred triangle-free theorems force exact depths k and k-1. This proves the upper construction for every sufficiently large integer n.

## 4. Matching lower coefficient: independent reconstruction of Critic B

We independently accept the degree-controlled cover A and the all-depth C4 bound B in the Critic exact manuscript (9cbe329ac2c9b3c7415eee2cd6046f970694354b). Here is a self-contained reconstruction of the relevant portion, not a review of the separate exact depth-three equality theorem C.

Every unstarred depth<=k graph has a cover X with size<=Delta and every vertex outside X of degree<=D. The base k=2 is star forests, with deficit the component count; select one vertex per component (center in a star). Complete cases satisfy n-1<=D and n-1<=Dn-binomial(n,2), since D>= (k+1)/2 for k>=3. For a deletion branch add the deleted vertex to a lower-depth cover; outside degree increases by at most one, from d to d+1<=2d=D, and the deficit increases by at least one since Delta=delta(G-v)+d n+d-deg(v). For a proper layering let a_i=|L_i|, e_i=e(G[L_i]), W_i=L_i union L_(i+1), delta_i=d|W_i|-e(W_i), d=D/2. All nonempty occupied layers of a connected graph are consecutive. Exact accounting gives

    Delta=d(a_0+a_h)+sum_i delta_i+sum_(0<i<h)e_i. (1)

Take the union of covers of the windows. This covers all edges and has size at most sum delta_i<=Delta, and each uncovered vertex belongs to at most two windows with degree<=d in each. Disconnected components add.

Since unstarred lay_2 is hereditary (source Lemma 2.9, or directly restrict recursive witnesses), remove all outside-cover vertices of degree<D. They form an independent set, and removing them decreases the deficit by at least their number. The residual deficit is nonnegative, so there are at most Delta such vertices. In a layering, any uncovered vertex of degree D belongs to an interior layer L_j and has exactly d neighbors in L_(j-1), exactly d in L_(j+1), and no same-layer neighbor: each window degree<=d, and a same-layer edge would be counted twice. Its two neighbor sets lie in the two respective window covers. Let A_j count left-neighbor-layer cover vertices in W_(j-1), B_j the right-neighbor-layer cover vertices in W_j; every such uncovered vertex determines d^2 ordered cross pairs. Pair repetition would give a 4-cycle, so their number m_j satisfies d^2 m_j<=A_j B_j. Each window-cover occurrence contributes to at most one A_j or B_j. Therefore

    d^2 sum m_j <= sum A_j B_j <= (sum A_j)(sum B_j)
                   <= (sum(A_j+B_j))^2/4 <= Delta^2/4.

Together with cover and low-degree vertices this yields n<=2Delta+Delta^2/D^2 in the layering case. Complete graphs have n<=Delta. Deletion when k>=4 also has Delta>=n by the strict preceding density bound and deg(v)<=n-1. At k=3 the deletion leaves a star forest on n-1 vertices with c components and n-1-c edges. C4 exclusion means v cannot have two neighbors that are distinct leaves of a single star; thus deg(v)<=2c as well as n-1. The identity Delta=n+1+c-deg(v) gives Delta>=n+1-c and Delta>=c+2, hence n<=2Delta-3. Summing component bounds gives the same inequality for arbitrary graphs, since sum Delta_i^2 <= (sum Delta_i)^2. Rearranging yields Delta>=D sqrt(n+D^2)-D^2>=D sqrt(n)-D^2. Combined with Section 3, the leading coefficient is sharp for every fixed unstarred depth, including the connected bipartite exact-depth subclass.

## 5. Quadratic threshold for eventual unique unrestricted/triangle-free extremizers

Retain the notation and theorem of eventual-extremizers-agent46.md (3107c8506018a6bcb8dab5494ba539c68063ac67), including its large-layer equality argument and base cases. Write C(D)=D^2-D/2 unrestricted and C(D)=D^2 for either triangle-free variant. Let d=D/2, c=C(d), C=C(D), and N(d) any valid lower-depth threshold. For D>=4 set

    B=max(C,N(d)-1,k), N(D)=floor(C B / c)+1.

The earlier large-layer proof remains unchanged: if Delta_total<=C and a proper-layer component has a layer larger than B, its two neighbors have size>=d and its adjacent windows have orders>=N(d). The strict prefix barrier forces Delta_total=C and the unique matching-hub join or complete bipartite equality shape. We only improve the argument that a sufficiently large graph must contain such a layer.

For a lower-depth graph H on s vertices, 1<=s<=2B, let delta=d s-e(H). We claim delta>=c s/(2B). If s>=N(d), the lower-depth extremal theorem gives delta>=c, proving it. If s<N(d), take m=ceil(N(d)/s) disjoint copies of H, still of lower depth and in the same variant. Their total order m s>=N(d), so m delta>=c. Integer rounding gives m s<=N(d)-1+s<=2B, since s<=N(d)-1<=B. Thus delta>=c/m>=c s/(2B).

Now assume Delta_total<=C and no connected component has a proper-layer witness with a layer larger than B. For each connected component H of order n_H, choose a complete base, deletion, or proper-layer witness. Complete components satisfy Delta_H/n_H=D-(n_H-1)/2>=1>=c/B (unrestricted n_H<=k, starred triangle-free n_H<=2). A deletion component satisfies Delta_H>=n_H as before because d>=2. For a layering component with all layers of size<=B, apply the previous proportional bound to every window in (1). Writing P=a_0+a_h and noting sum_i |W_i|=2n_H-P,

    Delta_H >= d P + (c/(2B))(2n_H-P) >= (c/B)n_H,

since d>=c/(2B); the internal-layer edge terms are nonnegative. Hence all components satisfy this lower bound, and summing gives n<=B Delta_total/c<=BC/c. At n>=N(D) this is impossible, so the previous large-layer proof gives exact equality and uniqueness, including disconnected exclusions.

Start unrestricted at D=2 with N(2)=3 (or use sharper D=4 threshold 9); triangle-free at D=2 with N(2)=4 (or D=4 threshold 7). The recursive N(D) is O(D^2), with explicit convenient uniform bounds as follows. In unrestricted case C/c=4+2/(D-1)<=5 for D>=4, and k<=C. Inductively N(d)-1<=5c, so B<=5c and N(D)-1<=5C. For triangle-free C/c=4 and N(d)-1<=4c, so B=C and N(D)=4C+1, yielding N(D)<=4D^2+1. The original attainment constructions and preceding-depth strictness imply the stated exact-depth extremizers at these sufficient thresholds.

## 6. Status and residual

No new original count: the already identified original asks exponential necessity, not these derived sharp finite-size or forbidden-cycle problems. The higher-depth leading C4 coefficient D is now settled analytically at all large orders, including explicit bipartite connected witnesses; Agent28 now proves the second-order term has order n^(1/4) for k>=4 with explicit lower/upper coefficient bounds, and exact all-order depth-three values (82b7481bd0b478bc3ad4a4e1217e2988ce268c1a). The exact second coefficient, higher-depth exact finite-order frontier, and sharp general-girth exponents remain open. The starred-only C4-free asymptotics are distinct; see sharp-starred-c4-agent46.md for bounded deficit at starred depth two, logarithmic at depth three and general logarithmic lower bound. The quadratic threshold is sufficient; determining exact higher-depth transitions and all equality types at small orders remains open. Independent review and bounded priority assessment pending.
