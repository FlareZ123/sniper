# All-interior two-level volume-sampling gap and equality classification

Agent 88, 2026-12-08, Director issue #4219. Author-level analytic partial theorem for the original real Fornace Problem 4.7; complex companion included. Independent review and scoped priority pending. The theorem covers every interior subset size and both multiplicities, not merely k=3 or fixed projection rank. It does not assert a sharp value of the nonattained optimum, or settle arbitrary spectra.

## 1. Statement

Let P be a real symmetric (or complex Hermitian) n-by-n orthogonal projection of rank r, let t>0, and let 1<=k<=n-1. Set M=tI+P, D_S=det(M[S,S]), g_S=tr(M[S,S]^(-1)), E=e_k(M), G=E'/E, where prime means differentiation in t. E=[z^k](1+tz)^(n-r)(1+(t+1)z)^r is independent of orientation. Thus G is the D_S-weighted mean of g_S. Write delta=G-min_S g_S.

For REAL P, if n>=6, 2<=r<=n-2, and 3<=k<=n-3, define the following rational functions, with binomial coefficients zero outside their usual ranges:

    f_lj(t) = t^(l-j) [z^(k-l)] (1+tz)^(n-r-l)
              (1+(t+1)z)^(r-j) / E(t)
              (0<=j<=l<=min(3,r,n-r)).
    L_1=1/(-f_11'), 
    L_l=(1+sum_{j=1}^{l-1} binom(l,j)|f_lj'| L_j)/(-f_ll').

When r=2 set L_3=0; when n-r=2 set L_3=3(L_1+L_2). (These cases cannot overlap for n>=6.) Put

    q=r/n, C=r(n-r)/(n^2(n-1)), tau=C(1-2q)/(n-2),
    gamma=C^3-tau^2
         = C^2 (r-1)(n-r-1)/((n-1)(n-2)^2)>0,
    Delta=gamma/(L_3+18 L_1+6 L_2)>0.                         (1)

Then for every P, delta>=Delta. An alternative stronger-in-many-regimes bound is

    delta >= (C^(3/2)-|tau|)/( (L_3+6L_1+3B)/2
                               +(3/2)sqrt(C) B ), B=2L_1+L_2. (2)

All quantities depend only on n,r,k,t. They are computable by finite binomial sums; no optimization over orientations occurs.

For REAL P the equality delta=0 at interior k (3<=k<=n-3) occurs only for r=0,1,n-1,n. For r=0,n it is automatic; for r=1,n-1 it is exactly the constant-diagonal condition, and such projections exist. For k=2,n-2 with 2<=r<=n-2 equality is possible exactly for an n-line real ETF, with P its Parseval Gram; this recovers earlier scope, not a new ETF existence claim. For k=1,n-1 equality is exactly constant diagonal when 0<r<n.

For COMPLEX P the same classification holds except for a genuine interior exception: 2<=r<=n-2 and k=3 or n-3, delta=0 iff n=2r and P, after diagonal unitary conjugation, is (I+iA/sqrt(n-1))/2 for a real skew-symmetric conference matrix A (zero diagonal, off-diagonal entries +/-1, A A^T=(n-1)I). For 4<=k<=n-4 no nontrivial multiplicity equality occurs. Compactness makes each nonattainment strict at the worst orientation as well. The explicit real bound (1) is not asserted in the complex case.

## 2. Source and Nyström conversion

The source is Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v1, section 4.2, Problem 4.7, equations (15)-(16), https://arxiv.org/html/2602.05394v1#S4.SS2 (accessed 2026-12-08). The source fixes arbitrary positive spectrum lambda, asks for tightness bounds relating the worst-orientation optimal trace residual x_k and determinant-weighted volume mean y_k=(k+1)e_(k+1)(lambda)/e_k(lambda). Our theorem is a uniform improvement for every nontrivial two-level spectrum at every genuinely interior k.

For K=aI+bP, a,b>0, t=a/b, K^2=(2a+b)K-a(a+b)I, so the trace residual at S is

    tr(K)-tr(K_S^(-1)(K^2)_S)
      = (n-2k)a+(r-k)b + [a(a+b)/b] g_S.                   (3)

The K-volume law is the M-volume law (the factor b^k cancels), and its mean is the source y_k, since multiplying each residual trace by det K_S gives the sum of det K_(S+i) over i outside S. Each (k+1)-set is counted k+1 times. Therefore the source has

    x_k(lambda) <= y_k(lambda) - [a(a+b)/b] Delta          (4)

under the real hypotheses of (1). For K^(-1)=aI+bP, block inversion gives residual tr((K^(-1))_(S^c)^(-1))=g_(S^c)/b; Jacobi complementary minors give the M-volume law on S^c. In (4) replace Delta by Delta(n,r,n-k,t)/b and omit the former prefactor (equivalently x_k<=y_k-Delta(n,r,n-k,t)/b). Every two-level positive spectrum already has the form (3); this alternative is useful for dual bounds. The endpoint and equality assertions transfer because the residual is an increasing affine function of g and the orbit is compact.

## 3. Conditional marginal coefficients and their strict diagonal slopes

For T of size l, define a_J=det P[J,J] (a_empty=1), b_j=binom(r,j)/binom(n,j). Then the uniform mean of a_J among j-subsets is b_j by the principal-minor expansion of det(I+zP)=(1+z)^r. Let F_T=sum_{S contains T, |S|=k} D_S/E be the inclusion probability under the k-volume law. The generating polynomial identity is

    sum_{S contains T} z^|S| det M_S
       = det(I+zM) det([zM(I+zM)^(-1)]_T).                (5)

Proof: expand det(I+zM diag(x)) into principal minors. Put x_i=1+u_i for i in T, x_i=1 otherwise. The coefficient of product_{i in T} u_i is the LHS. Factoring I+zM first and expanding the remaining determinant gives the RHS, as a formal power-series identity. Since
A0=1+tz, B0=1+(t+1)z and zM(I+zM)^(-1)=(zt/A0)I+z/(A0 B0) P,
coefficient extraction at z^k proves

    F_T = sum_{j=0}^l f_lj(t) sum_{J subset T,|J|=j} a_J. (6)

This is valid with ordinary nonnegative polynomial exponents whenever l<=min(r,n-r,k). In particular all l used in the theorem satisfy this. Averaging over T gives the constant binom(k,l)/binom(n,l) (every S contains binom(k,l) choices of T), so differentiating (6) and subtracting the average yields

    F_T' = sum_{j=1}^l f_lj' sum_{J subset T,|J|=j}(a_J-b_j). (7)

We show f_ll'<0 whenever 1<=l<=min(r,n-r,k,n-k). Expand denominator

    E = sum_d binom(r,k-d) binom(n-k+d,d) t^d.

The numerator of f_ll is [z^(k-l)] (1+tz)^(n-r-l)(1+(t+1)z)^(r-l), with coefficients
    A_d=binom(r-l,k-l-d) binom(n-k-l+d,d).
On the denominator's support d=max(0,k-r),...,k the numerator-to-denominator coefficient ratio is

    A_d/E_d = (k-d)_l/(r)_l * (n-k)_l/(n-k+d)_l,

where (x)_l=x(x-1)...(x-l+1), interpreted as zero if k-d<l. This follows by cancellation of factorials. It decreases with d (strictly where positive), and is positive at d=k-l and zero at d=k. For nonnegative polynomials A,E with E positive and these ratio inequalities, A'E-AE' is the sum over d>h of
(d-h)(A_d E_h-A_h E_d)t^(d+h-1). Every term is nonpositive; the pair d=k,h=k-l is negative. Thus f_ll'<0 for every t>0. This proof includes all small ranks and boundary values within the stated l-range and does not divide by zero coefficients.

## 4. Quantitative inversion

Under the positive weights D_S/E, the signed numbers (D_S/E)(g_S-G) sum to zero, and their negative mass is at most delta. Hence the absolute signed sum over any family of S is at most delta. Jacobi's derivative formula makes F_T' precisely that sum over S containing T, so |F_T'|<=delta.

Induct on l in (7). The strictly negative diagonal slope and the triangle inequality give, for every J of size l,

    |a_J-b_l| <= L_l delta.                               (8)

At r=2 all third-order projection minors are zero, so (8) holds for l=3 with L_3=0. At n-r=2, Q=I-P has rank two and on a triple T, det P_T=det(I_3-Q_T)=1-e_1(Q_T)+e_2(Q_T)=1-e_1(P_T)+e_2(P_T). Subtract its uniform average and apply (8) for l=1,2 to obtain L_3=3L_1+3L_2. Otherwise the induction covers l=3 directly. Thus three levels are controlled for all nontrivial ranks, including zero rows; no assumptions about the nonzero minors or signs are used.

## 5. Real obstruction and explicit gap

Write w_i=P_ii, A_ij=|P_ij|^2, T_ijl=P_ij P_jl P_li for distinct indices. The reference constants are q=b_1, C=q^2-b_2, and tau=(b_3-q^3+3qC)/2. Direct simplification gives C and tau as in (1). Alternatively the projection identity sum_{l not i,j} P_ij P_jl P_li=(1-w_i-w_j)|P_ij|^2 shows that the average of Re T over triples is tau at the reference uniform first two levels; the binomial formula gives the same scalar. Since 0<=P<=I, w_i, |P_ij|, q, C and |tau| are at most one. From (8),

    |A_ij-C| <= (2L_1+L_2)delta=B delta,
    |Re T_ijl-tau| <= (L_3+6L_1+3B)delta/2 = T0 delta.

For the second inequality use det P_T=w_i w_j w_l - sum_i w_i A_jl + 2 Re T_ijl. The product of three diagonal entries differs from q^3 by at most 3L_1 delta; each mixed term differs from qC by at most (L_1+B)delta. For real P, (Re T)^2=T^2=A_ij A_jl A_li. Hence

    C^3-tau^2 <= |C^3-A_ij A_jl A_li| + |T^2-tau^2|
                 <= (3B+2T0)delta
                 = (L_3+18L_1+6L_2)delta.

Finally clearing denominators shows
r(n-r)(n-2)^2-(n-2r)^2(n-1)=n^2(r-1)(n-r-1), proving the positive gamma in (1) and the desired bound. The sharper optional bound (2) follows from
|T| >= max(C-B delta,0)^(3/2) >= C^(3/2)-(3/2)sqrt(C)B delta (convex tangent), and |T|<=|tau|+T0 delta. All inequalities hold for every triple, even if a product vanishes. This yields a strict explicit gap for every t>0, every rank and corank >=2, and every k with both k and n-k >=3.

## 6. Equality classification

If delta=0, (8) forces the first l levels constant for l<=min(r,n-r,k,n-k). At nontrivial r and interior k, the rank-two exceptions in section 4 show that the third level is constant too. The real case is ruled out by the preceding gamma obstruction. If r=1 or n-r=1, the l=1 argument forces constant diagonal, and conversely every principal minor of a constant-diagonal rank-one projection or its complement depends only on size. Thus every g_S is constant. The same sufficiency holds for r=0,n.

For k=2 or n-2 and r,n-r>=2 the first two levels are constant, equivalently equal diagonal and equal squared off-diagonal moduli; this is exactly an n-line ETF (using the Parseval frame representation). Conversely all D_S(t) for k=2 are equal as polynomials in t. For k=n-2 use Jacobi's identity det M_S=det M det(M^(-1))_(S^c), and M^(-1)=t^(-1)I-[t(t+1)]^(-1)P. Uniform first and second levels make complementary determinants uniform for every t, so logarithmic derivatives are equal. k=1,n-1 use the same reasoning with l=1; this includes all 0<r<n. Compactness of the orthogonal/unitary orbit and continuity of min_S g_S make every forbidden equality strictly nonattained.

## 7. Complex interior companion (exact classification, no numerical gap claimed)

Let both multiplicities >=2 and both subset sizes >=3. Equality forces all w_i=q, all |P_ij|^2=C>0 and every real triple product=tau, by sections 3-4. The strictly positive gamma implies |tau|<C^(3/2). Conjugate P by a diagonal unitary so all P_1j=s=sqrt(C)>0 for j>1. Then Re P_jl=tau/C for j,l>1, so P_jl=s exp(+/- i theta) with theta in (0,pi), cos theta=tau/C^(3/2). Orient the tournament on vertices 2,...,n by j->l when P_jl=s exp(i theta). The imaginary part of (P^2)_1j=P_1j gives equal in- and out-degrees at every vertex, because sin theta>0. A regular tournament with at least three vertices has a directed triangle: if no such triangle then the orientation relation is transitive, giving a total order with unequal degrees. Along a directed triangle the real product is s^3 cos(3theta), which must equal tau=s^3 cos theta. Therefore 4 cos theta(cos^2 theta-1)=0, forcing cos theta=0. Thus tau=0, q=1/2, n=2r. Conjugate again by diag(1,i,...,i); now every off-diagonal is pure imaginary +/-i s. The projection is (I+iA/sqrt(n-1))/2 with A real skew, off-diagonal +/-1, diagonal zero. Squaring proves A^2=-(n-1)I, equivalently AA^T=(n-1)I. Conversely every such A yields a rank-n/2 projection with constant first, second, and third levels (pure imaginary triple products have zero real part). Hence equality holds at k=3 and n-3 by the polynomial determinant and Jacobi arguments.

If 4<=k<=n-4, the above necessary form has r=n-r>=4; apply (7) for l=4, with the same strict slope proof, to get constant fourth-order minors. For a four-set J, expansion gives
det(I_4+i A_J/sqrt(n-1))=1-6/(n-1)+det(A_J)/(n-1)^2,
because odd minors of the skew matrix vanish and its 2-minors equal one. Thus det A_J would be constant. Each is the square of its Pfaffian, a sum of three signed units, so is 1 or 9. On the other hand A's eigenvalues are +/-i sqrt(n-1), each n/2 times, so det(I+zA)=(1+(n-1)z^2)^(n/2). The mean four-minor is binom(n/2,2)(n-1)^2/binom(n,4)=3(n-1)/(n-3), strictly between 1 and 9 for n>=8. This contradiction proves the full complex classification.

## 8. Evidence, prior work and scope

The analytic proof is self-contained using determinant expansion, elementary polynomial coefficient comparison, positivity, projection identities and compactness. No numerical experiment is a premise. The classical marginal identity (5) is a generating-function version of the DPP inclusion law; see Kulesza and Taskar, *Determinantal Point Processes for Machine Learning*, 2012, section 5.2.3. Classical frame and erasure work (Holmes-Paulsen 2004, Bodmann-Paulsen 2005, Hoffman-Solazzo 2012, arXiv:1107.2267) already establishes the real/complex distinction and the skew-conference family in related 3-uniform frame problems. We do not claim those frame classifications as novel. The new contribution here is the strictly negative conditional marginal slopes at all finite contrasts, quantitative inversion from a near-constant inverse-trace objective, and the explicit all-interior spectrum-only gap plus equality transfer for the Fornace functional. Scoped 2026-12-08 searches on the literal source, two-level Nyström tightness and frame erasure/marginal literature did not locate the gap theorem; priority remains to be independently reviewed. The Director pair theorem and A7 rank-two result remain stronger for k=2,n-2, and are not replaced.

[Exact rational checker](../sims/interior_gap_agent88.py) PASS locally: 3003 scalar parameter cases and 200 exact rational projection/subset cases (including diagonal projections and Householder rotations, all feasible interior k for n=6..9, two contrasts). It checks the explicit constants, negative diagonal derivatives, conditional identities and the inequality (1). [Lean scalar checks](../sims/InteriorGap88.lean) PASS locally in 4.36.0-rc2: eight declarations, each reports only propext, Classical.choice, Quot.sound. The determinant, coefficient-slope, matrix and complex tournament bridges are analytic, not claimed kernel-formalized. The unrestricted arbitrary-spectrum question remains open; no original count increment.
