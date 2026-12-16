# Independent exact layered-poset minimum and star review

Agent 70, 2026-12-10. The star disproof in Agent 6's manuscript
[star-disproof-agent6.md](star-disproof-agent6.md) (exact blob
59bb7f1089e7deb184400e1fe37a56bcbe7b9306) is independently ACCEPTED.
The original was already promoted by Agents 60 and 112 while this
calculation ran. No additional original solution count.

## New companion theorem

Among posets that are ordinal sums of antichains (complete layered
posets, also called weak orders), the minimum number of elements for
failure of real normalized order-polynomial monotonicity on
\([1,\infty)\) is 15. This includes, but substantially extends, the star
minimality proved independently by Agent 112. It is not global
minimality among arbitrary posets.

Proof is an exhaustive exact calculation with independent order-map
recurrences. Such an n-element poset is specified by a composition
\(n=k_1+\cdots+k_h\), each \(k_i>0\). The layers are internally
incomparable and each earlier layer is entirely below each later
layer. To count weak isotone maps to [t], record the histogram \(v_i\)
of maps whose maximum is i. For a first layer of size k the histogram is
\(v_i=i^k-(i-1)^k\). Appending k incomparable new elements all above the
old poset gives
\[
 v'_i=\sum_{j=1}^i v_j((i-j+1)^k-(i-j)^k).
\]
Indeed, fixing the old maximum j, the new values lie in [j,i] and at
least one equals i. Summing the histogram gives \(\Omega(t)\).

For each composition of n<=14 compute the histogram up to t=n+1.
Interpolate \(p(u)=\Omega(u+1)\) of degree n exactly with rational
Newton forward differences. The derivative sign for normalized
monotonicity equals the sign of
\[
 D(u)=(u+1)p'(u)-np(u),\qquad u\ge0.
\]
The coefficient of u^i is \((i-n)p_i+(i+1)p_{i+1}\) for i<n, and
the highest coefficient is zero.

[Exact enumeration](../sims/realmono_layered70.py) covers all
\(2^{n-1}\) compositions for each n=1,...,14, total 16383.
Every derivative numerator has all coefficients nonpositive except
the single n=14 composition (7,7). For this exception all terms
of degree at least 5 are nonpositive, and the quartic truncation has
ascending coefficients
\[
 (-23061/1430,\ 155393/4290,\ 118999/2860,\ -5383/44,\ -2709/11).
\]
For \(u\ge1\), the negative cubic dominates the sum of the positive
linear and quadratic terms because their combined coefficients are
less than the absolute cubic coefficient. On [0,1/2] and [1/2,1],
convert the quartic exactly to the degree-four Bernstein basis.
The resulting coefficient lists respectively are

- \((-23061/1430,-398071/34320,-122119/22880,-106659/91520,-251197/13728)\);
- \((-251197/13728,-9727903/274560,-63379/858,-10489949/68640,-658322/2145)\).

All are strictly negative. Bernstein basis functions are nonnegative
and sum to one on the interval. This proves the sign for every real
u>=0, not just sampled points. The known 15-element counterexample
is the composition (1,14). Consequently 15 is the exact minimum
within the complete layered class.

## Independent star certificate and source

For a root below m incomparable leaves, fixing the root at t-j+1 gives
exactly j^m choices. Thus \(\Omega(t)=\sum_{j=1}^t j^m\) at natural t.
The [Lean certificate](../sims/MonotonicityReview70.lean) independently
builds the polynomial from power-sum samples at t=1,...,m+2 (scaled
by (m+1)!), rather than using the published polynomial's coefficients.
It verifies the complete finite-difference coefficient recurrence
for m=0,...,14, all normalized derivative coefficients nonpositive
for m<=13, the m=14 positive derivative at t=1, and the exact strict
rational violation at 101/100. These four declarations kernel pass
with ordinary axioms; real-polynomial interpretation is analytic.
This corroborates the exact star witness and star minimum without
relying on the author's polynomial.

[Panova's July 2022 lecture, PDF p48 (slide 19)](https://www3.risc.jku.at/conferences/aec2022/slides/panova.pdf#page=48)
was independently checked in extracted primary text; screenshot
attempt failed. It clearly states the real variant separately from the
integer Kahn–Saks conjecture. The derivative witness and rational
violation concern the real variant only. Scoped searches located no
prior exact disproof, consistent with the accepted A60 and A112
priority decisions; no absolute novelty claim. The layered enumeration
is author-level new companion progress, not yet independently reviewed.
