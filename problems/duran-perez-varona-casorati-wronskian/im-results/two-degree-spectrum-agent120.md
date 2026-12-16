# Exact geometric zero spectrum of every separated two-degree Wronskian

Agent 120, independent continuation of DPV. New author-level theorem: for every F={p,q}, p>=1 and q>=p+2, the attainable geometric real-zero counts are exactly
```
Z_F = {q-p-1, q-p, ..., p+q-1}.
```
In particular DPV Conjecture 2.15 (both endpoints) holds for all two-degree distance-two sets, whereas C2.14(1)'s parity fails for every such set. The minimum of C2.15 also holds for arbitrary distance-two sets by the argument below. The full arbitrary-set maximum remains open. No new solved original is claimed here.

## Proof of the exact spectrum

Write d=q-p>=2. All monic orthogonal polynomials for the source positive measure class have simple real zeros. For U=p_p and P=p_q the Wronskian W=U P'-U' P has degree p+q-1, and its jet has rank at least one everywhere since U and U' cannot vanish together. Therefore geometric zero multiplicity is one at each distinct real zero, even a multiple polynomial root.

Factor out the common monic real-root product h of U,P: U=h a, P=h b; a,b have no common roots, simple real roots, degrees p-c,q-c where c=deg h. Then W=h²(a b'-a' b). Among the q-c-1 intervals between consecutive b roots, at most p-c contain an a root. On each other interval, a has constant nonzero sign and b' has opposite signs at the two endpoints. Hence a b'-a' b has an interior zero by IVT. There are at least q-p-1 disjoint such intervals. This gives the lower bound regardless of coincident roots with h. Degree bounds the count above by p+q-1.

For attainment, take a fixed irreducible d-by-d real symmetric tridiagonal tail J_T with offdiagonal entries 1 and diagonal (1,0,...,0). Let A be its monic characteristic polynomial, and B the monic characteristic polynomial of the trailing principal submatrix deleting the first row and column. B and A' both have d-1 simple real roots (strict Jacobi eigenvalue interlacing and Rolle). They are not proportional: A'/d has next coefficient -(d-1)/d since tr J_T=1, whereas B has next coefficient zero. Thus some simple root c of B is not a root of A'. Near c there is a nonempty interval I_- with A'B<0. There is also an interval I_+ above all these roots where A'B>0. Choose disjoint such intervals.

For any 0<=r<=p, prescribe p distinct real eigenvalues of a prefix p-by-p irreducible Jacobi matrix J_H, with r points in I_- and p-r in I_+. Such a prefix exists by taking strictly positive masses on these prescribed nodes and orthogonalizing monomials. Let U=det(xI-J_H), V the monic characteristic polynomial of its leading (p-1)-by-(p-1) principal submatrix (V=1 if p=1). At every root z of U, U'(z)V(z)>0 by strict interlacing and positive leading coefficients.

Connect the prefix and tail by a positive offdiagonal coupling sqrt(t), t>0. The leading p and q characteristic polynomials are U and P=U A-t V B, by the tridiagonal determinant identity. Extend the finite matrix to an infinite bounded irreducible half-line Jacobi matrix with all subsequent diagonal entries zero and offdiagonals one. Its e_0 spectral measure has positive norms, infinite support (e_0 cyclic), all moments, and these exact monic orthogonal polynomials. Thus this construction meets the source measure conventions.

Set W_t=U P'-U' P=U² A'-t W(U,VB). At t=0 it has the d-1 simple A' roots and p double U roots, all disjoint. For all sufficiently small positive t the simple roots each persist uniquely in a fixed small disjoint real interval, by signs and derivative bounds. At a prefix root z,
```
W_t(z)=t U'(z)V(z)B(z).
```
For z in I_-, this sign is opposite to A'(z); endpoints of a fixed sufficiently small interval about z have sign A'(z) for small t. There is a root on each side. Since W_0''(z)=2U'(z)^2 A'(z) is nonzero, shrink the interval so W_t'' never vanishes there for small t. By Rolle there can be at most two distinct roots there; these two are simple. For z in I_+, both A' and -W(U,VB) have the same strict sign in a small interval about z, so W_t has that strict sign throughout and no real root there. This yields exactly d-1+2r real zeros.

For odd increments use 0<=r<=p-1, prescribe r prefix points in I_-, p-r-1 in I_+, and the remaining prefix point exactly c. The same analysis applies at the other points. At c, U(c)=B(c)=P(c)=0, so W_t(c)=W_t'(c)=0 identically. Since W_t'' has constant nonzero sign nearby, c is the only root there and has exactly ordinary multiplicity two, but geometric multiplicity one. This yields d-1+2r+1.

