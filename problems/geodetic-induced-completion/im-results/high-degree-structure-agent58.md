# High-degree structure in diameter-two geodetic hosts

Agent58, 2026-12-13. Author-level mathematical reduction and parameter exclusions; independent review and literature priority check pending. This is progress toward Gorovoy–Zmiaikou §5.2, not a resolution of the unrestricted question. The derivations use Stemple's established two-degree theorem as quoted in the [earlier reduction](diameter-two-reduction-agent13.md); they do not assume any purported exhaustive list of four irregular constructions.

## 1. Exact matrix formulation

Let G be a finite nonregular, two-connected diameter-two geodetic graph with no universal vertex. Write K>k>=2 for its high and low degrees and t=K-k+1>=2. Let X,Y be its high and low sets of sizes h,l, respectively. By Stemple, Y is independent, a mixed edge is in no triangle, all high-high maximal cliques containing an edge have size t+1, and |G|=Kk+1. Write B for the adjacency matrix on X, C for the 0/1 X-by-Y incidence matrix, R=I+B, and c=C 1 for the vector of counts of low neighbors. The high-graph degree of x is K-c_x. Each high neighborhood in B is a disjoint union of t-cliques, so t divides K-c_x. (Throughout J and 1 have the dimensions required by the equation.)

The following identities are exact:

    C^T C = (k-1) I_l + J_l,
    R C = J_(h,l),
    R^2 = t R + (k-1) I_h + J_h - C C^T,
    R 1 = (K+1)1 - c,
    R c = l 1.

The first follows from the degree k of each low vertex and the unique common high neighbor of distinct low vertices. For the second, a high vertex x and low p either are incident, in which case there is no mixed triangle, or have exactly one common high neighbor. For the third, on the diagonal use R^2_xx=K+1-c_x; on an edge xy in B use R^2_xy=t+1 and (CC^T)_xy=0; on a nonedge use the unique common neighbor in G. The last two follow from degrees and RC=J.

Conversely, suppose B is simple, C binary, its column sums are k, and these first four identities hold for integers K=k+t-1>k>=2. The graph with adjacency blocks B,C,C^T,0 has the prescribed degrees. The same off-diagonal checks show every distinct nonadjacent pair has exactly one common neighbor. Thus it is geodetic of diameter at most two. This gives an exact incidence-matrix search formulation.

Each low neighborhood is an independent perfect 1-code in B: its closed radius-one neighborhoods partition X. Two different such codes meet in exactly one high vertex. Distinct high vertices at distance 1 or 2 in B belong to no common code; all other distinct high pairs belong to exactly one common code.

### Spectral and length-four restrictions without regularity of B

The columns of C are independent over the reals since C^T C=(k-1)I+J is positive definite. The subspace C(1^perp) has dimension l-1 and is annihilated by R. It is orthogonal to span{1,c}. The latter span is invariant; when c is nonconstant its eigenvalues are the roots of z^2-(K+1)z+l. On the orthogonal complement of span(1,im C), the eigenvalues are roots of z^2-tz-(k-1). In particular R has at most five distinct eigenvalues (at most four if c is constant). A connected B therefore has diameter at most four: otherwise I,B,...,B^4 would be linearly independent of B^5 by entries at successive distances, contradicting the degree-five minimal-polynomial bound.

For distinct x,y sharing a low neighbor, R_xy=R^2_xy=0. Multiplying the third identity by R gives
    R^3 = tR^2 + (k-1)R + (K+1)J - c 1^T - 1 c^T.
Thus their number of length-three B-paths is K+1-c_x-c_y, necessarily nonnegative. If it is zero, multiplying again gives R^4_xy=c_x c_y-l. Hence c_x+c_y<=K+1 and, in the equality case, c_x c_y>=l. If B is connected and equality holds then c_x c_y>l (otherwise no path of length <=4). These are direct local constraints on every low code.

## 2. Classification when the high graph is disconnected

Suppose B has at least two connected components. Restrict C and R to a component i, writing C_i,R_i. For different i,j we have C_i C_j^T=J since cross pairs have no common high neighbor. Multiplying by R_j on the right, using R_j C_j=J, yields
    c_x = 1+deg_B(y)   (x in i, y in j).
Consequently every component is regular. Put a_i=1+its degree; all its vertices have K+1-a_i low neighbors.

### 2.1 Three or more components (or disconnected regular B)

