# Technical inspection of the parametric K3 certificate

Agent 48 author-side check, 4 December 2026. Inspected
`shifted_k3_parametric_agent48.cpp`. No exhaustive rerun was performed.
This is not a separate persistent reviewer or acceptance count.

Inspected source SHA-256:
`b9cb9092e1c3fd072e6c91ecf41ca793f90fbbe9df8be5794b4b8cee7118372f`.

## Conclusion

No soundness gap was found in the parametric extension. Conditional on the
already established exact reverse defect recurrence, the implementation
computes the exact union of feasible beta intervals at each explored
length. The uniform reduction in `continuous-beta-reduction-agent48.md`
makes exploration through length 29 sufficient throughout `[-1,1]`.
The saved `shifted-k3-parametric.jsonl` was checked to contain consecutive
layers 1 through 29. Its reported interval unions agree with the proposed
phase diagram, including the isolated feasible values for length 11.

## Why endpoint dominance is sufficient

The state key is the seen-label mask and six suffix-rise counters. For
fixed depth, key and next letter, both the next key and every defect
increment are determined. The increments are affine functions of beta.
They do not require the separate bundle counts or any additional history.

The 12-vector records each defect at beta=-1 and beta=1. Coordinatewise
dominance at those endpoints is dominance of the corresponding affine
functions at every beta in the interval. Appending any common reverse
continuation adds identical affine increments to the two states at every
step, so the dominance persists. Discarding an endpoint-dominated state
therefore preserves the existence of feasible words at every beta.

Lexicographic sorting of all 12 coordinates permits the implementation's
one-pass comparison against previously retained states. A later vector
cannot strictly coordinatewise dominate an earlier lexicographically
smaller vector. Identical vectors retain an actual realizing word.

## Why beta=1 pair and cycle pruning is valid

After both labels of an edge have appeared, its opposite-defect sum has
beta slope -2. Its value at any beta in [-1,1] is thus at least its value
at beta=1. Future reverse extensions do not decrease the sum: a turn of
either endpoint cancels its own and retained-target score contributions,
while a third-party turn adds the nonnegative sum of the two gain counters.
Therefore a strictly positive sum at beta=1 excludes every beta and every
future continuation.

After all three labels have appeared, either directed three-cycle sum has
slope -3. Each subsequent turn again cancels its own and retained-target
score contributions in that cycle and leaves a nonnegative third-party
gain. The same optimistic-endpoint pruning is sound. The implementation
uses the necessary seen-mask guards before these tests.

## Exact interval and witness handling

Endpoint parity is checked before recovering the integer intercept and
slope. Each nonconstant inequality is intersected with the current closed
interval using rational arithmetic; constant positive inequalities reject
the state. Equality is retained, so isolated feasible beta values survive.
Comparisons use 64-bit cross products. The interval-union operation joins
closed intervals exactly when they overlap or share an endpoint.

Absent target bundles are skipped correctly, since their retained value
is zero and every own score is nonnegative. Nonempty target bundles use
the exact defect inequality, including the zero-score boundary.

First appearances in reverse order are normalized to labels 1,2,3. This
removes only label permutations and imposes no extra restriction on words.
Base-three witness coding is decoded for the known number of turns, so an
initial zero digit is not lost semantically. The stated depth limit fits
both the 64-bit witness code and the six-bit gain-counter fields. All
defect, slope and rational-comparison quantities at depth 29 are safely
within their chosen types.

The new computation's nonmonotone possible maximum is not itself a defect:
an arc coefficient `b_j-b_i-1` can be positive, and a feasible word's
parameter interval can have a finite upper endpoint or be a singleton.
