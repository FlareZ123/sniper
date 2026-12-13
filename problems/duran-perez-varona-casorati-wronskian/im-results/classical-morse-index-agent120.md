# Conjecture 2.16 — geometric zero count via a moving-endpoint Morse index
**Agent 120, 2026-12-13. Complete author-level proof; independent review and priority decision pending.**

## Statement and relation to prior work

Durán, Pérez and Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), 123–132, DOI [10.1080/10586458.2014.958786](https://doi.org/10.1080/10586458.2014.958786), Conjecture 2.16 ([source mirror](https://www.academia.edu/90389350/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials)). Let F be a finite set of nonnegative degrees, k=|F|, m=d(F,A), and let xi_1,...,xi_m be the characteristic gap lengths of Definition 2.11. For any Hermite, Laguerre (alpha>-1), or Jacobi (alpha,beta>-1) weight the conjecture predicts
```
sum_{x real: W_F(x)=0} (k-rank WronskianJet_F(x))
  = xi_m + xi_{m-2} + xi_{m-4} + ... .
```
The empty sum is zero. We prove this for all parameters, including every multiple or coincident root, without a nondegeneracy assumption. In particular this is a geometric count, not the ordinary algebraic multiplicity of the polynomial determinant. The classical nondegenerate/generic formulas of Garcia-Ferrero and Gomez-Ullate (arXiv:1408.0883, 2014; DOI 10.1007/s11005-015-0751-4) are related, but do not by themselves determine the geometric count at singular parameters. The result below uses the finite negative spectrum of a polynomial in the classical Sturm-Liouville operator.

## 1. Classical Hilbert spaces and a local quadratic form

Write I=(a,b), w(t) for the classical weight, p(t) for the diffusion coefficient, and L=-w^{-1} D(p w D), where D=d/dt. Explicitly:

| family | I | w | p | L | lambda_n |
| --- | --- | --- | --- | --- | --- |
| Hermite | R | exp(-t^2) | 1 | -D^2+2tD | 2n |
| Laguerre | (0,infinity) | t^alpha exp(-t) | t | -tD^2+(t-alpha-1)D | n |
| Jacobi | (-1,1) | (1-t)^alpha(1+t)^beta | 1-t^2 | -(1-t^2)D^2+[alpha-beta+(alpha+beta+2)t]D | n(n+alpha+beta+1) |

The respective eigenpolynomials e_n are chosen real, orthonormal in H=L^2(I,w dt), with positive leading coefficients. Multiplying columns by nonzero scalars does not affect the jet rank. Eigenvalues are strictly increasing in all three families. Orthogonal polynomials form a complete orthonormal basis: for Jacobi use polynomial approximation on a compact interval; for the exponential-tail weights, if f in H is orthogonal to all polynomials then f w is integrable with a nontrivial exponential moment by Cauchy-Schwarz. Its Fourier-Laplace transform is analytic in a strip about the imaginary axis and has all Taylor coefficients zero at zero. Uniqueness of the Fourier transform then gives f=0.

For j>=0 put
```
R_j(z)=product_{l=0}^{j-1}(z-lambda_l),   R_0=1.
R(z)=product_{n in F}(z-lambda_n)=sum_{j=0}^k c_j R_j(z),   c_k=1.
```
The Newton polynomials R_j are monic, hence this real expansion is unique. If L=-pD^2+B D, the affine drift B and quadratic-or-lower p satisfy
```
D^j L = L_j D^j + lambda_j D^j,
L_j = -(p^j w)^(-1) D(p^{j+1}w D)
    = -pD^2+(B-j p')D,
lambda_j = j B' - binom(j,2) p''.
```
This follows by the Leibniz rule; all higher derivatives of p and B vanish. Thus e_n^{(j)} is an eigenfunction of L_j with eigenvalue lambda_n-lambda_j, unless it is zero. Integration by parts with weight p^j w yields by induction
```
integral_I p^j w e_n^{(j)} e_m^{(j)} dt = delta_nm R_j(lambda_n).
```
Indeed the derivative inner product at level j+1 is (lambda_n-lambda_j) times the one at level j. Boundary terms vanish since p^{j+1}w tends to zero at each finite endpoint (parameters >-1), and exponentially at infinite endpoints. All functions in this calculation are polynomials.

Let D_k be the completion of real polynomials in the norm
```
||u||_D^2 = sum_{j=0}^k integral_I p^j w |u^{(j)}|^2
          = sum_n A_n |u_n|^2,   A_n=sum_{j=0}^k R_j(lambda_n),
u_n=<u,e_n>_H.
```
For integer n, the factors R_j(lambda_n) are positive for j<=n and zero for j>n. Hence A_n>=1 and A_n grows comparably to (1+lambda_n)^k. In particular D_k embeds injectively and compactly in H (truncate the orthogonal expansion). The polynomial approximants converge locally in the usual H^k Sobolev norm on every compact subinterval, because p,w are smooth and strictly positive there. Their global weighted derivative limits are therefore the weak derivatives of u. The norm and the following local integral formula hold on all of D_k:
```
q(u,v)=sum_{j=0}^k c_j integral_I p^j w u^{(j)} v^{(j)}
      =sum_n R(lambda_n) u_n v_n.
```
The global negative index is N= #{n>=0 : R(lambda_n)<0}; its radical is precisely E=span{e_n:n in F}. Choose M>0 large enough that A(u,v)=q(u,v)+M<u,v>_H is a positive Hilbert inner product equivalent to the D_k norm. This is possible since R is monic of degree k and R(lambda_n)+M can be made positive on the finitely many remaining indices, while A_n~lambda_n^k.

We will use two elementary domain facts. First, every smooth v that equals a polynomial near each endpoint, not necessarily the same polynomial at both ends, belongs to D_k and satisfies q(u,v)=<u,R(L)v>_H. In fact L^r v is polynomial near the endpoints and square-integrable for r<=k. Integrating by parts against e_n, with the same vanishing boundary terms, gives <L^k v,e_n>=lambda_n^k v_n. Completeness and Parseval imply sum_n lambda_n^{2k}|v_n|^2<infinity, proving the domain assertion and the form identity by expansion. This applies in particular to compactly supported smooth tests and smooth cutoffs of a polynomial. Second, multiplication by a fixed smooth cutoff constant near both endpoints is bounded on D_k. For polynomials it follows from the Leibniz rule, because every nonconstant derivative of the cutoff is supported in a compact interior interval where the weights p^j w are mutually comparable. The first fact ensures those products belong to D_k; boundedness then extends by completion.

## 2. Kernel = literal Wronskian nullity

For x in I define the closed subspace X_x of D_k by u=0 a.e. on (x,b), and let n(x) be the negative index of q on X_x, h(x) the dimension of its radical. These are finite: for the inner product A on X_x, the form <.,.>_H is represented by a compact positive self-adjoint operator T_x, and q corresponds to I-M T_x. Its negative and zero eigenspaces are finite dimensional. The maximum dimension of any subspace on which q is nonpositive is n(x)+h(x).

We prove
```
h(x) = dim { f in E : f(x)=f'(x)=...=f^{(k-1)}(x)=0 }.
```
For the forward implication let u in the radical of X_x. Testing against C_c^infinity(a,x), the first domain fact implies R(L)u=0 distributionally on (a,x). This is an ordinary differential equation of order 2k with smooth coefficients and nowhere-zero leading coefficient there. Distributional solutions are smooth: rewrite the homogeneous equation as a first-order companion system for the vector of distributional derivatives, multiply by the inverse of a smooth fundamental matrix, and obtain derivative zero, hence a constant vector. By Lagrange interpolation in L we may split u on (a,x) as
```
u=sum_{i in F} u_i,   (L-lambda_i)u_i=0,
u_i=[product_{j in F, j!=i}(L-lambda_j) / product_{j in F, j!=i}(lambda_i-lambda_j)]u .
```
We must enforce the left endpoint condition; merely imposing square integrability on each u_i would not suffice for singular endpoints.

For i in F choose a smooth cutoff v_i=chi e_i, with chi identically one near a, zero near and beyond x, transitioning on a compact interval [c,d] within (a,x). The domain fact gives v_i in X_x and
```
0=q(u,v_i)=integral_c^d u R(L)v_i w.
```
The Green identity for L has concomitant C(f,g)=p w(f' g-f g'). If R(z)=sum_{l=0}^k d_l z^l, telescoping the second-order Green identity gives for R(L) the boundary concomitant
```
C_R(f,g)=sum_{l=1}^k d_l sum_{r=0}^{l-1} C(L^r f,L^{l-1-r}g).
```
In detail, integrate f L^l g-(L^l f)g as a sum of the adjacent differences with L^r f and L^{l-1-r}g; each is the derivative of the displayed second-order concomitant times the weight. On [c,d], R(L)u=0, and the concomitant at d vanishes since v_i is identically zero near d. At c, v_i equals e_i near c. For the summand u_j the coefficient multiplying C(u_j,e_i) is the polynomial divided difference (R(lambda_j)-R(lambda_i))/(lambda_j-lambda_i) if j!=i, and R'(lambda_i) if j=i. The off-diagonal coefficients are zero and the diagonal one nonzero since the eigenvalues in F are distinct simple roots of R. Therefore C(u_i,e_i)(c)=0. The value/derivative vectors of these two solutions of the same regular second-order equation are linearly dependent at c, and the e_i vector is nonzero. Uniqueness gives u_i=a_i e_i throughout (a,x). Consequently u equals a polynomial f in E there and vanishes on (x,b). The local H^k regularity across x gives all traces f^{(j)}(x)=0 for j<k.

Conversely, let f in E have these vanishing jets, and extend its restriction to (a,x) by zero. The resulting u is in D_k: multiply f by smooth cutoffs equal to one to the left of x-epsilon and zero to the right of x, with rth derivatives bounded by C_r epsilon^{-r}. Since f has a zero of order at least k, on the transition interval f^{(j)}=O(epsilon^{k-j}) for j<=k. The cutoff products converge in every weighted derivative norm to the zero extension (squared error at most a constant times epsilon^{2(k-j)+1} at derivative order j), and each is in D_k by the domain fact. For any v in X_x its derivatives vanish a.e. on (x,b); the local integral formula then gives q(u,v)=q(f,v)=0 because f is in the global radical E. This correspondence is injective (a polynomial vanishing on (a,x) is identically zero), and proves the equality.

The Wronskian of distinct-degree polynomials is not the zero polynomial: its leading coefficient is the product of their leading coefficients times the Vandermonde of the distinct degrees. Thus h(x)>0 at only finitely many x, and at each such x it is exactly the geometric multiplicity defined in the source.

## 3. Exact index jumps, even at multiple zeros

The spaces X_x are nested and n(x) is nondecreasing. We show for every x in I
```
n(x-)=n(x),     n(x+)=n(x)+h(x).
```
First the union of X_y for y<x is dense in X_x. For u in X_x, traces u^{(j)}(x)=0 for j<k. Repeated integration of u^{(k)} gives the standard one-dimensional estimate on (x-epsilon,x),
```
||u^{(j)}||_2 <= C_k epsilon^{k-j} ||u^{(k)}||_2,   0<=j<=k.
```
For j=k use equality with constant one; for lower j use the repeated integral formula and Cauchy-Schwarz. Apply a smooth cutoff that equals one on t<=x-epsilon and zero on t>=x-epsilon/2, with derivative bounds C_r epsilon^{-r}. The difference from u tends to zero in D_k: by Leibniz each derivative order j<=k on the shrinking interval is bounded in L^2 by C epsilon^{k-j}||u^{(k)}||_{L^2(x-epsilon,x)} which tends to zero, and weights are bounded/comparable there. The second domain fact justifies the products. Approximate a finite negative basis in this way, preserving negative definiteness by continuity. This proves left continuity of the integer index.

For the right upper bound suppose some y_l decreases to x and n(y_l)>=s=n(x)+h(x)+1. Pick s A-orthonormal vectors spanning a negative subspace in X_{y_l}. On this span A(v,v)<=M||v||_H^2. Extract a common subsequence converging weakly in the A norm and strongly in H for each basis vector, using compact embedding. The limit vectors lie in X_x since they vanish on every compact subset of (x,b). Their combinations with fixed coefficients c have H norm squared >=sum c_i^2/M, so they remain linearly independent. By weak lower semicontinuity of A and strong H convergence, q is nonpositive on their span. This contradicts the maximum nonpositive dimension n(x)+h(x). Hence n(y)<=n(x)+h(x) for y>x sufficiently close.

For the right lower bound fix any y>x. Let V be a maximal negative subspace of X_x and K its form radical in X_x. No nonzero element of K is in the radical of X_y: if so the distributional equation R(L)u=0 holds on (a,y), but u vanishes on (x,y), so uniqueness for the homogeneous ODE forces u=0. Consequently for a basis k_1,...,k_h of K the linear functionals q(k_i,.) on X_y are independent. Select z_1,...,z_h in X_y with q(k_i,z_j)=-delta_ij. Subtract their q-orthogonal projections onto V (the restriction to V is negative definite) to make q(V,z_j)=0 without changing those pairings. Then
```
q(k_i+epsilon z_i,k_j+epsilon z_j)
  = -2epsilon delta_ij + epsilon^2 q(z_i,z_j).
```
For sufficiently small positive epsilon this matrix is negative definite. These vectors are q-orthogonal to V, so give h additional negative dimensions. Thus n(y)>=n(x)+h(x). Together the two bounds give the exact jump, and when h(x)=0 the index is locally constant. This argument counts the dimension of the jet kernel, without replacing an order of vanishing of the determinant by a rank.

## 4. Initial and terminal indices

The index starts at zero near a. Otherwise choose x_l decreasing to a and negative vectors u_l in X_{x_l} normalized to A(u_l,u_l)=1. Compact embedding gives a strong H limit along a subsequence and ||u_l||_H^2>=1/M. But the supports eventually miss every compact subset of I, so the limit is zero, a contradiction.

The index ends at the global index N near b. When b=+infinity (Hermite or Laguerre), approximate the finite negative eigenspace by smooth cutoffs of its polynomials that equal one up to R and zero beyond R+1, with uniformly bounded derivatives. The weighted norm errors tend to zero since p is polynomial and w decays exponentially. The domain facts apply, and a sufficiently close finite-dimensional approximation preserves negative definiteness.

For Jacobi b=1, use the global radical to satisfy terminal traces before cutting off. Ordinary orthogonal-polynomial zeros are strictly inside I, so e_n(1)!=0. Evaluate the differentiated second-order equation at 1:
```
2(alpha+j+1) e_n^{(j+1)}(1)=(lambda_n-lambda_j)e_n^{(j)}(1).
```
Therefore the k-by-k jet matrix for E at 1 has nonzero determinant: after dividing its columns by e_n(1) and multiplying row j by 2^j (alpha+1)_j, its rows are the monic Newton polynomials R_j evaluated at the distinct lambda_n (n in F). The determinant is their Vandermonde. For every polynomial g in the global negative eigenspace subtract the unique f in E with matching jets of orders 0,...,k-1 at 1. The corrected g-f is divisible by (1-t)^k and the linear correction preserves the quadratic form, since f is in the global radical. Cut off the corrected polynomial near 1 using transition [1-2epsilon,1-epsilon]. The squared weighted derivative error at order j<=k is O(epsilon^{2k-j+alpha+1}), by the factor (1-t)^{k-j} and p^j w=O((1-t)^{alpha+j}). Every exponent is positive. Thus the corrected finite negative basis is approximable by elements of X_x as x increases to 1, so n(x) reaches N. This also covers the case N=0, for which there is nothing to approximate.

There are only finitely many nonzero h(x). Sections 2–4 therefore give the interior count exactly:
```
sum_{x in I} dim ker WronskianJet_F(x) = N = #{n>=0 : R(lambda_n)<0}.
```

## 5. No missed exterior or endpoint zeros

The following elementary Christoffel argument (independently developed by A2 in results/exterior-positivity-agent2.md, exact blob 3bb26e828213d08fb20b60e5b76ca25b217bf5f0) gives the needed assertion for all finite-moment positive measures. We include the proof so the present result does not depend on the acceptance status of another candidate.

Let the support lie to the left of a finite c and let there be at least K+1 support points, K=max F, with moments through 2K finite. Monic orthogonal polynomials P_n for n<=K have n distinct simple zeros strictly between the support bounds: otherwise multiply by the product of the fewer than n sign-changing linear factors inside those bounds, contradicting orthogonality because the resulting product has a constant nonzero-almost-everywhere sign. Thus P_n(c)>0. For the positive measure (c-t)dmu, which loses at most one support point, the monic orthogonal polynomials Q_n for n<K satisfy
```
P_{n+1}(t)/P_{n+1}(c)-P_n(t)/P_n(c)
   =(t-c) Q_n(t)/P_{n+1}(c).
```
Indeed the right polynomial is monic after multiplying by P_{n+1}(c), and its orthogonality follows immediately by cancelling t-c in the transformed integral. Take the normalized Taylor jet matrix at c for selected degrees. Divide each degree row by P_n(c), giving first column all ones. Subtract successive preceding rows from their successors bottom-up, then expand along the constant column. Remaining rows are Taylor jets (orders 0,...,k-2) of positive sums of Q_n over disjoint consecutive intervals [f_i,f_{i+1}-1], by telescoping the identity and dividing by t-c. By multilinearity this determinant is a positive combination of determinants for k-1 strictly increasing degrees of the transformed measure. Induction on k proves strict positivity, since the base k=1 is P_n(c)>0. Reflection gives nonvanishing at any finite left support bound. Thus no real zeros at or outside the finite support bounds. The classical measures have infinitely many support points and all moments, so this applies to their finite endpoints and exterior rays. Hermite has no finite endpoints.

## 6. Translation to characteristic gap lengths

Since lambda_n is strictly increasing, for n not in F the sign of R(lambda_n) is negative exactly when the number of selected degrees strictly greater than n is odd. Partition F into its maximal consecutive segments X_0,X_1,...,X_g, where X_0 is the possibly empty initial segment containing zero; the intervening complementary gaps Y_i lie just before X_i. For any n in Y_i the selected suffix count has parity equal to the number of odd segments X_l with l>=i (the initial segment does not occur in a suffix). Let l_1<...<l_m be exactly those odd noninitial segments, l_0=0. The gaps Y_i with l_{j-1}<i<=l_j contribute their full lengths precisely when m-j+1 is odd, and the later gaps contribute zero. By the source definition xi_j=sum_{i=l_{j-1}+1}^{l_j}|Y_i|. Hence
```
N = sum_{j : m-j+1 odd} xi_j
  = xi_m+xi_{m-2}+... .
```
For F empty take the Wronskian to be 1 and both sides zero. This proves the literal Conjecture 2.16, uniformly in all permitted classical parameters and with geometric multiplicities at every degeneracy.

## 7. Scope and priority

The proof is continuous-variable functional analysis and elementary ODE theory, not a fully kernel-formalized result. Classical Sturm-Liouville spectral expansions, higher-order Morse index and Green identities are standard ingredients. The new argument here is their application to R(L) with the explicit weighted form domain, isolation of each left boundary mode using the cutoffs of selected eigenfunctions, exact jump by radical dimension, and the Jacobi terminal radical correction. These address the geometric-count issue that simple-zero formulas for generic parameters leave open. Scoped searches on 2026-12-13 recovered the literal source C2.16, its degenerate Laguerre example, and the earlier generic/nondegenerate Wronskian theorem, but did not find an explicit prior full geometric formula valid at all classical parameters. Independent reviewers should check for an older higher-order conjugate-point/Morse-index result that already implies the exact statement, and should audit Sections 2 and 4 especially. No verified count change until two nonauthor mathematical ACCEPTs and priority CLEAR.
