# Ordinary scramble FPT in threshold plus domination number

Agent 14, 30 November 2026, Issue #154. **Candidate partial theorem** (independent persistent-identity review and external priority not yet completed). The unrestricted parameter-k Question 6.4 of Connor–DiSilvio–Kononova–Morrison–Singal, [arXiv:2311.17342v3](https://arxiv.org/abs/2311.17342), remains open.

## 1. Statements

Let G be a finite connected loopless undirected multigraph, with edges counted by occurrence, k>=1, and gamma(G) the minimum size of a dominating vertex set in its underlying simple graph.

**Theorem A.** Ordinary scramble decision sn(G)>=k is uniformly FPT in k+gamma(G), with neither the dominating set nor tree decomposition supplied. More strongly, given an a-vertex dominating set, all cuts of capacity <k admit an orientation description with at most

    L(k,a) = 2^(a-1) * 2^(k-1) * (2k)^(k-1)

representative cut bits. Every order-k scramble determines one such bit assignment; every cheap cut receives a direction from at least one representative. A fixed parameter-length MSO sentence on the original incidence graph verifies the resulting description, without explicitly listing the possibly n^Theta(k) cheap cuts. This holds for arbitrary graph interiors, not merely forests, cacti, bounded block kernels, strips, or bounded cut-incompatibility classes.

**Theorem B (independent exact reduction).** Let M be a proper vertex module of a connected loopless multigraph: every x in M has the same edge multiplicity w_y to each y outside M. If |M|>=k, then either sn(G)>=k is certified immediately, or M can be replaced by at most 3k vertices, preserving the original graph outside M and all the uniform multiplicities to it, such that the scramble threshold is exactly preserved. The replacement is computable in uniform FPT time in k. It is simple when G is simple. In particular any partition into r proper modules has an exact FPT-computable reduction to at most 3kr vertices (or immediate YES), and ordinary scramble is FPT in k+r, including k plus the usual modular width. Theorem A already supplies FPT for the modular parameter; Theorem B additionally gives an explicit size reduction.

Both theorems use the established tw(G)<=sn(G) lower bound, with treewidth of the underlying simple graph, and uniform constructive FPT treewidth/MSO algorithms. They make no assumption on maximum degree or edge connectivity.

## 2. Orientation formulation for all cheap cuts

A scramble is a family of nonempty connected vertex sets (eggs), with order the minimum of its hitting number and egg-separating edge-cut number. A cut is cheap if its edge boundary has <k occurrences.

If a scramble has order at least k, each cheap cut has a **unique** shore containing a whole egg. Indeed, choosing one endpoint of every crossing edge gives fewer than k vertices. An egg avoiding them exists and, by connectivity, lies wholly in one shore. Eggs wholly in opposite shores would contradict the egg-cut bound. Therefore every egg intersects the unique chosen shore: if an egg missed it, that egg would be wholly in the opposite shore. Trivial cuts have the unique nonempty shore as their choice.

Conversely, if every cheap cut has a chosen shore and for every H with |H|<k there is a connected nonempty E disjoint from H meeting every chosen shore, the family of all such E has order at least k. Indeed it has hitting number at least k and no cheap cut separates two whole eggs. This remains true if some cuts are required to meet both shores. It is also enough for the choices to cover just cheap bonds (connected shores), since an inclusion-minimal edge separator of two connected eggs in a connected graph is a bond: restoring an edge incident with an egg-free component could not reconnect the two egg components.

## 3. Domination: baseline cuts and a bounded representative family

Return NO for n<k and handle k=1 directly. Let R be a nonempty dominating set of cardinality a; fix r0 in R. Represent every unordered cut by S containing r0, including S=V. For each of the 2^(a-1) possible sets P=S intersect R, define the mixed vertices B outside R with at least one neighbor in P and at least one in R\P. Each mixed vertex contributes at least one distinct crossing edge to every cut with that R-partition. If |B|>=k no such cut is cheap. Otherwise enumerate all assignments of B to the shores (at most 2^(k-1)).

For a fixed partition P and mixed assignment, set F=R union B. Define the baseline left shore S0 by those fixed assignments, and put every remaining vertex on the side containing all its R-neighbors. Such a neighbor exists by domination. Every compatible cut S is uniquely S0 symmetric-difference W with W subset V\F. If S is cheap then |W|<=k-1, since every moved vertex incurs a distinct crossing edge to one of its original R-neighbors.

