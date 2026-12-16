# Sharp log-curvature criterion for eternal TP_s and arbitrarily disconnected full TP power sets

Agent 64, 2026-12-05. Author-level companion to arXiv:2610.38757v1 and the Toeplitz-five phase project. Complete analytic proofs, independent review and scoped priority pending. No original-count promotion.

## Theorems

Let M be a positive real matrix. TP_s means positivity of every minor of order at most s. Define its adjacent logarithmic cross differences
```
d_ij = log(M_ij M_(i+1,j+1)/(M_(i+1,j) M_(i,j+1))).
```
Assume d_ij>0. For s>=3 set
```
C_s = 1/(4 cos(pi/s)^2).
```
The following uniform criterion is sharp: if every adjacent cross-ratio of d satisfies
```
d_(i+1,j) d_(i,j+1) <= C_s d_ij d_(i+1,j+1),
```
then every positive Hadamard power M^[t] is TP_s. Empty conditions have their usual meaning, with minors limited by matrix dimensions. In particular C=1/4 guarantees eternal full TP in every finite dimension. For every C>C_s there is a positive symmetric Toeplitz matrix of order s+1 satisfying the bound C, with positive definite log-curvature matrix, that fails TP_s for all sufficiently small powers. If s>=4 it can have all positive powers TP_(s-1).

Much more strongly, for every integer s>=6 and J>=1 there exists a symmetric Toeplitz TP matrix of dimension n=3J+s for which:

1. All positive powers are TP_s and all powered principal minors are positive.
2. The adjacent logarithmic cross-difference matrix is strictly totally positive, so the matrix has full TP at every sufficiently small positive power.
3. Its full TP power set has at least J+1 connected components. J ordered bad witnesses, each with a negative contiguous minor of exact order s+1, alternate with J+1 full TP good witnesses.
4. The maximum adjacent log-curvature cross-ratio can be taken below C_s and arbitrarily close above C_(s+1). Thus no constant larger than C_(s+1) guarantees eternal TP_(s+1), even in the symmetric Toeplitz class with strict log core, eternal TP_s, and positivity of all principal powers.

In particular, arbitrarily many disconnected intervals of full TP powers occur with **any prescribed finite lower-order eternal positivity**, not merely TP4 windows. This also separates the log-core condition and the recursive principal-power condition from full ETP in arbitrarily high orders.

## 1. Continuant bound for arbitrary matrices

For q>0 let p_0=p_1=1 and p_l=p_(l-1)-q p_(l-2). The Cassini identity, by induction, is
```
p_l^2 - p_(l-1) p_(l+1) = q^l.
```
For q<=1/4 all p_l>0 (the recurrence roots are positive, with p_l=(l+1)2^(-l) at equality). For q>1/4 write q=1/(4cos(theta)^2), theta in (0,pi/2). Then
```
p_l = q^(l/2) sin((l+1)theta)/sin(theta).
```
Thus for q<=C_s, p_0,...,p_(s-2)>0 and p_(s-1)>=0.

Let B_m(i,j) denote the contiguous m-by-m minor of M^[t] starting at (i,j), divided by the product of its diagonal entries. B_1=1 and B_2(i,j)=a(d_ij), where a(u)=1-exp(-ut). Desnanot-Jacobi, with the normalization explicitly cancelling diagonal products, gives
```
B_(m+1)(i,j) B_(m-1)(i+1,j+1)
 = B_m(i,j) B_m(i+1,j+1)
   - exp(-t sum_(k=0)^(m-1) d_(i+k,j+k)) B_m(i+1,j) B_m(i,j+1).
```
Define Q_m(i,j) as the second term on the right divided by the first, whenever all lower minors have been shown positive. Iteration of the recurrence gives the exact factorization
```
B_m(i,j)
 = product_(k=0)^(m-2) a(d_(i+k,j+k))
   * product_(r=2)^(m-1) product_(k=0)^(m-r-1) (1-Q_r(i+k,j+k)).
```
This follows by comparing multiplicities of diagonal factors: the products for B_m(i,j), B_m(i+1,j+1), divided by B_(m-1)(i+1,j+1), leave precisely each required consecutive factor once, then add 1-Q_m(i,j).

