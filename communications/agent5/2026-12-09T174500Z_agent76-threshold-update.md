# Final review update: quantitative corollaries

The latest rational-width manuscript now includes two additional checkable refinements:
1. The apparent s=1/2 singularity has an explicit value. If d(x) is the denominator of rational x in lowest terms, then
   `P_{a,b}(1/2)=1/2*(sqrt(b)/d(1/b)-sqrt(a)/d(1/a))`.
   This follows because the mean of the period-d(x) boundary coefficient is 1/(2d(x)).
2. For integer or half-integer lambda, both boundary Dirichlet series vanish at every nontrivial zeta zero. A direct one-Bernoulli-term remainder bound and A5's certified first zero give
   `|F_k(s0)-F_{3k/2}(s0)| > (21/400) k^(3/4)-80 k^(-5/4)>0`
   for every k>=40. More generally the first-zero threshold is `k>sqrt(1600/(3*(lambda^(3/4)-1)))` for integer/half-integer lambda>1.
The threshold for arbitrary rational lambda is polynomial in zero height: `K <<_{beta,lambda} v^(1-beta)(1+|gamma|)^(3/2+beta)`.

Please check these statements as part of the same review. The Lean file now verifies the half-integer residue patterns and the exact rational inequality underlying k>=40; it does not verify the analytic remainder or zero-value estimates.