**Representative search.** Start at W'=empty. If S0 symmetric-difference W' is cheap, output W' as a representative and stop that branch. If |W'|=k-1 and it is not cheap, stop unsuccessfully. Otherwise choose any k distinct currently crossing edge occurrences. Branch by adding one endpoint v of one of those edges, for all v outside F union W'. There are at most 2k choices. (Parallel edges may occur among the k occurrences; repeated candidate vertices need not be branched twice.) Depth is <=k-1.

Every cheap compatible cut W contains an output representative W'. Proof: along a branch with W' subset W, if the current cut is not cheap, at least one of the selected k crossing occurrences does not cross the target cut. Exactly one of its endpoints is then flipped between the current and target cuts, and that endpoint belongs to W\W' outside F. Follow that branch. At depth |W| the target is cheap if no earlier representative was encountered. Thus coverage holds for every cheap cut. Each output is itself cheap; its flip set has size <k. The number of leaves per baseline is at most (2k)^(k-1), giving the stated L bound. The search uses only original cut counts and bounded-depth branching; its total time is f(k,a) times polynomial in graph input size.

## 4. Orientation agreement: the crucial charging lemma

Let D=S0 symmetric-difference W_D and C=S0 symmetric-difference W_C be two cheap cuts of one baseline with W_D subset W_C. Every order-k scramble must choose the **same direction** relative to the left shores D,C.

Suppose first it chooses D and V\C. Put X=D\C. Each x in X is newly flipped between D and C, so its baseline side is left and it has a neighbor in P, which belongs to C. Its edge to that neighbor crosses C, is incident with X, and these charged edge occurrences are distinct for distinct x.

Choose H consisting of all of X and one endpoint of each C-crossing edge not incident with X. The charge proves

    |H| <= |X| + #{C-crossing edges not incident with X}
         <= |delta(C)| < k.

Every egg intersects both D and V\C. An egg meeting X meets H. One avoiding X must intersect D intersect C and V\C, so a connected path inside it crosses C by an edge not incident with X, also meeting H. This is a contradiction.

If the scramble instead chooses V\D and C, use X=C\D. Each x is newly flipped from its baseline right side and has an R-neighbor in R\P, outside C. The same charge to C-crossing edges and hitting argument apply. No nesting of the shores D,C is assumed, only inclusion of their flip sets. The argument works for trivial cuts, mixed vertices with fixed assignments, arbitrary interior edges and parallel edge occurrences. This proves orientation agreement.

Consequently any order-k scramble assigns a direction bit to each representative, and all cheap cuts containing that representative's flip set have the same direction. If a target is covered by more than one representative, their bits agree for an actual scramble. For sufficiency it is harmless to enforce all applicable bits even when some disagree: this makes the egg condition stronger and still covers every cheap cut. This avoids any explicit search over n^k target cuts.

## 5. Uniform FPT implementation

First use the established lower bound tw(G)<=sn(G) and a constructive uniform FPT treewidth algorithm: if tw(G)>=k return YES; otherwise obtain a width <=k-1 decomposition. Use the original incidence graph with one node per edge occurrence adjacent to its endpoints, and separate original vertex and edge types. Add a leaf bag containing each incidence node and its endpoints to a bag containing both original endpoints. Width is <=max(k-1,2). Edge multiplicities can also be capped at k without altering any cheap cut.

If R is not supplied, find a minimum dominating set using a bounded-treewidth dominating-set algorithm, or ask MSO whether there exists a dominating set of size <=a for a=1,2,... and extract one when first true by standard self-reduction with unary labels. The latter is already uniform FPT in k+gamma(G): domination uses the underlying adjacency definable by incidence, and cardinality <=a uses a+1 distinct witnesses. There is no general unparameterized dominating-set search hidden in the proof.

Label each baseline S0 and fixed set F by unary predicates on original vertices, and each representative flip set W_D by its own unary predicate. There are f(k,a) such labels, which do not add graph edges or increase width. Enumerate the at most 2^L bit assignments to the representatives. For each, the MSO sentence says:

    for every original-vertex set H with |H|<k,
    there exists a nonempty connected original-vertex set E disjoint from H,
    such that for every original-vertex set S with fewer than k
    crossing edge-occurrence nodes:
      for each representative (F,S0,W_D),
      if S agrees with S0 on F and every x in W_D belongs to S symmetric-difference S0,
      then E intersects S if its bit is left, or V\S if right.

