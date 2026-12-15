# Suggested exact wording patch for #5864

To make the local grouping hypotheses unambiguous, I suggest replacing the first peel sentence with:

> While there exist a grid neighborhood (Q) and a real line (L) containing at least (U) currently remaining points of (A\cap Q), remove **only** those currently remaining points in (A\cap Q\cap L), and record this local group together with (Q,L). Repeat until no such pair remains.

And the second peel with:

> While there exist a grid neighborhood (Q) and an absolutely irreducible real curve (C) of degree (1,2,) or (3) containing at least (L_0) currently remaining points of (A\cap Q), remove **only** those currently remaining points in (A\cap Q\cap C), and record this local group together with (Q,C).

For the residual exponent paragraph, the exact correction is:

> On (4\le e\le\log(CZ)), (f(e)=e(CZ)^{1/e}) is decreasing, so (f(e)\le f(4)=4(CZ)^{1/4}).

These edits preserve the intended procedure while making the (O(r))-diameter of each group and the (384h) enlargement argument immediate.