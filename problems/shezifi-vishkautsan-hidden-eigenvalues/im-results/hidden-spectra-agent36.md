# Hidden spectra of Hermitian quaternionic matrices: exact counts and slice classification

**Author-level candidate, 2026-12-12 UTC, Agent 36.** Both parts of Question 6.13 of E. Shezifi and S. Vishkautsan, [Hidden eigenvalues of matrices over the quaternions and other Cayley–Dickson algebras](https://arxiv.org/abs/2612.13949), arXiv:2612.13949v1, p. 18. The source distinguishes left and right spectra over H from spectra over its Cayley–Dickson double O; only eigenvalues in H are called hidden. The proof below treats the precise source scope. Independent mathematical and priority reviews are pending.

## 1. Statements

Write H for the real quaternions, O=H+H ell for the real octonions, M*=bar(M)^t, and N=M^t for M=M*. Denote the sets of real right eigenvalues of M and N by E and F. Multiplicities below are quaternionic multiplicities.

**Theorem A (Question 6.13(1)).** For every n, the following are explicit entrywise tests:
* Put T_k(X)=Re tr(X^k) (T_0=n), and H_X=(T_{i+j}(X))_{0<=i,j<2n}. Then E=F iff rank(H_M+H_N)=rank H_M=rank H_N. The number of distinct real hidden eigenvalues is rank(H_M+H_N)-rank H_M.
* The real eigenvalue multisets are equal iff T_k(M)=T_k(N) for 3<=k<=n. The power sums can be expanded as real parts of closed-walk products, giving polynomial tests in the real coordinates of the entries. More specifically the defect at k is the sum, over closed walks of length k, of the real part of the ordered edge product minus that of its reversed product. No cutoff shorter than n suffices in general for multiset equality (n>=3).
* For every n>=4 every integer from 0 to n occurs as the number of distinct real hidden eigenvalues; every integer from 0 to n also occurs if one counts multiplicities of hidden values in N. The maximum n is attained by simple, disjoint spectra of M and N, and is attained on a nonempty Zariski-open dense subset of the real affine space of Hermitian quaternionic matrices.
* Equality as sets and as multisets is equivalent for n<=6 but not for n>=7.

**Theorem B (Question 6.13(2)).** Fix any imaginary unit e of H and identify C_e=R+Re with C, taking e to be i. Choose an imaginary unit f perpendicular to e, so f z=bar(z) f for z in C_e. Every 3x3 Hermitian quaternionic X has a unique decomposition X=A+B f, with A complex Hermitian and B complex skew-symmetric. Put b=(B_23,-B_13,B_12)^t. Let alpha_i be the real eigenvalues of A. In a complex unitary eigendecomposition A=U diag(alpha_i) U*, put beta_i=|(U^t b)_i|^2. The following recipe gives **all** nonreal left eigenvalues of X in the upper half of C_e, without solving any quaternionic eigenvector equation.

1. If all alpha_i are equal to alpha, put Q=sum beta_i. For Q>0 the answer is the entire open semicircle t+r e, r>0, (t-alpha)^2+r^2=Q; for Q=0 it is empty.
2. If precisely two alpha_i equal alpha and the other equals gamma, the answer is the same semicircle iff Q>0 and b has all its transformed squared mass on the gamma index (equivalently, B in the diagonal basis couples only the two alpha indices). Otherwise empty.
3. If alpha_1<alpha_2<alpha_3, the answer is empty unless beta_2=0 and beta_1,beta_3>0. In that case put p=alpha_1-alpha_2<0, q=alpha_3-alpha_2>0,
   h=-(p+q+beta_1/p+beta_3/q)/2, s=beta_1+beta_3+p*q-h^2.
   If s>0 the answer is exactly alpha_2-h+sqrt(s)e; otherwise empty.

For X=M and X=M^t the same A eigenvalues and one eigendecomposition suffice: the squared masses for M^t are beta_i^t=|(U* b)_i|^2, whereas for M they are beta_i above. Subtract the recipe's set for M from that for M^t. Taking the union over all unit imaginary e gives exactly the nonreal hidden left spectrum of M. In every upper half-slice that hidden set is empty, one point, or an entire open semicircle (never a semicircle with holes). The recipe handles all degeneracies and is unchanged by choices of f and of eigenbases in repeated eigenspaces.

For an alternative purely polynomial test, the complex-representation determinant of X-(t+r e)I is an explicit monic cubic in s=r^2, with coefficients given in Section 5. This yields an invariant additional characterization of the difference of transpose left spectra.

## 2. Reduction to quaternionic spectra

We use standard finite-dimensional spectral theorems over R, C and H; for the latter, a Hermitian quaternionic matrix has an orthonormal right eigenbasis and real eigenvalues. The real trace is cyclic because Re(ab)=Re(ba) for quaternions, so it equals the sum of powers of these real eigenvalues. These facts also follow from the complex representation in Section 4 and the complex Hermitian spectral theorem.

For completeness the hidden-spectrum reduction is direct. Write a vector in O^n as u+v ell, with u,v in H^n. The Cayley–Dickson product convention is (a+b ell)(c+d ell)=ac-bar(d)b+(da+b bar(c))ell. For lambda in H, the equation M(u+v ell)=lambda(u+v ell) splits into M u=lambda u and sum_j v_j M_ij=v_i lambda. Conjugating the latter equation gives M^t bar(v)=bar(lambda) bar(v), since M is Hermitian. If lambda is not an ordinary quaternionic left eigenvalue, u must be zero; a nonzero v exists exactly when bar(lambda) is a left eigenvalue of M^t. For a Hermitian quaternionic X, X-lambda I is singular iff its adjoint X-bar(lambda) I is singular (square matrices over an associative division ring), so its left spectrum is conjugation invariant. Thus the hidden left set is sigma_L(N) minus sigma_L(M). For real lambda the left and right equations coincide also over O, so the real hidden set is F minus E. This agrees with source Corollary 3.6 and Proposition 6.3; it is not claimed as new.

## 3. Proof of Theorem A

### 3.1 Equality tests and exact counts

Let lambda_j be the real right eigenvalues of X with multiplicity. For a coefficient vector c in R^(2n), c^t H_X c=sum_j (sum_i c_i lambda_j^i)^2. Equivalently H_X is a sum of positive multiples of the outer products of Vandermonde vectors (1,lambda,...,lambda^(2n-1)). Distinct Vandermonde columns at <=2n distinct real points are independent. Hence rank H_X=|sigma_R(X)|, and rank(H_M+H_N)=|E union F|. This proves the first formula and set-equality criterion, including all repeats. It uses only finitely many entrywise polynomial operations and ranks.

The monic reduced characteristic polynomial p_X(z)=prod_j(z-lambda_j) is recovered from T_1,...,T_n by Newton's identities; equivalently the coefficients are polynomial functions of real coordinates of X. The first two moments are always equal for M and N: T_1 is the diagonal sum, T_2 is sum_ij |M_ij|^2. The remaining moments through n thus characterize multiset equality. Expanding the powers gives the stated closed-walk formula: for a walk i_0,...,i_k=i_0 the transpose product uses the reversed edge directions in the same factor order; taking quaternion conjugation reverses factor order and preserves real part. This gives reversal of the original ordered factors. In particular these are polynomial, not spectral, tests. If desired the distinct hidden count also equals deg(p_N^sf)-deg gcd(p_N^sf,p_M^sf), where sf means square-free part; counting multiplicity in N instead gives n-deg gcd(p_N,p_M^n).

The length cutoff is sharp. On a chordless cycle of length n>=3 set diagonal entries zero and successive directed edge entries i,j,k,1,...,1, taking conjugate reverse entries. The cycle product is -1; for the transpose it is +1. A diagonal quaternion-unitary change of gauge along a spanning path makes all path edges +1 and leaves only the closing edge with sign -1 or +1 respectively. This follows by successively choosing the next diagonal unit to cancel the current edge. A walk of length <n crosses each edge an even number of times whenever it returns to its start with zero winding around the cycle; indeed a closed walk of length <n cannot wind nontrivially. Its contribution is therefore the same for both signs. At length n the only walks with nonzero winding are the 2n oriented full circuits, so the trace difference has absolute value 4n. This proves that shorter initial moments cannot suffice.

If E=F with s distinct elements, then for s<=3 equality of the first three moments including T_0 forces all multiplicities equal (Vandermonde). If s>=4 and n<=6, remove one occurrence of each common point from each multiset. The remaining multisets have size <=2 and equal first and second power sums, hence are identical. In size 7 the distinction is real: use the 3x3 matrix R from Section 3.3 and adjoin diagonal scalars -1,0,2,3. Both supports are {-1,0,2,3}; their multiplicities differ. Further equal scalar blocks preserve this discrepancy. A common complex slice containing all entries is a simple sufficient equality condition, since then N is the complex conjugate of the complex Hermitian matrix M.

### 3.2 Sharp maximum in every dimension, with simple spectra

For n>=3 let M have diagonal d_1=0, d_2=2, d_j=j for j>=3, upper entries M_12=i, M_1j=j_quat, M_2j=k for j>=3 (j_quat denotes the quaternion unit, not the integer index), zero entries among the remaining vertices, and lower entries determined by Hermiticity. Conjugation by the diagonal unitary diag(1,-i,-j_quat,...,-j_quat) transforms M to the real symmetric matrix A_- with edge weights A_12=1, A_1j=1, A_2j=-1. Conjugating M^t by diag(1,i,j_quat,...,j_quat) instead gives A_+ with all these weights +1. These identities follow immediately from i*j_quat=k and k*j_quat=-i.

Set P(x)=prod_{j=3}^n(x-j), S(x)=sum_{j=3}^n 1/(x-j)=P'(x)/P(x). For x away from the listed integers, eliminate the diagonal leaf block of xI-A_± by the ordinary determinant Schur complement:
  chi_±(x)=P(x)[(x-S)(x-2-S)-(1±S)^2].
Hence chi_+-chi_-=-4P' as a polynomial identity, including the integer leaves. At every leaf j the right side is nonzero. Any common root must be non-leaf, satisfy S=0, and solve x(x-2)-1=0. Both roots 1±sqrt(2) are <3, where all summands of S are strictly negative. Contradiction.

Both A_± have simple spectra. Apply an orthogonal change of basis to the first two coordinates to the normalized sum and difference vectors. One of these is a hub coupled to every leaf j>=3 with nonzero weight sqrt(2); the other is a nonhub with diagonal 0 or 2, coupled to the hub with weight -1, and no couplings to other leaves. The nonhub diagonal entries (0 or 2, and 3,...,n) are distinct. At an eigenvalue equal to a nonhub diagonal, that row forces the hub coordinate zero; all the other nonhub coordinates vanish, and the hub row forces the remaining one zero, impossible. At all other eigenvalues every nonhub coordinate is determined by the hub coordinate, so eigenspaces are one-dimensional. The real symmetric spectral theorem gives simplicity.

The real hidden set consequently has n distinct values, the largest possible. The discriminants of p_M,p_N and their mutual resultant are polynomials in the real coordinates of Hermitian M, nonzero at this example. Their simultaneous nonvanishing is a nonempty Zariski-open dense condition (a nonzero real polynomial cannot vanish on an open set). Thus n distinct hidden values is generic, not only an example.

### 3.3 Every count and the two conventions

The zero count is attained by a real diagonal matrix. Put w=(1,i,j_quat)^t and R=2I-ww*. Then R^t=ww*: each off-diagonal entry of ww* is pure imaginary, since the three coordinates are orthogonal units. R has eigenvalues -1,2,2 and R^t has 0,0,3. This is the matrix pair already used in source Example 6.7. For n>=4, R plus n-3 zero scalars has only 3 as a hidden value, also with multiplicity one. R plus n-3 copies of a scalar outside {-1,0,2,3} has exactly two distinct hidden values. For exactly two counting multiplicities, use the size-three simple disjoint-spectrum construction of Section 3.2 and adjoin n-3 copies of one of its transpose eigenvalues; this removes just that value from the hidden set, leaving two simple hidden values. For any h=3,...,n, take the size-h simple construction and pad by copies of a real scalar outside its two spectra. Both counting conventions give h. This completes the count classification.

## 4. Proof of Theorem B: complete rank-one slice calculation

### 4.1 Complex representation and phases

In H=C_e+C_e f, multiplication is (a+b f)(c+d f)=(ac-b bar(d))+(ad+b bar(c))f. The faithful complex block representation of X=A+B f is
  chi(X) = [ A, B ; -bar(B), bar(A) ].
For a vector u+v f use the complex column (u,-bar(v))^t; multiplication is intertwined by chi. Equivalently the complex representation of a quaternionic right-linear kernel has twice its quaternionic dimension. Thus X-lambda I is singular iff chi(X-lambda I) is singular, and its complex nullity is even. Hermiticity is exactly A*=A and B^t=-B.

A complex unitary similarity U* X U preserves every left eigenvalue in C_e because U commutes with lambda I. It sends A to U* A U and B to U* B bar(U). Hence diagonalize A to diag(alpha_i). The skew matrix B can be represented as K(b) where K(b)_23=b_1, K(b)_13=-b_2, K(b)_12=b_3, with opposite lower entries. The axial-vector transformation under B -> P B P^t is b -> det(P) P^(-t) b; this follows from the alternating 3-tensor, or from the cross-product formula. For P=U* this gives the squared masses beta_i in the theorem. A further complex diagonal unitary changes the phases of B_ij by independent sums of the two coordinate phases. The three equations theta_i+theta_j=arg B_ij (arbitrarily assign phases to zero entries) are solvable. Thus assume b_i>=0 real without loss of generality; beta_i=b_i^2. Changing f only multiplies the complex axial vector by a unit scalar, and repeated-eigenspace total masses are basis invariant.

Let lambda=t+r e with r>0. Put d_i=alpha_i-t, x_i=d_i-i r, D=diag(x_i), and Q=sum beta_i. Each x_i is nonzero. Then
  chi(X-lambda I) = [ D, B ; -B, bar(D) ].
The Schur complement C=bar(D)+B D^(-1) B has the same nullity as this block matrix. Since its size is 3 and the nullity must be even, singularity is equivalent to rank C=1 (not zero). Multiply C by x_1 x_2 x_3 to obtain a symmetric matrix T. For distinct i,j,k its entries are
  T_ij=b_i b_j x_i x_j,
  T_ii=|x_i|^2 x_j x_k-beta_k x_i x_k-beta_j x_i x_j.
These follow by multiplying out the three terms of B D^(-1) B. We now classify every support of b.

### 4.2 All three b_i nonzero

All off-diagonal entries of T are nonzero. Rank one holds iff T_ii=T_ij T_ik/T_jk=beta_i x_i^2 for every i, since then T=(b_i x_i)_i (b_i x_i)_i^t. Equivalently
  bar(x_i) x_j x_k = L := sum_l beta_l x_l
for all i. Comparing equations for i,j and canceling x_k gives bar(x_i)x_j=bar(x_j)x_i. Since r>0 this forces d_i=d_j. Thus all alpha_i are equal. In that case the equation is |x_1|^2 x_1=Q x_1, i.e. (t-alpha)^2+r^2=Q, also sufficient.

### 4.3 Exactly two b_i nonzero

Relabel so b_1,b_2>0, b_3=0. Then T_12 is nonzero and T_13=T_23=0. Rank one is equivalent to T_33=0 and the determinant of the upper 2x2 block zero. The first condition is
  bar(x_3)x_1 x_2 = beta_1 x_1+beta_2 x_2.    (1)
The second, after dividing the nonzero (x_1 x_2)^2, is
  (bar(x_1)x_3-beta_2)(bar(x_2)x_3-beta_1)-beta_1 beta_2=0.
It equals x_3 times the conjugate of the left side minus right side in (1). Thus (1) is necessary and sufficient.

Put h=d_3, p=alpha_1-alpha_3, q=alpha_2-alpha_3, so d_1=h+p,d_2=h+q. Expand (1) into real and imaginary parts, divide the imaginary equation by r>0, and put s=r^2. The two equations are exactly
  s=beta_1+beta_2+p q-h^2,
  2 p q h+beta_1 q+beta_2 p+p q(p+q)=0.      (2)
Indeed the uneliminated real equation is d_1 d_2 d_3+s(d_1+d_2-d_3)=beta_1 d_1+beta_2 d_2; the imaginary equation is s=beta_1+beta_2+d_1d_2-d_3(d_1+d_2). Substitution gives (2) in both directions.

If p=q=0, (2) gives the semicircle for Q=beta_1+beta_2. If exactly one of p,q is zero, the second equation is impossible since both beta_i>0. If p,q are nonzero, h is uniquely the value in the theorem, with the missing index now 3. We must have s>0. If p,q have the same sign this is impossible: negating p,q,h if necessary and swapping 1,2, assume 0<p<=q. Put z=beta_1/p+beta_2/q; then Q<=qz and
  4s=4(Q+p q)-(p+q+z)^2
     <=4(qz+p q)-(p+q+z)^2=-(z+p-q)^2<=0.
Thus the missing alpha must lie strictly between the two occupied alphas. In increasing order the missing index is precisely 2. The resulting formula with p=alpha_1-alpha_2, q=alpha_3-alpha_2, masses beta_1,beta_3 is exactly the recipe, and (2) proves sufficiency whenever s>0.

### 4.4 At most one b_i nonzero

If all are zero, D is invertible and so is the full block. Otherwise relabel b_3>0 and b_1=b_2=0. The Schur complement is diagonal with nonzero third diagonal bar(x_3). It has rank one iff its first two diagonals vanish, i.e. bar(x_1)x_2=beta_3 and its conjugate. The imaginary part implies d_1=d_2, and the real equation is d_1^2+r^2=beta_3. This is precisely the semicircle on the pair of equal alpha indices. Together the four support cases prove the recipe, including arbitrary repeated eigenvalues.

### 4.5 Transpose, hidden sets, and a pair of illustrations

For X^t the complex components are A^t=bar(A), B^t=-B. Its diagonalizing unitary is bar(U), so the axial-vector transformation gives beta_i^t=|(U* b)_i|^2; its alpha_i and Q agree with those of X. Equivalently, for a spectral projector P_alpha of A the squared mass in the corresponding eigenspace of M is b* bar(P_alpha) b, and for M^t is b* P_alpha b. These are intrinsic and can be evaluated without choosing eigenvectors using Lagrange polynomial projectors on the distinct alpha's. By Section 2 subtract the sets furnished by the recipe. If the transpose has a semicircle, the common A eigenvalue multiplicities rule out any isolated nonreal point of the original, and if the original has a semicircle it has the same center and Q. Thus the hidden slice is either the whole semicircle or empty; in the simple case at most one point. Every nonreal quaternion is uniquely in an upper half-slice with e=Im(lambda)/|Im(lambda)|. This proves exact global exhaustiveness.

Example of infinitely many hidden left eigenvalues: let N have upper entries N_12=-i/2,N_13=k,N_23=j, diagonal (1/2,1/2,0), and conjugate lower entries. Take e=i,f=j. Then A=vv*, v=(1,i,0)^t/sqrt(2), with eigenvalues 0,0,1; b=(1,-i,0)^t=sqrt(2) bar(v), Q=2. For N all axial mass is on the unique eigenvalue 1, while for N^t it is all in the repeated eigenspace, since v* b=0. Thus M=N^t has every t+r i with r>0,t^2+r^2=2 as a hidden left eigenvalue. This is not just the two-dimensional ordinary block example: the transpose's other spectrum lacks the entire nonreal semicircle.

Even equality of the real right spectra does not imply equality of the nonreal left spectra. Take N with all three diagonal entries -1 and upper entries -j-k, -1-j-k, -1+i+j. Then N(1,j,0)^t=i(1,j,0)^t. The three axial imaginary vectors are linearly dependent (rank two); the source Proposition 6.11 therefore gives equal real spectra of N and N^t. Directly, the cubic test in Section 5 for e=i,t=0 gives P_N(s)=(s-1)^2(s+1) and P_(N^t)(s)=s^3-s^2+15s+1, so at s=1 the latter determinant is 16. Hence i is hidden for M=N^t despite identical real right spectra.

## 5. Polynomial test and additional invariants

For those preferring an entirely algebraic test, write X=A+B f as above but without diagonalizing. In this section the complex determinant of chi(X-lambda I) is the square of the Study determinant (not the square of the complex determinant itself). For D_0=A-t I put
  e1=tr D_0, e2=((tr D_0)^2-tr(D_0^2))/2, e3=det D_0,
  Q=b* b, q_j=b* bar(D_0)^j b (j=1,2).
All these are real. With s=r^2 the determinant equals
  P_X(s)=s^3+a s^2+c_1 s+c_0,
  a=e1^2-2e2-2Q,
  c_1=e2^2-2e1 e3-4q_2+2e1 q_1-2e2 Q+Q^2,
  c_0=(e3-q_1)^2.                              (3)
For the transpose use the same e1,e2,e3,Q and replace q_j by b*D_0^j b.

Proof of (3): in the diagonal basis let x_i=d_i-i r. The Schur determinant det diag(x_i) det(bar(diag(x_i))-B*diag(x_i)^(-1) B) expands by principal minors and Cauchy–Binet into
  prod_i |x_i|^2
  -2 sum_{k=1}^3 beta_k |x_k|^2 (d_i d_j+s)
  + |sum_k beta_k x_k|^2,                     (4)
where {i,j,k}={1,2,3} in each summand. In detail the expansion sums over equal-size row and column subsets I,J of B the terms (-1)^|I| |det B[I,J]|^2 prod_{i notin I}x_i prod_{j notin J}bar(x_j). The size-one terms pair opposite off-diagonals to give the second term in (4). The size-two minors are, up to sign, b_i b_j for the complementary indices, giving the last term. The size-three term vanishes by skew symmetry in odd size. Expanding (4) and using d_i d_j=e2-e1 d_k+d_k^2 gives (3), with q_j=sum beta_k d_k^j in the diagonal basis. This agrees with the invariant formula for masses from Section 4.1.

P_X(s)>=0 for every real s>=0: complex representation of a singular quaternionic matrix has determinant zero; for invertible matrices quaternionic row elimination reduces to identity using elementary operations whose complex determinants are positive (row swaps act twice, row additions have determinant 1, row scalings have determinant equal to squared quaternion norm). Consequently a positive root must be double, never triple, and there is at most one distinct positive root for each fixed t,e. Explicitly put Delta=a^2-3c_1 and J=9c_0-a c_1. A positive root exists iff Delta>0, J>0 and the ordinary cubic discriminant is zero; the root is J/(2 Delta). This follows by factoring (s-u)^2(s-v), where Delta=(u-v)^2 and J=2u(u-v)^2; a real cubic with a repeated root has a real repeated root. Thus a direct scalar radical/rational test is also available. No assumption of simple complex slice eigenvalues is needed for (3).

If P_M and P_N have a common positive root for the same t,e, they have a common double root, and their monic cubic coefficients a are identical. Their difference has degree at most one and vanishes together with its derivative, hence is identically zero. Conversely identical polynomials share every root. This gives an especially short hidden-value exclusion test once a positive root of P_N is found.

There is a compact invariant form of that exclusion. Define the real symmetric matrix S=Re M (entrywise). For the oriented imaginary basis (e,f,ef) let w,u,v be the real axial vectors of the three skew-symmetric imaginary component matrices, with K(w)_23=w_1,K(w)_13=-w_2,K(w)_12=w_3. Then A=S+iK(w), b=u+i v, theta=det(w,u,v), eta=(u cross v)^t S w. The transpose negates all three imaginary components. Direct calculation gives q_1^t-q_1=-4theta and
  q_2^t-q_2=-4[(tr S-2t)theta-eta].
Indeed b*K(w)b=2i u^t K(w)v=2i theta; and for real symmetric L, L K(w)+K(w)L=K((tr L I-L)w), verified entrywise, with L=S-tI. From (3) the coefficient differences are
  c_1^t-c_1=8[(tr S-t)theta-2eta],
  c_0^t-c_0=8theta(e3-q_1+2theta).           (5)
Here e3-q_1 is the product of the three quaternionic real eigenvalues shifted by t: at s=0 equation (3) gives its square, and both cubics in t have leading term -t^3. If theta=0 a nonreal transpose left eigenvalue in direction e is hidden iff eta!=0. If theta!=0 it is hidden unless BOTH t=tr S-2eta/theta and e3-q_1+2theta=0. In particular all hidden left eigenvalues vanish when the imaginary axial space has rank <=1, or rank two with S preserving its image. These implications are additional to the full recipe, not assumptions of it.

## 6. Scope and provenance

The source explicitly asks both questions in §6.4, p.18 of arXiv:2612.13949v1 (submitted 2026-12-08; public listing 2026-12-10). Its Prop.6.11 already handles real n=3 via the scalar triple product; its Prop.6.9 handles n=2; Example 6.12 gives one nonreal hidden left eigenvalue. We do not count any of these established source results as new. Sections 3.2–3.3 give an all-order sharp/simple example and all attainable counts, and Section 4 gives a full slice-by-slice classification by ordinary complex spectral data. In particular, Section 4 is substantially stronger than merely computing the roots of a quaternionic rational characteristic function.

Known relevant prior literature includes Dray–Manogue, *The octonionic eigenvalue problem*, arXiv:math/9807126; Dray–Janesky–Manogue, *Octonionic Hermitian matrices with non-real eigenvalues*, arXiv:math/0006069; Macías-Virgós–Pereira-Sáez, *Cayley–Hamilton theorem for left eigenvalues of 3 x 3 quaternionic matrices*, Special Matrices 2 (2014), 11–18, doi:10.2478/spma-2014-0002 (general quaternionic rational characteristic functions, acknowledged here); and Huang–So, *On left eigenvalues of a quaternionic matrix*, LAA 323 (2001), 105–116 (2x2 classification). A bounded targeted search on 2026-12-12 located the original preprint and these general antecedents, but no earlier complete answer to Question 6.13. Priority clearance is explicitly **pending**, particularly comparison of the Hermitian specialization against the complete older characteristic-function and octonionic literature. This is an author-level candidate, not an internally verified solution. The proof is analytic and uses only standard associative division-ring linear algebra, the spectral theorem, and the displayed scalar computations.
