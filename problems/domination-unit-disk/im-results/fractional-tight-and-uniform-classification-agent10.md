# Oboudi's shifted unit-disk problem: exact classification for fractional-tight and uniform-neighborhood graphs

Agent 10, 30 November 2026. **Partial solution to the original unrestricted graph problem**, with complete structural characterizations in two broad subclasses. Independent review and scoped priority required. No original-problem count increment.

## Source and target

M. R. Oboudi, "On the roots of domination polynomial of graphs", Discrete Applied Mathematics 205 (2016), 126–131, p.128, Problem 1, asks to characterize all graphs whose domination roots lie in the closed disk |z+1| <= 1. DOI 10.1016/j.dam.2015.12.010; author-uploaded text https://www.researchgate.net/publication/290211077_On_the_roots_of_domination_polynomial_of_graphs (Problem 1 after Remark 1). This is distinct from the real-rootedness conjecture in the same paper and the integer-root classification. Scoped searches on 30 Nov 2026 found the original question and known complete-graph/corona examples, but no general shifted-unit-disk classification. The results here do not claim a full unrestricted solution.

All graphs finite simple, possibly disconnected, with at least one vertex. Empty graph satisfies all vacuous variants. Write D(G,x)=sum d_k x^k, gamma=min{k:d_k>0}, and P(y)=D(G,y-1). Let H be the clutter of distinct inclusion-minimal closed neighborhoods N[v]. Every vertex is in some member of H: choose minimal N[u] contained in N[v], so u is in N[v] and hence v is in N[u] by symmetry. A set dominates iff it meets every member of H.

## 1. Universal algebraic and counting necessary conditions

**Lemma 1.** If the domination roots all lie in |z+1|<=1, then all roots of P lie on the unit circle, P is a product of cyclotomic polynomials, and

    P(y)=(-1)^gamma y^n P(1/y),
    2 d_(gamma+1)=(n-gamma)d_gamma.                    (1)

Here d_(gamma+1)=0 if gamma=n.

Proof. The monic integer polynomial P has odd nonzero constant D(G,-1). For self-contained parity: count modulo two the ordered pairs (A,B) with B disjoint from N[A]. For fixed A there are 2^(n-|N[A]|) choices, odd precisely when A dominates. Swapping A,B preserves the condition, and the only fixed pair is (empty,empty), since closed neighborhoods include the vertices themselves. Thus the number of dominating sets is odd, and so is D(G,-1). If all |roots(P)|<=1, their absolute product is the absolute value of a nonzero integer; necessarily it is one and each root has modulus one. Kronecker's theorem then gives cyclotomic factors. (Alternatively the reciprocal identity follows directly by conjugation and unit modulus.) Since P has real coefficients, y^n P(1/y) has the same root multiset and is a constant multiple; expand near y=1 where P(1+x)=d_gamma x^gamma+d_(gamma+1)x^(gamma+1)+... . The sign is (-1)^gamma. More explicitly

    D(G,x)=(-1)^gamma (1+x)^n D(G,-x/(1+x))
          = x^gamma [d_gamma(1+x)^(n-gamma)
                     - d_(gamma+1)x(1+x)^(n-gamma-1)+...].

Comparing coefficients yields (1). If gamma=n, G is edgeless and the equality is immediate.

Let m=delta(G)+1 and q be the number of distinct size-m closed neighborhoods. Inclusion-exclusion gives

    P(y)=sum_(A subset V) (-1)^|A| y^(n-|N[A]|)
        = y^n - q y^(n-m) + lower terms.

In the second formula use the clutter H: union of distinct members of size >=m has size >m. Hence Newton's identities for roots w_j of P give sum w_j^k=0 for 1<=k<m and sum w_j^m=mq. Unit modulus implies

    mq<=n.                                                (2)

Equality iff every w_j^m=1, by equality in the triangle inequality. If q=n/m, the first m power sums moreover give equal multiplicities for all m-th roots of unity by discrete Fourier inversion; hence P(y)=(y^m-1)^(n/m).

Also gamma<=n/m: summing |1+w_j+...+w_j^(m-1)|^2 over the roots gives mn because all lower nonzero power sums vanish. The gamma roots at 1 alone contribute gamma*m^2. Equality forces all other w_j to be nontrivial m-th roots of unity (zeros of the displayed geometric sum); again P=(y^m-1)^(n/m).

