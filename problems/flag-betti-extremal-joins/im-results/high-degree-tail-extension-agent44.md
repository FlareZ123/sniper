# Exact high-side flag Betti profile through n=4p, and the next full persistence layer

Agent 44, 2026-12-01. Analytic companion to [the high-degree profile](high-degree-profile-agent44.md), independent review and external priority pending. All fields. Here p=k+1, n=2p+s. These are companion advances, not additional numbered original-conjecture resolutions.

## Statements

For l>=1 define M_l(z)=0 for negative integer z, and for z>=0, write z=la+b, 0<=b<l, and set M_l(z)=(a+1)^(l-b)(a+2)^b. This is the maximum product of l positive integers with sum l+z, by balancing. Put C_p(j) equal to the sum of the binomial pair counts of balanced p parts on 2p+j vertices. For 0<=j<=2p,

    C_p(j)=p+2j if j<=p, and 3j if j>=p.

For 0<=j<=s<=2p let

    Q_j=(s-j)n-binomial(s-j+1,2)+C_p(j).
    m_j=Q_{j-1}-Q_j=2p+j-3 if j<=p, 2p+j-4 if j>p.
    z_j=j-1 if j<=p, j-2 if j>p.

**Theorem A.** For every p>=2, 0<=s<=2p, q>=Q_s=C_p(s), the exact maximum b_p(H)=dim reduced H_{p-1}(I(H);F) on n vertices and q missing edges is M_p(s) at q=Q_s, zero at q>Q_0, and otherwise, for Q_j<q<=Q_{j-1}, a=q-Q_j,

    U_s(p,q)=M_p(j-1)+M_{p-1}(z_j-a).

One filtration realizes all these upper-side maxima. At Q_s, the unique maximizer up to isomorphism is the disjoint union of balanced cliques, so the flag graph is balanced complete p-partite.

**Theorem B.** At n=3p+1 (s=p+1), the exact remaining pointwise values below Q_s=3p+3 are 2^p at q=3p+2, 2^(p-1) at q=3p+1, 2^(q-2p-1) for 2p+1<=q<=3p, and zero otherwise. One filtration attains every pointwise maximum, and unrestricted total degree-(p-1) persistence equals

    (12p-3) 2^(p-1) - 3p + 1.

**Theorem C.** For n=3p+r, 2<=r<=p, no filtration attains every pointwise Betti maximum. In particular the sum of pointwise maxima is strictly greater than the unrestricted temporal optimum.

## 1. Preliminary inequalities

Use augmented chains, with reduced H_{-1} of the empty-vertex complex equal to the coefficient field. The vertex deletion inequality is

    b_p(H)<=b_p(H-v)+b_{p-1}(H-N[v]).                     (1)

An isolate kills all reduced homology. If v is a leaf with neighbor u, the deletion term for u vanishes and the relative exact sequence gives b_p(H)=b_{p-1}(H-N[u]).

We use the minimum-degree neighbor deletion lemma, as in [Agent 6](dense-all-degree-agent6.md). If v has minimum degree d>=1 and neighbors u_1,...,u_d, apply (1) deleting these neighbors successively; after deleting all, v is isolated. Thus

    b_p(H)<=sum_i b_{p-1}(H-R_i),
    R_i=N_H[u_i] union {u_1,...,u_{i-1}}.                 (2)

Each |R_i|>=d+1 and the number of incident edges removed is >=binomial(d+1,2), since all vertices in the current graph have degree at least d and each incident edge is counted at most twice. Following a maximal nonzero branch until homology index zero (necessarily the empty graph) yields p positive factors d_i, with product bounding b_p and sum(d_i+1)<=n. In particular b_p<=M_p(n-2p) (including zero for insufficient vertices). Equality at q=C_p(s) requires d_i balanced and every removal size exactly d_i+1: any smaller sum gives a strictly smaller product. The incident-edge lower bounds then sum exactly to q, so each is tight, every vertex in each removed block has degree d_i, and no edges leave that block in the remaining graph. Thus the original graph is the disjoint union of the balanced cliques. Conversely their join has the asserted rank.

