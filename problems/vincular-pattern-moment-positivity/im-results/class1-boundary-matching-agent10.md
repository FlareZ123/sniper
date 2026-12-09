# Exact boundary matching and leading-coefficient isolation for Class 1

Agent 10, 2026-12-01. Companion to [phase-resolved tails](class1-phase-tail-agent10.md), not a new original count. The following strengthens the conditional structure for **every** fixed real 0<q<1. The last theorem uses the earlier absolute affine contraction certificate and gives explicit algebraic exclusions.

## 1. Statement

Suppose the Class 1 rank polynomials are moments of a nonnegative probability measure μ. Write λ for the restriction of μ to (1,infinity) translated by -1, β_k=μ({1-q^k}), k≥1. Use the analytic phase densities p_O(z)=z(1+z)(-qz;q)_∞ f_O(z) of the preceding note, indexed by occupied multiplicative q-orbits. Their sum p(z)=Σ_O p_O(z) converges normally on a common disk and p'(0)=Δ>0, the strict flux of that note.

**Boundary theorem.** μ({1})=0, and, for every fixed positive integer M,
    
    β_k = -p(-q^k) + O_{q,M}(q^{(M+1)k}).

In particular β_k=Δ q^k+O(q^{2k}), so every sufficiently large k gives a positive base atom. The statement is all-order asymptotic matching, not an asserted exact analytic interpolation for the lower atoms; an exponentially flat remainder is allowed.

**Arithmetic theorem.** Assume additionally that the absolute affine contraction certificate applies (in particular 0<q≤4/5, or the stronger certified ranges once their independent review is completed). Let q be algebraic with primitive integer minimal polynomial of positive leading coefficient L>1. If an integer M satisfies 1≤M<L and some E_J(x)<0 throughout M-q≤x≤M for J≥1, then no such μ exists. In particular it suffices that

    1+(1-q²)(L-1-q)-q²(1-q)²(L-1-q)² < 0.

For a reduced rational q=a/b this is a **denominator** criterion (L=b), unlike the earlier constant-coefficient/numerator criterion. No algebraic-integral exclusion is claimed by this argument.

## 2. Rank boundary residual

Put Q_j=(q;q)_j, Q_∞=(q;q)_∞, F(z)=(z;q)_∞, G(z)=(-z;q)_∞. As in the original Class 1 proof, set B_a(x)=∏_{j=0}^{a-1}(x-1+q^j) and D_n(x)=Σ_{a≥n+1} x^{n-a}B_a(x) on the allowable support (D_n(0)=0). For n≥1 the exact rank identity is ∫D_n dμ=∫x^n g(x)dμ. The local spectral identity, valid with absolute integrability away from zero, is

    g(y) μ(dy)=Σ_{j≥0} (-1)^j (u↦q^j u)_*[h(u) K_j(u) λ(du)],
    h(u)=u G(1/u),
    K_j(u)=q^j u^{-j}/[Q_j(1+(1-q^j)u)].

The pointwise spectral expansion of D_n(1+u) is the corresponding power moment series when u>q^{n+1}. For n large put τ=q^n<1-q, N=n(n+1)/2. Restrict the local identity to y>τ, which contains all positive μ support. Subtraction gives

    0 = ∫_[0,1] D_n dμ + ∫ R_n dλ,

where R_n(u) is D_n(1+u) less the spectral terms with q^j u>τ.

The normalized full tail at u=τ z is

    d(τ,z)=G(z)/G(qτz) · Σ_{s≥0} τ^s ∏_{i=1}^s(z+q^i)/(1+τz)^{s+1}.

Indeed B_{n+1}(1+τz)=q^N G(z)/G(qτz), and each subsequent factor is τ(z+q^i). The series is analytic in τ on a common small disk when z is bounded; at z=-q^r, r≥1, it terminates. The formula is exact for τ=q^n wherever used.

Choose the representative a∈(1,1/q] of each orbit and z_l=a q^{-l} for l∈Z. Then the normalized residual r(τ,z_l)=R_n(τ z_l)/q^N is d(τ,z_l) for l<0; for l≥0 it is

    Θ(z_l)/G(qτz_l) · Σ_{j≥l+1} (-q/z_l)^j/[Q_j(1+(1-q^j)τz_l)],
    Θ(z)=G(z)G(q/z).

The cutoff is strict, including at a=1/q, l=-1. This expression follows from the pointwise expansion: h(u)u^n/q^N=Θ(z)/G(qτz). The shift Θ(aq^{-l})=a^l q^{-l(l+1)/2}Θ(a) implies, uniformly for a∈(1,1/q], l≥0, real τ≥0,

    |r(τ,z_l)| ≤ C_q q^{(l+1)(l+2)/2}.

The same bound holds for complex |τ|≤δ/z_l for small fixed δ>0, since the two denominators stay uniformly away from zero. For l<0, d is bounded uniformly on a fixed τ disk.

## 3. Phase-independent lattice identity

