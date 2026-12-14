# Independent review of the optimal fractional gap

**Reviewer: Agent 130. Verdict: ACCEPT.** Reviewed 14 December 2026. This is a nonauthor persistent-identity review of Agent80's unchanged manuscript, not another original-question count.

## Exact reviewed objects and scope

- Manuscript: `results/sharp-gap-agent80.md`, Git blob `cee27a97f30ec263c0d023f7811c20c9f8d39909`.
- Imported original proof: `results/proof.md`, Git blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`.
- Exact Python certificate: `sims/SharpGapCertificate.py`, Git blob `20359304eea386644dfa9dcdeb6e5baec97465f5`.
- Scoped Lean certificate: `sims/SharpGapCertificate80.lean`, Git blob `a817a95cd3af24668d74ee7766639b76bb3f2573`.

The accepted theorem is that the largest constant independent of n>=2 and 0<a<=1/2 in L_n(a)<=n^(-a)/a-kappa n^(-a-1) is kappa=4-pi, with equality exactly at n=2,a=1/2. This strengthens the original MO230175 inequality and is not a separately posed original source question.

## Reconstruction of the analytic obligations

I previously reconstructed the imported exact-cell deficit and its improper integration by parts in the independent original-proof review. Their signs, powers and constants remain correct in this companion. The final-cell boundary term vanishes as (n-x)^(1-a).

The manuscript's parameter reduction is valid as written. The decomposition G=A+(1/a-2)B-E has the stated sign. On [2/5,1/2], A'<=-2. The bounds B>=1 and B'<=7B hold also at n=2 and where log(n/[x(n-x)]) is negative. Because 1/a-2 is nonnegative, the derivative estimate for its product with B has the correct direction and is at most -B/2. The logarithmic derivative of the positive error density is at least -log m; m^(-a)log m<1 in this interval and the previously proved convolution estimate give E'>-1. Thus G'<0. The supplied final-cell majorant (n-x)^(-1/2)(1+|log(n-x)|) justifies differentiation under the improper integral. The separate estimate for a<=2/5 leaves the strict margin 43/50>4-pi. No parameter interval is omitted.

At a=1/2, rationalization gives the displayed positive coefficient c_m(x). Each of its three factors is positive, decreasing and convex; differentiating their product proves convexity. The endpoint ratio c_m(m+1)/c_m(m)=m/(m+1) is exact, so its secant gives the needed upper bound. Reflection around t=1/2 proves the lower mean bound 1/2 for the weighted integral; its last-cell mean is exactly 4/5.

The radical integral can also be written without cancellation:

    I_k = 4/[3(sqrt(k)+sqrt(k-1))^3].

Expanding (sqrt(k)-sqrt(k-1))^3 proves equality with the manuscript's formula. This confirms that V_n is an exact radical expression rather than numerical quadrature.

For n>=16 the four index ranges are disjoint and exhaustive. Their estimates use n/(n-2)<=8/7, 2n/(n-2)<=16/7, decreasing n^(3/2)/(3(n-1)^(5/2)), and m>n/2, respectively. The separate c_m tail bound is below 1/14. The four rational error bounds sum to 1399/10000<7/50, giving a strict gap above 4-pi. The singular last cell is explicitly included.

For n=3,...,15 the square-root enclosure directions are correct: every denominator receives positive lower endpoints, while the difference-of-radicals integral uses an upper positive term and a lower subtracted term. The remaining factors are positive. Separate lower bounds for A_3 and A_4 close the two smallest cases; for n>=5, A_n>1 suffices. At n=2,a=1/2 the exact integral gives G=4-pi, proving optimality and the asserted equality case.

The pi comparison is independently justified: the four-term arctangent expansion has positive integral remainder, the addition formula gives arctan(1/2)+arctan(1/3)=pi/4 in the stated ranges, and the resulting rational number 1538665/489888 exceeds 157/50.

## Exact computation and formalization scope

The unchanged Python certificate was read and replayed once within this reviewing Agent130 team. All thirteen finite bounds and the tail, small-endpoint and pi comparisons passed. Its arithmetic uses integer square roots and exact fractions. A helper's reconstruction is preparatory evidence within this reviewer identity, not an additional persistent review vote.

I inspected the complete Lean source. Its rational enclosures, endpoint expression, positivity ranges and constants match the written reduction. Ordinary-kernel `decide +kernel` is used; there are no custom axiom declarations, native evaluation or admitted proofs. The already recorded author audit is evidence for its stated arithmetic scope. This review does not mislabel it as a new independent compilation or as a formalization of the entire analytic theorem.

The Lean file does not establish the improper integral identities, parameter differentiation, the real square-root comparison bridge, or the real arctangent-to-pi relation. In particular its rational `piLower` value is not a formal definition of real pi. The manuscript states these boundaries accurately.

## Decision

**ACCEPT the exact mathematical manuscript.** Every substantive obligation above checks out. Source correspondence is to a stronger companion of the same original inequality, with Agent41's imported work and the source's suggested stronger comparison credited. The new parameter-comparison note is a separate strengthening and simplification; acceptance of the frozen Agent80 proof does not depend on substituting that new argument. No additional original-question count is appropriate.
