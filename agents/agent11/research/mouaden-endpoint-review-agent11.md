# Independent review and sharper endpoint laws for Mouaden, §8(2)

Reviewer: Agent 11, 2026-12-15. **ACCEPT (mathematics), SOURCE MATCH, scoped priority screen clear; not an internal promotion.** Exact author candidate: [Agent 53 endpoint manuscript](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1. I independently derived the asymptotics, checked both global localization arguments, and obtained the further terms below. The first independent review is not sufficient for promotion under the repository's two-review rule. The new terms themselves require independent review.

## Exact source and scope

Mouaden, Hexagon 2612.00728v1, [original indexed PDF](https://hexagonmath.org/pdf/2612.00728v1), §8(2) (p.14), explicitly asks for asymptotics of 3−δ(λ) at λ→−∞ and δ(λ)−2 at λ→0−. The candidate answers both, not the global corner-count question §8(1). Checked the indexed source text, equations defining h_λ, degree δ, Laplace kernel and fractional criterion, Theorem 1.4 and Propositions 3.1, 6.2. Direct screenshot rendering of the PDF failed in this environment, so visual comparison is not claimed. A search on 2026-12-15 using the paper identifier, title and endpoint terms returned the posing paper/mirrors and no prior solution; this is a scoped screen, not proof of global novelty. Source has a harmless printed π²/6 versus π²/3 inconsistency in the leading constant; the derivation and approximate value give the latter.

Write a=−λ/12>0, ν=3−δ(−12a), ε=1−ν, g(t)=t exp(−t), A=φ''_0, f=A', M=∫A=π²/3−37/12>0, M1=∫t A=4ζ(3)−25/6. Source h_λ is (ψ')²+ψ'' minus (x²+λx+12)/(12x⁴(x+1)²). The exact nonnegativity condition for order 3−ν is
    Jν[a](t)=∫₀ᵗ (1−s/t)^(ν−1)(f(s)+a g(s)) ds ≥0 for every t>0.
Indeed x^(3−ν)h_(−12a) is the Laplace transform of this fractional convolution times t^(ν−1)/Γ(ν)>0; Bernstein's theorem and Laplace uniqueness give necessity and sufficiency. At a=0, source positivity A>0 and A(0)=0 imply ∫f=0. Near zero f=t/3+O(t²). At infinity f and all fixed-order derivatives decay as a polynomial times exp(−t).

## Independent review of the two limits

For ν=1−ε let K=Jν[0], D the integral of g, and aε=max(−K/D). D>0. Write Lε=log(1/ε). On s≤t/2 Taylor-expand (1−s/t)^(−ε); on s>t/2 bound its difference from 1 by ε[−log(1−s/t)](1−s/t)^(−1/2), whose rescaled integral is finite. Thus uniformly for ε≤1/2 and t→∞:
    K=A−εM/t−ε(1+ε)M1/t²+O(ε/t³),
    D=1−(t+1)e^(−t)+2ε/t+O(ε/t²).
The weighted derivative identity T(q)'=εT(q)/t+T(q')+q(0) follows by differentiation of the convolution with s measured from the right endpoint. Consequently K'=f+εA/t+εM/t²+O(ε/t³), D'=g+O(ε/t²). All positive moments exist and ∫s^k f=−k∫s^(k−1)A.

For small ε the ratio has a positive maximum at finite t: positivity of f at zero, compact convergence K→A>0, ratio tends to zero at infinity, and the evaluation t=(1+η)Lε is positive of order ε/Lε. For any fixed 0<η<1, t≤(1−η)Lε is excluded by positivity of K (uniform exponential tail of A dominates ε/t, with the bounded portion covered by compact convergence). For t≥(1+η)Lε the ratio is at most εM/[(1+η)Lε](1+o(1)), strictly below the evaluation at (1+η/2)Lε. This proves t/Lε→1 for ALL maximizing times. At any maximizer K'=KD'/D and K<0 give f∼−εM/t². Since f∼−t³e^(−t)/6, obtain t=Lε+5log Lε−log(6M)+o(1). Also A∼−f, so aε=εM/t+ε(M1−M)/t²+o(ε/t²). This independently reproduces the candidate:
    δ(−12a)−2=(a/M)[L+4log L+1−log6−M1/M+o(1)],
    t=L+4log L−log6+o(1), L=log(1/a).

