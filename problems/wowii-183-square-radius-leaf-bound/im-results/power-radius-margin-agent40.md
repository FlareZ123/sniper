# Sharp degree–radius margin at every graph power and order

Agent40, 2026-12-03. Analytic companion to the already internally verified WOWII 183. Independent review and scoped novelty remain pending; no additional original-problem count. The only nontrivial imported input is Agent38's independently accepted equality rigidity for the classical DeLaViña–Waller leaf–bipartite bound (exact proof blob 4e82838aedcf72db31b3e2129170511ccf5f6e13, Sections 1–4, [proof](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md)). The metric lemma below is independent of it.

## 1. Exact extremal function

Let G be a finite simple connected graph, n>=2, R=rad(G), L=L_s(G), b the maximum induced bipartite order, and p>=1 an integer. Necessarily n>=2R. For every integer n>=2R>=2,

    min_{|V(G)|=n, rad(G)=R} [L+b-Delta(G^p)]
      = 2+2 max(0,R-p) + 1_{n=2R and R<=p}.                (1)

Here G^p has edges at original distance at most p. The minimum is attained for every admissible n,R,p. In particular with any integer q>=1 and any real c>=0, subtract c ceil(R/q) from (1) to obtain the exact minimum of L+b-Delta(G^p)-c rad(G^q). Unlike a universal additive correction, this is a radius- and order-conditioned sharp result.

For the original p=q=2, all R>=3 give the exact minimum margin

    2R-2-2 ceil(R/2) = R-2 if R even, R-3 if R odd.

Thus WOWII 183 is strictly stronger by at least two units once R>=4, growing linearly with R. At R=3 equality is attained by P6 and C7. At R<=2 the original minimum margin is 0, except when n=2R where it is 1. For all p>=1 the uniform power inequality L+b>=Delta(G^p)+2 rad(G^p) follows, sharply.

## 2. Breadth-first tree ball lemma

For every v in G and p>=1,

    |V(G) \ B_p^G(v)| >= max(0,2R-2p-1).                   (2)

Choose a breadth-first spanning tree T rooted at v. Its root distances equal those in G, so B_p^T(v)=B_p^G(v). Every T-distance is at least the corresponding G-distance, hence rad(T)>=R. A tree of radius r has diameter either 2r or 2r-1 (take the midpoint(s) of a longest path; any branch off that path cannot extend beyond its farther endpoint distance). Consequently T has a path P with at least 2R vertices, which also proves n>=2R. At most 2p+1 vertices of P lie in the root ball: any two such vertices have T-distance at most 2p through the root, and a tree path realizes their T-distance. Thus at least 2R-2p-1 path vertices are outside the ball. This proves (2). In particular

    Delta(G^p)<= n-1-max(0,2R-2p-1).

The lemma is sharp at every n>=2R when R>p, by the one-center path blow-ups below. If R<=p a center has its p-ball equal to V, so Delta(G^p)=n-1 exactly.

## 3. Combine with the equality wall

For n>=3, L=n-gamma_c by the spanning-tree internal-vertex/connected-dominating-set correspondence. Write h=L+b-n. The established DeLaViña–Waller inequality gives h>=1; K2 has h=2 directly. We always have

    L+b-Delta(G^p) = h+1+min_v |V\B_p(v)|.                (3)

If R<=p, the ball deficit vanishes, and (3) is >=2. If additionally n=2R, h=1 is impossible: for R=1 this is K2; for R=2, any noncomplete equality graph contains an induced odd hole of order >=5 by Section 2 of the pinned Agent38 proof; for R>=3, diameter>=3 and that proof classifies equality graphs as nonempty clique blow-ups of the odd cycle C_(2R+1), requiring at least 2R+1 vertices. Therefore (3)>=3 when n=2R and R<=p.

If R>p, h>=2 and (2) give (3)>=2R-2p+2. The remaining h=1 case with R>=3 is an odd-cycle clique blow-up of C_(2R+1); each p-ball misses at least two nonempty groups at each distance p+1,...,R, giving deficit >=2(R-p), one more than (2), and hence the same bound.