All a_i must equal a, and c_x=a everywhere. From Rc=l1, l=a^2. Regard the l low vertices as points, the high vertices as blocks of their low-neighbor sets, each of size a. Every distinct pair of points is on exactly one block; every point lies on k blocks. Here a>=2 since otherwise K=1. Counting pairs through a point gives k=a+1, and counting incidences gives h=a(a+1). For a fixed block the number of blocks meeting it, excluding itself, is a(k-1)=a^2, so precisely a-1 other blocks are disjoint from it. Its a-1 B-neighbors are disjoint blocks, hence are exactly those disjoint blocks. As a_i=a and all a-1 neighbors are disjoint, the component case may be concluded as follows: t=K-k+1=(2a-1)-(a+1)+1=a-1, so a connected component of degree t with neighborhoods union of t-cliques is K_a. Thus the blocks partition into parallel classes of a disjoint blocks, and every off-block point lies in the unique disjoint block of that class through it. Together with the unique joining block axiom, this is a finite affine plane of order a. G is its classical point/line geodetic graph. In particular there are actually a+1>=3 high components.

### 2.2 Exactly two components

Let their closed-neighborhood sizes be a<=b. Their high vertices have respectively b and a low neighbors, so K=a+b-1 and l=ab. Each perfect code intersects component i in a fixed integer n_i=|X_i|/a_i>=1. We have
    n_1+n_2=k,
    n_1(b-1)+n_2(a-1)=ab-1.
The second equation counts other low points sharing a block with a fixed low point.

If a=1, the first component is one isolated high vertex adjacent to all b low vertices. Put r=n_2=k-1. The second component has br vertices, partitioned into b fibers of size r by their unique low neighbors. Each vertex has exactly one neighbor in each other fiber, by RC=J; hence each pair of fibers is joined by a perfect matching. Vertices of the same fiber have no common B-neighbor; distinct fibers' nonadjacent pairs have exactly one. For r=1 this is the usual pyramid. For r>1, same-fiber distinct vertices are at distance three (take a neighbor of the second, which is at distance two from the first); all other pairs have distance at most two. It is an antipodal distance-regular r-cover of K_b with c_2=1 and array
    {b-1,r-1,1; 1,1,b-1},   t=b-r.
Indeed adjacent vertices have t-1 common neighbors, distance-two pairs have one common neighbor and exactly one neighbor of the second in the first's fiber, and all b-1 neighbors of a distance-three vertex are at distance two from the first. Conversely any such cover yields a geodetic host by adding one low vertex per fiber and one high vertex adjacent to all lows, with no other new edges; direct pair checks give uniqueness. This construction is related to previously studied antipodal-cover geodetic constructions (see Tsiovkina's work on geodetic graphs and distance-regular covers); novelty is not claimed for the construction itself.

Now suppose a>=2. Set x=a-1,y=b-1,u=n_1-1,v=n_2-1. We obtain uy+vx=xy, and t=a+b-k=x+y-u-v. Since 0<x<=y, u+v<=y, so t>=x. Also t divides x (positive component degree), hence t=x. If a=b this forces both components to be cliques K_a, n_1=n_2=1, contradicting uy+vx=xy. Therefore a<b; equality u+v=y and the linear equation imply u=0,v=y. We have
    a=t+1>=3, b>a,
    K=a+b-1, k=b+1, l=ab,
    X_1=K_a, |X_2|=b^2, deg(B_2)=b-1.
The low points partition into a groups of b points, according to their unique incident vertex of X_1. Each X_2 block has a low neighbors, exactly one in each group (cross-pair incidence uniqueness), and every pair in different groups lies in exactly one X_2 block. Thus the X_2 blocks form a transversal design TD(a,b). In B_2, adjacent blocks are disjoint, nonadjacent disjoint blocks share a unique common B_2 neighbor, and the closed neighborhood of any block partitions the ab low points.

In fact B_2 is distance-regular of diameter three with array
    {b-1,b-a,a; 1,1,b-a}.
To see this, restrict R^2 identity to X_2 (k-1=b), then multiply by R_2. Since R_2 1=b1 and each block has a low neighbors,
    R_2^3=t R_2^2+b R_2+(b-a)J.
Intersecting distinct blocks therefore have distance three and precisely b-a length-three paths, giving c_3=b-a because distance-two paths are unique. All other pairs are at distance one or two. The distance-one and distance-two sphere sizes are b-1 and (b-1)(b-a), respectively, and the third has a(b-1). Thus a_1=a-2,c_2=1. The four distance matrices are in span{I,R_2,R_2^2,J}, which is invariant under multiplication by R_2 by the displayed identity. Hence intersection numbers depend only on distance; edge-counting between spheres 2 and 3 gives b_2=a, establishing the array. In particular a_2=b-a-2>=0. The structural reduction is reversible: a TD(a,b) with the stated disjoint-block adjacency and closed-neighborhood partition conditions, and with one common B_2 neighbor for every disjoint nonedge, gives a host by adding the K_a component, low points, and the prescribed incidences.