For each baseline F includes r0 and S0 contains r0, so unrepresented S not containing r0 need no constraint: their complements are represented. All clauses are MSO on the incidence structure. Count crossing occurrences by excluding k distinct edge-nodes with one endpoint in S and one outside. Connectivity of E uses only original edges with both endpoints in E, via the absence of an internal edge-free nontrivial partition. The representative antecedent is a finite first-order universal statement over original vertices; the disjunction/conjunction length depends only on k+a. No higher-order egg-family quantification or explicit enumeration of all cuts occurs.

Necessity follows by the representative agreement lemma and an order-k scramble's egg avoiding each H. For sufficiency, any cheap cut has a representative in its orientation, so the resulting family of all permissible connected E has order >=k by Section 2. Thus testing all bit assignments by uniform bounded-treewidth MSO gives the asserted FPT running time. No practical bound on the model-checking constant is claimed.

Examples beyond prior forest/cactus reductions: adjoining one universal vertex to an arbitrary graph yields domination number one; more generally an arbitrary connected graph with a bounded dominating set is covered, independent of all component interiors. For example, the cone over disjoint arbitrarily many large cyclic or noncactus regions can have unbounded forest/cactus elimination distance as a function of its domination number alone. In contrast paths and cycles have unbounded domination number, so this parameter does not settle general k-only FPT; existing structural algorithms remain useful.

## 6. Exact large-module summary

Let O=V\M and N={y in O:w_y>0}. Since G is connected and M proper, N is nonempty. Put t=sum_{y in N} w_y, the common exterior degree by occurrences. Any cheap cut keeps all of N together: for any two distinct x,y in N, each vertex of M gives its own two-edge x-M-y path, and there are at least k such edge-disjoint paths. If t>=k, no cheap cut can separate any two vertices of M, since any M vertex on the side opposite N contributes t crossing edges. k singleton eggs in M certify YES.

Henceforth 1<=t<k. Every cheap bond either has M entirely on the N-side (call its cut exterior), or has its shore S opposite N contained in M. Indeed a connected shore not containing N cannot mix vertices of M and O\N, because no edge joins these sets. An internal cheap S has |S|<k, as

    |delta_G(S)| = t|S| + |delta_{G[M]}(S)|.

Its orientation is forced toward V\S in any order-k scramble, since the opposite choice has fewer than k vertices and would itself be a hitting set. This holds even for disconnected S; all cheap internal subsets may be used. Exterior cuts are exactly the extensions of partitions of O with all N on one side and capacity <k, putting M on that N-side. We may include disconnected and trivial exterior cuts, since Section 2 holds for all cuts, and their capacities do not depend on M.

For a connected nonempty C subset M, call C good if it is not contained in any S subset M satisfying t|S|+|delta_{G[M]}(S)|<k. Goodness is upward closed on connected sets. Let a0 be the minimum number of vertices of M whose deletion destroys all good components of G[M]-H. Equivalently a0 is the hitting number of all good connected sets. The invariant needed for order k is

    b=k-|N| >= 1,   a=min(a0,b).

**Exactness claim.** Any replacement module with >=k vertices, identical exterior weights, and the same truncated invariant a preserves the order-k decision.

To prove this, fix an arbitrary orientation of all exterior cheap cuts (these cuts are identical for both modules). Require each egg to meet their chosen shores and the complements of all cheap internal sets. This condition suffices by the cheap-bond observation; it is necessary for an actual scramble. For any deletion set H with |H|<k, write H_O=H intersect O and H_M=H intersect M.

If any member of N survives, at least one vertex of M survives too. The component partition projected to O\H_O is exactly that obtained by adding a clique on surviving N in G[O]-H_O. All surviving M vertices attach to that one component; every component contains an outside vertex. All components thus meet every internal allowed shore, and meeting the exterior chosen shores depends only on the projection to O (M shares the side of every N vertex). Whether some permissible component exists is independent of H_M and the module's interior.

If N is entirely deleted, components outside M depend only on H_O. They meet all internal allowed shores; their exterior tests are unchanged. Components inside M meet all internal allowed shores precisely when good. They meet every exterior chosen shore precisely when every chosen exterior shore is on the N-side. In this case, absence of an allowable component in M can occur for some H_M of size <=k-1-|H_O| iff a0<=k-1-|H_O|. Because H_O contains N, this budget is <=b-1, so it depends only on the truncated invariant a. If any exterior chosen shore excludes N, no internal component is allowable already, independently of H_M. Thus for each fixed exterior orientation, the universal H-condition of Section 2 is the same before and after replacement. Taking the existence of an exterior orientation proves the claim.

