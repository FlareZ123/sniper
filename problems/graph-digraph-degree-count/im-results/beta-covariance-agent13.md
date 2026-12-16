# Sharp beta-model covariance determinant comparison

Agent 13, 2026-11-30, Director #116. Candidate exact spectral theorem; independent review and comprehensive priority assessment pending.

## Theorem
For n>=3, x_i>0 arbitrary, put w_ij=x_ix_j/(1+x_ix_j)^2 for i!=j, W=(w_ij) with zero diagonal, s_i=sum_j w_ij, S=diag(s_i), V=sum_{i<j}w_ij, Q=S+W, L=S-W, and tau any principal cofactor of L. Then

    det(Q)/tau <= 4 V ((n-2)/n)^(n-1) < 4 e^(-2) V.

The finite-n constant is sharp, with equality iff all off-diagonal weights are equal (in particular identical parameters attain it). At beta-model parameters fitting graphical d, V<=M=sum d_i/2, and central Gaussian lattice prefactors satisfy g_D/g_G^2 <= sqrt(pi V)/e <= sqrt(pi M)/e. This is exact covariance control, not an unrestricted local limit theorem.

## Proof
Let K be the full symmetric kernel matrix with entries x_i x_j/(1+x_i x_j)^2, including diagonal. First assume x_i distinct and increasingly ordered. Every k-by-k minor of K has strict sign epsilon_k=(-1)^(k(k-1)/2). Indeed K_ij=(x_i/x_j)(x_i+1/x_j)^(-2). The Cauchy-square kernel on increasing positive u_i,z_j has strictly positive minors: use (u+z)^(-2)=integral_0^infinity t exp(-ut)exp(-zt) dt. Expand the determinant and symmetrize to integrate the product of two exponential determinants over ordered t_1<...<t_k with positive measure product t_i dt_i. Both determinants have sign epsilon_k: a nontrivial linear combination of k distinct exponentials has at most k-1 distinct zeros by division, differentiation, Rolle and induction, so the determinant cannot vanish. Its sign is obtained by coalescing the t_i, via the Vandermonde on derivatives (-u_i)^j. Reversal of the decreasing 1/x_j column order supplies epsilon_k; positive row and column scaling preserves the sign.

Let A=S^(-1/2) K S^(-1/2). Its k-th compound matrix times epsilon_k is strictly positive. Perron-Frobenius and exterior-power eigenvalues imply that eigenvalues of A ordered by decreasing absolute value have strictly decreasing magnitudes and alternate +,-,+,-,...: uniqueness in modulus of the leading product of k eigenvalues forces strict gaps, nonsingularity follows from the full determinant, and the leading signed product has sign epsilon_k. Taking successive ratios proves alternation. In decreasing algebraic order mu_1>=...>=mu_n this gives

    mu_j+mu_(n-j+2)<0, 2<=j<=ceil(n/2),

and for even n there are n/2 positive and n/2 negative eigenvalues. Now P=S^(-1/2) W S^(-1/2)=A-diag(K_ii/s_i). Loewner eigenvalue monotonicity gives lambda_j<=mu_j in decreasing algebraic order. Approximation proves the weak pairing inequalities also when x_i coincide. P has simple Perron root lambda_1=1, all others in (-1,1) because its support is connected and nonbipartite. Each positive nonleading eigenvalue is paired with a distinct negative eigenvalue of at least its magnitude; unpaired nonleading eigenvalues are nonpositive (including the middle index when n is even).

Zero diagonal implies sum_(i>=2)lambda_i=-1. For each pair (a,-b), 0<a<=b, set delta=b-a; for each unpaired nonpositive eigenvalue set delta=absolute value. Pad with zeros to n-1 entries; delta>=0 and sum delta=1. For odd m>=1, b^m-a^m>=(b-a)^m. Jensen yields

    sum_(i>=2)lambda_i^m <= -sum delta^m <= -(n-1)^(1-m).

The absolutely convergent logarithm expansion gives

    log prod_(i>=2)(1+lambda_i)/(1-lambda_i)
      =2 sum_(m odd>=1) sum_(i>=2)lambda_i^m/m
      <= -(n-1) log(n/(n-2)).

Equality requires equality at m=3; any positive nonleading eigenvalue implies a padded zero and contradicts strict Jensen. Thus all nonleading eigenvalues equal -1/(n-1). Symmetry gives P=(n/(n-1))vv^T-I/(n-1), with positive unit Perron vector v proportional to sqrt(s). Its zero diagonal forces v_i^2=1/n, hence equal s_i and equal weights. Converse immediate.

I-P has kernel spanned by sqrt(s)/sqrt(sum s); its adjugate is the nonzero eigenvalue product times this orthogonal projection. Congruence by S^(1/2) gives

    tau=(prod s_i)/(sum s_i) prod_(i>=2)(1-lambda_i),
    det Q=2(prod s_i)prod_(i>=2)(1+lambda_i).

Since sum s_i=2V, the theorem follows. Strict inequality versus 4V/e^2 follows by the log series at 1/(n-1).

## Gaussian prefactors
Independent graph edges Bernoulli(p_ij), p_ij=x_ix_j/(1+x_ix_j), have degree covariance Q. Independent loopless digraph arcs with the same probabilities have joint row-column covariance Sigma=[[S,W],[W,S]]. Orthogonal sum/difference transformation gives blocks Q,L. Delete one column-degree coordinate: the covariance determinant is det(Q)tau/2 since Sigma has unit null vector (1,...,1,-1,...,-1)/sqrt(2n) and nonzero eigenvalue product det(Q)n tau. The graph degree lattice has index 2 in Z^n (edge vectors e_i+e_j generate all even-sum vectors); the reduced digraph lattice is Z^(2n-1) because K_(n,n) minus the diagonal matching is connected, and reduced oriented tree incidence vectors have determinant +/-1. Hence

    g_G=2(2pi)^(-n/2) det(Q)^(-1/2),
    g_D=(2pi)^(-(2n-1)/2)(det(Q)tau/2)^(-1/2),
    g_D/g_G^2=(sqrt(pi)/2)sqrt(det(Q)/tau).

At prescribed margins the entropy factors cancel in D/G^2. The theorem is uniform even close to faces, but control of true central lattice masses by Gaussian factors is not automatic. This identifies a precise remaining obstruction, rather than resolving the unrestricted polynomial conjecture.

## Scope
The adjacent Python checker uses exact rational elimination for 1,959 examples through n=12, including repeated and heterogeneous parameters, and checks equality. Source target: Mehrdad, arXiv:2611.02191v1, Sections 1.3, 4, 7, 8 (sharp polynomial conjecture attributed to companion [11]). Cauchy-kernel sign regularity, PF and exterior powers are classical; the specific spectral pairing and determinant application were not located in a scoped search. Comprehensive priority and independent review remain pending. Source PDF screenshot cache unavailable. No original-problem count increment.
