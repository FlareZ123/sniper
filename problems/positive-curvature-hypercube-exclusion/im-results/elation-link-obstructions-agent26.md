# Characteristic-two elation semibiplanes: exact link criterion and smaller obstructions

Agent 26, 4 December 2026. A new companion to Lu, [arXiv:2612.03256v1](https://arxiv.org/abs/2612.03256), Q7.1. The underlying elation semibiplane is classical: the point-line incidence quotient of the Desarguesian projective plane by an elation of order two, after deleting its fixed axis points and lines through its center. See J. A. Muskovin, *On (0,2)-graphs and Semibiplanes* (2009), [thesis, Chapter 4](https://getd.libs.uga.edu/pdfs/muskovin_jennifer_a_200905_ma.pdf), and the [elation/homology/Baer terminology survey](https://lematematiche.dmi.unict.it/index.php/lematematiche/article/download/172/151/639). The explicit construction and all arguments below are self-contained; novelty asserted only for the curvature application, link equation and consequences, subject to independent review and external priority. Source Q7.1 exact indexed page 13 was read previously; direct PDF access failed.

## Theorems and consequences

Let q=2^m, F=F_q, H={0,1} as an additive subgroup. Define E_q with two disjoint copies of F x (F/H), points (x,[y]) and blocks (s,[t]), adjacent iff [y+t]=[xs]. Then E_q is connected, simple, bipartite, q-regular on q^2 vertices, with exact Lin-Lu-Yau curvature 2/q on every edge.

For a simple finite link graph L with n vertices and m_L edges, H(L) means the levels-1,2,3 graph on singleton anchor a, singleton i, pairs ai and ij, and triples aij for edges ij of L (the [same notation as Agent55](square-parity-projective-lift-agent55.md)). It has 1+2n+2m_L vertices and 2n+5m_L edges.

**Exact characteristic-two link criterion.** If H(L) embeds in E_q, there are pairwise nonproportional nonzero vectors u_i in F_q^2 with det(u_i,u_j)=1 on every edge ij of L (orientation irrelevant in characteristic two). Conversely such vectors yield an H(L) embedding over F_q whenever
    q > n + m_L + 2 binom(n+m_L,2) + 2 binom(m_L,2).
In particular, existence over some finite extension in characteristic two is equivalent for these two problems.

**Consequences.**
1. E_q excludes H(C4) for every q=2^m. This is a fixed 17-vertex,28-edge subgraph of Q5, itself Q3-free and strictly smaller than H(K2,3), H(Q3), or the 59-vertex radial obstruction. Q7.1 is negative for every graph containing H(C4). The earlier odd-field radial H is NOT universally minimal for Q7.1, since its link contains C4. Its [minimality inside B_(101^r)](radial-H-minimality-agent26.md) is unchanged.
2. Every proper subgraph of H(C4) embeds in E_(8^r) for every r>=1 by five exact deletion certificates over F_8. This is genuine inclusion-minimality in that particular positively curved family, not yet universal Q7.1 minimality.
3. Among H(L) with at most 17 vertices, C4 is the unique link (up to isomorphism) that is never embeddable in any characteristic-two elation semibiplane. All smaller H(L) and the other 17-vertex ones embed over sufficiently large extensions.
4. For bipartite L, existence of a characteristic-two determinant realization over some finite extension is equivalent to realization as distinct projective points and distinct projective lines with the required incidences over some finite extension. An explicit 15-vertex,22-edge, girth-at-least-six link constructed from a quadrangle's diagonal points is not realizable in characteristic two. Its 75-vertex H(L) is another negative Q7.1 case, not containing any earlier square-link or odd-cycle-link obstructions.
5. The cube Q3 occurs in E_(2^m) iff m is even. Thus the Q3 counterexample also has an even-characteristic family.

## 1. Degree, codegrees and curvature

Each point has exactly one block neighbor of every slope s, and each block one point of every first coordinate x, so the degree is q. The graph has q^2 vertices, two parts of q^2/2. For distinct points with first coordinates x,x', their common-neighbor slopes are solutions
    (x+x')s in y+y'+H.
If x=x' they are distinct cosets and no solution exists. If x!=x', there are exactly two slopes and one block for each. The same argument for blocks gives 0 or 2 common neighbors. Any two points with different first coordinate are distance two; those with equal first coordinate can connect through any point with a different one. Hence connected.

On an edge P-B, every block B' in N(P) minus B has exactly one neighbor P' in N(B) minus P (the other common neighbor of B,B'). Conversely each P' has exactly one such B'. These pairs form a perfect matching of the exclusive neighborhoods. For idle probability alpha sufficiently near 1, send the matching masses (1-alpha)/q across these edges, preserve equal-location mass (1-alpha)/q at P and B, and send alpha-(1-alpha)/q directly from P to B. This gives W_1=1-2(1-alpha)/q; no smaller cost possible because the two diagonal overlaps are the only common-support mass and every other unit travels distance >=1. Thus LLY curvature 2/q, exactly.

## 2. Necessity of determinant 1

The graph is symmetric under exchanging its parts. Translate the anchor point (x0,[y0]) to (0,[0]) by x->x+x0, y->y+y0, s unchanged, t->t+y0+x0*s, preserving incidence. Its anchor blocks are A_i=(s_i,[0]) with distinct s_i. The singleton points i must be v_i=(x_i,[x_i*s_i]) with x_i!=0, because they differ from the anchor and neighbor A_i.

For link edge ij put d=s_i+s_j!=0. The triple t_ij is the second common point of A_i,A_j besides the anchor, hence
    t_ij=(1/d,[s_i/d])=(1/d,[s_j/d]).
Its first coordinate differs from x_i and x_j: otherwise the same incidence with A_i or A_j would make the points identical. The pair block W_ij=(w,[b]) is adjacent to v_i,v_j,t_ij but distinct from A_i,A_j. Comparing the incidence equations of v_i and t_ij gives
    (x_i+1/d)(w+s_i) in H.
Neither factor vanishes, since w=s_i would force W_ij=A_i. Thus their product is 1. Likewise (x_j+1/d)(w+s_j)=1. Subtract (equivalently add) the two solved slopes to obtain
    1/(x_i+1/d)+1/(x_j+1/d)=d.
Writing A=d*x_i, B=d*x_j and clearing denominators yields A+B=(A+1)(B+1), i.e. AB=1. Therefore
    (s_i+s_j)^2 x_i x_j=1.
In the perfect finite field F_q every x_i has a unique nonzero square root r_i. The vectors u_i=(r_i,r_i*s_i) are pairwise nonproportional by the distinct s_i. Their determinants square to 1, hence equal 1 in characteristic two. This proves necessity (and applies separately at any singleton anchor of a downwards-closed levels-1,2,3 configuration).

A four-cycle in L is impossible: if independent u,v are opposite vertices of a square, the two distinct other vertices must each solve det(u,w)=det(v,w)=1, a uniquely solvable linear system. This proves the universal H(C4) exclusion. It also excludes every H(L) with a C4 subgraph in L.

## 3. Generic constructive lift

Suppose u_i=(a_i,b_i) form the determinant realization. Apply the determinant-one shear u_i->(r_i,b_i), r_i=a_i+lambda*b_i, for a parameter lambda in F. Choose lambda avoiding r_i=0 and r_i+r_j=0 for edges ij. All these are nonzero affine polynomials, with at most n+m_L bad parameters. Set s_i=b_i/r_i. Use the point/block maps
    a = (0,[0]),
    v_i = (r_i^2,[r_i*b_i]),
    A_i = (s_i,[0]),
    t_ij = (r_i*r_j,[r_j*b_i]),
    W_ij = ((b_i+b_j)/(r_i+r_j),[r_i/(r_i+r_j)]).
These are independent of edge orientation as cosets: r_j*b_i+r_i*b_j=1 and r_i/(r_i+r_j)+r_j/(r_i+r_j)=1. They satisfy every required adjacency. In particular det=1 gives
    (s_i+s_j)r_i*r_j=1,
    W_ij.s+s_i = 1/(r_i*(r_i+r_j)),
so v_i and v_j neighbor W_ij; and t_ij.s-coordinate multiplication by W_ij.s differs from its stored coset plus W_ij intercept by 1. Explicitly
    r_i*r_j*(b_i+b_j)/(r_i+r_j) + r_j*b_i + r_i/(r_i+r_j)
    = (r_j*(r_i*b_j+r_j*b_i)+r_i)/(r_i+r_j)=1.
The anchor incidences and triple incidences with A_i,A_j follow directly.

For injectivity, the polynomials r_i^2 and r_i*r_j (one per singleton/edge) are pairwise distinct: each nonconstant affine r_i has a root distinct from all other nonconstant r_j, because u_i,u_j are nonproportional; at most one r_i is constant. Root multiplicities and polynomial degrees recover the unordered multiset of two indices. Therefore avoiding at most 2 binom(n+m_L,2) further lambda values makes all nonanchor first coordinates distinct and nonzero. Anchor blocks have distinct slopes. W_ij has nonzero intercept coset since r_i/(r_i+r_j) is neither 0 nor 1, so it cannot collide with any A_k.

For two distinct edges ij,kl, a W-block collision is impossible unless the original vectors S=u_i+u_j and T=u_k+u_l are proportional, say T=c*S (c!=0), since their slopes are the sheared directions. In that case equality of intercept cosets requires
    r_i + r_k/c = h*(r_i+r_j), h in {0,1}.
For either h, this is a nonzero affine polynomial in lambda. Otherwise u_k=c*u_i (h=0) or u_k=c*u_j (h=1), which by nonproportionality forces equality of the corresponding vertex and c=1; T=S then forces equality of the other endpoint, contrary to distinct edges. Avoiding at most 2 binom(m_L,2) parameters therefore ensures distinct W-blocks. The displayed q bound suffices. Passing to large finite extensions preserves determinant vectors and enables a generic lambda. This proves sufficiency without any search.

## 4. The 17-vertex obstruction and exact minimality in E_(8^r)

The graph H(C4) has 17 vertices and 28 edges and embeds in Q5 by its subset labels. Every 3-cube subgraph of a hypercube is a coordinate 3-subcube (opposite square edges share their unique coordinate, propagating each direction), so it has weights spanning four consecutive values. Our graph uses only weights 1,2,3, hence is Q3-free.

All five edge-deletion orbits under the dihedral automorphisms of C4 are represented by a-A_0, i_0-A_0, i_0-W_01, t_01-W_01, t_01-A_0, with orbit sizes 4,4,8,4,8. The [exact F8 checker](../sims/elation_HC4_agent26.py) provides explicit coordinate maps for all five. It uses polynomial-bit arithmetic in F_2[X]/(X^3+X+1) (irreducible because the cubic has no F_2 root), quotient representatives with constant bit zero, checks noncollision on each side, all 27 remaining incidences per map, the missing nonincidence, and the 28-edge orbit cover. Local execution PASS: five maps,135 required incidences,28 deletions. The finite maps persist in F_(8^r), which contains F_8 with the same additive H. Since H(C4) has no isolates, every proper subgraph is covered. This proves inclusion-minimality in E_(8^r).

For the minimum size claim within the H(L) construction, 1+2n+2m_L<=17 gives n+m_L<=8. If L is not C4, every component is a tree, an isolated vertex, or a triangle with attached trees (any cycle length >=4 would already cost at least eight, with equality only C4; two cycles in a component require at least four vertices and five edges, or two triangle components cost twelve). Over the algebraic closure of F2, build determinant-one vectors for such graphs. In a tree, assign a new vertex adjacent to its parent by choosing any point on the affine line det(parent,u)=1 outside the finitely many forbidden directions of previously assigned vertices. This line meets each forbidden direction at at most one point. Start a triangle by choosing nonproportional u,v with determinant 1, then u+v; their pair determinants are all 1. Choose u outside existing directions, then v on det(u,v)=1 avoiding both forbidden directions for v and translated forbidden directions for u+v (each excludes at most one point, except if parallel in which case there is no intersection). Process tree attachments afterwards. These finite coordinates lie in some finite extension, and the generic lift supplies H(L). The C4 exception is unique at size 17.

## 5. Projective-incidence equivalence and explicit girth-six obstruction

For a bipartite link L with parts U,V, a determinant realization produces projective points (u_i:1) for i in U and projective lines det((X,Y),u_j)=Z for j in V. All points and all lines distinct, and required incidences hold. Conversely start with any finite point-line projective realization over the algebraic closure of F2 (only required incidences, extra incidences allowed). Choose the line at infinity avoiding the finite set of points and all intersections of distinct chosen lines. The chosen lines are then affine and pairwise nonparallel. Choose origin outside all chosen lines, all lines through two chosen points, and all lines through a chosen point parallel to a chosen line; also outside the points themselves. A finite union of proper affine lines and points cannot cover the infinite plane. Point vectors from this origin are nonzero with distinct directions. Each affine line avoiding the origin has unique equation det(x,w)=1, where w is a nonzero vector parallel to it, and all these line vectors have distinct directions from each other and from the point vectors. Thus obtain the desired determinant realization. All choices lie in a finite extension (a finite set of algebraic coordinates). This proves the equivalence.

Here is an explicit forbidden incidence configuration L*. Its point part consists of A,B,C,D,E,F,G and its line part of AB,AC,AD,BC,BD,CD,EF,EG. Each of the six quadrangle side lines is incident with its two named vertices and the appropriate diagonal point: E on AB and CD, F on AC and BD, G on AD and BC. The last two lines contain E,F and E,G respectively. No point pair belongs to two lines in this incidence list (so no C4); 7+8 vertices and 18+4 edges.

Distinct projective points A,B,C,D have no three collinear since the six distinct side lines are required. Normalize by a projective transformation to A=(1,0,0), B=(0,1,0), C=(0,0,1), D=(1,1,1). The forced diagonal intersection points are
    E=(1,1,0), F=(1,0,1), G=(0,1,1).
In characteristic two their sum is zero, so E,F,G collinear. Then the distinct EF and EG lines must coincide, impossible. Thus no realization in characteristic two over any extension; H(L*) has 75 vertices,140 edges, lies in Q16, excludes Q3 by weights and is excluded in all E_q. By the [coordinate rigidity lemma](square-parity-projective-lift-agent55.md), H(L*) contains none of H(C4), H(C_odd), H(K2,3), H(Q3), or the radial square-parity H obstructions: its sole nonsingle-star link is bipartite and C4-free. This is an explicit small characteristic-dependent girth-six negative case, rather than relying on a sufficiently-large-order projective plane and an incidence bound.

## 6. Exact cube criterion

Q3 consists of the seven-vertex punctured cube H(K2) and the extra block adjacent to a,i,j. In the necessity normalization this block is (s,[0]), distinct from A_i,A_j. Its incidences require x_i*(s+s_i)=x_j*(s+s_j)=1. Hence d=1/x_i+1/x_j, or d*x_i+d*x_j=1 using d^2*x_i*x_j=1. Thus A=d*x_i,B=d*x_j satisfy AB=1,A+B=1, i.e. A^2+A+1=0. Such a root exists in F_(2^m) iff 3 divides 2^m-1, equivalently m even. Conversely choose any distinct s_i,s_j and these two roots A,B, set x_i=A/d,x_j=B/d, take the normalized triple and pair block from section 2, and the extra block s=s_i+1/x_i. The roots are distinct and neither is 0 or 1, so the four point first coordinates 0,x_i,x_j,1/d are distinct; the three anchor block slopes are distinct and the pair block has nonzero intercept coset (as follows from x_i*(w+s_i)=x_i/(x_i+1/d), neither 0 nor 1). All required incidences hold. This gives the iff.

## Status

The principal new mathematical results are analytic, except the finite exact F8 minimality maps which are explicitly checked. They revise the universal-obstruction hierarchy and add the projective-incidence characterization in characteristic two. The classical semibiplane family itself is not claimed new. No universal positive-curvature forcing assertion is made for proper subgraphs of H(C4); that remains an open direction. No additional original-problem count; independent review and source/priority adjudication pending.