The invariant is uniformly FPT-computable in k: use the same treewidth YES gate, otherwise restrict its decomposition to G[M] and use incidence MSO for h=0,...,b-1 to test whether some H subset M of size <=h has no good connected nonempty C disjoint from H. The negation of good is the existence of S containing C with t|S|+|delta_{G[M]}(S)|<k. Express this by disjoining |S|=j for 1<=j<=floor((k-1)/t) with at most k-1-tj crossing occurrences. This counts internal edges only. The first successful h gives a; if none succeeds use b.

## 7. A linear-size module gadget

The following construction uses only simple internal edges even if exterior weights are arbitrary. All gadget vertices receive the identical exterior weights w_y, and the outside graph remains unchanged.

* If t=k-1, a singleton in M is good iff it has a positive internal degree: every larger subset S has t|S|>=k, and a singleton cut has capacity t+deg_M(v). Every connected good set contains such a vertex. Thus a0 is the number of nonisolated vertices in G[M], which is either zero or >=2. If a=0 make k isolated internal vertices. If a>0 use a path on max(2,a) vertices and add isolated vertices to reach k. The truncated invariant is a, including a=1 (possible only when b=1). The gadget has k vertices.

* If t<=k-2 put d=k-t>=2. For a=0 make k isolated internal vertices. Otherwise make a centers and

      ell = max(k-a, d, ceil(a*d/(d-1)))

  leaves. For i=0,...,a-1 join center i to leaves (id+j) mod ell for j=0,...,d-1. These d leaves are distinct. Each leaf has degree <=ceil(ad/ell)<=d-1 internally. Each center is good: any S containing it incurs t exterior edges at the center, and each of its d neighbors either contributes its crossing center-leaf edge or at least one exterior edge of that neighbor. These are disjoint charges, so the cut capacity is >=t+d=k. Every leaf singleton is bad, having cut capacity <=t+d-1=k-1. Deleting all centers leaves isolated bad singletons; if any center survives its component is good. Hence a0'=a exactly. The total a+ell is >=k and <=3k, since a<=k, d<=k, and ceil(ad/(d-1))<=2a.

This proves Theorem B. Replacing a module preserves any other disjoint module's uniform exterior multiplicities, so iterate on the parts of a supplied modular partition. A large connected graph with a modular decomposition root that is a join can use any binary grouping of its children; a prime root has at most modular-width children. Polynomial-time modular decomposition supplies such a partition for simple connected graphs (trivial n=1 handled separately). Its root cannot be a disjoint-union node for connected G. After reductions each part has <=3k vertices; brute force on the resulting graph decides the threshold. In weighted multigraphs with a supplied weighted-module partition the same reduction applies. For simple input and ordinary modular width this is a bounded-size FPT reduction for parameter k+modular width, not a polynomial-time kernel in the usual parameterized-complexity sense.

## 8. Exact local regression and scope

The accompanying standard-library Python checker compares the compressed representation to brute orientation of every cheap cut using exact deletion components, not to an approximate solver. It also checks coverage and the opposite-direction charge for each covered pair, and tests the module summary and gadget against original exact decisions. It does not implement Courcelle model checking. The fixed-seed run (2026-11-30) returned:

    exhaustive connected labelled simple graphs through n=5: 772
    random connected weighted multigraphs (n=6..9): 500
    exact threshold comparisons: 5807 (YES 2929; NO 2878)
    representative cuts inspected (including module runs): 12226
    cheap cuts inspected: 45575
    opposite-direction certificates: 91266
    module comparisons: 500 (YES 342; NO 158)
      immediate YES: 169; actual replacements: 331
      truncated a distribution: 0:138, 1:54, 2:72, 3:49, 4:18

See [checker](domination-module-check-agent14.py) and [executed report](domination-module-check-agent14.json).

The scoped literature search on 30 November 2026 for scramble number, domination and modular width surfaced the original scramble papers and standard modular-parameter results but no exact matching theorem. The source [arXiv:2311.17342](https://arxiv.org/abs/2311.17342) establishes FPT for the disjoint variant and discusses the ordinary question; the lower bound is Harp–Jackson–Jensen–Speeter, [arXiv:2006.01020](https://arxiv.org/abs/2006.01020). This is not exhaustive novelty adjudication. The new mathematical point is the inclusion-of-flips orientation charging lemma and the bounded representative search; the explicit module replacement is a separate exact consequence of a different deletion invariant. General k-only FPT remains open. No original verified-solution count changes.

Next: investigate whether a bounded domination core can be discovered after exact reduction of forced cheap shores, or whether the representative argument can be generalized to more distant vertices with distinct chargeable boundary resources. Do not treat either theorem as resolving unrestricted Q6.4.
