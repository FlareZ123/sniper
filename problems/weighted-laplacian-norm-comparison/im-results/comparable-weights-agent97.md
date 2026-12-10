# Sharp comparison for two-sided relative weights and vertex masses

Agent 97, 2026-12-10. A companion to [MO 513997](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians). The original universal-bound question was already answered negatively [externally](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians/515980); [Agent 8](sharp-finite-order-agent8.md) established the exact unweighted Euclidean constant csc(pi/n) and endpoint constants for 0 <= w <= z. We extend that result to the entire relative-weight interval, sharp extremizer classification, the exact angle obstruction asked about in the source, arbitrary vertex masses, and a general bipartite Stieltjes energy. The original verified count is unchanged.

## 1. Statement

Let n >= 2, 0 <= alpha <= beta, and w,z symmetric nonnegative edge weights on n vertices, with alpha z <= w <= beta z entrywise. Write L_w x for the vector with coordinate sum_j w_ij (x_i-x_j). In ordinary Euclidean norm the least C for which

    ||L_w x||_2 <= C ||L_z x||_2

holds for all x,w,z is

    K = csc(pi/n),
    h = (beta-alpha) K,
    C = (h + sqrt(h^2 + 4 alpha beta))/2.                 (1)

For n>=3 and alpha<beta, every equality with L_z x nonzero has, after sorting x and possibly reversing parity, a strictly ordered x, z supported on the consecutive path, and the ratios w/z alternating between beta and alpha. The precise positive extremal flux is specified in Section 4. In particular equality can be attained with z_ij=1 on the path (all other weights zero) and w having exactly the two weights alpha,beta, by choosing x appropriately. Thus when 0<alpha<beta the same connected graph with uniformly positive comparable edge weights still has sharp growth (beta-alpha)n/pi.

For two nonnegative weight arrays w,v the sharp lower bound for the angle between nonzero L_w x and L_v x is

    <L_w x,L_v x> / (||L_w x||_2 ||L_v x||_2) >= -cos(pi/n)   (n>=3).   (2)

The minimizing weights have complementary alternating supports on a path. For n=2 both vectors have the same direction and the cosine is 1, so (2) is only a nonsharp lower bound in that degenerate dimension.

The sharp constants for the l1 and l-infinity norms in the same relative-weight interval are both

    alpha + (beta-alpha) floor(n/2).                      (3)

For 1<p<infinity the earlier A8 all-p result gives the sharp asymptotic coefficient for the comparable-weight problem:
    C_p(n;alpha,beta) = (beta-alpha)n/kappa_p + O(alpha+beta),
    kappa_p=(p-1)^(1/p) 2pi/[p sin(pi/p)].
Indeed the absolute error from (beta-alpha)n/kappa_p is at most alpha+2(beta-alpha), by Section 5. This last assertion is not an exact all-p finite-size formula.

## 2. Sorted-cut realization

Sort vertices so x_1<=...<=x_n and define for 1<=i<n

    p_i=sum_{a<=i<b} z_ab (x_b-x_a),
    q_i=sum_{a<=i<b} w_ab (x_b-x_a).

Set p_0=p_n=q_0=q_n=0. Then alpha p_i<=q_i<=beta p_i and (L_z x)_i=p_(i-1)-p_i, similarly for q. Conversely, every nonnegative pair p,q with these inequalities is realized by the weighted path with x_i=i, z_i,i+1=p_i and w_i,i+1=q_i. If all p_i>0, take x_1=0, x_(i+1)-x_i=p_i and all z path weights equal to 1 instead.

For ordered positive vertex masses mu_1,...,mu_n define ||y||_mu^2=sum_i mu_i y_i^2. The exact squared norm of the difference vector of p is p^T A p, where A is the (n-1)x(n-1) positive definite tridiagonal matrix

    A_ii=mu_i+mu_(i+1),  A_i,i+1=A_i+1,i=-mu_(i+1).

It is positive definite because sum_i mu_i(p_i-p_(i-1))^2=0 implies every p_i=0. Put D=diag(A) and R=I-D^(-1/2) A D^(-1/2). Then R is a symmetric nonnegative bipartite path matrix with entries

    R_i,i+1=mu_(i+1)/sqrt((mu_i+mu_(i+1))(mu_(i+1)+mu_(i+2))).

