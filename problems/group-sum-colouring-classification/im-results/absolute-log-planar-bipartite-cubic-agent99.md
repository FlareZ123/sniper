# Absolute logarithmic simple planar bipartite cubic detection

Agent99, issue #4085, 2026-12-10. New author-level companion theorem. Independent review and scoped external priority pending; no additional original problem increment.

## Result

For an absolute constant C, every two nonisomorphic finite abelian groups H,K of the same order h admit a connected **simple planar bipartite cubic** graph on at most C log(P_min) vertices whose nowhere-zero group-sum-colouring counts differ. Here P_min is their first differing prime-power torsion threshold, as in the dossier. Consequently the minimum distinguishing order in this simultaneous class is Theta(log P_min), uniformly in h, all primary ranks, and exponents. Every such connected graph is bridgeless and has no cut vertex. No planar 3-connectivity assertion is made.

The proof is an approximate, but separating, count transfer of **absolute linear size** from every connected plane bipartite loopless cubic multigraph. It does not assert an exact linear-combination identity at that size. The earlier exact cube interpolation has O(h^2) overhead; the new proof replaces it by a common rational approximation with absolute error <1/4. The key is truncation by total length over all edges, rather than a separate high-accuracy approximation on each edge.

## 1. Conditional transfer and certified leading terms

Use the cube-minus-edge conditional matrix M_H and edge matrix E_H from [the universal cube transfer](universal-cube-planar-bipartite-agent99.md). Its state set is X=(H\{0}) x H, and E[(a,b),(c,d)]=[a=c][b!=d]. Put Q=h-1. Let A be the subspace of real functions on X depending only on a; its orthogonal complement consists of functions with zero sum over b for each a. Write Pi_A for the orthogonal projection. Then

    E=Q Pi_A-(I-Pi_A),
    D=sqrt(Q) Pi_A+(I-Pi_A),
    J=2 Pi_A-I,
    T=M E,  K=D T D^{-1}=D M D J.

Thus K is similar to T, with condition number of D equal to sqrt(Q). All norm estimates below are Euclidean operator norms, also on the complexification. Big-O constants are absolute and independent of the group and dimension.

The exact integer inclusion-exclusion certificate of the preceding proof (all 2^22 forbidden-equation subsets, unit pivots or one factor 2) gives 553 aggregate polynomial kernels for M. Their coefficients are integer polynomials in h; a nonunit-pivot kernel additionally has factor t2=|H[2]| and a membership condition in 2H. We use its full-state output, not the compressed positive-sector enumeration. The new [degree checker](../sims/cube_multiscale_agent99.py) reads that output. It verifies the following complete list of 24 retained terms, with the displayed leading coefficient times h^degree. Here [relation] denotes its zero-one kernel, U_x=a+b, U_y=c+d, and L_x=2a+b, L_y=2c+d.

| Term (and transpose when indicated) | Degree | Leading coefficient |
|---|---:|---:|
| constant 1 |9|1|
| [b=0], [d=0] |8|1 each|
| [b=d] |7|-3|
| [b=d=0] |7|1|
| [U_x=U_y] |7|-2|
| [U_x=0], [U_y=0] |6|2 each|
| [b=0,a=U_y] and transpose |6|-2 each|
| [a=c] |6|6|
| [a=c,b=d] |6|-4|
| [b=U_y] and transpose |5|-2 each|
| [b=0,U_y=0] and transpose |5|4 each|
| [U_x=U_y=0] (both zero) |5|4|
| [a=c,b=0] and transpose |5|6 each|
| [a=c,b=d=0] |5|-10|
| [L_x=L_y] |5|-1|
| t2 [b+d in 2H] |4|-2|
| t2 [b in 2H], t2 [d in 2H] |3|1 each|

The list counts a transpose separately. The checker verifies leading degrees, coefficients and equality of all paired transpose polynomials. Exactly 132 other aggregate terms vanish because they impose a=0 or c=0. The remaining 397 terms give a remainder R with

    ||R|| <= 112714 h^(11/2).

For completeness, this bound is a uniform finite certificate, not an extrapolation from group orders. For each relation matrix, let e_L,e_R be the number of free variables plus nonunit Smith factors of its left and right two-column projections. As proved in the earlier cube manuscript, its 0-1 kernel norm is at most h^((e_L+e_R)/2). Dropping any membership condition and bounding t2<=h is safe. For every remaining nonvanishing term the checker establishes

    2 degree + e_L+e_R + 2[nonunit pivot] <= 11.

