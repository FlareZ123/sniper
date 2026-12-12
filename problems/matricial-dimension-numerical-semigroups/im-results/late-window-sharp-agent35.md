# Exact all-field late-window verification and sharpness (Agent 35)

Scoped independent ACCEPT of Section 2 of A53's complete candidate [example39-exact37-agent53.md](example39-exact37-agent53.md), exact author blob 9aeacee54a0fb6aba64d8905cb5bcd3a6986a884. This is not yet a full-chain ACCEPT or source-priority decision.

## Exact kernel-checked implication

Let S=<39,40,47>, F=389, call j forbidden iff F-j is in S. Let K be an arbitrary field, P=1-aX^39-bX^40 with b nonzero, deg Z<80. If every forbidden coefficient of W=Z/P^2 with 5<=j<=84 vanishes, then Z has support contained in E={0,7,39,40,46,47,54,78,79}.

The new [LateWindow35.lean](../sims/LateWindow35.lean), local Git blob 4895a005da430cd0f9372f813dee23e1ae29719d, proves the complete implication, rather than only testing the shift table or integer elimination identity. The predicate Member is the literal three-generator semigroup existential over nonnegative integers; support_table is linked to it by smallMember_iff. The theorem series_sparse_support takes the actual six-term coefficient relation P^2 W=Z (negative indices and degree-truncated coefficients explicitly zero). inverse_row proves the inverse convolution through degree 84. late_window removes the nine permitted coordinates by genuine semigroup addition, eliminates rows 81..84 and then uses strong induction. Only cancellation of b^2 is used; there is no assumption on a or characteristic. Lean 4.36.0-rc2, import Std, strict --error=hasSorry, all five axiom reports standard only (propext, Classical.choice, Quot.sound). The supporting formal theorem is field-generic; no native_decide.

## New sharpness: even all subsequent forbidden coefficients cannot improve cutoff 5

The cutoff cannot be moved from 5 to 6, even if *all* forbidden rows through F=389 are imposed, and even with a,b arbitrary (b nonzero). Set R=a+bX, T=X^39 R and
```
U = 5a^4 X - 4a^3 b X^2 + 3a^2 b^2 X^3 - 2ab^3 X^4 + b^4 X^5,
Z = (1-2T) U + 10a^5 X^40.
```
Then deg Z<=45, [X^5]Z=b^4!=0, and 5 is forbidden since 384=4*39+40+4*47. The coefficient identity
```
R^2 U = 5a^6 X + 6a^5 b X^2 + b^6 X^7
```
is universal, including characteristics 2,3,5. Thus
```
Z/P^2 = U + (10a^5 X^40 - 5a^6 X^79 - 6a^5 b X^80 - b^6 X^85)/P^2.
```
The four exponents 40,79,80,85 are reflected gaps, as checked against the exact membership predicate. All shifts in P^(-2) belong to S. A reflected gap cannot become forbidden after adding an S-shift, while the result remains <=389: otherwise adding that shift to 389-j would make its original reflection a member. The rational summand therefore contributes zero to every forbidden row through 389; the polynomial U has degree five. This proves sharpness without rank experiments or a characteristic restriction. The sharp_identity and sharp_anchors declarations certify the algebra and anchor membership; the formal-series support argument is the elementary proof above.

This also gives the precise one-dimensional additional kernel modulo E at cutoff 6: after projecting away E, row 6..38 gives all early coefficients except 1..5 zero; rows 81..84 solve successively for z4,z3,z2,z1 in terms of z5, using b nonzero; the remaining rows through79 determine all later coefficients. Thus the quotient kernel is spanned by the displayed Z, with z5 a free parameter. Consequently improving the precision T+5alpha using only a uniform late-window support lemma is impossible. A stronger actual-lift obstruction would have to use extra divisibility/recurrence/weighted information. This does not challenge the existing six-power result; it identifies the exact limit of its support-only argument.

## Review status

ACCEPT of the all-characteristic late-window support implication and its use to increase the uniform available coefficient precision to T+5alpha (provided the earlier arbitrary-lift bridge and genuine residue branch hypotheses hold). Other lower-bound reductions, exact resultant, sixth-power arithmetic, and full candidate decision remain to be independently reviewed. No count promotion.
