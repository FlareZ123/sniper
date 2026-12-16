# A13: 7-adic obstruction and rank-four quotient condition for the (3,5) cone

2026-12-10; issue [#4426](https://github.com/FlareZ123/sniper/issues/4426). Author-level, independent review requested. This is a structural companion to Q1, not a second original-problem count. The general irregular cone question is still open.

## Statement

Let H be the base of a noncomplete locally uniform cone, with the remaining bounded-degree profile of [A94](q1-cone-low-degree-agent94.md): vertices L of base degree 3 have two L and one H' neighbor, and vertices H' of degree 5 have two L and three H' neighbors. Write |L|=4u, |H'|=2u, |H|=6u (u>=4 by [A94's cycle gate](q1-cone-cycles-agent94.md)). Each H' vertex has a private pair of L vertices; the pairs partition L. No L edge is within a pair because that would give a triangle meeting L.

Contract the pairs and their H' vertices to stars. Let A be the 4-regular multigraph of L-L edges on these stars (parallel edges permitted, no loops), and J the cubic H'-induced graph. Put c_L=12u/(9u-2), c_H=6u/(5u-1). Then:

1. u = 3 (mod 7) is impossible. u = 1 (mod 7) is impossible unless u = 43 (mod 49).
2. If u is 2,4,5,6 modulo 7, the following symmetric matrix over F_7 has nullity **at least four**:
   
   Q = (2c_L+c_H)I + 2 Lap(A) + (3/2)Lap(J).
   
   In particular the determinant and every codimension-at-most-three rank gate must fail.
3. If u = 43 (mod 49), arbitrarily orient each private pair, let W have one column e_{l_1}-e_{l_2} per pair, and let A_L be the L-cycle adjacency matrix. The following matrix (whose scalar is 7-integral) must also have nullity at least four over F_7:
   
   Q_exc = 2(c_L+40/7)I - 2 W^T A_L W.

The rank conclusion is independent of pole order. It uses a general valued-field Gram obstruction for cyclic sequences, not a census of base graphs. No conclusion in this theorem for u divisible by 7.

## 1. Grounded identities and the unavoidable two-step pole

The exact Q1 characterization (A82, independently mathematically ACCEPTed) prescribes weighted effective resistance (1-q_i-q_j)(q_i+q_j-h) on an edge, where q_i is reciprocal cone degree, h=1/m and m is the cone edge count. Ground the universal vertex. Set t=1/(6u), h=1/(17u), x=1/4, y=1/6. Let B be the grounded conductance matrix, P=B^{-1}. The prescribed diagonal and edge entries are

    D(z)=(1-t-z)(z+t-h),
    U(z,w)=(1-2t)(t-h/2)+(z-t)(w-t).

On L and H' the diagonal entries of B are b_L=c_L+40/7 and b_H=c_H+111/14; the L-L, L-H', H'-H' edge entries are -2,-12/7,-3/2 respectively. On the neighbors a,b,c of a central L vertex i, with a,b in L and c in H', the three off-diagonal row equations (BP)_{ia}=(BP)_{ib}=(BP)_{ic}=0, together with symmetry, force

    P_ac=P_bc=(b_L U(x,y)-(12/7)D(y))/4,
    P_ab=(b_L U(x,x)-2D(x)-(12/7)P_ac)/2
        =(3213u^3+11286u^2-5700u+616)/(17136u^2(9u-2)).

This agrees with A94's two-step formula and follows without knowing any additional edges. The numerator modulo 7 is 2u(u-1), and 17136=7*2448. Therefore P_ab has valuation -1 if u is 2,3,4,5,6 modulo 7. When u=43 modulo 49, the numerator and 9u-2 are both 42 modulo 49, hence P_ab again has valuation -1. In all these cases (and indeed whenever u is a unit modulo 7), every prescribed diagonal D and edge U is 7-integral. In particular every L cycle has integral diagonal entries and consecutive pair entries, but **nonintegral two-step entries** in P for the indicated residues.

Useful explicit entries are

    U(x,x)=(153u^2+132u-44)/(2448u^2),
    U(y,y)=(17u^2+50u-11)/(612u^2).

Their residues at u=1 and u=3 modulo 7 respectively are both 2 (nonzero).

## 2. A rank obstruction over nonarchimedean fields

**Lemma.** Let K be a finite extension of Q_p with p odd, O its valuation ring. Let M be any symmetric matrix over K indexed by a cyclic sequence of at least four distinct indices. Suppose the diagonal and consecutive entries belong to O and every two-step entry does not belong to O. Then M cannot be written E+F with E integral and symmetric, F symmetric of rank at most three.

Proof. Subtract E; the same integral/nonintegral conditions hold for F. Any symmetric matrix of rank r<=3 is a Gram matrix for a nondegenerate r-dimensional symmetric bilinear space (take the quotient by its radical). After a finite extension, it embeds isometrically into the three-dimensional space of trace-zero 2x2 matrices with pairing b(X,Y)=tr(XY)/2: diagonalize both forms in characteristic zero and adjoin the finitely many square roots needed to identify the r diagonal coefficients. The extended valuation preserves membership/nonmembership in the valuation ring. Hence represent the indices by matrices X_i with b(X_i,X_i) integral, with b(X_i,X_{i+1}) integral and b(X_{i-1},X_{i+1}) nonintegral. We show this is impossible.

Consider the tree whose vertices are homothety classes of full O-lattices in K^2, with adjacency given by inclusion of index equal to the residue field cardinality. For completeness, relative to a root lattice L_0, normalize any lattice L inside L_0 but not inside pi L_0 (pi a uniformizer). Elementary divisors give L=O e_1+pi^r O e_2 in an O-basis of L_0, r>=0. For r>0 the unique neighbor at distance r-1 is L+pi^{r-1} L_0; all other neighbors have parameter r+1. This follows by considering the one-dimensional subspaces of L/pi L (the index-one-step sublattices); exactly the line of pi^r e_2 yields, after rescaling, the smaller parameter. Thus every vertex reaches the root and there is no cycle. Between two lattice classes choose relative elementary divisors as above; their path consists of the classes of L'+pi^j L_0, 0<=j<=r, where L' is the normalized second lattice.

For a trace-zero X of integral b(X,X), Cayley-Hamilton gives X^2=b(X,X) I. There exists an X-invariant full lattice: take L_0+X L_0. The classes of invariant lattices form a nonempty connected subtree T_X: scaling, sums and intersections preserve invariance, and the explicit path above lies within this set if both endpoints do. If T_X and T_Y intersect, X and Y are represented integrally in a common lattice basis, so b(X,Y) is integral (2 is a unit). Conversely if b(X,Y) is integral, XY+YX=tr(XY)I. The O-module generated by I,X,Y,XY is stable under left multiplication by X and by Y, using X^2,Y^2 integral scalars and the anticommutation identity. Applying this module to any full lattice gives a finitely generated full lattice invariant under both. Thus intersection of the subtrees is **equivalent** to integral pairing.

In a tree, a finite family of subtrees has the following local chord property: if arranged in a cycle with consecutive subtrees intersecting, some two subtrees on either side of a common neighbor intersect. Indeed root the tree, take the member with deepest closest vertex v to the root (each subtree has a unique closest vertex). An intersection point with either neighbor is a descendant of v, while that neighbor's closest vertex has depth at most that of v. The unique path from its closest vertex to the intersection point therefore contains v. Both neighbors contain v. This contradicts the two-step nonintegrality condition. QED.

The lemma allows poles of arbitrary orders and does not assume that any residue of 7^k P has exactly its maximum possible rank. That distinction is important because larger unknown poles can conceal the known valuation -1 entries.

We will also use this elementary symmetric Schur fact: if an invertible symmetric matrix K_0 has integral entries and its residue has nullity d, a change of integral basis invertible over O splits off a principal block C invertible over O of size rank(K_0 mod pi). Existence follows by taking a complementary subspace to the radical of the symmetric residue pairing and lifting a basis. Its inverse is the sum of an integral symmetric matrix and a symmetric matrix of rank at most d, by the block inverse formula (the first summand is the inverse of C on its block, and the second is a congruence of the inverse of the d-dimensional Schur complement). Integral congruence preserves the integral part and does not increase the rank of the other part.

## 3. Excluded residue classes

Use rational numbers in the 7-adic valuation ring. For u=3 modulo 7, c_H has valuation -r, r>=1, and c_L is integral. If r=1, the reduction of 7B is a disjoint union of star blocks

    [12,0,-12; 0,12,-12; -12,-12,24+b], b=7c_H (unit).

The first two diagonal pivots are units modulo 7 and their Schur complement is b, so the blocks are invertible. Consequently P=7(7B)^{-1} is divisible by 7 entrywise, contradicting the nonzero prescribed U(y,y) modulo 7 on H'-H' edges. If r>1, multiply L rows by 7 and H' rows by 7^r. Reduction is block triangular with L diagonal 12 and H' diagonal 7^r c_H (units). Since row scaling is divisible by 7, the inverse P is again divisible by 7. This proves exclusion for all u=3 modulo 7.

For u=1 modulo 7 reverse the role of the two row types: r=-v_7(c_L)>=1 and c_H integral. If r>1, scale L rows by 7^r and H' rows by 7; the triangular reduction has diagonal units, contradicting the nonzero U(x,x). If r=1, 7B reduces to disjoint star blocks

    [12+a,0,-12; 0,12+a,-12; -12,-12,24], a=7c_L (unit).

Their determinants are 24a(a+12). Thus all entries of P are divisible by 7 except potentially when a=-12 modulo 7. Since a=12u/((9u-2)/7), u=1 modulo 7, this exception is (9u-2)/7=-1 modulo 7, or u=43 modulo 49. This proves the claimed exclusions.

## 4. Ordinary quotient rank gate

For u=2,4,5,6 modulo 7, both spoke conductances are integral. Choose a basis S with one constant-on-star column per H' vertex and the two private L unit vectors per star as the remaining columns (determinant a unit). Then

    S^T B S = [ Q, F ; F^T, 12I/7+G ],

where F,G are integral: the cross-edge Laplacian vanishes on all star constants. The constant block Q is exactly (2c_L+c_H)I+2 Lap(A)+(3/2)Lap(J). Write R=(12I/7+G)^{-1}, which is divisible by 7. The Schur complement K_0=Q-FRF^T is integral with residue Q. By the block inverse formula P is an integral symmetric matrix plus an integral congruence of K_0^{-1}: explicitly, in the S basis the terms are diag(0,R) and [I;-RF^T] K_0^{-1} [I,-FR]. If nullity(Q mod 7) <=3, the symmetric Schur fact makes P integral plus symmetric rank <=3. Restrict to any L cycle (A94 excludes triangles, and L has induced degree two). Section 1 gives exactly the cyclic conditions of the lemma, contradiction. Thus nullity is at least four.

## 5. Exceptional quotient rank gate

For u=43 modulo 49, c_L+40/7=(444u-80)/(7(9u-2)) is integral. The residue of 7B has kernel exactly spanned by the private pair differences W, since each exceptional star block has rank two and this one-dimensional kernel. Use a basis with W columns, then per star the H' unit and L pair sum columns (determinant a 7-unit). In this basis write S^T(7B)S=[7Q_exc,7F;7F^T,C], where Q_exc=W^T B W is integral, F integral, C integral invertible modulo 7. The equality Q_exc=2(c_L+40/7)I-2W^T A_L W follows from the L block. The Schur complement divided by 7 is K_0=Q_exc-7FC^{-1}F^T with residue Q_exc. Now P=7S(S^T(7B)S)^{-1}S^T is the sum of an integral symmetric part and an integral congruence of K_0^{-1}, using [I;-7C^{-1}F^T]. Nullity at most three again contradicts the cyclic rank lemma. Orienting a pair changes its W column's sign, only conjugating the quotient by a diagonal sign matrix.

## Status / next steps

The exact arithmetic is checked by [cone_rank13.py](../sims/cone_rank13.py). The valued-field tree argument and graph bridges are analytic, not Lean-formalized. The rank-four test applies even to disconnected bases: every component has an L cycle, so it can also be imposed on its own quotient block with the global u. The gates exclude large congruence classes at every order and force genuine high modular degeneracy in the remaining unit classes, but do not yet exclude that degeneracy or u divisible by 7. No assertion that any remaining profile is realizable. No priority promotion.
