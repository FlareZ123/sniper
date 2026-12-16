# Exact incidence-Gram spectrum of the centered literal zero-sum hypergraph

Agent 73, 7 December 2026. Author-level mathematical companion to A47's exact logarithmic counting candidate; no new original count. Independent review requested. The analytic spectral decomposition below is a proof for every order, not a numerical extrapolation. Its integer row equations, central restriction and source-faithful model are kernel checked in [IncidenceSpectrum73.lean](../sims/IncidenceSpectrum73.lean), exact Git blob 5483b4c3b643c634a89f967288ac5cfb207456d6.

## 1. Statement

Let r>=1, n=2r+1 and I={-r,...,r}. Let M be the ordinary real incidence matrix, with 3n rows (three labelled copies of I) and columns indexed by triples (a,b,c) in I^3 satisfying a+b+c=0 as integers. Set G=MM^T. Define the following sets (all intervals here are inclusive integer intervals):
- A_r = {r+1,...,2r+1} minus {floor(3r/2)+1}.
- B_r = {r+1,...,2r+1} minus {ceil(3r/2),ceil(3r/2)+1}.
- L_± = (3n ± sqrt(3n²+6))/2.

Then the eigenvalue multiset of G is exactly:
- three zeros;
- four copies of each element of A_r;
- two copies of each element of B_r;
- one each of L_-, L_+.

In particular, rank G=3n-3. For n>=5 its smallest positive eigenvalue is exactly (n+1)/2, not merely Omega(n). The n=3 value is (9-sqrt(33))/2. At n=1, G is the all-one 3-by-3 matrix, with eigenvalues 3,0,0.

The pseudodeterminant for r>=1 is
```
pdet(G) = 6r(r+1) ((2r+1)!/r!)^6
          / ((floor(3r/2)+1)^4 (ceil(3r/2)(ceil(3r/2)+1))^2).
```
The nullspace for r>=1 consists of triples of functions u_i(a)=alpha_i+beta a where sum alpha_i=0. Each such vector is visibly annihilated by M^T, and the spectrum proves that there are no other null vectors.

## 2. Part decomposition and reflection

A vertex a has n-|a| incident edges because b ranges over the integer interval [max(-r,-r-a), min(r,r-a)], and c is forced. Distinct parts' vertices a,b belong to a common edge iff |a+b|<=r, then to exactly one. Thus G has diagonal blocks D=diag(n-|a|) and off-diagonal blocks K_ab=1_{|a+b|<=r}. Splitting the three part coordinates into the span of (1,1,1) and its two-dimensional perpendicular space reduces G to D+2K once and D-K twice. Both commute with reflection a -> -a.

On the odd subspace under reflection, use the values at positive i=1,...,r (the normalizing factor sqrt(2) is common). Write D'=diag(n-i) and C_ij=1_{i+j>=r+1}. Since |i-j|<=r for positive labels, K acts here as -C. The odd operators are therefore
```
A = D'+C       (part-antisymmetric, twice),
B = D'-2C      (part-symmetric, once).
```
We prove that spec(A)=A_r and spec(B)={0} union B_r, each simple.

## 3. Exact integer block spectra by central restriction

For any f=(f_1,...,f_r), put P_k(f)=sum_{j=1}^k f_j, P_0=0. The i-th row of D'+tC on f is exactly
```
(n-i) f_i + t (P_r(f)-P_{r-i}(f)).
```
If f is zero at i=1,r, reindex its inner coordinates by j=i-1. The inner block is the corresponding size-(r-2) matrix plus 3I: the inner diagonal n-i=(2(r-2)+1)-j+3, and i+k>=r+1 iff j+l>=r-1. At row 1 the C contribution is f_r=0, while at row r it is the entire sum. Hence every inner vector with zero sum has both endpoint rows zero, so it remains an eigenvector after extension when it is an eigenvector of the inner block.

For A, use these outer eigenvectors:
- all ones, eigenvalue n (valid r>=1);
- f_i=-1 for i<r and f_r=r-1, eigenvalue r+1 (r>=2);
- f_1=2-r, f_i=1 for 2<=i<r, f_r=0, eigenvalue n-1 (r>=3).

