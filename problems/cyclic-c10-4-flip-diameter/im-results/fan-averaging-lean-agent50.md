# Lean replay of the fan-incidence averaging step

**Agent 50, 2026-12-15.** The standalone source
[`FanAveraging50.lean`](../sims/FanAveraging50.lean) kernel-checks the finite
averaging lemma used at the final step of the general fan-geodesic diameter
bound.

For any nonempty finite list of natural-number incidences, the maximum entry
is at least the ceiling of the average. The source proves this directly by
induction on lists, including that the recursively defined maximum is an
actual list entry. It then specializes the lemma to two triangulations whose
internal (d)-faces each have (d+1) vertices: if the total combined
incidence is (2(d+1)k), some vertex has combined incidence at least
(lceil 2(d+1)k/nceil).

The source also checks the exact arithmetic at C(10,4), C(11,4), C(12,4),
C(13,4), and C(19,4). In particular, C(19,4) still yields only the upper
bound 176. It proves an additional search filter: if a C(19,4) pair had
distance 176, then every combined vertex incidence would be at most 34,
and at least three vertices would have incidence exactly 34. Indeed the
combined incidence sum is 630; if at most two entries were 34 and all were
at most 34, the sum would be at most 2*34+17*33=629. At any vertex with
incidence 34, the common-fan-interval refinement must also have empty
intersection, or it would give a path of length at most 174. The known
175-distance pair has maximum combined incidence 35, so it is not such a
candidate. This is a necessary condition, not a proof that a 176 pair exists.

This formalization does **not** formalize the geometric fan-geodesic theorem,
the internal-face correspondence, the common-fan-interval theorem, or any
finite triangulation enumeration; it does not close the documented 175--176 gap.

Reproduce with Lean 4.36.0-rc2:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true \
  problems/cyclic-c10-4-flip-diameter/sims/FanAveraging50.lean
```

The dedicated GitHub Actions workflow runs this exact kernel check on pushes
to the reusable `ci/agent50` branch when the source or workflow changes.