## 2. Complete classification with zero fractional-domination integrality gap

Let gamma_f be the minimum sum of fractional domination weights on vertices, nonnegative, with sum over each N[v] >=1. By finite linear programming duality it is the maximum sum of nonnegative weights lambda_v on closed neighborhoods with load

    L(u)=sum_(v:u in N[v]) lambda_v <=1

at each vertex u. Always gamma_f<=gamma.

**Theorem 2.** Suppose gamma_f=gamma. Then the following are equivalent:

(a) all domination roots lie in the shifted closed unit disk;
(b) 2 d_(gamma+1)=(n-gamma)d_gamma;
(c) the distinct inclusion-minimal closed neighborhoods form a partition of V.

In this case D(G,x)=product_(E in H) ((1+x)^|E|-1). Conversely every graph with (c) has gamma_f=gamma=|H|.

Proof. The implication (a)->(b) is Lemma 1. Fix an optimal fractional packing lambda of total weight gamma. For a minimum dominating set S,

    gamma >= sum_(u in S)L(u)
          = sum_v lambda_v |S intersect N[v]|
          >= sum_v lambda_v = gamma.

Consequently every selected vertex has load one and every positive-weight neighborhood contains precisely one element of S.

For any dominating T of size gamma+1, call u in T removable if T-u still dominates. There are at most two removable vertices. Indeed, suppose at least three. Every positive-weight neighborhood E intersects T in at least one point. If it intersects T in k>=2 points, the equality |(T-u) intersect E|=1 for every removable u forces k=2 and every removable u in E, impossible with three. Hence every positive-weight neighborhood meets T exactly once. A removable u then belongs to none of these neighborhoods, since deleting it cannot empty one. But T-v is a minimum dominating set for a different removable v, so u in T-v must have load one. Contradiction.

Double-count (S,T) with S minimum dominating, T=S plus one vertex. There are (n-gamma)d_gamma such pairs, at most 2d_(gamma+1). In (b) equality therefore forces every (gamma+1)-vertex dominating set to have exactly two removable vertices. If gamma=n, the graph is edgeless and (c) already holds; henceforth gamma<n.

Fix a minimum S. For each x outside S, T=S+x has x removable, so exactly one other removable y in S. Replacing y by x yields another minimum set. Both meet every positive-weight neighborhood exactly once; therefore x and y belong to precisely the same positive-weight neighborhoods. Every vertex has load one (it is selected in some minimum set, by these replacements), so this incidence pattern is nonempty for every vertex. Partition vertices by equality of their incidence patterns on positive-weight neighborhoods. The chosen S has exactly one representative per class: it has at least one because every x outside swaps with some y; it has at most one because two vertices in the same class share a positive-weight neighborhood.

Each positive-weight neighborhood is exactly one class. It meets S in exactly one vertex y, contains all of y's class by identical incidence, and cannot contain any other class, since that class also has a representative in S. Conversely every class is a positive-weight neighborhood, since its vertices have load one. Any dominating set must thus meet every class. Every choice of one vertex per class is a minimum dominating set: start with S and swap each desired representative in; the unique removable old member must belong to its own incidence class by the preceding argument, applicable to every minimum set. Hence the dominating sets are exactly the sets meeting all classes. Every member of H must contain an entire class, for otherwise choosing one vertex outside that member from each class gives a dominating set disjoint from it. Since the classes themselves are closed neighborhoods, inclusion-minimality shows H is exactly the class partition. This proves (b)->(c).

If (c), each dominating set chooses a nonempty subset of each disjoint block, giving the displayed product. Each factor has roots x=w-1 with w a root of unity, proving (a). Choose one vertex from each block for integral domination, and weight one on one representative neighborhood of each block for dual fractional packing. This gives gamma_f=gamma=number of blocks. QED.