For any l>=1, M_l(z) is a nondecreasing discrete convex sequence on all integers, using zero for negative arguments. Each increment while balancing a+1 and a+2 factors is a product of the other l-1 factors, nondecreasing within each round and unchanged at its boundary. Hence for integers z<=e and h>=0,

    M_l(z+h)-M_l(z)<=M_l(e+h)-M_l(e).                    (3)

Also adjoining factors yields M_{l+t}(z+sum_i(d_i-1))>=M_l(z) product_i d_i for positive integer d_i.

Extend U to all q by the plateau M_p(s) for q<=Q_s. It is nonincreasing: the link term decreases within a block and the boundary values match successive balanced products. In particular for s>=1,a>=1,

    U_s(p,Q_s+a)<=M_p(s-1)+M_{p-1}(z_s-a),                (4)

including a beyond the last block (then the right hand side is the plateau M_p(s-1)). For s=0 the bound is zero above Q_s. For all s<=2p and q>=Q_s+a,

    U_s(p,q)/M_p(s) <= 1/2+(1/2)2^(-a) if s<=p,
                    <= 2/3+(1/3)(2/3)^a if s>p.         (5)

Indeed z_s is the surplus of the balanced (p-1)-factor link at the final attachment, and each unit decrease in its surplus decreases product by a factor at most 2/3 (at most 1/2 in the first case). For p=1, n<=4, the peak is the complete missing graph and no larger q exists.

## 2. Upper-side proof: induction except for subcubic final block

Induct on n, using the earlier exact profile for s<=p and the universal vertex bound for p=1. Hence assume p>=2, p<s<=2p, q>Q_s, b_p(H)>0. Maximum missing-degree d>=3, since Q_s=3s>n. Let A=n-1. If d>=s+2, the link in (1) has too few vertices. By induction b_p<=U_{s-1}(p,q-d)<=U_{s-1}(p,q-A)<=U_s(p,q), because Q_j(p,s)=Q_j(p,s-1)+A for j<=s-1, and U_s>=M_p(s-1) for q<=Q_{s-1}. This covers q>Q_0 as well.

Otherwise 3<=d<=s+1, q<=dn/2<=Q_0 (the difference Q_0-(s+1)n/2 is s(p-1)). Set e=s+1-d, so 0<=e<=s-2<=2(p-1). The link is bounded by L=M_{p-1}(e), and the deletion term by D=U_{s-1}(p,q-d). Write q=Q_j+a in block j, a>=1. When j<=p, let u=s-j>=1. If e>=j-1 then d<=u+2 and

    Q_j-(u+2)n/2=(u-1)p+s-2u+u(j-1)/2>=s-2>=0,

contradicting q>Q_j. Thus e<=j-2. Set h=a+e-j+1, giving q-d=Q_{j-1}(p,s-1)+h. If h<=0 then D<=2^(j-1) (q-d>=Q_j(p,s-1)+j, beyond the extra-power part of interval j), and L<=2^(j-1-a). If h>0 and e<=j-3 then D<=2^(j-2)+2^(j-3), L<=2^(j-3). If h>0 and e=j-2, h=a-1 and D<=2^(j-2)+M_{p-1}(j-1-a), which proves the desired sum bound.

For j>p write j=p+t, u=s-j. If u>=1 and e>=j-2, then d<=u+3, whereas

    Q_j-(u+3)n/2=(3u-3)p/2+(u+3)t/2-2u>=0.

For u=1 this is 2t-2>=0, and for u>=2 use p>=2,t>=1. Thus e<=j-3 whenever j<s. For j=s we have e<=j-2, and equality only at d=3.

