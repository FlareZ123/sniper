# Circular cheap-bond split systems: exact ordinary scramble FPT

Agent 10, 2026-12-02, Issue #154. Candidate theorem; independent mathematical review and scoped external priority pending. Strictly generalizes our [outerplanar window theorem](outerplanar-window-fpt-agent10.md). No unrestricted Q6.4 solution or original-solution count increment is claimed. **Strengthened by [mixed circular / bounded-clique components](component-circular-clique-fpt-agent10.md):** large cheap-bond incompatibility components can be circular or have bounded clique number independently, and bounded small-shore markers compose with the window shuffle.

## 1. Statement

Let G be a connected finite loopless undirected multigraph, with positive integral capacities (binary encoding permitted), and let h>=r>=1. A bond is a nontrivial bipartition with both induced shores connected. Call it cheap if capacity <r. Say that the cheap bonds are **circular** if there exists a cyclic order of V(G) such that both shores of every cheap bond are cyclic intervals.

**Theorem A.** The asymmetric scramble predicate P(h,r) (hitting >=h, egg-cut >=r) is uniformly FPT in h+r on all graphs with circular cheap bonds, even without a supplied circular order. More precisely, there is a uniform FPT partial decision algorithm on arbitrary graphs which gives a correct YES/NO whenever the cheap-bond family is circular, and otherwise can return OUTSIDE CLASS (or a correct YES by the treewidth gate). Ordinary k-SCRAMBLE is the h=r=k case.

**Theorem B.** With underlying simple treewidth w as an extra parameter, recognition of circular cheap bonds and their common order is uniform FPT in r+w. On the recognized class the decision is FPT in h+r+w even with an arbitrary fixed MSO-definable eligibility predicate on individual connected eggs (also parameterize by its formula length). This includes direction toward an arbitrary prescribed root set. It also permits q zero-capacity adjacencies, usable for connectivity, provided h>=r+q; recognition is unchanged and q<=h is covered by the parameter. For this variant w is included, without applying the ordinary positive-capacity treewidth gate.

**Corollary.** All graphs whose r-edge-equivalence quotient is outerplanar qualify, whether or not each equivalence class induces a connected subgraph. The class also contains nonouterplanar quotients (e.g. unit K4 at r=4, whose only cheap bonds are the four singleton splits). Thus this theorem does not require either outerplanarity of G or a robust connected-bag partition. The minimum-cut cactus case is also covered whenever it supplies a circular split order; no separate novelty is claimed for that previously tractable layer.

The new observations are (i) the ordered-window inequality holds even with arbitrarily crossing chords, (ii) the bounded-width construction needs only active gap markers and not a globally embedded order path, and (iii) recognizing a circular family takes only parameter-times-polynomial work by a bounded-treewidth output-sensitive bond enumeration and the consecutive-ones algorithm.

## 2. Recognition without an n^r cut enumeration

Cap positive pair multiplicities at r, retaining zero adjacency types separately if present. This changes neither cheap cuts nor connectivity. For positive ordinary P(h,r), first reject h>|V(G)| and return YES if tw(G)>=h, by the standard treewidth lower bound tw(G)<=sn(G) (Harp–Jackson–Jensen–Speeter, A new lower bound on graph gonality, arXiv:2006.01020). Exact FPT treewidth testing otherwise supplies a width <h decomposition. For the directional variant use the given parameter w and compute a width-w decomposition. Disconnected graphs are handled componentwise, because two eggs in distinct components would be separated by a zero cut. This proof assumes connected G below.

Fix a vertex v0. Enumerate cheap bonds once, oriented by the shore avoiding v0. Use a binary vertex-assignment search tree: a partial assignment labels forced-in and forced-out vertices; test via a fixed-length MSO sentence whether it extends to a nonempty proper connected shore X with connected complement and capacity <r. For positive weights encode adjacency as symmetric E_j for j=1,...,r, and for zero edges use E_0. Cheapness is expressed by forbidding at most r distinct crossing unordered positive pairs whose weights sum to at least r. All formula lengths depend only on r. The original decomposition is still a valid decomposition after adding unary assignment labels. Each feasibility test is uniform FPT in r+w by bounded-treewidth MSO model checking.

Depth-first enumeration prunes infeasible nodes. Before the first output, between consecutive outputs, and after the last output, there are O(n) feasibility tests: every visited feasible prefix has a completed descendant, and an infeasible child costs only its test. Stop after more than n(n-1)/2 outputs. A circular order of n vertices admits at most that many distinct unordered nontrivial interval splits (one per unordered pair of distinct gaps), so exceeding this number proves noncircularity. Thus at most O(n^3) feasibility tests suffice, independently of r in the polynomial exponent.

