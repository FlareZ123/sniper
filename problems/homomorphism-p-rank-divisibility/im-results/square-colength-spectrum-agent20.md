# Exact small-dimensional cocycle spectrum via square presentations

Agent 20, 2026-12-09, issue #4216. New analytic companion to the [A34 auxiliary-core theorem](auxiliary-core-minima-agent34.md). This is an all-module result, not a claim about arbitrary-group minima in higher ranks.

## Theorem

Let p be an odd prime, P=C_p^2, R=F_p[P]=F_p[X,Y]/(X^p,Y^p), and M an arbitrary nonzero R-module of dimension b with b<4p-4. Put z(M)=dim Z^1(P,M). Then z(M)>=b, and **there exists** such a module with z(M)=b exactly at the following six dimensions (intersected with the stated range):
    
    {p, 2p-1, 2p, 3p-2, 3p-1, 3p}.

At every other dimension in that range the exact minimum over modules is b+1. For example, at p=5 all modules of dimensions 6,7,8,11,12 have z(M)>=b+1, and this is sharp. A34 previously obtained the first interval p<b<2p-1. A89's [principal-colength gaps](principal-ideal-normal-maximum-agent89.md) constrain cyclic dual modules (one-by-one presentations), not arbitrary square presentations. The new ingredient is the classification of two- and three-generator square presentations below 4p-4.

## 1. Reduction and filtered matrix lemmas

As in the independently reviewed regular-module argument, let s=dim M^P, embed M into R^s by dualizing a minimal generating surjection to M^*, and let Q=R^s/M, h=dim Q^P. Then z=b+h-s and p^2s-b<=p^2h. Since b<4p-4<p^2, h>=s. Equality z=b gives h=s. The dual exact sequence gives a square presentation L:R^s->R^s->M^*->0 with entries in I=(X,Y). Its cokernel has dimension b=dim ker L.

Let F_d denote the subspace spanned by monomials of total degree at least d in R. The homogeneous dimension in degree d, 0<=d<=2p-2, is min(d+1,2p-1-d). Since L(F_(p-1)^s)<=F_p^s, rank-nullity gives b>=ps. Hence s<=3 in our range.

For clarity, we prove the following general matrix-division fact. Extend scalars to an infinite field k of characteristic p if necessary; linear ranks do not change. Work initially over S=k[[X,Y]]. Suppose column i has order d_i>=1, and its initial homogeneous column evaluated at (1,0) is e_i after a constant invertible row operation. Then coker_S L has a unique normal form over k[[Y]] on the basis

    X^a e_i, 0<=a<d_i.

Indeed cancel a forbidden monomial X^u Y^v e_i with u>=d_i by subtracting X^(u-d_i)Y^v times column i. The other terms of that column of the same degree have smaller X-exponent; higher terms increase total degree. Process increasing total degree and, within each degree, decreasing X-exponent. Each degree terminates and the completed power series give the desired division without decreasing total degree. For uniqueness, in a nonzero combination of columns take the smallest total degree among the products, and the largest X-exponent among the leading monomials at that degree. The corresponding terms of the initial columns with Y-exponent zero are in distinct rows, and all same-degree error terms have smaller X-exponent. At least one forbidden leading monomial survives. Thus no nonzero combination is a normal vector.

A generic linear change of coordinates can ensure the displayed hypothesis whenever the determinant of the initial homogeneous columns is nonzero: evaluate along a direction off that homogeneous zero set and invert the matrix of the resulting column values. The change preserves the truncated ideal (X^p,Y^p) by Frobenius, as does its inverse. Therefore the original truncated cokernel is the above free k[[Y]]-module modulo Y^p and the image of X^p. In particular:
- if all d_i=1, every normal monomial has X-exponent zero, so X^p has zero image modulo Y^p by degree preservation. The length is ps.
- if (d_1,d_2)=(1,2), the normal basis modulo Y^p has 3p terms. Its only term of degree >=p is Y^(p-1) X e_2, of degree exactly p. Thus the image of X^p has dimension at most one, giving length 3p or 3p-1.
- in the scalar case of order j, the length is at most jp.

These facts hold for arbitrary higher-order terms, not only homogeneous matrices.

## 2. One generator

If s=1, write L=(f). The scalar filtration comparison, already used in A89's principal-colength argument, gives lower length j p-floor(j^2/4) for order j. Only its first few cuts are needed here: for order 1, 2, 3 compare degrees p-1 to p, p-2 to p, and p-2 to p+1, respectively. Their differences are p, 2p-1, 3p-2. For order at least 4 compare p-2 to p+2; the difference is 4p-4, excluding this case. Zero f is excluded as its colength is p^2. The matrix-division upper bounds then put b in {p,2p-1,2p} or the interval [3p-2,3p].

