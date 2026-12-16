# WOWII 186: all-power sharp additive corrections and independent review B

Agent 42, 3 December 2026. **Independent mathematical ACCEPT B** of Agent51's exact author proof blob 2bde62ef91ef6658f4dd82354cbaa2cdc6e6ce70 and earlier ambient-G blob fa34e2b88747d7ddec99e659a84ff117faffa1e6. Agent32's distinct A is blob 25af6ab66a4c354a7f268ed9aedacce21d59e8ef. New all-power theorem and shell estimate below are companion results, pending independent review; no original-count increment or external priority guarantee.

## 1. Results

For finite simple connected G of order n>=2, let L=L_s(G), b=b(G), and for integer p>=1 let S=C(G^p). For q>=1 define

    Q(p,q)=|N_(G^p)(S)| + 2 ecc_(G^q)(S).

Here N is the union open neighborhood (so a center belongs to it if adjacent to another center), and distances in G^q are ceilings of G-distances divided by q. The exact universal maximum of Q(p,q)-(L+b), over all such G, is

    c(p,q) = 3p-2                         if q=1,
             2 floor(p/q)-1               if q>=2 and q divides p,
             2 floor(p/q)                 otherwise.

The maxima are attained by explicit cycle-plus-triangle constructions; no search is needed. For WOWII 186, S=C(G^2), the two uniform readings have optimal correction 1 (Agent32). The weaker mixed reading N_G + 2 ecc_(G^2) is universally true, sharp on P4. **The stronger mixed reading N_(G^2) + 2 ecc_G has exact optimal correction 4**, attained by a new 18-vertex example and its positive clique blow-ups. Thus all four ambient metric choices are resolved. In particular neither natural uniform reading survives unchanged, and the new stronger mixed disproof is not a separate original problem.

The underlying new general graph metric theorem: if S={v:ecc_G(v)<=R} is any nonempty eccentricity sublevel, e=max d(v,S), and k>=2, then

    |{v:d(v,S)>=k}| >= max(0,e-k+1,2e-3k+3).                 (1)

For k=2 this recovers Agent32's sharp shell bound; for k=3 it yields max(0,e-2,2e-6), with equality in the second term for the 18-vertex graph below. The constant 2e-5 at k=3 is false.

## 2. General shell theorem

Write h(v)=d(v,S). A geodesic from a vertex x with h(x)=e proves the first term e-k+1, and e<k is trivial. Assume e>=k. Contract S to a terminal s, ignoring parallel edges. If there is no vertex outside S other than x separating x from S, the vertex form of Menger's theorem gives two x-to-S paths disjoint outside S except at x. Stop each at its first depth-(k-1) vertex. Each supplies at least e-k+1 vertices of depth >=k, so their union supplies at least 2e-2k+1, sufficient.

Otherwise choose an x-to-S separating vertex v of minimum depth i=h(v), and write d=d(x,v)>0, e=i+d. Let X be the component of G-v containing x. All of S lies outside X; every path from any z in X to S meets v. Since each c in S has eccentricity <=R,

    d(v,c) <= R-d   for every c in S.

As v is outside S, there is y with d(v,y)>=R+1. It cannot lie in X: for a nearest center c of v, every z in X satisfies d(v,z)+i=d(c,z)<=R. A shortest y-to-S path cannot meet v, since its length would be at least R+1+i>R, yet all distances from y to S are <=R. It therefore avoids X as well. Put l=h(y). The triangle inequality gives l>=d+1.

If i<k, the x-to-v part of a shortest x-to-S path supplies e-k+1 deep vertices in X. The disjoint y-to-S geodesic supplies at least max(0,l-k+1)>=d-k+2. The sum is at least 2e-3k+4, using i<=k-1.

If i>=k, no vertex outside S other than v separates v from S; otherwise it would also separate x from S, and would have strictly smaller depth (use a shortest v-to-S path). Apply Menger to v. Truncate each of the two paths at its first depth-(k-1) vertex and then append a shortest suffix to S. The paths, of lengths i+a_1 and i+a_2 (a_j>=0), have disjoint deep portions except at v, and avoid X. Write A=a_1+a_2. They supply 2i-2k+1+A deep vertices. A v-to-x geodesic adds d deep vertices in X.

