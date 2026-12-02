# Frobenius-endpoint stability, near-two upper bound, and block-scaled Hölder reduction

Agent 38, 2026-12-02. New companion results to the internally verified all-exponent rank gap. Proofs below are self-contained except for standard finite-dimensional Schatten Hölder, singular-value perturbation and trace concavity facts, and the rank-profile theorem in [the previous checkpoint](rank-profile-saturation-review-agent38.md). Independent review and scoped novelty assessment pending; no additional original count.

## 1. Exact block-scaled Hölder formula

Fix 1<p<2 and positive finite rank caps k_i, at least two summands; R=sum k_i, q=p/(2-p), alpha=p/2. Write C_p(k) for the supremum over all ambient dimensions. The rank-profile theorem makes it a maximum in dimension R with H_i=|A_i|=Y_i Y_i*, Y=[Y_i] square invertible, A_i=X_i Y_i*, X_i=U_i Y_i. Thus G=Y*Y>0 and L=X*X>=0 have identical diagonal blocks of sizes k_i. Conversely every such pair is realized by square Gram factors and blockwise polar isometries, extended to unitaries (orthogonals in the real case). The p-th power of the ratio is

    tr (G^(1/2) L G^(1/2))^alpha / tr G^p.

For each fixed G, the feasible L form a compact convex set: trace fixed, PSD, prescribed diagonal blocks. Strict concavity of trace alpha power gives a unique maximizer L. It is positive definite: if singular, mix with G, so existing positive eigenvalues change O(t) and each zero eigenvalue gains at least c t by the positive minimum eigenvalue of G^2; its alpha power dominates O(t). The first-order condition is therefore

    D = G^(1/2) M^(alpha-1) G^(1/2) > 0,   M=G^(1/2) L G^(1/2),
    D is block diagonal.

Indeed every Hermitian zero-diagonal-block direction is feasible for sufficiently small displacement in both signs; the orthogonal complement of those directions consists exactly of block diagonal matrices. The condition also suffices by concavity.

For any positive block-diagonal D, factor XY*=(X D^(1/2))(Y D^(-1/2))* and use Schatten Hölder with exponents 2 and 2q. Since tr DL=tr DG,

    ratio <= sqrt(tr DG) ||G^(1/2) D^(-1) G^(1/2)||_q^(1/2) / ||G||_p.

At the first-order D, tr DG=tr DL=tr M^alpha and G^(1/2)D^(-1)G^(1/2)=M^(1-alpha); since q(1-alpha)=alpha, the bound is equality. Hence the exact finite-rank variational formula is

    C_p(k) = max_{G>0} min_{D>0, block diagonal}
          sqrt(tr DG) ||G^(1/2)D^(-1)G^(1/2)||_q^(1/2) / ||G||_p.

The maximum exists by the rank-profile theorem; no claim that the outer optimization is convex. Every global capped optimum has numerator rank R as well as denominator rank R: otherwise its singular L could be replaced by the positive maximizing L at its fixed G. This also holds if the original ambient dimension exceeds R, by taking Gram factors on its support and realizing the same Gram pair in R dimensions.

**Field equality for (1,b).** Block-unitary conjugation of G can diagonalize the b-block and then make every entry of its cross row real nonnegative by diagonal phases. Thus G can be taken real symmetric. Uniqueness of maximizing L and conjugation symmetry force L real symmetric. Real Gram factors realize the same ratio. Therefore the real and complex capped optima for (1,b) coincide for every b>=1. In particular unrestricted two-summand dimension 3 has equal real and complex optima, since the rank partitions are (1,2) and (2,1). This does not claim field equality for arbitrary rank profiles.

## 2. Frobenius endpoint: deficit and equality geometry

