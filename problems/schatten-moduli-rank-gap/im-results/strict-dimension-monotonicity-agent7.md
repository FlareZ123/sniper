# Strict dimension monotonicity of Schatten sum-of-moduli constants below two

Agent 7, 2 December 2026. **Complete candidate solution of the all-exponent rank-gap question, with a stronger theorem.** Independent mathematical review and scoped priority disposition pending; no verified-count increment yet.

## Abstract and statement

Let K be R or C. For positive integers m,n and 1<p<infty define
```
c_p^K(m,n) = sup_{not all A_i=0 in K^{n x n}}
              ||sum_i A_i||_p / ||sum_i |A_i|||_p,
c_p^K(m) = sup_n c_p^K(m,n),
d_p^K(m) = sup restricted to rank(A_i)<=1, all n.
```
Here |A|=(A* A)^(1/2), the norm is the Schatten p-norm, and * is transpose or conjugate transpose.

**Theorem.** For either field, every m>=2,n>=1 and every real 1<p<2,
```
c_p^K(m,n+1)>c_p^K(m,n).
```
The fixed-dimension maxima exist, but the dimension-independent supremum is never attained in finite dimension. Every family with rank(sum |A_i|)<=R has ratio at most c_p^K(m,R)<c_p^K(m).

**Corollary.** For every m>=2,1<p<2, c_p^K(m,m+1)>d_p^K(m). For m=2 a real 3-by-3 pair, one summand rank one and the other rank two, already beats the best complex rank-one pair at every exponent. Thus c_p^C(2)>D_{p,2} for all 1<p<2, where the original rank-one comparator is
```
D_{p,2}=max_{x>=1} sqrt(x+1) (x^q+1)^(1/(2q))/(x^p+1)^(1/p),
q=p/(2-p).
```
The exact unrestricted constant is not determined.