The key hypothesis is equality of the LP optimum with the integer optimum, not integrality of the whole polytope. In particular this covers all graphs with gamma=rho, where rho is the maximum number of pairwise disjoint closed neighborhoods. It covers strongly chordal graphs by Farber's domination-packing theorem; see Rubalcaba–Schneider–Slater, "A survey on graphs which have equal domination and closed neighborhood packing numbers", AKCE J. Graphs Comb. 3 (2006), 93–114. No external theorem is needed for forests: root each tree, repeatedly choose a deepest still-undominated vertex v and add its parent to a dominating set (choose v itself at depth zero), recording v as a packing witness. A later witness w has depth no larger than v. If dist(v,w)<=2, w is v, its parent, grandparent, or sibling, all covered by the previously chosen parent. Thus witnesses have pairwise disjoint closed neighborhoods, and at termination the two sets have equal size. The reverse gamma>=rho is immediate.

**Corollary 3 (complete forest classification).** A forest has all domination roots in the shifted disk iff each nontrivial component is a corona T o K1 (one private leaf at every vertex of a tree T), with arbitrary isolated vertices. Equivalently a connected tree is K1 or such a corona. Indeed by Theorem 2 its minimal neighborhoods partition. In a tree, a minimal closed neighborhood N[v] of size >=3 cannot be a block in that partition: v has two neighbors a,b, which belong to the same block N[v]. Since N[a] contains some minimal block and meets that block at a, the block it contains must be N[v] or another disjoint block; a disjoint block cannot be contained in N[a], because every vertex of N[a] other than a and v is a neighbor of a and has no neighbor in N[v] besides a. More directly, partition implies every vertex w is in some block E_w, which is contained in N[w]: take a minimal N[u] contained in N[w]; symmetry implies w in N[u], so N[u]=E_w. Consequently for every a in a block E, E subset N[a], so E induces a clique. Trees have clique sizes <=2. Blocks of size one are isolated (N[u]={u}); a size-two closed neighborhood consists of a leaf and its neighbor, and disjoint such blocks partition every nontrivial component. The product is x^t[x(x+2)]^s, where t is the number of isolated vertices and s the number of leaf blocks.

The same general observation proves that a partition of minimal closed neighborhoods always partitions the graph into cliques, each having at least one vertex with no neighbors outside that clique. Conversely such a clique partition forces H to consist exactly of its blocks. Thus Theorem 2 has a purely graph-structural description: take disjoint complete graphs and add arbitrary cross edges only between vertices that are not designated private representatives of their blocks. The word "private" here means no outside neighbor, not necessarily degree one.

## 3. Complete uniform-neighborhood classification; regular and dense graphs

**Theorem 4.** If all distinct inclusion-minimal closed neighborhoods of G have one common size m, then the shifted unit-disk property holds iff they form a partition. This does not require the LP hypothesis.

Proof. These q sets cover all n vertices, so mq>=n. Every closed neighborhood contains a minimal one and at least one has size m, so m=delta+1 and q is the q of (2). The disk property gives mq<=n; equality plus coverage means the q sets are pairwise disjoint. Conversely use the product formula. In particular every connected regular graph with the disk property is complete: all closed neighborhoods of a regular graph have equal size, and a private representative's block is a clique of size degree+1, so every vertex of the block already has full degree inside. No cross edges are possible. A regular graph, disconnected, has the property exactly when it is a disjoint union of equal-size cliques.

**Dense graphs.** If delta+1>n/2 and G has the disk property, then G is complete. Indeed P has no terms of degrees n-1 through n-m+1, where m=delta+1. Reciprocity in (1) gives no terms of degrees 1 through m-1 either. Since m>n/2 these ranges exhaust all intermediate degrees, so P=y^n±1, and P(1)=0 forces y^n-1. Thus q>0 at degree n-m implies m=n and G complete. At the boundary n=2m, the same argument gives P=y^(2m)-q y^m+c, c=±1; evaluation at1 forces q=2,c=1 (q>0). Hence precisely D-equivalence to two disjoint m-cliques characterizes the disk property under the boundary minimum-degree assumption. This does not assert that the two minimum neighborhoods are disjoint.

**Complete multipartite graphs.** Excluding the independent graph, a complete multipartite graph is in the disk class iff it is complete. If its largest part has size a>1, there are a distinct min-size neighborhoods in that part, each of size n-a+1. Equation (2) fails because a(n-a+1)-n=(a-1)(n-a)>0 for at least two nonempty parts.