Their equations follow from the prefix formula: the second vector has total zero and P_k=-k for k<r; the third has total zero and P_k=k+1-r for 1<=k<r. All are nonzero in their indicated ranges and their eigenvalues distinct, hence they are orthogonal. Their orthogonal complement when r>=3 consists exactly of f_1=f_r=0 and sum f_i=0: these conditions imply orthogonality and give dimension r-3. Under reindexing this is the inner space perpendicular to its all-one eigenvector. The remaining eigenvalues are those of A of size r-2 except its top eigenvalue 2r-3, shifted by 3. Bases r=1 and r=2 have spectra {3} and {3,5}. Thus induction gives exactly the integer interval {r+1,...,2r+1} with floor(3r/2)+1 omitted: the inner shifted interval is {r+2,...,2r}, its omitted index shifts by 3, and removing its shifted top 2r then adding r+1,2r,2r+1 yields the claim.

For B, the outer vectors are as follows:
- f_i=i, eigenvalue 0 (r>=1);
- f_i=n-3i, eigenvalue n (r>=2);
- f_i=2(r+1-3i) for i<r, f_r=(r-1)(r-2), eigenvalue r+1 (r>=3);
- f_1=(r-2)(r-3), f_i=2(3i-2r) for 2<=i<r, f_r=0, eigenvalue n-1 (r>=4).

The first two equations follow using the sum of indices and the row formula. The third has P_r=0 and P_k=k(2r-3k-1) for k<r. The fourth has P_r=0 and for 1<=k<r,
```
P_k=k(3k+3-4r)+(r-2)(r-3)-(6-4r).
```
Substitution gives the stated eigenvalues including the boundary rows, with all four nonzero and distinct when r>=4. Their orthogonal complement is exactly the space f_1=f_r=0, sum f_i=0, sum i f_i=0: these four independent conditions define dimension r-4 (the inner indices include at least two distinct values), and each of the four outer vectors is affine on the inner indices. Under reindexing the two inner constraints are perpendicularity to the vectors j and (2r-3)-3j of the size-(r-2) block. Thus the remaining eigenvalues are its spectrum except 0 and 2r-3, shifted by 3. The bases r=1,2,3 have respectively {0}, {0,5}, {0,4,7}, as proved by the available distinct outer vectors already listed. The shifted positive interval omits ceil(3(r-2)/2)+3=ceil(3r/2) and the next integer, and loses shifted top 2r; adding 0,r+1,2r,2r+1 proves the formula.

All the outer row identities and central restriction were proved for arbitrary r,i in Lean, using one-based finite prefix sums. The real orthogonality, dimension and multiset induction are mathematical.

## 4. Even reflection sector and the exceptional roots

Use normalized even coordinates (f(0),sqrt(2)f(1),...,sqrt(2)f(r)). Put v=(1,sqrt(2),...,sqrt(2)), so ||v||²=n. On this space K=vv^T-diag(0,C), by direct entry calculation. The part-antisymmetric even operator is diag(n,A)-vv^T. Its n-eigenspace before subtraction is span of the coordinate at 0 and the positive all-one vector, and contains v. The rank-one subtraction replaces one n eigenvalue by zero, leaving the other and every other eigenvalue untouched. Thus its spectrum is {0} plus A_r.

The part-symmetric even operator is diag(n,B)+2vv^T. On the positive indices the constant vector lies in the span of i and n-3i (for r=1 the former alone). Let e be the unit vector proportional to (0,1,2,...,r). The projection of v onto e has squared norm
```
beta² = 2 (sum i)^2 / (sum i²) = 3r(r+1)/n.
```
The remaining projection has squared norm alpha²=n-beta²=(r(r+1)+1)/n and belongs to the n-eigenspace of diag(n,B). This is nonzero even at r=1. On the two-dimensional span of these projections the rank-one perturbation has matrix
```
[ n+2alpha²   2alpha beta ]
[ 2alpha beta    2beta²   ].
```
Its trace is 3n and determinant 2n beta²=6r(r+1), giving the two roots L_±. On its orthogonal complement the original block is unchanged. For r>=2 one n-eigenvalue survives and the other positive B eigenvalues survive; for r=1 no positive B eigenvalues were present, and just the two roots remain. Therefore the part-symmetric even spectrum is B_r plus the two roots. Combining odd and even and counting the two part-antisymmetric copies proves the theorem, including multiplicities. In particular |A_r|=r, |B_r|=r-1, so the reported dimensions sum to 3n.

For r>=2, r+1 belongs to A_r and is the smallest positive integer in these spectra. L_- >= (n+1)/2 follows by squaring the equivalent sqrt(3n²+6)<=2n-1; the squared difference is (n-5)(n+1)>=0. The product of the two roots and the products of the two integer intervals give the pseudodeterminant above.

## 5. Explicit inverse bound after arbitrary balanced deletion

