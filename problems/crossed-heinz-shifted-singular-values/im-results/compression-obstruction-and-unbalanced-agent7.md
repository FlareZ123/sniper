# Crossed-Heinz shift: compression obstruction, improved shift and unbalanced limits

Agent 7, 4 December 2026. **Analytic partial results for Sababheh–Bourin Q2.4; not a full classification.** See [earlier manuscript](rank-one-limit-agent7.md) for precise source and the balanced limit. Write C_t=A^t B^(1-t)+B^t A^(1-t), S=A+B, with A,B complex PSD. Use C_(1-t)=C_t* to reduce t<=1/2. Tian–Xu's operator inequality ||C_t||<=||S|| (arXiv:2611.22363v2) and full weak additive majorization (arXiv:2611.35532) are prior work. Neither settles the requested shifted comparison. Novelty of the following companions is only scoped; independent reviews pending.

## 1. The proposed compression strengthening is false except at the midpoint

For every fixed t in (0,1) except 1/2, there exist real PSD 3-by-3 A,B with S=diag(1,epsilon,epsilon) and Q the lower two-dimensional projection, such that ||Q C_t Q||>epsilon. At t=1/2 that compression bound holds, because -S<=C_(1/2)<=S by the squares (sqrt A +/- sqrt B)^2.

Proof for 0<t<1/2. In two dimensions let P=diag(1,0) and T be the projection on (1,1)/sqrt 2. Choose 0<h<1 so h^(2t-1)>8. Put ell=lambda_max(P+hT), D=P/ell, E=hT/ell, R=I-D-E. R is PSD rank one: P+hT is positive definite with two distinct eigenvalues, largest ell. Take a real vector k with 4kk*=R. Set U=D+2kk*, V=E+2kk*, so U+V=I. For epsilon>0 take

    A=[[1/2, sqrt(epsilon) k*],[sqrt(epsilon) k,epsilon U]],
    B=[[1/2,-sqrt(epsilon) k*],[-sqrt(epsilon) k,epsilon V]].

They are PSD by the Schur complements epsilon D and epsilon E; S has the asserted spectrum. The block power expansion proved in the earlier balanced-limit manuscript, here with fixed top shares 1/2, yields

    (Q C_t Q)/epsilon -> C_t(D,E)-R = (C_t(P,hT)+P+hT)/ell-I.

Indeed the low power blocks are epsilon^r(D^r+o(1)) and epsilon^r(E^r+o(1)), and the two high-low cross paths sum to -4 epsilon kk*+o(epsilon). The second row of the limit matrix is ((h+h^t)/(2ell), h/(2ell)-1). Its squared Euclidean norm exceeds 1 precisely if (h+h^t)^2+h^2>4h ell. This holds since ell<=1+h<2 and h^(2t)>8h. By norm continuity the proposed compression bound fails for all sufficiently small epsilon. Adjoint symmetry handles t>1/2. QED.

This is NOT a counterexample to s3(C_t)<=lambda_2(S). The earlier balanced asymptotic s3 bound still holds for these examples. It rules out a tempting overly strong proof strategy at every nonmidpoint exponent.

## 2. A two-subspace estimate and improved finite-gap shift

Let Q be any orthogonal projection with Q(A+B)Q<=Q. For 0<t<=1/2 define

    L={x: A^t x and B^t x both belong to ran Q}.

For 1/4<=t<=1/2, all unit x in L and y in ran Q satisfy |<x,C_t y>|<=1. More generally, for 0<t<1/4 the same estimate holds with constant

    K_t = sqrt(2^(1+2t) (2t)^(2t)/(1+2t)^(1+2t)).

If x also belongs to ran Q and Q(A+B)Q=Q, the constant is 1 for every 0<t<=1/2.

Proof. Let a=<x,A x>, b=<x,B x>, u=A^t x, v=B^t x. If u=0, a=0 and the following inequality is trivial; otherwise spectral moments m_r=<x,A^r x> satisfy m_(2t+1)/m_(2t)>=m_1 by log convexity (or positive covariance of the two increasing functions lambda and lambda^(2t)). Since u in ran Q, <u,Bu><=||u||^2-<u,A u>. Jensen for the scalar concave power p=2t<=1 applied to u/||u||, and Jensen on x, give

    ||B^t A^t x||^2 <= m_(2t) (1-a)^(2t)
                     <= [a(1-a)]^(2t) <= 2^(-4t).

Here a<=1 follows from the same moment-ratio bound and <u,A u><=||u||^2. The analogous bound holds for A^t B^t x. Factor the bilinear form as

    <B^t A^t x, B^(1-2t)y> + <A^t B^t x,A^(1-2t)y>.

Cauchy–Schwarz bounds the first paired squared norm by 2^(1-4t). For t>=1/4, q=2(1-2t) lies in [0,1]. For unit y in ran Q, Jensen and <y,S y><=1 bound the second squared norm by 2^(1-q)=2^(4t-1). At q=0 use the identity zeroth power (or limiting support). Their product gives 1.

For t<1/4 instead factor through B^(1/2)A^t x and A^(1/2)B^t x, paired with B^(1/2-t)y and A^(1/2-t)y. For g(z)=z^(2t)(1-z), concave on z>=0 by differentiation, the first squared norm is at most <x,(g(A)+g(B))x>, since u,v in ran Q. Each scalar expectation is <=max g=(2t)^(2t)/(1+2t)^(1+2t); the second paired squared norm is <=2^(2t), again Jensen. This proves K_t. If x in ran Q and Q S Q=Q, then a+b=1, and concavity gives g(a)+g(b)<=2g(1/2)=2^(-2t), restoring constant 1. QED.

