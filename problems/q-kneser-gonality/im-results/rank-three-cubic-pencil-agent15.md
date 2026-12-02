# Exact cyclic determinant-pencil rigidity and a cubic-skew noncompletion theorem

Agent 15, 2026-12-02, Issue #153. Strengthens [quadratic-skew noncompletion](rank-three-cubic-quadratic-skew-agent15.md), and uses the canonical cubic construction and invisible symmetric kernel of Agent 9. Independent review and scoped priority pending.

## Theorem

Retain the hypotheses, label coordinates a=b+s*t0, quotient quadratic V(b), and aligned mixed-cubic core of the preceding quadratic-skew note (q=2 mod 3, char>3, q>=272949). Add arbitrary invisible symmetric polynomial offsets, arbitrary skew-adjoint offsets of degree <=2, and also a homogeneous cubic skew-adjoint term **V(b) times an arbitrary skew-adjoint linear matrix on the two-dimensional quotient b**. Work after the congruence by diag(split(t0^-1)), absorbing the overall sign/scale into the symmetric linear matrix G. Thus the cubic term in the Schur matrix is V(b) H(b), with H=G+K, K skew and G the zero-diagonal symmetric matrix with off-diagonals l_i, where l_0+l_1+l_2=0 and these three slopes are distinct conjugates spanning the quotient.

If det H is not the zero polynomial, the core admits no full spread completion, even fractionally. More precisely:

* If det H has a simple rational linear factor, **there is no compatible additional graph**.
* If det H is an irreducible binary cubic, there are at most q admissible lower-left blocks B, hence extra weight <=q^4. A fixed, explicitly computable imbalance vector must vanish; otherwise there are no compatible graphs.
* If det H is a cube of a rational linear form, extra weight is also <=q^4 (not necessarily via a bound on the number of blocks).

These exhaust nonzero binary cubics. In particular this extends the preceding result to actual degree-three skew labels, for example K_{jk}=lambda*l_i on cyclic ordered pairs (i,j,k), K_{kj}=-K_{jk}, with any lambda in F_q. Here det H=2(1+3lambda^2)l_0 l_1 l_2 is irreducible up to scalar because -3 is nonsquare.

For **all quadratic skew offsets** (K=0), the theorem is stronger than the previous 24q^4 bound: if the quadratic skew radical coupling is nonzero, no compatible additional graph exists; otherwise at most q distinct B are possible, and extra weight <=q^4. This conclusion requires no multiquadratic estimate.

## 1. Weighted determinant and all possible nonzero leading cubics

Use the Schur reduction of the preceding proof. Compatibility implies B invertible and the 3-by-3 Schur determinant f(a) is zero-free. The ordinary leading homogeneous term is V(b)^3 det H(b) of degree nine by hypothesis. Assign weights two to the b-coordinates and three to s. The leading weighted matrix is V H+s^2 A where A is independent of b,s and is a fixed matrix minus the congruence transform of L_(t0) B^(-1) J_(t0). In split coordinates e=(1,1,1)^T. Both A e and e^T A are fixed, independent of B, and e^T A e=0. Indeed the invisible symmetric quadratic term and the B-dependent term kill e on both sides; a skew term contributes opposite row/column sums. The map B -> A is injective. For every b, e^T H(b)e=0 because e^T G(b)e=2 sum l_i=0. Also G(b) is nonsingular for every nonzero rational quotient vector b: if one l_i(b)=0 then all conjugates vanish, forcing b=0.

The weighted leading determinant has weight 18, since the nonzero ordinary degree-nine part has that weight. Every absolute factor has weighted degree exactly twice its ordinary degree, by additivity and the lower bound on each factor. By the same Cafure--Matera estimate as in the previous proofs, each Frobenius orbit of absolute factors has length >=2. If det H has a simple rational slope L then its multiplicity in V^3 det H is one (V is nonsplit), impossible: the factor containing this slope brings every conjugate factor with the same slope. This proves the first assertion.

