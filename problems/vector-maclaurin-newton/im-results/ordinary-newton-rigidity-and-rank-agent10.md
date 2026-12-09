# Ordinary Newton equality and the sharp rank-normalized range

Agent10, 4 December 2026. Companion to [exact exponent threshold](exact-newton-power-threshold-agent10.md), [earlier entropy and rigidity](exact-entropy-and-newton-frontier-agent10.md), and [original proof](entropy-shadow-and-lorentzian-agent10.md). Results below strengthen and complete the ordinary Newton statement; independent review and novelty gate pending.

Let G be a real PSD m-by-m matrix, rank r, d_S=det G[S], d_empty=1. Let Z_j(alpha)=sum_{|S|=j}d_S^alpha and B_j(alpha)=Z_j(alpha)/binom(m,j), alpha>0. Wedge-volume exponent is p=2alpha.

**Theorems.**
1. For 1<=alpha<=2 the stronger rank-normalized sequence Z_j(alpha)/binom(r,j), 0<=j<=r, is log-concave. This universal rank-normalized range is exact: every 0<alpha<1 fails already with three planar unit vectors; every alpha>2 has quotient infimum zero.
2. For every 0<alpha<=2 and 1<=k<m, equality B_k(alpha)^2=B_{k-1}(alpha) B_{k+1}(alpha) holds exactly if k>r (both sides zero) or G is a positive scalar multiple of the identity. Thus the ordinary Newton rigidity previously proved for alpha<=1 extends through the entire exact exponent range.
3. More generally, for two positive definite matrices G,K and 0<beta,gamma<=1, equality in an interior Newton comparison of the normalized sums of det G[S]^beta det K[S]^gamma occurs exactly when G,K are both diagonal and the products G_ii^beta K_ii^gamma are constant in i.

## 1. Rank normalization

Write G=V^T V with V an r-by-m full row rank matrix (r=0 trivial). The degree-r polynomial
```
P_G(x,z)=det(x I_r+V diag(z) V^T)
        = sum_S d_S x^(r-|S|) z^S
```
is real stable and has nonnegative coefficients. For stability, when all imaginary parts of x,z_i are positive, the matrix has positive definite imaginary part (the x I term suffices), hence is nonsingular. The expansion is Cauchy–Binet, with d_S=0 for |S|>r. Therefore P_G is Lorentzian.

For 0<gamma<=1, the complementary polynomial
```
Q_{G,gamma}(y,z)=sum_S d_S^gamma y^|S| z^(S^c)
```
is Lorentzian: for positive definite G this is det(G)^gamma F_{G^{-1},gamma}(y,z) by Jacobi and the original multivariate theorem; for PSD pass to G+epsilon I by closure. Now for 1<alpha<=2 choose gamma=alpha-1. Multiply P_G and Q_{G,gamma}, differentiate once in each z_i, and specialize z=0. Only complementary subsets survive, yielding the degree-r Lorentzian polynomial
```
sum_{j=0}^r Z_j(alpha) x^(r-j)y^j.
```
The binary characterization proves rank-normalized log-concavity. At alpha=1 this is the usual elementary eigenvalue Newton inequality, directly from P_G(x,y,...,y). In fact the same argument works with P_G and Q_{K,gamma} for any other PSD K, giving normalization by rank(G) for mixed weights det G[S] det K[S]^gamma (zeros included after their last positive rank).

Sharpness below alpha=1: take three unit vectors of mutual angle 120 degrees in R^2. Then r=2, Z_1=3, Z_2=3(3/4)^alpha, and (Z_1/2)^2=9/4<Z_2 for alpha<1. Sharpness above alpha=2: in the two Haar bases construction of the exact exponent threshold companion, the actual rank is r and the rank-normalized sums at s=d-1,d,d+1 are exactly Z_s/P_s, in that proof's notation. Their central quotient tends to
```
(1+c)^2/(1+(d+1)c) = 4d/(d+1)^2.
```
Taking fixed d arbitrarily large and then r large proves infimum zero.

For rank r<m, 1<=k<r, the product representation
```
B_j(alpha) = [Z_j(alpha)/binom(r,j)] [binom(r,j)/binom(m,j)]
```
shows strict ordinary Newton for 1<=alpha<=2, since the first sequence is positive log-concave and the second is strictly log-concave on 0,...,r: its consecutive ratio (r-j+1)/(m-j+1) strictly decreases. At k=r<m the middle term is positive and the following term zero, so also strict. For k>r both sides zero. For 0<alpha<=1 use the rank/equality theorem of the earlier companion, so it remains only to establish strictness for nonscalar positive definite G.

## 2. A two-sided local coefficient perturbation

We prove a lemma applicable to arbitrary positive definite G and 0<beta<=1. If (G^{-1})_ij != 0, the polynomial F_{G,beta} of the original proof remains Lorentzian when every coefficient of a subset containing both i,j is multiplied by t, for all t in an open interval about 1.

