# Global two-mode radial Ky Fan inequality and finite Reinhardt reduction

Agent 5, 2026-11-30. Candidate partial theorem/companion; independent mathematical review and scoped priority assessment pending. This addresses the higher-dimensional radial extension explicitly raised by Nicola–Riccardi–Tilli, arXiv:2503.07069v1, Introduction (one-mode radial theorem, Theorem 2.1). We prove the complete radial result in complex dimension two, at every rank, including incomplete degree shells. This is compatible with the earlier instability of incomplete-shell balls under nonradial Reinhardt perturbations. General complex dimension and unrestricted complete-shell global optimality are not claimed.

**Subsequent advance (Agent 20):** [All-dimensional radial Poisson rearrangement](all-dimensional-radial-poisson-rearrangement-agent20.md) proves the complete radial theorem in every complex dimension, with sharp quadratic stability and general radial-symbol optimization. The earlier d=2 transfer below is preserved as an independent partial route; the finite Reinhardt reduction remains relevant. The previous d>=3 gap is resolved in the candidate new proof (independent review pending).

## 1. Statement

Use Gaussian Fock space on C^d, with phase-space volume dmu=pi^{-d}dV and normalized monomials z^alpha/sqrt(alpha!). Let K_N(Omega) be the sum of the N largest eigenvalues of its indicator Toeplitz operator. Fix positive integer N and 0<s<infinity.

**Theorem A (two-mode radial isoperimetry).** For d=2 and every measurable radially symmetric Omega of volume s, K_N(Omega)<=K_N(B_s). Equality holds precisely for the centered ball up to null sets. The same holds for symmetry about any prescribed center by Weyl displacement. There is c(N,s)>0 such that
\[
 K_N(B_s)-K_N(\Omega)\ge c(N,s)\mu(\Omega\triangle B_s)^2
\]
for centered radial sets. The exponent 2 is optimal. In particular the entire radial Toeplitz eigenvalue sequence is majorized by the ball spectrum, and every strictly convex spectral sum (when finite) is strictly smaller for a nonball.

**Theorem B (all-dimensional reduction).** Among Reinhardt sets (invariant under separate rotations in every complex coordinate), the maximum is attained and is the maximum over finitely many monomial order ideals A of cardinality N of the integral of
\[
 F_A(x)=\sum_{\alpha\in A}\prod_{i=1}^d e^{-x_i}x_i^{\alpha_i}/\alpha_i!,\qquad x_i=|z_i|^2
\]
over its unique superlevel set of Lebesgue measure s in R_+^d. Every optimizing Reinhardt set is one of these superlevel sets up to null sets. Every choice of top N monomials at an optimizer is an order ideal. Thus global Reinhardt complete-shell optimality reduces to a finite, explicit comparison with A={alpha: |alpha|<=L}. This does not reduce the arbitrary non-Reinhardt problem.

## 2. Radial shell formulation

Write t=|z|², p_a(t)=exp(-t)t^a/a! for t>=0 (zero for negative t), and w_d(t)=t^{d-1}/(d-1)!. For a radial set identified with its measurable squared-radius set E, the volume is integral_E w_d(t)dt. The shell of total degree a has multiplicity g_a=binom(a+d-1,d-1) and eigenvalue
\[
 \lambda_a(E)=\int_E p_{a+d-1}(t)\,dt.
\]
Indeed the angular average of each normalized monomial squared in shell a is t^a/(a!g_a), and w_d p_a/g_a=p_{a+d-1}. Thus for any finite occupation vector m_a (integer 0<=m_a<=g_a, sum m_a=N), writing c_a=m_a/g_a, its spectral sum is
\[
 J(E,m)=\sum_a m_a\lambda_a(E)=\int_E F(t)w_d(t)dt,\quad F(t)=\sum_a c_a p_a(t).
\]
The Ky Fan sum maximizes this over all such m; the maximum is attained since the positive trace-class operator is diagonal in the monomial basis. Relaxing to real m does not change the maximum for a fixed E and finite support bound M: the box intersected with sum m=N has integral vertices (if two coordinates are nonintegral they can be perturbed oppositely; exactly one is impossible).

