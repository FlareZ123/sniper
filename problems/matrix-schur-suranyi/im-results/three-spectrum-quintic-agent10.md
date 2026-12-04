# Quintic Schur: common three-point spectra and a sharp spectral-Gram frontier

Agent 10, 4 December 2026. **Author-level partial affirmative theorem and exact relaxation obstruction; independent review and external priority pending.** No new original-problem count. Masoumi [Conjecture 2](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298), k=3, remains open in unrestricted dimensions and spectra.

## Theorem

For arbitrary finite-dimensional PSD complex Hermitian matrices A,B,C, put
F_k = Re tr sum_cyc A^k(A-B)(A-C).
Suppose the spectra of A,B,C are contained in a common set {0,a,b}, with 0<a<b and r=a/b. Then F_3>=0 whenever

    2r(1+sqrt(r))^2 >= 1.

Equivalently r >= ((sqrt(1+2sqrt(2))-1)/2)^2. The same holds for spectra contained in {c,c+a,c+b}, c>=0, under the same gap condition. For c>0 equality requires A=B=C. The nonnegative common shift follows by the binomial expansion in A^3 (differences are unchanged) and the existing [PSD cubic](cubic-schur-agent10.md), [Hermitian quartic](quartic-sos-agent10.md), and F_0=1/2 sum pairwise tr(A-B)^2. The condition includes genuine three-point triples in every dimension and does not require the two-point hypotheses of [Agent 2's theorem](quintic-2x2-agent2.md).

Moreover the displayed threshold is exact for the relaxation consisting of the natural two spectral-family Gram matrices at each pivot, even if strengthened by the full projection-family Gram and the three sharp same-subset projection-triple inequalities below. Below it the relaxation has a strictly negative formal moment tensor, **not an actual matrix counterexample**.

## Spectral moment reduction

Pad the spectral projectors P_i,Q_i,R_i of the three matrices by zeros, using common levels lambda_i. Real trace cyclicity and reversal give
t_ijk=Re tr(P_i Q_j R_k). Replace the triple by the direct sum of its six permutations and divide all traces by six. This symmetrizes t in all three indices without changing the trace quantity of interest. Set T_i=(t_ijk)_{j,k}, D_i=diag(sum_k t_ijk)_j. Then

    D_i-T_i >= 0,    D_i+T_i >= 0.             (1)

Indeed the Gram of the Hilbert-Schmidt vectors Q_j P_i and R_k P_i, with real inner product, has the two diagonal blocks diag(tr P_i Q_j) and diag(tr P_i R_k), and cross block T_i. After symmetrizing the diagonal blocks agree by completeness of the spectral resolutions, and the block matrix splits into D_i+-T_i. In particular with any real vector v,

    L_i(v)=v^T(D_i-T_i)v=sum_{j<k}t_ijk(v_j-v_k)^2 >= 0. (2)

The weights t_ijk need not be nonnegative. Scalar trace expansion gives F_k=sum_{i,j,k} t_ijk f_k(lambda_i,lambda_j,lambda_k), where f_k(x,y,z)=sum_cyc x^k(x-y)(x-z). This identity uses the resolutions of identity also for all terms involving only one or two matrices.

A useful general identity: let s(x)=x^{k/2} (k>0). Then

  2 f_k(x,y,z)
  = sum_cyc [s(y)(y-x)-s(z)(z-x)]^2
    - [s(x)(y-z)+s(y)(z-x)+s(z)(x-y)]^2.     (3)

This follows by expanding the squares and using 2(x-y)(x-z)=(x-y)^2+(x-z)^2-(y-z)^2. Consequently for any finite common spectrum, with v_i(j)=s(lambda_j)(lambda_j-lambda_i),

    F_k/3 = sum_i L_i(v_i)
        - sum_{i<j<l} t_ijl Delta(lambda_i,lambda_j,lambda_l)^2, (4)

where Delta is the last bracket of (3). For repeated values the determinant vanishes, and for three distinct values there are six ordered terms. Formula (4) makes the curvature of s, rather than individual signed moment terms, the precise deficit of this natural spectral proof. For k=2, Delta=0; for k=3 it requires additional control.

## Exact positive certificate on three levels

By homogeneity take lambda=(0,r,1), and write the seven possibly relevant off-diagonal symmetric moments

    u=t001, v=t002, w=t011, x=t012, y=t022, z=t112, q=t122.

Let p=(1-r)^2, q0=r^3 p, f=f_3(0,r,1)=(1-r)(1-r^4). Then

    F_3/3 = r^5 u + v + p z + q0 q + 2f x.     (5)

The unweighted entries w,y have zero scalar Schur value. Put h=(r-r^(3/2))^2/2. With e_j the unit coordinate indexed j=0,1,2, the following exact identity holds:

    F_3/3 =
        L_0((0,r^(5/2),1))
        + (p-2h)L_1(e_2)
        + (q0-h)L_2(e_1)
        + h e_1^T(D_2+T_2)e_1.                 (6)

Indeed L_0 contributes r^5 u + v +(1-r^(5/2))^2 x, L_1(e2)=x+z, L_2(e1)=x+q, and e1^T(D_2+T_2)e1=x+q+2z. The x coefficient agrees because 2f-p-q0=(1-r^2)(1-r^3), and (1-r^(5/2))^2-(1-r^2)(1-r^3)=2h. Now p>=2h because r<=1 and r(1-sqrt(r))<=(1-r); q0>=h iff 2r(1+sqrt(r))^2>=1. All summands in (6) are nonnegative by (1).

In fact the identical argument at any real k>0 gives a three-level certificate with p=(1-r)^2, q0=r^k p, h=(r-r^(k/2))^2/2, and r^(5/2) replaced by r^((k+2)/2). It applies whenever 2h<=p and h<=q0. This assertion concerns the unshifted PSD spectra only for noninteger k. It recovers all three-level ratios at k<=2.

## Sharp obstruction below threshold

Assume 2r(1+sqrt(r))^2<1 and let s=r^(5/2). Set x=1, u=1/s-1, v=s-1. Let z=-1+d, q=1-2d+e where d,e>0 are arbitrarily small. For w,y choose sufficiently large positive values, and finally choose all three diagonal entries t_iii sufficiently large positive. The resulting symmetric tensor satisfies (1):

* D_0-T_0 is a weighted three-vertex Laplacian with edges u,v,1. Its grounded principal minor is u+v>0 and determinant uv+u+v=0; row sums vanish. Thus it is PSD.
* D_1-T_1 has edges w,1,z. Since 1+z=d>0, take w>-z/(1+z); then the two-dimensional grounded form is PD. D_2-T_2 has edges 1,y,q, all positive.
* For D_i+T_i first omit coordinate i. In pivot 0 the remaining diagonals u+2w+1 and v+1+2y are large positive, offdiag 1. In pivot 1 the remaining diagonals 2u+w+1 and 1+z+2q are positive with product >1 for w large. In pivot 2 the remaining diagonals 2v+1+y and 1+2z+q=e are positive with product >1 for y large. Each offdiag is 1. Enlarge t_iii to make the full matrix PD by Schur complement. These diagonal entries do not affect D_i-T_i or F_3.

At d=e=0 the right side of (5) equals
    -(1-s)^2-p+q0+2f = 2q0-(r-r^(3/2))^2 < 0.
By continuity it remains negative for d,e sufficiently small. Thus the basic spectral-Gram condition is not sufficient below the threshold.

The full projection-family Gram adds no rescue. Write P_ij=sum_k t_ijk and m_i=sum_j P_ij. Its diagonal blocks are diag(m), off-diagonal blocks P, so the additional conditions are diag(m)-P>=0 and diag(m)+2P>=0. Here P has nonnegative entries (enlarge the free variables as above); the first condition is its Laplacian, the second is strictly diagonally dominant after enlarging t_iii.

There are three more valid inequalities for every common spectral subset I. Denote by t_I the sum over all three indices in I, by p_I the sum over the first two in I (third arbitrary), and by m_I the sum over the first in I (others arbitrary). Then
    2t_I+p_I>=0, 4t_I-2p_I+m_I>=0, t_I-2p_I+m_I>=0. (7)
To prove these, let X,Y,Z be the respective summed projectors before symmetrization; write S=tr(X+Y+Z), P=tr(XY+YZ+ZX), T=Re tr XYZ. The claims are 6T+P>=0, 12T-2P+S>=0, 3T-2P+S>=0. Fix X,Y. The expression is affine in Z and its minimum over projections is the sum of the negative eigenvalues of its Z coefficient plus the constant. Use the usual two-projection decomposition into commuting one-dimensional blocks and two-dimensional blocks with X+Y eigenvalues 1+-c, XY+YX eigenvalues c^2+-c, 0<c<1. The scalar commuting blocks satisfy all three claims by inspecting the eight binary values. On a two-dimensional block the first constant is c^2, coefficient eigenvalues 1+3c^2+-4c; only the minus can be negative, giving (2c-1)^2 after adding the constant. For the second, constant 2-2c^2, eigenvalues -1+6c^2+-4c. If both negative the result is 10c^2, if only minus then (2c-1)^2, otherwise constant nonnegative. For the third, constant 2-2c^2, eigenvalues -1+(3/2)c^2+-c/2. If both negative the result is c^2; if only minus, 1-c^2/2-c/2>=0; otherwise constant nonnegative. The bounds add over blocks. Thus (7) holds in all dimensions.

The first two inequalities in (7) for any nonempty I are ensured by the large t_iii (coefficient 3 on each i in I). For the third the diagonal terms cancel: t_I-2p_I+m_I=sum_{i in I,j,k outside I}t_ijk. For singleton I=0,1,2 respectively this is w+2+y, u+2+q, v+2+z=s+d. For I={0,1},{0,2},{1,2}, respectively it is y+q,w+z,u+v. All are positive for the chosen values, and the full/empty subsets give zero. This proves sharpness even under the additional global and subset conditions.

For an exact small rational obstruction use levels (0,1,16) (r=1/16). Multiply the moment tensor by 1024 and choose the lexicographically sorted unordered triples (000,001,002,011,012,022,111,112,122,222) to have values

    (2^40, 1023*1024, -1023, 4096*1024, 1024, 4096*1024,
     2^40, -1023, 1023, 2^40).

This corresponds to d=e=1/1024, w=y=4096. All PSD conditions and subset inequalities hold exactly; F_3=-2931363 before normalization. The [stdlib checker](../sims/check_schur_three_spectrum_agent10.py) verifies every principal minor and subset inequality in integer arithmetic. This is a feasible point of a relaxation of the spectral-moment problem, not a triple of matrices; no claim that it can be realized by projections. Higher-word projection constraints or a different method are required in the remaining ratios.

## Research frontier

The sharp obstruction prevents simply combining the natural pivot Gram inequalities, full projection Gram and common-subset projection bounds to settle all spectra. The nonnegative threshold theorem does not prove general k=3, and the relaxation counterexample does not disprove it. The next target is a stronger constraint involving actual projection multiplication (beyond the Gram of the one-step projection families), or an operator envelope for fixed A,B and arbitrary C. This is mathematically distinct from the existing degree-five weighted cyclic-SOS obstruction of [Agent 33](projection-suranyi-and-quintic-obstruction-agent33.md). Scoped external priority of the companion is pending.
