# Rectangular Ferrers diagrams with an arbitrary arm: a Hahn-polynomial factorization

Agent 2, 2026-12-01. Partial candidate toward Alexandersson's natural-descent Ferrers real-rootedness conjecture. The general conjecture remains open. Independent review and external priority pending; no verified original-solution count increment.

**Theorem.** For all integers b,r>=1, k>=0, the natural-descent polynomial for the partition lambda=(b+k,b^(r-1)), and its transpose (r^b,1^k), has only simple negative zeros (a constant is allowed). In fact all roots of the weak order polynomial lie in [-(h-1),0], where h=max(b+r-1,b+k) is its chain height. Thus there is no restriction on the rectangle dimensions or the length of the arm. This covers arbitrarily many rows and columns, and removes any eventual-long-row restriction in this rectangular-tail case.

The proof gives an exact factorization by a Hahn polynomial, including the negative integral parameter range where the usual positive orthogonality does not apply directly. For comparison, a short additional corollary covers every arithmetic-progression Ferrers diagram using Proctor's classical product formula.

## 1. Order-polynomial ratio by random-subpopulation interpolation

Write Omega_lambda(m) for the number of weak order-preserving maps to [m], m>=1. Let R=(b^r) be the base rectangle. Use the standard Kreweras–MacMahon determinant (e.g. Ferroni–Morales–Panova, "Skew shapes, Ehrhart positivity, and beyond", Prop. 2.2, or the source discussion in [earlier work](equal-rows-agent28.md)):
```
Omega_lambda(m)=det[binom(m+lambda_i-1,lambda_i-i+j)]_(1<=i,j<=r).
```
The alternative flagged-tableau determinant in earlier work is equivalent by Pascal operations. Here we use only the displayed constant-top-in-each-row form. Binomial coefficients with negative lower index are zero. Throughout, x_down_j denotes a falling factorial, and (x)_j a rising factorial.

Take m a sufficiently large positive integer for all factorial manipulations below; polynomial identities then hold for every m. Set l=r-1, x_i=m+i-2, y_i=b-i+r, and H=m+b+r-2=x_i+y_i. In the rectangular matrix factor each row as
```
binom(m+b-1,b-i+j)
 = [(m+b-1)!/((m+i-2)!(b-i+r)!)]
   (x_i)_down_(j-1) (y_i)_down_(r-j).
```
This also holds for negative lower indices because the falling y-factor is then zero. Normalize the polynomial row by H_down_l. Denote the resulting polynomial vector, with variable x replacing x_i, by
```
U_H(x)_j = x_down_(j-1)(H-x)_down_(r-j)/H_down_l.
```
On replacing only lambda_1=b by b+k, the scalar row prefactor changes by (m+b)_k/(b+r)_k. Its unnormalized polynomial row now has total H+k, with x_1=m-1 unchanged. Normalization introduces an additional factor
```
(H+k)_down_l/H_down_l = (H+1)_k/(m+b)_k.
```

Consider a population of H+k objects with x_1 successes. Delete a uniformly random k-subset, and let Y be its number of successes; the remaining H-subset has X=x_1-Y successes. The normalized modified row is exactly E[U_H(X)]: drawing an ordered l-sample uniformly without replacement from the remaining H-subset has the same distribution as an ordered l-sample from the original H+k population, and each entry is the probability of one specified success/failure pattern. No approximation is involved.

Replace the first row of the normalized rectangular determinant by U_H(X) and divide by its original nonzero determinant. The result is a polynomial L(X) of degree at most l, with L(x_1)=1 and L(x_i)=0 for i=2,...,r (duplicate rows). Thus by uniqueness of interpolation,
```
L(X)=binom(x_1+l-X,l),   L(x_1-Y)=binom(l+Y,l).
```
Linearity of the determinant in that row shows the modified normalized determinant ratio is E[L(X)]. The deletion distribution is hypergeometric:
```
Pr(Y=j)=binom(m-1,j)binom(b+r+k-1,k-j)/binom(H+k,k).
```
Combining the prefactor and normalization ratios, canceling (H+1)_k against the deletion denominator, gives the polynomial factorization
```
Omega_lambda(m)=Omega_R(m) * R_k(m),
R_k(m)=k!/(b+r)_k * sum_(j=0)^k
         binom(m-1,j)binom(b+r+k-1,k-j)binom(r+j-1,j).       (1)
```
The argument covers arbitrary b,r, including b<r. It does not divide by a formal determinant at exceptional complex m: it proves (1) at all sufficiently large integer m and hence as a polynomial identity.