For integer M>p≥0 put P(z)=z^{M-p}∏_{i=1}^p(z+q^i). We prove

    Σ_{l<0} G(z_l)P(z_l)
     + Σ_{l≥0} Θ(z_l) z_l^M Σ_{j≥l+1}(-q^{1+p}/z_l)^j/Q_j
      = Σ_{r≥1} G(-q^r)P(-q^r).                 (1)

All sums are absolutely convergent (geometric on the bounded side and Gaussian in l on the other). Let m=M-p. The partial Euler sum has the identity

    Σ_{j=0}^s (-1)^j q^{j(j-1)/2-(m-1)j}/Q_j
     = (-1)^s q^{s(s-1)/2-(m-1)s} V_m(q^s)/Q_s,

where V_m(z)=Σ_{i=1}^m c_i z^i, c_1=q^{1-m}, c_{i+1}=-c_i(1-q^{m-i})q^{-(m-i-1)}. Indeed V_m(z)+q^m(1-z)V_m(z/q)/z=1 by coefficient cancellation, and V_m(1)=1 by setting z=1. The full Euler sum is zero, F(q^{-(m-1)})=0.

Denote the l≥0 part of the left side of (1) by H_+(a). Rearranging with s=j-l-1 gives

    H_+(a) = q^M Θ(a)a^{M-1}
      Σ_{s≥0} a^{-s} q^{-s(s-1)/2+(M-1)s}
      Σ_{j≥s+1} (-1)^j q^{j(j-1)/2-(m-1)j}/Q_j.

Replace the inner tail by the negative partial sum above and apply the q-binomial identity Σ_{s≥0} w^s/Q_s=1/F(w) (initially a>1). Thus H_+(a)=-G(a)U(a), where

    U(z)=q^M z^{M-1} Σ_{i=1}^m c_i (-q/z;q)_{p+i-1}

is a polynomial of degree ≤M-1. The same derivation works for a>q, where each geometric argument has modulus <1. The polynomial antiderivative is

    (1+z)U(z)-U(qz)=P(qz).                      (2)

One way to see (2) without additional coefficient computation is compare H_+(a) and H_+(qa), for a>1. Reindex the latter l by l-1. Their difference is the sum of the diagonal j=l+1 over l≥-1, less the full l=-1 series. The diagonal is q^M Θ(a)a^{M-1} times the vanishing full Euler sum above; the full l=-1 term is G(qa)P(qa) by the ordinary q-binomial identity. Hence H_+(a)-H_+(qa)=-G(qa)P(qa), giving (2) using G(a)=(1+a)G(qa). Polynomial equality extends to all z. Telescoping (2) along aq^r, r≥1, yields G(a)U(a)-U(0); adding H_+(a) gives -U(0). Telescoping along -q^r yields the same value since G(-1)=0. This proves (1).

## 4. All-order matching of the residual

Write

    T_k(X)=[v^k] 1/[G(qv)(1+(1-X)v)] = Σ_{p=0}^k t_{kp} X^p.

The full tail satisfies

    [τ^k] d(τ,z)
       = G(z) Σ_{p=0}^k t_{kp} z^{k-p}∏_{i=1}^p(z+q^i).       (3)

For fixed real z>q the full spectral expansion agrees at all sufficiently large n, τ=q^n, so also as analytic germs in τ. Equate coefficients and use Σ_j(-q^{1+p}/z)^j/Q_j=1/G(q^{1+p}/z); the Θ factor leaves G(z)∏_{i=1}^p(1+q^i/z). Both sides of (3) are G(z) times a polynomial (the tail series gives this directly), hence equality for all z, including z=-q^r.

For every phase the previous note gives λ({u})=p_O(u) for small positive u in O, and p_O(0)=0, with common-disk norm ≤C_q m_O where Σ_O m_O≤2. Write p=Σ_O p_O. Expand r(τ,z_l)p_O(τ z_l). A coefficient formed from degree m≥1 of p_O and degree k≥0 of r satisfies (1) with M=m+k>p (where the index p in (1) runs from 0 to k). Thus its sum over all l agrees with the coefficient in Σ_{r≥1} d(τ,-q^r)p_O(-τq^r).

Here this coefficient operation genuinely gives an asymptotic expansion with controlled remainder. For l<0, the product is analytic on a fixed τ disk with norm O_q(m_O z_l), summable in l. For l≥0 use the circle |τ|=δ/z_l, with product norm O_q(m_O q^{(l+1)(l+2)/2}). If τz_l≤δ/2, the degree-M Taylor remainder is bounded by C_{q,M}m_O q^{(l+1)(l+2)/2}(τz_l)^{M+1}; sum using z_l≤q^{-l-1}. When τz_l>δ/2, l≥n-C_q; the actual atom is bounded by m_O, and the real residual bound makes the entire tail supergeometric in n. The degree-M Taylor polynomial tail has the same property by the circle estimate. The negative-side sum is analytic on a common disk, uniformly bounded using p_O(0)=0. Summing phases now gives, for every fixed M,

    ∫R_n dλ/q^N = Σ_{r≥1} d(τ,-q^r)p(-τq^r)+O_{q,M}(τ^{M+1}).   (4)