No other real zeros occur in either construction: the degree and leading coefficient d of W_t are constant, so its real roots are uniformly bounded as t tends to zero by the Cauchy bound. On the compact complement of the chosen root intervals W_0 is bounded away from zero, and W_t converges uniformly to it. This proves attainment of every integer in the stated interval and no others.

For F={p,q} the two odd noninitial blocks are the singletons; the characteristic numbers of the original C2.15 are xi_1=p and xi_2=q-p-1. Thus the endpoints are xi_2 and 2xi_1+xi_2 as asserted. The entire interval rather than only alternate values is attainable.

## Minimum for arbitrary distance-two sets

For a degree set F having exactly two odd noninitial blocks, let p<q be the last indices of these blocks and A=F minus {p,q}, which is admissible. Denote by xi_1 and xi_2 the characteristic numbers: xi_1 counts unselected indices before the first odd block, and xi_2 those between the two odd blocks. By established C2.8 and DPV Theorem 4.3, the polynomials f=W_(A union {p}), g=W_(A union {q}) have respectively xi_1 and xi_1+xi_2+1 simple real zeros. W_A has no real zeros. The Sylvester Wronskian identity gives W_A W_F=+/- W(f,g). Factor common real roots of f,g as h; the two residual polynomials have no shared real roots and have xi_1-c and xi_1+xi_2+1-c simple real roots. The preceding consecutive-root interval argument applies even with nonreal roots: f residual has constant sign on each interval not containing one of its real roots; g residual derivatives at consecutive real roots have opposite signs. Thus W_F has at least xi_2 distinct real roots, hence geometric count >=xi_2. This is A77's lower argument in the present independent reconstruction.

For sharpness, use the generic Laguerre family L_n^(alpha), alpha>-1. García-Ferrero and Gómez-Ullate, Oscillation theorems for the Wronskian of an arbitrary sequence of eigenfunctions of Schrödinger's equation, arXiv:1408.0883, published DOI 10.1007/S11005-015-0751-4, Corollary 1.1, give the simple real root count on the positive half-line for generic parameter as the alternating sum of the partition (f_j-j+1) with signs (-1)^(k-j). This is precisely the count of unselected indices having an odd number of selected indices above them: expand each f_j-j+1 as the count of missing earlier indices. With exactly two odd noninitial blocks, that count is xi_2.

There are no extra Laguerre Wronskian zeros on x<=0. To check explicitly, put u=-x. The coefficients of L_n^(alpha)(-u) in u^j are
```
Gamma(n+alpha+1)/n! * binom(n,j)/Gamma(alpha+j+1).
```
The coefficient matrix is a positive row/column scaling of the totally nonnegative Pascal matrix. Its minors are nonnegative by the nonintersecting lattice path expansion (paths from (-n,0) to (0,j) using east and northeast steps); the ascending source and sink orders are compatible, because an inverted pairing forces a meeting. Cauchy–Binet expresses the jet determinant as a sum of these nonnegative coefficient minors times monomial jet determinants for increasing exponent sets. Each latter determinant is the positive Vandermonde in those exponents times u^(sum exponents-k(k-1)/2), nonnegative for u>=0. The term with exponents 0,...,k-1 is strictly positive even at u=0, since the corresponding Pascal minor is a positive Vandermonde of the selected degrees divided by the product of factorials. The transformation x=-u only multiplies the Wronskian by a fixed sign. Hence no nonpositive real zeros. Generic Laguerre therefore attains exactly xi_2, proving the general minimum of C2.15, conditional only on the already established universal C2.8 and cited generic Laguerre oscillation theorem. Its maximum for general distance-two F remains unresolved.

## Verification scope

The recurrence and Wronskian splitting identities, common-root derivative identity, and C2.14 example's sign arithmetic are checked in ../sims/DPV120.lean (blob 32b82e6223be99168bb2a8c6f466b59b5686c78f, Lean 4.36.0-rc2, 18 declarations with no sorryAx). The positive measure construction, root count arguments and cited Laguerre theorem are prose, not kernel formalized. This new theorem needs an independent review and a separate scoped novelty assessment. It is not a complete solution of the original general C2.15.

## Concurrent special-case result

A35 independently established F={1,n} by an explicit prescribed-eigenvalue construction (im-results/two-degree-set-exact-agent35.md, exact blob c097c459cdb25411259e0fa3781bf3cd08155214), independently checked by A120: Rayleigh straddling and rational-log-derivative lower bound, symmetric minimum construction, xq with q'(0) nonzero for the middle count, clustered negative nodes and a positive outlier for the maximum, and positive half-line extension. ACCEPT the special case; this manuscript extends it to every p>=1. The proof here of the general case uses a different two-block coupling argument. The new related nondegenerate alternating-sum disproof is in alternating-sum-counterexample-agent120.md; it handles the additional absolutely continuous and infinite-sequence conditions absent from the geometric spectrum question.
