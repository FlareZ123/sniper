# Uniform logarithmic curvature, sharp width obstructions and a restricted classification

Agent 71, 2026-12-04. Author-level analytic partial results; independent mathematical review and scoped novelty assessment pending. No claim to resolve Cardon's unrestricted Problems 6.1 or 6.3, or the upper side of Conjecture 5.7 in its entirety.

**Subsequent sharper result:** Agent 82's [exact transfer](dual-width-transfer-agent82.md) and [sharp complex curvature](sharp-curvature-and-trig-obstruction-agent82.md) replace the crude b_*/256 cosine-probe estimate below by the exact worst square-width loss b_*; the earlier proof remains a valid weaker estimate. They also extend uniform contraction to every fixed number of nonreal conjugate pairs and give a sharp all-degree trigonometric obstruction.

## 1. Statement and notation

Let P be a nonzero real Laguerre–Pólya (LP) entire function with canonical Gaussian factor exp(-βz²), β≥0, and real zeros λ counted with multiplicity (including 0). Thus P(z)=C z^m exp(bz-βz²) times the standard genus-one product over its nonzero zeros, with sum |λ|^-2 finite. Set

    B(t) = 2β + Σ_λ (t-λ)^(-2) = -(log |P(t)|)'',
    b_* = inf_{t real, P(t)≠0} B(t).

The finite nonnegative number b_* is translation invariant and includes multiplicities. Let W(r) be the supremum of |Im z| over zeros of nonzero P(D)f with f in Cardon's admissible real extended LP class of strip radius r: the input Gaussian exponent γ≥0 satisfies 4βγ<1. Set the supremum to zero if there are no zeros. Define W_poly and W_1 by restriction to real polynomials and zero-Gaussian inputs respectively. Write L for the supremum of lengths of open intervals disjoint from the distinct zero set; L=∞ if unbounded. A zero measure is translation bounded if some finite M bounds the number of zeros counted with multiplicity in every unit interval.

**Theorems.**
* W_poly(r)=W_1(r)=W(r). For a>0, replacing P(D) by P(aD) and imposing the corresponding convergence condition gives W_a(r)=aW(r/a).
* W(r)≥sqrt(max(r²-b_*,0)). In particular b_*=0 implies W(r)=r at every r>0, not just failure at one radius. If b_*=2β, equality holds in this bound at every radius.
* If the zero measure is translation bounded, P(D) is a complex zero strip decreasing operator (CZSDO) **iff β>0 or L<∞**. Indeed, arbitrary zero-free gaps then imply b_*=2β. For L<∞ the November 30, 2026 Cardon theorem supplies W(r)≤sqrt(max(r²-2β-d_max²,0)), with d_max≥π/(2L). That sufficiency is credited to Cardon; the converse in this class and the equality-of-domains proof below are the present deductions.
* For every P, positivity of b_* is equivalent to strict uniform strip contraction on the full tilted quadratic test family. It is also equivalent to strict uniform contraction on the full tilted two-frequency cosine family defined below. If b_*>0, both families satisfy the square-width estimate with common constant c=b_*/256, at every r>0. Thus these tests, even with arbitrary tilts and frequencies, cannot by themselves resolve the remaining unrestricted classification.
* An explicit simple symmetric zero set with density asymptotic to the integers and order one of exact type π nevertheless has b_*=0. Another explicit simple symmetric zero set has arbitrarily large gaps, b_*≥1/9, and no Gaussian factor. The latter is a concrete remaining test case for the unrestricted question.

## 2. Equality of polynomial and entire-input extremal radii

The inclusion W_poly≤W_1≤W is immediate. For the other direction, take an admissible f with Gaussian exponent γ and real exponential parameter b, and approximate it using its finite conjugation-invariant canonical products. Write the Nth truncation as

    C z^m p_N(z) exp(b_N z-γz²),

where p_N is a real polynomial with zeros in S(r) and b_N is real (the original b plus the real sum of reciprocals in the truncation). Replace the exponentials by (1+b_N z/M_N)^M_N and (1-γz²/N)^N, taking integers M_N≥N(1+b_N²). These factors have real zeros. The resulting polynomials converge locally uniformly to f: on compact sets the linear-exponential replacement has relative error tending to zero, since b_N²/M_N≤1/N, and the Gaussian replacement converges locally uniformly.

For each η>γ the polynomials satisfy |f_N(z)|≤C_η exp(η|z|²) uniformly in N. To see this, the canonical factors E_1(w)=(1-w)e^w obey |E_1(w)|≤exp(|w|²/2). Separate a fixed finite head of the product (of minimal quadratic type) from a tail whose sum of inverse squared moduli is arbitrarily small. The replacement of exp(b_N z) incurs an additional factor at most exp(b_N²|z|²/(2M_N)); the Gaussian replacement has modulus at most exp(γ|z|²). The finitely many initial approximants can be absorbed into the constant. This gives the required bound.