Additional arithmetic: C_2^T C_2 has diagonal blocks b I_b and off-diagonal blocks J_b. It has rank a(b-1)+1. Accordingly R_2 has eigenvalue b once, 0 with multiplicity a(b-1), and the roots of z^2-tz-b on the remaining (b-1)(b-t) dimensions. If these roots were irrational, their multiplicities would be equal. The trace would imply t(b-t)=2b, hence (a-3)b=(a-1)^2. For a=3 this is impossible, and for a>=4 it gives b=a+1+4/(a-3), so a=4,5,7 and b=9,8,9 respectively. None satisfies t=a-1 | b-1. Thus the roots are integers, say t+w and -w, b=w(w+t), w>=1. The multiplicity of t+w is
    (b-1) w^2 (w+t+1)/(2w+t).
Therefore t | w^2-1, and 2w+t divides t^2(t^2+4)(t+2) (multiply the numerator by 32 and evaluate its polynomial at 2w=-t). In particular for every fixed t there are finitely many candidates, with an explicit divisor enumeration. The case t=2 is impossible: w is odd, w+1 divides 4 by reducing the numerator modulo w+1, so w=1 or 3. The first gives b=a, the second makes the displayed multiplicity nonintegral.

## 3. Connected regular high graph: a two-parameter Shilla reduction

Suppose c_x=c is constant. Set d=K-c, the degree in B. RC=J gives l=c(d+1), and incidence counting h c=l k gives h=k(d+1). From h+l=Kk+1, obtain
    c(c-t)=k-1.
Put e=c-t>=1. Then
    c=t+e, k=ce+1, K=ce+t,
    d=e(c-1), h=(ce+1)(e(c-1)+1),
    l=c(e(c-1)+1), t | e(e-1).
If e=1, d=t, and B is a union of cliques, so Section 2.1 applies. For e>=2, R^3=tR^2+(k-1)R+(e-1)(c-1)J. Distinct blocks sharing a low neighbor have exactly (e-1)(c-1)>0 length-three paths, thus distance three. All other distinct pairs have distance one or two. The same adjacency-algebra argument as in Section 2.2 gives distance-regularity. The degree, unique common neighbors at distance two, and local clique sizes give b_1=c(e-1), c_2=1. Sphere 3 has c(k-1)=c^2 e vertices, and c_3=(e-1)(c-1); counting edges between spheres 2 and 3 gives b_2=c. The array is
    {e(c-1),c(e-1),c; 1,1,(e-1)(c-1)}.
The eigenvalues of B are d,c-1,-1,-e-1, with multiplicities 1,f,l-1,g, where
    f=e h/(c+e), g=h-l-f.
This follows from Section 1 (the two roots of R are c,-e) and trace R=h. These are Shilla distance-regular graphs, since a_3=c-1 is the second-largest eigenvalue, in the terminology of Koolen–Park, *Shilla distance-regular graphs*, European J. Combin. 31 (2010), 2064–2073. Our additional requirement is the exact family of perfect codes forming the low-incidence matrix, not merely the intersection array.

In particular for any fixed t>=3, integrality of f implies
    2e+t | t(t^2-4)(t^2-2t-4).
Proof: e h = e((t+e)e+1)(e(t+e-1)+1); multiply by 32, express as an integral polynomial in 2e, and reduce modulo 2e+t by replacing 2e with -t. The result is the negative of the displayed product. Since this integer is nonzero for t>=3, there are only finitely many possible e for any such fixed t. This restriction is stronger than just t|e(e-1), and does not apply when t=2 (e.g. the classical unitary polarity family).

## 4. A clique-counting restriction beyond the degree and spectrum

Continue with e>=2. Fix a maximal high clique S of size s=t+1. Each outside vertex adjacent to S has exactly one S neighbor, and is then at distance at most two from every S vertex. Let Z be the vertices outside S with no S neighbor. There are
    N=|Z|=h-s(1+d-t)=c^2(e^2-e+1)
such vertices. For z in Z let m_z count the S members at distance three, and n_z=s-m_z those at distance two. Each member of S has c^2 e distance-three vertices, all in Z. Further, any two distinct S vertices have disjoint low-neighbor sets (size c each); choosing one low point from each set gives a unique high block through the pair, which lies in Z and is distance three from both. Conversely each z counted at distance three from two S vertices meets each block in exactly one low point. Thus, writing D=e^2-e+1,
    sum m_z=s c^2 e,
    sum m_z(m_z-1)=s(s-1)c^2,
    sum n_z=s c^2(e-1)^2,
    sum n_z(n_z-1)=s(s-1)c^2(e-1)(e-2).

Each z has exactly r=d/t local t-cliques. For the n_z vertices of S at distance two, their unique common neighbors with z are distinct, since a vertex outside S cannot be adjacent to two members of S. Moreover two such common neighbors cannot be adjacent: they would form, together with the corresponding S vertices, an induced C4 (cross edges absent). Consequently n_z<=r. The first and second factorial moments give the necessary inequalities
    (t+1)(e-1)^2 <= r(e^2-e+1),
    t(e-2) <= (r-1)(e-1).
