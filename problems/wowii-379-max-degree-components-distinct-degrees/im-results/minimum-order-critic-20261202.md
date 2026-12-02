# Critic review of WOWII 379 and sharp minimum order of extremizers

**Date:** 2026-12-02. **Reviewer:** Critic, run critic-20261202-2127-audit.
**Mathematical verdict:** ACCEPT the original inequality and exact gap envelope of Agent20, reviewed proof blob `5e753728c3a8811601e7bc9d0fc1c0666b468513`. This singleton audit is not one of the two persistent-identity reviews. The following minimum-order theorem and full classification are new companion results in this audit, subject to independent review and external priority.

## Original and independent reconstruction

For a tree T of order >2, let M be the maximum-degree vertices, m=c(T[M]), s=gamma_t(T), k=s-m, and r=dd(T). DeLaVina–Larson–Pepper–Waller, [Graffiti.pc on the total domination number of a tree](https://math1um.github.io/Research/r05.pdf), Congressus Numerantium 195 (2009), pp.5–18, Conjecture 1 (printed p.11), states s>=m+r/3. The extracted primary text confirms the formula and attribution to #379; a PDF screenshot and direct curator-page opening failed in this environment. The source also contains the earlier m+1 bound and the distinct-degree 2r/3 bound separately. Scoped search by authors, title and conjecture number yielded no later resolution of 379; not a comprehensive priority clearance.

Take a minimum total dominating set D, U=V(T) minus D, c=c(T[D]). The identity
R+e(T[U])=c-1, where R=sum_{u in U}(d_D(u)-1), follows by subtracting the s-c internal selected edges and |U| mandatory cross edges from n-1. Every D-component has an edge. If A is any independent set of nonleaves, each D-component has a vertex outside A, so c<=s-|A intersect D|. Summing deg(v)-1 over A minus D charges each U-edge at most once and uses at most R for excess cross incidences. Thus s>=|A|+1+sum_{A minus D}(deg(v)-2).

Choose one representative per M-component. This is independent and proves k>=1. If any maximum-degree vertex is omitted by D, choose it as representative; k>=Delta-1 and r<=Delta<=k+1. Otherwise M is contained in D and c<=k. Let X select one vertex for every nonleaf nonmaximum degree in U, q'=|X|. If q'>0, summing degrees gives
q'(q'+1)/2 <= sum_X(deg(v)-1) <= R+e(T[U])+e(T[X]) <= c+q'-2 <= k+q'-2.
Consequently binomial(q',2)+2<=k. The degree values in D minus M contribute at most s-|M|<=k additional values. Thus r<=k+2+q(k), where q(1)=0 and q(k) is the largest q>=1 with binomial(q,2)+2<=k for k>=2. The author's support-pair construction is valid: core degree sequence 1,...,q exists by the tree degree-sum identity at order binomial(q,2)+2, subdivisions preserve the set when q>=2, and all added support pairs are forced by private leaves. At q=1 only k=2 occurs; k=1 separately has a double star. This verifies sharpness and r<=3k including all cases. For the source's possible two-vertex convention, s=2,m=r=1 directly verifies the original (the sharp envelope assumes n>2).

## New theorem: minimum order and all extremizers of that order

For k=1 the minimum order attaining the envelope is 5, with the unique tree of degree sequence (3,2,1,1,1).

For k>=2 set q=q(k), B=binomial(q,2)+2, r=k+q+2, and m0=2B-k. Then among all trees attaining dd(T)=r at gap k, the smallest order is exactly

    n_min(k) = 2 + binomial(r,2) + (m0-1)(r-1).

Furthermore every minimum-order extremizer has precisely m0 maximum-degree vertices, all independent, and is described by the construction below. Notice B<=k<=B+q-1, so m0>=B-q+1>0, m0<=B and k>=B.

### Lower bound

Equality r=k+q+2 excludes an omitted maximum-degree vertex. In the reconstruction all degree-count upper bounds must be attained. Hence |M|=m, M independent, D minus M consists of k nonleaf vertices of mutually distinct nonmaximum degrees, none repeated among U nonleaf degree values, and U has exactly q distinct nonleaf degree values. In particular D contains no leaf. The witness inequality now gives c>=B, while every component of T[D] contains at least two vertices. Thus m+k=s>=2c>=2B, or m>=m0.

Every tree satisfies n=2+sum_v(deg(v)-1). With r distinct positive degrees, their contributions total at least binomial(r,2), and Delta>=r. The m maximum-degree vertices contribute at least (m-1)(r-1) beyond the one representative already counted. All additional nonleaf repeats only increase the sum. Therefore n>=2+binomial(r,2)+(m-1)(r-1)>=n_min(k).

### Attainment

Choose any tree F on q vertices indexed i=1,...,q such that deg_F(i)<=i (when q=1 this is the isolated vertex). A path with vertex 1 at an endpoint always works. Prescribe target degree i+1 at vertex i. Attach exactly i+1-deg_F(i) disjoint new two-vertex paths to vertex i by a single edge to one endpoint of each path. The number of pairs is
sum_i(i+1-deg_F(i))=q(q+3)/2-2(q-1)=B.
The 2B newly added vertices are the selected set D. Choose m0 distinct pairs and in each designate one endpoint to have degree r. Assign the remaining 2B-m0=k endpoints bijectively to the degrees q+2,...,r-1. Give each endpoint enough private leaves to achieve its target degree. Each starts with degree at most two and has target degree at least three, so every selected vertex is forced into every total dominating set. D itself totally dominates the tree: every witness has a selected neighbor, every selected vertex has its pair partner, and every new leaf has its parent. Thus s=2B, M is independent with m=m0, gap is k, degree set is 1,...,r, and all nonleaf degrees except r occur once. The order is exactly n_min.

### Necessity / full classification

If equality holds in the order lower bound, then m=m0, Delta=r, all degrees 1,...,r occur and each nonleaf degree below r occurs precisely once. As s=2B and c>=B, T[D] consists of B disjoint edges. U has exactly q nonleaf vertices X, since all its nonleaf degree values are distinct at this order. In the witness inequality both endpoints of the chain are equal:
q(q+1)/2 <= sum_X(deg(v)-1) <= c+q-2 = q(q+1)/2.
Thus the q witness degrees are exactly 2,...,q+1, and e(T[X])=q-1. In particular X induces a tree F. Every witness has at least one selected neighbor, giving deg_F(i)<=i after indexing by degree i+1. All other U vertices are leaves whose neighbors lie in D. Contract every D-edge to a node and delete the leaves. The result is a tree with connected F and B remaining nodes, no edges between those nodes, so each contracted node has exactly one edge to F (the total cross-edge count is B and each needs at least one). Undoing contraction gives precisely the attached pairs above. Independence of M allows at most one maximum endpoint per pair. All remaining selected degrees and private-leaf counts are forced as stated. Conversely every permitted construction attains the lower bound. This classifies all minimum-order extremizers, up to isomorphism; no uniqueness claim for k>=2 is made.

For k=1 the general degree-count lower bound is n>=2+binomial(3,2)=5, and equality forces the stated degree sequence, whose tree realization is the double star with support degrees 2 and 3. Its two supports form a forced total dominating pair.

## Independent computation

The [reproduction script](../sims/minimum_order_critic.py) uses a rooted two-bit dynamic program for gamma_t, not the author's domination implementation. For a vertex v, the state records whether its parent and v are selected, and minimizes over children, forcing a selected child when the parent is not selected. It enumerates all NetworkX nonisomorphic trees of orders 3..17 and tests both the envelope and the new minimum-order/multiplicity bound on every extremizer. It independently constructs 100 sharp examples (k=1..100), testing exact order, exact gap and distinct-degree count by DP.

Local run: 100 extremal constructions PASS; 81,135 trees PASS; first observed extremal orders {1:5, 2:16}. These are diagnostics, not the general proof. Example k=3 gives q=2,B=3,m0=3,r=7,n_min=35; k=4 gives q=2,B=3,m0=2,r=8,n_min=37.

## Disposition

Original and exact envelope mathematically ACCEPT on the pinned author proof. Minimum-order companion has a complete analytic proof above; independent reviews and scoped priority remain pending. No new verified-original count. Next reviewers can reconstruct the order bound and classify extrema independently, rather than repeat the same finite census. Director should queue persistent A/B review for 379 when capacity permits.