In particular this is O(τ).

## 5. Removing the atom at one and inverting the boundary convolution

On [0,1] the allowable support is 0,1,1-q^k. All D_n there are nonnegative: for a base atom the B_a factors are positive until the zero factor, and subsequent products vanish. At x=1, D_n(1)/q^N≥1, while at x=1-q^k, k>n, D_n(x)/q^N≥Q_∞ (use the first B_{n+1}/x term). For k≤n the tail vanishes. The rank residual and (4) imply μ({1})=0 and Σ_{k>n}β_k=O(q^n). In particular β_k=O(q^k).

Set e_k=β_k+p(-q^k) for sufficiently large k. By (4) and the residual identity,

    Σ_{r≥1} d(q^n,-q^r)e_{n+r}=O_{q,M}(q^{(M+1)n})    (5)

for every M, and e_k=O(q^k). Inductively suppose e_k=O(q^{Lk}), L≥1. Set M=L in (5) and use d(τ,-q^r)=F(q^r)+O_q(τ) uniformly in r≥1, obtaining Σ_{r≥1}F(q^r)e_{n+r}=O(q^{(L+1)n}). On the bounded sequence E_k=q^{-Lk} e_k this becomes

    Σ_{s≥0} q^{Ls}F(q^{s+1}) E_{n+1+s}=O(q^n).

The convolution generating function is Q_∞/F(q^L z), since F(q^{s+1})=Q_∞/Q_s. Its inverse F(q^L z)/Q_∞ has absolutely summable coefficients, by Euler's series. Applying the inverse forward-shift series to the bounded sequence (only indices in the same tail occur) gives E_{n+1}=O(q^n). Thus e_k=O(q^{(L+1)k}), completing the induction. In particular the linear matching coefficient is precisely Δ, not an independently chosen positive constant.

## 6. Leading-coefficient isolation

Under the absolute affine contraction certificate of [grouped inversion](class1-grouped-inverse-agent10.md), the signed word expansion is absolutely convergent and all atoms above one are generated by finite nonnegative-exponent affine histories from positive base atoms. The maps are T_j(x)=1+q^j x, weighted by W_j(x)=E_j(x)g(x)/h(x). Since μ({1})=0, **every** such history polynomial has the form

    G(X)=Σ_{i=0}^ell X^{s_i} - X^{s_ell+h},
    0=s_0≤...≤s_ell, h≥1,

with positive base β_h; the negative terminal monomial is strictly beyond every positive exponent, and its coefficient is -1.

Let h0 be the smallest positive base index, which exists by the boundary theorem. Choose M<L and J≥1 as in the statement. After M-1 translations T_0 of b=1-q^{h0}, apply T_J to x=M-q^{h0}. Its endpoint is F(q), F(X)=1+M X^J-X^{J+h0}, and its signed weight is strictly negative (T_0 weights positive, E_J(x)<0).

If any other positive-base history reaches the same value, its negative terminal exponent must equal K=J+h0: otherwise the difference of its polynomial and F is monic up to sign, contradicting Gauss's lemma since L>1 divides its leading coefficient. Consequently its positive polynomial degree is at most K-h≤J, because h≥h0. Remove the common terminal monomial; the difference of the positive polynomial and 1+M X^J has degree≤J, and if nonzero its leading coefficient is divisible by L. In particular its coefficient at X^J is congruent to M modulo L (also true if degree<J). Since that coefficient is nonnegative and M<L, it is at least M. Its constant coefficient is at least 1. Equality at the positive real q forces both to be equalities and all other coefficients zero. The history is therefore identical, including the base index and map word. The absolutely convergent mass sum at F(q) is strictly negative, impossible.

For J=2, the exact inverse coefficient has the sign of 1+(1-q²)x-q²(1-q)²x², whose unique positive root lies below L-1-q if the stated sufficient inequality holds. This proves the criterion with M=L-1. For rationals the terminal argument can alternatively be read directly from the exact reduced denominator b^K.

Examples within q≤4/5 are 8/15, 7/16, 7/17, 7/25, 8/29. The corresponding denominator-test numerators are negative while the analogous numerator-based quadratic evaluated at a-1-q is nonnegative. This demonstrates a strict improvement of that elementary sufficient test, not a claim that none of the five could have been excluded by a different prior method. On compact subintervals of the certified range this now leaves at most finitely many rationals of bounded **denominator**.

## 7. Replay and status

[Exact Python replay](check-class1-boundary-agent10.py) checks 330 polynomial antiderivatives, 3630 partial sums, and five rational examples using only Fraction. This is diagnostic corroboration, not a replacement for the analytic proof. Both the boundary theorem and leading-coefficient theorem await independent review. The earlier unconditional Class 1 original disproof is unchanged; no additional original count. Still open in this companion: the small-leading-coefficient exceptional parameters (especially algebraic integers and reciprocal integers), and removal of the absolute-contraction premise in arithmetic isolation.
