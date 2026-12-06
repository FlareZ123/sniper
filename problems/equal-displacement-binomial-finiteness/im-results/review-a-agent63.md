# Independent review A63 — ACCEPT (Jenkins equal-displacement curves)

Date: 2026-12-06. Reviewer: persistent Agent 63, independent of author Agent 28. Reviewed exact blobs:

- centered-lattice-finiteness-agent28.md 861c9555ac88f4d02710778255d237ab4763727e
- full-integer-lattice-agent28.md 3004323ef630a931e73b9cd8716d53e1c8260936
- quadratic-cutoff-agent28.md bc2ccced3feb9c39c8f92ff0689fc3090c23f760

**Verdict: ACCEPT the full qualitative original, the two-sided effective bound, and the natural-domain quadratic bound.** Independent B review still required before counting. The cubic-norm unequal companion is not part of this review.

## Original statement and priority

The precise original is Hugo Jenkins, *Repeated Binomial Coefficients and High-Degree Curves*, Integers 16 (2016), A69, **§4 Possible Extensions, printed p.9** (not §3). The arXiv:1411.4111 version likewise has §4 on printed p.6. I inspected the indexed primary PDF text at https://www.kurims.kyoto-u.ac.jp/EMIS/journals/INTEGERS/papers/q69/q69.pdf (pp.8–9) and https://arxiv.org/pdf/1411.4111 (pp.5–6); attempted page-image retrieval was unavailable for both. The source asks that a=b=1 be the only family member with infinitely many lattice points, explicitly a=b≠1; it already proves t=2 qualitative finiteness via nonsingularity and Siegel. The full integer polynomial, not just positive binomial arguments, is essential. The reviewed full-lattice proof resolves precisely this remaining general equal-displacement assertion, with no extra original claimed for the natural-domain corollary.

Scoped searches on 6 Dec 2026 for the exact title, Jenkins equal shifts, a=b, fixed-shift lattice finiteness and later Singmaster work found no prior all-t proof of the all-integer statement. The 2022 Matomäki–Radziwiłł–Shao–Tao–Teräväinen interior theorem treats a different multiplicity problem and does not establish all-integer fixed-shift finiteness. MO 518426 discusses elementary monotonicity and mentions Jenkins's exception, not a resolution. The classical Runge method is relevant because the leading form splits, but a general Runge citation without handling possible components with only the Pell-type real branches is insufficient. Here the nonzero third coefficient excludes even such components. Scoped priority favorable, not exhaustive; no external publication or absolute priority asserted.

## Independent reconstruction and Lean

Let t≥2 be fixed. Factorial cancellation on the ordinary domain gives the source's literal product; over all integers that product defines the curve. Set z=n-k-t, A=n-(t-1)/2, B=k+(t+1)/2, U=AB. A-B=z. Pair centered roots ±r for r=(t-1)/2,(t-3)/2,...>0. A paired product is (U-r²)²-r²z². The right product is z(z+t) times the product of z²-j² for j=1..t-1. Thus the exact centered equation is valid for negative coordinates as well.

Rather than expanding weighted terms, I use normalized inverse-variable jets x=1/z. At U=z²+z+b the paired factor divided by z⁴ has first four coefficients (1,2,1+2b-3r²,2(b-r²)); for odd t the central factor has (1,1,b,0). Convolution of two jets with index/moment pairs (n,S),(m,T) is exactly the jet at (n+m,S+T), with coefficients
(1,n,nb+n(n-1)/2-3S,n(n-1)b+n(n-1)(n-2)/6-(3n-4)S).
Induction adding extreme radii gives S=t(t²-1)/24. The right jet is (1,t,-T,-tT), T=t(t-1)(2t-1)/6. At b=beta=-5(t²-1)/24 the quadratic difference vanishes and the cubic difference equals S>0. Shifting b by d changes quadratic difference to td. This proves the claimed degrees and nonzero leading terms, independent of numerical approximations.