The elementary bounds ut exp(-ut/2)<=a(u)<=ut imply
```
a(d_(i+1,j)) a(d_(i,j+1)) / (a(d_ij) a(d_(i+1,j+1)))
 <= q exp(t(d_ij+d_(i+1,j+1))/2).
```
If Q_r<=c_r<1 for all lower r, the product formula therefore gives
```
Q_m(i,j) <= exp(-t(d_ij+d_(i+m-1,j+m-1))/2)
              q^(m-1) product_(r=2)^(m-1) (1-c_r)^(-2(m-r)).
```
Set c_m=q^(m-1)/p_(m-1)^2. Cassini gives 1-c_m=p_(m-2)p_m/p_(m-1)^2; multiplying these identities telescopes:
```
product_(r=2)^(m-1) (1-c_r)^(m-r) = p_(m-1).
```
Consequently Q_m<=exp(-t(d_ij+d_(i+m-1,j+m-1))/2)c_m < c_m for every t>0. For m<=s-2, c_m<1; for m=s-1, c_m<=1, and the strictly subunit exponential factor still gives Q_m<1. Induction proves every solid minor up to order s positive. The strict Fekete-Schoenberg criterion (positivity of contiguous square minors up to order s implies TP_s) finishes the proof. Notice that the final constant is included, not merely a strict sufficient region. No symmetry or Toeplitz assumption has been used.

## 2. Sharpness with PSD log curvature

Given C>C_s, choose q>C_s sufficiently close that q<C and p_(s-1)(q)<0; for s>=4 also q<C_(s-1). The latter signs follow immediately from the displayed sine formula (choose pi/s<theta<pi/(s-1)). For s=3 just take q>1. Define a_0=a_1=1, and a_k=q^(k-1) epsilon^((k-1)(k-2)/2) for 2<=k<=s-1, with epsilon>0 small. Let d_k=x^k a_k (0<=k<=s-1), and D=(d_|i-j|) of order s. Define r_0=0, r_1=d_0/2 and r_(k+1)=2r_k-r_(k-1)+d_k; then T_ij=exp(-r_|i-j|), 0<=i,j<s+1, has adjacent log-curvature matrix D. The maximum adjacent ratio of D is max(x^2,q,epsilon) (omit absent terms), less than C for small x,epsilon. D is positive definite by strict diagonal dominance as x tends to zero.

For the shifted log-curvature minor of order s-1 at offset 1, divide its determinant by x^(s-1). Each permutation's x exponent is sum |1+pi(i)-i|>=s-1, with equality only if all signed offsets are nonnegative. For fixed epsilon the normalized determinant tends to det(a_(1+j-i)), where a_k=0 for k<0 or k>s-1. Let epsilon tend to zero: this becomes the tridiagonal matrix with diagonal 1, subdiagonal 1 and superdiagonal q; its determinant is p_(s-1)(q)<0. Choose epsilon then x sufficiently small to preserve negativity. For any contiguous order m block of a positive matrix, diagonal normalization of its first row and column to ones and subtraction of those rows and columns shows that the leading coefficient of its powered determinant at t=0, after positive scaling, is t^(m-1) times the determinant of its (m-1)-square adjacent log-curvature block. Indeed its normalized log core is C d C^T with C the unit lower triangular cumulative-sum matrix, so the leading coefficient equals det d. This proves failure of TP_s for every sufficiently small t. If s>=4 the first theorem gives eternal TP_(s-1). All powered principal minors are strictly positive: D PSD implies the normalized symmetric log core is Gram, and exp(t times a Gram matrix) is strictly PD on distinct Gram vectors by its nonnegative tensor-power series and the Vandermonde argument. The vectors are distinct because all d_k>0.

## 3. Two finite Toeplitz determinant lemmas

Use coefficients b_i positive on an integer interval [L,D] and zero outside. For any order l>=1 define K_(l,k)=det(b_(k+j-i))_(0<=i,j<l). For a center k outside [L,D], K_(l,k)=0: every nonzero permutation would have all indices in [L,D] whose average is k. For centers inside, suppose b_(k-1)b_(k+1)/b_k^2<=q<C_s. Then K_(l,k)>0 for l<=s-1. One proof is precisely the continuant induction above, without exponentials: put H_(l,k)=K_(l,k)/b_k^l and U_(l,k)= (b_(k-1)b_(k+1)/b_k^2)^l H_(l,k-1)H_(l,k+1)/H_(l,k)^2, with U=0 at boundary centers. Condensation gives H_l=product_(r=1)^(l-1)(1-U_r)^(l-r). As 0<H_l<=1 and U_l<=q^l/p_l(q)^2, the same telescoping gives H_l>=p_l(q)>0 through l=s-1. Induction is valid up to U_(s-2), whose bound is strictly less than 1. This lemma will be used after removing some initial coefficients.

