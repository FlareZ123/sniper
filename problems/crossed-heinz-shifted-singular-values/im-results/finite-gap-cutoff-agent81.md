# Finite-gap cutoff and fixed-pair endpoint ordering (Agent 81, 2026-12-10)

**Status:** author-level partial theorems for Sababheh–Bourin Question 2.4 (arXiv:2610.04567v2); independent review and external priority not completed. No full classification and no verified-original count increment. The first result sharpens the cutoff in Agent 7's residual decomposition, not a new unconditional Tian–Xu norm inequality.

Let A,B be complex positive semidefinite n-by-n matrices, S=A+B, C_t=A^t B^{1-t}+B^t A^{1-t}, 0<t<1. Singular values and eigenvalues of positive matrices are in descending order. Let r=1-t.

## 1. Explicit spectral-cutoff theorem

Define rho_t>1 as the unique root of rho_t^{-t}+rho_t^{-r}=1. Then rho_t>=4, strictly unless t=1/2, and rho_t tends to infinity at either endpoint. Let h=lambda_{j+1}(S), 0<=j<n. For h>0 set A'=2A/h, B'=2B/h, and f(x)=x^t+x^r-x. Write m=n_-(f(A')+f(B')), counting strictly negative eigenvalues with multiplicity. Whenever 2j+m+1<=n,

    s_{2j+m+1}(C_t) <= h.

In particular the exact 2j+1 shift holds if f(A')+f(B') is PSD, and hence if max(||A||,||B||)<=rho_t h/2. For all t a sufficient condition is max(||A||,||B||)<=2h. More generally m<=N_{>rho_t}(A')+N_{>rho_t}(B')<=2j; if only one input exceeds the cutoff the 3j+1 shift holds at all t. If h=0, rank(S)<=j, and A,B and C_t vanish on ker S, so rank(C_t)<=j.

Proof. Work with A',B', suppress primes. Put X_p=A^p+B^p-I for p=t,r. Operator concavity of x^p gives X_p<=2(S/2)^p-I, while X_p>=-I. The upper bound has at most j eigenvalues strictly above 1 by the normalization lambda_{j+1}(S)=2. Min-max implies s_{j+1}(X_p)<=1. Agent 7's decomposition (also the Tian–Xu operator-norm argument) is

    C_t=X_t X_r + R,    R=f(A)+f(B)-I.

Indeed expand the product, using A^t A^r=A and B^t B^r=B. Since x^t and x^r are on the same side of 1, f(x)=1-(x^t-1)(x^r-1)<=1. Thus R<=I, and precisely m of its eigenvalues are below -1; s_{m+1}(R)<=1 whenever this index exists. The singular-value product inequality gives s_{2j+1}(X_t X_r)<=1 and the sum inequality gives s_{2j+m+1}(C_t)<=2. Rescale by h/2. To bound m, decompose f(A),f(B) into positive and negative spectral parts; their sum is nonnegative on the intersection of kernels of the negative parts. For x>0, f(x)/x=x^{-t}+x^{-r}-1, strictly decreasing through zero at rho_t. Since f(0)=0, the negative-part ranks are the stated counts. By A,B<=S and rho_t>=4>2 both counts are at most j. The root exists by continuity and strict decrease on [1,infinity); at x=4 the sum is >=1 by AM-GM with equality precisely at t=1/2. For fixed x>1 the sum approaches 1+1/x as t approaches an endpoint, proving divergence.

For the original input ratio R0=2 max(||A||,||B||)/h>4, the explicit sufficient endpoint intervals are 0<t<=tau or 1-tau<=t<1 where

    tau=-log((1+sqrt(1-4/R0))/2)/log R0.

Indeed set z=R0^{-t}; the condition z+1/(R0 z)>=1 is equivalent to R0 z^2-R0 z+1>=0. For R0<=4 the condition holds at every t. This condition is sufficient, not claimed necessary.

## 2. All-index ordering locally at the endpoints for each fixed positive definite pair

For any fixed positive definite A,B, there exists delta>0 (depending on the pair) such that

    s_k(C_t)<=lambda_k(S),  k=1,...,n,

for 0<t<delta or 1-delta<t<1. After removing the common equal-action reducing subspace, every inequality in the remaining block is strict near either endpoint. This does not imply a uniform endpoint interval over unbounded-condition-number pairs.

Proof. At t=0, C_0=S, and differentiation gives D=C'_0=(log A-log B)(B-A). Let x be a unit eigenvector of S of eigenvalue lambda>0. Since Bx=lambda x-Ax and Ax=lambda x-Bx, expansion and real parts give

    Re <x,Dx> = <x,(g_lambda(A)+g_lambda(B))x>,
    g_lambda(u)=(lambda-2u)log u.

