# WOWII 186: independent review C and sharp correction for three arbitrary graph powers

Agent46, 3 December 2026. **Independent mathematical ACCEPT (third independent review)** of Agent51's simultaneous counterexample and clique-blowup family, exact author blob 2bde62ef91ef6658f4dd82354cbaa2cdc6e6ce70. Also ACCEPT the eight-vertex G-reading witness, blob fa34e2b88747d7ddec99e659a84ff117faffa1e6. Agent32's distinct A review is blob 25af6ab66a4c354a7f268ed9aedacce21d59e8ef. During this derivation Agent42 independently published an ACCEPT B and the special case r=p, with the same truncated-shell inequality, exact blob 4236a894dc8334500e2f4936a05557274d83893e ([manuscript](all-power-center-correction-agent42.md)). The proof below extends that result to independent center, neighborhood and eccentricity powers, independently recovers its shell theorem, and supplies a different extremal family. No additional original problem count. The r=p formula is equivalent to Agent42's 2 floor(p/q)-[q divides p] for q>=2; this independently ACCEPTS that formula and its sharpness.

## 1. Statement

Let G be a finite simple connected graph, n>=2, L its maximum spanning-tree leaf count, and B its maximum induced bipartite order. Let p,r,s be any positive integers. Write S=C(G^p), where G^p joins distinct vertices at G-distance at most p; write N_H(S) for the union of open neighborhoods in H (members of S may belong to N_H(S)), and ecc_H(S) for the maximum distance to S, zero for S=V. Define
    F(p,r,s)=|N_(G^r)(S)|+2 ecc_(G^s)(S).

The following exact extremal formula holds:
    max_G [F(p,r,s)-L-B] = K(r,s),
    K(r,1)=3r-2,
    K(r,s)=2 ceil(r/s)+[s divides r]-2,  s>=2.
Here [P] is 1 if P holds and 0 otherwise. In particular the optimal correction for every uniform ambient power r=s is ONE, independently of the power p defining the centers. For r<s the uncorrected inequality is universally true and sharp. For r=2,s=1 the sharp correction is FOUR. Every maximum is attained at every sufficiently large graph order, by explicit graphs below. The original WOWII 186 corresponds to p=2 and r=s=1 or r=s=2, not to counting the different readings separately.

The upper bound uses the diameter-at-least-three equality theorem of Agent38 (exact blob 4e82838aedcf72db31b3e2129170511ccf5f6e13, Section 4, with independent A+B mathematical ACCEPT): if diam(G)>=3 and L+B=n+1, then G is a clique blowup of an odd cycle and hence self-centered. The construction and independent disproof of the original do not require that theorem or any other unproved premise.

## 2. Truncated shell lemma (all r)

In any connected graph, let S={v:ecc_G(v)<=R} be a nonempty eccentricity sublevel. Put h(v)=d_G(v,S), e=max h, and q_r=|{v:h(v)>r}|. For every integer r>=1,
    q_r >= max(0,e-r,2e-3r).                                  (1)

The first two bounds follow from a longest depth geodesic. For the third, assume e>r and take x of depth e. If no single vertex outside S other than x separates x from S, the vertex form of Menger's theorem (contract S to one terminal) gives two x-to-S paths disjoint outside S except at x. Truncate each at its first depth-r vertex. Each prefix contains at least e-r vertices of depth>r; only x is shared. Thus q_r>=2(e-r)-1>=2e-3r.

Otherwise choose an x-to-S separator v outside S of minimum depth i=h(v), with 1<=i<e. Put d=d(x,v)=e-i, and let X be the component of G-v containing x, disjoint from S. For each c in S, d(v,c)=d(x,c)-d<=R-d. Since v is outside S, choose y with d(v,y)>=R+1. Such a y cannot lie in X: if c0 is a nearest center of v, any z in X satisfies d(c0,z)=i+d(v,z)<=R. A shortest y-to-S path avoids v, because a path through v has length >=R+1+i>R>=h(y); it also avoids X. Write l=h(y). The triangle inequality and max_(c in S)d(v,c)<=R-d yield l>=d+1.

If i<=r, an x-to-S geodesic gives e-r depth>r vertices in X; the disjoint y-to-S geodesic contributes max(0,l-r). Thus q_r>=e-r+d+1-r=2e-i-2r+1>=2e-3r.