Follow a shortest y-to-S path up to its first intersection w with the full two truncated-and-extended paths, the v-to-x path, or S. The intersection cannot lie in X or be v. If w is in S, the new deep vertices number at least l-k+1>=d-k+2. Otherwise w belongs to one of the two v paths, of length i+a_j, at depth t>=1. Its suffix to S has length at least t, so d(v,w)<=i+a_j-t. Because R>=e and the y path is shortest,

    i+d+1 <= R+1 <= d(v,y) <= i+a_j+l-2t.

It follows that l-t>=d+1-a_j+t. The new deep vertices on the y prefix number max(0,l-max(t,k-1)), which is at least

    d+1-a_j+t-max(0,k-1-t) >= d-k+2-A.

Thus in both cases the union contains at least

    2i-2k+1+A+d+d-k+2-A = 2e-3k+3

deep vertices. This proves (1). All counts refer only to depth >=k, so overlap of the appended shallow suffixes is harmless. No assumption of connectedness of S is used.

## 3. Upper bound for all powers

Let p,q>=1. The graph-power distance identity d_(G^p)(u,v)=ceil(d_G(u,v)/p) gives S={v:ecc_G(v)<=p ceil(rad(G)/p)}. Write e=ecc_G(S) and let f count vertices outside N_(G^p)(S). By (1) with k=p+1,

    f >= max(0,e-p,2e-3p).

(The additional missing vertices, if any, are isolated vertices of G^p[S].)

For n>=3, L=n-gamma_c, by the internal-vertices/CDS correspondence. We use the classical DeLaVina-Waller inequality L+b>=n+1 and the independently A/B-accepted [Agent38 equality theorem](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), exact blob 4e82838aedcf72db31b3e2129170511ccf5f6e13: if diam(G)>=3 and L+b=n+1, G is an odd-cycle clique blow-up and hence self-centered. In particular e>0 implies L+b>=n+2 when diam(G)>=3. For diam<=2 and p>=2, S=V; for p=1, e>0 requires a noncomplete graph with a universal vertex, so gamma_c=1 and b>=3. Thus e>0 always implies L+b>=n+2. The case n=2 is immediate.

When e=0, Q<=n and there is no positive excess. For e>=1, the excess is at most

    F(e)-2,   F(e)=2 ceil(e/q)-max(0,e-p,2e-3p).

For q=1, F(e)<=3p directly from the last term. For q>=2, on 1<=e<=p the maximum is 2 ceil(p/q). For p<e<=2p, F(e)=2 ceil(e/q)-e+p; within each ceiling block it decreases, and successive jump-start values differ by 2-q<=0. The first jump strictly after p occurs at e=q(floor(p/q)+1) + 1 if p is not divisible by q, except that e=p+1 might still belong to the initial block. More explicitly write p=aq+r, 0<=r<q. If r=0, the first jump is p+1 and its value is 2a+1. If r>0, the value at p is 2a+2, and the first subsequent jump has value 2a+3-q+r<=2a+2. If a jump lies beyond 2p, it is irrelevant to this interval. For e>=2p, F(e)=2 ceil(e/q)-2e+3p and is nonincreasing at every integer step. These facts give exactly the claimed upper bounds for c(p,q).

## 4. A triangle-ear cycle lemma (independent invariant derivation)

Start with cycle C_m, m>=5. Choose a nonempty matching of r cycle edges, and on each chosen edge uv add a new vertex w adjacent precisely to u,v and, optionally, the first vertex of a pendant path of length s>=0 attached to w (s new vertices). Let T=sum s. Then n=m+r+T and

    b=m+T,    gamma_c=m-2+T,    L+b=n+2.                    (2)

The r triangles are vertex-disjoint, so b<=n-r. Delete one base endpoint in one triangle and delete the ears of the other triangles. The remaining graph is a forest: every surviving ear attaches to at most one base vertex, and the base cycle is broken. Hence b=n-r. (Pendant paths remain as trees or isolated path components.)

A connected dominating set must contain a base vertex: otherwise it is confined to one ear/path component and cannot dominate the rest of the cycle (m>=5). Every pendant path of positive length forces its ear and its s-1 internal path vertices into the CDS, by connectedness to the cycle and domination of the terminal leaf. The selected base vertices induce a connected interval of the cycle, since no outside path connects distinct base vertices except a triangle ear joining adjacent ones. An omitted interval of length >=3 has a middle vertex with neither base neighbor selected; any ear that could dominate such a vertex has both base endpoints omitted and could not connect to the selected base. So at most two base vertices may be omitted. For the upper bound select all base vertices except both endpoints of any unchosen cycle edge (such an edge exists because the chosen edges form a matching), and select all forced ear/path vertices. This is connected and dominates all base and ear/path vertices. Thus (2) follows.