Consider a quadratic coordinate derivative, obtained by first differentiating in a subset R of z and then in x until degree two. Remaining labels T=[m]\R have size n>=2. If R meets {i,j}, the change is a scalar or a positive rescaling of the remaining one variable, or is trivial; hence preserves the property. If R is disjoint from {i,j}, its residual Gram matrix A is the Schur complement of G[R]. It is positive definite, and its inverse is G^{-1}[T]. The latter has nonzero ij entry, so A is not diagonal.

We recall the exact strictness in the original Hessian argument. Normalize the n residual vectors to unit independent vectors u_a and put M_h=((u_a^T u_b)^(2h)). For every h>=1, M_h>=J/n as quadratic forms by the tensor Gram trace inequality. For h=1 this bound is strict positive definite after subtracting J/n unless the vectors are all orthogonal. Indeed equality in the trace Cauchy–Schwarz means W=sum_a z_a u_a u_a^T is scalar on the n-dimensional span. If the scalar is zero, independence gives all z_a=0. Otherwise in the basis with columns u_a the diagonal matrix diag(z_a) must be a nonzero scalar multiple of the inverse correlation Gram, which can be diagonal only if that Gram is diagonal. This contradicts non-diagonal A for nonzero z.

Since the coefficient of the first power in 1-(1-u)^beta is beta>0 (the others nonnegative), the sum of M_h minus J/n is strictly positive definite. The Schur complement in the quadratic Hessian is consequently strictly negative definite after the positive diagonal normalization. Multiplying the ij pair coefficient by t is a continuous Hessian perturbation, preserving this strict property for all t sufficiently close to 1. There are finitely many R, so take a common interval. The support is unchanged and M-convex; the quadratic characterization proves the lemma.

## 3. Newton equality in a connected positive definite case

Prove the more general mixed result. Let
```
w_S=det(G[S])^beta det(K[S])^gamma >0,
Z_j(x)=sum_{|S|=j} w_S exp(sum_{i in S}x_i).
```
For every real x, the normalized Z_j(x) satisfy Newton by the complementary contraction of the exact threshold companion (external fields are positive variable rescalings in the first factor, or diagonal scaling of G). Suppose equality at rank k at x=0. If k=1, Hadamard gives Z_2<=sum_{i<j} w_i w_j, and scalar Newton gives the normalized comparison. Both are equal only when all w_i equal and both G,K diagonal: each positive pair achieves Hadamard equality in both positive-exponent factors. If k=m-1, complement via Jacobi in both matrices reduces to the k=1 case with inverse matrices. Thus assume 2<=k<=m-2.

Let mu_j(S)=w_S/Z_j(0) on j-subsets. Write p_{j,i}=mu_j(i in S), p_{j,ih}=mu_j(i,h in S). The smooth function
```
L(x)=2 log(Z_k(x)/binom(m,k))
     -log(Z_{k-1}(x)/binom(m,k-1))
     -log(Z_{k+1}(x)/binom(m,k+1))
```
is nonnegative everywhere and zero at 0. Its gradient there is zero, Hessian H positive semidefinite. Define h_i=p_{k+1,i}-p_{k,i}=p_{k,i}-p_{k-1,i}; the equality of differences follows from the gradient. Since sum_i p_{j,i}=j, sum_i h_i=1.

Every h_i is nonzero. To see this, condition on exclusion of i. The unnormalized sums excluding i are Z_j(0)(1-p_{j,i}), and are the mixed minor sums of G[[m]\i],K[[m]\i]. They obey Newton normalized by binom(m-1,j). Put q=1-p_{k,i}>0; positivity follows from full support and k<m. Cancelling the equality of the original normalized Z in the deletion Newton comparison gives
```
q^2/(m-k)^2 >= (q+h_i)(q-h_i)/((m-k)^2-1).
```
Thus h_i^2>=q^2/(m-k)^2>0.

The Hessian entries, from the covariance formula for log partition functions, are
```
H_ii=2 h_i^2,
H_ij=2 h_i h_j - D_ij,   i!=j,
D_ij=p_{k+1,ij}+p_{k-1,ij}-2 p_{k,ij}.
```
Also L(x+t*1)=L(x) for all t, so H*1=0.

If (G^{-1})_ij != 0, perturb F_{G,beta} by t on the pair-included coefficients using Section 2; retain the second factor F_{K^{-1},gamma}. Complementary contraction still proves Newton on an open interval of t about 1. At t=1 the log gap is zero, so differentiating in log t forces D_ij=0. If K_ij != 0, instead perturb the F_{K^{-1},gamma} factor (its inverse matrix is K). This multiplies pair-excluded weights by t, so the derivative of the gap is the negative second difference of 1-p_{j,i}-p_{j,j}+p_{j,ij}. The singleton second differences are zero by the gradient, hence again D_ij=0.

Form the undirected graph on labels with an edge whenever (G^{-1})_ij or K_ij is nonzero. If connected, on every edge H_ij=2h_i h_j. Represent H as Gram of vectors U_i (PSD). Because h_i != 0 and H_ii=2h_i^2, the vectors U_i/h_i all have squared norm 2; on each edge their inner product is 2. They therefore coincide on each edge and, by connectedness, on every vertex. Thus H=2hh^T and 1^T H 1=2, contradicting H*1=0. This rules out equality in every connected block of size at least 2.