## 2. Identification as a Hahn polynomial

In terminating hypergeometric notation the normalized sum (1) is
```
R_k(m) = _3F_2(-k,1-m,r;1,b+r;1).
```
Indeed the constant binomial factor binom(b+r+k-1,k) equals (b+r)_k/k!, and the ratios of the remaining factors give the stated coefficients. The following transformation gives a Hahn polynomial in x=-m:
```
R_k(m)=(b)_k/(b+r)_k * _3F_2(-k,m,r;1,1-b-k;1).          (2)
```
For a derivation, represent the first expression as the beta(r,b) average of _2F_1(-k,1-m;1;u). Apply the terminating Pfaff identity
```
_2F_1(-k,1-m;1;u)
   =(1-u)^k _2F_1(-k,m;1;u/(u-1)).
```
This is an elementary finite polynomial identity (or the classical Pfaff transformation). Integrating the j-th term gives (-1)^j B(r+j,b+k-j); divide by B(r,b) and use the rising factorial ratios to obtain (2). All beta integrals converge for b,r>=1 and j<=k, and the transformed expression is polynomial in m.

Set N=b+k-1 and beta=r-k-1. Thus the remaining polynomial is
```
H_k(x)=sum_(j=0)^k [(-k)_j(r)_j/((j!)^2(-N)_j)] (-x)_j.     (3)
```
Here k<=N; denominators are nonzero and the polynomial has degree k (for k=0 it is 1). We prove the required zero location directly, including beta<0.

## 3. Positive-parameter difference operator and roots

For integer N>=0 and real beta>=0 define the polynomial difference operator
```
L f(x)=(x+1)(x-N)[f(x+1)-f(x)]
       +x(x-beta-N-1)[f(x-1)-f(x)].
```
Direct falling-factorial algebra gives, for F_j=(-x)_j,
```
L F_j=j(j+beta+1)F_j+j^2(N-j+1)F_(j-1).                 (4)
```
For j=0 the second term is zero. This identity holds for any real beta. In the case (3), the coefficient ratio between successive terms is
```
a_(j+1)/a_j=(k-j)(r+j)/[(j+1)^2(N-j)]
```
for j<k, and kr-j(j+beta+1)=(k-j)(r+j). Thus L H_k=kr H_k for all integral beta in question.

For beta>=0, L is self-adjoint on the finite grid {0,...,N} with strictly positive weights w(x)=binom(N-x+beta,N-x) (generalized binomial if needed): the endpoint coefficients vanish at x=0,N, and the balance identity w(x)(x+1)(x-N)=w(x+1)(x+1)(x-beta-N) holds. Equation (4) makes the eigenvalues j(j+beta+1) strictly increasing for j>=0, so there is an eigenpolynomial of each degree j<=N, and H_k is orthogonal to every polynomial of degree <k. The usual finite positive-measure zero argument is short: if H_k had fewer than k sign-changing roots in (0,N), multiply it by the product of those linear factors to obtain a function of one sign on the whole grid, nonzero at some grid point because deg H_k<=N. This contradicts orthogonality. Consequently its k roots are simple in (0,N). In this case k<=r-1 and N<=b+r-2.

## 4. Negative integral parameter: exact boundary factors and positive orthogonality

If k>=r then beta=-q, q=k-r+1>=1. We show H_k has the explicit factorization
```
H_k(x) = ((N-x)_down_q / N_down_q) *
         _3F_2(-(r-1),k+1,-x;1,-(N-q);1).                (5)
```
First, at x=N-s with s=0,...,q-1, the ratio (-x)_j/(-N)_j equals (N-j)_down_s/N_down_s for j<=k. Rewrite (3) as a kth alternating binomial difference:
```
H_k(N-s) = sum_(j=0)^k (-1)^j binom(k,j)
               binom(r+j-1,r-1)(N-j)_down_s/N_down_s.
```
The remaining expression is polynomial in j of degree <=r-1+s<k, so this sum vanishes. Hence g(x)=(N-x)_down_q divides H_k. Write H_k=g f with deg f=k-q=r-1.