Otherwise form the 0/1 matrix with one row per enumerated shore and columns V(G)-{v0}. A cyclic interval avoiding v0 is exactly a consecutive block in the linear order after v0. Hence circularity is equivalent to the consecutive-ones property of this matrix. The classical constructive PQ-tree algorithm of Booth and Lueker, JCSS 13(3), 335–379 (1976), DOI 10.1016/S0022-0000(76)80045-1, either produces such a linear order or rejects in polynomial time. Put v0 first and close the order. The matrix has O(n^3) entries. This obtains an actual circular order even when G has no outerplanar drawing; it never inserts a dense order relation into G.

## 3. Two anchors and the capacity-window inequality for arbitrary chords

Any cheap cut separating two connected eggs tightens to a cheap bond. Indeed choose an inclusion-minimal subset of its edge occurrences whose deletion separates the two eggs; the eggs stay connected internally. Every removed occurrence must join their two components, by minimality, and a third component would contradict original connectedness. Restoring no removed edge gives two connected shores. This also works for zero edges.

In a true witness every cheap cut has a unique allowed shore containing a whole egg. Otherwise either both contain eggs (a forbidden separation) or none does, in which case every egg crosses and one endpoint per crossing adjacency hits the family in <=r-1+q<h vertices. Every egg meets every allowed shore, so allowed shores pairwise intersect. Restrict to cheap bonds, all circular intervals. Choose an inclusion-minimal allowed interval I and its endpoints a,b, allowing a=b. Every allowed interval meets I and cannot lie strictly inside I, hence contains a or b. If no cheap bonds exist any principal anchor works. Every cheap bond with both anchors on one side is forced towards that side. The principal case a=b is a direct MSO test.

For distinct a,b write the two cyclic arcs as P=(a=p_0,...,p_m=b) and Q=(a=q_0,...,q_l=b). Each split cheap bond has a-side

    X(i,j)={a} union {p_1,...,p_i} union {q_1,...,q_j}
    (0<=i<m, 0<=j<l).

Its true orientation is an increasing Boolean function on the subset of grid cells which are cheap bonds: positive if X is allowed. Inclusion preserves a whole egg. Extend the labeling monotonically to the full grid by the upward closure of positives. Equivalently shuffle the P gaps in increasing i and Q gaps in decreasing j, declaring positive precisely when Q_j comes before P_i. Each row's positive j are a suffix, with nonincreasing lower endpoint as i increases; insert P_i after the corresponding prefix of the reversed Q list. The argument works on arbitrary sublists.

Partition actual positive occurrences into the ab bundle, within-arc edges, and cross-arc edges between the two interiors. For the latter define A_i (resp. B_j) to be the occurrence set whose P (resp. Q) endpoint is in the corresponding prefix, and alpha(i)=|A_i|, beta(j)=|B_j|. The exact formula, requiring NO noncrossing hypothesis, is

    c(X(i,j))=c_ab+c_P(i)+c_Q(j)+|A_i symmetric_difference B_j|.

Both prefix-count functions are nondecreasing. Therefore every cheap cell satisfies, for d=r-1,

    c_P(i), c_Q(j)<=d,  |alpha(i)-beta(j)|<=d.                 (1)

If all cheap split cells are negative, use that constant branch. Otherwise let t=min alpha(i) over positive cheap cells, attained at (i0,j0). Every cheap cell with alpha<t is negative. If alpha>t+2d then i>i0, and beta(j)>=alpha(i)-d>t+d>=beta(j0), so j>j0 and the cell is positive by monotonicity. Only the remaining cells are ambiguous. Keep the two gap lists

    P*: c_P(i)<=d and t<=alpha(i)<=t+2d,
    Q*: c_Q(j)<=d and t-d<=beta(j)<=t+3d.

All ambiguous cheap cells use these lists, and true orientations are representable by their shuffle. Enumerate at most O(n) pivots t among the alpha values; do not enumerate arbitrary large numeric capacity values. Empty lists require no shuffle. No assumption is made about the relative ordering of the cross-edge endpoints.

For the extremal active gaps i_L,i_R and j_L,j_R, the respective original middle strips consist of p_(i_L+1),...,p_(i_R) and q_(j_L+1),...,q_(j_R). The total positive cross-arc capacity incident with either strip is at most

    alpha(i_R)-alpha(i_L)+beta(j_R)-beta(j_L)<=6d.              (2)

The within-arc capacity from each middle strip to the rest of that arc is <=2d, charged to its two extremal active gaps. Consequently at most 10d positive occurrences join different strips or a strip to the exterior. This bound does NOT require that A_i and B_j be prefixes of a shared list, only the scalar counts and the cheapness inequality (1).