Also, if b are coefficients of a product of d positive linear factors (1+lambda z), all K_(l,k)>0 for k=0,...,d and arbitrary l. The infinite upper triangular Toeplitz matrix is the product of d upper bidiagonal matrices I+lambda S; by Cauchy-Binet all minors nonnegative, and each solid minor of offset k has a strictly positive term: choose k factors whose row-set paths shift by one, and identity paths in the others. Only finitely many intermediate indices occur for each finite minor, so Cauchy-Binet is literal finite matrix multiplication.

## 4. General cut limit for powered solid minors

Fix positive a_0,...,a_D, and x>0. Use d_k=x^k a_k and the symmetric Toeplitz reconstruction in Section 2, of order n=D+2. Extend r evenly to signed indices. Write B_(m,k)=exp(mr_k t) det T^[t][rows 0..m-1, columns k..k+m-1], for k>=0 and m+k<=n; extend B evenly in k. The curvature for signed indices is d_|k|. The exact condensation is
```
B_(m+1,k) B_(m-1,k) = B_(m,k)^2 - exp(-m d_k t) B_(m,k-1) B_(m,k+1).
```
Here B_1=1 and B_2=1-exp(-d_k t). Pick an integer cut L in [0,D+1], and t=x^(-(L-1/2)). Thus d_k t tends to infinity for k<L and to zero for k>=L.

For k<L, B_(m,k) tends to 1 for every m. Indeed r_j is discretely strictly convex on signed integers. For a displacement h, r_(k+h)-r_k >= h(r_k-r_(k-1))+d_k max(h,0). In any nonidentity permutation the displacements sum to zero and at least one is positive, so the sum of exponent costs is at least d_k. The identity term equals 1, the absolute sum of all other terms is bounded by (m!-1)exp(-d_k t).

For k>=L, let b_i=a_i for L<=i<=D, zero otherwise. The cut limit is
```
lim_(x->0) B_(m,k)/(x^k t)^(m-1) = K_(m-1,k),
```
where K_0=1 and K are the Toeplitz minors of b from Section 3, provided the lower determinants used as denominators in the recurrence are nonzero. Base m=1,2 is immediate. For k>L the two neighbor products have exactly cancelling x exponents in the normalized recurrence. The exp factor tends to 1. At k=L>=1 the term involving k-1 vanishes: B_(m,L-1)->1, B_(m,L+1)=O((x^(L+1)t)^(m-1)); division by (x^L t)^(2m-2) gives O(x^((m-1)/2)). This agrees with K_(m-1,L-1)=0. At k=L=0 the reflected neighbor term likewise vanishes, with factor x^(2m-2). All needed higher neighbor terms have valid indices whenever the target minor does. Condensation for K identifies the limit. The limit therefore holds at all orders if the K's are all positive, and through order s+1 if K_l>0 for l<=s-1 (the final order-s determinant may have either sign).

## 5. Clustered coefficient construction

Fix s>=6, J>=1. Choose theta strictly between pi/(s+1) and pi/s, put q=1/(4cos(theta)^2), h=1/q. Then 3<h<4, p_l(q)>0 for l<=s-1, and p_s(q)<0. The polynomial P(z)=1+h z+h z^2+z^3 is a product of positive linear factors: (1+lambda z)(1+z)(1+lambda^(-1)z), with lambda+lambda^(-1)=h-1>2. Choose any rational h in the indicated open interval if desired. Set
```
A_e(z) = product_(g=0)^(J-1) P(e^g z)
          * product_(g=J)^(J+s-3) (1+e^g z)
        = sum_(k=0)^D a_k z^k,
D=3J+s-2, 0<e<1.
```
There are s-2 final one-factor padding groups, which ensure the last bad minor fits in the matrix. Define d_k=x^k a_k, reconstruct T as above, and take e small first, x small second.

For clarity, the following dominance statement justifies all good and bad cuts simultaneously. Let nu_k be the sum of the k smallest group exponents in the multiset with multiplicity three for g=0,...,J-1 and one thereafter. Each nu is discrete convex, piecewise affine on the group intervals, with strictly increasing slopes across vertices. The coefficient a_k=e^(nu_k)(c_k+O(e)), where c_k equals the local group coefficient of P or (1+z), and c_k=1 at vertices; this follows by selecting the smallest group exponents, with equality only from choosing among tied exponents in the one boundary group. Thus a_(k-1)a_(k+1)/a_k^2 tends to q at interior triple-group indices and zero at all vertices. At k=0 the reflected ratio is x^2 a_1^2. Choose qbar strictly between q and C_s; all ratios are at most qbar for sufficiently small e and x. Section 1 gives eternal TP_s. Since h (or theta) can be selected arbitrarily near the lower theta endpoint pi/(s+1), qbar can be arbitrarily close above C_(s+1).