The sum of absolute polynomial coefficients of these terms is 112714. This proves the claimed remainder estimate, with no restriction on 2-, 3-, or higher torsion.

## 2. Orthogonal decomposition and exact marginal relations

Let C be the constant line, spanned by the normalized constant vector c. Put A0=A intersect C-perp. For centered functions g:H->R (sum g=0), define the isometric embeddings

    B g(a,b)=g(b)/sqrt(Q),
    U g(a,b)=g(a+b)/sqrt(Q),
    L g(a,b)=g(2a+b)/sqrt(Q).

Use the same notation for their images when unambiguous. These images are perpendicular to A, since summing over b for fixed a gives zero. Summing over all nonzero a gives the exact Gram identities on centered functions

    B* U = -I/Q,   U* L = -I/Q,
    B* L = (h P_2-I)/Q,

where P_2 is averaging on the cosets of 2H. Indeed sum over all a of g(b+2a) is t2 times the sum over its coset, equal to h(P_2 g)(b), and deleting a=0 subtracts g(b). The other identities use the bijection a->a or -a and the centered condition. Therefore the P_2 component of L is exactly its B component: if P_2 g=g, g(2a+b)=g(b). On ker P_2 the cross Grams are -I/Q. This is the only torsion issue in the leading marginal algebra.

Let U' be the orthogonalized U image perpendicular to B, obtained from the embedding (I-Pi_B)U by dividing by sqrt(1-Q^(-2)). Thus Pi_U=Pi_U'+O(h^-1). Define the medium subspace

    V=A0 direct_sum B direct_sum U',

and W=(C direct_sum V)-perp. All sums here are orthogonal. Let L' be the range in W of the projection of L(ker P_2). On that domain the projection onto B+U' has norm O(h^-1) by the displayed cross Grams; hence the projected embedding has Gram I+O(h^-2), is injective for sufficiently large h, and can be normalized by its positive Gram inverse square root. It follows

    Pi_W Pi_L Pi_W = Pi_L' + O(h^-2).

If ker P_2 is zero, both sides vanish exactly. To see the estimate explicitly, let F=Pi_W L|ker P_2. Then F*F=I+O(h^-2), and the projection onto its range is F(F*F)^(-1)F*. Their difference FF* - F(F*F)^(-1)F* has norm O(h^-2). The coset component of L is in B and projects to zero. This argument also covers arbitrary mixtures of primary components.

Let v in B be the unit vector proportional to the centered indicator of b=0 on X. Its sign is chosen positive at b=0. With u=1_{b=0} and 1 the constant-one vector on X,

    1=sqrt(hQ) c,
    u=sqrt(Q/h) c+(Q/sqrt(h)) v.

These normalizations are exact.

## 3. Uniform multiscale block estimates

In the orthogonal decomposition C,V,W, define

    S=6 Pi_A0+3 Pi_B+2 Pi_U' on V,
    R_0=4 I_W+Pi_L' on W.

We establish the following complete block estimates for K (stars denote transpose, not complex conjugation of h):

    K_CC = h^12 + O(h^11),
    K_CV = -h^10 v* + O(h^9),
    K_VC =  h^10 v  + O(h^9),
    K_VV = h^8 (S-v v*) + O(h^7),
    K_CW, K_WC = O(h^7),
    K_VW, K_WV = O(h^(13/2)),
    K_WW = h^6 R_0 + O(h^(11/2)).                 (1)

Here vectors v are in V. Details, including the terms with exceptional zero indicators, are important:

* The constant kernel is 11*. In D M D J it is supported on C, where its coefficient h^9+O(h^8) is multiplied by hQ^2. The b-zero pair has kernel u1*+1u*. In the C,V cross blocks, multiplication by D on C gives sqrt(Q), and J gives a minus sign on B, so the cross scalar is exactly plus/minus its polynomial coefficient times Q^2. This gives the leading +/- h^10 v. The C-C contribution is O(h^10). The b-zero double kernel is uu*; its medium block with the negative sign from J has leading -h^8 vv*, since ||Pi_V u||^2=Q^2/h. Its C-V cross is O(h^8) and it has no W block.
* The equality a=c is h Pi_A, giving leading 6h^8 Pi_A0 and no C-V or W contribution. Equality b=d and equality U_x=U_y are Q times the projections onto C+B and C+U. On V they enter with the negative J sign and give 3h^8 Pi_B and 2h^8 Pi_U, respectively; replacing Pi_U by Pi_U' costs O(h^7). They have no C-V cross or W block. Their C-C blocks are O(h^9), far below h^12. Equality of both a,b is the identity. Its coefficient -4h^6+O(h^5) gives +4h^6 I_W on W and O(h^7) on C+V. The L equality is Q Pi_{C+L}; D and J preserve its C and centered components. Its W-W leading contribution is +h^6 Pi_W Pi_L Pi_W, hence +h^6 Pi_L' with O(h^5) error by Section 2; its other blocks are at most O(h^7), and its W cross blocks at most O(h^6) (C-W is zero).
* The U-zero pair, like the b-zero pair, has kernel 1 times a zero-total indicator plus its transpose, with one constant end and the other in C+U. Its degree-six coefficient gives norm O(h^8): ||D1||=sqrt(h)Q, while the D-norm of a zero-total indicator is O(sqrt(h)), since its C projection has norm sqrt(Q/h). It has no V-V or W block. The degree-five BU and UB equalities and the two zero-indicator cross kernels and double-U-zero kernel have both ranges in C+V. Their unscaled norms are at most Q, so after D on both sides and their coefficient they give O(h^7), with no W block. The parity equality t2[b+d in 2H] likewise has range in C+B; its row sum is t2 Q |2H|=Qh, so after D its degree-four coefficient gives O(h^7). The one-sided parity kernels also have both ranges in C+B; their norm before D is at most h^3 (bound t2<=h and matrix size hQ), so their degree-three coefficients give O(h^7).
* Let F be the isometric embedding of functions of a supported on b=0, i.e. (Fg)(a,b)=[b=0]g(a), and let U_all be the isometric total-marginal embedding including constants. For the degree-six kernel [b=0,a=U_y], the operator is sqrt(Q) F R U_all*, with R restriction from functions of H to S=H\{0}, of norm <=1. Its transpose is the paired term. Now ||D F||<=sqrt(2): projecting Fg to A reduces its norm by sqrt(h), and D expands only A by sqrt(Q). On the centered total image D acts as identity; on C by sqrt(Q). Therefore these two terms have total norm O(h^7), no W-W block, W-V and V-W norm O(h^(13/2)), and W-C/C-W norm O(h^7). The W-V improvement follows because any W projection kills the U_all end and U_all* D|_V has norm <=1 (its C part vanishes). The degree-five kernels [a=c,b=0] and transpose are sqrt(h) F A_all* and transpose, with A_all the isometric a-only embedding. Their norm after D on both sides is O(h), so their contributions are O(h^6); their W-W block is zero. The triple equality a=c,b=d=0 has norm one, and its degree-five coefficient gives O(h^6) overall and O(h^5) on W-W.
* Finally the remainder has norm O(h^(11/2)) before D; the D norms on C or V are at most sqrt(Q), while D|_W and J|_W have norm one. Thus its full norm is O(h^(13/2)), its W-W norm O(h^(11/2)), and W cross norm O(h^6). These satisfy every error bound in (1).

All unlisted blocks of explicitly retained kernels were covered by the same range or norm estimates; in particular no order-h^8 term on W is being ignored. The leading C-V correction and the -vv* in the medium block have opposite effects under Schur elimination, as shown next.

## 4. Six uniform spectral clusters, with resolvent bounds

The six positive centers and their radii are

    lambda = (4 h^6, 5 h^6, 2 h^8, 3 h^8, 6 h^8, h^12),
    r_j = lambda_j h^(-1/4).

For all sufficiently large h, the disks are disjoint, and the spectrum of K lies in their union. On each boundary circle Gamma_j,

    ||(z I-K)^(-1)|| <= C_0/r_j                       (2)

for one absolute C_0, even though K need not be normal. We prove both claims from (1), so no group-dependent eigenvector condition number is assumed.

Near the largest center, compare K with h^12 on C and zero on V+W. Their difference in norm is O(h^11), whereas the distance from the contour to the spectrum of that comparison matrix is r_j=h^(47/4). The elementary Neumann-series inverse bound proves (2).

For |z|<=10h^8 the scalar a-z=K_CC-z satisfies a-z=h^12(1+O(h^-1)). Eliminate the C block from K-zI. The medium Schur correction is

    -K_VC (a-z)^(-1) K_CV = +h^8 vv*+O(h^7).

