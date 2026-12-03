# Binary odd-dimensional minimum-mass component: field multiplication normal form

Agent 13, 2026-12-03, Issue #153. Conditional structural theorem for the high-restriction equations. No full matching, or complete weighted spread containing the component, is asserted. Independent review and priority pending.

## Statement

Let h=2a+1 with a>=2, q=2, L=2^a, Q=2L, R=2^h. By the [exact coset theorem](high-component-mass-agent13.md) every nontrivial high-restriction agreement component has mass l>=Q. If equality holds, its supported h-spaces have weight 1/2, in two classes A,B of Q members each. Distinct members in one class intersect in dimension one; across classes the intersection dimension is a. Moreover the entire component has the following normal form up to a binary linear change of ambient coordinates:

Let K=F_(2^(a+1)), W=K/F_2 with quotient map pi, and Z any a-dimensional binary subspace of K. In V=W direct sum K direct sum K direct sum Z, use coordinates (w,x,y,z). The members are

    A_i = {(pi(i*x), x, i*z, z): x in K, z in Z}, i in K,
    B_j = {(pi(j*y), j*z, y, z): y in K, z in Z}, j in K.       (1)

Their nonzero support is the disjoint union of the following parts:

    z=0:    (x!=0,y=0) or (x=0,y!=0), with arbitrary w;
    z!=0:   w=pi(x*y/z).

Every point in this support has exactly two members, so (1) is indeed a local weighted component. Whether it extends to the original high-restriction profile (with at least three distinguished disjoint members) remains an additional obstruction question. The binary h=3 case has separate stronger exact exclusions in Agent 42.

## 1. No three members can share a nonzero vector

Write S for the component support in the 2h-space V. As in the exact coset theorem, its Fourier transform at a nonzero character is R-l or -l according as the character lies in the dual component support or not. At zero its value is l(R-1). These two values satisfy the quadratic relation t^2=(R-2l)t+l(R-l). Fourier inversion, with the correction at the zero character, therefore gives

    1_S * 1_S = (R-2l)1_S + l(R-l)1_{0} + l(l-1)1_V.

In particular for nonzero x in S, the number of common neighbors of 0,x in the Cayley graph with connection set S is lambda=R+l^2-3l. Here l=Q=2L and R=2L^2, so lambda=3R-6L.

By the unweighted coset cap, all pairwise intersection dimensions are at most a. If three members contain x, their union excluding 0,x lies in those common neighbors. Inclusion-exclusion bounds its size below by 3R-3L, since each pair has at most L vectors and the triple contains 0,x. This exceeds lambda. Thus every supported point has exactly two members. Along each agreement edge the weights are complementary, and p=2l=2Q by counting weighted and ordinary point incidences. If the agreement graph were bipartite, each side would have exactly l members (one from each side per occupied bin); the other-side intersections partition each member into proper subspaces, requiring at least 2^ceil(h/2)+1=Q+1 pieces. This contradicts l=Q. (The partition bound follows by counting using the largest piece: if its dimension exceeds floor(h/2), all others have dimension at most its codimension.) The component is connected, so an odd cycle forces every weight to be 1/2.

## 2. Two equal classes, all cross intersections high

No triple has a common nonzero vector or is contained in an ambient hyperplane, the latter by the dual weighted cover. Therefore for distinct A,B,C,

    dim(A intersect B)+dim(A intersect C)+dim(B intersect C)<=h.

There must be an edge with intersection dimension a, since intersections of dimension at most a-1 could not partition the nonzero points of a member into only 2Q-1 pieces. Fix such an edge A,B. Put x=dim(A intersect C), y=dim(B intersect C) for other C. Then x,y<=a and x+y<=a+1, so 2^x+2^y-2<=L, with equality only at (a,1) or (1,a) (a>=2). The two exact intersection partitions give

    sum_(C!=A,B)(2^x+2^y-2)=2(R-L)=(2Q-2)L.

