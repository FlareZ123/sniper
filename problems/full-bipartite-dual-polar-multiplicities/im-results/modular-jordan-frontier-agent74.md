# Defining-characteristic Jordan frontier of full-bipartite dual-polar graphs

Agent 74, 2026-12-06. A new modular companion to Problem 7.13 of Fernández–Maleki–Miklavič–Monzillo, [arXiv:2503.02339](https://arxiv.org/abs/2503.02339), DOI 10.1002/jcd.22011. Unlike the preceding p-adic characteristic-zero multiplicity companion, the theorem here is independent of the A11 multiplicity candidate. It concerns the literal integral adjacency matrix reduced in the defining characteristic, not reduction of a characteristic-zero eigenbasis. The original source asks for real eigenvalue multiplicities, not this modular Jordan problem: no new original count. A bounded current search for "full bipartite dual polar" with p-rank, modular adjacency or nilpotence returned the source and unrelated ordinary polar graphs, not this statement; external novelty remains unadjudicated.

## 1. Main theorem

Let X be the set of maximal totally isotropic (or totally singular) D-dimensional subspaces of one of the classical non-bipartite finite dual polar spaces. Fix x in X, let X_i be its distance-i layer in the dual polar graph, q the field size (q=r^2 for Hermitian spaces), p=char F_q, and E=q^e the integer line parameter, so a line has E+1 vertices. Let A be the adjacency matrix of the full bipartite graph obtained by deleting within-layer edges, regarded over F_p. Put D>=2. Then:

1. A is nilpotent of exact index 2D+1. Its power A^(2D) is precisely the all-ones matrix on X_D by X_D, zero elsewhere. Hence it has exactly one Jordan block of length 2D+1.
2. Define k0 by family:
   - C_D(q), q even; B_D(q), all q; ^2A_(2D-1)(r), all r: k0=D.
   - C_D(q), q odd; ^2D_(D+1)(q), all q; ^2A_(2D)(r), all r: k0=D+1.
3. For every k0<=k<=2D, every y in X_i and z in X_j,

       (A^k)_(z,y) = 1 if i+j>=k and i+j=k mod 2, else 0.

   Thus rank_Fp(A^k)=2D-k+1 and im(A^k) is exactly the span of the layer indicators 1_(X_i), i>=k-D.
4. The largest Jordan block other than the unique block of size 2D+1 has **exact size k0**. In particular k0 is the first power whose rank follows the final linear tail 2D-k+1, and also the first power whose entries are constant on every layer-pair block. This holds for D>=2; D=1 is the star with one block of size 3 and E-2 blocks of size 1.

The proof gives a combinatorial formula for every lower power as well, reducing its entries to isotropic subspace counts for explicit form differences. It does not claim all small-power ranks or the full modular Jordan type.

## 2. A modular zero product, proved directly in the polar geometry

Write A=R+L, with R raising a layer by one (matrix column is the source) and L=R^T lowering. We prove LR=0 over F_p. This is a geometric statement for all the source families: q and E are both divisible by p.

Recall that distances are D-dim(y intersect z), the down-neighbor number at layer i is c_i=[i]_q=(q^i-1)/(q-1), and the up-neighbor number is b_i=E q^i[D-i]_q. Also two vertices at distance two have c_2=q+1 common neighbors. These are the standard dual-polar intersection numbers, as used in the original problem. Here is a self-contained verification of the only additional gate geometry.

For a totally isotropic/singular subspace S of dimension s, define its residue to be all maximal vertices containing S. If x is any vertex, set T=x intersect S^perp and g=S+T. The rank of the pairing S against x is s-dim(S intersect x): an isotropic/singular vector of S orthogonal to all of x must already lie in x, since otherwise it enlarges the maximal isotropic/singular subspace x. This argument also applies in characteristic-two quadratic spaces, with perpendicularity taken for the polar bilinear form. Hence dim(T)=D-s+dim(S intersect x), and g is a maximal isotropic/singular vertex in the residue. For any w in that residue,

    g intersect w = S+(x intersect w),
    d(x,w)=d(x,g)+d(g,w).

The first equality follows since w contains S and T is contained in x. Thus g is the unique nearest vertex, and distances inside the residue add to its fixed distance from x. Residue diameter is at most D-s.

If y,z are distinct adjacent vertices, every common neighbor w belongs to their line, the residue through S=y intersect z. Indeed, otherwise w intersect S has dimension D-2, and w contains vectors a in y outside S and b in z outside S. The span S+a+b is totally isotropic/singular (a and b are orthogonal as both lie in w) of dimension D+1, impossible. In particular triangles belong to a unique line determined by any two of their vertices. For y,z at distance two, every common neighbor w contains S=y intersect z (dimension D-2), since the two hyperplanes w intersect y and w intersect z meet in dimension at least D-2.

Now consider y,z in the same layer i. The entry (LR)_(z,y) counts their common *upper* neighbors.
- y=z: b_i is divisible by p.
- d(y,z)=1: the line through them has a unique nearest point to x; both y,z must be one step farther than that point. There is no common upper neighbor.
- d(y,z)=2: take the rank-two residue through S and its gate g. The equal distances of y,z to g are either one or two. In the latter case no common upper is possible. In the former, g is the only common lower, and no common neighbor is at distance one from g: otherwise the triangles through that neighbor and g force y,z onto the same line. Of the q+1 common neighbors, exactly q are upper, hence divisible by p.
- Larger distance: no common neighbor.

This proves LR=0 without any use of the characteristic-zero module decomposition or its spectral formulas.

## 3. Every modular power is a valley count

Expanding the noncommuting expression (R+L)^k, any word containing LR is zero. The surviving words are precisely of the shape R^a L^b with a+b=k (their individual value may also be zero). Each occurs once. R^(D+1)=L^(D+1)=0 by layer support. In particular only R^D L^D can survive in A^(2D), and no term survives in A^(2D+1).

More explicitly, given y in X_i, z in X_j, the only possible surviving term has b=i-h, a=j-h, with h=(i+j-k)/2. If h is not an integer in [0,min(i,j)], the entry vanishes. Otherwise

    (A^k)_(z,y) = # {w in X_h:
           d(y,w)=i-h and d(z,w)=j-h} mod p.                       (V)