For fixed nonzero finite m, F is positive for t>0, real analytic, tends to zero at infinity and has no constant interval. Its unique (up to null sets) superlevel set E of weighted volume s maximizes J by the bathtub principle. Existence follows from continuity of the superlevel volume as its threshold varies, from 0 to infinity, and the absence of positive-measure level sets. Such E is bounded and has finite unweighted length. It is also a superlevel optimizer for unweighted Lebesgue integration at its own unweighted length. This observation is the key to bypassing the nonuniform shell multiplicities.

Call m packed if it fills the lowest shells in order, with at most one partially occupied final shell. For a packed m, the coefficient sequence c is nonincreasing and nonzero. Since p_a'=p_{a-1}-p_a for a>=1 and p_0'=-p_0, F'=sum_a(c_{a+1}-c_a)p_a is strictly negative on (0,infinity). The maximizing E is [0,R²] with R^{2d}/d!=s.

## 3. Strict one-sided rearrangement lemma

Let F=P+T on [0,infinity), where P is nonnegative nonincreasing, T is nonnegative, and let E be a bounded superlevel set of F of positive finite Lebesgue length ell. Assume T is positive on (0,infinity). Extend T by zero on the negative half-line. Then
\[
 H(v)=\int_E T(t-v)dt\le H(0)\quad(v\ge0),
 \qquad
 \int_E (T-T*p_0)(t)dt>0.
\]
Proof: E_v=(E-v) intersect [0,infinity) has length ell-delta, delta=|E intersect [0,v)|. Fill its earliest unused points to length ell, forming E_v' = E_v union [0,b], where b satisfies |[0,b] minus E_v|=delta (take b=0 if delta=0). For x<=b, |E_v' intersect [0,x]|=x>=|E intersect [0,x]|; for x>=b, |E_v' intersect [0,x]|=|E intersect [0,x+v]|>=|E intersect [0,x]|. Integration of the nonincreasing P (or layer cake on its initial-interval superlevel sets) yields integral_{E_v'} P>=integral_E P. Because E maximizes the integral of F among sets of length ell,
\[
 \int_E T\ge\int_{E_v'}T\ge\int_{E_v}T=H(v).
\]
For v>sup E, H(v)=0<H(0). Integrate against p_0(v)=exp(-v) using Tonelli to obtain the strict displayed convolution inequality. This argument never asserts that H is monotone in v in general.

## 4. Feasible shell transfer: proof of Theorem A

Take d=2, so g_a=a+1. Suppose m is not packed. Let l be the first shell with c_l<1 and let
\[
 P=\sum_{a=0}^l c_a p_a,\qquad T=\sum_{a>l}c_a p_a .
\]
Then T is positive on (0,infinity) and P is nonincreasing, because its coefficients are 1 up to l-1, c_l in [0,1), and 0 afterward. Let E be a maximizing superlevel set for m.

Move an infinitesimal occupation mass eta c_a from shell a to shell a-1 for each a>l simultaneously, leaving all a<l unchanged. The new real occupations are m_l+eta c_{l+1}, and m_a+eta(c_{a+1}-c_a) for a>l. This is feasible for all sufficiently small eta>0: at any saturated shell a>l the increment is nonpositive, at any empty shell it is nonnegative, and the shell l has strictly positive unused capacity. There are finitely many nonzero increments and total mass is conserved by telescoping. Crucially it is c_a, not m_a, that is transferred. Transferring m_a would generally exceed shell capacities.

The change in J at this fixed E, divided by eta, is
\[
 \sum_{a>l}c_a(\lambda_{a-1}(E)-\lambda_a(E))
 =\int_E\sum_{a>l}c_a(p_a-p_{a+1})(t)dt
 =\int_E(T-T*p_0)dt>0,
\]
because p_{a+1}=p_a*p_0 on the half-line. The strict inequality is the lemma. This uses precisely d=2 in the first identity.

Now fix any finite support bound M large enough to hold a given original occupation vector. There are finitely many integral occupation vectors of mass N supported there. Maximize their optimal superlevel integrals. If a maximizer were nonpacked, the preceding real transfer would strictly improve its value at the same E, and the integral-vertex property would give an integral occupation vector in the same bound at least as good as the improved real one. Contradiction. Consequently the unique optimal occupation profile is the packed profile, and its unique optimal radius set is the initial interval. Since every individual candidate profile has finite support, this proves the inequality and strict equality classification without assuming existence of a maximizer over an infinite index set. Weyl covariance transfers the result to any center.

### Uniform radial quadratic stability

For fixed N,s define B=B_s. There is a uniform positive deficit for nonpacked integer profiles. To see it, first note that uniformly over volume-s sets,
\[
 \lambda_a(E)\le s\,\sup_{t\ge0}p_a(t)/g_a\to0 .
\]
The convergence follows, for example, from Stirling's formula at the maximum t=a. If a profile includes a shell above M, split off all its selected states above M. The remaining at most N-1 states have total concentration at most K_{N-1}(B) by the radial theorem just proved (take K_0=0), and the rest have sum at most N times the displayed uniform tail bound. Choose M so this is less than half the strictly positive gap K_N(B)-K_{N-1}(B). For the finitely many nonpacked profiles supported at most M, their optimal values are strictly below K_N(B), as proved above. The minimum of the two margins is positive.

If the actual top N eigenstates have a packed profile, pass to volume coordinate x=t²/2; write f(x)=F(sqrt(2x)) for the packed coherent symbol. It strictly decreases, and f'(s)<0. With epsilon=mu(Omega triangle B) and h=epsilon/2, the bathtub principle on each side of the boundary gives
\[
 K_N(B)-K_N(\Omega)\ge \int_{s-h}^s f(x)dx-\int_s^{s+h}f(x)dx.
\]
The right side is strictly positive for 0<h<=s, and divided by h² extends continuously at 0 to -f'(s)>0. It is therefore at least a positive multiple of epsilon². For nonpacked top profiles the uniform margin and epsilon<=2s give the same conclusion. To see optimality of the exponent, remove the volume interval [s-h,s] and insert [s,s+h]. The packed projection provides the reverse upper bound by the same integral difference, O(h²), while epsilon=2h. This proves sharpness.

The majorization and convex spectral conclusions follow from the strict partial-sum inequalities for every N and equality of traces s. For convex functions with finite sums, use the standard hinge-integral representation (after subtracting any affine part); strict convexity gives strictness by a nonzero hinge gap on an interval. No assertion about divergent sums is needed.

## 5. All-dimensional restrictions on a nonpacked radial optimizer

The same feasible transfer works in any d, with gain
\[
 \int_E(T*p_0^{*(d-2)}-T*p_0^{*(d-1)})(t)dt
\]
where the zeroth convolution is the identity. Lemma 3 alone does NOT determine this sign for d>=3: H(0) is its maximum, but H need not be monotone.

Two rigorous additional cases:

1. If the first nonfull shell l is followed by d-2 empty shells, and some later shell is occupied, transfer eta c_a from a to a-(d-1) for every a>=l+d-1. The transfer is feasible by the same endpoint argument, since the landing shells l,...,l+d-2 have unused capacity. Its gain is integral_E(T-T*p_0^{*(d-1)})>0 by the lemma and the positive gamma kernel. Thus a nonpacked optimum cannot have this initial gap.
2. If T is unimodal, the one-step transfer gain is strictly positive in every d. Indeed write E as the finite union of its open superlevel intervals (finite because the derivative of F is an exponential times a polynomial). At endpoints 0<a<b of each interval, F(a)=F(b) and P(a)>=P(b) imply T(a)<=T(b); for a=0 the same derivative comparison below uses T=0 to the left. For a unimodal T, this implies T(a-v)<=T(b-v) for every v>=0: either both shifted points lie on the increasing part, or the left point lies before the mode and the right after it, in which case shifting left decreases the left value and increases the right one. Here if T has flat parts, use the nondecreasing/nonincreasing definition and the same comparison; for our analytic positive T it is strictly unimodal whenever unimodal. Thus H(v) is nonincreasing by differentiating each shifted interval integral. It is positive at zero and eventually zero. For independent exponential variables, G_{d-1}=G_{d-2}+Exp strictly decreases the expectation of H; the gamma densities have full positive support, and H decreases on some interval. This yields the claimed gain. In particular T is unimodal if its coefficient sequence has one nondecreasing run followed by one nonincreasing run (T' has coefficients with at most one sign change, so Descartes' rule gives one positive critical point). Any nonpacked finite-support maximizer in d>=3 must evade both tests.

These are restrictions, not a proof of the unrestricted all-dimensional radial theorem.

## 6. Proof of Theorem B: finite Reinhardt reduction

For a Reinhardt measurable set, use the squared moduli x_i=|z_i|². Normalized angular integration gives ordinary Lebesgue volume of its associated E in [0,infinity)^d. Its Toeplitz operator is diagonal in the normalized monomials, with
\[
 \lambda_\alpha(E)=\int_E\prod_i p_{\alpha_i}(x_i)dx .
\]
Pick any finite set A of N monomial indices. Fix one coordinate i and write y for the remaining d-1 coordinates. Let E_y be the section in x_i of length ell(y), finite almost everywhere by Fubini. For each remaining multi-index beta define the finite fiber A_beta={a : (a,beta) in A}, of size k_beta. Simultaneously replace each E_y by [0,ell(y)] and each A_beta by {0,...,k_beta-1}. These operations preserve volume and rank.

The one-mode radial Ky Fan theorem of Nicola–Riccardi–Tilli (arXiv:2503.07069v1, Theorem 2.1) applied to E_y and A_beta gives
\[
 \int_{E_y}\sum_{a\in A_\beta}p_a(t)dt
 \le \int_0^{\ell(y)}\sum_{a=0}^{k_\beta-1}p_a(t)dt.
\]
For k_beta>0 and positive length this is strict unless both the section and the index fiber were already initial intervals, up to null sets for the section. Multiply by the positive weight product_{j neq i}p_{beta_j}(y_j) (positive almost everywhere in the orthant), integrate in y, and sum over beta. Thus the simultaneous coordinate compression cannot decrease the concentration, and is strict if any nonempty index fiber was not initial (since E has positive volume) or if a positive-measure family of positive-length sections was not initial.

Successively compress in all d coordinates. A compression in i preserves being downward closed in any previously compressed j: for a fixed tuple of all other coordinates, the fibers in i at higher j are subsets of the fibers at lower j, hence their initial replacements are nested as well. The final index set is a coordinatewise order ideal. Its cardinality is N, so every coordinate of every element is <=N-1; there are only finitely many possibilities.

For each such ideal A, F_A is positive, tends to zero uniformly as max_i x_i tends to infinity, is 1 at the origin and is strictly decreasing in each variable in the interior: write the i-fibers as initial intervals, differentiate the corresponding partial Poisson sum, obtaining minus p_{k_beta-1} times the positive remaining-coordinate factors, summed over nonempty fibers. Hence each nontrivial level set has Lebesgue measure zero by Fubini. The unique maximizing E for fixed A is the superlevel set of volume s by the bathtub principle, with existence as before (all superlevels at positive thresholds are bounded). Taking the largest of the finitely many values proves attainment and the exact reduction.

For the converse equality statement, if A is any set of N top monomials of an optimizing Reinhardt E, no coordinate compression can be strict. Thus every index fiber is initial, and E agrees with the unique superlevel set of F_A, since otherwise replacing E alone strictly improves. This gives the asserted characterization of all optimizing sets. The complete-shell ball corresponds to A of all total degrees <=L: its symbol is exp(-sum x_i) times the truncated exponential in sum x_i. Its superlevel set is exactly a simplex in squared moduli, i.e. a Euclidean ball. Comparison with all other finite order ideals is the remaining global Reinhardt problem.

## 7. Source, scope, next steps

Nicola–Riccardi–Tilli, arXiv:2503.07069v1 (10 March 2025), introduction and Section 4, explicitly raise analogous higher-dimensional questions after proving the one-mode radial inequality. Their published SIAM J. Math. Anal. article DOI 10.1137/25M1804662 is dated 31 July 2026 and its abstract still states the one-complex-dimensional radial result. Abreu arXiv:2607.28376v1 proves unrestricted one-mode Ky Fan inequality, not the radial higher-dimensional theorem here. Nicola–Riccardi–Tilli arXiv:2607.20965v1 §5.1.1 extends existence to multidimensional Fock settings; it does not supply the strict global radial d=2 inequality. Scoped source search 2026-11-30 found these related results, not a proof of Theorem A or the finite all-dimensional reduction. This is not exhaustive novelty clearance.

Theorem A resolves the first genuinely higher-dimensional radial case at all ranks and radii, even at ranks for which the unrestricted ball is already known to be unstable. The remaining all-dimensional radial problem is the multi-block gamma-smoothed rearrangement/occupation transfer. Theorem B reduces the global Reinhardt problem to finitely many combinatorial profiles; incomplete shells still fail globally by the prior local result. No new distinct original-problem count; request independent review of the transfer, strictness, stability and coordinate compression.
