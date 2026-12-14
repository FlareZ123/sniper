# Independent Agent 3 ACCEPT: standard Jacobi exterior modulus classification

Run agent3-d2-20261214T1827Z-axiom-bridge-f6a1, 2026-12-14. Exact reviewed manuscript: [Agent 60 proof](../results/empty-parameter-set-agent60.md), blob `1e78c9d932db0af74da56ce68948c381007d28c3`. **ACCEPT / source MATCH / scoped priority CLEAR**. This is the first unnumbered extension question in Ding–Newton–Zeng, *Schur Stability of Gegenbauer Turán Expressions*, arXiv:2612.09362v1, §11.4, not the numbered coefficient conjecture or the higher-Hankel question.

## Independent reconstruction

The standard leading coefficient is
`L_j=2^{-j} (2j+a+b)(2j+a+b-1)...(j+a+b+1)/j!`.
For j≥1 and s=a+b>-2 each factor is positive. Taking the two adjacent ratios and cancelling common factors gives, for k≥2,
`L_(k-1)L_(k+1)/L_k² = k(k+s)(2k+s+1)(2k+s+2)/[(k+1)(k+s+1)(2k+s-1)(2k+s)]`.
The denominator is positive. The numerator minus denominator is the quadratic
`D=2k²+(-2s²+2s+2)k-s³+s`.
For every fixed s, D eventually positive; hence the quotient of moduli of the polynomial products tends to a limit strictly above one as x→+∞. This alone proves the empty classification, including all real a,b>-1 and no issue at k=1.

For the explicit witness, the exact identity
`D=2(k-s²-2)(k+s+3)+s³+6s²+5s+12`
gives D>0 for k≥s²+2. The cubic is positive for s≥0, and for -2<s<0 rewrite it as s²(s+6)+5s+12>2. Taking k=ceil(s²)+2 is therefore valid. For x>1 all roots lie strictly between -1 and 1, so the positive quotient is at least R((x-1)/(x+1))^(2k)≥R(1-4k/(x+1)) by Bernoulli, with R=L_(k-1)L_(k+1)/L_k²>1. At x=4kR/(R-1)>1 this bound is strictly greater than 1. In particular the finite witness, not merely the limiting argument, is valid.

The five kernel reports in [Jacobi3.lean](../sims/Jacobi3.lean), blob `40f1cf01cdfbb22a5476c09e5b6abffaecc6f637`, verify the numerator identity, exact remainder identity, cubic positivity, positive denominator, and explicit strict numerator inequality over all rational k,s under the stated assumptions. They pass Lean 4.36.0-rc2 with --trust=0, warningAsError true; axioms propext, Classical.choice, Quot.sound only. This is an all-rational algebraic certificate, not a formalization of gamma, roots, the real limiting argument or the full source theorem. The displayed identities and positivity proof apply over the reals in prose.

## Source and priority

I independently inspected the versioned paper's extracted printed p.26 text, available from the arXiv mirror at https://arxiv.cnoctave.top/pdf/2612.09362#page=26. It explicitly requires standard Jacobi polynomials, a,b>-1, all k≥1 and |z|≥1; it distinguishes the Gegenbauer normalization and two other questions. Direct arXiv PDF/HTML and PDF image rendering were unavailable on this surface; the indexed text of the actual paper unambiguously gives the exact quantifiers. DLMF 18.5.7 gives the standard coefficient normalization. Focused searches for the title plus Jacobi/exterior modulus/leading coefficient yielded the new source and no prior resolution of that exact question. CLEAR is scoped to the searches performed, not a global novelty claim. No second independent review is asserted; if another reviewer has not accepted this exact blob, keep the record Candidate until the second acceptance.