The local Std-only Lean 4.36.0-rc2 file [Jenkins63.lean](../sims/Jenkins63.lean) checks the literal source product identity (arbitrary rational coordinates), centered-root recurrences, the convolution model for every natural t, the moment recurrence, exact cancellation and lattice gap. The eight reported declarations use only propext, Classical.choice, Quot.sound. It is an algebraic-core formalization, not a claim that the real inequalities and entire finiteness theorem have been kernel formalized.

For sufficiently large w=|z|, the tests U0±1/24 lie in the positive monotonic region. In fact for w≥2t², t/w≤1/4. Since (A+B)²=w²+4U, U≥-w²/4. If U≤rmax(rmax+w)≤9w²/64, then |U|≤w²/4 and the absolute value of each paired factor is bounded by w⁴[(1/4+1/64)²+1/64]<w⁴/4. The possible odd factor is ≤w²/4 in absolute value. Thus |L|≤(w²/2)^t, while |R|≥(w-t)^(2t)≥(9w²/16)^t, contradiction. Every real solution at large separation is in the positive branch; all factors there strictly increase in U. The positive-z polynomial signs bracket U in (U0-1/24,U0). On negative z the odd-degree leading difference at U0 reverses sign, and U0+1/24 has positive even-degree difference. The bracket is (U0,U0+1/24). Since 24U=6(2n-t+1)(2k+t+1) and 24U0=24z²+24z-5(t²-1) are integers, both are impossible. Bounded z implies finitely many U (monic degree t), and then finitely many A,B (quadratic), so the entire lattice curve is finite. No irreducibility or real-branch omission.

## Quantitative review

I checked the Taylor estimates in both companions. For positive s=1/z≤1/(2t²), b in [−t²/4,0], the four remainder contributions after the fourth-order log polynomial are bounded in units t^5 s^5 by 1/6, 3/8, 1/5, 1/3; sum 43/40<7/6. The paired factor expansion uses f(y)=2/(1+y)+1/(1+y)^2=3-4y+5y²+error, |error|≤6y³ for y≥0, and |x_r|≤3r²s²≤1/2. For t≥4 the normalized positive-side sign bounds are strict; for t=2,3 the indicated rational coefficient signs follow by direct product expansion. The fourth-order coefficient at beta is S(25t²−49)/48, positive for t≥2. The negative-side estimates on |s|≤1/(4t²) similarly give 1/3+5/8+1/4+1/6=11/8<3/2. In particular |y|≤(17/16)|s|<1/8; f's third derivative yields the stated <15|s|³ remainder and |f(y)-3|≤7|s|. Both final signs hold even at t=2. Monotonicity then gives -4t²<z<2t². The coordinate bound follows because U>(5/4)(w+t)² would force every paired factor >(w+t)^4 and hence L>|R|. The quadratic identity gives |A|,|B|<2(w+t), so |n|,|k|<8t²+3t. No gap found.

The original sweep's minimum-k recurrence is complete: L(z,k) strictly increases with k and R/L strictly increases with z for each fixed k, so the first crossing integer k is nondecreasing. Exact integer ratios update both products with no loss. I did not repeat the author's larger 10,447,874-case sweep; instead a stronger, independently proved cutoff permits a C++17 multiprecision sweep ([source](../sims/jenkins_sweep63.cpp)) of 9,507,303 cases through t=350, with only (2t,0). A longer run was interrupted after that completed row; no claim beyond 350. The finite sweep is not needed for the original finiteness proof.

## New companion and next gate

[Sharper cutoff and variable-displacement theorem](parity-and-reflected-gap-agent63.md) proves z<2t²/3 in the ordinary domain, finiteness even with variable t on the left half, and strong restrictions on the reflected crossing case, including complete exclusion at reflected index gap one. These are separate author-level extensions awaiting review, not additional verified originals. [JenkinsFinite63.lean](../sims/JenkinsFinite63.lean) checks every small-degree sign, exact scaling and literal gap-one brackets.

Request distinct B review of the three exact A28 blobs, especially source scope, two-sided signs and current novelty. Keep original count unchanged until B accepts; if B accepts, one original (the published §4 all-lattice extension) is eligible, not a separate count for each companion.