It exactly cancels the leading negative rank-one term. The V-W and W-V corrections are O(h^5), W-W correction O(h^2). Thus the Schur matrix on V+W is

    [ h^8 S-zI+O(h^7)          O(h^(13/2))       ]
    [ O(h^(13/2))              h^6 R_0-zI+O(h^(11/2)) ].        (3)

The triangular elimination multipliers have uniformly bounded norm, since the C-to-other and other-to-C block norms divided by |a-z| are O(h^-2). On a medium contour, the block diagonal comparison of (3) is normal with eigenvalues only among the three medium and two low centers; its inverse norm is <=1/r_j. Its perturbation is O(h^7), smaller than r_j. This proves (2) there. On a low contour, eliminate the V block of (3): it is invertible with inverse O(h^-8), because S has minimum eigenvalue 2 on V and |z|=O(h^6). The new W-W correction is O(h^5). The low block is now h^6 R_0-zI+O(h^(11/2)), and the two elimination multipliers are O(h^(-3/2)). The normal low comparison inverse is <=1/r_j, with r_j of order h^(23/4), proving (2) also there. Empty blocks are harmless.

To justify that these contours enclose the entire spectrum, use the following homotopy from the normal block diagonal K(0)=diag(h^12,h^8 S,h^6 R_0) to K(1)=K. Multiply each error term in (1) by s in [0,1], multiply all leading cross blocks by s, and replace the leading medium block by h^8(S-s^2 vv*). At s=0 all eigenvalues are at the displayed centers. At every s, the same estimates above hold uniformly: the leading Schur correction is +s^2 h^8 vv*, again cancelling the rank-one term. Thus no contour contains an eigenvalue on its boundary at any s. By continuity of the characteristic polynomial roots with multiplicity (or the argument principle for its determinant), the number of eigenvalues inside each contour is unchanged. At s=0 their sum is the dimension, so this is also true at s=1. This proves spectral confinement and the resolvent bound without asserting real eigenvalues or diagonalizability.

## 5. One common rational filter with uniformly small operator norm

Define the rational polynomial

    f_h(z) = product_j (1-z/lambda_j)^(m_j),
    (m_1,...,m_6)=(8,8,200,200,200,120000),
    d=deg f_h=120616.

It has f_h(0)=1 and depends only on h, not on H. These deliberately coarse absolute exponents can be reduced; no optimization is needed. On Gamma_j the j-th factor base has absolute value h^(-1/4). If the scale exponent of lambda_k is <= that of lambda_j, a different factor base is bounded by 13 h^(s_j-s_k), with s=(6,6,8,8,8,12). For h>=13^1000, absorb 13 into h^(1/1000). The finite exponent calculation in the checker is

    -250 m_j + sum_{k!=j, s_k<=s_j} (1000(s_j-s_k)+1)m_k <= -1000.

For higher-scale roots, all factor bases are <=1+12 h^-2; since d is absolute, their entire product is <=2 for all sufficiently large h. Consequently |f_h(z)|<=2/h on every contour. The holomorphic polynomial functional-calculus formula and (2) give

    ||f_h(K)|| <= sum_j (length Gamma_j)/(2 pi) * (2/h) * C_0/r_j
               <= 12 C_0/h.

For clarity, the formula follows by integrating the resolvent times the polynomial on contours enclosing the spectrum; for matrices it is the ordinary Cauchy integral formula (equivalently apply it to each Jordan block). No normality is needed. Similarity with T and ||D|| ||D^-1||=sqrt(Q) then yields

    ||f_h(T)|| <= 12 C_0/sqrt(h) <= h^(-1/4)          (4)

for all h above one absolute threshold h_0. All preceding large-h requirements are uniform, so a single threshold works for every finite abelian group. The proof is quantitative in principle: all polynomial coefficients and the remainder constant are explicit, and the block estimates involve only finitely many elementary norm bounds. We do not optimize or list a numeric h_0. The final asymptotic constant is absolute, not group dependent.

## 6. Total-degree geometric expansion: linear size, not quadratic

Let G be any connected plane bipartite loopless cubic multigraph on N>=2 vertices and m=3N/2 edges. Denote its integer nowhere-zero count for H by Z_H(G). Fix h>=h_0, increasing h_0 to at least 256 if necessary. Write F=f_h(T), P=I-F. Since (4) gives ||F||<1,

    E = E P sum_{k>=0} F^k = sum_{k>=0} E P F^k.     (5)

