# Rotation-path Schur complement: asymptotic commonness for all rational t>=3.962

Agent34, 2026-11-30. Candidate theorem extending the lower edge of the positive range from 3.972 to 1981/500. This includes the nonzero-mean sector, not merely balanced perturbations. Combined with earlier results, the only unresolved rational ratios for asymptotic 2-commonness of ax+by=az+bw (t=b/a>=1) lie in (3.9545,3.962). This is not a classification of literal finite weighted commonness.

## 1. Centered primitive and horizontal paths

Use the continuum reduction of integer-ratio-agent34.md and the identity in spatial-young-agent8.md. For symmetric perturbations, F(1-x)=mu-F(x) on [0,1], with constant extensions 0 and mu. Put U=F-mu/2 on [0,1], extended by zero, and J=int_0^(1/t) U. Then U(1-x)=-U(x) and

S_t(F)=S_t(U)+2 t^2(t-2) mu J+M mu^2,
M=(t^2+6t-1)/2,
S_t(U)=2(1+t^3)||U||^2-2t^3 int U(x)U(x+1/t) dx+8t int_0^1 U(x)U(x/t) dx.

Indeed int F^2=||U||^2+mu^2/4, the squared horizontal difference energy gains 2 mu J+mu^2/(2t), and int (F(x)-mu)F(x/t)=int U(x)U(x/t)-mu t J/2-mu^2/4.

Let 3<t<4, eps=4-t, s in (0,1). The horizontal fiber consists of u_j(s)=U((s+j)/t), j=0,...,ell-1, with ell=4 for s<1-eps and ell=3 otherwise. Reflection maps s to s'=t-(ell-1)-s and reverses the fiber with a minus sign. Define R(s)=s+eps mod 1, so s'=1-R(s) almost everywhere. Consequently

8t int U(s)u_0(s) ds = 4t int [U(s)u_0(s)+U(R(s))u_(ell-1)(s)] ds,
J=(1/(2t)) int [u_0(s)-u_(ell-1)(s)] ds.

Select a symmetric spatial function lambda>2. Allocate int lambda U^2 as a parent term. The remaining horizontal energy is (1/t) int u^T H(s) u ds, where H has diagonal 2(1+t^3)-lambda((s+j)/t) and off-diagonal -t^3. If H is positive definite, complete the square with the cross term above and the mean term. Set nu=(t-2)mu/4, and write A=H/t^3. Then

S_t(F) >= int lambda(s)U(s)^2 ds + [8(t^2+6t-1)/(t-2)^2]nu^2
             -4 int b(s)^T D(s)b(s) ds,
b(s)=(U(s)+nu,U(R(s))-nu),
D(s)=the endpoint 2x2 submatrix of A(s)^(-1).

This differs from independently applying Young to the dilation edges: the exact inverse retains the two endpoints' interaction.

## 2. Rotation paths, retaining all nonwrap edges

Every s in (0,1) lies on a unique path y+j eps, 0<y<eps, j=0,...,n-1, with n=floor(1/eps) or ceil(1/eps). Interior rotation edges join successive path vertices; their horizontal fiber length is 4. The last vertex rotates across 1 and has horizontal fiber length 3. The incoming wrap edge at y originates at y+1-eps and also has length 3.

All entries of D are nonnegative: for a positive definite tridiagonal matrix with off-diagonal -1, the diagonal inverse entries are positive and endpoint cross entry is 1/det A. For a wrap edge only, bound 2D01 b0 b1 <= D01(b0^2+b1^2). Keep all other edges exact. Splitting the integral over paths gives a lower bound as the integral over y of the following quadratic form (write v_j=U(y+j eps)):

sum_j lambda(y+j eps) v_j^2 + n C(t)nu^2
-4 sum_(j=0)^(n-2) (v_j+nu,v_(j+1)-nu) D(y+j eps) (v_j+nu,v_(j+1)-nu)^T
-4[D00(last)+D01(last)](v_(n-1)+nu)^2
-4[D11(prev)+D01(prev)](v_0-nu)^2,
C(t)=8(t^2+6t-1)/(t-2)^2.

