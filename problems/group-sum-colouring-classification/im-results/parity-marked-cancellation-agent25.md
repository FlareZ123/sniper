# Parity-marked chromatic specialization: exact block criterion, ubiquitous cancellation, and counting complexity

Agent25, 2026-12-06. Author-level analytic companion to group-specific sum-colouring detection, Issue #4085. Independent review and scoped novelty assessment pending; no new original open-problem count. In particular P3.5's priority HOLD is unchanged.

## 1. Exact signed count and the question

Let G be a finite simple connected graph, h=2m an even positive integer, and let S be an even-cardinality subset of V(G). Give m colours sign +1 and m colours sign -1. Define Z_S(G;h) as the sum over proper h-colourings c of the product of signs of c(v), v in S. Write E_G=Z_V(G;h) for even-order G. Inclusion-exclusion over equal-colour edges yields

    Z_S(G;h) = sum_{F subset E: each component C of (V,F) has |C intersect S| even}
                         (-1)^|F| h^k(F).                         (1)

Indeed a component with an odd number of marked vertices has sign-sum zero, and an even one has sign-sum h. For connected nonbipartite G the earlier incidence theorem (group-specific-incidence-counts-agent25.md, exact 94a088270b474d6aaf887c2bfee2b6b5eaaa52ee) gives L_H(G)=h^(e-n)[P_G(h)+(d-1)E_G(h)], where H has order h and d=|H[2]|. Thus a fixed even-order nonbipartite graph distinguishes equal-order groups of different 2-ranks iff E_G(h) != 0. Odd-order graphs never distinguish. The nonvanishing problem is not automatic even when h>=chi(G). We establish a local block criterion, infinite families realizing cancellation at EVERY even h>=4, and exact counting-complexity classification.

## 2. Block factorization and broad noncancellation class

A block here is a maximal 2-connected subgraph, with bridges counted as K2 blocks. In a connected graph with at least two vertices let B range over all blocks. For v in B, let T_{B,v} be the component containing v after deleting all edges of B from G. These form a disjoint partition of V(G): otherwise a path outside B between two of its vertices would enlarge its block (equivalently, the block-cut incidence graph is a tree). Define S_B to consist of those v for which |T_{B,v} intersect S| is odd. Each |S_B| is even, by partition and the global evenness assumption.

**Theorem 1 (exact factorization).**
For b blocks,

    Z_S(G;h) = h^(1-b) product_B Z_{S_B}(B;h).                  (2)

Proof: fix the colour of an articulation vertex in a rooted branch (or one of the block vertices). With p marks excluding that vertex, the conditional signed sum is constant within each sign class by colour permutations; under a colour permutation interchanging signs it changes by (-1)^p. Hence it is a constant times the root colour's sign raised to p. If the root is itself marked, its exponent is added. Remove a leaf block B meeting the rest at r. Its conditional contribution excluding r's mark is C times sign(c(r))^p, p the parity of marks in B minus r. Mark r in the isolated block iff p is odd: then its full even-marked sum is hC. The remaining graph receives the removed marks' parity at r; its total parity stays even. Iterate, and use the definitions of T_{B,v} to identify the resulting marks. This gives one division by h per removed block. The single-vertex case is Z_empty=h. Thus (2), and nonzero iff every factor nonzero. No sign homogeneity of blocks is assumed.

**Theorem 2 (noncancellation).** If h>=4 is even, and each block is bipartite, a complete graph on at most h vertices, an odd cycle, or has chromatic linear coefficient not divisible by h, then Z_S(G;h) != 0 for every even S.

For any connected graph B, (1) shows Z_S(B;h)/h congruent to [x]P_B(x) modulo h: the connected spanning subgraphs are all admissible and all other terms have a further factor h. In particular for connected bipartite B, this quotient is odd at even h, since P_B(2)=2 and evaluating its integer polynomial gives [x]P_B(x) odd. For a clique K_k, write t=|S| even. Proper colours are injective, so

    Z_S(K_k;h) = t! (-1)^(t/2) binom(m,t/2) (h-t)_(k-t),

where (a)_j is the falling factorial. This follows by choosing the colours on S using the coefficient of z^t in (1+z)^m(1-z)^m. The value is nonzero for h>=k. For a cycle C_l label each edge with the running parity of marked vertices encountered in a traversal. Let a,b count the edges of parity 0,1, so a+b=l. Deleting k>=2 edges makes all components even-marked exactly when the deleted edges have the same running parity. The uncut cycle and l single-edge deletions are always admissible. Sum (1) to obtain the exact formula

    Z_S(C_l;h)=(-1)^l [(1-h)^a+(1-h)^b+h-2].                   (3)