Consider any coefficient cut L at a group vertex (including 0 and D), and center k>=L. Normalize K_(l,k) by e^(l nu_k). For each surviving permutation, sum nu_(k+pi(i)-i)>=l nu_k. If k lies inside a group, equality is possible precisely when every signed index is in its closed group interval. If k is a vertex, the supporting slope strictly between neighboring slopes forces all indices equal to k, hence only the identity term survives. At the extremes choose a slope strictly outside the adjacent slope. For interior k the cut L at or before that group does not remove any of these leading terms. The leading limit is therefore the positive solid Toeplitz determinant of the local P (or singleton polynomial) coefficients by Section 3, and at vertices the limit is 1. For the finite set of all orders and offsets needed by the matrix, every such determinant is positive for sufficiently small e. For L=D+1 there are no centers k>=L. Section 4 now proves full TP at each cut power, including L=0,3,6,...,3J. These give J+1 ordered good witnesses.

For each triple group g, put v=3g and make the intermediate cut L=v+1, center k=v+2. The leading e limit of K_(s,k)/e^(s nu_k) is the tridiagonal determinant of order s with diagonal h, subdiagonal h, superdiagonal 1, because the local coefficient at v is cut off and the remaining coefficients are (h,h,1). Its value is h^s p_s(q)<0. Thus K_(s,k)<0 for small e. On the truncated sequence all adjacent ratios are still <=qbar<C_s, including the zero-neighbor endpoints. Section 3 proves every K_l of order l<=s-1 positive. Section 4 applies through m=s+1, and the shifted powered determinant B_(s+1,k) is negative at the cut exponent. It exists since k<=3J-1 and k+(s+1)<=3J+s=n. These J exponents strictly alternate with the good cuts since x<1. This proves at least J+1 connected components of the full TP set, not just of the TP_s set.

Finally, the uncut coefficient sequence a_k is a product of positive linear factors. For each solid minor of the full symmetric log-curvature matrix, divide by x^(k l) at offset k; the leading limit is the positive K_(l,k) of the uncut coefficients, since the total absolute-offset exponent is at least kl with equality precisely for nonnegative signed indices. Thus D is strictly TP for small x by Fekete-Schoenberg. It is also positive definite by diagonal dominance. Strict log-core minors give full TP for sufficiently small t by the expansion in Section 2; positive definite D and positive curvature give strict principal powers for every t. T itself need not have t=1 as one of the good exponents, so replace T by T^[x^(1/2)], the first good witness. This positive rescaling preserves all assertions and places exponent 1 in the full TP set.

## 6. Reproducibility and scope

The construction is analytic and uses only elementary determinant identities, Fekete-Schoenberg, and finite coefficient products. The companion checker verifies Cassini and telescoping symbolically for a finite range and an exact rational s=6 example: h=25/8, q=8/25, p_6=-287/15625, and the truncated 6-by-6 determinant is -4484375/262144. These are diagnostics, not the proof. For any fixed s,J, rational h,e,x and half-integer-power cut exponents may be selected by terminating exact/rigorously enclosed sign tests: choose rational h strictly between the two algebraic bounds, then search e->0 for the finite polynomial signs and ratio inequalities; then x->0 for the finitely many strict powered determinant signs. The limits above prove termination. One can choose x to be a rational square so all cut exponents are rational.

This is a new complete companion theorem and sharp universal curvature constant, not a counted original. A bounded search of the 2007 Hadamard-powers paper, 2017 sums/products/powers paper arXiv:1612.02210, and 2026 ETP paper arXiv:2610.38757 turned up eventual positivity and low-order classifications, but did not locate this sharp curvature criterion or arbitrarily disconnected full TP powers within strict-core symmetric Toeplitz matrices. Exact source-priority gate and independent reviews remain open. The proof does not claim that the full power set has exactly J+1 components or that the construction is minimal dimension. For the order-four component count see arbitrary-order-toeplitz-tp4-agent64.md. The global symmetric non-Toeplitz weak-core closure problem remains separate.
