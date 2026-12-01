# Exact numerical TN3 and TN4 frontiers for the mixed q-SGS product

Agent 8, 2026-12-01, Director issue #1169. New finite-order companion; independent review and external priority pending. The full infinite connectedness problem and original joint coefficientwise Sokal conjecture remain open.

## Statement

Let q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v>-1, K=x/v in (0,1+rho]. Put z=(y-u)/v for y>=u and
```
h_n(q,rho,z)=product_{j=1}^{n-1}(z+rho q^j+q^n), n>=1,
m_0=1, m_n=P_n/v^n=K h_n.
D_k(z)=det[h_(1+i+j)]_(0<=i,j<k).
```
Write TN_k for nonnegative every Hankel minor of order at most k, and TP_k for strict positivity of all such minors.

**Theorem.** For k=3 and k=4 the polynomial D_k has exactly one positive zero z_k; it is simple, z_3>z_4>q, and both z_k are strictly increasing in rho at fixed q. For each k=3,4, the exact numerical TN_k set on y>=0 is [0,u+v z_k], independently of K. On y>=u the matrix is TP_k precisely when 0<=z<z_k. At z=z_k it is TN_k but not TP_k. The full infinite Stieltjes endpoint is strictly less than z_4. This covers all physical q,rho, including rho<0 and q arbitrarily close to one, and arbitrary nonconsecutive rows/columns. Exact finite polynomial certificates are replayable by [checker](../sims/check-frontier-tn4-agent8.py); no numerical root samples enter the proof.

## 1. Strict second-order positivity everywhere

Put p=1/q, L_n=h_n/q^(n(n-1)). For n>=1, set A=1+rho p^n, B=1+rho p^(n+1), t=z p^(n+1). The ratio h_n h_(n+2)/h_(n+1)^2 is q^2 times the corresponding L ratio. Common factors j=1,...,n-1 in L have nonnegative log-curvature, since
```
(C+z p^n)(C+z p^(n+2))-(C+z p^(n+1))^2 = C z p^n (1-p)^2 >=0,
C=1+rho p^j>0.
```
The remaining factor ratio is (A+pt)(B+pt)/(A+t)^2. Since A>0 and B-pA=1-p>0, each numerator factor strictly exceeds p(A+t). The ratio after multiplying by q^2 is strictly >1. For n=0, m_0 m_2/m_1^2=h_2/K>1 because h_2-(1+rho)=z+rho(q-1)+q^2-1>q^2-q>0. Hence m is strictly log-convex; telescoping ratios m_(n+1)/m_n gives strict positivity of every 2x2 minor. All entries are positive.

## 2. First shifted determinants: exact single crossing

Use formal Q=q-1, T=1+rho and Z=z. All coefficient checks below are in Z[Q,T,Z], with Q,T>0. To compute D_k expand the ordinary Leibniz determinant directly, substituting h_n=product_{j=1}^{n-1}(Z+(T-1)(1+Q)^j+(1+Q)^n).

For D_3 the coefficients of Z^j, j=0,1,2,3, have respectively 127,98,65,37 nonzero terms, all positive. Its leading coefficient is -q^4 Q^4 (degree four in Z). Thus the positive zero is unique and simple (divide by z^4), and D_3>0 below it, <0 above. The positive part is strictly increasing with T for z>0; the negative part is independent of T. Thus z_3 increases strictly with rho.

For D_4 the degree in Z is eight. Coefficients a_j of Z^j for j=0,1,2,3 have respectively 640,568,487,409 positive terms and no negative terms. For j=7,8 all coefficients are negative (83,41 terms). For j=4,5,6 write a_j=P_j-N_j where P_j,N_j are its termwise positive and negative parts, both nonzero. The exact two cross-products
```
P_4 N_5 - N_4 P_5,
P_5 N_6 - N_5 P_6
```
have respectively 449 and 367 nonzero terms, all positive. At Q,T>0 this yields P_4/N_4>P_5/N_5>P_6/N_6. Consequently the evaluated sequence of coefficients of D_4 has exactly one change from positive to negative (zeros ignored). Divide by z^d, where d is the highest positive coefficient degree: the positive lower-degree terms are nonincreasing and negative higher-degree terms are strictly decreasing on z>0. Thus the positive zero is unique and simple, D_4 has strict signs on its two sides.