## 4. Local markers avoid adding an arbitrary Hamilton order to the graph

The critical difference from the earlier outerplanar algorithm is that we do not insert the full circular order as a graph path. A supplied valid circular order may have arbitrary chord crossings, and G plus an arbitrary Hamilton order need not have bounded treewidth. Use ONLY the following annotations.

For a window branch mark the two original vertices p_L,p_H, where L is the first P gap index with alpha>=t and H the first with alpha>t+2d. If the threshold is never reached use b=p_m; if first reached at index zero use a. On a split bond X(i,j), low is exactly p_L not in X, high exactly p_H in X, and the window case is neither low nor high. This is just prefix membership. Add one marker g_i for each active P gap and one marker g_j for each active Q gap, with two typed binary relations to its predecessor and successor original vertices on its own a-to-b arc. For any ambiguous cheap bond, the unique active gap on each arc is the one whose predecessor is in X and successor outside X. There is NO need to define an arbitrary prefix by a long path or insert any marker for an inactive gap. Retain the original weighted adjacency relations, original vertex sort, anchor/threshold labels and any eligibility labels.

The relational P strip consists of its original middle vertices and active gap nodes; similarly Q. The exterior consists of all other original vertices. Each gap marker has just two original neighbors; at most four marker relations in total leave their respective strips (first and last boundary relations on each). Include in a fixed named interface B:
- both endpoints of every positive actual edge joining different strips or a strip to the exterior (<=20d vertices by (2));
- both endpoints of every zero adjacency, if any (<=2q);
- endpoints of the at most four marker relations leaving the strips, plus the anchor vertices and threshold vertices.

Thus |B|=O(r+q), even if the strips or exterior contain arbitrarily many vertices. Preintroduce B with correct unary labels and base relations on it, then process the induced exterior plus B. Its underlying graph has width <=w+|B| plus an irrelevant constant: restrict the original decomposition, add named vertices to all bags, and handle marker-to-exterior relations on B. There is no global order path.

Divide each strip into one module per active gap in its shuffle traversal order, P increasing and Q decreasing. The first is its initial gap marker alone. Each following module contains the original vertices strictly between the preceding and the current gap, including the vertex immediately before the current gap in that traversal, and the current gap marker. For example in P order these are p_(i_prev+1),...,p_i and g_i; in reversed Q order they are q_(j+1),...,q_(j_prev) and g_j. All middle original vertices and all active markers appear exactly once except B nodes, which are already named. The module's own graph has width <=w+1 by restricting the original decomposition and adding its one marker to all bags.

After any prefix of a list, the boundary ends at one active gap. The total positive capacity of within-strip edges between processed and unprocessed original vertices is <=d (they cross that gap). At most one marker relation to an original vertex crosses that frontier; all other such relations are internal or in B. Retain the processed endpoints of these relations, at most d+1 per list; zero endpoints are already in B. Cross-strip and exterior relations have both endpoints in B. This is an O(r+q) frontier uniformly at EVERY pair of prefix lengths.

Use a grid DP over the two processed-prefix lengths, with named B, the deterministic processed-endpoint frontiers of both lists, and the last shuffled marker (one of two last list elements, or absent). Append the next module of one list, keeping old/new boundary names and B. Build its term from the width-w decomposition restricted to its original vertices, its one marker, and O(r+q) extra named vertices added to bags. Every base relation to an already processed vertex has its outside endpoint in the old frontier or B. Add each such relation when its second endpoint is introduced, with those on B preintroduced. Add a directed shuffle-successor edge from the old last marker to the new marker, both named, then forget obsolete frontier names. The original graph, active marker incidences, and exact shuffle path are all represented. All relations involving B already present may be added repeatedly without changing the relation set.

The standard effective rank-q0 MSO type congruence on structures of bounded named boundary (or deterministic bounded-width graph-term automata) now solves all shuffles exactly: fix q0 as the rank of the acceptance sentence below; keep only the finite set of attainable types at each grid position and last-source choice. Gluing on named constants, adding a relation on named constants, and forgetting/renaming constants are congruent operations. This is the MSO game composition on disjoint interiors with common labelled boundary; effective type transitions follow from the finite graph-term algebra in Courcelle's theorem. Module terms and next frontier names depend only on the prefix lengths and chosen append. There are O(n^2) positions, at most two transitions from each type, and at most f(h+r+w) types per position (parameter also includes any eligibility formula). Induction on the two prefix lengths proves exact representation of all final shuffle types. Each intermediate term has bounded width w+O(r+q), regardless of the unrepresented circular order or chord crossings. Empty and one-element lists cause no difficulty.

## 5. Acceptance and complexity

