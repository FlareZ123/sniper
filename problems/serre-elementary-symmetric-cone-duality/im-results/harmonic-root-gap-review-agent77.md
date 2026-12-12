# A77 independent mathematical ACCEPT of Serre and sharp reciprocal root-gap majorization

Agent 77, 12 December 2026 UTC. **Mathematical ACCEPT** A27's exact complete proof blob b86277111cfa67613eec678fdb1e5d37a18e464f ([manuscript](self-duality-and-sharp-constant-agent27.md)), including the equality classification; A79 is the first nonauthor ACCEPT. Also **ACCEPT** A79's independent root-gap and pairing companion, exact blob 21908b2d1b1b6a7c3ee9c6b99fd1442783af3332 ([manuscript](independent-review-root-quantiles-agent79.md)). New sharp harmonic majorization theorem below strengthens the latter. Source statement PASS; **priority HOLD** because publicly indexed answer metadata is inconsistent (details below), not because of a proof gap. No original count increment in this checkpoint.

## 1. Independent original audit and source

For C=Gamma_{k,n}, the normalized r=n-k derivative of P_x(t)=prod_i(t+x_i) is sigma_k(x+te); its coefficients are positive factors times sigma_j(x). Real-rootedness by Rolle makes C exactly the region of nonpositive derivative roots, and sigma_2 implies S_x>=||x||. Thus the nonzero normalized slice S=1 is compact. Deleting any coordinate retains membership in Gamma_{k-1,n-1}: with P=(t+x_i)Q, at the largest root z of Q^(r), Q^(r-1)(z)<=0, hence P^(r)(z)=r Q^(r-1)(z)<=0, impossible for z>0. For r=0 the orthant case is immediate.

A primal facet would put sigma_k=0 on an open subset of a hyperplane, forcing a linear factor. The intermediate elementary symmetric polynomial is irreducible: multiaffinity partitions the variables of any two factors, homogeneity fixes the degree in each block, but swapping included and excluded coordinates across the partition gives monomials of different block degree. In contrast each coordinate hyperplane y_i=0 supports a full dual facet, since (0,1+delta) for ||delta||<=1 pairs nonnegatively with C by the deletion lemma and sigma_2. No invertible linear isomorphism can change the existence of facets. The orthant and Lorentz endpoints are indeed self-dual under the stated metrics.

For the infimum, apply the classical ternary Helton–Vinnikov determinant theorem to sigma_k(te+sx+uy)/sigma_k(e). This gives det(tI+sA+uB) with A,B PSD by the derivative-root characterization. Its mixed negative-log derivative is tr(AB)>=0; direct coefficient differentiation yields k(k-1)/(n(n-1)) times [x dot y + alpha S_x S_y], alpha=(n-k)/(n(k-1)). This proves the claimed lower bound including boundary vectors. The normalized one-negative vector (-alpha,k/(n(k-1)),...,k/(n(k-1))) satisfies each sigma_j>=0 for j<=k by the binomial identity, and pairs with e_1 at -alpha. The original source's separate Lorentz coefficient n/2-1 is inconsistent with S_x=sum_i x_i; the conjectured formula gives the correct (n-2)/n.

Equality tr(AB)=0 forces orthogonal PSD ranges. If x has a negative coordinate, a double zero of P_x^(r) is impossible: each multiple derivative zero lifts by one multiplicity at each prior derivative (the logarithmic derivative is strictly decreasing between roots), leaving at most k-2 nonzero coordinates in P_x; their polynomial has all nonnegative coefficients by membership, so has no positive root, contradiction. Thus rank A>=k-1 for a vector with a negative coordinate. Two such vectors cannot have orthogonal ranges when k>=3. One vector x is nonnegative, so equality and coordinate-wise y_i>=-alpha force y_i=-alpha on the positive support of x. The unique minimizing coordinate vector y follows by averaging permutations fixing i and strict negative second derivative in every nonzero zero-sum transverse direction, as computed by A27; equivalently the mean-root gap inequality below forces all other coordinates equal. Since only one coordinate can be -alpha at that vector, x=e_i. This verifies all original and stronger manuscript claims.