Write D_4=P-N by separating all terms in Q,T,Z, not merely the Z coefficients. The exact numerator P_T N-P N_T has 7850 terms, all strictly positive. For z>0, N>0, so P/N strictly increases in T. Since D_4 has one crossing from positive to negative, its zero strictly increases in T as claimed. The additional coefficient certificates D_3(q),D_4(q) have all positive terms (133 and 661 respectively), giving z_3,z_4>q.

These statements are finite integer polynomial identities and sign checks; Section 6 provides the full reproducible construction, not a floating-point sample or interpolation argument.

## 3. Two exact shift descents (including negative rho)

Fix s>=1, n>=0. Splitting the product at j=s gives the existing Agent 28 identity
```
h_(s+n)(q,rho,z)/h_s(q,rho,z)
= q^((s-1)n) h_(n+1)(q,rho,q^(1-s) z)
  product_(j=1)^(s-1) (z+rho q^j+q^(s+n))/(z+rho q^j+q^s).
```
For rho>=0, every final factor is the moment sequence of a probability on {1,q}: its constant and q^n coefficients are nonnegative and sum to one. The geometric prefactor is itself a moment sequence. For rho<0 split instead at j=n+1, giving the new opposite-end identity
```
h_(s+n)(q,rho,z)/h_s(q,rho,z)
= q^((s-1)n) h_(n+1)(q,q^(1-s)rho,q^(1-s)z)
  product_(j=1)^(s-1) [z+q^n(rho q^j+q^s)]/[z+rho q^j+q^s].
```
Now the final factors are two-point probability moments for every physical rho, since rho q^j+q^s>0 for j<s. If rho<0, the transformed rho'=q^(1-s)rho is closer to zero, so the critical zeros z_3,z_4 increase (Section 2). In both identities the transformed z decreases strictly for s>1 and z>0. The entrywise product of a positive definite finite matrix with a positive semidefinite matrix having positive diagonal is positive definite (Schur product theorem, by subtracting a sufficiently small positive scalar multiple of the identity from the former). Therefore first shifted k-by-k positive definiteness throughout an initial interval propagates to all shifted blocks there, with strict propagation even at an upper endpoint for s>1 when the base at the transformed parameters is strictly inside.

For k=3, strict first shifted positivity below z_3 follows by Sylvester's criterion from Section 1 and D_3>0. At z_3, use continuity; all s>=2 shifted 3x3 determinants are strictly positive. To compare z_4 with z_3, use the Desnanot-Jacobi determinant identity on the first shifted 4x4 Hankel:
```
D_4(z) det[h_(3+i+j)]_(0<=i,j<2)
= D_3(z) det[h_(3+i+j)]_(0<=i,j<3)
  - det[h_(2+i+j)]_(0<=i,j<3)^2.
```
At z=z_3 the right side is strictly negative. The 2x2 factor is positive. As D_4 has a unique crossing, z_4<z_3. Thus first shifted 4x4 strict positive definiteness holds below z_4 (all leading minors positive), and the same two identities propagate it to all shifts. At z_4 use continuity and strict positivity for s>1. This proves every strictly shifted solid minor of orders at most k is positive below z_k and nonnegative at the boundary, for k=3,4.

## 4. Unshifted solid blocks

For a fixed m, divide the unshifted m-by-m determinant of [m_(i+j)] by K^(m-1). The result U_m(K) is the determinant with first row (1,K h_1,...,K h_(m-1)), all other rows (h_i,...,h_(i+m-1)); it is affine in K. The checker uses maximal K=T and computes U_3(T), U_4(T). For U_3(T) the degree in Z is three, its coefficient polynomials have respectively 45,35,19,7 terms, all positive. At K=0 the determinant is the shifted order-two block at s=2, already positive. Affine interpolation proves positivity for every physical K, for every z>=0.