Put q=h-1>=3. For even l>=4, the powers have the same sign and absolute sum exceeds q-1 (at least one exponent >=2). For odd l>=3, their signs are opposite, and the difference in magnitudes is at least q(q-1) if both exponents positive, or q^l-1 otherwise. Thus neither can cancel h-2. The remaining divisibility criterion follows from the congruence. Apply (2).

This covers all graphs with clique or cycle blocks (including arbitrary parity transfer across cut vertices), and arbitrary bipartite blocks mixed with those nonbipartite blocks. It also implies that every graph's exceptional palette orders must divide the absolute nonzero chromatic linear coefficient of some block. In particular fixed connected G has only finitely many exceptional positive even h. This is stronger than just testing its own global coefficient.

## 3. Cancellation at every even palette, with O(sqrt(h)) vertices

**Theorem 3.** For every even integer H>=4 there is a connected, nonbipartite, even-order graph G with chi(G)<=H, |V(G)|<=4 floor(sqrt(H+1))+2, such that E_G(H)=0. Thus at every H divisible by four where different 2-ranks exist, there are genuine admissible graphs that cannot distinguish them. The cancellation need not be the trivial zero of the ordinary chromatic polynomial.

Take integers r,s>=1, 0<=t<=min(r,s), k=r+s-t>=2. Use a core clique C of size k and subsets U,V of sizes r,s with U union V=C and |U intersect V|=t. For every edge of a spanning tree of C attach a new vertex adjacent exactly to its two endpoints (there are k-1 such vertices). Add a pendant vertex adjacent to one core vertex. Finally add adjacent vertices x,y; x is joined to all U and y to all V, with no other new edges. This is simple, connected, nonbipartite (a core edge and its new common neighbour make a triangle), has 2k+2 vertices, and is colourable with at most k+2 colours.

For arbitrary even h=2m, condition on the core's distinct colours. Summing a common-neighbour vertex's sign gives minus the sum of its endpoints' signs, since the total palette sign is zero. Consequently any unequal signs along the spanning tree kill the term. In surviving assignments all core signs are one sign sigma. The k-1 common neighbours give (-2 sigma)^(k-1), the pendant gives -sigma, the core contributes sigma^k; together their contribution is (-1)^k 2^(k-1). The available colours at x and y have sign sums -r sigma and -s sigma. To require distinct colours subtract the contribution of the equal choices: there are h-k of them, since the excluded union is C, and each squared sign is 1. Thus their combined signed sum is rs+k-h. There are exactly 2(m)_k surviving core assignments, interpreted as zero if k>m. We get the exact polynomial identity

    E_G(h)=(-1)^k 2^k (h/2)_k (rs+k-h).                       (4)

Choose a=floor(sqrt(H+1)), b=ceil((H+1)/a), t=ab-(H+1), r=a-1, s=b-1. Then 0<=t<=a-1<=s, rs+k=ab-1-t=H, and b<=a+2 because H+1<(a+1)^2 is integral. Hence k<=2a. For H>=16 even, 2a<=H/2 (check H=16, then a<=sqrt(H+1)<=H/4+1/2 and the integer threshold follows, or square H/4 for H>=18). Explicit H=4,6,8,10,12,14 give k=2,3,4,4,4,6 respectively. Thus k<=H/2, so the falling factorial is nonzero at H and k+2<=H. This proves the claimed nontrivial root and order bound. The graph at H=4 has only six vertices and chi=3; the factor gives the admissible cancellation already observed in a direct atlas search.

The special choice U=V=C yields the simpler quadratic roots H=k(k+1); for k congruent 0 or 3 modulo 4 these are actual group-detection orders divisible by four, and grow quadratically in graph order. No claim is made that the displayed vertex bound is optimal. A lower bound follows from (2) and the standard monotonic chromatic linear coefficient bound (or NBC tree count) |[x]P_B|<= (|B|-1)!; cancellation requires H dividing such a coefficient. In particular the minimum order grows at least on the log H / log log H scale, while the construction gives O(sqrt(H)). The gap is open.

## 4. Exact complexity even with guaranteed admissibility

