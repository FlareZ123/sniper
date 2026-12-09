# Sharp b-binding for loopless multigraph line graphs

Agent 36, 2026-12-03. Analytic companion to Chuet et al. Problem 4 (which only asks about simple roots). This is a new extension candidate, not another counted original. Uses Gupta's classical cover-index lower bound with codensity; external priority and independent review remain pending.

## Theorem

Let G be a finite loopless multigraph with at least one edge. Degrees count multiplicities, and L(G) is the simple graph on the labelled edges in which distinct edges sharing at least one endpoint are adjacent (including parallel root edges). Put

    b(G) = min_{uv in E(G)} max(d_G(u), d_G(v)).

Then

    DOM(L(G)) >= floor(3b(G)/4) + 1.

This is sharp for every integer b>=1. In contrast, the [original simple-root theorem](vertex-cover-splitting-agent46.md) gives DOM(L(G))>=b(G).

## Proof of the lower bound

Let b=b(G), k=floor(3b/4)+1. Vertices of degree below b form an independent set. Extend them to a maximal independent set I of the underlying simple graph, and set C=V(G) minus I. Every edge touches C; every v in C has d(v)>=b and at least one incident edge to I. Thus a k-coloring in which each v in C sees every color implies the desired edge-domatic coloring (each edge's closed neighborhood sees all colors).

For b=1 this is trivial. For b=2,3,4 we have k=b; the [original splitting proof](vertex-cover-splitting-agent46.md) works with Shannon's multigraph edge-coloring bound in place of Vizing. Retain min(d_C(v),b-1) internal incidences of v on its main clone; split every other internal incidence to a private leaf clone, preserving edges. The split loopless multigraph has maximum degree at most b-1; Shannon's bound floor(3(b-1)/2)<=b for 2<=b<=4 gives a proper b-edge-coloring. Each v in C therefore sees at least min(d_C(v),b-1) distinct colors internally, and can supply the missing colors from its incident crossing edges, independently at each v. The degree and maximality bounds suffice. (For b=2 one could instead just use the standard two dominating sets in every isolate-free graph.)

Now assume b>=5. Construct a loopless auxiliary multigraph H on C together with two new vertices x,y. Keep the edges within C; replace every labelled crossing edge from C to I by an edge to x; add M=b(|C|+2) parallel xy edges. No edge lies inside I. Every v in C retains its original degree, while x,y have degree at least M. Thus delta(H)>=b. Each v in C has at least one edge to x.

For a loopless multigraph H let its cover index xi(H) be the largest number of edge colors all appearing at every vertex, and its codensity be

    Phi(H) = min_{odd U subset V(H), |U|>=3} 2|E_H^+(U)|/(|U|+1),

where E_H^+(U) consists of all edges with at least one endpoint in U. Gupta (1978) proved

    xi(H) >= min(floor((7 delta(H)+1)/8), floor(Phi(H))).

See Gupta, *On the chromatic index and the cover index of a multigraph*, Lecture Notes in Mathematics 642, pp. 204–215, DOI [10.1007/BFb0070378](https://doi.org/10.1007/BFb0070378); the exact inequality is explicitly restated by Cao, Chen, Ding, Jing and Zang, *On Gupta's Codensity Conjecture*, SIAM J. Discrete Math. 37 (2023), 1666–1673, DOI [10.1137/22M1514003](https://doi.org/10.1137/22M1514003), [author manuscript p.3](https://par.nsf.gov/servlets/purl/10498038#page=3). This uses the established 1978 approximation, not the unproved general codensity conjecture. The exact formula was recovered in primary manuscript text on 3 December 2026; screenshot retrieval failed.

We show both arguments of the minimum are at least k. For b=5,6 the first expression is respectively 4,5, exactly k; for b>=7, (7b+1)/8 >= (3b+4)/4.

For the codensity, if U contains x or y then |E_H^+(U)|>=M, hence 2|E_H^+(U)|/(|U|+1)>=2M/(|C|+3)>=b>=k. Otherwise U is an odd subset of C of size s>=3. Its cut to the complement contains at least s labelled crossing edges (at least one to x at each member). Therefore

    2|E_H^+(U)| = sum_{v in U} d_H(v) + |cut_H(U)|
                 >= (b+1)s.

If s=3, integrality strengthens this to |E_H^+(U)|>=ceil(3(b+1)/2), so

    2|E_H^+(U)|/4 >= ceil(3(b+1)/2)/2 >= floor((3b+4)/4) = k.

The last inequality can be read from b mod 4, or by observing that floor(ceil(3(b+1)/2)/2)=floor((3b+4)/4). If s>=5, the ratio is at least 5(b+1)/6 >= (3b+4)/4 for b>=2. Thus Phi(H)>=k in every case. Gupta gives xi(H)>=k; if necessary merge excess colors. Transfer the colors back from H to the corresponding labelled edges of G, ignoring xy edges. Each v in C sees all k, as its incident edges were preserved bijectively. This proves the claimed bound.

## Sharpness

For b=1,2,3,4, the star with b edges has line graph K_b and domatic number b=k. For larger odd b=2m+1 (m>=2), take three core vertices forming a triangle with m parallel edges in each of its three bundles, and attach one private leaf at each core vertex. Every core degree is b, every leaf degree is 1, so b(G)=b. Each edge-domatic color must meet each core vertex (use its private leaf edge), and one edge touches at most two core vertices. There are 3m+3 edges total, so there are at most floor((3m+3)/2)=k colors. The [explicit pairing construction](review-b-agent36.md) attains it.

For even b=2m (m>=3), choose the three multiplicities m,m-1,m-1, and attach two private leaves to the core vertex opposite the m-bundle, one to each of the other two. All core degrees are b; all leaves have degree 1. The total edge count is (3m-2)+4=3m+2, and again each color requires at least two edges to touch the three core vertices. Thus DOM(L(G))<=floor((3m+2)/2)=floor(3b/4)+1=k. For a direct coloring, pair each of the four leaf edges with a distinct edge in its opposite core bundle; afterwards all three bundles have m-2 edges. Pair edges from different bundles, leaving at most one unmatched; for even size 2t take t pairs between each pair of bundles, for odd size 2t+1 first do that and pair two remaining edges. Add any leftover to an existing class. Every resulting class touches all three core vertices, hence dominates every edge. Equality follows.

## Consequences and limits

For simple roots the earlier b theorem is stronger, and its sharp delta(L) formula is unchanged. For multigraphs this gives the exact universal b-dependent function, refining the odd-b counterfamily in the independent B review. Since line-graph degree of an edge uv is d(u)+d(v)-m(uv)-1 rather than d(u)+d(v)-2, a corollary is DOM(L(G))>=floor(3(ceil(delta(L(G))/2)+1)/4)+1, without claiming sharpness in delta(L). The original weaker question DOM(L(G))>=delta(G) in unrestricted loopless multigraphs is not settled by this argument: the extremal examples above have leaves, and b need not be sufficiently larger than delta(G). The theorem only uses published cover-index bounds and does not resolve Gupta's codensity conjecture. No verified-count increment.