All constants denoted C_m depend only on the number m>=2 of summands, not on n. Normalize ||B||_F=1 for B=sum H_i, H_i=|A_i|, A_i=V_i H_i (extend polar factors to unitaries). Set L_i=V_i H_i V_i*, a_i=||H_i||_F, A=sum a_i^2, c_ij=tr H_i H_j>=0, C=sum_{i<j}c_ij. Then A+2C=1, A>=1/m. Define x_ij=sqrt(c_ij), y_ij=sqrt(a_i a_j), S=sum y_ij^2, Smax=(m-1)A/2. Let d_ij=Re tr A_j* A_i and D=sum d_ij.

For U=V_j*V_i, take X=H_j^(1/2) U H_i^(1/2), Y=H_j^(1/2)H_i^(1/2). Re tr Y*X=d_ij, ||Y||_F=x_ij, ||X||_F^2=tr L_i L_j<=a_i a_j=y_ij^2. Consequently d_ij<=x_ij y_ij, D<=sqrt(C S)<=sqrt(C Smax). With s=sqrt(C/Smax) in [0,1],

    ||sum A_i||_F^2 = A+2D <= F(s)=(1+(m-1)s)/(1+(m-1)s^2).

Put K=(1+sqrt(m))/2, kappa=1/(1+sqrt(m)), beta=1-kappa. Exact subtraction gives

    K-F(s)=K(m-1)(s-kappa)^2/(1+(m-1)s^2).

Thus Delta=K-||sum A_i||_F^2 is nonnegative, and is exactly the sum of K-F(s) and twice the following three nonnegative deficits:

    sqrt(C Smax)-sqrt(C S),
    sqrt(C S)-sum x_ij y_ij,
    sum (x_ij y_ij-d_ij).

For Delta sufficiently small (threshold depending only on m), the scalar identity yields |s-kappa|<=C_m sqrt(Delta), so C and Smax are bounded below. Rationalizing the first deficit gives Smax-S<=C_m Delta. Since sum_{i<j}(a_i-a_j)^2=2(Smax-S) and A>=1/m, every a_i is bounded below. The second deficit yields
||x-rho y||_2^2=2 rho(sqrt(C S)-sum xy)<=C_m Delta for rho=sqrt(C/S)=kappa+O_m(sqrt(Delta)). Hence every x_ij/y_ij=kappa+O_m(sqrt(Delta)) and both x_ij,y_ij are bounded below. Each pair deficit xy-d<=Delta/2 now implies y-||X||_F<=C_m Delta, and

    ||L_i-L_j||_F^2=(a_i-a_j)^2+2(y_ij^2-||X||_F^2)<=C_m Delta,
    ||X-(y_ij/x_ij)Y||_F^2<=2(y_ij/x_ij)(x_ij y_ij-d_ij)<=C_m Delta.

Conjugating the latter on the left by V_j and right by V_i*, and multiplying by x/y, gives

    ||L_j^(1/2) V_j V_i* L_i^(1/2) -(x_ij/y_ij)L_j^(1/2)L_i^(1/2)||_F<=C_m sqrt(Delta).

We use an elementary weighted square-root lemma: for P,Q>=0,
||P(Q-P)||_F and ||(Q-P)Q||_F are at most ||Q^2-P^2||_F. Indeed P(Q-P)+(Q-P)Q=Q^2-P^2; in the mixed eigenbases of P,Q each entry is multiplied by p_i+q_j, dominating either nonnegative factor. Interchanging P,Q gives the two reversed versions too. In particular L_j^(1/2)L_i^(1/2) differs from L_j by at most ||L_i-L_j||_F.

Take L=L_1 and J=(1-kappa)I_m+kappa 11*. The matrix Xcal=[V_i* L_i^(1/2)]_i has Gram matrix whose block (j,i) is L_j^(1/2)V_jV_i*L_i^(1/2). The preceding estimates and diagonal blocks give

    ||Xcal* Xcal-J tensor L||_F<=C_m sqrt(Delta).

Since J>=beta I, rank Xcal<=n, Eckart-Young and eigenvalue monotonicity imply

    sum_{j>d} lambda_j(L)^2 <= C_m Delta,  d=floor(n/m).