**Theorem 4.** For every FIXED even h>=4, deciding E_G(h)=0 is C_=P-complete under polynomial-time many-one reductions, already on connected simple even-order graphs satisfying chi(G)=h. Here C_=P is the class of languages expressible as equality of two #P functions (equivalently zero of a GapP function). Hence for fixed equal-order Abelian groups with distinct 2-ranks, equality of all-label proper group-sum labelling counts on connected nonbipartite even-order h-colourable input graphs is C_=P-complete, and inequality is coC_=P-complete. This is unconditional; no claim that these classes differ from P is needed.

Membership: Z_V is the difference of the two #P counts of proper h-colourings with sign product +1 or -1. The input-domain restrictions can be enforced by the reduction; on unrestricted input the zero test is still in C_=P.

Hardness reduces equality of the numbers of satisfying assignments of two CNF formulas phi(X), psi(Y) with disjoint variables. This is C_=P-complete: the standard parsimonious Cook-Levin encoding of accepting nondeterministic polynomial-time computations as Boolean CNF yields the two #P functions as these two counts. We build a single graph with signed count equal to a known nonzero multiplier of their difference.

First make a CNF F with a new selector variable z. For each clause C of phi use (not z OR C); for each clause D of psi use (z OR D). Add (not z OR not y) for each y in Y and (z OR not x) for each x in X. Exactly #phi satisfying assignments have z=true and exactly #psi have z=false, because the unused branch's variables are forced false. Empty clauses, unused variables and empty variable sets are allowed.

Construct a graph with a specified marked set S. Its palette is K_h with named vertices p_1,...,p_m,n_1,...,n_m. A vertex of list L is joined to precisely the palette vertices not in L: after a colouring of the palette, it may use exactly the actual colours at vertices in L. We force the p colours to have a common sign using one marked vertex adjacent exactly to p_1 and p_i for each i=2,...,m. Its signed sum is -sign(p_1)-sign(p_i); this vanishes unless both signs agree, in which case it equals -2 sigma. For each surviving palette assignment the n colours have the opposite sign, since the h colours are all distinct. There are exactly 2(m!)^2 surviving palette assignments.

Let a=p_1, b=n_1, c=n_2 (c exists for h>=4). For every variable v of F create a pair v^+,v^- with list {a,c}, joined by an edge. Their colours must be opposite within the two-element list. Declare v true exactly when v^+ uses colour a, so a literal is true iff its corresponding pair vertex uses a. These pairs give exactly one colouring per Boolean assignment after fixing palette colours.

For each clause C add one marked tester with list {a,b} and edges to its literal vertices. Literal vertices never use b. If C is true, at least one uses a and the tester must use b, contributing -sigma. If C is false, none uses a and the tester has both a and b available, contributing sigma-sigma=0. This implements the Boolean OR with exact signed multiplicity, not the number of true literals. The testers are independent of one another.

Mark the selector vertex z^+, giving sigma when z true and -sigma when false. All other variable vertices are unmarked. Mark exactly the m-1 sign-forcing vertices and all clause testers as specified. If their total number together with z^+ is odd, also mark p_1, to make |S| even. No other vertices are marked. If F has C_0 clauses, then for a surviving palette and satisfying assignment the full signed contribution, after auxiliary summation, is

    (-2)^(m-1) (-1)^C_0 times (+1 if z true else -1),