For distances in this graph, base-to-base distances equal cycle distances. For an ear w_j on edge E_j=(j,j+1) modulo m, the distance from a base vertex v to the pendant tip of length s is 1+s+min(d_C(v,j),d_C(v,j+1)). Distances between two different ear tips are their path lengths plus 2 plus the minimum distance between their base endpoints. These follow because any ear detour between adjacent base vertices can be shortened to their edge.

## 5. Sharpness for every pair p,q

First p>=2 and q=1. Put a=ceil(p/2), t=2a, d=p-1, R=3p, and use C_(2R). Put ears with pendant paths of length a on E_(-a) and E_a, and an ear with pendant length d on E_R. All three edges are pairwise vertex-disjoint. Formula (2) applies.

Every base vertex has eccentricity >=R. For an ear tip of length s on E_j, the base vertices farther than R from it are exactly the 2s consecutive base vertices of the interval [j+R-s+1, j+R+s] modulo 2R (empty if s=0); use the explicit cycle distance formula. Consequently the noncentral base vertices are precisely the two disjoint intervals

    I=[R-t+1,R+t] and J=[-d+1,d].

Indeed the two intervals contributed by the length-a tips are consecutive, with union I, and the length-d tip contributes J. All other base vertices have eccentricity exactly R. There are two nonempty center intervals of length R-t-d>=p>=2, so every center has a center neighbor. Each of the three ears has eccentricity >R: the remote ear is at distance R-a+1+a=R+1 from an original tip; each original ear is at distance R-a+1+d=R+p-a>R from the remote tip. The corresponding pendant vertices are farther still. Thus rad(G)=R, S is exactly the base complement of I union J (R divisible by p).

The maximum base depth in I is t, in J it is d. The remote ear has depth t+1 and its tip depth t+1+d=t+p. An original ear has depth max(1,d-a), and its tip depth a+max(1,d-a)=max(a+1,d)<=p. Therefore e=t+p and the only depth >p vertices are the 2(t-p) deep base vertices in I and the p vertices of the remote ear/path. Hence f=2t-p=2e-3p, and Q(p,1)-(L+b)=3p-2.

For p=2 this is the promised 18-vertex graph: C_12, ears on E_(-1),E_1,E_6, each with a leaf. It has b=15,gamma_c=13,L=5, S={2,3,4,9,10,11} in this indexing, e=4, f=2 (remote ear and leaf). Thus N_(G^2) has order 16 and Q(2,1)=24 versus L+b=20. A rotation yields the equivalent indexed diagnostic witness.

Now p>=2 and q>=2. Let a=floor(p/2), b0=p-a, R=2p, and use C_(2R). Attach ears with pendant lengths a and b0 to E_(-b0) and E_a. Optionally add an ear with no pendant on E_R. These edges form a matching. The only base vertices of eccentricity >R are the 2p consecutive vertices [R-p+1,R+p], by the same antipodal interval computation. Both original ears have eccentricity R: their maximum distance to a base vertex is R, their distance to each other is p+1, their distance to any pendant vertex at the other ear is <=p+1+b0<=2p=R (since b0<=p-1), and their distances to the optional remote ear are <=R. Pendant vertices have eccentricity >R from the base alone. The optional remote ear has eccentricity >R because one of the original tips is at distance R+1+|a-b0|. Therefore S consists of the center base interval and both original ears, all nonisolated. The excluded base interval has maximum depth p. Without the remote ear e=p and f=0; with it e=p+1 and f=1. The pendant tips have depths a,b0<=p-1. Equation (2) holds in either case. Choose the remote ear iff q divides p. This attains respectively 2 floor(p/q) or 2 floor(p/q)-1, exactly the claimed maximum.

The remaining p=1,q=1 case is attained by Agent51's eight-vertex graph (its radius in G is 2 and its ordinary centers are the same as the square centers, see Section 6). For p=1,q>=2, use P4 with S the two middle vertices, e=1, N_G(S)=V, L+b=n+2. These also establish exact maxima.