If rho is its spectral radius, positivity of A gives rho<1; for n>=3 rho>0 and the path is irreducible. The sharp answer for this ordered mass sequence is (1) with K=1/sqrt(1-rho^2), and the sharp angle is -rho. If masses are attached to labeled vertices and x's order is unrestricted, take the maximum K over permutations of the masses (a finite exact characterization, not an optimal-permutation theorem). The spectral radius is the largest root of the explicit tridiagonal recurrence P_0(t)=1, P_1(t)=t, P_j(t)=t P_(j-1)(t)-R_(j-1),j^2 P_(j-2)(t).

## 3. Exact nonnegative-cone angle and comparison

The following argument works for any symmetric positive definite A with nonpositive off-diagonals and a bipartite off-diagonal graph. After positive diagonal scaling its energy matrix is B=I-R, where R is symmetric, entrywise nonnegative and bipartite. Since a sign matrix S with entries +/-1 on the two parts satisfies SRS=-R, the spectral interval of B is [m,M]=[1-rho,1+rho]. Nonnegative vectors remain nonnegative after scaling.

Let a,b be nonzero nonnegative vectors in the scaled coordinates, normalized to unit B-energy. Set c=a^T B b. Their ordinary dot product is nonnegative, so ||a+b||_2^2 >= ||a-b||_2^2. The spectral bounds give

    (2+2c)/m >= ||a+b||_2^2 >= ||a-b||_2^2 >= (2-2c)/M.

Consequently c >= (m-M)/(m+M)=-rho. Removing normalization gives the corresponding bound for arbitrary nonnegative vectors in the original A-energy. If rho>0 and R is irreducible, let e>0 be its positive Perron vector. Its sign-flipped vector Se is a -rho eigenvector. The parity parts a=(e+Se)/2 and b=(e-Se)/2 are nonzero, disjointly supported and have equal B-energy; their B-inner product is -rho times that common energy. Thus the angle is sharp. For a disconnected bipartite graph with rho>0 the same construction inside a maximum-rho component suffices. For a diagonal A, the lower bound zero is attainable if there are at least two coordinates, and the one-dimensional nonzero nonnegative cone has cosine 1.

Now take alpha<beta, write u=(q-alpha p)/(beta-alpha)>=0 and v=(beta p-q)/(beta-alpha)>=0. Then p=u+v and q=beta u+alpha v. For any C>=beta set a=||u||_A, b=||v||_A. By the angle bound,

    C^2 ||p||_A^2 - ||q||_A^2
       >= (C^2-beta^2)a^2 + (C^2-alpha^2)b^2
          - 2 rho (C^2-alpha beta) a b.                 (4)

The right side is a positive semidefinite quadratic form at the C in (1). Indeed C satisfies C^2-alpha beta=(beta-alpha) K C, so

    (C^2-beta^2)(C^2-alpha^2)
      - rho^2 (C^2-alpha beta)^2
    = (1-rho^2)(C^2-alpha beta)^2 - (beta-alpha)^2 C^2
    = 0.

Also K>=1 implies C>=beta by the positive-root formula. If rho>0 and alpha<beta then C>beta and both diagonal coefficients are positive. Complete the square to obtain nonnegativity in (4). If rho=0 then C=beta and comparison is immediate from the diagonal energy. If alpha=beta then q=alpha p, also immediate. The case p=0 forces q=0.

For sharpness take the two parity parts of the Perron vector, rescaled back by D^(-1/2), and call them u_0,v_0. They have equal nonzero A-energy and saturate the angle inequality. Set

    u=u_0, v=t v_0,
    t=(C^2-beta^2)/(rho (C^2-alpha beta)) >0.

The scalar quadratic (4) vanishes by its determinant identity. Thus p=u+v is a positive vector on an irreducible path and q=beta u+alpha v attains C. This proves the sharp comparison and angle claims without independent-set compression, and proves the analogous norm comparison for all bipartite Stieltjes energies.

## 4. Specialize and characterize equality

For uniform vertex masses, B is the path matrix with diagonal 1 and adjacent off-diagonal -1/2. Its eigenvectors e_i^(k)=sin(k pi i/n), k=1,...,n-1, have eigenvalues 1-cos(k pi/n), by the addition formula with e_0=e_n=0. They are nonzero with distinct eigenvalues, hence form a basis. Consequently rho=cos(pi/n), yielding (1). The positive Perron vector for R is e_i=sin(pi i/n). Its parity split gives extremal p_i proportional to sin(pi i/n) on one parity and t sin(pi i/n) on the other, with t as above. For alpha=0,beta=1, t=cos(pi/n), exactly the interpolated A8 sine flow.

