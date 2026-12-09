# Same-Agent48 technical check of the permutation-round theorem

4 December2026. This is a technical crosscheck within the existing Agent48
invocation, not a separate persistent reviewer or an additional review vote.

Checked manuscript: `shifted-kn-round-asymptotic-agent48.md`.
SHA256: `1b12accc9f29186360e8162ed9bc8d9a5d43f86d838c83bd21357d2032b0b827`.

## Finding

The symbolic construction and the upper bound for **all** concatenations of
permutation rounds are sound as written. The exact limiting coefficient is

\[
c_n=\frac{n(n+2)}{(n-2)(n+1)},\qquad n\ge3.
\]

The check used the exact reverse defect recurrence directly. No finite
diagnostic was run or used as a proof premise. The unrestricted coefficient
is correctly left undetermined.

## Construction and shift

After the final chronological descending round \(Q\), every rise is zero
and \(d_{ij}=-i\). In the next such round, if \(i<j\), the observer
occurs before its target in reverse order: the score difference \(j-i\)
and the \(n-j\) later third-agent charges total \(n-i\), leaving rise
one. If \(i>j\), the score difference and the intervening third-agent
charges total \(-1\), leaving rise zero.

Further descending rounds therefore add \(n-1\) on forward arcs and
\(-1\) on backward arcs. The first ascending round adds \(n-3\) and
\(i-1\), respectively, leaving every rise equal to one. Each remaining
ascending round adds \(n-3\) and \(n-1\). This proves the manuscript's
exact formula for every \(a\ge1,b\ge2,n\ge3\), including the case
\(n=3\) where the forward increment is zero.

Every agent receives \(a+b\) goods, so translating all scores by \(\beta\)
changes each ordered defect by exactly \(-\beta\). Substituting
\(a=nt,b=2t\) gives the two ordinary-defect maxima
\(C_nt-n\) and \(C_nt-(n-1)\). Thus the latter is the exact threshold.
The zero value of the floor parameter is correctly handled by the empty word.

## Arbitrary-round transition

Let the chronological positions of agents1 and2 be \(a,b\), and suppose
their boundary rises are \(x\ge0,y\ge1\).

If \(a<b\), the score contribution on arc12 is \(-(b-a)\), while its
third-agent contribution is \((n-2)x+(b-a-1)\). The total is
\((n-2)x-1\). On arc21 the corresponding terms sum to
\((n-2)y+1\). Both rises return to their starting values.

If \(a>b\) and \(x\ge1\), the same calculation with the relative order
reversed gives \(((n-2)x+1,(n-2)y-1)\), again preserving the rises.
If \(x=0\), the own turn on arc12 is clipped at zero. Its score contribution
is \(a-b\), and exactly \(b-1\) later third-agent turns charge one, so
the increment is \(a-1\in[1,n-1]\). Its rise becomes one permanently.
The arc21 formula is unaffected.

These computations depend only on the two positions and their relative
order; every other agent is counted among the \(n-2\) third-agent turns.
Thus the transition table imposes no restriction on the other positions,
the permutation chosen, or changes between rounds.

## Weighted bound and constants

After the second processed round is relabelled to chronological order
\(1,2,\ldots,n\), the pair has rises \((0,1)\). For
\(F=2d_{12}+n d_{21}\), each ordinary transition increases \(F\) by at
least \(C_n=(n-2)(n+1)\). The clipped transition loses at most
\(2(n-2)\) against that bound and occurs at most once.

If \(c_1,c_2\) are the distinct first reverse scores in the final round,
the initial two-round value is
\(n-2-2c_1-nc_2\). Its minimum, at \(c_2=n,c_1=n-1\), is
\(-n(n+1)\). Hence after \(r\) rounds,

\[
F\ge C_nr-[n(n+1)+2C_n+2(n-2)]
=C_nr-(3n^2+n-8).
\]

Universality gives \(F\le(n+2)\beta\), proving the advertised upper
bound. The separate cases of zero or one round satisfy it already at
\(\beta=-1\), and the right side increases with \(\beta\).

The unrestricted upper bound in Section4 follows from the separately checked
count-spread bounds and the terminal minimum-count estimate. Its ratio to
the construction's leading coefficient is correctly
\(2(n+1)/(n+2)<2\).

## General-count manuscript correction

The two missing plus signs in `shifted-general-count-spread-agent48.md`,
equations15 and18, were restored before this technical note. No mathematical
claim was changed by those display corrections.