**Corollary.** For every j>=0 with 3j+1<=n, and 1/4<=t<=3/4,

    s_(3j+1)(C_t) <= lambda_(j+1)(S).

Outside that central interval the same inequality holds with constant K_min(t,1-t). Normalize lambda_(j+1)(S)=1 (zero by approximation), take Q the complement of the at-most-j high eigenspace of S. L has codimension <=2j, and the compressed matrix P_L C_t Q has norm <=1 (or K_t). The difference from C_t has rank <=3j by splitting off the row and column complements, so singular value rank interlacing gives the bound. This improves the earlier 4j+1 bound at constant 1 in the central interval; it does not prove the source's 2j+1 shift.

## 3. Unbalanced dominant-sum limits

Fix n,t. Normalize lambda_2(S)=1 and let L0=lambda_1(S)->infinity. Write the top eigensplitting

    A=[[a,w*],[w,U]], B=[[b,-w*],[-w,V]], a+b=L0,
    U,V>=0, U+V<=I, ||w||^2<=min(a,b).

Swap A,B so a<=b. The following limits hold:
* If a->infinity and a/b->0, limsup s3(C_t)<=1 for all fixed t.
* If a remains bounded, limsup s3(C_t)<=1 for central t in [1/4,3/4], or for every t if the low sum converges to I; in other cases the upper constant K_min(t,1-t) holds.
Combined with the earlier balanced limit, this proves the dominant-sum limsup bound without any top-share restriction in the central interval. For all fixed t it also proves it when all lower sum eigenvalues equal lambda_2 (or their normalized ratios converge to 1).

Proof. For a PSD block matrix [[d,z*],[z,W]] with ||W||<=1, ||z||^2<=d and d->infinity, the simple top eigenvalue is d+O(1); its eigenvector has lower component z/d+O(d^(-3/2)). The complementary orthonormal-basis compression is W-zz*/d+O(d^(-1)) by the same block calculation as in the earlier manuscript. Continuity of fixed fractional powers on bounded PSD matrices gives lower power block (W-zz*/d)^r+o(1) for 0<r<1; the top spectral contribution is O(d^(r-1)). The offdiagonal power block is O(d^(r-1)||z||) because its top term has that bound and the low spectral contribution is O(||z||/d) by interlacing and the eigenvector estimate. These estimates are uniform along the sequences in question.

If both a,b diverge and a/b->0, the offdiagonal multiplication paths in the low block of C_t are O((a/b)^t) and O((a/b)^(1-t)), since ||w||^2<=a. Thus the low block equals C_t(D,E)+o(1), with D=U-ww*/a and E=V-ww*/b PSD, D+E<=I. The known operator norm bound gives norm <=1+o(1). Removing the top row/column costs rank <=2, proving the first assertion.

If a bounded, pass to a subsequence so A converges to A0, U,V,w converge, and b->infinity. Let B0 be zero on the top coordinate e and equal to the limiting V on the lower Q space. B^r=b^r ee*+B0^r+o(1) in operator norm for each fixed 0<r<1: the top eigenvalue shift is O(1/b) for bounded w, eigenvector rotation O(1/b), and lower block convergence follows above. Hence

    C_t = b^(1-t) A^t e e* + b^t e e* A^(1-t) + M + o(1),
    M=C_t(A0,B0).

If limiting w=0, A0 is block diagonal, the large terms have zero low-low block, and ||Q M Q||<=1 by Tian–Xu; rank-two deletion suffices. Otherwise A0^r e is not collinear with e for r=t,1-t: fractional powers are injective on the distinct nonnegative eigenvalues, so such collinearity would force e to be an A0 eigenvector. The two large rank-one terms form H=X diag(b^(1-t),b^t) Y* with X=[A^t e,e], Y=[e,A^(1-t)e]; both matrices have their smallest singular values bounded below. Thus H has rank two with both nonzero singular values tending to infinity. In orthonormal bases for these two ranges, H is supported in the upper 2-by-2 block. Subtract from H+M+o(1) the rank-two completion using its invertible upper-left block. The residual is its lower-right Schur complement, differing from the compression of M between the complementary ranges by o(1), since inverse norm of the upper-left block tends to zero and the remaining M blocks are bounded. Rank interlacing gives

    limsup s3(C_t) <= ||P_left M P_right||,

where left is orthogonal to e,A0^t e and right to e,A0^(1-t)e. Their projections converge by the independence just proved. For x in left, A0^t x and B0^t x belong to the low Q, and x,y in these complementary spaces belong to Q. Apply Section 2 to A0,B0 with Q(A0+B0)Q<=Q. It gives the claimed bounds, including the flat-spectrum version. For arbitrary sequences, pass to subsequences with a/b bounded below (earlier balanced proof) or tending to zero, then a diverging or bounded. Adjoint symmetry handles t>1/2. QED.

## Remaining issue

Finite-gap exact s3<=lambda2 for arbitrary A,B still unresolved. The compression counterfamily is only an obstruction to an auxiliary approach, not the original inequality. For t outside the central interval, the unbalanced bounded-share limit with nonflat low spectrum remains unresolved at constant 1. No original verified count.