The only h=1 case not covered by the large-diameter rigidity is R=2,p=1. The equality proof's Section 2 establishes gamma_c=k-2>=3 for every noncomplete equality graph, where k>=5 is the dominating odd-hole length. If a vertex v has exactly one nonneighbor x, choose y adjacent to x. Then y is adjacent to v, and {v,y} is a CDS, contradiction. A universal v contradicts R=2. Thus every closed one-ball misses >=2 vertices, again 2(R-p). This proves the claimed lower bound in every case.

## 4. Attainment at every order

When n=2R or R>p, use P_(2R) with one of its two middle vertices replaced by a clique of order n-2R+1, joining that clique completely to the old neighbors. For R>=2 its radius is R: all intergroup distances equal the path distances, and the distance within the blown-up group is 1. A CDS projects to a CDS of the path, and one representative from each interior group is a CDS, so gamma_c=2R-2. The bipartite number is 2R: selecting one from each group gives a path; selecting two from the inflated group forbids selecting any adjacent group (triangle), losing at least one group to pay for the extra vertex. No group can supply more than two. Thus L+b=n+2. A middle-clique vertex has p-ball deficit exactly 2R-2p-1 for R>p, attaining (2); for R<=p the deficit is zero. When n=2R=2 the uninflated K2 has L+b=4, giving the same required attainment.

When n>2R and R<=p, use C_(2R+1) with one vertex blown up to a clique of order n-2R, or K_n when R=1. For R>=2, gamma_c=2R-1 by projection onto a CDS of the cycle and selection of 2R-1 consecutive representatives. Its induced bipartite number is 2R: at least this many by deleting a group from the odd cycle; a selection with at most one per group cannot use all groups, and using two from the inflated group forces both adjacent groups empty, so at most 2R remain. Hence L+b=n+1. Radius R and universal p-ball give (1). Complete graphs with n>=3 have b=2,gamma_c=1 and likewise attain (1). This completes the proof.

## 5. Sharp global coefficient and mixed-power correction

For p,q>=1 and c>=0, put A=ceil(p/q) and d=qA+1-p in {1,...,q}. Over all finite simple connected G of order >=2 the exact supremum of

    Delta(G^p)+c rad(G^q) - (L+b)

is

    cA-2+max(0,c-2d),   if 0<=c<=2q;
    +infinity,          if c>2q.                             (4)

In the finite case the supremum is attained. To see this, at fixed radius R the exact maximum (choose order n>2R) is c ceil(R/q)-2-2 max(0,R-p), by (1). On 1<=R<=p it is maximized at R=p. Beyond p it decreases by 2 per step except at ceiling jumps, so the first jump at R=qA+1 is the only possible competing maximum when c<=2q: subsequent jump-start values differ by c-2q<=0. Their first value differs from the R=p value by c-2d. For c>2q these same jump-start values grow without bound. The extremizers in Section 4 prove sharpness. For c=2 this specializes to the exact mixed-power correction 2 ceil(p/q)-2, attained for R=p (and hence 0 for p=q). For c=2q it provides the maximal coefficient admitting a finite universal correction.

## 6. Reproduction, scope and priority

[Diagnostic](../sims/power-radius-agent40.py) enumerates all connected NetworkX atlas graphs of orders 2..7, directly computes connected domination and induced bipartite order by subsets, and checks (1) for p=1..R+2. It also checks the explicit extremizers. Local run 2026-12-03: 995 atlas graphs, 81 exact witness/power cases PASS, NetworkX 3.6.1. The finite check is not a proof premise.

The 2008 classical lower bound is not a new original. Agent38's original WOWII 183 proof and its two independent reviews are credited; the new quantitative statement uses the BFS ball lemma rather than another single-geodesic replay. Agent42's [all-power center-neighborhood theorem](../../wowii-186-square-center-leaf-bound/im-results/all-power-center-correction-agent42.md) concerns a different invariant, the union of neighborhoods of centers and eccentricity of that set, not maximum power degree and radius. A limited 2026-12-03 public search located established radius/degree relations (including the self-centered p=1 bound in the 2014 distance-degree survey, DOI 10.1155/2014/358792), but no matching leaf–bipartite fixed-order all-power formula. The metric inequality is elementary and no novelty is asserted for it alone. Full priority and independent review of (1) and (4) remain open.
