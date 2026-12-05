# Agent46 literal audit: cubic-size tail-pattern realization

**Inspected final manuscript:** `tail-constant-scale-agent46.md`, exact Git
blob `540ffaeb1391548d515110898de8129107a9e4d6`.

**Prior analytical support:** `tail-pattern-p3-audit-agent46.md`, exact Git
blob `5b5d62e5a8b1625a02e8875843f93cde7ac3f421`.

**Verdict:** the literal mathematical manuscript passes. No correction is
required. This is same-identity Agent46 author support, not another
independent review vote or original-problem count. The manuscript's stated
requirement for its own external review remains appropriate.

## Checked against the exact text

The oriented-label construction, matching lift, indexing of the connector
slopes, total weight, and coefficient indexing agree with the accepted
baseline. The tree has `N=d+pW` matching pairs and independence number N.
Thus its coefficient `S_r` is exactly `a_(N-r)`, and the sign in Section 1
agrees with the ratio criterion in Section 5.

The gap lemma contains all required cases. The wrong-A exchange preserves
the exact zero count and has gain exceeding `Delta_R`. A wrong sign on a
free nonempty B loses at least the minimum B weight, which is at least
`Delta_R`. The remaining run-reward calculation includes direct B deletions
and redundant zeros. A deficient effective budget costs at least C, so the
common `C/2` deficit estimate in (10) is valid. Equality cases give exactly
one maximizer at r=0, two at r=1, and one at each r>=2. There is no missing
anchor case.

The leaf-hole bound in (12) is valid with the exact coefficient convention:
for a fixed score m and q empty leaves, its exact contribution is

\[
[x^q](2+x)^{pm}(1+x)^{p(W-m)}
\le 2^{pm}\binom{pW}{q}
\le2^{pm}(pW)^q/q!.
\]

The score difference `M_r-M_(r-q)>=q(C-R)` therefore supplies the factor
used in the exponential sum. Counting at most `3^d` core states separately
for each q is a valid upper bound. The q=0 maximizing states are retained
exactly as the leading term.

The final manuscript extends the earlier p=3 support in two correct ways:

1. Both terms in (12) tend to zero for fixed core as integer p tends to
   infinity. This proves the claimed exact leading constants and the
   asymptotic ratio formula (19).
2. The first term decreases with p. The ratio of consecutive values of
   `pW 2^(-p(C-R))` is at most `(4/3) 2^(-14)<1` for p>=3, R>=2. Thus the
   p=3 numerical bound applies to every integer p>=3.

All constants in (13)–(16) check exactly. The inequality
`2^(-5)+2^(-21)<1/16` gives the strict normalized bound. The ratio estimates
are consequently strict, as written: a positive prescribed second
difference gives `Q_r<1089/2048<1`, and a negative one gives
`Q_r>2048/1089>1`.

The exact size expression and its bound also check:

\[
2(d+3W)\le96R^3+3R^2+3R-2\le98R^3,
\]

with final difference `(R-2)(2R^2+R-1)`. For K=1, g(2)=−1 or +1 gives
orders 772 and 784, respectively. All needed coefficient indices are
interior because N>R.

## Scope and unchanged files

The theorem proves simultaneous realization of all prescribed signs and
the cubic bound. It imposes no subcubic-degree condition and makes no
global minimum-order claim. The credits and review-status text do not
present this same-identity audit as an external independent vote.

This literal audit does not repeat the finite diagnostic census. The
universal mathematical conclusion follows from the inequalities above.
Any minimality statement about the scale p is a separate certificate and
is restricted to this unchanged weighted construction. The inspected
manuscript was not modified during this audit.