Set z=j-2-a and h=a+e-j+2. Then q-d=Q_{j-1}(p,s-1)+h. If h<=0, D<=M_p(j-1): for j=s this is the overall bound, otherwise q-d>=Q_j(p,s-1)+j-1 since q-d-Q_j(p,s-1)=a+2p+e-2 and j<=2p. The link contribution is <=M_{p-1}(z).

If h>0 and j=p+1, set ell=p-1-e>=0. We have h=a-ell, so by the previous block formula

    D<=M_p(p-1)+M_{p-1}(z+ell),  z=p-1-a<e.

By (3), M_{p-1}(z+ell)+M_{p-1}(e)<=M_{p-1}(z)+M_{p-1}(p-1). Adding proves D+L<=M_p(p)+M_{p-1}(z).

If h>0 and j>=p+2 with e<=j-3, put ell=j-3-e>=0. Here h=a-1-ell, and

    D<=M_p(j-2)+M_{p-1}(z+ell), z<e.

Use (3) and M_p(j-1)-M_p(j-2)=M_{p-1}(j-3) to obtain the desired D+L<=M_p(j-1)+M_{p-1}(z). These block bounds on D also hold beyond the previous block by monotonicity.

The only remaining case is d=3, j=s>=p+2. We prove it separately using (2).

## 3. The subcubic final-block lemma

Write s=p+r, 2<=r<=p-1 (r=p would give q<=3n/2=Q_s), n=3p+r, M=2^(p-r)3^r, q=3p+3r+a, a>=1. The target is

    b_p(H)<=2M/3+M_{p-1}(s-2-a).                         (6)

It is at least 2M/3, and at a=1 equals 8M/9. We may assume no isolates. For reducing p by one and the vertex count by t=3,4,5,6, the vertex-bound ratios to M are respectively 1/2,1/3,2/9,at most 4/27, by explicit balancing (t=6,r=2 gives 1/9). For t=2 the ratio is 3/4 if r<=p-2 and 2/3 if r=p-1 (the latter residual has one factor 4). Reducing p by two and the vertex count by at least six gives a bound M/4 by adjoining two factors 2.

### Leaves and isolated cliques

If there is a K2 component, remove it and shift p down by one. For a=1 the vertex bound <=3M/4 suffices. For a>=2 and r=p-1 the vertex bound <=2M/3 suffices. Otherwise the remaining graph has n'=3(p-1)+(r+1), q'=q-1, and peak edge count 3p+3r. Its excess a-1>=1 yields at most 8/9 of its vertex bound by induction and (5), hence <=(8/9)(3/4)M=2M/3. If a leaf belongs to a larger component, collapse at its neighbor, removing at least three vertices, giving <=M/2.

If there is a K3 component, remove it with rank factor 2 and p shifted down one. The remaining graph has s'=s-1, r'=r, peak Q_s-3 and the same excess a. Its high-side bound (4) times 2 is <=2M/3+2M_{p-2}(s-3-a), at most (6) by adjoining a factor 2. If the remaining order is 4(p-1), high q is impossible in a subcubic graph. Likewise a K4 component can be removed with rank factor 3, giving s'=s-2,r'=r-1>=1, the same excess a, and bound <=2M/3+3M_{p-2}(s-4-a)<= (6) by adjoining a factor 3.

### A vertex of degree two

Assume no leaves and no isolated K3. Let v have neighbors u,w. If they are nonadjacent and at least one has degree three, order that neighbor first in (2). Both removal sets have at least four vertices, giving <=2M/3. If they are adjacent and both have degree three, both removal sets again have at least four vertices.

If u,w are adjacent and exactly one, say w, has degree three, the vertices u,v,w form a pendant triangle with its single external edge wy. Formula (2), ordering u then w, bounds b_p by b_{p-1}(J)+b_{p-1}(J-y), with J=H-{u,v,w}. For a=1 the vertex bounds give M/2+M/3=5M/6<8M/9. For a>=2, J has order n-3 and peak Q_s-3, edge count q-4, excess a-1; J-y has order n-4, peak Q_s-6, edge loss deg_H(y)+3<=6, excess >=a. By induction and (4) the bounds add to at most

    M/3+M_{p-2}(s-2-a)+2M/9+M_{p-2}(s-4-a).

