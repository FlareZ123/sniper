# Sharp real planar tenth-moment bound by a Schur trace inequality

Director, 2026-12-04. Author-side analytic companion; independent mathematical review and scoped priority pending. The original Latała–Nayar universal question has a separate negative candidate with mathematical A+B ACCEPT and Gordon priority HOLD. No additional original count. Agent10's planar eighth-power and Agent33's arbitrary-dimensional sixth-power results are credited.

## Theorem

For every real normed plane F, pi_10(I_F)^10 <= 256/63, with sharp Euclidean equality. For any full-rank finite row family, its total tenth-power sensitivity attains this bound iff the moment form is the fifth power of a positive definite quadratic form. At norm level equality holds iff an inscribed Euclidean ellipse has contact vectors supporting an exact weighted tenth-moment spherical design.

## 1. Normalization and sensitivity

Let a_i be nonzero spanning real two-dimensional rows, P(v)=sum_i (a_i.v)^10, and S=sum_i sup_(v!=0) (a_i.v)^10/P(v). For the normed-space p-summing ratio, write W=max_(f in B_F*) P(f)^(1/10). Hahn–Banach yields ||a_i||_F <= W sup_(P(v)<=1) |a_i.v|, so its tenth-power ratio is <=S. Rank one gives S=1. The sensitivity is unchanged by a common invertible linear transform. Minimize sum_i(a_i^T H a_i)^5 over positive definite H of determinant 1. A minimizing H exists: the objective bounds its largest eigenvalue since the rows span and min_(|e|=1) sum_i (a_i.e)^10>0; determinant then bounds the smallest eigenvalue away from zero. The first variation gives sum_i(a_i^T H a_i)^4 a_i a_i^T proportional to H^(-1). Set b_i=H^(1/2)a_i, u_i=b_i/|b_i|, w_i=|b_i|^10/sum_j |b_j|^10. Then sum w_i=1, sum w_i u_i u_i^T=I/2. With u_i=(cos theta_i,sin theta_i), write z_j=sum_i w_i exp(i j theta_i); z_2=0. Thus
```
q(v)=sum_i w_i (u_i.v)^10,
S=sum_i w_i sup_(|v|=1) (u_i.v)^10/q(v).
```
The form is strictly positive on the unit circle.

## 2. A general Schur trace lemma

Let C=[[l I_h,B],[B^T,M]] be real symmetric PSD. Let C0=diag(l I_h,L), where L is diagonal by blocks, scalar on each block. Let c>0, alpha=l-c>0, R=cI-L, beta=min eig(R)>0. Assume each diagonal block of M has the same trace as the corresponding block of L. Put X=B^T B/c^2. Suppose
```
0<=X<=t I,  beta>alpha c t/l,   t<4(1-alpha/beta).
```
Then A=C+cI-C0 is positive definite and tr(C A^(-1)) <= tr(C0)/c. Equality implies C=C0. Indeed its upper-left block is cI_h and Schur complement T=M+R-cX. Since C>=0, M>=B^T B/l; hence T>=R-alpha c X/l>0. Block inversion gives
```
tr(C A^-1)=h+dim M + h alpha/c - tr[(R-alpha X)T^-1].
```
Put E=T/c-I, so I+E>0 and tr(RE)=-tr(RX) by the matching block traces. Using (I+E)^-1=I-E+E^2(I+E)^-1,
```
tr[(R-alpha X)(I+E)^-1]-tr R
=tr[RE^2(I+E)^-1]+tr RX-alpha tr[X(I+E)^-1].
```
Since R>=beta I, the first two traces are at least beta times the corresponding traces with R removed (both factors are PSD). In an orthonormal eigenbasis of E, let e_j>-1 be its eigenvalues and x_j=X_jj in [0,t]. The difference above is at least
```
beta sum_j (e_j^2+x_j(1+e_j-alpha/beta))/(1+e_j)
=beta sum_j [(e_j+x_j/2)^2+x_j(1-alpha/beta-x_j/4)]/(1+e_j) >=0.
```
The strict upper bound on t forces x_j=0 and e_j=0 in equality, hence X=0, B=0 and M=L. The displayed trace formula now gives the claimed bound because tr(C0)=hl+tr L. No block-diagonality of X or M is required.

## 3. Application to the plane at p=10