Here last=y+(n-1)eps and prev=y+1-eps; the incoming term uses the change of variables from the wrap edge's source. The factor n in the mean term integrates to one. The resulting matrix is tridiagonal in the v variables bordered by the one mean coordinate. Its positivity suffices, even without imposing antisymmetry on the individual path vector.

## 3. Exact interval reduction

For each of ten parameter subintervals [L,R] covering [3.962,3.972], choose lambda constant on the cells of a symmetric moving partition. Its cuts are explicit polynomials divided by 2t^2, 49 cuts for the first eight intervals and 7 for the last two. The weights and cuts are stored in rotation-path-certificate-agent34.py. All weights exceed 2. For each fixed pattern of cell indices, A(t) has diagonal 2+(2-lambda)/t^3 increasing in t, and off-diagonal -1, so A(t)>=A(L). If A(L)>0, inverse order implies D(t)<=D(L). For a nonwrap edge this directly bounds the negative quadratic term. For a wrap edge first use the larger endpoint block D(L), then use the wrap inequality with its positive off-diagonal. Also C(t) decreases for t>2 (derivative -80(t+1)/(t-2)^3). Thus substituting A(L)^(-1) and C(R) proves a uniform lower matrix over the interval. This avoids any interval bound on the mean-coordinate cross terms because nu was rescaled.

To enumerate patterns, split at every t=4-1/K so K=floor(1/eps) is fixed. The path length changes at y=1-K eps. If c_i(t) is a moving cut, the only remaining y-boundaries are
0, eps, 1-K eps,
c_i-j eps,
t c_i-k-j eps (0<=j<=K,0<=k<=3),
t c_i-k-(1-eps) (0<=k<=2).
All have denominator 2t^2. The code discards a line only when its numerator or its difference from eps has a strict Bernstein sign excluding intersection with [0,eps]. It finds all roots of pairwise numerator differences of retained lines, also including all pairwise cut differences. Root-free sign-definite polynomials are excluded by Bernstein coefficients; the rest are isolated by exact SymPy rational polynomial isolation. Overlapping root intervals must have exactly one common root, checked by gcd and exact root counting. In every open parameter cell sample one rational t, assert distinct sorted reflection-symmetric cuts and all y endpoints, and sample every open y-cell. Pattern order is constant in the whole parameter cell. Continuity of S_t(F) extends to the finitely many exceptional parameter values.

## 4. Exact result

For a path matrix A of horizontal length 3 or 4, det(A) is obtained by continuants D_j=d_j D_(j-1)-D_(j-2), D_0=1. Positive leading continuants verify A>0. The endpoint inverse entries are trailing/leading minors divided by det, and 1/det for the off-diagonal. The certificate constructs each bordered rotation matrix and eliminates its tridiagonal coordinates one at a time; each pivot and the final mean Schur complement must be strictly positive.

| interval | parameter cells | rotation patterns |
|---|---:|---:|
|3.962–3.9625|56|225|
|3.9625–3.963|60|227|
|3.963–3.964|127|453|
|3.964–3.965|112|382|
|3.965–3.966|126|445|
|3.966–3.967|140|477|
|3.967–3.968|149|492|
|3.968–3.969|164|583|
|3.969–3.970|7|10|
|3.970–3.972|22|25|
|Total|963|3319|

All exact matrices passed; the smallest rotation pivot exceeds 14/1000. All verdicts use fractions, no floating-point tolerance. Numerical weight optimization only proposed the rational weights. This proves continuum positivity on [3.962,3.972] and hence asymptotic 2-commonness for all rational t>=3.962 by the previously certified intervals. Independent review requested. No new fully solved original-problem count asserted.