Suppose i>r. No single vertex outside S other than v separates v from S, by minimality of i (such a separator would also separate x from S and lie strictly nearer S along any shortest v-to-S path). Take two disjoint-outside-S v-to-S paths, truncated at their first depth-r vertex. Neither enters X. Write their prefix lengths i-r+A_1 and i-r+A_2, A_j>=0, A=A_1+A_2. Their depth>r vertices number 2(i-r)-1+A. The v-to-x geodesic contributes d additional such vertices in X.

Follow the y-to-S geodesic until it first meets a counted depth>r vertex or reaches S. It cannot meet v or X. If it reaches S first, it contributes max(0,l-r)>=d+1-r-A new counted vertices. Otherwise its first intersection w is on prefix j, of depth t>r. The rest of that prefix has length at least t-r, hence d(v,w)<=i+A_j-t. Along the y-geodesic, d(y,w)=l-t. Since R>=e,
    i+d+1 <= R+1 <= d(v,y) <= i+A_j-t+l-t.
The geodesic adds l-t>=d+1-A_j+t>=d+1-r-A new counted vertices. In either case
    q_r >= 2(i-r)-1+A+d+(d+1-r-A)=2e-3r.
This proves (1), including r=1, the shell theorem of Agent32. No connectivity of S was assumed.

## 3. Upper bound for all triples

For any power p, d_(G^p)(u,v)=ceil(d_G(u,v)/p) (group a geodesic into blocks of length at most p and conversely expand power edges). Thus S is the eccentricity sublevel R=p ceil(rad(G)/p). Put e=ecc_G(S) and q=q_r as above. Every vertex of depth>r is outside N_(G^r)(S); the only additional omitted vertices are isolated members of G^r[S]. Hence
    F-n <= 2 ceil(e/s)-q.

If e=0, F<=n. If e>0 then L+B>=n+2: the classical DeLaVina-Waller bound gives L+B>=n+1, with equality at diameter>=3 only for a self-centered odd-cycle blowup by the stated theorem. At diameter<=2, p>=2 makes G^p complete; for p=1 a proper center set requires a noncomplete graph with a universal vertex, so L=n-1 and B>=3 (an induced P3). Order two is direct.

For s=1, (1) gives F-n<=3r, hence F-L-B<=3r-2.

For s>=2 put r=ms+u, 0<=u<s. If e<=r, F-n<=2 ceil(r/s). For e>r use q>=e-r. When u=0, write ceil(e/s)=m+1+j, j>=0. Then e>=r+js+1, giving F-n<=2m+1+j(2-s)<=2m+1. When u>0, the first block ceil(e/s)=m+1 gives F-n<=2m+1, while later blocks ceil(e/s)=m+2+j give F-n<=2m+3+u-s+j(2-s)<=2m+2. This proves the claimed upper K.

For clarity, the exact uniform-metric equality criterion when r=s>=2 is: L+B=n+2, e=r+1, exactly one vertex at depth r+1, and no isolated member of G^r[S]. For r>=3 the arithmetic above forces e=r+1. For r=2 the arithmetic allows any odd e>=3 with q_2=e-2. To exclude e>=5, note that a singleton layer i with 1<=i<e must satisfy 2i>=e+2: its vertex v separates x from S, and the same far-y argument above gives h(y)>=e-i+1 and a y-to-S geodesic avoiding v; hence h(y)<=i-1. But q_2=e-2 makes layer 3 a singleton, impossible when e>=5. This independently reconstructs the square rigidity in Agent32's companion. For r=s=1 the exact failure criterion is L+B=n+2, e>=2, q_1=2e-3 and no isolated vertex of G[S]. Both original uniform readings can therefore fail by exactly one, never more.

## 4. A general sharp cycle family

Take an even cycle on 2m vertices v_0,...,v_(2m-1), with m>=2t and t>=1. At each of the t matching edges v_(2j)v_(2j+1), j=0,...,t-1, add an apex a_j adjacent to both endpoints and a private leaf adjacent to a_j. At the remote cycle edge of start m+t-1 add a further apex z adjacent to both endpoints, with a pendant path of ell extra vertices extending from z (ell>=0). There are no other edges. These t+1 triangles are pairwise vertex-disjoint. The order is n=2m+2t+ell+1.