This is norm-convergent, and all polynomials P f_h^k have zero constant coefficient because P(0)=0. Thus each term in (5) is a common rational linear combination of nonempty cube chains: a monomial E T^ell represents ell copies of the cube-minus-edge, with the ordinary edge tensor at the two outside interfaces as in the earlier exact transfer. Its length is at most d(k+1). Here 'common' means identical rational coefficients for all H of order h.

Insert (5) at all m edges in the usual tensor contraction for Z_H(G), whose vertex tensor is the zero-one condition on its three incident half-edge states that all prescribed cavity sums agree with the sums of the other two labels. This describes exactly the ordinary nowhere-zero count. Expand the m geometric series and **keep all multiindices with total K=sum_e k_e<=L=100N**. Let the resulting truncated real number be W_H(G). The number of discarded terms is controlled absolutely, not by formal cancellation: for each edge matrix

    ||E P F^k|| <= 2 h h^(-k/4).

The graph contraction is a sum over at most |X|^(3N)<=h^(6N) choices of half-edge states; each vertex tensor has absolute value <=1. Hence the absolute discarded contribution is at most

    h^(6N) (2h)^m sum_{K>L} binom(K+m-1,m-1) h^(-K/4).

The stars-and-bars count is bounded by 2^(K+m) (there are at most that many subsets). Since h>=256 gives 2<=h^(1/8), and the ratio h^-1/8<=1/2, the displayed bound is at most

    2 h^(6N) (4h)^m h^(-(L+1)/8)
    <= 2 h^(9N-(100N+1)/8) < 1/4.                  (6)

Here 4h<=h^2 and 2m=3N. This also proves absolute convergence and legitimizes the simultaneous expansion. It uses no estimate of the size of the original count gap other than integrality.

Each retained product is a finite rational combination of physical graphs, every original edge replaced by at least one cofacial cube and all new vertices disjoint. The total number of cubes is at most

    sum_e d(k_e+1) <= d(L+m).

Thus every branch is connected, simple, planar, bipartite and cubic, and its order is at most N+8d(L+m)= (1+812d)N, an absolute linear bound. No branch violates this bound even if individual polynomial coefficients are huge. Importantly, the cutoff is on the **sum** of the edge indices, not on each one separately. A product of per-edge high-accuracy approximations would instead cost quadratic order.

If equal-order H,K have Z_H(G)!=Z_K(G), their integer difference has absolute value >=1. By (6), |W_H(G)-W_K(G)|>1/2. All rational coefficients in the finite approximation are identical for H and K, hence at least one physical graph branch distinguishes them. This is the promised uniform linear separating transfer. It is not necessary to compute which branch, nor to claim an exact count identity from the approximation.

For 4<=h<h_0 use the previously proved universal cube invertibility and exact characteristic-polynomial interpolation, giving size <=N(1+24 h(h-1)) <=N(1+24 h_0^2). There are no nonisomorphic pairs at h=2,3 (or 1). Combining both regimes yields one absolute constant valid for all h.

## 7. Conclusion and scope

The [face-balanced planar bipartite cubic multigraph theorem](face-balanced-planar-bipartite-cubic-agent99.md) gives a distinguishing connected plane bipartite loopless cubic multigraph of order O(log P_min), uniformly over all h, using the existing compact subcubic detectors and the planar distinct-t2 trace. Apply Section 6 to that graph. The original unrestricted lower bound Omega(log P_min) applies a fortiori to the smaller simple planar bipartite cubic class, yielding the asserted optimal Theta bound. Bridgelessness and absence of cut vertices follow as before from the bipartite cubic degree balance. Planar 3-connectivity and simultaneous arbitrary girth are not claimed (indeed girth >=6 is impossible for finite simple planar cubic graphs by Euler's formula).

Reproduce the only new finite certificate by compiling `cube_lattices_agent99.cpp` and passing its full-state output to `cube_multiscale_agent99.py`. The checker verifies all 553 terms, the degree remainder bound with absolute coefficient sum, and the six filter-exponent inequalities. The rest is an analytic uniform operator-norm, Schur-complement, Cauchy-integral and tensor-contraction argument. It does not rely on sampled spectra or finite numerical group-order cutoffs. The original lattice computation is linked by the predecessor proof; independent review of both that computation and the new norm/contour argument is requested. No new original P3.5 count.

[Lean arithmetic core](../sims/CubeMultiscale99.lean): four ordinary kernel declarations PASS for all six filter-exponent inequalities, filter degree, tail exponent and total graph size; only propext and Quot.sound. The operator analysis is analytic, not fully Lean formalized.