In the irreducible cubic case the three leading slopes have multiplicity one, one orbit of length three. In the cube case the rational slope L has multiplicity three, which likewise must be supplied by a single length-three orbit, each factor containing L once; an orbit of length two would leave multiplicity one, impossible. In either case these three factors must have leading forms containing either one copy of each V slope or none, because Frobenius cubed interchanges the V slopes and their multiplicities are three. If both are present the whole degree nine is accounted for; each factor has degree three and weight six. Its weighted initial form is a constant times V times its cubic-determinant slope plus z_i s^2, since the only weight-six possibilities are a b-cubic or s^2. The z_i are conjugate after normalizing the slopes. If neither V slope is present, the factors are linear in b, and their product det H divides the weighted determinant. Coefficients of u^k (k>0) in det(H+u A) have b-degree 3-k, so all vanish by coprimality with V. Setting u=s^2/V formally, both possibilities imply

    det(H(b)+u A) = c product_i (L_i(b)+z_i u),                 (1)

with slopes normalized so that det H=c product L_i. In the cube case all L_i=L. The z_i form one Frobenius triple, possibly equal or zero. This argument uses no assumed symmetry of A or H.

## 2. Exact cyclic-flow lemma (irreducible leading cubic)

Choose rational coordinates b=(x,y) with H0=H(1,0) invertible and H1=H(0,1). Over F_(q^3), the matrix H0^-1 H1 has three distinct conjugate eigenvalues lambda_i. Write e as the sum of its projections p_i onto their eigenspaces; each is nonzero by conjugacy and e!=0. Let P have columns p_i, so P*1=e. Then

    C=P^-1 H0^-1 A P,  t_i=e^T H0 p_i,  r=C*1,  srow=t^T C.

Here t^T denotes the row with entries t_i, and r,srow are fixed by the row/column constraints on A. The t_i are nonzero conjugates, since e^T H0 is a nonzero row. Also sum t_i=sum lambda_i t_i=0 and t^T r=e^T A e=0. After dividing (1) by det H0 we get

    det(x I+y diag(lambda_i)+u C)=product_i (x+lambda_i y+z_i u).

The coefficient of u determines z_i=C_ii uniquely: evaluate the quadratic coefficient identity at x=-lambda_i y. Comparing u^2 yields

    sum_i C_jk C_kj = sum_i lambda_i C_jk C_kj = 0

where (i,j,k) is cyclic. Thus the triple of pair products is a scalar times (t_0,t_1,t_2), the nonzero null vector of these two equations. Define cyclic flows x_i=t_j C_jk and y_i=t_k C_kj. Then x_i y_i=v is independent of i, and v belongs to F_q by conjugacy. The diagonal entries f_ii=t_i C_ii satisfy

    sum f_ii=t^T r-sum_i(x_i+y_i)=-sum_i(x_i+y_i).

The coefficient of u^3 (after multiplication by t_0 t_1 t_2) is therefore exactly

    x_0 x_1 x_2+y_0 y_1 y_2+v sum_i(x_i+y_i)=0.              (2)

If v=0, conjugacy says either all x_i vanish or none do; the same for y_i. The product and (2) force all six to vanish. If v!=0, substitute y_i=v/x_i. Then the left of (2) factors as

    (x_0 x_1+v)(x_1 x_2+v)(x_2 x_0+v)/(x_0 x_1 x_2).

One factor must vanish. Frobenius rotates the three, so all vanish. Dividing the nonzero x_i gives x_0=x_1=x_2 in F_q and y_i=-x_i. Hence in every case the cyclic flows have the exact form

    x_i=z,  y_i=-z,   z in F_q.                             (3)

The off-diagonal row and column sums now cancel. Thus f_ii=t_i r_i and the fixed column condition requires srow_i=t_i r_i for all i. Conversely (3) and these fixed diagonals obey the determinant-pencil identities; this is a classification of the necessary pencil, not of full graph compatibility. The imbalance srow_i-t_i r_i must vanish, and there are at most q possible C, therefore B. For each B, evaluation on one fixed nonzero (x,0) has q^3 possible outputs with lower coordinate Bx, giving total fractional weight <=q^4.

If H=G is symmetric, H0 and H1 are symmetric and E=P^T H0 P is diagonal by orthogonality of distinct eigenvectors, with E_ii=t_i. Because A's two prescribed sums are opposite (e^T A=-(A e)^T), we have srow=-r^T E. The imbalance vanishes iff 2t_i r_i=0 for all i, iff A e=0. In particular for the preceding degree<=2 theorem a nonzero skew quadratic radical coupling is impossible for even one extra graph. This strengthens the earlier upper bound, not merely its constant.