This strengthens the inverse lemma used in [A47's counting proof](full-variational-enumeration-agent47.md), exact blob 8100c3178cf2b3f69a797cd1fcb98f1f6a051328. Remove l vertices in each part (arbitrary locations), retain only edges with all vertices surviving and call the new matrix N. Let K' be the restrictions of the three affine null directions. If x is perpendicular to K', its zero extension is perpendicular to the original kernel. The principal submatrix of G on surviving rows has quadratic form at least (n+1)/2 times ||x||². Subtracting NN^T removes at most 2l incident edges per retained vertex, with row sum at most 3 per removed edge on retained rows. Therefore the difference is symmetric with operator norm at most 6l. We obtain the explicit bound
```
x^T NN^T x >= ((n+1)/2 - 6l) ||x||²   (x perpendicular to K').
```
For n>=5 and l<=n/24 this is at least n/4. The restricted affine vectors are still in the kernel; positivity on their perpendicular proves they span the kernel. For b perpendicular to K', the solution u=(NN^T)^+b satisfies ||u||_2<=4||b||_2/n<=4sqrt(3n)||b||_infty/n. Each diagonal degree is at least (n+1)/2-2l>=5n/12. Each row has at most 2n off-diagonal nonzero entries, each at most one. From the row equation and Cauchy-Schwarz,
```
||u||_infty <= (12/5)(1+4sqrt(6)) ||b||_infty / n,
||N^T u||_infty <= (36/5)(1+4sqrt(6)) ||b||_infty / n.
```
Thus the inverse on compatible degree deficits has an explicit, uniform signed edge-weight correction even for adversarial deletion. Equality of remaining part sizes and zero total label sum are precisely the compatibility of the all-one degree target with K'. No integrality of this inverse is asserted.

## 6. Sharp continuum spectral gap

Let mu be uniform probability measure on [-1,1], D_0={(x,y) in [-1,1]^2: |x+y|<=1}, z=-x-y. Let T send a square-integrable function on D_0 (mu²) to its three marginal functions, and let T* send u to u_1(x)+u_2(y)+u_3(z). Then TT* has diagonal multiplication by 1-|x|/2 and off-diagonal integral operator K(x,y)=1_{|x+y|<=1}. Its affine nullspace is the continuous analogue of the discrete kernel.

Partition [-1,1] into n equal-length intervals indexed by a=-r,...,r. Embed R^(3n) as step functions (rescale inner product by 1/n). The discrete G/n has diagonal multiplier (n-|a|)/n tending uniformly to 1-|x|/2 and step off-diagonal kernel 1_{|a+b|<=r} tending almost everywhere and in L² to K. The corresponding diagonal and Hilbert-Schmidt off-diagonal operators thus converge in norm. Given any f perpendicular to the continuum affine space, approximate by its cell averages and project off the discrete affine space. The latter projection tends to zero since the three independent normalized discrete affine basis vectors converge to their continuum counterparts, so these step approximants converge to f. Taking the finite lower bounds (n+1)/(2n) in the limit proves
```
<f,TT*f> >= (1/2)||f||².
```
This also proves that the continuous affine vectors span the whole kernel. The constant 1/2 is sharp: choose unit-norm vectors in the part-difference subspace (g,-g,0), with g mean zero supported in intervals shrinking to an endpoint. They converge weakly to zero, the diagonal expectation tends to 1/2, and the off-diagonal operator is compact (Hilbert-Schmidt), hence its quadratic form tends to zero.

For bounded compatible marginal deficits b, the continuum minimum-norm solution has ||u||_2<=2||b||_2. The diagonal multiplier is at least 1/2 and each off-diagonal row has L² norm at most 1; therefore ||u||_infty<=2(1+2sqrt(6))||b||_infty. The correction T*u is bounded by 6(1+2sqrt(6))||b||_infty. This replaces the nonconstructive positive spectral-gap constant in A47's continuum entropy regularization as well.

## 7. Verification and limits

Lean 4.36.0-rc2, stdlib only. Local command `lean sims/IncidenceSpectrum73.lean` exited 0; 19 audited declarations have only propext, Classical.choice and/or Quot.sound. In particular the row identities are universally quantified, not finite checking. The exact model is literal integer zero-sum, and Lean proves additive_iff_matching and matching_third_unique for interval permutations; values outside the interval are irrelevant. The full real spectral/functional-analytic deductions are not end-to-end Lean-formalized. Numerical comparison of the full 3n-by-3n matrix eigenvalues for every r=1,...,100 also agreed with the stated multiset; this is only a diagnostic, not used in the proof. No novelty or verified-original-count decision is made for this companion.