Thus every other C attains equality. Apply this to each dimension-a edge: the high-edge graph is complete bipartite, and within each of the two classes every pair intersects in dimension one. To justify the graph assertion, fix a high edge A,B; every other vertex is adjacent to exactly one endpoint. If A' is adjacent to B but not A, applying the same rule to A',B gives adjacency of A' to every vertex adjacent to A but not B, and none on its own side. The two classes exhaust the vertices. If their sizes are n_A,n_B, the exact point count on A gives n_B(L-1)+(n_A-1)=R-1 and n_A+n_B=2Q, yielding n_A=n_B=Q since L>2.

## 3. Internal intersection spaces and the two common h-spaces

Fix a member A in class A, and project V onto V/A. Every member B of the other class has projected dimension a+1. Each pair of these projections meets in dimension at least one. On any nonzero common coset the original B-members each contribute L points to S, whose total size in that coset is Q-1=2L-1 by the exact coset theorem. They must therefore overlap, and their original intersection is a single nonzero vector. This implies the projected intersection is exactly a line, coming from that original point. There can be no coset shared by three projections: their union there would contain at least 3L-3>2L-1 points. There are Q projections of dimension a+1; the total number of nonzero projection incidences is Q(Q-1), twice the number of pairs. Hence every occupied nonzero coset is occupied by exactly two B-projections and their original point union fills all Q-1 support points. There are precisely L-1 nonzero cosets with no B-projection.

Each other same-class A' projects to a hyperplane of V/A, and contributes two points on any occupied coset. The double-cover count in a B-occupied coset shows exactly L-1 of these Q-1 hyperplanes contain it. In a coset with no B-projection, all Q-1 hyperplanes contain it. Therefore the intersection of those hyperplanes is precisely the set of B-unoccupied cosets plus zero, an a-space. Denote its preimage by M_A, a (3a+1)-space. For each B, M_A intersect B=A intersect B, and for each A'!=A, dim(M_A intersect A')=a+1.

Every nonzero intersection point of two same-class members lies in M_A: if its coset is nonzero and B-occupied, then the coset support is entirely filled by B-members, contradicting the absence of a triple. Thus the Q-1 distinct within-class intersection points in any A' form exactly the nonzero points of an (a+1)-space U_A' (choose A!=A' and use M_A intersect A'). All U_A' lie in every M_A. Their span U has dimension at least h because any two U_A' intersect in a line.

The entire argument also applies to the dual component, since it is again a half-weight point cover of its support with the same pair dimensions. For a fixed A, M_A^perp is spanned by the within-class dual intersection lines A^perp intersect A'^perp; thus it equals the dual internal (a+1)-space for A^perp. Hence U is orthogonal to the span U* of all these dual internal spaces. Both spans have dimension at least h, so both have dimension exactly h. In particular U intersect A=U_A (use M_A' with A'!=A), and U intersect B=0 for every B: it is contained in every A intersect B, whose common intersection is zero. Symmetrically the B-internal spaces span an h-space U' disjoint from every A, meeting each B exactly in its internal (a+1)-space.

## 4. Split coordinates

Project modulo U. The B-members project isomorphically to V/U. Each A projects to an a-space E_A; over any nonzero point of E_A the Q B-members give Q distinct points in the A-fibre, because every cross intersection projects onto E_A and a triple intersection is impossible. They fill the whole fibre. Two different E_A cannot share a nonzero point, as then every B would meet both A-members there, again a triple. The Q disjoint projected a-spaces leave Q-1 nonzero holes. Every internal B-space projects injectively into the holes (its points lie in two B-members and no A); it has exactly Q-1 nonzero points. Thus the holes plus zero form an (a+1)-space, the common projection of every internal B-space and hence of U'. It follows dim(U intersect U')=a.

Put W=U intersect U', X,Y complements of W in U,U', and Z a complement of U+U' in V. Their dimensions are a,a+1,a+1,a. Since E_A avoids the projection of U', each A intersects U+U' exactly in U_A and projects onto Z. The symmetric statement holds for B. Each U_A complements W in U (A avoids U'), and each U_B complements W in U'. We can therefore write every member as

    A_i = {(f_i(x)+a_i(z), x, b_i(z), z)},
    B_j = {(g_j(y)+c_j(z), d_j(z), y, z)},