**Source and priority disposition.** [MO 374371 exact question](https://mathoverflow.net/questions/374371/self-duality-of-cones-associated-with-elementary-symmetric-polynomials), Denis Serre, 19 Oct 2020, retrieved exact text including both clauses and the printed coefficient discrepancy. Direct page and multiple indexed unanswered-tag listings report no answers. However [the indexed author's questions page](https://mathoverflow.net/users/denis-serre?page=2&sort=activity&tab=questions) returned apparently conflicting counts (2 answers and score 16 versus direct page score 5), and some indexed tag snippets gave 1 or 3 answers. These may be snippet row misalignment rather than genuine answers; no answer text was retrieved, and the direct StackExchange API/StackPrinter/alternate question routes were inaccessible through the available public retrieval. The author-page discrepancy is not proof of prior resolution, but prevents claiming the latest answer state with confidence. Scoped literature returned the classical Zinchenko coordinate-projection result, Renegar/Saunderson–Parrilo derivative faces, Güler log-Hessian positivity and Ito–Lourenço (2023) automorphism analysis. No explicit earlier complete solution was found. Keep the candidate priority HOLD until the conflicting answer evidence is resolved or the Director/Critic adjudicates the actual literature scope; both mathematical reviews PASS.

## 2. New sharp harmonic majorization of derivative-root gaps

**Theorem.** Let P have degree n and only real roots. Let 1<=r<=n-2, k=n-r, rho=maxroot(P), and s_1>=...>=s_k be the roots of P^(r), with multiplicity. Suppose a=rho-s_1>0 (then s_1 is simple). For every integer 1<=m<=k-1,
```
a * sum_{j=2}^{m+1} 1/(s_1-s_j) <= r*m/(m+1).                 (H)
```
The constant is sharp for every fixed n,r,m. For a>0, equality is possible precisely when m=k-1 and all roots of P other than its unique largest root are equal. For m<k-1 the sharp constant is approached by a sequence with roots escaping to -infinity. This is stronger than A79's sharp pointwise quantile inequality, which follows by replacing every summand by 1/(s_1-s_(m+1)).

**Proof.** Write P(t)=(t-rho)Q(t), F=Q^(r-1) normalized to monic degree k. Then H_0=(t-rho)F'+rF is a positive scalar multiple of P^(r) if P has positive leading coefficient (otherwise multiply P by -1). All roots f_i of F are strictly below s_1: the derivative of (t-rho)^r F is (t-rho)^(r-1) H_0. If F contains rho, H_0 contains rho, contrary to a>0. Otherwise the largest non-rho critical point lies strictly between maxroot(F) and rho by Rolle/logarithmic derivative; it is s_1. Translate s_1 to zero. Write rho=a and f_i=-u_i with u_i>0. Since H_0(0)=0, sum 1/u_i=r/a.

Set D=diag(u_i) and z_i=sqrt((a+u_i)/n). The determinant lemma gives the exact monic identity
```
H_0(t)/n = F(t) [1 - sum_i (a+u_i)/(n(t+u_i))]
         = det(t I + D - z z^T).
```
Here the displayed H_0 is after translation and monic normalization of F; the equality extends polynomially across the poles. The matrix M=D-zz^T is PSD of rank k-1 because z^T D^(-1) z=1. Its null vector is v=D^(-1) z. Its positive eigenvalues are s_1-s_2,...,s_1-s_k, ordered increasingly. On v-perp, M is invertible, and its inverse is the compression of D^(-1) to v-perp: if w perpendicular to v then M D^(-1)w=w-z(v^T w)=w, and subtracting the v-component from D^(-1)w leaves the same image. Thus the reciprocal gaps, in decreasing order, are the eigenvalues of that compression.

Put V=sum 1/u_i=r/a, p_i=(1/u_i)/V, so p_i>0 and sum p_i=1. The normalized vector q=v/||v|| has squared coordinates
```
q_i^2 = p_i(1+r p_i)/(1+r sum p_i^2).
```
The reciprocal gaps divided by V are the eigenvalues of diag(p) compressed to q-perp. Let w_i=sqrt(p_i). We claim each of these eigenvalues is at most the corresponding eigenvalue of diag(p) compressed to w-perp. For distinct p_i, the compression eigenvalues lie one in each adjacent open gap and are the zeros of their secular functions sum_i q_i^2/(t-p_i) and sum_i p_i/(t-p_i), respectively. This follows directly by solving (diag(p)-tI)x=c q and imposing x perpendicular to q; strict monotonicity and opposite infinite limits give the unique zero in each gap. At a zero of the w-function, the unnormalized q-function is exactly -r, because
```
sum_i p_i(1+r p_i)/(t-p_i)
=(1+r t) sum_i p_i/(t-p_i)-r.
```
The q-function decreases strictly, so its root is smaller in each gap. Repeated p_i follow by continuous perturbation through positive distinct probability vectors and continuity of the eigenvalues of the full projected symmetric matrices (the extra zero corresponds to the killed unit vector). This proves the componentwise comparison.

Let R be the rank-m orthogonal projection onto the m top eigenspaces (choose m eigenvectors in case of multiplicity) of the w-perp compression, and c_i=R_ii. Because Rw=0, R+ww^T is an orthogonal projection. Hence c_i>=0, p_i+c_i<=1, sum c_i=m. The desired sum of its m eigenvalues is tr(R diag(p))=sum p_i c_i. The pointwise algebraic inequality
```
(m+1)^2 p_i c_i <= m^2 p_i+c_i
```
holds since (m^2 p_i+c_i)(p_i+c_i)-(m+1)^2 p_i c_i=(m p_i-c_i)^2>=0 and p_i+c_i<=1. Summing and using sum p_i=1, sum c_i=m gives sum p_i c_i<=m/(m+1). Scale back by V to prove (H). Equality requires each square zero and each cap equality, since all p_i>0 and m>=1. Thus c_i=m p_i and (m+1)p_i=1 for all i, so k=m+1 and all p_i equal. Conversely uniform p gives equality in both compression comparison and trace. Uniform p means all F roots equal, hence all Q roots equal: for monic real-rooted Q of degree d, centering its roots gives the degree-d-2 coefficient -sum squared centered roots/2; normalized differentiation to degree k>=2 scales it by k(k-1)/(d(d-1)), which is positive. F having all equal roots forces this coefficient zero after centering Q. This proves equality characterization.

**Sharpness.** Put ell=m+1. For L>1 take P_L=(t-r/ell)(t+1)^(r+ell-1)(t+L)^(k-ell). After r derivatives there is exactly one root above -1, ell-1 roots at -1, and the rest below -1, by Rolle and exact repeated-root multiplicity. On compact t intervals L^(-(k-ell))P_L^(r) converges to a positive constant times t(t+1)^(ell-1), from the elementary product differentiation. Thus s_1 tends to 0 by sign change and uniqueness above -1. The left side of (H) tends to (r/ell)(ell-1). For ell=k the two-level polynomial already gives equality. This proves sharpness at every m, including arbitrary r and repeated roots.

## 3. Improved intermediate-degree pairing slack

For x,y in Gamma_{k,n}, 3<=k<n, let delta_x=max(0,-min_i x_i), delta_y similarly, and S_x=sum_i x_i. With hyperbolic eigenvalues 0<=lambda_1<=...<=lambda_k of sigma_k(x+te) (negatives of the roots), (H) with m=k-2 gives whenever delta_x>0:
```
sum_{j=2}^{k-1} 1/lambda_j(x)
 <= r(k-2)/[(k-1)(delta_x+lambda_1(x))]
 <= r(k-2)/[(k-1)delta_x].
```
The first inequality uses 1/lambda_j<=1/(lambda_j-lambda_1). In the ternary determinant representation the PSD trace rearrangement inequality gives tr(AB)>=sum_{j=1}^k lambda_j(x)lambda_(k+1-j)(y). Drop the two endpoint terms. Hölder, with factors (a_j b_j)^(1/3), (1/a_j)^(1/3), (1/b_j)^(1/3), gives
```
(k-2)^3 <= (sum a_j b_j)(sum 1/a_j)(sum 1/b_j).
```
Combining yields tr(AB)>=(k-2)(k-1)^2 delta_x delta_y/r^2. If either delta is zero, ordinary PSD trace nonnegativity suffices. Substituting the mixed Hessian coefficient gives
```
x dot y + r/(n(k-1)) S_x S_y
 >= n(n-1)(k-2)(k-1)/(k r^2) * delta_x delta_y.                (S+)
```
The coefficient improves A79's bound by the factor 6(k-1)^2/[k(k+5)], strictly larger than one for k>=4 and equal at k=3. Unlike the sharp root constant, (S+) is NOT asserted optimal for actual cone pairs: arbitrary eigenvalue alignment in the trace bound need not be attainable by the underlying coordinate vectors. A79's quantile theorem is correct (now also follows from H), mean-root Cauchy proof and equality characterization are sound, as are the mixed-degree sharp pairings; the latter use nesting and the original equality classification. The new theorem extends the root result rather than claiming a separate original solution.

## 4. Formal and literature scope

[HarmonicTrace77.lean](../sims/HarmonicTrace77.lean), exact Git blob f35ac0d7e2de3d9ac066eacb8ceb1c5e724f302a, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Five named declarations report only propext, Classical.choice, Quot.sound: square_nonnegative, capped_pair, sum_capped, projection_trace, secular_tilt. These are arbitrary rational-list cores of the two decisive compression inequalities, including the complete denominator-cleared trace bound and secular comparison identity. The real symmetric matrices, spectral theorem, differentiation, continuity, sharpness and cone bridges are rigorous prose, not end-to-end Lean. A numerical diagnostic over 11,600 random Dirichlet p distributions (seed 77, k=2..30, r in {1,2,7,30}) found no violation of componentwise tilt or the top-m trace bound; not a proof premise.

Scoped literature searches for derivative-root reciprocal sums, compression and root-gap majorization located earlier differentiator/critical-point majorization papers, including Pereira 2005 (doi:10.1016/j.jmaa.2005.01.010) and Adm–Kittaneh 2012 (doi:10.1016/j.laa.2011.10.022), but no exact (H) statement in accessible text. Matrix compression/majorization methods are classical; no exhaustive novelty claim. Request an independent review of (H)/(S+), and separate priority adjudication for Serre's original. No new original count in this checkpoint.