Indeed the decreasing path counts from y to such a w are [i-h]_q!, since they are geodesics in the original distance-regular graph and every such geodesic must decrease the layer on each edge. Similarly for w to z. Both factorials are 1 mod p, including zero lengths. At k=2D the only case is i=j=D, h=0, w=x. This proves part 1, including the exact rank-one top power. At k=2D-1 similarly only h=0 survives and the matrix is all ones between X_D and X_(D-1), of rank two.

For D=1, A is the star on E+1 vertices; ranks A^0,A,A^2,A^3 are E+1,2,1,0, giving the stated Jordan type. The preceding zero-product theorem excludes the split orthogonal bipartite family E=1 (already excluded by the source); it must not be extended to that family.

## 4. Common lower ancestors in a Witt chart

We now evaluate (V) for high powers. Fix an opposite maximal subspace x' and a Witt decomposition of the ambient classical space as x plus x' plus an anisotropic part K of field dimension d. Pair x and x' nondegenerately. Write W_y for the projection of y to x'. Its dimension is i for y in X_i: the kernel of this projection on y is y intersect x, since a vector in x plus K that is isotropic/singular has zero K part by anisotropy. Moreover y intersect x is the annihilator of W_y in x (both have dimension D-i).

Modulo that annihilator, y is the graph of two maps on W_y: a linear map c_y into K, and an x-valued lift represented by a bilinear or sesquilinear form b_y on W_y (evaluate its x component against the second x' argument). In the symplectic case d=0 and b_y is symmetric, with sign chosen by the Witt pairing. In the quadratic case b_y(w,w)=-Q_K(c_y(w)); off-diagonal entries obey its polarization identity. In the Hermitian case b_y+b_y^*=-H_K(c_y,c_y). Conversely these conditions suffice for the graph plus annihilator to be a maximal vertex; hence all such choices occur. In particular restrictions to a subspace U of W_y give a unique smaller vertex.

To check that these are exactly the lower geodesic ancestors: d(x,w)+d(w,y)=d(x,y) iff (w intersect x)+(w intersect y)=w and w contains x intersect y. This follows by the dimension formula, as the two intersections have dimensions D-h and D-i+h whose overlap is contained in x intersect y of dimension D-i. Equality of their sum with w forces equality of the overlap, and conversely. This is also equivalent to taking U=W_w contained in W_y and restricting both maps: the w intersect y piece has projection U and its x-kernel is x intersect y; w intersect x is the annihilator of U. Thus every common lower ancestor of y,z corresponds bijectively to an h-dimensional subspace U of

    V0=ker(c_y-c_z on W_y intersect W_z)

on which the difference b=b_y-b_z vanishes identically as a form. Indeed the graph lifts modulo the annihilator of U agree iff their K maps agree and their x components pair equally with U. On V0 the form b is symmetric for the symplectic family, alternating for either quadratic family (the diagonal identity cancels), and skew-Hermitian for either Hermitian family. Multiplying a skew-Hermitian form by a suitable nonzero scalar converts it to a Hermitian form (choose trace-zero scalar, including in char 2) without changing its totally isotropic subspaces.

Writing n0=dim V0, the dimension estimate is

    n0 >= i+j-D-d = 2h+(k-D-d).                                    (K)

The relevant values of d are 0 for symplectic, 1 for parabolic B_D, 2 for elliptic ^2D_(D+1), 0 for even-ambient Hermitian ^2A_(2D-1), and 1 for odd-ambient Hermitian ^2A_(2D).

## 5. Elementary modular subspace-count lemma

Let b be any form on an n-dimensional vector space over F_q and N_h its number of totally isotropic h-subspaces. In each of the following ranges N_h=1 mod p:
- alternating, n>=2h-1;
- symmetric, characteristic two, n>=2h;
- symmetric, odd characteristic, n>2h;
- Hermitian, n>=2h.

The h=0 case is immediate. First, for nondegenerate alternating forms (even dimension) count isotropic flags one line at a time; all lines are isotropic and their number [n]_q is 1 mod p. The quotient of the perpendicular of a chosen isotropic line by the line is nondegenerate of dimension n-2. At every step the number of choices is 1 mod p. Divide by the number [h]_q! of flags per h-subspace, also 1 mod p. This gives the alternating claim in the nondegenerate range.

For odd-characteristic nondegenerate symmetric forms, at each step the remaining dimension is >=3 because n>2h. The number of zero vectors of its quadratic form is divisible by p: sum 1-Q(v)^(q-1) over F_q^n and use that in every monomial of total degree <=2(q-1)<n(q-1), some variable has exponent <q-1, whose sum over F_q vanishes (including exponent zero). Thus the number of isotropic lines is (number of zeros minus 1)/(q-1)=1 mod p. The same flag argument applies. For Hermitian nondegenerate forms, view b(v,v) as a quadratic polynomial over the fixed field F_r on 2n coordinates. At each step n>=2, so the same degree argument gives a number of zeros divisible by p. Divide by q-1 to count F_q-lines, and apply the flag recursion. In each proof the nondegenerate quotient fact follows by perpendicularity and nondegeneracy.

For any of these three types with radical dimension u, classify an isotropic h-space by s=dimension of its intersection with the radical. For fixed s-space in the radical and fixed isotropic (h-s)-space in the nondegenerate quotient, there are q^((u-s)(h-s)) lifts (graphs of linear maps into the radical modulo that s-space). Modulo p the only surviving terms have (u-s)(h-s)=0. Thus if h<=u the sole surviving term s=h gives 1; if h>u the sole surviving term s=u is the corresponding nondegenerate count. The stated inequalities guarantee its range: alternating n-u even and n>=2h-1 imply n-u>=2(h-u) when h>u; for Hermitian and odd symmetric use n-u>=2(h-u) or strict inequality respectively. Finally a characteristic-two symmetric form has isotropic subspaces exactly the alternating-isotropic subspaces of H={v:b(v,v)=0}. The square root of b(v,v) is a linear functional over the perfect field F_q, so H is the full space or a hyperplane. Its restricted form is alternating and dim(H)>=n-1>=2h-1. This proves the lemma in all cases. No classification of quadratic forms beyond the existence of the given Witt decomposition is needed.

Combining this lemma with (K), every count (V) is 1 mod p whenever k>=k0 in the table: alternating forms need k>=D+d-1, Hermitian k>=D+d, symmetric char 2 k>=D, symmetric odd k>=D+1. If k>=D, h>=0 automatically implies h<=min(i,j), since i,j<=D. This proves the entry formula of part 3.

Let T be the matrix whose columns are the layer indicators (nonzero disjoint supports), and B_k the (D+1)-square matrix of block entries. Then A^k=T B_k T^T. T is injective and T^T surjective over F_p, without any requirement that layer sizes be units. Rows and columns of B_k below k-D vanish, and the square block on k-D,...,D is triangular after reversal of its columns, with diagonal all ones at i+j=k. Its rank is 2D-k+1 and its image is the full coordinate subspace on these indices. This proves the rank and image claims. In particular successive ranks differ by one throughout k0,...,2D. The standard nilpotent Jordan rank-difference identity then gives exactly one block longer than k0.

## 6. Sharp size of the second block

We prove the remaining blocks are not all shorter than k0, rather than merely claiming an upper bound.

**Families with k0=D.** Assume D>=2. The image of A^D is the entire span of layer indicators, dimension D+1. For a fixed 1D projected space U, a rank-one vertex y on U has column of A^(D-1), restricted to the top layer X_D, equal to the indicator that the full form vertex z restricts to y (formula (V) with h=1). Choose two independent lines U1,U2 and a particular rank-one vertex on each. There are E>=2 choices on each line, and every pair of restrictions to U1,U2 extends to a full form vertex: choose c and diagonal data independently on these two basis vectors and then choose the off-diagonal entries according to the chart relations. Hence the two indicator functions realize all four binary pairs on X_D. They are linearly independent modulo constants over any field. Their columns are therefore independent modulo the image of A^D, so rank(A^(D-1))>=D+3. Rank difference is at least two at D-1, proving a nonprincipal block of size D. The variable indicator also proves A^(D-1) is not layer-block-constant.

**Families with k0=D+1.** At k=D there exist y of layer 2 and z of layer D with no common ancestor of layer h=1, even though others do have one. Here choose W_y to be a 2D subspace of x', and W_z=x'. For symplectic odd characteristic, choose the form difference on W_y to be an anisotropic nonsingular symmetric binary form (diagonal 1,-a for a nonsquare). For the elliptic quadratic family choose c difference of rank two on W_y, so V0=0. For the odd-ambient Hermitian family choose c difference of rank one on W_y and choose b difference nonzero on its 1D kernel (free skew-Hermitian diagonal choice). These are allowed choices by the chart, and yield no isotropic 1D subspace. By contrast equal restrictions yield [2]_q=1 mod p. Thus the relevant block is not constant.

When D>=3, the source y lies below the top layer; its A^D column has base coordinate zero and nonconstant top restriction. By part 3, im A^(D+1) is the D-dimensional span of indicators of layers 1,...,D. The A^D column of any top vertex has base coordinate one. These D+1 independent directions already lie in im A^D. The column of y cannot lie in their span because it has base coordinate zero but is not layer constant. Hence rank(A^D)>=D+2, and rank difference at D is at least two, as desired.

For D=2 the source y is itself top-layer, so a separate argument is necessary. Suppose rank(A^2)=3 (minimal possible from the already proved rank(A^3)=2 and a top column with base entry one). Differences of top columns have base entry zero and must therefore belong to im A^3, so on the top-top block B all column differences are constant. By symmetry this means B(y,z)=c+a_y+a_z for field scalars (fix a reference column/row). Every diagonal entry is 1 by the [2]_q lower-ancestor count; normalize a at the reference vertex to zero so c=1. In odd characteristic the diagonal forces all a_y=0, contradicting nonconstant B.

In characteristic two the two exceptional types also contradict this additive representation. For the elliptic family take three top charts with c maps 0,I,M into the 2D anisotropic part, where M is the matrix of multiplication by a root of X^2+X+1 over F_2, regarded over F_q. The maps I,M,I-M are invertible, so each pair has V0=0 and B entry zero, regardless of permissible b choices. For the odd-ambient Hermitian family take c maps 0,(1,0),(0,1). Choose the zero chart with b=0, the second with b(e2,e2)=1, and the third with b(e1,e1)=1; these entries satisfy trace zero in char 2. Choose the other diagonal entries to satisfy the respective trace equations. Thus the first two pairs have nonzero form difference on their 1D kernels. For the last pair the kernel is the line of e1+e2, and the trace of an off-diagonal free entry in either form can be varied arbitrarily over the fixed field, so choose the last difference nonzero there as well. This gives three distinct top vertices with all three off-diagonal entries zero. But 1+a_y+a_z=0 and 1+a_y+a_w=0 imply a_z=a_w and hence B(z,w)=1, contradiction. Therefore rank(A^2)>3 also in char 2. This completes the exact second Jordan block assertion.

The rank tail cannot start earlier than k0: the second block of size k0 contributes to the rank at every k<k0. The entry-constant tail cannot start earlier either, since left multiplication by A sends every layer indicator to the next layer indicator modulo p (the c_i are 1, b_i are 0), so entry block-constancy, once attained, persists at all higher powers. We proved nonconstancy at k0-1 directly.

## 7. Reproducibility and next obligation

[Literal partial-form graph checker](../sims/dual_modular_chart74.py) enumerates RREF subspaces, all admissible form data and restriction edges independently from the A11 spectrum. It checks size and local degrees, LR=0, every high power block-entry formula and the strict rank excess immediately below k0 (modular Gaussian elimination). PASS 16 cases, including symplectic q=2,3,4 and D<=4, parabolic q=2,3 and D<=3, elliptic q=2,3 and D<=3, both Hermitian types over F4 and D<=3. Largest graph has 2295 vertices. [Lean scalar and word normal form](../sims/ModularDualPolar74.lean) PASS 14 named theorems under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound; local no-LR word factorization and dimensional/triangular arithmetic only, geometry and counts are analytic.

The preceding p-adic companion's conditional bounds on nilpotence index are superseded by this unconditional exact theorem. Independent review and scoped novelty remain open. Full modular rank/Jordan determination below k0 remains a distinct mathematical frontier; (V) reduces it to explicit isotropic form-difference counts and their incidence-matrix ranks.