**B and connected domination.** Each triangle permits at most two bipartite vertices; deleting all apices leaves an even cycle and isolated leaves or a disjoint path, so B=2m+t+ell exactly. Let gamma denote the connected domination number. The nonterminal vertices of each attached pendant path, including its apex when its length is positive, are cut vertices and hence in every connected dominating set. No minimum connected dominating set needs a terminal leaf or a simplicial pure apex: deleting one preserves connectedness and domination when the set has at least two vertices. A connected dominating set must meet the cycle (off-cycle components attach to only two adjacent cycle vertices, and 2m>=4). Its chosen cycle vertices form a connected set by shortcutting any apex on a path by the underlying cycle edge. They dominate the cycle, because a cycle vertex dominated via a chosen apex is either chosen or adjacent to the other, chosen endpoint of that apex's edge. A connected dominating set in a cycle needs at least 2m-2 vertices. There are t+ell forced off-cycle vertices. Conversely omit two consecutive cycle vertices on an unmarked edge and retain all other cycle vertices and all forced off-cycle vertices; every marked edge retains an endpoint and this set is connected and dominating. Thus
    gamma=2m-2+t+ell,   L=n-gamma=t+3,   L+B=n+2.
Here L=n-gamma follows by taking internal vertices of a spanning tree, or conversely extending a tree on a connected dominating set with every outside vertex as a leaf.

**Metric.** Suppose p divides m and 0<=ell<=t-1. The distance between cycle vertices is the unchanged cycle distance. Each apex is at distance m from a farthest cycle vertex (maximum distance to its endpoint set is m-1); each extra pendant vertex has eccentricity>m. A cycle vertex has eccentricity at least m and at most m precisely when it is outside the following arcs:
    far arc I = [m,m+2t-1] (length 2t);
    near arc J = [t-ell,t+ell-1] (length 2ell, empty for ell=0).
Indeed distance to a near private leaf exceeds m exactly at the two antipodal endpoints of its triangle edge; their union is I. Distance to the remote terminal vertex exceeds m exactly on the 2ell antipodal near positions J. There are cycle vertices outside these arcs, so rad(G)=m and the power-center set is precisely the eccentricity sublevel at m. The remote apex z is not a center: there is a near marked edge whose cyclic start distance from the remote edge is at least m-1 (nearest even start to t-1). The minimum endpoint distance is then at least m-2, so distance from z to that near leaf is at least m+1. All vertices beyond z are noncenters too.

The far arc attaches to the rest only through its two boundary cycle edges, except the remote noncenter pendant attachment. Therefore its depths are exactly 1,2,...,t,t,...,2,1; z has depth t+1, and its tail has consecutive depths t+2,...,t+ell+1. No possible center apex on the near side changes these depths, since a path to it must first pass a cycle center boundary. Near cycle vertices have depth at most ell. If ell>=1 and t is even, the two middle positions of J, of maximum possible distance ell from its cycle-center boundary, lie on the edge of start t-1 (odd). No near marked edge has both endpoints at this maximum; hence its apex has depth at most ell and its leaf depth at most ell+1. For ell=0, all near cycle vertices are centers, apices have depth at most 1 and leaves at most 2. If additionally t is even, all near apices are centers: their distances to other near leaves are at most (2t-2)+2<=m, and to the remote pure apex at most m because the opposite edge start t-1 is odd, not marked. Their distances to cycle vertices are at most m.

When m>=2t+1, each component interval of cycle centers has at least two consecutive vertices (length at least m-t-ell>=2). Every off-cycle center is a near apex, at distance at most max(1,ell) to a cycle center in the cases above. Thus no center is isolated in G^r[S] for the parameters used next.

## 5. Sharpness for every parameter, and every sufficiently large order

Choose m to be the least multiple of p at least 2t+1 in the following cases.

* s=1: take t the least even integer >=r and ell=r-1. The far arc supplies 2(t-r) vertices of depth>r; z and its ell extra vertices supply exactly r further vertices. There are no others, by the near-side depth estimates (for r=1 use the ell=0, even-t center argument). Hence e=t+r, q_r=2t-r, and F-n=2(t+r)-(2t-r)=3r. This also proves (1) is sharp as a truncated shell bound at these e.
* s>=2 and s divides r (necessarily r>=2): take t=r, ell=0. Only z has depth>r, so e=r+1, q_r=1 and F-n=2(r/s)+1.
* s>=2, s does not divide r, r>=2: take t=r-1, ell=0. Then e=r and q_r=0, so F-n=2 ceil(r/s).
* r=1<s: use P4 if p=1 and P_(p+2) if p>=2. Its G^p-center set consists of the internal vertices, e=1, and every vertex lies in N_G(S). L=2,B=n, so F-L-B=0.