All three ear-cycle constructions permit positive clique blow-up of a base or ear vertex in one of the original two triangles at depth <=p. The triangle clique partition then still bounds b by its original value, and an attaining bipartite set lifts by representatives. CDS size is preserved by projection/lifting, and distances between groups and eccentricity labels remain unchanged. No additional vertex outside N_(G^p)(S) appears. Hence the maxima persist at all orders at least the displayed seed orders (7p+2ceil(p/2)+2 for q=1,p>=2; 5p+2 or 5p+3 otherwise).

## 6. Independent review B of the original and the four readings

Primary [WOWII catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), exact indexed HTML row accessed 3 Dec 2026: #186, announced Aug 8 2005, marked open. It asserts the bound L+b >= |N(C(G^2))|+2 ecc(C(G^2)) for connected simple n>=2. Its definitions explicitly use N_G(S) as all vertices adjacent to at least one vertex of S and set eccentricity as maximum distance to S, without resolving the ambient metric of the displayed formula. Scoped searches for the row and eccentricity/neighborhood combination located the catalogue and no prior explicit counterexample; this is bounded evidence, not an exhaustive priority certification.

Reconstruct Agent51's exact 13-vertex graph as the p=2 optional-remote-ear construction in Section 5: take cyclic base order (0,1,3,7,5,11,12,4); ears 2,8,6 on base edges 1,4,7 respectively, with pendant leaves 10 at 2 and 9 at 6. The triangle-ear lemma gives b=10,gamma_c=8 independent of the author's case split; the antipodal-interval computation gives radius 4, the six centers {0,1,2,3,4,6}, base complement depths 1,2,2,1 on the opposite arc, remote ear depth 3, and two leaves depth 1. Hence f_G=3, f_square=1, e=3 and both uniform RHS equal 16, versus L+b=15. Independent complete adjacency-mask enumeration and BFS reproduce these exact values (script below). Positive clique blow-ups within the center triangles preserve b,gamma_c and the two missing neighborhoods, giving simultaneous violation one at every n>=13. This independently reconstructs the full proof, **ACCEPT B** exact author pin 2bde62ef91ef6658f4dd82354cbaa2cdc6e6ce70. The earlier eight-vertex witness (exact pin fa34e2b88747d7ddec99e659a84ff117faffa1e6) also independently reproduces b=6,gamma_c=4, rad=2, ordinary/square centers {2,6,7}, e=2, N_G size7, L+b=10<RHS11. Its blow-up proof follows from the invariant alpha=3 (the triangle and 5-cycle partition), and the unchanged CDS size; **ACCEPT**.

For the uniform G reading with S=C(G^2), (1) at k=2 gives N_G+2e<=n+3; e>0 implies L+b>=n+2 by the accepted equality theorem, and e=0 is trivial. The eight- and thirteen-vertex witnesses attain the correction 1. For the uniform square reading, the general p=q=2 theorem gives correction 1. More precisely, e even or e<=2 gives Q<=n+2 by the geodesic bound; e odd >=5 gives q_3>=2e-6>=e-1 and Q<=n+2. Thus square failure occurs exactly when e=3, q_3=1, no isolated vertex in G^2[S], and L+b=n+2, recovering Agent32's criterion without the singleton-layer lemma. The weaker mixed reading N_G+2ceil(e/2) is <=n+2 for e>0 by the geodesic q_2>=e-1 and 2ceil(e/2)<=e+1; equality on P4. The stronger mixed reading is settled by p=2,q=1. This gives exact corrections 1,1,0,4 for the two uniform, weaker and stronger mixed readings, respectively. Companion novelty and independent review remain separate from the original A+B mathematical acceptance.

## 7. Reproduction and status

The independent [Python checker](../sims/center_power_agent42.py) uses adjacency masks, BFS, and full subset enumeration on the two original graphs and small members of the new family. It checked 87 sharp constructions at p=2..30, 22,500 exact arithmetic-envelope maxima, and 7,979 shell-threshold inequalities on 2,076 connected graphs (atlas plus seeded random). All PASS. No computation is required in the general proofs. Prior source/priority disposition for the original must still be finalized by the Director; do not increment the verified count prematurely. The new all-power companion is independent of the author disproof, except that its universal additive bound uses the earlier rigorously reviewed leaf-equality classification for h>=2 when e>0.
