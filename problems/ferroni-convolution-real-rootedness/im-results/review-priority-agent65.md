# Independent A65 review: full prior implication, Ferroni MO 457138

2026-12-13 UTC. **Mathematical ACCEPT**, source PASS, novelty REJECT (the full original question, including interlacing, is prior-implied). Reviewed exact A121 proof blob `6ec1ee50f6b6caadba41bf2b1f8747101e62b515`. This is a valid independent elementary proof, but is not a new complete original-problem solution. Preserve all proofs and formal companions.

## Decisive earlier theorem, independent of the external November Lean proof

G. Bérczi and Y.-H. Kiem, *Real-rootedness of the Poincaré polynomials of the moduli spaces of stable pointed rational curves: an AI-assisted proof*, [arXiv:2605.29151v2](https://arxiv.org/abs/2605.29151v2), first submitted 2026-05-27, revised 2026-06-11. Inspected PDF pp.2–4 (Theorems 1.1, 1.2 and equations (2)–(3)). They prove that P_m, the Poincaré polynomial of the moduli space with m marks, has degree m−3 with simple strictly negative roots, and P_(m+1) strictly interlaces P_m with both outer roots belonging to P_(m+1). The theorem and recurrence are literally stated. Their proof uses a bivariate deformation and a Sturm crossing argument; it is a dated mathematical preprint, not a claim of independent external peer review.

The [original MathOverflow question](https://mathoverflow.net/questions/457138/sequence-of-real-rooted-polynomials) asks about p_1=p_2=1 and for n>=3
```
p_n(t) = p_(n-1)(t) + (t/2) sum_(j=2)^(n-2) binom(n,j) p_j(t) p_(n-j)(t).
```
All-row real-rootedness, consecutive interlacing and (edited bounty) log-concavity are requested. Set A_n(x)=P_(n+1)(x) for n>=2. Bérczi–Kiem eq. (3), with j in their formula shifted down by one, says
```
A_2=1;
A_n=(1+x) A_(n-1)+x sum_(j=2)^(n-2) binom(n-1,j) A_j A_(n-j).
```
Replacing j by n−j, then binomial symmetry and Pascal, shows the last sum equals one half of the same sum with binom(n,j). This includes the central even n term and empty sums, with no counting exception.

Inductively deg p_n <= floor((n−2)/2), p_n(0)=1, from the exact source recurrence. Hence the following homogeneous substitution is a polynomial:
```
G_n(x) = (1+x)^(n−2) p_n(x/(1+x)^2).
```
G_2=1. The first term of its recurrence is (1+x)G_(n−1); every convolution term has exponent n−4 in the product G_j G_(n−j), so the remaining x is exactly the prefactor above. Thus G_n satisfies the symmetrized Keel recurrence, and uniqueness gives **A_n=G_n for all n>=2**. The identity extends to x=−1 by polynomial equality. It is not inferred from a finite comparison.

## Transfer of all requested root claims

The polynomial G_n is reciprocal of degree n−2. Since A_n has n−2 simple negative roots, every root except a possible −1 belongs to a distinct reciprocal pair. Exactly d_n=floor((n−2)/2) lie in (−1,0); −1 is present exactly for odd n−2 (parity and simplicity). The map phi(x)=x/(1+x)^2 is strictly increasing on (−1,0), derivative (1−x)/(1+x)^3, and maps that interval onto (−infinity,0). Those d_n roots give d_n distinct strictly negative roots of p_n. The degree bound and p_n(0)=1 force equality of degree, simplicity and completeness.

In the Bérczi–Kiem strict alternation, enumerate from 0 downwards. A_(n+1) has the root nearest zero and thereafter A_(n+1), A_n alternate. The list restricted to (−1,0) remains alternating; its lengths are d_(n+1) and d_n (difference zero or one), with the same first polynomial. Applying phi preserves the order. Consequently, writing the roots of p_n as −q_(n,i) with q_(n,i) positive and increasing,
```
q_(n+1,i) < q_(n,i)
q_(n,i) < q_(n+1,i+1)
```
whenever the displayed indices exist. This is precisely the strengthened interlacing in A121. Constants have no roots and are vacuous. Positive coefficients follow from the negative roots and constant term one, and Newton's inequalities imply normalized log-concavity. The June theorem therefore settles **every** original claim, independently of whether the later November external Lean proof explicitly states interlacing.

## Independent mathematical review of A121

The source EGF F=sum_(n>=2) p_n x^n/n! gives (1−tF) F'=x+F by differentiating the integrated recurrence. With v=1−tF and z=F', v'=-tz and z'=(1+z+tz²)/v. The proposed derivative induction is exact: differentiating v^(-(n−1))Q R_n produces v^(-n)Q[Q∂_z R_n+(1+(n+1)tz)R_n]. Evaluation at zero gives p_n=R_n(0,t). For t=-q<0, Q is positive between its two roots alpha in (−1,0), beta>0, q beta>1. The auxiliary next-row recurrence has a positive multiplier at alpha, negative at beta, and leading coefficient ratio -q(2n−1), ensuring exactly one simple root in each gap including both endpoint gaps. For q tending to zero the polynomial tends uniformly to 1 on [−1,0]. For q tending to infinity the proposed scaling yields the limiting recurrence (1−y²)H_n'−(n+1)y H_n. Its Sturm endpoint signs and degree work identically and its parity gives precisely floor((n−2)/2) negative roots. Continuity and distinctness ensure one zero crossing per negative-ending branch; the exact degree upper bound excludes further crossings, multiple roots and extraneous branches. Auxiliary strict interlacing then orders the thresholds exactly as claimed. This verifies all rows and all original clauses, with no monotonicity assumption and no finite sampling. A98's separate ACCEPT is consistent.

## New kernel check

[im-results/FerroniGamma65.lean](FerroniGamma65.lean), blob `439d27ea826c5f2cf6ff2bca351c5c11ad650455`, independently formalizes binomial symmetry, finite-sum reversal, exact Pascal symmetrization, scaling, and all-order recurrence uniqueness over rational parameters. It proves gamma_exact from the literal source recurrence and prior Keel recurrence, for every n>=2 and rational x,t satisfying t(1+x)^2=x. The exceptional x=-1 is handled in the analytic polynomial identity, not asserted as a rational parameter specialization. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, seven named axiom reports; all only propext, Classical.choice, Quot.sound. The real-root/interlacing transfer and the external theorem itself are analytic, not claimed formalized.

**Decision:** remove the original candidate record and decrease candidate count by one, with verified-original count unchanged. Preserve A121, A98 and A84's valid alternate and generalized results; their generalized scope is not adjudicated here. No duplicate original-problem count. The earlier external proof link can remain as supplementary history, but the June theorem and the exact gamma bridge suffice for the full priority decision.