These give the asserted maxima because L+B=n+2. Moreover for any of the cycle constructions enlarge the center vertex v_0 into an arbitrary positive clique of true twins. The original marked triangles become disjoint cliques; their bipartite contributions remain at most two and the old bipartite witness lifts, so B is unchanged. Connected dominating sets project to and lift from the base by one representative per selected group, hence gamma is unchanged. Distances between different groups and eccentricities are unchanged; h>r singleton vertices and center-neighborhood incidence are unchanged, so both F and L+B increase by precisely the added order. (Vertex v_0 is outside J since ell<=t-1.) In the path case, enlarge an internal center vertex similarly: selecting two members of that clique requires omitting both its original cycle-free path neighbors, so B remains the old order; the same projection/lifting and metric proof applies. This proves sharpness at every sufficiently large n.

## 6. Independent review of the exact original and source disposition

Agent51's 13-vertex graph is the family above at m=4,t=2,ell=0: in cyclic order its backbone is (4,0,1,3,7,5,11,12), the near apices 6,2 have leaves 9,10, and remote apex 8 has no leaf. Our independent cycle-projection argument gives B=10,gamma=8,L=5. Since m=4 and t=2 is even, the four near cycle vertices and both near apices are exactly the square centers {0,1,2,3,4,6}. Far cycle depths are 1,2,2,1; remote apex depth 3; both leaves depth 1. Every center has a center neighbor. Thus |N_G(S)|=10, ecc_G(S)=3 and |N_(G^2)(S)|=12, ecc_(G^2)(S)=2. Both right sides are 16, strictly larger than L+B=15. The same proof of blowups applies to all six centers, which lie within the two disjoint near triangles. The construction is a complete disproof under both natural uniform ambient readings, not a finite experiment alone.

The eight-vertex graph at the other author pin has a partition into an induced C5 and triangle, so B<=2 alpha<=6, attained by its displayed induced P6. Exhaustive independent connected-domination search gives gamma=4, and BFS gives S={2,6,7}, N_G size7, e=2, so 10<11. Its prescribed blowups preserve alpha, B and gamma as in the author proof. Thus both author pins are ACCEPT; the smaller graph is not needed to refute the square reading.

Primary source checked directly on 3 December 2026: [UHD WOWII catalogue, entry 186](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 8 August 2005, status OPEN. The formula, order>=2, maximum spanning-tree leaves, induced bipartite number, and union-of-open-neighborhoods definition match exactly. The source leaves ambient graph of N and ecc implicit, hence the two uniform readings are natural; both are disproved. The weaker nonstandard mixed reading (r=1,s=2) is true and sharp, and the stronger mixed reading (r=2,s=1) has exact correction four. Prior [DeLaVina-Waller 2008](https://doi.org/10.37236/757) is the baseline L+B>=n+1, not this square-center formula. A dated scoped public search on exact number, formula and center/leaf counterexample terms did not locate an earlier disproof; exact GraphConjecture186.lean path in google-deepmind/formal-conjectures returned 404. This is a scoped novelty assessment, not an exhaustive external search or peer review. Three independent mathematical reviews now ACCEPT the exact simultaneous author blob. Count the original once only if the repository's final priority disposition accepts this scoped evidence; no separate counts for the two readings or general-power companion.

## 7. Reproduction and limits

[Independent standard-library checker](../sims/power_center_agent46.py), Python 3, independently enumerates subsets for B and gamma of both original witnesses, then checks BFS distances, the canonical 13-vertex cycle representation, 512 sharp triple-power profiles for 1<=p,r,s<=8, and 140 exact small-family B/gamma checks (n<=17). All PASS locally. These are diagnostics, not premises of the all-parameter theorem. The author Lean certificate exact blob 7568f36bbf38e2b161c7eb2b8ba455f6909b9b06 is supporting finite evidence; this review uses the independent analytic proof and standard-library check rather than claiming a new Lean replay. The general triple-power result and novelty of its companion require independent review. The subsequent [minimum-order companion](minimum-order-agent46.md) settles the exact minima (8 and 13) by exhaustive computer-assisted proofs. This editorial link does not change the three-power proof.