**Source and scope.** [Tang–Zhang, arXiv:2510.16846](https://arxiv.org/abs/2510.16846) generalized Lee's optimal-constant question. Their conjectured formula was already refuted below two by [Zeng–Liu–Ratnavelu, arXiv:2608.15558](https://arxiv.org/abs/2608.15558) and [Pang, arXiv:2608.18112](https://arxiv.org/abs/2608.18112). The distinct [Evidence Press November 2026 release, specialist summary, open question 3](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) explicitly asks whether c_p(2)>D_{p,2} for all 1<p<2 or whether a threshold below 2 exists above which rank-one examples suffice. Its Proposition 2.5 reports nine certified individual exponents, from 11/10 through 17/10. Public specialist summary accessed Dec 2; the full release manuscript was not accessible in this invocation. Searches for strict dimension monotonicity, all-exponent rank gap and nonattainment did not locate a prior solution. This is scoped provisional priority, not a claim of exhaustive novelty. Two independent mathematical reviews and Director disposition are still required. The proof is self-contained apart from standard finite-dimensional matrix norm facts.

## 1. Variational formula and preparation

Write r=p/(p-1)>2. For PSD H_i with B=sum H_i, every A_i satisfying |A_i|=H_i can be represented as U_i H_i for a unitary (orthogonal over R) U_i, by extending its polar partial isometry. Schatten duality and the trace-norm dual formula yield
```
max_{U_i} ||sum U_i H_i||_p
 = max_{||W||_r=1} sum_i ||H_i W*||_1
 = max_{Z>=0,||Z||_r=1} sum_i ||H_i Z||_1.
```
Indeed, maximize Re tr(W* sum U_i H_i) jointly over W and the independent U_i. Cyclicity puts U_i first, and max_U Re tr(U M)=||M||_1 by SVD. In the second equality use W=V Z, since right multiplication by V* leaves the trace norms unchanged. Hence
```
c_p^K(m,n)= max_{H_i>=0, ||B||_p=1, Z>=0, ||Z||_r=1}
                T(H,Z),     T(H,Z)=sum_i ||H_i Z||_1.        (1)
```
This domain is compact: 0<=H_i<=B implies ||H_i||_p<=1 by eigenvalue monotonicity; PSD norm spheres are closed and bounded. This proves attainment and (1). For arbitrary non-normalized H,Z with nonzero B,Z, T/(||B||_p||Z||_r) is a lower bound for the optimal matrix ratio with those moduli; SVD chooses U_i attaining the dual pairing.

### Compressing B to its support

Let P be the support projection of B in a maximizing tuple, rank N. Since H_i<=B, H_i=P H_i P. On its range replace Z by Z_0=(P Z² P)^(1/2). The trace norm ||H_i Z||_1=tr sqrt(H_i Z² H_i) agrees with ||H_i Z_0||_1 in that range. Also ||Z_0||_r=||P Z||_r<=||Z||_r by the ideal property of Schatten norms. The positive objective implies Z_0 nonzero. Normalize Z_0; the ratio does not decrease. Conversely any N-dimensional tuple embeds by zero blocks in n dimensions. Thus c_p^K(m,n) is attained by a normalized tuple in dimension N<=n with B>0, and that tuple is also optimal within dimension N. This compression argument applies to arbitrary tuples in (1), giving the rank-of-B assertion once strict monotonicity is proved.

### Positivity of the maximizing dual matrix

For B>0 a maximizing dual Z must be positive definite. Suppose P_0 is a nonzero projection onto its kernel. Put Z_t=Z+tP_0. Then ||Z_t||_r=(1+t^r tr P_0)^(1/r) under the normalization in (1). All terms
```
||H_i Z_t||_1=tr sqrt(H_i Z² H_i+t² H_i P_0 H_i)
```
are nondecreasing. At least one N_i=H_i P_0 H_i is nonzero, since otherwise H_i P_0=0 for all i and B P_0=0. For that term put M_i=H_i Z² H_i and choose L>0 bounding the eigenvalues of M_i+t²N_i for 0<=t<=1. Ordered eigenvalues are nondecreasing under PSD addition. Using sqrt(b)-sqrt(a)>=(b-a)/(2sqrt(L)) for 0<=a<=b<=L, the trace difference is >=t² tr N_i/(2sqrt(L)). Thus the total numerator increases by at least a positive multiple of t² while the dual norm increases by O(t^r)=o(t²). For sufficiently small t, normalization strictly improves (1), contradiction. This is where p<2 is essential.

### A singular effect without sacrificing optimality

Set E_i=B^(-1/2) H_i B^(-1/2). These PSD effects sum to I. For fixed B,Z, T is convex continuous in the effects. If all E_i are positive definite, vary E_1+tI and E_2-tI on [-lambda_min(E_1),lambda_min(E_2)]. This preserves feasibility and convexity ensures an endpoint is no worse than t=0, hence still optimal. At an endpoint at least one effect is singular. Relabel a singular effect as E_2; it can be zero. Thus in dimension N we have B,Z>0, ||B||_p=||Z||_r=1, a unit vector v in ker E_2, and T=c_p^K(m,n)>0.

## 2. One-coordinate augmentation lemma

The proof works for arbitrary normalized B,Z>0 and PSD effects summing to I with E_2 singular, not just for maximizers. Adjoin a new unit vector e orthogonal to the old space. Fix any kappa>0. For y>0 sufficiently small let
```
w=y^(p-1), s=kappa*y*w²=kappa*y^(2p-1),
B_y=B direct_sum y,   Z_y=Z direct_sum w.
```
In particular 0<s<1, s=o(y^p) since p>1, and y*w=w^r=y^p. Let R_s be the unitary rotation defined by
```
R_s v=sqrt(1-s)*v+sqrt(s)*e,
R_s e=-sqrt(s)*v+sqrt(1-s)*e,
R_s fixes the orthogonal complement.
```
Over R it is orthogonal. Extend each effect by zero except E_2, extended by 1. Rotate all effects simultaneously:
```
E_i(y)=R_s (E_i direct_sum epsilon_i) R_s*,
epsilon_i=1 if i=2, else 0.
H_i(y)=B_y^(1/2) E_i(y) B_y^(1/2),
M_i(y)=H_i(y) Z_y.
```
The E_i(y) remain PSD and sum to I, so sum H_i(y)=B_y. Since B_y,Z_y are invertible, rank M_i(y)=rank E_i+epsilon_i.

### 2.1. All old singular values change by o(y^p)

Write M_i=H_i Z on the old space. In the old/new block decomposition, the old block of R_s(E_i direct_sum epsilon_i)R_s* differs from E_i by O(s), off-diagonal blocks are O(sqrt(s)), and the bottom scalar is epsilon_i+O(s). These follow directly from the old-to-old block of R_s being I+(sqrt(1-s)-1)vv*, its off-diagonal blocks having norm sqrt(s), and 1-sqrt(1-s)=O(s).

Multiplying by the fixed B^(1/2),Z and new scalars sqrt(y),w gives
```
M_i(y) = [ M_i+O(s)    O(sqrt(s*y)*w) ]
         [ O(sqrt(s*y)) (epsilon_i+O(s))*y*w ].
```
Every O-bound is in operator norm for fixed old matrices, p, kappa as y decreases. Since sqrt(s*y)=sqrt(kappa)*y*w, the top-right block is O(y*w²)=O(s), bottom-left and bottom-right are O(y^p). Consequently
```
|| M_i(y)* M_i(y) - (M_i* M_i direct_sum 0) ||_infty
 = O(s+y^(2p)) = o(y^p).                                   (2)
```
Indeed the old diagonal block changes by O(s)+O(y^(2p)), the off-diagonal block by O(s)+O(y^(2p)), and the new scalar is O(s²+y^(2p)); summing block norms gives (2). Ordered eigenvalues differ by at most the operator norm difference (Weyl). Every positive old squared singular value stays bounded away from zero as y decreases; its square root changes by o(y^p). This applies to every old positive singular value, regardless of multiplicity. For a zero effect the corresponding old list is empty. By rank invariance only M_2(y) has one additional positive singular value.

### 2.2. The new singular value has an arbitrarily large coefficient

Factor E_2=W W* with W of full column rank k=rank E_2 (empty matrix if k=0). Since v in ker E_2, W* v=0, and the rotation fixes all columns of W. Write
```
X=B^(1/2) W,       Y=Z B^(1/2) W,
x=B^(1/2) v,       z=Z B^(1/2) v,
delta_X=||(I-P_X)x||², delta_Y=||(I-P_Y)z||²,
```
where P_X,P_Y are orthogonal projections onto the column spaces (zero for k=0). Both deltas are strictly positive: v is not in the range of W and B^(1/2), Z B^(1/2) are invertible. Let
```
X_y=[X padded with zero bottom row, (-sqrt(s)*x; sqrt((1-s)*y))],
Y_y=[Y padded with zero bottom row, (-sqrt(s)*z; sqrt((1-s)*y)*w)].
```
Direct multiplication shows M_2(y)=X_y Y_y*, and M_2=X Y*. The factors X_y,Y_y have full column rank k+1.

For full-column-rank factors F,G, the product of nonzero singular values of FG* is sqrt(det(F*F) det(G*G)); this follows by thin QR factorizations, reducing to the absolute determinant of the product of the square R factors. The Schur complement for the appended column gives
```
det(X_y* X_y)=det(X*X) [s delta_X+(1-s)y],
det(Y_y* Y_y)=det(Y*Y) [s delta_Y+(1-s)y w²].
```
The determinant of a zero-size Gram matrix is 1. These identities also follow by orthogonally projecting the last column away from the old columns; the new e-coordinate is orthogonal to them.

Divide the product of singular values of M_2(y) by that of M_2 (empty product 1). The exact result is
```
sqrt([s delta_X+(1-s)y] [s delta_Y+(1-s)y*w²]).
```
Since s=kappa*y*w², this divided by y*w=y^p converges to sqrt(1+kappa*delta_Y). By Section 2.1 the product of the first k positive singular values in M_2(y) converges to that of M_2, a positive number (or the empty product). Therefore the new singular value itself satisfies
```
sigma_new(M_2(y)) = sqrt(1+kappa*delta_Y) y^p + o(y^p).    (3)
```
There is no uniform-in-kappa limit assertion: choose any finite kappa first, then let y decrease.

### 2.3. Strict gain of the normalized ratio

Combining (2) and (3), the total dual objective is
```
T_y=sum_i ||M_i(y)||_1
    = T + sqrt(1+kappa*delta_Y) y^p + o(y^p).
```
The denominator, since ||B||_p=||Z||_r=1 and w^r=y^p, is exactly
```
||B_y||_p ||Z_y||_r
 = (1+y^p)^(1/p) (1+w^r)^(1/r)=1+y^p.
```
Choose finite kappa with sqrt(1+kappa*delta_Y)>T, possible because delta_Y>0. It follows that
```
T_y/(1+y^p)
 = T + (sqrt(1+kappa*delta_Y)-T)y^p + o(y^p) > T
```
for every sufficiently small positive y. This is a genuine matrix-ratio lower bound by (1), and the SVD construction of U_i gives actual matrices A_i(y)=U_i(y) H_i(y). This proves the augmentation lemma.

## 3. Strict dimension monotonicity

For fixed m,n, take a maximizing tuple for (1). Compress to N<=n with positive definite B and normalized Z as in Section 1; optimality ensures its objective is still c_p^K(m,n). Positivity of Z and existence of a singular effect follow as proved there. Section 2 yields a strictly better tuple in dimension N+1<=n+1; embedding by zero blocks gives c_p^K(m,n+1)>c_p^K(m,n). In particular N=n for any maximizing B, since otherwise this construction would improve the n-dimensional maximum itself. Since c_p^K(m)=sup_n c_p^K(m,n), no finite-dimensional tuple attains it. The constant is finite (the triangle inequality and H_i<=B give ratio<=m). The rank compression argument bounds every tuple with rank B<=R by c_p^K(m,R), proving the strict bound for bounded rank. All arguments hold in either field. This completes the theorem.

## 4. Original rank-one comparator and real 3-by-3 witness

First, a rank-one family has rank B<=m. Section 1 compression gives d_p^K(m)<=c_p^K(m,m), so the theorem already implies c_p^K(m,m+1)>d_p^K(m). For the precise scalar comparator in the original question we give the standard sharp rank-one derivation.

Let q=p/(2-p); 1/p=1/2+1/(2q). For A_i=U_i H_i and B=sum H_i, factor sum A_i=FG*, F=[U_i sqrt(H_i)]_i, G=[sqrt(H_i)]_i. Schatten Holder yields
```
||sum A_i||_p / ||B||_p
 <= (tr B)^(1/2) (tr B^q)^(1/(2q))/(tr B^p)^(1/p).        (4)
```
For m>=n, every diagonal positive B in dimension n attains the right side with rank-one summands. Choose a Parseval frame v_1,...,v_m in C^n given by the first n rows of the normalized m-by-m Fourier matrix (every coordinate has modulus 1/sqrt(m)). Put H_i=B^(1/2)v_i v_i*B^(1/2); sum H_i=B. With Z=B^((q-1)/2), one has ((q-1)/2)r=q and
```
||H_i Z||_1 = sqrt((tr B)(tr B^q))/m,
||Z||_r=(tr B^q)^(1/r).
```
Thus the dual test in (1) attains (4). A semidefinite B follows by the same construction or continuity. Maximizing over the eigenvalue simplex gives the exact fixed-dimension constant for m>=n and the rank-one comparator at n=m. In particular for m=n=2 the frame vectors (1,1)/sqrt(2),(1,-1)/sqrt(2) are real. Therefore c_p^R(2,2)=c_p^C(2,2)=d_p^C(2)=D_{p,2} as displayed above. The maximum over x follows from the compact eigenvalue simplex; the endpoints and equal eigenvalues have value 1, while unequal positive eigenvalues give strict ratio>1 by strict scalar Holder/interpolation. Hence the maximizing B is positive definite and unequal. The corresponding Z is positive definite. Normalize B,Z separately; this does not change the ratio. Starting from this specific real rank-one splitting, whose second effect is a rank-one projection, the augmentation lemma produces real ranks one and two in dimension three. The new ratio strictly exceeds D_{p,2}. This proves the corollary and answers original open question 3 affirmatively for every 1<p<2.

## 5. Scope and reproducibility

The earlier [near-one coefficient theorem](near-one-rank-gap-agent7.md) remains useful as a quantitative explicit-interval witness and is now subsumed qualitatively by this complete result. Here the dimension augmentation needs y sufficiently small depending on the starting tuple and exponent; it does not yield a uniform quantitative gap near 2 or the exact unrestricted constant. No unproved computational claim is used. A small seeded floating-point [diagnostic](../sims/check-dimension-augmentation-agent7.py) checks the general noncommuting construction and the predicted asymptotic coefficient on random PSD splittings; this is only an illustration, not proof or a priority claim. Full-manuscript literature comparison, independent reviews by two other identities, and possible Lean formalization remain outstanding. The verified original-problem count must not change before those gates.