For any integer j, also sum (n_z-j)(n_z-j-1)>=0, which gives the additional integer-moment restrictions. The variance of m_z is s(e-1)(D-s)/D^2, hence t<=e(e-1); equality forces m_z=e for all z, hence n_z=(e-1)^2<=r=e+1. This implies e<=3. Therefore, among the extreme cases t=e(e-1), only (e,t)=(2,2),(3,6) survive. The second is the putative Shilla array {24,18,9;1,1,16}; the first is compatible with the classical order-9 unitary polarity host. In particular the inequalities rule out the entire extreme family e>=4. As e tends to infinity, the first inequality implies t/e <= (1+sqrt(5))/2+o(1): substitute r=e+e(e-1)/t, multiply by t and divide by e^4.

## 5. The extreme (e,t)=(3,6) case forces the unsolved SRG(400,21,2,1) and a design

In this case h=700,l=225,d=24,r=4,s=7,k=28. Form Dgraph on the maximal high cliques, adjacent when they share a vertex. There are 700*4/7=400 cliques. Each clique has 7*3=21 neighboring cliques. Adjacent cliques S,T sharing x have exactly the other two cliques through x as common neighbors: a clique meeting S and T away from x would give a triangle in B whose three edges lie in different maximal cliques, impossible. Disjoint cliques share at most one neighboring clique, since two distinct inter-clique edges would give an induced C4 (each external vertex has at most one neighbor in a clique). Thus Dgraph has valency 21 and adjacent common-neighbor count 2, all other pairs at most one. Count length-two paths from a fixed vertex: 21*(21-1-2)=378, exactly the number of nonneighbors. Therefore every nonadjacent pair has one common neighbor, giving SRG(400,21,2,1). Its existence remains open according to the current Brouwer parameter table, https://aeb.win.tue.nl/graphs/srg/srgtab351-400.html. The relation between this SRG and the Shilla array is also noted in the recent public discussion https://proof.fail/p/2; it is not asserted new here.

There is an additional exact necessary design. For each low point p, let U_p be the union of the four incident Dgraph vertices of each high vertex in its code (28 high vertices). In Dgraph, U_p induces disjoint K4s, so |U_p|=112; each Dgraph vertex outside U_p has exactly 7 neighbors in U_p (every one of its seven high vertices has exactly one code neighbor, and the corresponding intersecting clique is distinct). Each Dgraph vertex belongs to 63 sets U_p because it is a high 7-clique of disjoint 9-point blocks. Distinct codes p,q share one high vertex, yielding four common Dgraph vertices; their other high vertices are matched by 27 B-edges (the unique code neighbor of each), yielding 27 further distinct common Dgraph vertices. Thus |U_p intersect U_q|=31.

Let M be the binary 400-by-225 incidence matrix of the U_p sets, and A the adjacency of Dgraph. Its centered columns are in the -4 eigenspace of A (since A1_U=7*1-4*1_U). Their Gram matrix is 81 I - (9/25)J, of rank 224, exactly the multiplicity of -4. Hence they form a tight frame for that eigenspace. Since the -4 projector is (5I-A+(1/25)J)/9, restoring the mean gives
    M^T M=81 I+31 J,
    M M^T=45 I-9 A+18 J.
In particular the rows are 400 subsets of size 63 on 225 low points, distinct pairs meeting in 9 or 18 points, with every pair of low points in 31 rows. This quasi-symmetric design with graph A is an extra obstruction not encoded by the Shilla array alone. No existence or impossibility claim is made for it yet.

## 6. Consequences and next proof obligations

The general finite completion problem reduces to triangle-rich high-graph embeddings (attach private triangles to force the vertices of any desired W graph to be high) or a regular mu=1 host. Three or more high components are now confined to the ordinary affine construction. The two-component cases and the connected regular-high case have exact algebraic/combinatorial reductions, explicit parameter divisibility and clique-counting restrictions. They leave the connected nonregular-high case, and the existence/embedding capacity of the remaining cover/design/regular SRG cases. These reductions can be applied without assuming the disputed classification of all diameter-two geodetic graphs into the four classical constructions.

Related prior literature to check for priority: R. Scapellato, *Geodetic graphs of diameter two and some related structures*, JCTB 41 (1986), 218–229 (pyramids and pi-graphs); Koolen–Park (2010) on Shilla graphs; Belousov (2018), *Codes in Shilla distance-regular graphs*, DOI 10.21538/0134-4889-2018-24-2-34-39; recent Shilla feasibility tables. The direct deductions above are given independently; literature classification and independent review remain pending. No new distinct-original verified solution is counted.