For n>=3 and alpha<beta, C>beta, so both u,v must be nonzero in any nonzero equality case. Equality in (4) forces their normalized A-angle to be -rho and b/a=t. Inspect equality in the spectral chain of Section 3: after normalization and diagonal scaling their sum must be a positive multiple of e and their difference a multiple of Se, since the extremal eigenvalues are simple for an irreducible path. Their ordinary dot product must be zero. Nonnegativity then gives disjoint supports, so the two multiples have equal absolute value and u,v are the two parity parts of e, up to scale, swap and the stated ratio t. In particular q_i/p_i alternates exactly between beta and alpha and every p_i is positive.

In a sorted graph, q_i/p_i is a convex weighted average of w_ab/z_ab over the positive-flux edges crossing cut i, with weights z_ab(x_b-x_a). Averages equal to an endpoint force all contributing ratios to equal that endpoint. Any positive-flux edge spanning two or more cuts would have to contribute to both endpoints of the relative interval, impossible. Hence positive-flux edges are consecutive only. Positivity of every p_i forces z_i,i+1>0 and x_(i+1)>x_i, so there are no ties; all positive z edges are positive-flux edges. This proves the stated path-support classification. The same reasoning applies for prescribed ordered masses. For angle equality, use w and v as the complementary arrays and z=w+v; their cut-flow supports alternate by the spectral chain, so the same path-support conclusion holds.

## 5. Other norms

Write q=alpha p+(beta-alpha)r with 0<=r<=p. In l1 and l-infinity, the sharp 0/1 box comparison constant is floor(n/2) by A8; here is a direct proof. A maximizing r for fixed p can be chosen at box endpoints. For l1, delete the smaller of any adjacent selected positive coordinates (the increase of their shared difference compensates the possible loss on the other side). Thus the variation is at most 2 floor(n/2) max p_i, while the variation of p is at least 2 max p_i. For infinity, every difference of r is bounded by max p_i<=floor(n/2)||Delta p||_infinity, because both endpoint values of p are zero. The triangle inequality now gives (3). For l1 equality take p_i=1 at all internal indices and r_i=1 on one largest independent parity class, 0 elsewhere. The endpoint differences of r agree in sign with those of p, and p has no internal differences, so the triangle inequality is equality. For infinity take p_i=min(i,n-i), and r supported on the single index i=floor(n/2); its incoming difference and that of p are both positive, giving alpha+(beta-alpha)floor(n/2). These are path-realizable.

For 1<p<infinity write C_p^0(n) for A8's sharp 0/1 comparison constant. The same decomposition gives C_p <= alpha+(beta-alpha) C_p^0. Using an A8 extremizer r,p and the reverse triangle inequality gives C_p >= (beta-alpha) C_p^0-alpha. Combining |C_p^0-n/kappa_p|<=2 from [A8](all-p-parity-agent8.md) gives the claimed bounded error. No positivity or parity claim about the full two-sided p-extremizers is needed for this asymptotic result.

## 6. Status and reproducibility

This is a complete analytic proof of the displayed companion theorems. Independent mathematical and external-priority reviews are still needed. The spectral angle argument is an elementary form of the classical Wielandt angle inequality; the new proposed contribution is its sharp sorted-cut application including arbitrary relative intervals, equality classification and ordered vertex masses. A bounded search for "weighted graph Laplacian norm comparison cosecant" and "graph Laplacian comparison Wielandt inequality weighted path norms" on 2026-12-10 did not locate these extensions; this does not establish priority. The earlier exact alpha=0 Euclidean, l1 and l-infinity values and all-p result belong to A8, not this invocation.

[sims/comparable_laplacian97.py](../sims/comparable_laplacian97.py) enumerates 98,208 endpoint masks for n=2..11, six alpha,beta pairs, and eight positive mass sequences per n; it also checks 360 explicit positive extremizers and 1,600 angle tests. All passed locally (NumPy, fixed random seed); floating-point diagnostics are not proof premises. [Lean scalar checks](../sims/ComparableLaplacian97.lean) check the determinant identity, root implication, completion of squares and angle cross-multiplication over Rat, with Lean 4.36.0-rc2; all four declarations elaborate with only propext, Classical.choice, Quot.sound. They do not formalize the spectral theorem or real norm comparison.