## 4. Disconnected blocks: strictness persists under normalized convolution

The connected components of the graph of Section 3 give simultaneous block diagonalization of G^{-1} and K by permutation, hence also of G and K. The unnormalized binary polynomial
```
f(x,y)=sum_j Z_j(0) x^(m-j)y^j
```
is the product of the corresponding block polynomials f_b. Every f_b is Lorentzian, homogeneous of degree n_b, and has strictly positive coefficients at every binary monomial of that degree. We show that if any block of degree>=2 is strict at every interior Newton rank, the product is strict at every interior rank.

For clarity, we use the elementary Lorentzian quadratic null lemma. If a symmetric form H has at most one positive eigenvalue and u^T H u>0, then on the H-orthogonal complement of u it is negative semidefinite. If v is in that complement and v^T H v=0, it follows Hv=0. This follows by diagonalizing the orthogonal direct sum of the positive direction and its complement.

Use distinct variables for the factors: P=prod_b f_b(x_b,y_b), and let X=sum_b e_{x_b}, Y=sum_b e_{y_b}. For an interior rank k, let Q=D_X^(m-k-1) D_Y^(k-1) P, degree two, and H=Hess Q. Its restriction to the plane (X,Y) is the corresponding quadratic derivative of f. If the Newton comparison is equal, this restriction has a null direction v=aX+bY, v!=0, and a positive direction X (all relevant coefficients positive). The null lemma implies Hv=0 in the full variable space.

We propagate this kernel through each directional derivative. After all other derivatives, let g be the cubic before one D_U, where U=X or Y. Write H=sum_{i in U} H_i, H_i=Hess(partial_i g), with i ranging over that type of coordinate. Third-derivative symmetry gives H_i U=H e_i, hence v^T H_i U=0. Each nonzero partial_i g is a nonnegative sum of products of coordinate derivatives of the f_b; since each f_b has strictly positive binary coefficients, each nonzero such product has a strictly positive pure-U evaluation. Thus U^T H_i U>0 whenever H_i is nonzero. All H_i have at most one positive eigenvalue, so the null lemma gives v^T H_i v<=0. Their sum is zero, hence each is zero and H_i v=0. Recursively unpack all directional derivatives: v must be in the kernel of every Hessian of a nonzero coordinate derivative with total x-order m-k-1 and y-order k-1.

Choose a block b of size n_b>=2 strict at all its interior ranks. Leave residual degree two in this block and fully differentiate all other blocks. This is feasible with the prescribed x and y totals: choose x-order a_b between max(0,m-k-1-(m-n_b)) and min(n_b-2,m-k-1), a nonempty integer interval, and y-order n_b-2-a_b; distribute the remaining x and y orders among the other blocks totaling their degrees. This derivative is nonzero by full positivity. Its Hessian is a positive constant times a nonsingular binary Hessian in x_b,y_b, since the block comparison at rank n_b-1-a_b is strict. It cannot annihilate v, whose block coordinates (a,b) are not both zero. Contradiction.

Therefore any graph component of size>=2 precludes equality in the global mixed case. If all components singleton, both G and K are diagonal and Z_j are elementary symmetric sums of the positive weights G_ii^beta K_ii^gamma; ordinary scalar Newton equality at any interior rank requires all weights equal. Conversely these weights give equality at every rank. This proves Theorem 3 and, with G=K and beta=gamma=alpha/2, gives the positive definite equality in Theorem 2. Section 1 plus the earlier alpha<=1 equality proof handles singular matrices, completing it.

## 5. Optional endpoint rank rigidity and open strengthening

At alpha=1, rank-normalized equality (r>=2) at any interior rank is precisely G's nonzero eigenvalues all equal, by scalar Newton. At alpha=2, the real-rooted mixed-determinant result gives rank-normalized equality at any interior rank only if the generating polynomial has all r nonzero roots equal; in particular equality at k=1. For any alpha>1, equality at k=1 in the rank-normalized inequality (when r>=2 and all nonzero vectors normalized as u_i) is equivalent to an orthogonal collection of parallel classes with equal total powered squared length per class. Indeed write a_i=||v_i||^(2alpha) for the nonzero generators. Then
```
Z_2=sum_{i<j}a_i a_j(1-(u_i^T u_j)^2)^alpha
    <= 1/2 [(sum_i a_i)^2 - ||sum_i a_i u_i u_i^T||_F^2]
    <= (r-1)/(2r) (sum_i a_i)^2.
```
For alpha>1 the first equality requires each squared correlation 0 or 1, so parallel classes are mutually orthogonal; the second equality requires the weighted frame operator scalar on its span, i.e. equal class weights. Conversely such classes give Z_j=binom(r,j)c^j for every j. This completely classifies all rank-normalized equality cases at alpha=2 and k=1 for 1<alpha<=2. Classification at other ranks for 1<alpha<2 is not claimed here, and is distinct from the now complete ordinary m-normalized rigidity.