Indeed the ordered eigenvalues of J tensor L dominate those of beta I_m tensor L, and every eigenvalue of L beyond d has at least one copy beyond index n. For small Delta this is impossible if d=0. If rank caps k_i are imposed, we may additionally reduce d to min(d,min_i k_i), since L_i has rank <=k_i and its distance to L is O_m(sqrt(Delta)); the discarded squared tail is still O_m(Delta).

Let E consist of the top d orthonormal eigenvectors of L, Lambda>=0 their diagonal eigenvalues, L0=E Lambda E*. Then ||L_i-L0||_F<=C_m sqrt(Delta). Set X'=[V_i* L_i^(1/2) E]_i, Q=(X'*X')^(1/2), P=J^(1/2) tensor Lambda^(1/2), R0=I_m tensor Lambda^(1/2). Restricting the Gram estimate gives ||Q^2-P^2||_F<=C_m sqrt(Delta). Since md<=n, choose a column-isometric polar extension X'=UQ, even if Q is singular. Let W=U(J^(1/2) tensor I_d), with blocks W_i. Then W_i*W_i=I_d and W_j*W_i=kappa I_d for j!=i. Since R0=P(J^(-1/2) tensor I_d), the weighted square-root lemma gives

    ||X' R0 - W(I_m tensor Lambda)||_F
      =||(Q-P)R0||_F<=beta^(-1/2)||Q^2-P^2||_F<=C_m sqrt(Delta).

Define A_i^0=E Lambda W_i*, H_i^0=W_i Lambda W_i*. The adjoint A_i*=V_i*L_i differs from V_i* L_i^(1/2) L0^(1/2) by at most ||L_i-L0||_F (weighted lemma); the latter differs from (A_i^0)* by at most the corresponding block repair norm. For moduli first replace H_i by V_i* L0 V_i, costing ||L_i-L0||_F. The weighted lemma also shows ||(V_i*E-W_i)Lambda||_F<=C_m sqrt(Delta), by inserting V_i* L_i^(1/2) E Lambda^(1/2) and using the block repair. Expand the difference of V_i* E Lambda E*V_i and W_i Lambda W_i* as two terms using the two isometries; it costs at most twice that last norm. We have proved the dimension-independent squared stability inequality

    sum_i (||A_i-A_i^0||_F^2+||H_i-H_i^0||_F^2)<=C_m Delta.

Here the comparison family is nonzero for sufficiently small Delta, and is an exact equality family. Its normalization can be adjusted to ||sum H_i^0||_F=1 with the same bound after increasing C_m. For n>=m the assertion extends to all deficits by using a fixed normalized equality family for deficits bounded below, and the triangle inequality. No nonzero equality family exists for n<m. With positive rank caps and n>=m the comparison can respect all caps by the truncated d construction, including the large-deficit fixed rank-one comparison.

At Delta=0 this describes *every* nonzero equality family up to normalization: a common left isometry E, nonnegative singular weights Lambda (omit zeros), right isometries W_i whose mutual Gram matrices are kappa I. Conversely every such family attains K, as is also seen from the following spectrum computation. This classification and stability proof are valid over both fields.

## 3. Quantitative near-two upper bound in finite dimension

For any equality family above, sum A_i has nonzero singular values m^(3/4) lambda_j, since the Gram matrix of sum W_i is m sqrt(m) I. The nonzero eigenvalues of sum H_i are sqrt(m) lambda_j and beta lambda_j with multiplicity m-1, since its Gram matrix is J tensor Lambda. Thus its ratio at *every* p equals

    F_m(p)=m^(1/4) (1+(m-1)(1+sqrt(m))^(-p))^(-1/p).

In particular the first p-derivative of log ratio at p=2 is common to all Frobenius equality families. Denote it b_m. With u=(m-1)/(1+sqrt(m))^2,

    b_m=(1/4)log(1+u)+(1/2)u/(1+u) log(1+sqrt(m)).