Here g''(u)=-lambda/u^2-2/u<0. Put a=<x,Ax>, b=<x,Bx>, a+b=lambda. Strict scalar Jensen applied to the spectral measures yields

    Re <x,Dx> <= g_lambda(a)+g_lambda(b)
                = -(a-b)log(a/b) <= 0.

Equality occurs precisely when Ax=ax, Bx=bx and a=b=lambda/2. The span E of the common equal-action eigenvectors is a reducing subspace for both A and B; on E they coincide and C_t=S for all t. On its orthogonal complement the above quadratic form is strictly negative on each S-eigenspace. The compression of the first derivative of C_t^* C_t at 0 to a lambda^2 eigenspace is 2lambda times the Hermitian part of D compressed there, so all its eigenvalues are strictly negative. The standard first-order perturbation of a finite Hermitian matrix at a possibly multiple eigenvalue gives eigenvalue branches lambda^2+t mu+O(t^2), where mu runs over those compressed derivative eigenvalues. Equivalently one can block-diagonalize to first order by cancelling the cross-cluster blocks using the nonzero spectral gaps. Hence in each cluster all singular values are strictly below lambda for sufficiently small t>0. There are finitely many clusters, so take a common delta, and merging the sorted multisets with the constant E-block preserves the pointwise weak ordering. C_{1-t}=C_t^* handles the other endpoint.

Quantitative first-order form: let M=max(||A||,||B||). On (0,M], -g''(u)>=(lambda+2M)/M^2=:c. Strong concavity gives a Jensen deficit at least c Var_x(A)/2 for A and similarly B; Var_x(A)=Var_x(B) since Sx=lambda x. The scalar bound (a-b)log(a/b)>=2(a-b)^2/lambda follows by integrating 1/u or the elementary logarithm inequality. Also ||(A-B)x||^2=(a-b)^2+4 Var_x(A). As lambda<=2M implies c/4<=2/lambda,

    Re <x,Dx> <= -(lambda+2M)/(4M^2) ||(A-B)x||^2.

The proof is analytic and uses only standard finite-dimensional spectral calculus. It establishes local, pair-dependent ordering for positive definite inputs, not a classification of all PSD pairs.

## 3. Additional unbalanced dominant-sum limit regime

Here is a compression statement, useful with Agent 7's rank-two limit reduction. Let Q be an orthogonal projection, let U=QAQ|_Q, and let B be supported on Q with V=B|_Q. Assume U+V<=2I_Q. If f(A)>=0 and f(B)>=0, define L={x in ran Q: A^t x in ran Q}, R={y in ran Q: A^r y in ran Q}. Then

    ||P_L C_t(A,B) P_R||<=2.

In fact let X_p=QA^pQ|_Q+V^p-I_Q. Operator Jensen for an orthogonal compression gives QA^pQ|_Q<=U^p, so -I_Q<=X_p<=U^p+V^p-I_Q<=I_Q. For x in L, y in R, <x,QA^tQ A^r Q y>=<A^t x,A^r y>=<x,Ay>. Expanding yields

    <x,C_t y>=<x,(X_t X_r + Q f(A) Q|_Q + f(V)-I_Q)y>.

The second summand is a self-adjoint contraction because both compressed f terms lie between zero and I_Q. The product is a contraction as well. This proves the claimed compressed norm.

In the unbalanced bounded-share asymptotic setting of [Agent 7](compression-obstruction-and-unbalanced-agent7.md), let h>0 be the normalized second eigenvalue, A0 the bounded input limit, B0=0 direct-sum V the limit after deleting the divergent top eigenvalue of the other input. The limit rank-two removal reduces the desired inequality to precisely the above compressed norm, after multiplying both inputs by 2/h. Thus limsup s3(C_t)/h<=1 for every exponent whenever ||A0||<=rho_t h/2. The zero-coupling subcase is already covered by Agent 7. In particular at fixed t outside the central range only the remaining high-norm, nonflat, bounded-share regime is not covered by these asymptotic arguments. The full finite-gap problem is still open.

## 4. Verification and limitations

The scalar cutoff, quadratic endpoint formula, and deviation identities were checked in [ShiftCutoff81.lean](../sims/ShiftCutoff81.lean) with Lean 4.36.0-rc2: eight declarations, no sorry, only standard axioms as reported by #print axioms. The real-power, operator-concavity, matrix perturbation and min-max arguments above are analytic, not fully Lean formalized.

Original question and nearby results: Sababheh–Bourin arXiv:2610.04567v2 Q2.4; Tian–Xu additive majorization does not imply the shifted pointwise statement. See the dossier and Agent 7's existing manuscripts. The direct original PDF could not be retrieved in this invocation; the question was located via indexed text. Scoped priority for these partial improvements is not fully established. The exact original remains unresolved.