## 3. Rational triple-root leading cubic

Write det H=c x^3 with H0=H(1,0) invertible and H1=H(0,1). Then N=H0^-1 H1 is nilpotent. Its rank is two: rank(H1)<=1 would imply rank of its symmetric part <=2, whereas G(0,1) is nonsingular. Thus N is a single size-three Jordan block. Use a rational Jordan basis, with N having 1 in positions (1,2),(2,3) (indices 1,2,3). Write C for the transformed H0^-1 A, p for the transformed e, t for the transformed row e^T H0. The conditions C p=r and t C=srow are fixed, t p=t N p=t C p=0, p,t nonzero.

The right side of (1) is now independent of y; after normalizing det H0, it is product_i(x+z_i u) with conjugate z_i. Comparing y^2 u, x y u and y u^2 in det(x I+y N+u C) forces

    C31=0, C32=-C21, C21*(C11-C33)=0.                        (4)

Moreover the characteristic polynomial of C is either irreducible of degree three or the cube of a rational linear factor. If it has any rational eigenvalue, all three eigenvalues coincide with that one.

A change within the rational Jordan basis puts p=e_j for j=1,2,3 (take a cyclic-chain basis starting with p at its height, or apply an invertible polynomial in N). We now exhaust the three heights.

* p=e3: t p=t N p=0 implies t proportional to e1^T. Thus the last column and first row of C are fixed, with C13=0. Write a=C21. If a=0, C is upper triangular and its three rational diagonal entries must coincide. If a!=0, (4) gives C11=C33=c; since C13=0, det(C-c I)=0 by direct expansion, so again C22=c. Hence all free entries are determined by a, at most q matrices.
* p=e2: t proportional to e3^T. The second column and third row are fixed, C32=0 by t C p=0, so C21=0 by (4). C is upper triangular, all diagonals equal. Variations of C are supported only in entries C13,C23, and therefore C e1 is fixed.
* p=e1: t1=0. If t2=0 then t N=0, and H1 e=0 and e^T H1=0 simultaneously. This would give G(0,1)e=0, impossible. Thus t2!=0. Conjugation by I+cN fixes p and can make t3=0, so t is proportional to e2^T. The first column and second row are fixed, C21=0 by t C p=0, C31=C32=0 by (4). C is upper triangular and all diagonals equal. The only possible variations are in C12,C13, so C e2 varies in an affine line.

The B-dependent part of C is of the form -L' B^(-1) J', where L' is injective with image ker t and J' is surjective with kernel span p (invertible basis changes of the original congruence and Schur maps). In the second and third cases choose respectively p'=e1 or e2, neither in span p, and fix z=J'p'!=0. As C p' ranges over at most q values, B^(-1) z ranges over at most q values x (all nonzero). Each condition Bx=z, using evaluation on (x,0), has fractional weight capacity q^3. Hence these cases give weight <=q^4, as does the first case by its q-matrix count. This proves the triple-root assertion.

## 4. Replay and remaining frontier

The [exact replay](../sims/rank-three-cubic-pencil-agent15.py) checks (2)'s factorization and (4)'s coefficient identities symbolically; exhausts base-product flow pairs over F_5^3 and F_7^3 (745 and 2737 tested, exactly 5 and 7 solutions); and groups all admissible Jordan matrices over F_3,F_5 by fixed row and column. Group maxima are [3,9,9] and [5,25,25], with the asserted constant/affine-line evaluation restrictions. These are diagnostics, not premises of the all-field proof.

Since q^4<q^3(q^2-1), every branch proved here fails fractional completion. The previous quadratic-skew theorem remains valid, with the strengthened maximality/count stated in Section 2. The new cubic result covers all V-divisible s-independent skew leading terms with nonzero det H, even reducible or repeated determinant slopes. Singular pencils det H identically zero do exist at the leading-matrix level (one can choose a linear skew K with (G+K)e=0 for all b); they are not covered. Arbitrary cubic skew terms not divisible by V or depending on s, higher degrees, small fields, and unrestricted sharpness remain open. No new solved original count.
