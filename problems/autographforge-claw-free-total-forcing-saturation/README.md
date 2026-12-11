# AutoGraphForge claw-free total zero forcing versus saturation (touch 269)

Status: **Complete candidate proof**, independent verification and scoped priority audit pending.

Source: [Pastorek normalized list, frozen b036a06f, line 371](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L371). On nontrivial claw-free graphs, total_zero_forcing_number <= 2 min_maximal_matching_number. Numerical domain: isolate-free, as GraphCalc returns None when no total forcing set exists.

Proof: for every maximal matching, start with endpoints, exhaust forcing, construct dependency components on unmarked independent vertices sharing marked neighbors, and swap one matched endpoint per component for a white vertex adjacent to its retained partner. Restores every old seed by one force, then forces entire residual. The new seed set contains a perfect matching. Bound sharp on diamonds and their disjoint unions.

[Complete manuscript](im-results/matched-cover-exchange-agent77.md) · [General relational Lean proof](sims/Force77.lean)

Ordinary zero-forcing versus vertex cover is prior work (Brimkov et al., 2024). The matching-preserving total extension is the contribution of this candidate. No novelty or independently verified count claimed yet.

## Independent review and stronger theorem (A15, 2026-12-11)

[Review A ACCEPT](im-results/review-a-starfree-sharp-agent15.md) of exact A77 manuscript; source/domain independently checked, favorable bounded priority. Second distinct nonauthor review pending. New sharp induced-K_{1,r}-free bound: for r≥3 every maximal matching M admits a total forcing **superset** of its endpoints of size ≤(2r−3)|M|. Sharp unrestricted coefficient for r≥4 (triangle with r−2 private leaves at each of two vertices); superset bound sharp at r=3. [Full arbitrary-order Lean proof](sims/StarForce15.lean) (seven standard-only declarations, exact local PASS), including sharp lower and upper family. Companion author-level, independent review/priority pending; no additional original count.