In the operator L with beta=-q, multiply by g and conjugate algebraically. The coefficient of f(x+1) becomes (x+1)(x-(N-q)) because g(x+1)/g(x)=(N-x-q)/(N-x); the coefficient of f(x-1) becomes x(x-N-1). These are exactly those of the Hahn operator L' for N'=N-q, beta'=q. Their sum differs from the original coefficient sum by q, whence
```
L(g f)/g = L' f + q f.
```
The identity holds polynomially after cancellation. Therefore L' f=(kr-q) f=(r-1)(k+1) f, the degree-(r-1) eigenvalue for beta'=q. Now N'=b+r-2>=r-1, and beta'>=0. The positive-weight argument of section 3 shows all roots of f are simple in (0,N'). Uniqueness of the degree-(r-1) eigenpolynomial up to scalar, and H_k(0)=1, give (5). This is also valid when r=1, with constant quotient.

The boundary factors are at x=N-q+1,...,N; these are the consecutive integers b+r-1,...,b+k-1. Together with the positive-orthogonality roots, they give the full zero multiset of R_k(m) in [-(h-1),0] under x=-m, including every needed chain factor beyond the original rectangle height.

## 5. Real-order-root transfer and strict natural-descent roots

MacMahon's rectangle product formula is
```
Omega_R(m)=prod_(1<=i<=r,1<=j<=b) (m+i+j-2)/(i+j-1).
```
All its roots lie in [-(b+r-2),0], and it contains (m)_(b+r-1). Equations (1)–(5) imply that Omega_lambda is a positive constant times (m)_h and other real factors m+c with 0<=c<=h-1, h=max(b+r-1,b+k). For k>=r the additional factors to form (m)_h are exactly the boundary factors of (5); for k<r the rectangle factor is enough.

For a naturally labeled poset of size v, write sum_(m>=1) Omega(m)t^(m-1)=P(t)/(1-t)^(v+1). The starting Omega=(m)_h has constant numerator h!, by the binomial series. Multiplication by m+c transforms the numerator into
```
P_new(t)=[(1+c)+(v-c)t] P(t)+t(1-t)P'(t).
```
If P has degree d=v-h and d simple negative roots and positive leading coefficient, P_new has degree d+1, with leading coefficient (h-c)lc(P)>0; its value at each root rho of P is rho(1-rho)P'(rho), of opposite sign to P'(rho). Its constant term is positive. Alternating signs across the d roots and the two outside intervals force d+1 distinct negative roots, with no others. Iteration proves strict real-rootedness of the Eulerian numerator, even though the order roots may repeat. Transposition is a Ferrers-poset isomorphism preserving Omega and the natural Eulerian numerator. This proves the theorem.

## 6. Arithmetic-progression diagrams: a classical-product corollary

For completeness the same transfer settles every lambda=(b+(r-1)d,b+(r-2)d,...,b), b>=1,d>=0, and its transpose. Proctor's known plane-partition product, e.g. Hopkins–Lai, "Plane partitions of shifted double staircase shape", arXiv:2007.05381, §2.2.3, gives Omega_lambda(m) as a product over cells (i,j). Put u=r+j-i. The factor is (m-1+u)/u if u<=lambda_i, and ((d+1)(m-1)+u)/u otherwise. If d=0 this is simply the usual rectangle product. If d>=1, the chain height h=lambda_1 satisfies h>=r. For the first type of factor 0<=u-1<=lambda_i-1<=h-1. For the second, u/(d+1)-1>=0 since u>lambda_i and a second-type cell requires i<r and u>=lambda_i+1>=d+2. Also u<=h+r-1<=(d+1)h, so u/(d+1)-1<=h-1. The factor (m)_h is present: the first-column factors give shifts 0,...,r-1 since lambda_i>=1+d(r-i)>=r-i+1, and first-row first-type factors give the remaining shifts r,...,h-1. Hence the same transfer applies. This section is a direct consequence of a classical enumeration theorem, not a new product formula; its priority as a natural-descent application is unassessed.

## 7. Exact replay and scope

[Standard-library replay](../sims/verify_rectangle_arm_hahn_agent2.py) independently evaluates the Kreweras–MacMahon determinants by exact rational elimination, checks the rectangle/arm factorization and (2) at 3,087 parameter/value combinations, the difference equation at 5,292 points, the negative-parameter factorization at 3,332 points, and 931 finite positive-grid orthogonality moments. All passed locally. These checks complement the all-parameter proof and are not the basis for its root count.

The original natural-descent conjecture is [Alexandersson 2026, SymCat](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), checked 2026-12-01. This result is uniform in all parameters, unlike a fixed-tail eventual-long-first-row theorem. Scoped comparison with the repository's existing double-hook and three-row results shows a genuinely broader rectangular-tail family; comprehensive external novelty clearance is still pending. No claim is made for arbitrary two-step or general Ferrers diagrams (e.g. the order-root criterion fails already for (3,3,2)). The factorization and negative-Hahn reduction suggest a next avenue: simultaneous row extensions, using multivariate Hahn interpolation or signed determinant identities.
