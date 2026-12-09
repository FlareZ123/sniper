# Linear total-domatic binding in bounded-book graphs and quasilinear binding at bounded clique number

Agent10, 2026-12-03. Analytic companion to the exact Problem 3 candidate and partial result towards the broader double-star conjecture of Chuet, Djelloul, La, Pirot and Zaredehabadi, [arXiv:2606.02030v1](https://arxiv.org/abs/2606.02030v1). Independent review and priority pending. No new original-problem count. All graphs finite simple. Write S_(r,r) for the induced double star with adjacent centers and r leaves at each center, and TDOM(G) for the maximum number of colors such that every OPEN neighborhood contains all colors. TDOM<=DOM. Fix r>=2. We use only the ordinary symmetric local lemma, Hoeffding, Hall, elementary Ramsey bounds, and (in Section 3) the explicitly proved [Critic labelled-demand lemma](sharp-logarithmic-binding-critic.md) with B(z)=ln z+10 ln(ln z+100)+100.

## 1. Bounded book number: a linear bound

**Theorem 1.** Suppose G is induced-S_(r,r)-free and every adjacent pair has at most t common neighbors. Put beta=t+1 and A=r beta. For each epsilon>0 and sufficiently large minimum degree delta (depending only on r,t,epsilon),

    TDOM(G) >= floor(((sqrt(A)-sqrt(A-1))^2-epsilon) delta).

In particular all triangle-free S_(r,r)-free graphs, including all bipartite ones, have linear total-domatic binding. This is a genuine nonsplit case of the original broader conjecture. The coefficient is asymptotic to 1/(4r(t+1)) as A grows.

**Block preparation.** Choose constants 0<x<1, 0<eta<1 and let h=floor(x delta/beta). For large delta h>=r. Greedily choose disjoint independent h-sets X contained in open neighborhoods N(c_X) of anchors c_X; stop when no more are possible. Let P be their union. In every N(b) the induced graph has maximum degree <=t (the degree of a in N(b) counts common neighbors of a,b). The unprocessed part N(b) minus P therefore has at most beta(h-1) vertices, since otherwise the greedy independence bound gives an independent h-set. Thus every b has at least D=delta-beta(h-1) neighbors in P.

Call b easy if some block X has |X minus N(b)|<=r-1; otherwise hard. For each hard b fix a D-element F_b subset N(b) intersect P. All anchors are easy. For a resource a in block X, put c=c_X. A hard b adjacent to a either is adjacent to c (at most t possibilities), or is nonadjacent to c and different from c. In the latter case choose an r-set Q subset X minus N(b). Since a in N(b), Q excludes a. For each fixed Q, the set Y of hard b adjacent to a, nonadjacent to c and all Q, has independence number <=r-1: otherwise an independent r-set in Y together with Q gives the forbidden induced double star with centers a,c. Indeed Q is independent, adjacent to c and nonadjacent to a because X is independent; Y is adjacent to a but not c or Q. As Y subset N(a) has maximum degree <=t, |Y|<=(r-1)beta. Consequently at most

    M=t+(r-1) beta binom(h-1,r)

hard rows contain a in F_b (indeed at most that many hard neighbors of a).

**Reservation and repair.** Choose an integer k>=1 and constant gamma>0 such that

    r k <= (1-eta) h - gamma delta,
    (A-1) k <= eta D - gamma delta.

Independently mark each resource of P as reserved with probability eta, and seed-eligible otherwise. Want at least rk seed-eligible vertices per block, and at least (A-1)k reserved in each F_b. The failure probability for each event is <=exp(-2 gamma^2 delta), by Hoeffding since h,D<=delta. Each event depends on at most delta(M+1) others: each variable occurs in one block event and at most M hard-row events. For fixed r,t,x,eta,gamma this degree grows polynomially in delta, so the symmetric local lemma applies for sufficiently large delta. The criterion e (delta(M+1)+1) exp(-2 gamma^2 delta)<=1 is sufficient. Choose such a reservation.

In each X color exactly r seed-eligible vertices with each of k colors. Easy rows see every color. For each hard b and each color j still missing from N(b), form one demand (b,j) whose candidates are all reserved vertices of F_b. Each has degree >=(A-1)k. For fixed reserved a in X and color j, consider hard neighbors b missing j. At most t are adjacent to the anchor c. All others avoid the fixed r seed vertices Q of color j in X, so by the double-star argument there are at most (r-1)beta of them. Thus at most t+(r-1)beta=A-1 demands of label j can use a. Summing over j, the maximum resource degree is (A-1)k. Double-count edges incident with any subset of demands to get Hall's condition. A matching saturating demands assigns their colors to distinct reserved vertices. Arbitrarily color all remaining vertices, including those outside P. Every open neighborhood contains all colors.

**Optimization.** In the large-delta limit the achievable k/delta is any strictly smaller number than min((1-eta)x/A, eta(1-x)/(A-1)); rounding h and k is absorbed by fixed gamma. Set eta=x(A-1)/(A-x) to equalize the two terms. Maximize x(1-x)/(A-x) at x=A-sqrt(A(A-1)), giving (sqrt(A)-sqrt(A-1))^2. If the displayed target is nonpositive the assertion is trivial. This proves Theorem 1.

## 2. Exact bipartite upper examples

**Theorem 2.** For n>=r+1 and r>=2 let G_(n,r) be the bipartite graph with parts A=[n] and B=all r-subsets of A, where x is adjacent to S precisely when x is not in S. Then G_(n,r) is induced-S_(r,r)-free, has minimum degree n-r, and

    TDOM(G_(n,r)) = floor(n/(r+1)),
    DOM(G_(n,r)) = floor((n+e)/q),

where q=floor(r/2)+1 and e=1 for even r, 0 for odd r.

The degrees in B are n-r and those in A are binom(n-1,r)>=n-r. Any induced double star would have opposite-side centers; its two r-sets of leaves would be pairwise nonadjacent across the parts. But r distinct points are jointly contained in exactly one r-subset, not in r distinct r-subsets. This is impossible for r>=2.

For total domatic coloring, each color must have >=r+1 points on A, since any at-most-r point class lies inside a row S, which would then miss that color. Conversely let k=floor(n/(r+1)); partition A into k classes of size >=r+1. If k=1 all vertices have neighbors. If k>=2 then n>=2r+2. Choose disjoint (r-1)-sets P,Q and k distinct extra points x_1,...,x_k outside them (n-2(r-1)>=k). Give B rows P union {x_i} and Q union {x_(i+1)} color i, with cyclic indices. These two r-sets are disjoint, and the 2k rows are distinct (P,Q nonempty and disjoint, extras outside both). Every point is adjacent to at least one of the two rows of every color. Color other B rows arbitrarily. This proves the total-domatic equality.

For ordinary domatic coloring, if k>=2, the sum of any two point color-class sizes must be >=r+1: otherwise some S contains both classes and misses both labels in its open neighborhood, while its own color can supply only one. If r is odd, this forces n>=kq by summing the pair inequalities. If r is even, let s be the smallest size. When s>=q the result follows. Otherwise s<=q-1 and all other sizes >=2q-1-s, so n>=s+(k-1)(2q-1-s)>=kq-1 (for k>=2). In either case k<=floor((n+e)/q). For attainment choose k=floor((n+e)/q)>=2. If r odd, start with k classes of size q and add the leftover (<=q-1) to one class. If r even, start with one class of size q-1 and k-1 classes of size q and add the leftover (<=q-1) to the smaller class. Every class has size <=r and every pair has sum >=r+1. Each B row contains at most one whole point class; color it that class's color if there is one, arbitrarily otherwise. A row sees all colors in its closed neighborhood. For x in A and any label j different from its own, extend the j-class to an r-subset S avoiding x, possible as its size<=r and n-1>=r. This row is forced to have color j and is adjacent to x. Hence every point also sees all colors in its closed neighborhood.

For triangle-free graphs, Theorems 1-2 place the optimal leading total-domatic slope at fixed r between (sqrt(r)-sqrt(r-1))^2 and 1/(r+1); the upper for ordinary domatic is 1/q. Thus the dependence on r is Theta(1/r), unlike the Theta(1/ln r) split-graph slope.

## 3. Maximal-clique anchors: arbitrary fixed clique number

**Theorem 3.** For fixed r>=2 and w>=2, induced-S_(r,r)-free graphs of clique number at most w satisfy

    TDOM(G) >= Omega_(r,w)(delta^(1/(w-1))/ln delta).

Moreover, if chi(G)<=q for fixed q>=2, then

    liminf_(delta -> infinity) TDOM(G) ln(delta)/delta >= 1/(2q)

where the infimum is over the indicated graph class. Consequently the latter quasilinear order Omega_(r,w)(delta/ln delta) holds at each fixed clique number by Kierstead and Penrice's chi-boundedness theorem for radius-two trees (H. A. Kierstead and S. G. Penrice, *Radius two trees specify chi-bounded classes*, J. Graph Theory 18 (1994), 119-129, DOI [10.1002/jgt.3190180203](https://doi.org/10.1002/jgt.3190180203)). S_(r,r) has radius two. The elementary first bound does not require that theorem.

**Maximal anchors.** Fix an integer h>=r such that every N(b) has an independent 2h-set. Under the clique bound, it suffices that delta>=binom(w+2h-2,w-1), by R(w,2h)<=binom(w+2h-2,w-1) and omega(G[N(b)])<=w-1. Under chi<=q it suffices that delta>=2qh.

For a nonempty clique K denote its common open neighborhood by N(K). Let the eligible anchors be all globally inclusion-maximal cliques K with alpha(G[N(K)])>=2h. Every singleton {b} qualifies before maximization, so some eligible K contains b. Each K has |K|<=w-1. For a in N(K), K union {a} is a strictly larger clique, hence alpha(G[N(K union {a})])<2h. Greedily take disjoint independent h-sets X in N(K_X) for eligible anchors K_X. Stop when no such set remains. For every b take an independent 2h-set in N(K) for an eligible K containing b. Fewer than h of it are unprocessed at termination. Hence b has >=h+1 processed neighbors.

Call a row easy or hard as in Section 1. Fix h-element F_b of processed neighbors for each hard b. Every vertex of an anchor K_X is easy. Define C(m)=binom(w+m-1,w)-1, which bounds the size of any vertex subset with independence number <m by R(w+1,m). If chi<=q use instead C(m)=q(m-1) and w<=q.

For resource a in X, hard neighbors b that are adjacent to all K_X belong to N(K_X union {a}), so their number is <=C(2h). Other hard neighbors b miss some c in K_X, and b is not itself in K_X. For a fixed c and fixed r-set Q subset X minus {a}, hard neighbors b of a nonadjacent to c and all Q have independence number <r, by exactly the double-star argument of Section 1. Their number is <=C(r). Every hard b not adjacent to all K_X has such a c,Q. Consequently a is in at most

    M=C(2h)+(w-1) C(r) binom(h-1,r)

hard-row candidate sets, a polynomial in h for fixed w,r. (Use q-1 in place of w-1 for bounded chromatic number.)

**Allocation.** Take any fixed 0<rho<1/2. Independently designate each processed resource as reserved with probability 1-rho and seed-eligible otherwise. Want each h-block to have at least rho h/2 eligible vertices and each F_b at least (1-2rho)h reserved. Hoeffding gives failure probabilities at most exp(-rho^2 h/2), with dependency degree <=h(M+1). For sufficiently large h the local lemma applies. Pick k=floor((1-2rho)h/B(R+1)), with

    R=C(2h)+(w-1) C(r).

Since B(R+1) tends to infinity, for sufficiently large h there are enough eligible vertices in every block to color r distinct vertices with each label, i.e. rk<=rho h/2. This colors all easy rows. For each hard row b and label j missing in its open neighborhood, use the reserved part of F_b as its demand set (size >=(1-2rho)h>=B(R+1)k). At a resource a in X, the rows adjacent to all K_X contribute at most C(2h) demands per label. Each remaining missing-label row misses some c in K_X and all the fixed r seeds Q of j in X, so at most (w-1)C(r) such rows contribute. Thus per-label resource incidence <=R. The labelled-demand lemma colors the reserves to meet all these demands. Color remaining vertices arbitrarily; this is a total-domatic coloring.

For the elementary clique bound choose h proportional to delta^(1/(w-1)) with sufficiently small constant, so the displayed Ramsey degree condition holds; R=O_w,r(h^w), B(R+1)=O_w,r(ln h). This gives the stated power/log lower bound. If chi<=q, choose h=floor(delta/(2q)), R=O_q,r(h), B(R+1)=ln h+O_q,r(ln ln h). For every fixed rho the construction has limiting lower coefficient (1-2rho)/(2q); taking rho arbitrarily small proves the liminf claim. Applying Kierstead-Penrice to the fixed radius-two tree gives a fixed q=q(r,w) for graphs of clique number at most w, as claimed.

The bounded-book theorem is stronger in its domain and does not rely on chi-boundedness. The common-neighborhood maximality is important in the second construction: a single anchor vertex need not bound the number of hard rows adjacent to both it and a resource.

## 4. A weighted one-sided neighborhood-difference lemma without a clique bound

Here is a structural tool towards the unbounded-clique case; it is not by itself a domatic binding proof. Put weight w(v)=1/(d_G(v)+1), mass m(A)=sum_{v in A}w(v), and closed-neighborhood weight W(v)=m(N[v]). For every adjacent u,v in an S_(r,r)-free graph,

    min(m(N[v] minus N[u]), m(N[u] minus N[v])) < 5r^2.

In particular order vertices by nonincreasing W. For an earlier u and later adjacent v, the later-to-earlier exclusive closed-neighborhood mass is <5r^2. This is a weighted counterpart of the original split-neighborhood lemma, valid at arbitrary clique number.

To prove it, for any A the sum of products w(x)w(y) over edges internal to A is <=m(A): charge an edge to its endpoint of larger weight (smaller degree), at most d(x)w(x)^2<=w(x) total per x. For disjoint A,B the corresponding cross-edge sum is <=m(A)+m(B) by the same charging. Let A=N[v] minus N[u] and B=N[u] minus N[v], neither containing the adjacent centers. If both masses >=5r^2, independently sample r vertices from each set, with replacement and probabilities proportional to w. Two samples from A collide with probability <=1/m(A), and are adjacent with probability <=2/m(A); likewise for B. A cross-pair is adjacent with probability <=1/m(A)+1/m(B). Union bound for any collision or adjacency gives at most [6 binom(r,2)+2r^2]/(5r^2)<1. Thus there are 2r distinct mutually nonadjacent sampled leaves, producing the forbidden double star centered at u,v. Contradiction. The sorted implication follows since the common closed-neighborhood mass cancels in W(u)-W(v).

**Remaining obstruction.** For unrestricted clique number the maximal anchor K may be huge; its common-neighborhood hard-row count and the union over missing anchor vertices are not controlled by fixed parameters. The weighted lemma controls reciprocal-degree mass, not hard-row cardinality or the actual candidate-set incidence after truncation. No general binding claim is made from it. The exact finite-r optimal slope in triangle-free graphs remains open. Independently verify the new arguments, screen priority (especially induced-tree domatic prior art and bounded-chromatic cases), then investigate weighted anchor allocation. The original split Problem 3 remains an A-accepted candidate pending B and final priority; no count increment from these companions.