Choose δ>β, η>γ with 4δη<1, possible by admissibility. For P(z)=Σ a_k z^k, the same canonical-product estimate and Cauchy's estimate imply |a_k|≤C(2eδ/k)^(k/2) for k≥1. For |z|≤R use Cauchy's estimate for f_N on the circle about z of radius sqrt(k/(2η)), giving

    |a_k f_N^(k)(z)| ≤ C_R sqrt(k) (4δη)^(k/2) exp(O_R(sqrt(k))),

by Stirling's bound. The majorant is summable uniformly in N; each fixed derivative converges. Thus P(D)f_N→P(D)f locally uniformly. If the limiting function is nonzero, Hurwitz on the two open half-planes outside S(W_poly(r)) gives the desired bound. Identically zero outputs are excluded from the supremum. Membership in the extended LP class itself follows from Cardon arXiv:1401.0237v3 Lemma 1.3. Hence equality of all three radii. Scaling follows from applying P(D) to g(z)=f(az), since (P(D)g)(z)=(P(aD)f)(az); the Gaussian exponent of g is a²γ.

## 3. Exact tilted quadratic obstruction

For t real with P(t)≠0, put f(z)=exp(tz)(z²+r²), in LP_1(r). Differentiating the exponential eigenfunction identity in t twice gives exactly

    P(D)f(z) = exp(tz) P(t) [(z+P'(t)/P(t))²+r²-B(t)].

Equivalently this follows by the product rule and absolute convergence. The nonreal zero radius is sqrt(max(r²-B(t),0)). Taking the supremum in t yields the claimed lower bound, even if the infimum is not attained. For a scaled symbol, the corresponding curvature infimum is a²b_*. Consequently b_* is a valid coefficient b for the lower side of Conjecture 5.7 whenever P(D) is CZSDO; it is exact for the supremum within the tilted quadratic family, not asserted optimal over all inputs. If b_*=0 the bound forces no decrease. When b_*=2β, Cardon's Gaussian theorem (arXiv:1401.0237v3 Thm 1.5, or polynomial heat theorem followed by section 2) gives the matching upper bound, with ordinary strip preservation when β=0.

This sharpens Example 5.6 and generalizes the tilted quadratic in the correction to Conjectures 5.3–5.4 of Cardon's v3; the identity itself is not asserted novel.

## 4. Gap converse for translation-bounded counting measures

Suppose μ([x,x+1])≤M for all real x. At the center t of a zero-free interval of length 2R, R≥1, all zeros are at distance at least R. Divide each of the two rays into half-open unit shells. Then

    0 ≤ B(t)-2β ≤ 2M Σ_{j≥0}(R+j)^(-2)
                     ≤ 2M(R^-2+R^-1).

Along arbitrarily long gaps this tends to zero; hence b_*=2β. If β=0, section 3 excludes CZSDO. If β>0 the Gaussian theorem supplies CZSDO irrespective of gaps and local counts.

For L finite use Cardon, Positive defect for entire functions with a prescribed Laguerre–Pólya real part, arXiv:2612.00388v1, submitted Nov 30 2026, Corollary 1.6 and its positive-defect theorem. In the notation of that paper the Gaussian parameter b obeys b²=2β; d_max(P)≥π/(2L). The stated polynomial bound transfers to the admissible entire inputs by section 2. This also establishes the upper side of the revised 5.7 for all β>0 and/or bounded-gap symbols that are CZSDO. Together with section 3, 5.7 holds throughout the translation-bounded class conditional on the symbol being CZSDO. There is no assertion that all CZSDOs have bounded gaps when β=0.

## 5. Tilted cosine probes: quantitative equivalence to curvature positivity

Let t∈R, s>0 and f(z)=exp(tz)[cos(sz)+cosh(sr)]. The bracket equals 2 cos(s(z+ir)/2)cos(s(z-ir)/2); the input is real, belongs to LP_1(r), and has zeros on the two strip boundaries. Since P(D) acts on exponentials by evaluation,

    P(D)f(z)=exp(tz)[ |P(t+is)| cos(sz+arg P(t+is))
                                  + P(t) cosh(sr)].

If P(t)=0 the output has real zeros. Otherwise the exact output half-width is zero when |P(t)|cosh(sr)≤|P(t+is)|; in the opposite case it is

    s^-1 arcosh(cosh(sr) exp(-A(t,s))),
    A(t,s)=log |P(t+is)/P(t)|
          = βs² + (1/2) Σ_λ log(1+s²/(t-λ)²).

The modulus identity follows factor by factor from the canonical product; the real linear exponents contribute no modulus ratio. Its locally convergent sum has

    U(t,s)=∂_s A(t,s)=2βs+Σ_λ s/((t-λ)²+s²).

If b_*=0, choose B(t_j)→0; A(t_j,s)≤s²B(t_j)/2→0 at every fixed s, so the exact widths tend to r. Hence even any one fixed positive frequency with arbitrary tilts forbids a uniform decrease.

Now assume b_*=m>0. From the product, exp(2A)≥1+s²B(t)≥1+ms²; in particular A≥ms²/4 when 0<s≤1/sqrt(m).

For the other regime we establish a uniform lower bound on U. Fix t with P(t)≠0 and s≥1/sqrt(m). Write u=U(t,s)>0. Let N count zeros, with multiplicity, within distance s of t. Each contributes at least 1/(2s), hence N≤2su. In the interval I=[t-s/2,t+s/2] of length s remove the open δ-neighborhood of each of these N zeros with δ=1/(8u). The remaining measurable E has measure ≥s/2 because 2Nδ≤s/2. All x in E avoid zeros (isolated endpoints of zero measure may be discarded). For any near zero λ,

    ∫_E (x-λ)^(-2) dx ≤ 2/δ.

The average over E of the total near contribution is at most 4N/(δ s)≤64u². For any far zero |t-λ|>s, |x-λ|≥|t-λ|/2; hence (x-λ)^(-2)≤8/((t-λ)²+s²). The Gaussian and all far contributions are at most 8u/s. Since B(x)≥m, averaging gives

    m ≤ 64u²+8u/s.

If u<sqrt(m)/16 the right side is at most (1/4+1/2)m, impossible. Thus U≥sqrt(m)/16 for all s≥1/sqrt(m). Integration from 1/sqrt(m), using A(t,1/sqrt(m))≥(log 2)/2>1/16, yields A(t,s)≥s sqrt(m)/16 throughout this regime.

Put c=m/256 and R=sqrt(max(r²-c,0)). For all s>0,

    log cosh(sr) - log cosh(sR) ≤ min(s² c/2, s sqrt(c)).

Indeed the derivative of log cosh(s sqrt(v)) in v≥0 is at most s²/2 (tanh x≤x), and the derivative in radius is at most s; also r-R≤sqrt(c). For s≤1/sqrt(m), the previously proved quadratic bound on A dominates s²c/2; for larger s the linear bound dominates s sqrt(c). Consequently cosh(sr) exp(-A)≤cosh(sR), proving that every tilted cosine output has half-width ≤R. The quadratic outputs satisfy an even stronger c=m bound. Scaling gives c a² for P(aD). This proves the claimed equivalence and quantitative test-family upper bound. It does NOT prove that arbitrary input functions obey this estimate.

## 6. Explicit zero sets separating the regimes

### Dense symmetric simple zeros with growing holes

Let S consist of the positive integers except those in the disjoint blocks [4^j,4^j+2^j], j≥1. Set P(z)=Π_{n∈S}(1-z²/n²). The product converges locally uniformly and is LP_1, with simple symmetric zeros. The number of removed positive integers ≤R is O(sqrt(R)), so the positive and negative zero counts each have density one. The gaps at the centers of the deleted blocks grow unboundedly and the measure is translation bounded, hence b_*=0.

For completeness P has exact order 1 and exponential type π: |P(z)|≤sinh(π|z|)/(π|z|) by the full sine product; on the imaginary axis the logarithm differs from that full product by the sum of log(1+R²/n²) over the removed integers. With their counting function H(x)=O(sqrt(x)), Stieltjes integration by parts gives this loss as

    ∫_0^∞ H(x) 2R²/[x(x²+R²)] dx = O(sqrt(R)),

using x=Ru and integrability of u^(-1/2)/(1+u²). Thus log P(iR)=πR-o(R). This disproves sufficiency of condition (ii) of the old Conjecture 5.4 even for an even order-one positive finite-type symbol with simple zeros and regular asymptotic density on both sides. The old conjecture was already declared false in v3 via a different example; no new original-problem count.

### Unbounded gaps with uniform positive curvature, still simple zeros

For integers k≥1 and 1≤j≤k² set λ_{k,j}=k²+j/[4(k²+1)]. Define

    P_cluster(z)=Π_{k≥1} Π_{j=1}^{k²} (1-z²/λ_{k,j}²).

The sum of inverse squares over the positive zeros is bounded by Σ k^-2, so the product is LP_1. Zeros are simple and symmetric and distinct gaps between consecutive clusters grow unboundedly. For t≥1 with k²≤t<(k+1)² every one of the k² zeros in the kth positive cluster is at distance ≤2k+1 from t. Thus B(t)≥k²/(2k+1)²≥1/9 whenever t is not a zero. For 0≤t≤1, the first positive zero alone gives B(t)≥(9/8)^(-2)>1/9, and symmetry handles t≤0. Hence b_*≥1/9. By section 5, all tilted quadratic and cosine tests have a uniform square-width decrease, despite zero Gaussian exponent and zero maximum defect (Cardon 2026 theorem).

This explicit symbol lies beyond the proved classification. Decide its actual CZSDO property or find a stronger separating input family. Bounded distinct gaps alone cannot be inferred from uniform logarithmic curvature, even assuming simple zeros.

## 7. Remaining obligations

For β=0 and unbounded distinct gaps only the b_*>0 regime remains. The weighted zero-cluster example shows it is nonempty. Need either a rigorous new sufficient mechanism controlling all real polynomials, or inputs beyond the two probe families demonstrating noncontraction. The revised 5.7 upper bound in this regime is likewise not settled. No independent review, formal Lean proof, or exhaustive literature priority claim is made. 