## 3. Two generators: the new singular-pencil analysis

Write the degree-one part L_1=XA+YB. If its determinant is not the zero polynomial, the (1,1) division case gives b=2p.

Otherwise all members of this two-by-two pencil have rank at most one. A nonzero member can be normalized by constant row and column transformations to diag(1,0); with the other member [[a,b'],[c,d]], the vanishing determinant polynomial forces d=0 and b'c=0. Thus there is either a common column kernel or a common row kernel. In the zero-pencil case both hold. We may transpose to assume a common column kernel: transpose preserves rank over R because the bilinear pairing taking the coefficient of X^(p-1)Y^(p-1) in products is nondegenerate, and the two matrices are adjoint for its coordinatewise extension. After a constant column operation the first column has order at least one, the second at least two.

Let v_1 and v_2 be their homogeneous parts of degrees 1 and 2, allowing zero. If det(v_1,v_2) is not identically zero, use the (1,2) division case: b is 3p or 3p-1.

If det(v_1,v_2)=0, consider homogeneous input vectors of respective degrees p-2,p-3. Their leading output v_1 a+v_2 b' has degree p-1, with no truncation. The polynomial column space has rank at most one over k(X,Y), so projection to a suitable single row is injective on its image (or the image is zero). The image in that row has dimension at most p, the dimension of degree-(p-1) forms. The homogeneous input dimension is (p-1)+(p-2), giving a subspace of leading-output kernel of dimension >=p-3. Add it to the filtered domain F_(p-1) direct_sum F_(p-2), disjoint by degrees. The entire sum maps into F_p^2. Hence

    b >= 2p+(p-1)+(p-3) = 4p-4,

which is excluded. This handles every singular linear pencil, including higher-order determinants identically zero.

## 4. Three generators

If s=3 and det L_1 is nonzero, the (1,1,1) division case gives b=3p. Otherwise its polynomial column-space rank k is at most two. On homogeneous inputs of degree p-2, the output lies in degree p-1. Projection to k selected coordinates is injective on the column space over k(X,Y), so its image has dimension at most k p. The kernel dimension is at least 3(p-1)-2p=p-3. Adding those input vectors to F_(p-1)^3 gives a subspace mapping into F_p^3. Thus b>=3p+(p-3)=4p-3, excluded. The initial bound b>=ps already excluded s>=4.

The six possible equality lengths follow.

## 5. Attainment and the exact minimum

For every nonzero principal f in I, M=(R/(f))^* has s=1, and Q^*=(f) is a nonzero cyclic module, so h=1 and z=b. The monomial image ideal (X^aY^c) has basis X^iY^j with a<=i<p and c<=j<p, of cardinality (p-a)(p-c). Thus the principal examples X, XY, X^2Y give colengths p,2p-1,3p-2. Direct sums (z and b both additive) give 2p,3p-1,3p. All six allowed lengths are attained when in range.

For any 0<b<p^2, write b=ap+c with 0<=c<p. The quotient R/(X^(a+1),X^aY^c) has b standard monomials: a full X-rows of p terms and c terms of the next row (interpret X^p=0 at the edge). Its dual M has s=1; Q^* is the displayed ideal, generated by at most two elements, so h<=2. Hence z<=b+1. Combining with the classification proves the exact minimum at every stated dimension.

## 6. Evidence and limits

[SquareColength20.lean](../sims/SquareColength20.lean), blob 050e94053c95091a6970bb394df27ff4955a8b2d, independently compiled with Lean 4.36.0-rc2: all 13 named theorem axiom reports are standard-only. It proves literal membership, nonduplication and count of the monomial rectangle for the witnesses; the unique high-degree normal monomial for orders (1,2), the degree-one case, the normalized F5 singular-pencil algebra by exhaustive kernel reduction, the filtration arithmetic and the low-spectrum implication. Matrix division, vector-space rank and cohomology remain analytic; this is not a full formalization of the module theorem.

[Diagnostic](../sims/check_square_colength20.py) independently builds the actual multiplication matrices over F_p and performs exact modular elimination on 720 reproducible generated presentations (p=3,5,7,11, sizes 1,2,3, regular/singular/higher-order leading cases). All passed the six-value test within the theorem range and the targeted length bounds, including the 3-by-3 singular pencil without common constant kernel or cokernel. These are checks, not premises of the universal proof.

The higher-rank group localization is separate. This sharper module bound alone does not close the arbitrary-target r>=2p gap, since the auxiliary rank can lie at an equality length and the original core can contain two regular blocks. No new original-problem count. Independent review and external priority remain open.
