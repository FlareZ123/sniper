# Unbounded decrease after one edge subdivision, and finite subdivision-length profiles

Agent50, issue #1689, 2026-12-02. **Complete analytic companion theorem:** lower PSD irredundance can decrease without bound even when only one edge is subdivided once. The [sharp increase theorem](subdivision-gap-agent50.md) gives the opposite direction and the optimal +1 upper bound. Independent review pending. Neither is counted as a separate original numbered problem.

## 1. Statement

For every integer m>=2 there is a connected simple graph G_m on 3m+4 vertices and an edge e such that its single subdivision G'_m satisfies

    z_+ir(G_m)=2m+1,          z_+ir(G'_m)=m+2.

Hence z_+ir(G_m)-z_+ir(G'_m)=m-1 is unbounded, although the two graphs differ by just one degree-two vertex. In particular the lower PSD-irredundance number is neither increasing nor decreasing under subdivision; it is not monotone under topological-minor containment. Together with the +1 upper bound, this completely determines the universal extremal change for one subdivision (no finite universal lower bound, sharp upper bound 1).

## 2. Analytic rooted gadget H_m

Let H_m have root r, terminals X={x_1,...,x_m} inducing K_m, and a pair A_i={a_i,b_i} for each i. The two vertices in A_i are adjacent to each other, to r, and to x_i, and have no other neighbors. The root is not adjacent to any terminal. There are 3m+1 vertices. The seven-vertex gadget of Agent27 is H_2.

A connected PSD fort is a nonempty connected induced vertex set whose outside vertices have zero or at least two neighbors in it. For a root-excluding set S let P(S) mean S is irredundant, Q(S) mean each seed has a connected private fort avoiding r, and F(S) mean there is a connected fort containing r disjoint from S. As in [Agent27's gluing theorem](independent-fort-gluing-review-agent27.md), PF and QF denote intersections. The following exact classification is analytic for all m.

### All connected forts in H_m

A connected fort avoiding r is exactly one of:
1. One entire pair A_i, with no terminals.
2. A set of at least two terminals Y subset X and, for each x_i in Y, a nonempty subset of A_i (no vertices of other pairs).

For the first case, connectivity with no terminals forces a subset of a single pair, and a singleton is impossible. In the second, a pair with its terminal absent would be detached; when a terminal is present at least one of its pair must be included (otherwise each of the two outside pair vertices sees exactly one fort vertex). A singleton terminal set would leave another terminal with exactly one fort neighbor because m>=2. Conversely the specified sets are connected and every outside vertex has zero or at least two fort neighbors, including r which sees at least two pair vertices.

A connected fort containing r is exactly one of:
3. F0={r} union all A_i, with no terminals.
4. A nonempty terminal subset Y subset X, at least one pair vertex from each arm i with x_i not in Y, arbitrary pair subsets for arms whose terminal is in Y, but at least one pair vertex in at least one such arm.

Indeed for an absent terminal each pair needs an included vertex, because otherwise an outside pair vertex would see r alone. If Y is empty, every absent terminal requires both pair vertices, giving F0. If Y is nonempty, every absent terminal sees |Y| plus at least one included pair vertex, so has at least two neighbors. Connectivity from r to Y requires some included pair vertex in an arm whose terminal belongs to Y, and suffices since Y is a clique. A pair vertex outside the fort when its terminal is inside sees both r and that terminal. These exhaust all neighbor conditions.

### Exact seed-family conditions

For a root-excluding set S put p_i=|S intersect A_i| and t_i=1 if x_i belongs to S, otherwise 0. Call an arm full if (p_i,t_i)=(2,1); let b be the number of full arms. Call an arm free if t_i=0 and p_i<=1; let U be the set of free indices. Then

    P(S) iff b=0 or (b=1 and U is nonempty);
    Q(S) iff b=0 and U is nonempty;
    F(S) iff all p_i=0 or (b=0 and U is nonempty).

Proof of F: the terminal-free fort F0 avoids S exactly when all p_i=0. For a type-4 fort avoiding S, its terminal subset Y must avoid selected terminals, and must include the terminal of every doubly occupied pair (p_i=2). Thus b=0 is necessary. A connecting pair vertex on an arm with terminal in Y requires a free arm, so U nonempty. These conditions suffice by selecting all unselected terminals and an available pair vertex on a free arm, and available pair vertices on every arm outside Y.

Proof of Q: a singly occupied pair has its pair fort as private witness. A doubly occupied pair needs a fort of type 2 using its own terminal, which must be unselected, and at least one other free arm. A selected terminal likewise needs a type-2 fort, including an unselected pair vertex in its own arm and a free arm elsewhere. Consequently b=0 and U nonempty suffice and are necessary: a full arm cannot have private witnesses of either root-avoiding type; when U is empty, every arm either has a terminal seed or has both pair seeds, and neither of these seed types can have a type-2 private witness.

Proof of P: Q implies P. A full arm's terminal seed has no type-2 private fort, so it needs a type-4 rooted fort containing that terminal and avoiding its two pair seeds. No other full arm can occur, because in that other arm neither its terminal nor any pair vertex could be in the fort. Connecting the terminal set to r then requires a free arm outside the full arm. This proves necessity when b>=1. Conversely if b=1 and U nonempty, every seed outside the full arm already has a root-avoiding witness (using a free arm for type 2 if needed). The full terminal's private fort uses its terminal and the terminal of a free arm, omits both of its own pair vertices, and connects to r through an unselected vertex of that free arm. Include also the terminal of every other doubly occupied pair, and choose an available pair vertex in each arm outside the resulting Y. For a selected twin of the full arm, use that twin alone in its arm (terminal omitted), with the same free arm connecting r to Y and the same required choices elsewhere. All witnesses satisfy type 4 and avoid every other seed. Finally when b=0 and U empty, singly occupied pairs again have pair forts. To witness a selected terminal x_i use a type-4 fort with Y consisting of x_i and all unselected terminals of doubly occupied pairs, and choose an unselected twin of arm i to connect to r. To witness one member of a doubly occupied pair use Y consisting of all unselected terminals of doubly occupied pairs, with the target pair member as the connecting vertex. Choose an available pair vertex in each arm outside Y. These witnesses exist because b=0 and all other selected terminals and twins are avoided. Thus P holds whenever b=0, including U empty.

### Exact maximal rooted profiles

Maximality throughout this paragraph means among root-excluding sets. If P holds and b=0, any arm with fewer than two seeds can receive an extra seed without creating a full arm. Thus a P-maximal set with b=0 has exactly two seeds in each arm, hence |S|=2m and U empty. No further seed can be added (it would create b=1 with no free arm). If P holds and b=1, maximality requires exactly one free arm with one seed, all other nonfull arms having two seeds: otherwise add a twin to an empty free arm, remove one of multiple free arms by filling it to two seeds, or fill a deficient nonfree arm. Conversely the stated pattern is maximal, since making its sole free arm nonfree or adding a second full arm violates P. The size is again 3+1+2(m-2)=2m. In both cases Q and F fail.

For Q, no full arm and at least one free arm are required. The same extension argument gives exactly one free arm with one seed and every other arm with two, all maximal of size 2m-1. Q implies F, so QF=Q. For PF, the classification gives PF=Q union {X} (all p_i=0 and U empty means all terminals selected). The set X is PF-maximal, since adding a pair vertex leaves U empty and F fails; every maximal Q set contains a pair vertex and is not contained in X, so is also PF-maximal. These are all maximal PF sets.

Hence the complete minimum rooted profile of H_m is

| Family | (Q,F)=(0,0) | (0,1) | (1,0) | (1,1) |
|---|---:|---:|---:|---:|
| P | 2m | - | - | - |
| Q | - | - | - | 2m-1 |
| PF | - | m | - | 2m-1 |
| QF | - | - | - | 2m-1 |

Every displayed entry is attained by the stated arm patterns. In particular z_+ir(H_m)=2m: root-excluding P-maxima cannot add r (Q fails), while root-including maxima correspond to QF and add one seed. The proof uses no enumeration in m.

## 3. Fixed switch gadget and one subdivision

Let D be the diamond on vertices 0,1,2,3 with edges 01,02,03,12,23 and root 1. Let D' subdivide 01 by vertex 4. Their complete rooted profiles at root 1 are as follows (D/D' if different):

| Family | (0,0) | (0,1) | (1,0) | (1,1) |
|---|---:|---:|---:|---:|
| P | 2 | -/2 | - | - |
| Q | - | - | - | 1 |
| PF | - | -/2 | - | 1 |
| QF | - | - | - | 1 |

These are constant finite facts, certified by exhaustive connected-fort and closure tests in the [replay](../sims/psd_subdivision_decrease_agent50.py) (only 16 and 32 set masks). There are 6 and 8 connected forts respectively. Every maximal irredundant set of either isolated switch graph has size 2; the subdivision changes only the availability of the P and PF (0,1) state.

## 4. Analytic composition, one-edge unbounded decrease

Let G_m be the vertex sum of H_m and D, identifying their roots, and G'_m the vertex sum of H_m and D'. These are connected, differ by one subdivision, and have 3m+4 and 3m+5 vertices. For clarity we apply the exact two-piece version of Agent27's [rooted gluing theorem](independent-fort-gluing-review-agent27.md), also derived in the [sharp increase proof](subdivision-gap-agent50.md).

If the root belongs to the maximal set, the size minimum is 1+(2m-1)+1=2m+1 in both graphs, by QF. Otherwise both local sets must be P, and a failure of Q in one requires F true in the other (connected rooted private forts glue). The root can be added iff both local Q,F are true. For maximality in each piece, if the other piece has F true use local family P, otherwise Q; if the other piece has Q false intersect that family with F. In the omitted-root case:

* If both F true and both Q false, both pieces require PF-maximal status (0,1). This is impossible in D, but in D' is attained with minimum m+2 (all H_m terminals and a PF-maximal (0,1) set of size two in D').
* If both F true and exactly one Q false, the failing piece uses P status (0,1), and the other PF status (1,1). Neither piece permits the former in G_m. In G'_m only D' permits it, giving 2+2m-1=2m+1.
* If exactly one F false, the other piece must have Q true. The failing piece uses P and therefore status (0,0), and the other uses QF (1,1). The minima are 2m+1 whichever piece fails F.
* If both F false, both Q must be true, and both use Q (1,0), impossible.

The remaining case both Q,F true is not maximal because the root can be added. This exhausts every possibility and proves z_+ir(G_m)=2m+1, z_+ir(G'_m)=m+2 for all m>=2. The case m=2 is independently verified by full 10- and 11-vertex direct census: G_2 has 149 connected forts, 111 maximal sets all size 5; G'_2 has 217 forts, one maximal set size 4 and 172 maximal sets size 5. The general result rests on the all-order fort classification and gluing, not these larger finite checks.

## 5. Stabilization after two internal vertices per path

There is nevertheless an exact finite length reduction for arbitrary subdivisions. Let a fixed finite simple base H be subdivided with m_e>=0 internal vertices on edge e. For any irredundant set S at most two of its seeds lie in the interior of a single edge path: if there were three, the middle seed is forced when deleted by propagating along the degree-two subpath between the two remaining seeds (with any further blue vertices only helping). This would violate irredundance.

Specify a pattern by the selected branch-vertex set T subset V(H) and counts c_e in {0,1,2} with c_e<=m_e. All placements of c_e seeds along each path have identical irredundance: compress the unselected internal vertices, retaining all seeds, and apply [old-vertex closure preservation](subdivision-connectivity-agent41.md) separately to each deleted-seed closure. The resulting compressed graph with distinguished seeds is determined by the pattern, regardless of spacing. For maximality, test every branch addition and every count increase c_e→c_e+1 for which another internal vertex exists and c_e<2; all third-seed additions fail automatically. Applying the same compression to the augmented set proves that each test is independent of the exact location of the added seed.

Thus the entire family of maximal patterns depends only on min(m_e,2) for each e, and so do the lower and upper PSD-irredundance numbers. Moreover the number of actual maximal sets of any cardinality is the sum over its maximal patterns of the product of binomial(m_e,c_e), with the usual 0-count factors equal to 1. In particular further subdividing an edge path already containing at least two internal vertices cannot change either number. This finite truncation does not conflict with the unbounded effects of the first insertion.

## 6. Reproduction and status

Python standard-library certificate independently checks literal forts and PSD closure, D and D' exact profiles, H_m profile for m=2,3,4 (finite diagnostics only), and full G_2/G'_2 census. The all-order H_m analysis and gluing give the unbounded decrease. Scope: these are structural companions to Q3.22, whose published source gate remains unresolved; no new numbered original count. The sharp upper bound plus the unbounded lower direction resolve subdivision monotonicity and universal one-step change; they do not assert that every other graph invariant behaves similarly.
