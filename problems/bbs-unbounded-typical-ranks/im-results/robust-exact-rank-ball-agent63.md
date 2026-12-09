# Explicit dimension-free ball of exact maximum real completion rank

Agent63, 2026-12-06. Author-level companion to the internally verified BBS unbounded-typical-ranks existence theorem ([proof](../proof.md), frozen blob 265efefb822fb4c044e46c90537a2e684e6c643a). The original typical-rank theorem already establishes an unspecified open neighborhood; the new result gives a uniform explicit spectral radius, exact rank at EVERY datum in that neighborhood, and deterministic rational completions. No additional original-problem count. Independent review and scoped priority pending.

## Theorem

Let J>=1, n=4J, b=floor(3J/2). The missing entries are three J-square diagonal blocks and the last J individual diagonal entries, independently unspecified. Let A0 be the zero-padded specified datum, with four groups of J coordinates:

    [ 0   -I   0    I ]
    [ 0    0   I   -I ]
    [ I    I   0    0 ]
    [ I   -I  -I    0 ]

Here I is the J-square identity. For every real specified datum padded by zeros to A=A0+E, if the spectral operator norm ||E||_2 <= 1/32, its minimum real completion rank is exactly 4J-b. The upper bound is attained by a deterministic construction with all singleton entries fixed to 2, using three orthogonal projections and linear equations. Rational input yields rational completion. The radius is independent of J. In particular every independently varied specified entry may change by at most 1/(128J), since the Frobenius norm is then at most 1/32.

## 1. Uniform reference kernel separation

Use coordinates y=(a,b',c,d) in R^(4J), representing complex vectors z=a+i b', w=c+i d. The invertible map T from these to the original coordinates is

    x1=a, x2=c, x3=b'+d, x4=b'+c.

The per-coordinate matrix has six unit entries, hence ||T||_2<=sqrt(6)<3 (direct sum, not a dimension-dependent Frobenius estimate). Write E_i for the i-th J-row coordinate projection of T, F_i for the corresponding rows of AT. For i=1,2,3 define the real two-component vector maps

    G1=(E1,F1), G2=(E2,F2+E2), G3=(F3,E3),
    G4=(F4+E4,E4).

At A0 these are z,w,z+w,z+iw, respectively, in their real/imaginary coordinates, as direct substitution shows. Each perturbation only affects one output component; its value is a selected row of ET.

Suppose a real completion has a kernel plane W in y coordinates. On W, F_i is a linear function of E_i via the corresponding missing block, so rank(G_i|W)<=J for i=1,2,3. At each singleton coordinate j, rank of the two-output G4_j on W is at most 1, so a unit real normal lambda_j to its image can be chosen (any if zero). Let L_lambda consist of the J scalar rows lambda_j G4_j. Then W lies in K'=ker L_lambda. For each i=1,2,3 define

    D_i' = [L_lambda ; G_i],   N_i'=ker D_i'.

The maps D_i' have 3J rows. Their A0 analogues D_i,N_i depend on lambda. Their perturbation operator norm is at most ||ET||_2<=3 epsilon, epsilon=||E||_2: the selected observed rows from group i and singleton group 4 are disjoint, and the multipliers of the latter have magnitude at most 1. This bound holds uniformly over all choices of normals.

At A0, coordinatewise unit complex rotations of BOTH z_j,w_j reduce each singleton normal constraint to Im(z_j+iw_j)=0 without changing singular values, since the common complex maps commute with these rotations and their output rotations are orthogonal. Thus the reference local row l=(0,1,1,0) is stacked with rows of z,w,z+w. In the first two cases the squared nonzero singular values are 1,(3+sqrt(5))/2,(3-sqrt(5))/2, and in the third they are 2,2+sqrt(2),2-sqrt(2). All singular values exceed 3/5. This remains true for the direct sum of J local stacks. Therefore D_i' has full row rank, and its smallest nonzero singular value is at least 3/5-3 epsilon.

The three reference local kernels have unit spanning vectors

    n1=(0,0,0,1), n2=(1,0,0,0), n3=(1,1,-1,-1)/2.

Their Gram eigenvalues are 1,1+1/sqrt(2),1-1/sqrt(2). In particular the concatenated unit frames for N1,N2,N3 have smallest singular value >1/2, uniformly over J and lambda by the same rotations. Thus for arbitrary u_i in N_i,

    ||sum_i u_i|| >= (1/2) sqrt(sum_i ||u_i||^2).

## 2. Lower bound for every completion

For any v_i in N_i', let u_i be its orthogonal projection onto N_i. Since D_i' v_i=0 and the smallest nonzero singular value of D_i is greater than 1/2,

    ||v_i-u_i|| <= 2 ||D_i v_i|| <= 6 epsilon ||v_i||.

Writing V=sqrt(sum_i ||v_i||^2), the triangle inequality and Cauchy-Schwarz give

    ||sum_i v_i|| >= [(1/2)(1-6 epsilon)-6 sqrt(3) epsilon] V.

The bracket is positive for epsilon<=1/32 (at the endpoint it is 13/32-3 sqrt(3)/16>0). Hence N1',N2',N3' form a direct sum for every possible singleton normal choice. Each has dimension J and lies in K', which has dimension 3J because D_i' has full row rank. This also shows K' is their direct sum.

Let q=dim W. Since W lies in K' and rank(G_i|W)<=J, we have dim(W intersect N_i')>=q-J. The three intersections sum directly inside W. Consequently 3(q-J)<=q, or q<=floor(3J/2). This proves the claimed lower bound, including any completion with arbitrarily large missing entries. No compactness or restriction to a special block-diagonal kernel is required.

