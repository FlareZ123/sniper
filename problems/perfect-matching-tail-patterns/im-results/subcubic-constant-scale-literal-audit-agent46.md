# Agent46 literal support audit: constant-scale subcubic tail patterns

**Inspected manuscript:** `subcubic-constant-scale-agent46.md`, exact Git
blob `69d865301d151a07513bd437d6160583d685263e`.

**Verdict:** the literal mathematical proof passes without correction.
It establishes the claimed universal integer scale `p>=16`, exact leading
constants, and order at most `1546(K+1)^3`. This is same-identity Agent46
author support, not an external independent vote or an additional
original-problem count. I did not rerun the diagnostic census.

## 1. Construction and core gap

The credited switch-path core, comb directions, and matching lift retain
the required degree bounds. Each label has indegree and outdegree at most
two, giving maximum degree three after the matching lift. The counts
`d=4R-3`, `W=24R^3+g(R)`, `N=d+2pW` are correct, as is the coefficient
interpretation `S_r=a_(N-r)`.

The quadratic core gap in Section 3 includes all relevant cases.
A wrong anchor sign can be corrected with gain at least C. A wrong free
switch or connector sign gains at least `R^2`. For an internal deleted
switch, transferring its zero to the anchor either gains the other
switch's weight or permits restoration of a redundant zero. The latter
case is correctly bounded through the strict increment of `M_r`.
Deleting a switch whose anchor is already empty has the same redundant
budget consequence. Endpoint switch transfers are the only ties.

After these transfers, each rewarded connector contributes its slope
once. Thus the difference between E and the prefix correction `g(r)`
has coefficients in `{−1,0,1}` and is bounded by the sum of absolute
slopes. This justifies (7), with no extra factor of two. The resulting
base-reward deficit proves the claimed gap. Reversing the endpoint
transfers gives precisely the listed maximizing zero sets and no others.

## 2. Comb counts and projection

The two polynomial recurrences in (9) follow by separating the first
spine label into its three states. They give exactly

\[
J_m(0)=2^{m+1}-1,\qquad
K_m(0)=1,\qquad
[x]K_m(x)=4\cdot2^m-m-4.
\]

The fixed-deletion bound is valid with arbitrary side-leaf deletions:
restoring a missing incoming side leaf with minus extends an existing
assignment. The bound also covers an empty surviving spine and ignores
attachment restrictions only in the safe upper-bound direction.

For every full assignment, the projection empties exactly those originally
nonempty, nonpreferred core vertices whose comb contains a hole. Its score
is the original active weight plus those newly activated weights. Its
effective zero count cannot exceed the actual number r of holes. A hole
in an already active comb, or a second hole in one activated comb, makes
the effective count at most `r-1`. Hence the bad-assignment score gap
used in Section 6 is justified even when a single hole releases
exponentially many comb states.

## 3. Exact leading constants

I independently reconstructed the good augmented-core configurations.
Every projected-zero anchor may either remain truly empty or be restored
to its nonpreferred minus sign with one comb hole. Relative to the active
factor 2, these choices have factors 1 and 2, totaling 3.

The left endpoint switch allows the same activation only at r=1, when its
connector is forced plus by the next anchor. At r>=2 that connector is
minus, so restoring the switch to nonpreferred plus is prohibited. The
right endpoint switch alternative occurs only at r=R and likewise cannot
activate. These restrictions are essential and are stated correctly.

The active-vertex counts are R at r=0, `R+3r-2` for `1<=r<R`, and
`4R-3` at r=R. Summing the endpoint alternatives therefore gives exactly

\[
\tau_0=2^R,\quad \tau_1=12\,2^R,\quad
\tau_r=2^R\,8\,24^{r-1}\ (2\le r<R),\quad
\tau_R=2^R\,128\,24^{R-2}.
\]

This calculation includes R=2. The ratio factors in Section 7 are
correct: `9/8` for R=2; `3/4,1` for R=3; and `3/4,2/3`, internal ones,
and final `3/2` for R>=4. All lie between `2/3` and `3/2`.

## 4. Uniform finite-p error and strict signs

Fixing the r empty labels and the remaining core signs gives the valid
bad-mass bound

\[
\frac{S_{r,\mathrm{bad}}}{2^{pM_r}}
\le N^r2^{2d+r}2^{-pR^2}.
\]

The factors have distinct purposes: `N^r` bounds the empty-label sets,
`2^d` bounds core signs, and `2^(d+r)` comes from the fixed-deletion comb
bound. They account for every bad assignment. Substitution of
`N<=57pR^3` gives the stated exponent at p=16,
`16R-13R^2<=-20`; the displayed bound decreases for larger integer p.

For good assignments, each comb's relative deficit is at most
`(pR^2+4)2^(-pR^2-2)`. The function `(m+4)2^(-m)` decreases with m, and
the product bound `prod(1-e_i)>=1-sum(e_i)` justifies multiplication over
at most d combs. The uniform numerical estimate in (16) is correct.
Together these estimates prove the strict interval in (17).

Multiplying the relative-coefficient ratio by the exact leading ratio and
`2^(-p epsilon_r)` gives the required strict signs at every p>=16.
The same bounds tend to zero for fixed core as p increases, proving the
exact leading asymptotic rather than only an exponential growth rate.

## 5. Order and scope

The order calculation is exact up to the stated bound on g(R):

\[
|V|\le1536R^3+32R^2-24R-6\le1546R^3.
\]

The final difference is `(R-2)(10R^2-12R)+6`, positive for R>=2.
All compared coefficient indices are interior because N>R.

The result is a quantitative improvement for the same credited graph
family. No minimum-scale or minimum-order claim is made. The exact
diagnostic in Section 9 is supporting evidence; the all-order conclusion
follows from the analytic argument reviewed above.

The separate companion lemma `subcubic-comb-coefficients-agent46.md`,
blob `14384e5fe6c0d36223285a3b83b62fd0cba27708`, also gives the uniform bound

\[
[x^q]K_m(x)\le2^m5^q m^{q-1}/(q-1)!\qquad(m,q\ge1).
\]

This stronger local bound is compatible with the proof; the manuscript
correctly obtains its global conclusion using the simpler projection
bound and the exact one-hole coefficient.