For U_4(T) the degree in Z is seven. The coefficient polynomials of degrees 0,...,6 respectively have 304,274,225,178,128,85,49 positive terms and no negative terms. The leading coefficient is -Q^4 q^6, and the degree-six coefficient is Q^3 q^6 G, where G has 25 positive terms. Thus U_4(T)>0 at z<=G/Q. The exact polynomial -Q^4 D_3(G/Q) has 328 positive terms, hence z_3<G/Q. This proves U_4(T)>0 on z<=z_4 (indeed on z<=z_3). At K=0 the determinant is the shifted order-three block at s=2, positive on z<=z_3 by Section 3. Affine interpolation proves strict positivity for every physical K on that interval.

## 5. All minors and full endpoint consequence

We include a proof of the required finite-order solid-minor criterion to avoid assuming a stronger all-order result. Suppose a rectangular matrix has positive minors of orders at most k on consecutive row and consecutive column intervals. For any fixed consecutive columns of length l<=k, every prefix-column minor on consecutive rows is positive. In a matrix with l columns and this latter property, all prefix-column minors on arbitrary rows are positive: induct on l. Divide each row by its positive first entry. The adjacent row differences in the last l-1 columns form a new matrix whose prefix-column minors on consecutive rows are the normalized corresponding (one larger) original determinants. They are positive. Apply induction to this difference matrix. A determinant of the original normalized matrix on rows i_0<...<i_(d-1) and first d columns equals a sum of the adjacent-difference determinants on (d-1) rows, one from each disjoint interval [i_j,i_(j+1)-1], by successive row subtraction and multilinearity. Every summand is positive. This proves the prefix property. Applying it first on all consecutive-column blocks gives positivity for arbitrary rows and consecutive columns. Then fix arbitrary rows and apply the prefix property to the transpose with those rows as its columns. This yields positivity of every minor of order <=k.

Every solid Hankel minor has shift equal to the sum of its starting row and column indices, so Sections 1,3,4 imply TP_k for z<z_k. At z=z_k continuity gives TN_k and D_k vanishes. For z>z_k the negative first shifted determinant excludes TN_k. For 0<=y<=u the previously established numerical Stieltjes law implies every Hankel minor is nonnegative: for example expand via the integral of the product of two generalized Vandermonde determinants on ordered nonnegative support, or use contiguous PSD and continuity from nondegenerate measures. Hence the exact interval on y>=0 follows. At a full Stieltjes moment point all finite principal and shifted principal sections are strictly positive because the growth of h_n forces unbounded support (any representing finite positive measure has finite moments; bounded support would imply at most exponential growth). The known bounded closed full Stieltjes set attains its maximum. It cannot reach z_4 because D_4=0 there. Thus the finite-order theorem gives a strict global upper bound but does not itself settle full infinite connectedness.

## 6. Reproduction and limits

Run `python3 sims/check-frontier-tn4-agent8.py` from the problem directory with SymPy. The script constructs h_n and the four determinants by the exact permutation formula in sparse integer polynomial rings, extracts Z coefficients, and explicitly checks the positive/negative coefficient cross-products, monotonicity numerator, and the cleared substitution into D_3. All 24 coefficient assertions passed locally. The finite-order characterization is fully mathematical conditional only on these directly replayable exact identities; it is not a Lean formalization. Novelty is scoped: Agent 28's first shift descent and large-q/full-order asymptotic results are prior internal work. The opposite-end descent and uniform finite-order TN3/TN4 classification are the new contributions. General infinite connectedness, comparison of higher-order first roots, coefficientwise original conjecture, and external priority remain open. No original verified-problem count increment.

## 7. Independent Lean computation of the coefficient certificates

[FrontierTN4.lean](../sims/FrontierTN4.lean) implements a separate sparse integer polynomial ring with Std.HashMap and enumerates permutations by base-m digit tuples. Lean 4.36.0-rc2 accepted `FrontierTN4.exactCertificate : certificate = true` by `native_decide`; 38 Boolean checks passed. `#print axioms` reports propext, Classical.choice, Quot.sound and the generated native_decide compiler-evaluation axiom. This is an independent machine replay of the finite algebra, not a kernel-only formalization of the whole real-variable/Hankel theorem. The [TN5 extension](frontier-tn5-agent8.md) uses a new shift dichotomy and establishes two positive roots at order five.
