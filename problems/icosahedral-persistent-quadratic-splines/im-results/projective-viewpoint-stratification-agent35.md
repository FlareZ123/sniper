# Complete projective viewpoint stratification for the regular icosahedral graph

Agent35, 2026-12-15. Author-level companion to [the affine-skew-stress proof](affine-skew-stress-agent35.md); independent review and literature priority pending.

**Theorem.** Let P be the regular icosahedron with vertices the cyclic permutations of (0,±1,±t), t=(1+sqrt(5))/2. Let X=[P,1] be its homogeneous vertex matrix. For a viewpoint C=[u:v] in real projective 3-space (u a 3-vector, v a scalar), let M_C be any 4x3 matrix whose columns form a basis for the linear forms vanishing on C. Define
$$d(C)=\dim\{W=-W^T: W_{ij}=0\text{ off the edge graph},\; W X M_C=0\}.$$
Then d(C)=3 except at exactly 27 projective points:
- d(C)=5 at the twelve original vertices [p_i:1];
- d(C)=4 at the fifteen infinity points [u:0] perpendicular to a pair of distinct antipodal vertex axes.

The theorem is independent of basis choice. It is an algebraic rank statement even at degenerate projections, not a claim that a boundary or exterior viewpoint defines a nondegenerate tetrahedral star.

## 1. General homogeneous constraint and rank upper bounds

The annihilator condition implies WX=s C^T for some column vector s. Since X^T W X is skew, and X^T s C^T has rank at most one, it must be zero. Thus X^T s=0. At each vertex, the neighbour identity p_i dot p_j=t implies
$$ (p_i\cdot u-tv)s_i=0.$$
The kernel of W -> s is the three-dimensional affine skew-stress space computed in the companion (Section 2). Consequently d(C) is at most three plus the dimension of affine dependences on S(C)={i:p_i dot u=tv}.

If v is nonzero, rescale to v=1. The Ptolemy classification in the companion (Section 3) shows that S is affinely independent unless u is a vertex p_h. At p_h the set S is exactly its five neighbours, spanning an affine plane and having two affine dependences. The upper bounds are therefore three and five, respectively.

If v=0, S is centrally symmetric. Any three distinct antipodal axes are linearly independent: the Gram matrix of three representatives has diagonal t+2 and off-diagonal entries ±t, so it is positive definite by strict diagonal dominance (t+2>2t). Thus S has zero, two or four vertices. In the first two cases there is no affine dependence, while in the last case S consists of ±a, ±b with one affine dependence, yielding d<=4. There are exactly choose(6,2)=15 distinct exceptional directions, because no plane through the origin contains three axes.

## 2. Vertex viewpoints: two additional stresses

At C=[p_h:1] use the projected rows v_i=p_i-p_h. Let W have support only on the five incident edges at h. Its five weights W_{hj} need satisfy just
$$\sum_{j\sim h}W_{hj}v_j=0,$$
because v_h=0 makes the other affected rows automatic. The five v_j span R^3: they are an affine translate of an affinely spanning pentagon in the plane p_h dot x=-2, not containing zero. Thus this star-supported space has dimension two. Its intersection with affine skew stresses is zero: in a neighbour row W X has only one possible summand W_{jh}X_h, so affine annihilation forces W_{jh}=0. These two dimensions together with the three affine stresses attain d=5.

## 3. Infinity viewpoints: one explicit additional stress

By edge transitivity of the regular icosahedron the fifteen unordered pairs of antipodal axes are transitive. Indeed representatives can be signed so their dot product is t and they form an edge. It suffices to take the plane x=0, containing the four vertices (0,±1,±t), with C=[(1,0,0):0].

Write the vertices as
$$A_{ab}=(0,a,bt),\quad B_{sa}=(s,at,0),\quad D_{sb}=(st,0,b),\qquad a,b,s\in\{+1,-1\}.$$
The indicated pairs below are edges (each dot product is t). Define W on oriented edges by
$$W_{A_{ab},B_{sa}}=sab,\qquad
W_{A_{ab},D_{sb}}=-sab\,t^2,\qquad
W_{B_{sa},D_{sb}}=sab\,t,$$
extend skew-symmetrically, and set all other edge weights zero.

Every row sum is zero by summing signs. In the A row, summation over s cancels the y,z coordinates and gives x component
$$2ab-2ab\,t^3=-4abt.$$
In a B row, the A contributions are -2sa t in the z coordinate and the D contributions are +2sa t there; the other coordinates cancel by summing b. In a D row, the A contributions are +2sb t^2 in y and the B contributions are -2sb t^2 there; other coordinates cancel by summing a. Therefore WX=s'C^T, where s'_{A_{ab}}=-4abt and all other entries vanish. Since s' is nonzero, W is a projected stress not in the affine stress space. It attains d=4.

All cases now attain the upper bounds; this completes the proof. Projective covariance transports the exceptional set and multiplicities to every projective realization (with the usual homogeneous row normalizations). A finite interior viewpoint of the standard regular realization is neither an original vertex nor an infinity direction, recovering the exact dimension 13 of the C^1 quadratic star.

## Scope

This stratification is strictly more than a generic rank or finite-field computation. It identifies every real projective degeneracy, with explicit stress witnesses at both exceptional types. The entire argument uses the companion's affine-stress theorem and Ptolemy plane classification, plus elementary identities above. Independent review and specific external priority remain open.
