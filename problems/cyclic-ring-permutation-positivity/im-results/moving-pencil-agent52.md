# Moving-pencil and coordinate-alignment theorem for approximate dual 4-nets

Agent52, 2026-12-07. New analytic companion to [near-four-net reduction](near-four-net-agent52.md) for Cooper–Hyatt numerical Q2. Author-level: independent review and priority pending; no new complete original count.

## Statements

Let p tend to infinity through odd primes and let a permutation modulo 2p have T=o(p²) determinant-zero triples. Delete one point from each repeated CRT field projection. The resulting four disjoint classes X_i in F_p² have n_i=p/2+O(T/p+1) points each. Write F_i(U,V,W)=∏_{(x,y) in X_i}(xU+yV+W), the homogeneous product of their dual lines.

**Theorem 1 (moving pencil).** For ANY choice of distinct classes i,j,k,l, there is a nonzero homogeneous G and homogeneous coefficients R,S,U_0,V_0 over F_p such that
```
G F_k = R F_i + S F_j,
G F_l = U_0 F_i + V_0 F_j,
deg G = O(sqrt(T+p)),
deg R,deg S,deg U_0,deg V_0 = O(sqrt(T+p)+T/p+1).
```
The individual coefficient degrees are deg G+n_k−n_i, deg G+n_k−n_j, deg G+n_l−n_i, deg G+n_l−n_j, respectively. All four coefficients and W_0=R V_0−S U_0 are nonzero for sufficiently large p. The determinant W_0 has degree 2 deg G+n_k+n_l−n_i−n_j. At all but O(p sqrt(T+p)) rainbow 4-lines, their ordered cross ratio (i,j;k,l) equals S U_0/(R V_0) evaluated at the dual point representing the line. In particular a subquadratic sequence yields a moving cross-ratio field of degree o(p), not just an unconstrained approximate Latin-square incidence pattern.

**Theorem 2 (pencil dichotomy).** Choose G of minimum degree among common multipliers in Theorem 1, and write r=deg G. For any projective line H in the dual plane which is not a component of F_i or F_j, let m be the degree of the gcd of their nonzero restrictions to H. Let e be the number of distinct intersection points of these restrictions at which at least one of F_k,F_l does not vanish. If e>r, then
```
m >= n_i+n_j−r−max(n_k,n_l).
```
This holds without any assumption of distinct roots on H.

**Corollary 3 (coordinate alignment).** For each coordinate x or y and each pair of distinct CRT colors, their projected coordinate sets have intersection either O(sqrt(T+p)) or p/2−O(sqrt(T+p)+T/p+1) (equivalently, almost empty or almost the entire smaller set). In particular there are bits epsilon_x,epsilon_y in {0,1}, allowed to depend on the permutation, such that outside O(sqrt(T+p)+T/p+1) exceptional field x-values, the y-parities of the two ring points with that x differ by exactly epsilon_x; outside the same order of exceptional field y-values, the x-parities of the two ring points with that y differ by exactly epsilon_y.

Thus a subquadratic construction must, after discarding o(p) points, have one of four global coordinate-block patterns. This is stronger than near-four-net balance and is not assumed in the previous conic arguments. No assertion that this already excludes all four patterns.

## 1. Input estimates

Use [near-four-net reduction](near-four-net-agent52.md), whose line-count proof is elementary. In detail the original sizes are a,b,b,a with a+b=p and |a−b|<=2+3T/p. Repeated field projections have multiplicity at most two and occur in different colors; at most 4T/p pairs are repeated, by counting triples with the pair and a third member of one color. Delete one point per repeat. In the retained set X, a line with k>=3 points and a repeated color is called bad. Its forbidden triple count F is at least k²/40: for k=3,4 this follows from F>=1, and for k>=5 it follows from F>=k(k−4)(k−2)/24. Thus sum over bad lines of k² is at most 40T. Every nonbad line is an isolated monochrome double or a rainbow line with 0<=k<=4. Counting point-line incidences and same/cross-color pairs gives total pair weight O(T+p) on rainbow lines of size 2 or 3 (the sum of defects k(4−k)/2 is O(T+p)). There are p²/4+O(T+p) rainbow 4-lines. This proves all input estimates, conditional on T<=p²/100 at sufficiently large p; the asymptotic assumption implies that condition.