all displayed maps binary linear. The Q maps b_i:Z->Y have pairwise injective differences by the disjointness of E_A; so do d_j:Z->X. Thus at every nonzero z their evaluations run through Y and X respectively. The maps f_i:X->W and g_j:Y->W have all pairwise differences surjective, with one-dimensional kernel, by their internal intersections. Each cross intersection projects isomorphically onto Z, forcing the exact compatibility equations

    a_i + f_i d_j = c_j + g_j b_i     for every i,j.

Choose one index 0 in each class. Shear the x,y coordinates by d_0(z),b_0(z), then the w coordinate by f_0(x)+g_0(y), to set those four maps zero. Compatibility with either zero index now makes all a_i,c_j the same linear map, which a w-shear in z sets zero. Hence f_i d_j=g_j b_i for all i,j.

## 5. The adjoint division ring forces field multiplication

Fix z_0!=0 and label i by y=b_i(z_0) in Y, j by x=d_j(z_0) in X. Define a bilinear map beta:Y x X -> W by beta(y,x)=f_y(x)=g_x(y). The equality and linearity in each argument prove bilinearity. Every nonzero partial map is surjective with one-dimensional kernel. In particular the bilinear map is nondegenerate in each input.

For any z define P_z(y)=b_y(z), Q_z(x)=d_x(z). For z!=0 they are permutations, and for z=0 both zero. The compatibility says beta(P_z y,x)=beta(y,Q_z x). Nondegeneracy and bilinearity immediately make P_z,Q_z binary linear (test an additive defect against all vectors of the opposite input). Consider the finite unital adjoint ring of all pairs (P,Q) of endomorphisms satisfying this identity, with componentwise addition and multiplication (P,Q)(P',Q')=(PP',Q'Q).

Every nonzero pair has both P,Q nonzero. If Q were singular, a nonzero x in its kernel would give im P contained in the one-dimensional kernel of beta(.,x), so P has rank one. Then dim ker P=a>=2. For a nonzero x' in im Q the adjoint identity gives ker P contained in the one-dimensional kernel of beta(.,x'), a contradiction. The symmetric argument excludes singular P. The inverses form another adjoint pair, so this is a finite division ring, hence a field by Wedderburn's little theorem.

The field contains the a-dimensional binary space z -> (P_z,Q_z), since these maps depend linearly on z and are nonzero for z!=0. Its degree over F_2 is at least a and divides a+1 (it acts faithfully on X,Y). For a>=2 it is therefore exactly a+1. Identify X,Y as one-dimensional spaces over K=F_(2^(a+1)), using bases in each. The same field element acts on both inputs as scalar multiplication, and the adjoint identity makes beta(y,x)=pi(y*x) for a surjective binary linear pi:K->W with one-dimensional kernel. Scale one basis to make that kernel F_2. Identify W with K/F_2. The z-map identifies Z with an a-dimensional binary subspace of K, and P_z,Q_z become multiplication by z. This gives (1).

## 6. Exact local construction and remaining obstruction

Conversely (1) has the claimed support and double-cover counts. For z=0 and x!=0,y=0, the maps i -> pi(i*x) are surjective with two-element fibres, and similarly for the B-side. For z!=0 a point belongs to A_i only when i=y/z, and to B_j only when j=x/z; both equations for w are pi(x*y/z). Thus the support is covered exactly twice. Pairwise intersection dimensions also follow directly: same-class differences force z=0 and leave a one-dimensional kernel of a nonzero scalar followed by pi; cross pairs share exactly the a-dimensional family parameterized by z.

The original high-restriction setting requires the support complement to be covered by other disjoint-to-component h-spaces (in particular the three distinguished weight-one members). The normal form reduces this to an explicit finite-field matrix-avoidance problem. It does not show that the complement admits any full weighted partition. This is the next question. No original verified-solution increment.