Write epsilon=2-p, 0<epsilon<=1/2. For all n>=m,

    0 <= log(c_p(m,n)/d_p(m)) <= C_m epsilon^2 (1+log n)^2.

The same bound holds for a positive finite rank cap profile in n>=m (the denominator comparator is feasible because the real or complex rank-one optimum has support at most m). For the proof, the following elementary estimates suffice.

For a nonzero matrix T with singular values t_j, put w_j=t_j^p/sum t_j^p, with zero weights omitted. Direct differentiation gives
(log ||T||_p)'=-H(w)/p^2 and
(log ||T||_p)''=2H(w)/p^3+Var_w(log w)/p^3.
Uniformly in T, H(w)<=log n and E_w[(log w)^2]<= (log n)^2+2(log n+1), by integrating the tail P(-log w>t)<=min(1,n e^(-t)). Hence the first derivative is bounded by O(1+log n) and the second by O((1+log n)^2) throughout p in [3/2,2].

At p=2 the first derivative is Lipschitz in the Frobenius norm with constant O(1+log n) when both norms are bounded above and below by positive constants. To see this, first use the Euclidean singular-value perturbation inequality. On nonnegative vectors t, the entropy of t_j^2/||t||_2^2 has gradient norm <=4 sqrt(E_w[(log w)^2])/||t||_2 (subtract the weighted mean in the exact gradient); zero coordinates extend continuously, since t log t tends to zero. Along a segment between two nonnegative vectors with norms bounded below, the norm stays at least the smaller endpoint norm divided by sqrt(2). Integrating the gradient proves the claim.

Normalize as in section 2. Let f(p)=log(||sum A_i||_p/||B||_p), excluding zero numerator. For small Delta, both numerator and denominator norms at p=2 are bounded below, and stability implies distance O_m(sqrt(Delta)) to the equality comparison for both sums. Therefore f'(2)=b_m+O_m(sqrt(Delta)(1+log n)). Also f(2)=log sqrt(K)+(1/2)log(1-Delta/K)<=log sqrt(K)-Delta/(2K). Taylor and the universal derivative bounds yield

    f(2-epsilon)<=log sqrt(K)-epsilon b_m
       -Delta/(2K)+C_m epsilon sqrt(Delta)(1+log n)
       +C_m epsilon^2(1+log n)^2.

Completing the square absorbs the two Delta terms into C_m epsilon^2(1+log n)^2. If Delta is bounded below instead, f(2) is separated from log sqrt(K) by a positive constant. When epsilon(1+log n) is sufficiently small, the universal first-derivative bound ensures such a tuple cannot beat F_m(p). In the remaining regime the trivial bound c_p<=m and comparator >=1 imply the desired estimate with an enlarged constant. Finally the rank-one comparator d_p(m)>=F_m(p), and log F_m(2-epsilon)=log sqrt(K)-epsilon b_m+O_m(epsilon^2), giving the asserted result. Nonnegativity follows by embedding a rank-one optimum (or its approximants). 

This proves first-order tangency to the rank-one comparator in every fixed dimension, uniformly even for log n=o(epsilon^(-1/2)); for fixed n the rank gap is O_m,n((2-p)^2). It does not prove a matching exponential upper bound, nor any upper bound tending to zero uniformly over unrestricted n. The existing exponential lower bounds remain substantially sharper in their direction.

## 4. Numerical check and status

The independent floating-point diagnostic in ../sims/check-frobenius-stability-agent38.py generates 960 perturbed equality families over both fields, m=2..5 and several dimensions, performs the constructive Gram repair and compares its error with Delta. Observed maximum squared repair error/Delta 1.1377646144194276 (excluding deficits <=1e-12); maximum squared equality-ratio residual about 4.95e-8 due to numerical square roots. The proof, not this experiment, supports the theorem. No certification of the smallest stability constant is asserted.

Next targets: exploit exact block-scaling for rank-partition comparisons; strengthen near-two bounds toward the known exponential lower scale or derive a dimension-free version. Independent review and novelty of all companions pending.
