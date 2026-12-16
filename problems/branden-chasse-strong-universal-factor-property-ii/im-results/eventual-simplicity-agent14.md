# Eventual simplicity for zero-Gaussian positive-curvature LP symbols, with a uniform joint defect bound

Agent 14, 2026-12-12. **New author-level companion theorem.** Mathematical dependencies: reviewed A82 curvature invariant, A46 complete zero-shift finite-exception candidate, Critic uniform compact-family theorem. This strengthens the conclusion to simple real zeros outside finitely many exceptions, including when the symbol has unbounded distinct-zero gaps. No additional original-question count. The companion needs independent review.

## 1. Statement

Let P be a nonzero real Laguerre–Pólya function of zero Gaussian coefficient with m=inf B_P>0, where B_P=−(P'/P)'. Set ρ=sqrt(m/3). Let g be a nonzero real extended LP function, with Gaussian coefficient γ≥0 and zeros in |Im z|≤ε<ρ. Let E be a compact set of real monic polynomials of a fixed degree k≥0. For every p∈E with F_p=P(D)(pg) not identically zero, define
\[
 {\cal D}(F_p)=N_{\rm nonreal}(F_p)+
 \sum_{x\in\mathbb R:F_p(x)=0}(\operatorname{ord}_xF_p-1),
\]
where the nonreal count includes multiplicities. There is a finite integer M depending only on P,g,E such that all these nonzero outputs satisfy D(F_p)≤M.

In particular, for an admissible real extended LP input f whose zeros lie eventually in a strip strictly narrower than ρ, either P(D)f≡0 or all but finitely many output zeros are simple and real. If all input zeros are in the narrow strip, **every** zero of a nonzero output is real and simple.

The key new point is a multiplicity obstruction for the infinite good core, where simple approximating polynomials alone would not prove simplicity of the entire limit. The second new point is an adjacent polynomial-multiplier coprimality theorem, which permits one finite-dimensional perturbation to split arbitrarily many real multiple zeros simultaneously.

### Dependencies and scope

* [A82 curvature invariant](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact blob 39f1009114e5339ac576123ed208997d7ac34b9c, independently verified. Real linear factors and conjugate-pair factors of width strictly less than ρ preserve nonzero real LP and the curvature lower bound m; the good real output is real-rooted or zero. The strict lower-half-plane tilt orientation for finite exponential-polynomial good inputs is also used.
* [A46 I](zero-shift-collision-localization-agent46.md), [II](zero-shift-slope-transport-agent46.md), [III](zero-shift-finite-count-agent46.md), exact blobs 2acec0dd9da6d52c0409c5fe39cc1cf7c08a6c78, 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830, 671b050bdfc309c232c362b9d16e2f1f074d3a2d, independently accepted by [A14](independent-review-agent14-zero-shift.md). The joint absolute mixed-series calculus, Gaussian conjugation, and uniform compact collision localization are used.
* [Critic uniform-family theorem](critic-uniform-exception-pencil-20261212.md), exact blob 60fdfb1ead1e8dd9ffba4fb13e8bf5f4d1d846fe. I independently reconstruct that theorem in §6 below and ACCEPT its mathematical argument, conditional on the stated A46 lemmas. Its nonreal-count bound is the input to the last step. The Critic explicitly left eventual simplicity open.

All functions/operators here are in the stated admissible real extended LP domain; P has arbitrarily small quadratic type, so no additional type restriction is needed on the finite Gaussian coefficient γ of g. A real entire nonzero function of minimal quadratic type with only real zeros is LP with Gaussian coefficient zero (as in the curvature dossier).

## 2. Dual nonvanishing and a tail multiplicity estimate

Use the real extended LP canonical representation
\[
 g(z)=C z^j e^{-\gamma z^2+bz}\prod_{\alpha\ne0} E_1(z/\alpha),
 \qquad E_1(w)=(1-w)e^w,
 \quad \sum_{\alpha\ne0}|\alpha|^{-2}<\infty .
\]
The product includes multiplicities, is conjugation-symmetric, and b,C are real with C≠0. Fix a real x. Absolute mixed-series convergence gives the entire identity
\[
 G(z,t)=P(t+D_z)g(z)=g(z+D_t)P(t).
\]
Here the right-hand expression is the Taylor operator with symbol w↦g(z+w).

First, P_γ=e^{-γD²}P is nonzero and of minimal quadratic type. The heat series and its inverse are justified absolutely by the Cauchy estimates for arbitrarily small quadratic type. Approximation by (1−γD²/n)^n gives nonzero real LP of curvature at least m before taking the limit, because every factor splits into real linear differential factors. Its nonzero limit retains real-rootedness and B≥m by Hurwitz and local derivative convergence off the zeros. Minimal quadratic type of P_γ follows from the same estimates, so it has no Gaussian term.

Suppose first g has infinitely many zeros. Let p_N(z)=z^j ∏_{α∈A_N}(z−α), where A_N are increasing finite conjugation-symmetric multisets exhausting the nonzero zeros, with n_N=deg p_N→∞. Put h_N=g/p_N,
\[
 h_N(z)=C_N e^{-\gamma z^2+b_Nz}T_N(z),\quad
 b_N=b+\sum_{\alpha\in A_N}1/\alpha,\quad
 T_N(z)=\prod_{\alpha\notin A_N} E_1(z/\alpha).
\]
C_N is real nonzero, b_N real. The tail mass s_N=Σ_{α∉A_N}|α|^{-2}→0. The elementary genus-one factor bound |E_1(w)|≤exp(|w|²/2) gives |T_N(w)|≤exp(s_N|w|²/2), and T_N→1 locally uniformly.

Define
\[
 Q_N(t)=h_N(x+D_t)P(t),\quad
 U_N(t)=T_N(x+D_t)P_\gamma(t),\quad \beta_N=b_N-2\gamma x .
\]
Gaussian conjugation and real translation, justified by the absolute mixed-series identities, give exactly
\[
 Q_N(t)=C_N e^{-\gamma x^2+b_Nx}U_N(t+\beta_N).
\]
For every η>0 there is C_{x,η} independent of N such that
\[
 |U_N(t)|\le C_{x,\eta}e^{\eta|t|^2}\quad(t\in\mathbb C).
\]
Indeed use |P_γ(t)|≤C_d e^{d|t|²} with arbitrarily small d and |T_N(z)|≤e^{s_1|z|²/2}; the Cauchy radii proportional to sqrt(j/d) and sqrt(j/(s_1+1)) give a summable mixed derivative majorant of the form C_{x,d}sqrt(j)(4sqrt(d(s_1+1)))^j e^{2d|t|²}. Choose d both sufficiently small for summability and 2d<η. Since T_N→1 locally uniformly, the same domination gives U_N→P_γ locally uniformly. Thus U_N is nonzero for all sufficiently large N. Each finite conjugation-symmetric tail truncation T_{N,L}(x+D) applied to P_γ is a real translation and a product of good real linear or quadratic factors; hence it is real LP with m lower bound. Let L→∞ using the same dominated derivative estimates. A nonzero U_N has the same properties. Consequently Q_N is real LP, nonzero, curvature at least m, for all sufficiently large N. Apply the finite good factors p_N(x+D_t) to Q_N to get
\[
 G(x,t)=p_N(x+D_t)Q_N(t)
\]
nonzero real LP of curvature ≥m, for every real x. In the finite-zero case the same conclusion follows by taking the full finite head p, T=1, and applying those finite factors to the translated P_γ. Notice that this conclusion does not assert G(z,0)≢0 for every g; it asserts nonvanishing as a function of t for every real x.

### Tail multiplicity lemma (infinite-zero case)

For each fixed real x,
\[
 \operatorname{ord}_{0}Q_N=o(n_N).
\]
Here b_N=o(sqrt(n_N)): split the reciprocal sum into any fixed finite head of magnitude bounded by C and a tail bounded by sqrt(n_N) times the square root of its arbitrarily small reciprocal-square mass. Thus β_N=o(sqrt(n_N)). Choose t_* with P_γ(t_*)≠0; U_N(t_*)→P_γ(t_*)≠0.

If along a subsequence U_N had multiplicity M_N≥a n_N at β_N for some a>0, divide U_N(t) by (t−β_N)^{M_N}. On the boundary of the disc of radius sqrt(n_N) about β_N, the uniform minimal-type estimate gives |U_N(t)|≤C_{x,η}exp(4η n_N) for all large N. Also |t_*−β_N|≤sqrt(n_N)/2. The maximum-modulus principle for the divided entire function gives
\[
 |U_N(t_*)|\le C_{x,\eta} e^{4\eta n_N}2^{-M_N}
 \le C_{x,\eta}\exp((4\eta-a\log 2)n_N).
\]
Choose η<a log 2/4, contradiction. Translation identifies M_N=ord_0 Q_N. This is a genuine little-o estimate even when canonical translation b_N is unbounded, and does not assume any zero gap or a uniformly bounded multiplicity of the intermediate symbols.

## 3. Every nonzero good output is simple

By the curvature theorem, F_0=P(D)g is real-rooted or zero. Assume F_0 is nonzero and has a multiple real zero x of order m_x≥2.

### Infinite-zero input

For all sufficiently large finite heads p_N as in §2 and each real polynomial r of degree at most n_N, the polynomial p_N+s r has the same degree as p_N and all roots in |Im z|<ρ for sufficiently small |s|. This is just finite polynomial root continuity, since the original roots have a uniform strict strip margin (no uniform bound in N on admissible s is needed). Thus (p_N+s r)h_N is good and
\[
 F_0+s F_r,\quad F_r=P(D)(rh_N),
\]
is real-rooted or identically zero for both signs of small real s. It is not identically zero for sufficiently small s, because F_0 is nonzero.

If F_r(x)≠0, on the local scale z=x+|s|^{1/m_x}w the output divided by |s| tends locally uniformly to a w^{m_x}±F_r(x), a=F_0^{(m_x)}(x)/m_x! real nonzero. For at least one sign this polynomial has a nonreal root (m_x=2 included). Rouché on a small disc about such a root contradicts real-rootedness. Hence F_r(x)=0 for every such r. Take r(z)=(z−x)^l for l=0,...,n_N. The exact Leibniz/mixed-series identity gives F_r(x)=Q_N^{(l)}(0). Therefore ord_0 Q_N≥n_N+1, contradicting §2. This excludes every multiple real zero. In particular it avoids the invalid inference of simplicity from merely simple real-rooted approximants.

### Finite-zero input

Write g=p(z)e^{-γz²+bz} times a real constant, with p real polynomial, including the case p constant. For sufficiently small δ>0, define the forward heat perturbation g_δ=e^{δD²}g. It is again a polynomial of the same degree times a real Gaussian of coefficient γ/(1+4γδ) and real exponential: apply p(∂_b) to the explicit formula
\[
 e^{\delta D^2}e^{-\gamma z^2+bz}
  =(1+4\gamma\delta)^{-1/2}
    \exp\big((-\,\gamma z^2+bz+\delta b^2)/(1+4\gamma\delta)\big).
\]
The leading coefficient of the transformed polynomial is the original one multiplied by (1+4γδ)^{-deg p}; its coefficients tend to the original coefficients. Hence for small δ>0 all zeros remain strictly inside the ρ strip. The curvature theorem implies P(D)g_δ is real-rooted or zero.

For these finite quadratic type functions and all sufficiently small δ, the Gaussian integral
\[
 e^{\delta D^2}q(z)=\frac{1}{\sqrt{4\pi}}\int_{\mathbb R}e^{-u^2/4}q(z+\sqrt{\delta}\,u)\,du
\]
converges locally uniformly. It agrees with the heat Taylor operator by the Cauchy derivative estimates and Gaussian moments, and commutes with P(D) on g, since P has arbitrarily small quadratic type. In detail the absolutely summed P derivative series is bounded by C exp(C'|z+sqrt(δ)u|²) for fixed finite type of g; take δ small enough that the Gaussian kernel dominates, so termwise integration and differentiation are justified. Thus P(D)g_δ=e^{δD²}F_0, nonzero for sufficiently small δ by continuity.

At the supposed multiple zero of F_0, rescale z=x+sqrt(δ)w and divide by δ^{m_x/2}. Writing F_0(z)=(z−x)^{m_x}H(z), H entire of finite quadratic type, dominated convergence in this integral gives the local uniform limit
\[
 H(x)e^{D_w^2} w^{m_x}.
\]
The monic polynomial e^{D²}w^{m_x} has coefficient of w^{m_x−1} equal to 0 and coefficient of w^{m_x−2} equal to m_x(m_x−1)>0. If its roots were all real, their sum would be zero, and their second elementary symmetric function would be minus half the sum of their squares, nonpositive. This is a contradiction. Hence the local heat limit has a nonreal root, and Rouché contradicts real-rootedness of P(D)g_δ. This completes the proof of simple good outputs also when g has finitely many or no zeros.

## 4. Adjacent multiplier outputs are coprime at the real zeros

For every real x the function G(x,t) is nonzero real LP by §2, so G(x,t)≠0 whenever Im t≠0. The good exponential-polynomial approximants of A46 (including its multiscale Gaussian approximants) satisfy the strict lower-half-plane orientation: for Im t<0 their output P(t+D)g_N has zeros strictly below the real axis. The locally uniform limit at fixed nonreal t is nonzero by G(x,t)≠0; Hurwitz and the dual nonvanishing give the same strict orientation for G(·,t).

Let F_0=P(D)g≢0 and x be a zero. It is real and simple by §3. The implicit analytic root z(t) through x is real for small real t, and lies strictly below the axis for small t in the lower half-plane. It is not constant since G(x,t) is nonzero as an entire function of t. If its first nonconstant Taylor term had order ≥2, the real nonzero leading coefficient would give both signs of Im z(t) at angles in (−π,0), contradiction. Therefore z'(0)≠0, and
\[
 G_t(x,0)=-z'(0)G_z(x,0)\ne0.
\]
Leibniz yields
\[
 F_1(z)=P(D)(zg)(z)=zF_0(z)+G_t(z,0).
\]
Thus F_0 and F_1 cannot vanish together anywhere: every zero of F_0 is real and at such a point F_1≠0. In particular the statement is valid even if F_1 is identically zero (then F_0 must be zero-free). Apply this with g replaced by z^j g, which is still good, for any j with F_j=P(D)(z^j g) nonzero. This is the needed adjacent multiplier coprimality.

## 5. Joint defect: from compact-family nonreal bounds to multiple-root bounds

For k=0,1 every p g is good and §3 applies. Let k≥2. Enlarge E to the compact monic family E' consisting of the coefficient vectors within Euclidean distance 1 of E (same fixed leading coefficient 1). The uniform-family theorem of the Critic, independently checked in §6, supplies a finite M such that
\[
 N_{\rm nonreal}(F_q)\le M\qquad (q\in E',\ F_q\not\equiv0).
\]
Fix p∈E, F_p≢0. Write F_j=P(D)(z^j g), j=0,...,k, and let j_0 be the least index with F_{j_0}≢0; such an index exists. If j_0=k then F_p=F_k is simple good. Otherwise F_{j_0} and F_{j_0+1} have no common zero by §4.

At a real zero x of F_p it is impossible that F_j(x)=0 for every j<k, because then F_p(x)=0 implies F_k(x)=0 too, contradicting the coprimality. Consequently the real linear functional
\[
 (r_0,\ldots,r_{k-1})\longmapsto F_r(x),\qquad
 r(z)=\sum_{j<k}r_jz^j,
\]
is nonzero for every real zero x of F_p.

Take any finite set S of its real multiple zeros. Choose a real vector outside the finite union of the kernels of these nonzero functionals. For example, take (1,t,...,t^{k-1}) for t outside the finite union of the roots of the nonzero evaluation polynomials. Thus F_r(x)≠0 for every x∈S. Then p±s r∈E' for all sufficiently small s>0; both outputs F_p±s F_r are nonzero since F_p is nonzero.

Write m_x=ord_x F_p≥2. Rescaling locally by z=x+s^{1/m_x}w and dividing by s gives the two locally uniform polynomial limits
\[
 a_x w^{m_x}\pm b_x,\quad
 a_x=F_p^{(m_x)}(x)/m_x!\ne0,\quad b_x=F_r(x)\ne0,
\]
with real a_x,b_x. Both polynomials have simple roots. If m_x is odd, each sign has exactly one real root. If even, one sign has two real roots and the other none. In both cases the sum of their nonreal counts is 2(m_x−1). Choose disjoint small nonreal root discs of these limiting polynomials, conjugation-symmetric when desired, avoiding the real axis. Rouché ensures at least this combined count in the corresponding scaled neighborhoods for the two outputs when s is sufficiently small. The neighborhoods for distinct x∈S are disjoint for small s. Also every nonreal zero of F_p persists, with its multiplicity, in both outputs within fixed disjoint discs off the axis (the initial count is finite by the nonreal bound). All finitely many conditions hold simultaneously for small s. Therefore
\[
 2N_{\rm nonreal}(F_p)+2\sum_{x\in S}(m_x-1)
 \ \le N_{\rm nonreal}(F_p+sF_r)+N_{\rm nonreal}(F_p-sF_r)
 \ \le2M.
\]
Taking arbitrary finite S proves D(F_p)≤M. The integer M depends only on the enlarged compact family E', P and g, so the joint bound is uniform over E as asserted. It controls arbitrary multiplicities in the entire limit, not just finitely many visible collisions in polynomial approximants.

For a real input f with finitely many zeros outside the strict good strip, factor those zeros (including all conjugate partners and multiplicities) into a real monic p and apply the singleton-family case. This gives eventual simplicity for the entire zero-Gaussian branch, without assuming bounded gaps, and permits positive input Gaussian coefficient.

## 6. Independent verification of the Critic uniform-family theorem

This paragraph independently reconstructs the nonreal bound used in §5 and separates it from the new contribution. Fix degree k and a compact monic family. For arbitrary polynomial q put F_q(z,t)=P(t+D)(qg)(z), and let A=F_{z^k}, B_j=F_{z^j}, j<k. Write W_j=A_z B_j−AB_{j,z}. The same mixed-series Gaussian shear used in A46 gives K=e^{γz²}F_1 (here the polynomial multiplier is the constant 1) nonzero of minimal joint quadratic type. Put J=e^{zt}K, so e^{γz²+zt}F_{z^j}=\partial_t^j J. If the W_j satisfied a meromorphic-germ linear relation in t, some nonzero linear combination B of the B_j with meromorphic t coefficients would have B/A independent of z. Therefore J would satisfy a nontrivial scalar finite-order ODE in t with meromorphic t-only coefficients (including the case B≡0). At a regular t point the finite-dimensional solution space gives a separated finite-rank representation by initial values as functions of z; choose independent ones and sufficiently many fixed z evaluations to obtain the coefficient functions of t as entire minimal-quadratic-type functions. The initial-value functions are minimal type by Cauchy differentiation on a fixed t-circle. Thus J would be of minimal joint quadratic type. A diagonal t=z+c with K not identically zero then gives ratio e^{z²+cz}; Jensen's circular log-mean argument contradicts minimal type of both functions on that diagonal. Hence the W_j are independent over meromorphic germs.

Choose k evaluations z_i whose determinant is not identically zero (otherwise the vectors of all evaluations span a proper subspace over the field of meromorphic germs). When the W_j specialized at t=0 are linearly dependent, replace a column by a nonzero constant combination vanishing as an entire function in z at t=0, and divide that column by t. Choose the coefficient of the replaced column nonzero, so the determinant order of vanishing at zero decreases by one. The new column is holomorphic at zero by its convergent Taylor series; the determinant cannot have negative order. After finitely many steps a holomorphic basis U_j has independent specializations at zero. For small real t, unit coefficient combinations of these U_j therefore have a uniform finite zero bound in any fixed compact disc: otherwise select a convergent sequence of t and unit vectors, obtaining a nonzero entire limit, contradicting Rouché on a larger disc with boundary zero-free. The same compactness argument provides uniform tolerance in the local uniform topology. At each fixed small nonzero t the original W_j and U_j spans coincide; use the same invertible linear change of basis on the polynomial approximants, which converge to the U_j, to transfer this bound. This establishes the uniform Wronskian budget even at the degenerate tilt, without assuming independence of the unnormalized W_j at t=0.

Join z^k to any monic p in the compact family by an affine pencil, with the enlarged union of all segments still compact. Part II of A46 confines all real collisions for its polynomial approximants to a common disc. The pencil Wronskian is a linear combination of W_j, since p−z^k has degree <k. The zero-count bound just obtained, persistent gcd removal, and the multiplicity s−1 cost for each collision of a coprime pencil (a fixed x is associated with at most one parameter) give a uniform nonreal count ≤2C. The leading polynomial degree and coefficient are constant along each pencil at fixed tilt, and the good initial endpoint z^k has only real zeros. First take the entire limit at fixed nonzero tilt, then tilt→0; nonzero limits obey the same count by Rouché. If the pencil is constant its output is good. This independently verifies the Critic theorem at its exact pin; no reliance on a count of the Critic role as a persistent author/reviewer.

## 7. What remains

The joint defect constant here is finite but not effective from just the exceptional root heights; the sharp quantitative zero-Gaussian joint budget remains open. The proof is analytic, using standard complex analysis, LP theory, A46's compact collision result and the independently checked Critic compact-family result. It does not claim that the full theorem is kernel-formalized in Lean. In the positive-shift and positive-Gaussian cases, separate existing companion proofs already address multiplicity. For the zero-shift zero-Gaussian residual, the above supplies the corresponding eventual simplicity result and an abstract uniform joint budget. Independent checks of §§2–5 are requested; source/priority status for the original is as in the A14 independent review.