## 3. Deterministic upper bound throughout the same closed ball

Fix every singleton missing entry to 2. This means taking the scalar constraints F4+2E4=0, equivalently (Re G4+Im G4)/sqrt(2)=0. Reference singleton line is e^(-i pi/4) R. The rotated unit reference frames for N1,N2,N3 in the y coordinates are now

    n1=(0,0,1,1)/sqrt(2),
    n2=(1,-1,0,0)/sqrt(2),
    n3=(1,0,-1,0)/sqrt(2),

one copy per coordinate. Denote the associated isometric injections by U_i:R^J->N_i. On N_j with j!=i, E_i U_j is plus or minus I/sqrt(2), as checked from E1=a, E2=c, E3=b'+d. On N_i, E_i is zero; also E_i is exactly zero on N_i' because E_i is a component of G_i. We have ||E_i||<=sqrt(2) for the first three groups.

Let k=floor(J/2). In R^J, let A_c be the span of the first k coordinate vectors, B_c the span of the next k, C_c the remaining 0- or 1-dimensional coordinate space. Choose the coefficient subspaces

    S1=A_c+C_c, S2=B_c,
    S3=span(e_h+e_(k+h): 1<=h<=k).

Their dimensions sum to b, every pair sums to at most J, and their mutual principal cosines are at most 1/sqrt(2) (S1 and S2 are orthogonal; S3 is a 45-degree graph). Use orthonormal frames Q_i for S_i, allowing a zero-column matrix. Each concatenation [E_i U_j Q_j, E_i U_h Q_h] for the two distinct indices j,h!=i has smallest singular value at least sqrt((1-1/sqrt(2))/2)>3/8 whenever it has columns. This follows by bounding the absolute cross inner product by 1/sqrt(2) times the two norms, and using the 1/sqrt(2) factors of E_i U_j.

Now let P_i' be the orthogonal projection onto N_i', given explicitly by I-(D_i')^T(D_i'(D_i')^T)^(-1)D_i'. The standard distance-to-kernel inequality gives

    ||P_i' U_i-U_i||_2 <= 3 epsilon/(3/5-3 epsilon) <= 5/27.

Indeed D_i U_i=0, and the smallest singular value of D_i' is at least the displayed denominator. Define V_i=P_i' U_i Q_i. These frames retain full column rank because 5/27<1. Set W=im(V1)+im(V2)+im(V3), a direct sum by Section 2, of dimension b. The perturbed pair of E_i-images of the other two frames differs from the reference concatenation in operator norm by at most sqrt(2)*sqrt(2)*(5/27)=10/27<3/8. Hence that pair still has independent columns. As E_i V_i=0 exactly, ker(E_i|W)=im(V_i). Also F_i V_i=0 exactly because F_i is a linear combination of components of G_i. Therefore ker(E_i|W) is contained in ker(F_i|W); the assignment E_i v -> -F_i v is a well-defined linear map on E_i(W). Extend it linearly to R^J (e.g. solve rowwise linear equations) and use it as the missing J-square block Delta_i. Then (F_i+Delta_i E_i)|W=0. The singleton rows already annihilate W by construction. Thus the resulting completion has right kernel T(W), dimension b, and rank exactly 4J-b by Section 2.

There are no genericity exceptions. All operations can be carried out rationally for rational A: use the unnormalized frames (replace 1/sqrt(2) by 1) and unnormalized singleton constraints F4+2E4, and use the explicit graph bases e_h+e_(k+h). Scaling these columns and rows does not change subspaces or projections; all equations are rational linear algebra. This gives a deterministic polynomial-time algebraic operation count and a rational output, without a random subspace selection or root-finding.

## 4. Diagnostics and significance

The accompanying [exact rational diagnostic](../sims/robust_bbs_agent63.py) checks strict reference Gram inequalities and the lower-obstruction comparison by rational arithmetic. It constructs completions by the displayed projection and row-factorization algorithm at J=1,2,3, for the reference datum and two deterministically seeded dense rational perturbations at each order; verifies the Frobenius radius bound, rank, kernel, and every observed entry. Actual run: PASS 9 rational completions. This is diagnostic only; the all-order spectral argument above proves the theorem.

The new theorem replaces the existential compactness neighborhood and generic-only upper construction in the verified original with an explicit uniform quantitative certificate, including rational completion and all exceptional data inside the ball. It does not answer the scalar crown specialization or assert any new independently verified original. Natural next question: can a related direct-sum construction enforce the gap for a pattern with only singleton missing blocks?