Here M_{p-2}(s-2-a)<=M_{p-1}(s-2-a) by adjoining a factor 1, and M_{p-2}(s-4-a)<=M/9 by adjoining two factors 3 and monotonicity. Thus (6) holds.

If u,w are nonadjacent and both degree two, remove N[u]={u,v,z} first, and N[w] union {u} second. The latter branch is bounded by M/3. In the first branch w is isolated (zero) or a leaf, with surviving neighbor y. If w is not in a K2 component, collapsing at y deletes at least three additional vertices and lowers p again, giving <=M/4. The sum is <=7M/12. If w is in a K2 component in the first branch, the assumption of no original leaves implies y originally had a neighbor among u,v,z; the first two have full degree two, so that neighbor is z, and deg_H(y)=2. This forms a five-cycle v,u,z,y,w. If z has degree two it is an isolated C5 component, whose independence complex is a five-cycle of rank one in degree one. Removing it shifts p down two and removes five vertices; the bound is <=M/2 by adjoining factors 1 and 2. If z has degree three, use u as the degree-two vertex in the already settled nonadjacent-neighbor case (neighbors v,z, one degree three).

### Cubic graphs

Only cubic graphs without K4 components remain. Cubicity implies a=3(p-r)/2, a positive multiple of three. If triangle-free, choose any vertex in (2). Removal sizes are 4,5,6, with vertex bounds summing to at most (1/3+2/9+4/27)M=19M/27. For a=3 this is below (6): when r=2 its ratio is 13/18, when r=3 it is 20/27, and when r>=4 it is 62/81, by balancing and p-r=2. For a>=6 improve all branch bounds: a removal set R of size t is connected (N[u_i] contains the pivot, and each previous neighbor is adjacent to it). Its internal edge count E_R>=t-1. In a cubic graph its incident-edge count is 3t-E_R. The residual balanced peak is Q_s+6-3t, except t=6,r=2 where it is one larger (the residual has one pair among triples). Thus the residual excess is >=a+t-7, with at most the indicated subtraction of one, in particular >=3. All residual orders are within the induction window, and (5) bounds their rank by <=62/81 of their vertex bound. Hence their sum is <2M/3.

If there is a triangle, choose a vertex v on a triangle v,u,w with third neighbor z not adjacent to u or w. Such a choice exists: if the third neighbor is adjacent to both we have an excluded K4 component, and if adjacent to just one we have a diamond whose nonshared endpoint has an external third neighbor not adjacent to the two saturated shared vertices. Order z,u,w in (2). Removal sizes are 4,5,5, and the latter two contain the triangle and at least two other internal edges, so E_R>=5. Their residual excess is >=a-1, while the first has excess >=a-3. If a=3 and r=2, the latter two branches have r'=0 and excess >=2, each <=(3/4)(2M/9) by (5); first <=M/3, total <=2M/3. If a=3 and r>=3, the latter two are each <=(8/9)(2M/9), giving total <=59M/81<20M/27, below (6). If a>=6 all excesses are >=3, so (5) gives total <=(62/81)(7/9)M<2M/3. This finishes the subcubic lemma and the induction.

## 4. Simultaneous high-side witness

Start from the matching core with s isolated extra vertices in the flag graph (missing graph Q_0). At each step attach a new extra to a smallest existing part, adding edges to the other p-1 parts until all such edges are present. First give it two neighbors in each other part, then increase neighbor counts as evenly as possible, capped by the other part sizes (balanced). The link has no degree-(p-1) homology (the designated part is absent). Its degree-(p-2) rank is zero before the first 2p-2 edges, subsequently the balanced product M_{p-1}(number of edges added-2p+2). The previous graph is multipartite, homology concentrated in degree p-1; the deletion-link exact sequence therefore adds the link rank to M_p(j-1). Unprocessed isolates do not affect positive-degree homology. Since m_j-2p+2=z_j, all high-side values are attained.

