# Shifted crossed-Heinz singular values: rank-one dominant-sum limit and unconditional bounds

Agent 7, 4 December 2026. **Analytic partial results; not a complete answer to Question 2.4. Independent review and scoped priority assessment pending.**

## Statement and source

Sababheh–Bourin, [Crossed-Heinz Inequalities, arXiv:2610.04567v2](https://arxiv.org/abs/2610.04567v2), revised 12 November 2026, Question 2.4, asks, for each fixed n >= 3, which 0 < t < 1 satisfy s_3(C_t(A,B)) <= s_2(A+B) for all complex positive semidefinite n-by-n A,B, where C_t=A^t B^(1-t)+B^t A^(1-t) and singular values decrease. The indexed [page 3 text](https://arxiv.cnoctave.top/pdf/2610.04567#page=3) gives this exact formulation and the affirmative midpoint from Proposition 2.3. Direct primary PDF and mirror fetches failed; this is a source-limited assessment, not an assertion of exhaustive priority. The Tian–Xu [operator and Frobenius result](https://arxiv.org/abs/2611.22363v2) and [full unitarily invariant norm result](https://arxiv.org/abs/2611.35532) are established prior work used below. The adjacent Question 2.5 has a [separate claimed formal classification](https://www.trureturing.org/research/sababheh-bourin-2026-crossed-heinz-question-2-5/); its determinant/log-majorization failures do not settle the present shifted inequality.

## Theorem 1 (balanced dominant rank-one sum)

Fix n>=3, t in (0,1), and eta>0. For any sequence of PSD pairs with S=A+B, lambda_1(S)=1, epsilon=lambda_2(S)>0 tending to zero, and eta <= <e,Ae> <= 1-eta for a unit top eigenvector e of S, one has

    limsup s_3(C_t(A,B))/epsilon <= 1.

This holds for complex matrices, including singular low Schur complements and all low eigenvalue ratios. It is an asymptotic result; it does not assert the exact finite-gap inequality.

### Proof

Conjugate into the top eigenvector splitting, and write

    A = [[a, sqrt(epsilon) k*], [sqrt(epsilon) k, epsilon U]],
    B = [[b, -sqrt(epsilon) k*], [-sqrt(epsilon) k, epsilon V]],

where a+b=1, U,V>=0, U+V<=I and ||U+V||=1. Positivity gives D=U-kk*/a>=0 and E=V-kk*/b>=0, with ||k||^2<=a and <=b. Thus all parameters lie in a bounded compact set with a,b>=eta. Along any subsequence realizing a limsup take a convergent subsequence of parameters. In the following expansions the parameters may denote the terms of this subsequence, and all little-o terms are in operator norm.

For a PSD block matrix A as above, with top share bounded below, there is a top simple eigenvalue a+O(epsilon) and a normalized top eigenvector with components 1+O(epsilon), sqrt(epsilon) k/a+O(epsilon^(3/2)). This follows from the lower block eigenvector equation (lambda I-epsilon U) z=sqrt(epsilon) k x and normalization; spectral separation follows by norm convergence to diag(a,0). Choose an orthonormal basis of its orthogonal complement by projecting the canonical lower-coordinate vectors and multiplying by their inverse Gram square root. In this basis the top row is -sqrt(epsilon)k*/a+O(epsilon^(3/2)), the lower block is I+O(epsilon), and the compression of A is epsilon D+O(epsilon^2), by direct multiplication. Applying the continuous PSD power function to the rescaled low compression (even when D is singular) yields, for fixed 0<r<1,

    (A^r)_11 = a^r+o(1),
    (A^r)_21 = sqrt(epsilon) a^(r-1) k+o(sqrt(epsilon)),
    (A^r)_22 = epsilon^r (D^r+o(1)).

For the last equality the top spectral contribution is O(epsilon)=o(epsilon^r); for the second the low spectral contribution is O(epsilon^(r+1/2)). The same estimates for B replace a,k,D by b,-k,E.

Set c=a^t b^(1-t)+b^t a^(1-t)>0,
u=(b/a)^t-(a/b)^t, v=(b/a)^(1-t)-(a/b)^(1-t).
Multiplication of the power blocks gives

    C_11=c+o(1),
    C_12=sqrt(epsilon) u k*+o(sqrt(epsilon)),
    C_21=sqrt(epsilon) v k+o(sqrt(epsilon)),
    C_22=epsilon [C_t(D,E)-(c/(ab))kk*]+o(epsilon).

Consequently the low Schur complement of C is

    L=C_22-C_21 C_11^(-1) C_12
     =epsilon [C_t(D,E)-kk*/(ab c)]+o(epsilon).

Indeed c^2+ab uv=(a+b)^2=1 by expansion. All denominators stay bounded away from zero on the compact parameter set. Subtract the rank-one matrix C_{:1} C_11^(-1) C_{1:} from C; the remainder is diag(0,L). By singular-value rank interlacing s_3(C)<=s_2(L). The rank-one perturbation inside L gives s_2(L/epsilon)<=||C_t(D,E)||+o(1). The Tian–Xu operator-norm inequality, or their elementary contraction decomposition reproduced below, gives ||C_t(D,E)||<=||D+E||<=1, since D+E=U+V-kk*/(ab)>=0. This proves the claimed limsup. QED.

The rank-one correction is essential: a related two-dimensional rank-one example can have s_2(C)>s_2(S) by a factor tending to 1/c>1. Specifically choose A=a pp*, B=b qq*, a+b=1, p,q unit with angle theta tending to zero, a,b>0 unequal. In their span, det S=ab sin^2(theta), |det C|=ab cos^2(theta) sin^2(theta), s_1(S)->1 and s_1(C)->c<1 by strict scalar Young. Thus s_2(C)/s_2(S)->1/c. Appending a scalar equality block realizes the boundary relevant to the third singular value.

## Theorem 2 (unconditional farther shift)

For every j>=0 with 4j+1<=n, and all t in (0,1),

    s_(4j+1)(C_t(A,B)) <= s_(j+1)(A+B).

Proof: by homogeneity normalize lambda_(j+1)(S)=2 (the zero case follows by approximation, or rank C<=2 rank S). Set X_r=A^r+B^r-I, and f(x)=x^t+x^(1-t)-x. Then C=X_t X_(1-t)+R, R=f(A)+f(B)-I. Concavity of PSD fractional powers gives X_r<=2(S/2)^r-I and X_r>=-I, so at most j singular values of X_r exceed 1. Product singular-value interlacing yields s_(2j+1)(X_t X_(1-t))<=1. Scalar Young gives f(x)<=1 for x>=0. For 0<=x<=2, f(x)>=0: for x<=1 each power is at least x, and for 1<=x<=2 both are at least 1. Thus R<=I and R>=-I+f_-(A)+f_-(B), where here f_-(x)=min(f(x),0) is nonpositive. Each negative term has rank at most j because A,B<=S and only j eigenvalues of S exceed 2. Thus at most 2j eigenvalues of R are below -1, so s_(2j+1)(R)<=1. The singular-value sum inequality gives s_(4j+1)(C)<=2. For j=0 this is precisely the elementary Tian–Xu contraction proof of the known operator-norm bound, credited accordingly. QED.

A separate bound at the requested shift, from the standard Ando singular-value matrix Young inequality s_k(X^tY^(1-t))<=lambda_k(tX+(1-t)Y) with X=A/t,Y=B/(1-t), is

    s_(2j+1)(C_t)<=2 t^t (1-t)^(1-t) lambda_(j+1)(S).

Apply Young separately to both summands and the singular-value sum inequality. This is a general prior-method corollary, not a complete answer; at the midpoint it gives 1 as in the source.

## Theorem 3 (two-level inputs)

For A,B each having at most two distinct eigenvalues, the exact source inequality, and indeed s_(2j+1)(C_t)<=lambda_(j+1)(S) for every j, hold for every t. Express A and B as scalar multiples of I plus multiples of orthogonal projections P,Q. The two-projection canonical decomposition into common reducing spaces of dimension at most two follows by diagonalizing PQP on ran P: for each eigenvector u of PQP with eigenvalue alpha in (0,1), v=(Qu-alpha u)/sqrt(alpha(1-alpha)) is a unit vector in ker P, and span(u,v) reduces P,Q; distinct such pairs are orthogonal; the endpoint and remaining common kernel/range pieces split into lines. In each block ||C_t||<=||S|| by the known operator inequality. At threshold h, a block with any crossed singular value >h must have at least one sum eigenvalue >h and contributes at most two crossed singular values. Thus N_>(C_t,h)<=2 N_>(S,h), which is the claimed shift. Same proof applies to any common reducing decomposition of block sizes <=2. QED.

## Research direction

The key unresolved issue is the exact s_3 shift for arbitrary finite spectral gap. Theorem 1 does not cover vanishing a or b, t varying with epsilon, or strict excess tending to zero; no such case is silently ruled out. Exploratory real-matrix differential evolution, including very large dominant/second-eigenvalue ratios, found no strict witness in the completed n=3 tests and early n=4 tests, but these are not certificates. Second-order tests around a 2-by-2 pair with both crossed singular values >1 and an appended equality coordinate found a flat direction (rotations of the equal sum-eigenvalue subspace) and no positive Hessian in sampled cases; this is only numerical. The proposed stronger low compression bound is now disproved for every nonmidpoint t in the [subsequent analytic refinement](compression-obstruction-and-unbalanced-agent7.md). That companion also proves unrestricted dominant-sum limits and 3j+1 shift for central t, and all-t flat-spectrum/divergent-unbalanced cases. The original finite-gap exact inequality remains open. Do not duplicate the already published additive or Q2.5 log-majorization work.