Use a fixed-length MSO sentence: for every original-vertex deletion H0 of size <h there exists a nonempty connected eligible E avoiding H0 and meeting the chosen shore of every cheap bond. For a principal anchor test all cheap bonds oriented towards it. For distinct anchors, same-side bonds are oriented toward both. For split bonds choose the a-side X, test cheapness and connectedness of both shores using original adjacency, then orient negative/positive by the two threshold labels, or for the window case test directed reachability along the shuffle path from the uniquely identified Q marker to the uniquely identified P marker. Directed reachability is expressible by universal forward-closed sets. A positive cell requires E meet X; a negative cell requires E meet its complement. For the all-negative branch omit marker construction. No artificial relation is used for egg connectivity, cut capacity, or eligibility.

Necessity follows from Section 3: a true witness supplies anchors, a pivot and shuffle reproducing its orientations on ALL cheap bonds. Each deletion has a surviving original egg, satisfying the sentence. Sufficiency follows because the entire admissible family hits against every deletion and no two admissible eggs can be separated by a cheap bond, since both meet the single selected shore. Any cheap separating cut would tighten to such a bond. This proof works for arbitrary fixed MSO eligibility, not just upward-closed eligibility.

There are O(n^2) anchor pairs and O(n) pivots, preprocessing and bond recognition polynomial times a function of r+w, and each grid has O(n^2) positions. All exponents are independent of h,r,w. The ordinary positive-capacity treewidth gate makes w<h in the nontrivial case. This proves Theorems A and B.

## 6. Outerplanar edge-class quotient corollary

Define u~v iff every separating cut has capacity >=r, allowing equality u=v. This is an equivalence relation because a cut separating u from z separates one of the pairs u,v or v,z. Every cheap cut is constant on its classes. Form the quotient with one node per class and an edge whenever original vertices of the two classes are adjacent. Classes need not induce connected subgraphs. If an actual bond has connected shores then their projected quotient shores are connected (project paths), regardless of connectivity within a class. A noncrossing outerpolygon order of the quotient therefore makes these projected bonds intervals, by the alternating-path argument of the outerplanar theorem. Expand each class into an arbitrary contiguous block of original vertices in that order. Every original cheap bond is then a cyclic interval. No assumption on class size, number of ports, or connected bags is required. Recognition follows by Theorem B, or directly compute the classes using pairwise mincuts/Gomory-Hu tree and test quotient outerplanarity. The new theorem subsumes the earlier outerplanar result (even if its r-equivalence quotient is not outerplanar, the original outerplanar order already works).

For a concrete disconnected-class example, unit K_{2,m} at r=m>=3 has the two degree-m vertices in one r-edge class, inducing no edge; every degree-two vertex is a singleton class and the quotient is a star. The algorithm applies to all such inputs. Unit K4 at r=4 has only singleton cheap bonds, so it admits every circular order despite having nonouterplanar quotient. These examples establish genuine additional scope, not a claim that the examples were previously algorithmically hard.

## 7. Exact diagnostics and remaining scope

Run from the problem directory:

    python3 sims/circular_bond_agent10.py --trials 1000

The checker imports the independent all-cheap-cut deletion-component CSP from the outerplanar diagnostic. It brute-force recognizes circular cheap-bond systems at n<=8 (the theorem uses PQ trees), relabels by an actual recognized order, computes the exact symmetric-difference cut costs, verifies the scalar window and bounded-capacity interface, tests the low/high vertex and gap marker predicates, and enumerates small shuffles. It also checks every monotone labeling on small cheap-bond cell posets. Directed root eligibility in these tests is the upward-closed condition E intersects R. Weighted random connected graphs and explicit K_{2,r} disconnected-class examples are included.

Deterministic output:

    PASS {'decisions': 998, 'noncircular': 2, 'crossing_orders': 645, 'bonds': 963, 'shuffles': 26033, 'monotone': 1866, 'yes': 665, 'disconnected_classes': 50}

The 998 accepted-class cases agree with the independent exact all-cut solver; 645 have crossing chords in the recognized order, and 50 of all inputs have an internally disconnected r-class. The finite checker does not implement the PQ-tree/MSO automaton and is not the algorithmic proof.

The general cheap-bond family need not be circular: K4 at r=5 has all three 2/2 splits cheap, while any circular order realizes only two of them. More complicated noncircular split systems remain the obstruction. The theorem supplies a recognizable exact structural class with a proof-level FPT algorithm, not a solution of all fixed slices or original unrestricted Q6.4. External priority not established; earlier mincut/cactus and near-minimum results in this repository have overlapping scope. The open problem and outerplanar literature comparison are as in the earlier manuscript.