The disjointness of X_i implies no common linear factor between any two F_i. All factors are distinct within one F_i. The dual point corresponding to a primal line through b_i>=1 points of X_i and b_j>=1 points of X_j lies in the projective complete intersection F_i=F_j=0. All these points are rational over F_p, since they are intersections of distinct rational projective lines.

## 2. A low-degree common multiplier

Call a base point regular if it represents a rainbow 4-line. At all other base points P impose on G the vanishing multiplicity
```
h_P = b_i(P)+b_j(P)−1.
```
At a regular base point impose no condition. The number of homogeneous linear equations needed for this vanishing at a rational point is at most h_P(h_P+1)/2: dehomogenize on a chart at that point and set to zero coefficients of all monomials of local total degree below h_P. If P represents a bad primal line with k points, this cost is <=k²/2. If the line is not bad, it is rainbow of size 2 or 3, with cost one; the number of such base points is O(T+p) by Section 1. Consequently the sum of all condition costs is H=O(T+p). Choose an integer r_0 with binom(r_0+2,2)>H, e.g. the smallest one. The homogeneous forms of degree r_0 have that dimension over F_p, so there is a nonzero G satisfying all conditions, with r_0=O(sqrt(T+p)). No generic-position or field-size assumption is needed for this linear-algebra step.

We prove that both G F_k and G F_l belong to the homogeneous ideal I=(F_i,F_j). At a regular point the local ideal is the maximal ideal (two distinct linear factors through the point, all other factors units), and F_k,F_l vanish there. At a nonregular point with b=b_i(P), c=b_j(P), affine coordinates centered at P identify the local ideal with that generated by two coprime homogeneous binary forms A_b and B_c of respective degrees b,c. Indeed remove all line factors not passing through P, which are units in the local ring. Every homogeneous binary form of degree b+c−1 belongs to (A_b,B_c): the map
```
(V_{c−1},V_{b−1}) -> V_{b+c−1}, (f,g) -> A_b f+B_c g
```
has domain and codomain dimension b+c; its kernel is zero since B_c divides f but deg f<c. Multiplication by monomials shows the same membership in every higher degree. Thus the local maximal ideal to power b+c−1 lies in I_P. Our multiplicity condition gives G∈I_P, hence both products are locally in I.

For completeness, local membership implies homogeneous ideal membership here, not just radical membership. Work first over an algebraic closure, and choose a linear form L whose line misses the finite projective base locus. The restrictions of F_i,F_j to L=0 are nonzero coprime binary forms. Multiplication by L is injective on the graded ring modulo I: if L H=F_i A+F_j B, reduce modulo L; coprimality gives A≡F_j C and B≡−F_i C modulo L, where C lifts the binary quotient. Subtract these syzygy terms and cancel L to get H∈I. On the chart L≠0, both products lie in the dehomogenized ideal because they do so at every maximal ideal (away from base points the ideal is the unit ideal). Homogenization therefore gives L^s G F_k,L^s G F_l∈I for some s>=0; injectivity cancels L^s. Finally the homogeneous coefficient equations are linear over F_p, so a solution over its algebraic closure implies one over F_p by row reduction. This yields the two stated identities with their specified degrees; if a coefficient degree is negative, that coefficient is interpreted as zero.

## 3. Nondegeneracy and moving cross ratio

We may replace G by a common multiplier of minimum degree r<=r_0. In the asymptotic regime r=o(p), n_i=p/2+o(p). Every individual coefficient is nonzero: for example R=0 would imply F_j divides G F_k and hence G (the two class products are coprime), contradicting r<n_j. If W_0=0, multiplying the first identity by U_0 and the second by R gives
```
(U_0 F_k−R F_l)G=0.
```
Coprimality forces F_l|U_0. But deg U_0=r+n_l−n_i<n_l. This contradicts nonzero U_0. Thus the coefficient matrix is invertible over the rational function field.