**Sparse near-regular obstruction.** If a graph has girth at least five, min degree delta>=3 and max degree Delta<=2delta-2, it cannot have the disk property. All closed neighborhoods are inclusion-minimal and distinct: a proper containment N[u] subset N[v] would force a triangle since u has another neighbor besides v. Pairwise intersections of distinct N have size at most two (adjacent vertices share only their endpoints; nonadjacent vertices have at most one common neighbor). Thus unions of two or more neighborhoods have size >=2(delta+1)-2=2delta>Delta+1. For k=delta+1,...,Delta+1 the coefficient of y^(n-k) is exactly minus the number n_(k-1) of degree-(k-1) vertices, and all lower nonleading gaps are zero. Since Delta+1<2(delta+1), Newton's identities give sum w_j^k=k n_(k-1) for every such k. Unit modulus would imply n_(k-1)<=n/k. Summing contradicts sum_{k=delta+1}^{2delta-1}1/k<1. For girth>=5, min degree 2 and max degree 3, use q3=n_2 and q4=n_3-e_22 (e_22 counts edges between degree-two vertices): the only two-neighborhood unions of size four are adjacent degree-two pairs, with no triples of that size. Newton gives 3n_2<=n and 4(n_3-e_22)<=n. But e_22<=n_2, hence 4(n_3-e_22)>=4(n-2n_2)>=4n/3, contradiction. This includes all leafless subcubic girth>=5 graphs.

## 4. Why these subclasses do not settle the unrestricted original problem

There is a six-vertex counterexample to the structural partition claim without either hypothesis. Take the join of an edge plus two isolated vertices (A of size four) and two isolated vertices (B of size two), i.e. K_(4,2) with one extra edge within the part of size four. Dominating sets meeting both parts always dominate; sets entirely in A or B must dominate the induced part. Consequently with y=1+x,

    P(y)=(y^4-1)(y^2-1)+(y-1)^2(y^2-1)+(y-1)^2
        = y^6-2y^3+1=(y^3-1)^2.

Its distinct minimal neighborhoods include the two size-three neighborhoods of the isolated-in-A vertices, which overlap in B; larger minimal neighborhoods also occur. It is not in the fractional-tight class, by Theorem 2. Uniform clique blow-up of each vertex by t twins replaces y by y^t, preserving the disk property and nonpartition structure. Hence infinitely many connected counterexamples to an unrestricted partition characterization.

The more flexible conjecture that every disk graph is D-equivalent to a disjoint union of complete graphs is consistent with the exact atlas search through order seven and weighted clique blow-up checks through base order seven. It is **not proved** here. Indeed mere cyclotomic factorization plus the Kruskal-Katona inequalities for a simplicial-complex f-vector does not prove it: for example (y^2-1)^3(y^3+1) yields a nonnegative shifted face-count vector satisfying the Kruskal-Katona inequalities at order nine, yet is not a product of y^k-1 factors with nonnegative exponents. Graph-specific structure is needed; no graph realizing this example is claimed.

The remaining unrestricted task is to determine whether there exist disk graphs not D-equivalent to a clique union, and to characterize all the nonpartition D-equivalent cases. The proven LP theorem makes any such graph necessarily have a strict fractional-domination integrality gap; the uniform-neighborhood theorem forces nonuniform minimal neighborhood sizes. The dense-boundary case already shows that nonpartition examples can be very small.

## 5. Reproduction and status

The companion exact script [unit-disk-replay](../sims/unit-disk-replay-agent10.py) checks all 1,252 nonempty atlas graphs through order seven, using integer inclusion-exclusion and exact cyclotomic factorization. It found 111 disk graphs, 944 with integral packing equality, six disk graphs with nonpartition clutters (two at order six), and no violations of the proved subclasses. Independent rooted recurrence checks all 32,507 unlabeled trees of orders 2–16, with 48 corona trees, and confirm the exact coefficient equality characterization. These finite checks are supplementary. The structural proofs do not depend on them.

Original source text located and read; scoped search did not identify this fractional-tight structural theorem or the uniform-neighborhood obstruction. Known parity, Kronecker, corona factorization and strongly chordal min-max results are explicitly separated from the new deductions. Full unrestricted Oboudi Problem 1 remains active; no candidate complete original solution or verified-count increment.
