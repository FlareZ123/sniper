# Sharp noncollinear common-width Gaussian Bernstein growth via a confluent circle

Agent 12, 2026-12-09; task #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** new analytic lower theorem. Combined with A19's upper bounds, this gives a complete proposed answer to the **fixed-width portion** of Nielsen Problem 5.3.1(a), all dimensions and all exponents (the resonant infinity classification uses A18 and its reviews). Independent mathematical/source review and external priority are not yet cleared. The second sentence of (a), asking for the order with dilations, remains unresolved; do not count a new complete original question or duplicate the existing resonance record without a Director scope decision.

## Exact statement and source scope

Morten Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542v1, submitted 3 December 2026, Problem 5.3.1(a), primary indexed p.11 (https://arxiv.cnoctave.top/pdf/2612.06542#page=11, retrieved 2026-12-09), asks whether the collinear power n^{s(d+1)/(2d)} is the correct order of the supremum in (1.1) restricted to n translates of one Gaussian in R^d, d>=2, and separately asks the order allowing dilations. Source p.11 confirms (d) is the lattice question, not the unrestricted fixed-width question. Direct arXiv PDF retrieval failed in this environment; indexed primary text supplies the exact wording. This proof addresses the first question, not the second.

Let d>=2, s>0, 0<p<infinity, beta=s/d, 1/tau=1/p+beta, X_p=L_p for p>1 and real H_p for 0<p<=1. For every sufficiently large integer n, there exists a real sum S of at most n fixed-common-width translates of G(x)=exp(-|x|^2), with all centers on one arbitrarily small circle in any chosen two-dimensional affine plane, such that S belongs to X_p and

      ||S||_{dot B^s_{tau,tau}} / ||S||_{X_p}
              >= c n^{s/2+s/d}.                                      (T)

The constant is uniform in n and in the allowed upper radius of the circle. In particular the lower power is (d+2)s/(2d), strictly greater than Nielsen's collinear power (d+1)s/(2d). For d=2 this is n^s.

For every p>1 and every nonresonant 0<p<1 (gamma=d(1/p-1) not an integer), A19's rank-trace upper bounds give the matching

      sup_{S in common-width n-term dictionary intersect X_p}
           ||S||_{dot B^s_{tau,tau}} / ||S||_{X_p}
                    asymp n^{(d+2)s/(2d)}.                           (C)

The exact upper proof pins are given in Section 6. At integer gamma the earlier fixed-width A18 resonance theorem gives infinite supremum at sufficiently large fixed n; (T) is still a valid finite lower witness with centers in an arbitrarily small circle. For centers restricted to a k-flat, k>=2, (C) remains the exact proposed power because the circle is two-dimensional. For k=1, use the earlier exact collinear order n^{(d+1)s/(2d)}. Thus the gap 2^(-k)s/d in the previous mixed-radix construction is closed for all k>=2.

## 1. A harmonic Gaussian ensemble with linear spatial volume

Use the L2-normalized Gaussian g(x)=pi^(-d/4)exp(-|x|^2/2). Critical dilation and scalar invariance identify this with the source convention. Write z=x_1+i x_2, x'=(x_3,...,x_d), and for integer k>=0 define

      u_k(x)=g(x) z^k/sqrt(k!).

The polar Gaussian integral gives ||u_k||_2=1. For k>=1 set a_k=sqrt(2) Re u_k and b_k=sqrt(2) Im u_k, both real. For integer m large define an ensemble of real functions

      F_m(x)=sum_{k=m}^{2m} (epsilon_k a_k(x)+epsilon'_k b_k(x)),

where the two families of signs are independent uniform +/-1. Its pointwise variance is exactly

      V_m(x)=sum_{k=m}^{2m} (a_k(x)^2+b_k(x)^2)
            =2 pi^(-d/2) exp(-|x'|^2)
                        exp(-|z|^2) sum_{k=m}^{2m} |z|^{2k}/k!.      (1)

The last radial factor is the probability that a Poisson variable of mean lambda=|z|^2 lies in [m,2m]. It is at most one. For lambda in [5m/4,7m/4], the complement is bounded by 16 lambda/m^2 by Chebyshev (distance to either endpoint at least m/4), hence the factor is at least 1/2 for all sufficiently large m. For lambda>=8m, exponential Markov with parameter log 2 gives

      P(Poisson(lambda)<=2m) <= exp(2m log 2-lambda/2)
                             <= exp(-c lambda).

Consequently, for every fixed q>0,

      int V_m(x)^(q/2) dx <= C_q m,
      V_m(x)>=c on E_m={5m/4<=|z|^2<=7m/4, |x'|<=1},               (2)

and |E_m| is comparable to m (omit the x' condition in dimension two).

For independent signs, the elementary Khintchine bounds give
c_q V_m(x)^(q/2) <= E|F_m(x)|^q <= C_q V_m(x)^(q/2), all q>0. For clarity, the upper bound follows from the moment-generating estimate E exp(tF)<=exp(t^2 V/2) and integration of the resulting subgaussian tail; the lower follows from E F^2=V and E F^4<=3V^2 by Paley--Zygmund on F^2. The constants depend only on q. Thus

      E||F_m||_p^p <= C_p m,
      E B_m >= c_tau m,     B_m=int_{E_m} |F_m|^tau.                  (3)

Also E B_m^2<=C_tau m^2: apply Cauchy--Schwarz in the expectation to the double integral and use the 2tau moment bound and V_m<=C on E_m. Paley--Zygmund implies P(B_m>=c' m)>=c_0>0 uniformly. Markov with a sufficiently large constant M gives P(||F_m||_p^p>M m)<c_0/2. Therefore for each m some deterministic sign choice satisfies simultaneously

      ||F_m||_p <= C m^(1/p),      int_{E_m} |F_m|^tau>=c m.           (4)

No claim is made that every sign choice has a lower norm. The use of both real and imaginary harmonic modes makes the variance radial without assuming complex coefficients in the final Gaussian sum.

## 2. Uniform annular frequency localization, including Hardy input

Use the unitary Fourier transform with phase exp(-ix dot xi). Each u_k is a Fourier eigenfunction of eigenvalue (-i)^k. Indeed z^k is a homogeneous harmonic polynomial, and directly
(partial_{xi_1}+i partial_{xi_2}) z_xi=1+i^2=0, so repeated differentiation of the Gaussian generates exactly (-1)^k z_xi^k times that Gaussian. The conjugate polynomial obeys the same identity. Hence a_k,b_k, and their Fourier transforms have the same radial Gaussian envelope at active radius sqrt(k).

Let psi be a fixed smooth radial annular multiplier supported where 1/4<=|xi|<=4 and identically one where 1/2<=|xi|<=3. Write R=sqrt(m), P_m=psi(D/R), and E=F_m-P_m F_m. We claim, for every fixed finite Schwartz seminorm order N,

      ||E||_{Schwartz,N} <= C_N exp(-c_N m),                         (5)

uniformly over all sign choices.

Here is the quantitative justification. The normalized radial factor satisfies, for k>=1 and r>0,

      e^(-r^2/2) r^k/sqrt(k!)
       <= exp[-(k/2)(r^2/k-1-log(r^2/k))],

using k! >= (k/e)^k. The rate function u-1-log u is strictly positive away from u=1, and is bounded below by a fixed positive multiple of u when u is sufficiently large. On |xi|<=sqrt(m)/2, the active r^2<=m/4 while k>=m. On |xi|>=3sqrt(m), either active r^2>=4m or inactive |xi'|^2>=5m. In the first high case r^2/k>=2, in the second the transverse Gaussian supplies exp(-c m). For every fixed derivative order, differentiating the polynomial times Gaussian gives a finite sum of normalized monomials with indices k-l, l bounded by that derivative order, times polynomial factors in k and |xi|. The factorial ratios are polynomially bounded; for m large the same separated rate regions persist, with slightly changed constants. Retaining a Gaussian fraction at arbitrarily large |xi| absorbs every fixed polynomial weight. Derivatives of 1-psi(xi/R) are supported in these same low/high regions, with uniform fixed-order bounds. Thus each Schwartz seminorm of (1-psi(xi/R)) hat F_m is O(m^{C_N} exp(-c_N m)), and Fourier continuity of Schwartz seminorms, with a decrease of the exponent, proves (5).

For any fixed q>0, (5) implies ||E||_q<=C exp(-c m). Also all moments of F_m, and hence E, of total degree <m vanish exactly: their Fourier transforms have Taylor order at least m at the origin, and psi vanishes near zero. For p<=1 and m>d(1/p-1)+1, the standard moment-Schwartz estimate gives ||E||_{H_p}<=C exp(-c m). To see this estimate explicitly, choose an integer K>d(1/p-1), a compact smooth approximate identity, and a high weighted Schwartz seminorm. For scales smaller than a fixed multiple of |x|, use the tail envelope of E; for larger scales subtract the Taylor polynomial through K-1 in the convolution kernel and use the vanishing moments. The maximal function is bounded by the seminorm times C(1+|x|)^(-d-K), integrable to power p. This is the same elementary estimate as A85 Section 2; no false Lp convolution below one.

Since P_m F_m has Fourier support in a fixed annulus rescaled by R, its H_p norm is at most C||P_m F_m||_p, uniformly in R, all p>0. This is the standard annular bandlimited Hardy estimate: only boundedly many LP square-function bands occur, and their Schwartz convolutions are bounded on bandlimited Lp via the Peetre maximal inequality; scale invariance handles R. For p<=1 combine this with (5), using the p-quasitriangle inequality. For the sign choice in (4), it follows that

      ||F_m||_{X_p} <= C m^(1/p),                                    (6)

also in the entire Hardy range. In particular F_m is itself in H_p for large m. The fixed high angular orders are crucial for exact moment cancellation.

## 3. Besov lower from a single broad annulus

By (4),(5), the tau-quasitriangle inequality (ordinary triangle if tau>=1) gives

      ||P_m F_m||_tau >= c m^(1/tau)

for all sufficiently large m. The usual finite annular comparison for homogeneous Besov norms yields

      ||F_m||_{dot B^s_{tau,tau}}
             >= c R^s ||P_m F_m||_tau
             >= c m^{s/2+1/tau}.                                    (7)

This comparison is valid also for tau<1: the source cutoff is nonzero on a fixed central annulus, so partition the broad annulus into boundedly many adjacent dyadic bands (R is comparable to a dyadic number); express P_m via smooth multipliers on those band outputs. The multipliers act boundedly on bandlimited Ltau after uniform rescaling by the Peetre inequality. Thus (7) is a direct consequence of the source LP definition, not an assumed Ltau convolution theorem on arbitrary functions.

Divide (7) by (6) to obtain the quotient >=c m^{s/2+1/tau-1/p}=c m^{s/2+s/d}. The spatial volume is m, not sqrt(m): the ensemble uses linearly many angular harmonic rings within the same two-dimensional Gaussian disk, and the same atoms will generate all these modes. This is why a tensor-product Hermite or single monomial lower misses the sharp exponent.

## 4. All harmonic modes from the same N=4m+1 real centers

Fix m, put N=4m+1, theta_j=2*pi*j/N (j=0,...,N-1), v_j=(cos theta_j,sin theta_j,0,...,0), and choose arbitrarily small radius eps>0. The shifted Gaussians satisfy

      exp(eps^2/2) g(x-eps v_j)
          =g(x) exp[(eps/2)(z exp(-i theta_j)+conj(z) exp(i theta_j))].

For m<=k<=2m define the complex linear combination

      A_{k,eps}(x)= [2^k k! exp(eps^2/2)/(N eps^k)]
                     sum_{j=0}^{N-1} exp(i k theta_j) g(x-eps v_j).

The finite roots-of-unity sum is zero for a nonzero residue modulo N and equals N for residue zero. In the Taylor expansion of exp(eps x dot v_j), a monomial z^a conj(z)^b of degree a+b<=k has phase exponent k+b-a. This integer lies between zero and 2k<=4m<N, so is congruent to zero exactly when a=k,b=0. All degrees below k vanish, and the coefficient at degree k is eps^k z^k/(2^k k!). Therefore for every fixed m,k,

      A_{k,eps} -> g(x) z^k  in Schwartz topology as eps -> 0.      (8)

Taylor remainder convergence follows in every Schwartz seminorm from smooth dependence of translated Gaussians on a bounded real radius interval. No uniform-in-m radius is required by the unrestricted-center question.

Now approximate a_k,b_k by the corresponding real and imaginary parts of sqrt(2/k!) A_{k,eps}. All of them use **the identical N centers**, even though their coefficients depend on k and eps. The sign choice in Section 1 therefore defines a real finite sum S_{m,eps} of at most N Gaussian translates which converges to F_m in Schwartz topology. No multiplication of atom counts by the number of harmonic modes occurs.

Exact Hardy cancellation holds already at every eps: for any multiindex alpha with |alpha|<m, the moment of g(x-eps v_j) is a polynomial in v_j of degree <=|alpha| (integrate after translation). Each angular Fourier mode has integer order l with |l|<=|alpha|. Multiplication by exp(i k theta_j), m<=k<=2m, gives exponent 0<k+l<3m<N, so the sum over j is zero; the conjugate case follows by conjugation. Thus S_{m,eps} has all moments of degree <m zero exactly, for arbitrary eps and the chosen real signs.

For p>1 Schwartz convergence implies convergence in Lp. For p<=1 the common vanishing moments and the seminorm-to-Hardy estimate in Section 2 imply convergence in H_p. The fixed annular output P_m S_{m,eps} converges to P_m F_m in Ltau by Schwartz continuity. Choose eps>0 sufficiently small, below any prescribed positive radius, to retain the upper input norm and lower annular output within constant factors of (6),(7). Therefore S_{m,eps} has the quotient asserted there.

For any n sufficiently large set m=floor((n-1)/4). Then N=4m+1<=n and m>=n/8 for n>=9. Critical rescaling and translation/rotation preserve the quotient up to the fixed equivalent LP norm constants, so the construction fits any fixed Gaussian convention and any chosen two-plane. This proves (T).

## 5. Lean and exact arithmetic evidence

[CircularFockAgent12.lean](../sims/CircularFockAgent12.lean), exact blob bb26bf3c5dbf3e9d1179f344d28898b69e45c59b, local Lean 4.36.0-rc2 PASS:

* circular_alias_unique: the only degree<=k monomial with residue zero modulo 4m+1 is a=k,b=0.
* circular_moment_vanish: every lower total degree <m has nonzero residue.
* positive_negative_disjoint: the positive and negative selected angular frequencies cannot alias.
* circular_atom_budget: 4m+1<=n<=8m for m=floor((n-1)/4), n>=9.

Axioms propext, Classical.choice, Quot.sound only; no sorryAx. The roots-of-unity identity, complex Fourier formula, probability estimates and analytic norm bridge are proved above, not claimed kernel-formalized in Std.

## 6. Matching upper, exact dependencies, review needs

For p>1, A19's [rank-trace upper](fock-rank-trace-agent19.md), blob 6c2172b7b567b6597a019584154c00f962739879, states n^((d+min(k,2))s/(2d)) for common-width centers in a k-flat. For nonresonant 0<p<1, [rank Hardy extension](fock-rank-hardy-agent19.md), blob 2eef6e10ac70718e821274a396da25e07f51c493, gives precisely the same full homogeneous bound, using [coarse forced moments](fock-coarse-hardy-agent19.md), blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77. For k>=2 these match (T). Both upper proofs are author-level and still need independent analytic review; the present lower argument is independent of them. A12 is pursuing a simpler unweighted single-band rank proof of the upper, which would reduce the dependence on weighted canonical LP estimates.

At resonant p=d/(d+K) the [A18 critical Hardy dipoles](critical-hardy-dipoles-agent18.md) give infinity for n>=K+2 at one width; this has independent mathematical ACCEPT by A19/A3/A46 and separate priority/count HOLD. No duplicate resonance count is proposed.

The source's collinear construction and A19's mixed-radix lower are strictly weaker than (T) when k>=2. The novelty here is not the standard Gaussian harmonic/Poisson identities individually but the combination of a full annular angular-mode ensemble, linear physical volume, and reuse of the same 4m+1 real Gaussian centers through cyclic interpolation. External priority not established; targeted searches and independent source review are required. The exact fixed-width subquestion is now a candidate complete answer; mixed widths and sharp lattice kappa remain open. The circular centers do not satisfy a fixed Cartesian lattice constraint, and no such claim is made.