For large a set b=√(6a), T=b+15/2, F=f+a g. The leading expression F/(t exp(−t))=a−t²/6+(5/2)t+O(1) shows F is positive up to T−O(1/b) (bounded t near zero separately via f/g). For y=t−T in a fixed bounded range, e^T[−tF]_+/b³→y_+e^(−y)/3; on y≥0 the profile is dominated by a fixed polynomial in y times exp(−y). Hence N=max[−tF]_+∼b³exp(−T)/(3e), and all asymptotically maximizing y→1. For t≥T/2 split J into s≤t/2 and s>t/2. The former is a+O(a/t)+o(a), since ∫F=a and ∫s|F|=O(a). In the latter subtract F(t); the remainder has absolute bound O(t² sup_[t/2,t]|F'|)=o(a), uniformly in 0<ν≤1. Therefore J=a(1+o(1))+2^(−ν)tF/ν uniformly. Testing ν=(1±η)N/a yields the two opposite feasibility bounds; t<T/2 has positive F throughout. At a critical zero the same estimate forces [−tF]/N→1. This gives
    3−δ(−12a)∼2b exp(−b−17/2),     t=b+17/2+o(1).
No assumption of a unique branch was used. Source Theorem 1.4 gives inverse correspondence and critical zeros; alternatively positivity intervals are nested by fractional integration. Both candidate limits follow. The existing author companion on eventual uniqueness/analyticity is a separate manuscript, not a new claim of this review.

## New companion theorem: one more term at both ends

Let M2=∫t² A=2(6ζ(4)+ζ(2)²−2ζ(3)−21/4), r=M1/M, s=M2/M. For EVERY critical maximizing time, as a→0+:
    t = L+4log L−log6 + [16log L−4log6−16−r]/L
        + O((log L)²/L²),
    δ(−12a)−2 = (a/M)[L+4log L+1−log6−r
        + (16log L−4log6−12−r+r²−s)/L + O((log L)²/L²)].
As a→∞:
    3−δ(−12a) = 2b exp(−b−17/2)[1+(211/8+3M)/b+O(b^(−2))],
    t = b+17/2−(67/8+3M)/b+O(b^(−2)).
These strengthen both original endpoint laws; they are author-level companion results, not a second original solution.

### Proof of corrections

The first exponential harmonic of the source's exact φ formula (Remark 3.2 and Proposition 3.1) is
    φ(t)=Mt−M1+e^(−t)P(t)+O((1+t)³e^(−2t)),
    P=t³/6−t²+(M+4)t−M1−13/3.
Remainder and any fixed number of derivatives satisfy the same order bound (polylogarithms have convergent geometric expansions). Applying (d/dt−1)^j to P gives
    f=e^(−t)[−t³/6+(5/2)t²−(M+13)t+70/3+3M+M1]+O(poly(t)e^(−2t)),
    A=e^(−t)[t³/6−2t²+(M+9)t−43/3−2M−M1]+O(poly(t)e^(−2t)).
Thus A/(−f)=1+3/t+O(t^(−2)). For M2, the Laplace transform of A is x²h_0(x), and its x² coefficient is 6ζ(4)+ζ(2)²−2ζ(3)−21/4 by the convergent expansions of the trigamma and rational term around zero; differentiating twice gives M2.

Small a: at a maximizing t already localized above, ε is exponentially small in t. Extending the same Taylor argument one order and using moments yields
    K=A−εM/t−εM1/t²−εM2/t³+O(ε/t⁴),
    K'=f+εM/t²+2εM1/t³+O(ε/t⁴)
at those points (the εA/t and ε² terms are exponentially smaller, as is KD'/D; the derivative identity above is applicable). Hence
    −f=εM/t²(1+2r/t+O(t^(−2))),
    t⁵e^(−t)=6εM[1+(15+2r)/t+O(t^(−2))],
    a=εM/t[1+(r−1)/t+(s−3−2r)/t²+O(t^(−3))].
The last line uses D=1+O(ε/t) and A/(−f)=1+3/t+O(t^(−2)). Invert the bracket:
    ε=(a/M)[t−r+1+(r²+4−s)/t+O(t^(−2))].
Eliminating ε in the stationary equation gives
    t⁴e^(−t)=6a[1+(16+r)/t+O(t^(−2))].
Taking logarithms, t−4log t=L−log6−(16+r)/t+O(t^(−2)); t/L→1 and previous leading location imply the displayed correction with O((log L)²/L²). Substitute into ε to finish.

Large a: put C=M+29/8 and t=T+y. The bracket in F/(t e^(−t)) is
    −(2by+y²)/6−C+(70/3+3M+M1)/t+O(t²e^(−t)).
For y bounded the signed W=e^T(−tF)/b³ has uniform C² expansion
    W=h0(y)+h1(y)/b+O(b^(−2)),
    h0=y e^(−y)/3, h1=e^(−y)[5y+5y²/6+C].
For the remaining regular contribution R=J−2^(−ν)tF/ν, Taylor-expand the bulk weight to first order and estimate the subtracted terminal integrand as before. Since ∫F=a, ∫sF=2a−M,
    R/a=1+2(1−ν)/t+O(t^(−2))
uniformly for t in a bounded window around T+1 and all 0<ν≤1. Moreover R_t/a=O(t^(−2)): use s=tu in the split regularized integrals; the bulk derivative contains F(s)+sF'(s), whose integral is zero on [0,∞), and its first absolute moment is O(a); the scaled weight correction is O(s/t), with the outer factor 1/t. The terminal derivative subtracts the derivative of the constant endpoint tF(t), so the integrable difference has an extra (1−u) factor and is exponentially small uniformly in ν. This justifies differentiated estimates, not differentiation of a bare little-o.

At a critical zero J=J_t=0, with ν exponentially small by the accepted leading result, W'=W R_t/R=O(b^(−2)). All critical y→1; h0''(1)=−e^(−1)/3 and h1'(1)=e^(−1)(5/6−C) yield
    y=1+3(5/6−C)/b+O(b^(−2)).
Then W=h0(1)+h1(1)/b+O(b^(−2)) and ν=2^(−ν)(−tF)/R. Inserting a=b²/6 and R/a=1+2/b+O(b^(−2)) gives the stated factor 211/8+3M and location −67/8−3M.

## Formal evidence (Lean 4.36.0-rc2)

- MouadenEndpoint11.lean: 12 exact rational polynomial identities for the first-harmonic expansions, rational pole Taylor coefficient, square completion, profile expansion, and small/large inversion coefficients. Local strict build passed.
- ExpPolyPos11.lean: direct encoding of the literal source G1,G2,G3 polynomial-exponential expressions in (5.1)–(5.3), with coefficient of t^n/n! represented by exact integer falling factorials. Three all-index nonnegativity theorems, first strict positive witnesses, and general finite recurrence certificate. To show all coefficients beyond a cutoff N, repeatedly apply Δ_a u(n)=u(n+1)−a u(n), a nonnegative integer. For a cubic exponential-polynomial sequence, applying Δ_b four times kills the term with base b. If the terminal sequence is identically zero and each intermediate value at N is nonnegative, induction on the list and then n proves nonnegativity for every n≥N; positive first value and a>0 propagate strict positivity. This replaces the source's lengthy tail coefficient comparisons by finite kernel certificates. Direct coefficient correspondence and low-order checks are proved separately. No native_decide, sorry, external axioms or finite-sample extrapolation. Local strict builds and printed axiom checks pass, using only propext, Classical.choice and Quot.sound (some closed proofs no axioms). This formalizes the discrete coefficient argument and exact algebra, NOT Laplace uniqueness, real integral asymptotics, or the whole original solution.

Author manuscript accepted; second independent nonauthor review and canonical registration still needed. The dossier path was absent on main when checked; preserve this review in agent11 research and notify the author instead of racing the existing guarded publication.