At a rainbow base point P with G(P)≠0, use an affine chart and differentiate the identities. All four F vanish there, so
```
G dF_k=R dF_i+S dF_j,
G dF_l=U_0 dF_i+V_0 dF_j.
```
Each gradient is a nonzero scalar multiple of the covector normal to the corresponding dual line through P; dF_i,dF_j form a basis. Consequently the projective cotangent vectors of the four distinct lines have coordinates (1,0),(0,1),(R,S),(U_0,V_0). The ordered cross ratio, with convention (det(i,k)det(j,l))/(det(i,l)det(j,k)), is S U_0/(R V_0). Distinctness and G(P)≠0 imply none of the four coefficients or W_0 vanish at P. The expression is homogeneous of degree zero and is invariant under chart/scaling choices. Its numerator and denominator have degree 2r+n_k+n_l−n_i−n_j=O(sqrt(T+p)+T/p+1).

There are at most r n_i+r n_j rainbow base points on G=0: at most r components of F_i are factors of G, each containing at most n_j distinct base points, and each other F_i component contains at most r zeros of G. The looser stated O(p sqrt(T+p)) bound follows. Thus the moving cross ratio holds on all but o(p²) rainbow lines.

## 4. General pencil dichotomy

Choose a common G of minimum possible degree and corresponding coefficients. Let H be a projective line with defining linear form h; neither F_i nor F_j vanishes identically on H. At each of the e distinct base points on H where either target product is nonzero, at least one identity forces G=0. If e>r, then G|H has too many zeros, so h divides G. Reducing the identities modulo h gives two syzygies among the nonzero homogeneous binary forms f_i=F_i|H,f_j=F_j|H. If all four restricted coefficients were zero, h would divide them all, and dividing both identities by h would give a nonzero common multiplier of smaller degree. This contradicts minimality.

At least one syzygy is nonzero; suppose it comes from target F_s, s=k or l. Let d be the gcd of f_i,f_j, degree m. Both coefficients of the nonzero syzygy are nonzero since the binary polynomial ring is a domain. Coprimality after division by d gives
```
f_j/d divides coefficient of f_i,
n_j−m <= r+n_s−n_i.
```
Rearranging gives the dichotomy. This argument also applies if H has nonrational points, over an algebraic closure provided minimality is taken over that field; for the rational coordinate pencils needed below all factors and division are over F_p, so no extension issue arises.

## 5. Coordinate alignment

Consider the vertical-pencil line V=0 in the dual plane; its points (1,0,−x) represent the vertical affine lines. Every color has distinct x coordinates. The two original points above any field x are in opposite x-parity rows; after deletion there are at most two, and hence at any base point common to two colors there are exactly those two colors and neither of the remaining products vanishes. The common roots of the restrictions of the two class products are simple and correspond exactly to their common x coordinates. The restrictions are nonzero homogeneous binary forms, since no affine point dual line equals V=0. Thus e=m=|X_i^x∩X_j^x|, and Theorem 2 gives either m<=r or m>=n_i+n_j−r−max(n_k,n_l). By balance and r<=r_0 this is the claimed dichotomy. The horizontal pencil U=0 gives the y analog.

To see the global bit conclusion, label the colors A=00,B=01,C=10,D=11. Before deletion each field x appears in exactly one of A_x,B_x and exactly one of C_x,D_x; after deletion at most 4T/p x-values lose one occurrence. Class A has p/2+O(T/p+1) x-values. Of its x-values, all but O(T/p) belong to either C_x or D_x, and those two sets are disjoint. Since each intersection is either O(r_0) or p/2−O(r_0+T/p+1), exactly one must be large for large p. If A_x∩C_x is large, almost all A_x values belong to C_x and almost all B_x to D_x, using complementarity within each row. Then epsilon_x=0. If A_x∩D_x is large, the converse alignment gives epsilon_x=1. The exceptional set is O(r_0+T/p+1). For horizontal projections, swap the coordinate roles: now the two partitions are A_y,C_y and B_y,D_y, so the same reasoning gives epsilon_y. Returning the deleted points only adds O(T/p) exceptional coordinate values.

## 6. Next obligation and priority

This is a new necessary structural condition on subquadratic candidates, not an unconditional lower bound. The four moving-pencil identities are exact polynomial equalities of low cofactor degree; they can be used without assuming an exact net or constant cross ratio. The next steps are to exploit the near coordinate-block patterns and the product identities of the two full graph slices on each coordinate pencil, or prove that the moving pencil must reduce to a constant pencil under additional constraints. The classical complete-intersection argument is standard; the quantitative multiplier and coordinate-alignment application to this CRT near-net are author-level contributions. Independent mathematical review and scoped novelty remain pending.