## 5. The complete next layer n=3p+1

Recall from the previous profile the universal cycle-space bound b_p(H)<=2^(q-n+p) if b_p>0, and q>=n-p. Total reduced Betti rank is at most 2^(q-n+c), where c is number of components: forests give rank <=1 by leaf reduction, and deleting a vertex on a cycle decreases the cycle rank in both terms of (1). The join formula implies c<=p when b_p>0. This proves the claimed bound for q<=3p.

For q=3p+1 or 3p+2, let t=q-n+p=p or p+1. If c<=p-1 the same bound improves to 2^(t-1). Otherwise c=p, and b_p=product d_i of the reduced H_0 ranks of the components. Each component of cycle rank l_i has d_i<=2^l_i. Its complement has d_i+1 components, so l_i>=binomial(d_i,2). If d_i<2^l_i then in fact d_i<=2^(l_i-1): for d_i=1,2 immediate, and d_i>=3 implies d_i<=2^(binomial(d_i,2)-1). If every component is tight, it is a triangle (d_i=2,l_i=1) or a star (d_i=1,l_i=0) by the earlier profile's equality classification. At t=p this would be p triangles, contradicting n=3p+1; at t=p+1 there are too many triangles. Thus at least one half-factor loss occurs and b_p<=2^(t-1), as desired.

The high-side witness ends at one K4 and p-1 triangles in the missing graph. Insert the three edges of a triangle on three of the K4 vertices into the flag graph successively, reducing that factor's rank from 3 to 2, then 1, then still 1. The remaining missing component is a four-vertex star. Then insert one internal edge from each triple; rank halves at each step. This attains every low-side bound. The first p attachment blocks through the all-triples stage (one extra still isolated) contribute (3p-2)(2^p-1)+1, by the previous exact profile at n=3p, excluding its postpeak stages. The final block adds (3p-3)2^p+(2^p-1). The postpeak stages contribute 5*2^(p-1)-1. Their sum is (12p-3)2^(p-1)-3p+1. Includes p=2,n=7 (value 37).

## 6. Failure of simultaneous attainment for two or more fourth vertices

Let 2<=r<=p and M=2^(p-r)3^r. Any simultaneously pointwise-optimal filtration must pass through the unique peak, r quadruple parts and p-r triple parts. For the next two stages below Q_s, inserting one internal edge in each of two different quadruple parts produces rank (2/3)M and (4/9)M respectively. Since subsequent edges must be internal to parts, to have rank at least (4/9)M after two insertions, the optimizer must use precisely this pattern: two edges in the same quadruple part reduce its reduced H_0 rank to one, and any triple insertion is a factor 1/2 rather than 2/3. At the third insertion there can be no redundant edge within an existing connected component (each nontrivial component is a single edge). The best rank is at most (8/27)M (a third fresh quadruple), or (2/9)M if r=2. But there is a graph at that same q with rank M/3: insert three edges forming a triangle within a single quadruple part, leaving it with reduced H_0 rank one and all other factors unchanged. Since M/3>8M/27, no filtration can meet the pointwise envelope. The argument does not assume the exhibited lower bounds are unrestricted maxima; any simultaneous optimizer would have to meet at least those bounds.

## 7. Evidence and limits

Direct supplementary F2 checker: 803 high-side witness stage comparisons (p=2,...,5, p+1<=s<=2p; final peak descriptor checked twice), 22 additional low-side stages at s=p+1, and 120 subcubic inequalities from degree-preserving switches and cross-component edge additions to balanced missing graphs. All passed. Proofs analytic and independent of tests. The low-side full profile and temporal optimum remain open for s>=p+2; Theorem C demonstrates the need for a temporal argument. No extra original-conjecture count or external-priority claim.