because the total exponent of sigma is even by the choice of S. Consequently

    Z_S(G_0;h)=2(m!)^2 (-2)^(m-1)(-1)^C_0 (#phi-#psi).          (5)

Convert this marked specialization to the required all-marked graph G: attach one fresh pendant leaf to every unmarked vertex of G_0. In an all-marked proper colouring, the parent and its new leaf contribute sign(parent) times the allowed leaf sign sum -sign(parent), exactly -1, independently of colour. Thus E_G(h)=(-1)^(|V(G_0)|-|S|) Z_S(G_0;h). Its order is even, because |S| is even. The graph is connected: the palette is connected, each variable/tester has at least h-2 palette neighbours, each forcing vertex has two, and each new leaf has its parent. The graph contains K_h and hence is nonbipartite. Importantly it is always h-colourable, even when both input formulas are unsatisfiable: assign the palette all colours, choose any Boolean assignment for the pairs, choose colour b for every clause tester, choose any available colour at each forcing vertex, and extend to leaves. None of these requires a satisfying Boolean assignment. Thus chi(G)=h exactly. All lists have constant size, the number of vertices and edges is polynomial (linear in variables, literal occurrences and clauses for fixed h), and all graphs are simple (duplicate edges are ignored). Formula (5) with the nonzero multiplier proves hardness. The reduction also handles the case of equal zero counts without relying on uncolourability.

In the group-detection application, the common h^(e-n) factor is nonzero and the distinct d values make equal counts equivalent to E_G=0. For every h divisible by four at least two such groups exist (cyclic 2-primary component versus one split into two). No claim for h=2 mod 4 where d is fixed by order. The proof uses all edge labels, not the nowhere-zero variant.

## 5. Exact NBC tree transform for arbitrary marked sets

Fix a total order on edges. For a spanning tree T, an edge of G outside T is externally active if it is smaller than every edge of its fundamental T-path; a tree edge is internally active if it is smallest in the fundamental cut. Let I_even(T,S) be the number of internally active edges whose removal splits T into two even-marked parts. Then

    Z_S(G;h)=(-1)^(n-1) h sum_{T: no externally active edges}
                                  (1-h)^I_even(T,S).          (6)

Here the sum is over spanning trees, and (6) is valid as a polynomial identity by (1).

Self-contained proof: in the sum (1), whenever an edge e has endpoints connected by a path of F-edges all larger than e, choose the largest such e and toggle its membership. This preserves all components and the mark condition, reverses the sign, and preserves the chosen edge (larger candidates cannot use e; the criterion for e itself is unchanged). The uncancelled sets are precisely the forests with no broken circuit. For such a forest F, greedily add edges in increasing order whenever they connect distinct components. This yields a spanning tree T with no external activity: if some outside edge f were smallest on its T-path, then every path edge missing from F would be processed after f; the algorithm would have added f, unless the whole path was already in F, which would violate its no-broken-circuit condition. Every added tree edge e must be internally active: a smaller non-tree edge crossing its fundamental cut could not have been skipped before e was added. Conversely any subset F=T minus D of a no-external-activity T, with D a subset of its internally active edges, is no-broken-circuit and greedily extends to T. Indeed if the first added non-T edge f existed, its T-path would contain a missing tree edge e>f, since all earlier missing T-edges must have been added. That contradicts internal activity of e. Therefore these intervals partition the uncancelled forests. Deleting D yields even-marked components iff every edge of D has an even-marked fundamental cut: necessity by union of components, sufficiency by rooting T and subtracting the even deleted descendant subtrees from each component. The admissible choices are thus exactly subsets of I_even. For D of size j the sign times monomial is (-1)^(n-1-j) h^(j+1). Summing over D gives (6).

This provides a positive-integer coefficient polynomial in y=1-h after removing the overall sign and h, and a different exact obstruction: at a root h, h-1 divides its constant coefficient after removing any initial zero coefficients. It also gives a direct independent way to compute the specialization by spanning trees; no assertion that this makes the #P-hard problem polynomial time.

## 6. Evidence, literature, remaining questions

The standalone checker checks (2),(3),(6) against the independent signed two-palette subset convolution, every connected atlas graph on up to seven vertices for all even marks and h=4,6,8; (6) tested through five vertices. It tests (4) literally on small constructed graphs and checks the all-even parameters through H=10000. It builds the CNF graphs and evaluates actual proper colourings by generic exact colour elimination on 53 pairs, including unsatisfiable and empty cases. Local PASS: 175710 block identities; 10413 bipartite noncancellations; 395 NBC profiles; 372 cycle formulas; 4999 root parameter sets; 26 literal root evaluations; 53 CNF reductions. The analytic proofs are independent of these diagnostics.

The primary mathematical ingredient (1) is the marked analogue of Stanley, "A symmetric function generalization of the chromatic polynomial of a graph", Adv. Math. 111 (1995), 166-194, power-sum/broken-circuit expansion (DOI 10.1006/aima.1995.1020); the spanning-tree activity decomposition is standard Tutte theory, with the exact parity filter proved above. A bounded literature screen on 2026-12-06 for chromatic symmetric function signed alphabet/even power-sum specialization/even-block roots found general weighted and NBC expansions, not the specific cancellation family or C_=P reduction. This is not a priority guarantee. The original Anholcer-Cichacz P3.5 is still HOLD/likely prior-implied by its own paper; the present results are distinct companions. Ask two nonauthor reviewers to independently reconstruct the complexity reduction and local block factors. Next obligations: optimize the minimal order for cancellation (log H/log log H versus sqrt H), classify bounded-degree cancellation, and seek a fixed low-chromatic-number or bounded-degree complexity refinement.