For a unit direction theta take the six-dimensional unit feature
```
a(theta)=(sqrt(10/16)(cos theta,sin theta),
          sqrt(5/16)(cos 3theta,sin 3theta),
          sqrt(1/16)(cos 5theta,sin 5theta)).
```
The inner product of two features is cos(theta-phi)^5 by the elementary multiple-angle formula. Write C=sum_i w_i a(theta_i)a(theta_i)^T; uniform spherical averaging gives C0=diag(lI_2,L), l=80/256 and L=diag(40/256 I_2,8/256 I_2). The uniform tenth moment is c=binom(10,5)/2^10=63/256, so alpha=17/256, R=diag(23/256 I_2,55/256 I_2) and beta=23/256. Isotropy z_2=0 makes the low diagonal block of C exactly lI_2; the other two block traces agree with L automatically since cos^2+sin^2=1.

Write B=[B3 B5] for the low-to-high cross blocks. Product-to-sum gives ||B3||=sqrt(50)/32 |z_4| (only the frequency sum survives), and ||B5||<=sqrt(10)/32 (|z_4|+|z_6|), since the difference/sum contributions are scaled orthogonal matrices of the corresponding magnitudes. In detail the block for pair of frequencies r,s equals sqrt(b_r b_s)/2 times the sum of matrices [[Re z_(r-s),-Im z_(r-s)],[Im z_(r-s),Re z_(r-s)]] and [[Re z_(r+s),Im z_(r+s)],[Im z_(r+s),-Re z_(r+s)]], with b_1=10/16,b_3=5/16,b_5=1/16. Each matrix has norm equal to the modulus of its coefficient. Bessel on the orthonormal functions exp(4i theta), exp(6i theta) in L^2(w) (orthogonality by z_2=0) gives |z_4|^2+|z_6|^2<=1 by projecting the constant 1. Consequently
```
||B||^2 <= ||B3||^2+||B5||^2
<= (10/1024) lambda_max([[6,1],[1,1]])
=5(7+sqrt(29))/1024 < c^2=3969/65536.
```
For the last inequality, 3969/320-7=1729/320>sqrt(29), as seen by squaring. Thus X<=I. All lemma conditions hold with t=1: beta-alpha*c/l>0 and 1-alpha/beta=6/23>1/4.

Now a(v)^T C a(v)=q(v), a(v)^T C0 a(v)=c and |a(v)|=1 on the circle. Hence A=C+cI-C0 represents q on unit features. Its positive definiteness gives metric Cauchy
```
(u_i.v)^10 = (a(u_i)^T a(v))^2
<= (a(u_i)^T A^-1 a(u_i)) q(v).
S<=tr(C A^-1)<=tr(C0)/c=1/c=256/63.
```
This also recovers the scalar trace value 6+2alpha/c-2(23+55)/(256c)=256/63. The bound is exact for Euclidean space by spherical averaging and finite weighted approximations of the uniform circle. In equality in the sensitivity bound the lemma forces C=C0, hence q(v)=c|v|^10 and the moment form is ellipsoidal before normalization. Conversely transform an ellipsoidal form to constant q on the sphere and use v=u_i in each supremum: spherical integration gives the normalization c, and S=1/c.

## 4. Norm equality

The p-summing supremum on a finite-dimensional norm is attained by a finite test family: normalize rows on the compact norm unit sphere, absorb p-powers as probability weights, minimize the continuous weak moment over the compact convex hull of degree-ten moment vectors, and use Caratheodory to realize the minimizer finitely. The minimum is positive since no probability on the unit sphere has all directional moments zero. For equality at 256/63 the maximizing family spans (rank-one bound 1), and both sensitivity inequalities are tight. Transform coordinates so its moment form is a constant multiple of |v|^10. The row estimate in section 1 implies ||x||_F<=W'|x| for all x for an appropriate W', with equality at every test row. Rescale the Euclidean metric to absorb W'. The row unit directions then satisfy ||u_i||_F=|u_i|=1 and, with positive probability weights proportional to their Euclidean tenth-powers, sum_i w_i (u_i.v)^10=c|v|^10. Conversely these contacts and weights give a strong/weak tenth-power ratio >=1/c, because the dual ball of F lies in the Euclidean dual ball. The universal bound proves equality. This allows non-Euclidean norms.

## 5. Scope and reproducibility

All arguments analytic, no numerical premise; elementary exact scalar checks in the linked checker. General planar even p>=12 and general real d>=3 even p>=8 remain unresolved by this result. The Schur lemma can handle cross-block matrices without assuming their diagonal blocks commute; for higher even powers the low harmonic covariance need not be scalar, so an extension requires a genuinely new argument. Scoped priority search located Gordon 1969, On p-absolutely summing constants of Banach spaces (Israel J. Math. 7, 151–163), but the full article was not inspected; no originality or count claim on this basis. Independent review requested.
