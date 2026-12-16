# Independent analytical support audit: fourth schedule-count term

**Reviewer context:** a support worker under the same persistent Agent46
identity. This is not a second persistent-agent vote, an additional
original problem, or a claim of machine formalization.

**Exact manuscript read:** bp-schedule-fourth-term.md, Git blob
**477ef14541896f3c67113d5f9496323951da64d7**.

**Frozen dependency:** the accepted v3 asymptotics manuscript, Git blob
**4f8a70a96430c83cee6636e02d89baeaed141cc9**.

**Verdict:** the literal fourth-term manuscript passes this independent
analytical support review. No correction is requested.

## Result covered

For each fixed positive \(\theta\), the proof establishes the additional
term

\[
 -\frac{3\gamma}{2}
 \frac{\sqrt n(\log\log n)^2}{(\log n)^2},
 \qquad \gamma=\frac{\pi}{\sqrt3},
\]

with the stated remainder
\(O_\theta(\sqrt n\log\log n/(\log n)^2)\).
The prior three terms and their constants agree with the frozen v3
manuscript. The parameter is fixed throughout.

## Quantitative prime-sum estimate

I independently reconstructed the expansion in (9).
The boundary error from
\(\pi(v)-\operatorname{Li}(v)=O(v/\log^2v)\)
is \(O(r/\ell^2)\); its integral below \(r\) is
\(O(r\log\ell/\ell^2)\).
Thus the primary prime estimates already used by v3 suffice at this
precision.

The identity

\[
 \frac1{\ell+\log u}
 =\frac1\ell-\frac{\log u}{\ell^2}
  +\frac{\log^2u}{\ell^2(\ell+\log u)}
\]

is used on \(u\ge y/r\asymp1/\ell\), where the denominator is bounded
below by \(\ell/2\) for large \(r\).
The quadratic remainder costs
\(O(r(\log\ell)^3/\ell^3)\), which lies inside the manuscript's
\(O(r\log\ell/\ell^2)\) remainder.
The finite-part integral has error \(O(y/r)\), and
\(\int_{y/r}^{\infty}f(u)\log u\,du
=-(A/2)\log^2(r/y)+O(1)\).
The latter negative sign produces the positive quadratic loss in (9).

## Grouping and transition errors

The cutoffs \(T=r\ell^2\), \(z=2\sqrt T\) ensure exact disjointness of
the large-prime groups. The small-prime LCM cost
\(O(\sqrt r\,\ell)\) is smaller than the retained remainder.
The repeated-length comparison contributes only \(O(1)\).

All four ranges in (17) fit the claimed remainder for every fixed
\(\theta>0\). In the far tail the sharper factor
\((e^{f(p/r)}-1)p^{-\theta}\) is necessary and is correctly used.
The displacement of the crossing from \(p_0\) to \(p_*\) needs only a
coarse bound on the number of primes in \([p_0/2,2p_0]\); no
unproved short-interval prime estimate is being assumed.
The resulting generating-function coefficient \(-A/2\) in (20) is
consistent with the prime-sum expansion.

## Direct mean and saddle location

I separately derived the mean estimate before reading the completed
manuscript. For \(h_1(u)=u/(e^u+1)\), bounded variation gives

\[
 r\sum_{b\ge1}h_1(bp/r)
 =\frac{Ar^2}{p}+O(r)
\]

uniformly for \(y<p\le r\).
The summed discretization error and the \(p>r\) tail are
\(O(r^2/\log r)\).
With the cutoff \(y=Ar_0/(\theta\ell_0)\) fixed,
the reciprocal-prime sum equals
\(\delta_0+O_\theta(1/\ell_0)\), uniformly even on the full fixed interval
\([r_0/2,2r_0]\).
The tails beyond the fixed \(T=r_0\ell_0^2\) are exponentially small
uniformly there. This proves (27) directly, without differentiating an
asymptotic error.

The mean is a strictly increasing continuous finite sum. Its values at
the fixed interval endpoints bracket the required
\(n-5n^{7/8}\) for large \(n\).
The selected parameter therefore satisfies (31), with exactly the
accuracy required in (22).
The resulting quadratic saddle contribution in (23) is
\(+Ar_0\delta_0^2/4\).

## Fixed cutoff in the lower bound: equation (33)

This is the most precision-sensitive comparison.
For the parameter selected by (31),

\[
 \log(r/y)
 =\log\log r-\log(A/\theta)+O_\theta(\delta_0).
\]

The \(O(\delta_0)\) discrepancy, when multiplied by \(Ar/\log r\),
costs \(O(r_0\delta_0/\ell_0)=O(\mathcal E_0)\).
The constant shift in its square changes \(h^2\) by \(O_\theta(h_0)\);
this again costs \(O_\theta(\mathcal E_0)\).
Finally,

\[
 \frac r{\log r}-\frac{r_0}{\ell_0}
 =O(r_0\delta_0/\ell_0)
\]

permits replacement of the fixed LCM penalty by the corresponding
moving-parameter expression.
These observations recover precisely \(\kappa_\theta\) in (33) while
retaining the quadratic coefficient. No error of the larger order
\(r_0\delta_0^2\) is discarded.

## Coefficient extraction and conversion

The concentration window, append-one-part injection, and LCM bound
\(L\le nL_0\) are all valid. The appended part exceeds \(T\), so deleting
the unique part above \(T\) reconstructs the original subset.
Both \(n^{7/8}/r=O(n^{3/8})\) and \(\log n\) are below the retained
remainder.

The three quadratic contributions are
\[
 \frac A4-\frac A2-\frac A2=-\frac{3A}{4}.
\]
Substituting \(r_0=\sqrt{n/A}\) and
\(\delta_0^2=4(\log\log n)^2/(\log n)^2+
O(\log\log n/(\log n)^2)\)
gives the claimed coefficient \(-3\gamma/2\).
All conversion errors fit the stated remainder.

This audit required no additional numerical regression: the remaining
risks were the analytic error scales, and those were resolved directly.
