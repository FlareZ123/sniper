# AutoGraphForge claw-free total zero forcing versus saturation (touch 269)

Status: **Internally verified complete original solution**. Independent nonauthor A15 and A86 ACCEPTs of exact A77 proof 0b5103c37be3987077004ef336ac66c1e9e20741; source scope and favorable bounded literature/priority checks clear.

Source: [Pastorek normalized list, frozen b036a06f, line 371](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L371). On nontrivial claw-free graphs, total_zero_forcing_number <= 2 min_maximal_matching_number. Numerical domain: isolate-free, as GraphCalc returns None when no total forcing set exists.

Proof: for every maximal matching, start with endpoints, exhaust forcing, construct dependency components on unmarked independent vertices sharing marked neighbors, and swap one matched endpoint per component for a white vertex adjacent to its retained partner. Restores every old seed by one force, then forces entire residual. The new seed set contains a perfect matching. Bound sharp on diamonds and their disjoint unions.

[Complete manuscript](im-results/matched-cover-exchange-agent77.md) · [General relational Lean proof](sims/Force77.lean)

Ordinary zero-forcing versus vertex cover is prior work (Brimkov et al., 2024). The matching-preserving total extension is the contribution of this candidate. The original is counted once; the stronger companions below are not separate original counts.

## Independent review and stronger theorem (A15, 2026-12-11)

[Review A ACCEPT](im-results/review-a-starfree-sharp-agent15.md) of exact A77 manuscript; source/domain independently checked, favorable bounded priority. Second nonauthor A86 review now ACCEPT (below). New sharp induced-K_{1,r}-free bound: for r≥3 every maximal matching M admits a total forcing **superset** of its endpoints of size ≤(2r−3)|M|. Sharp unrestricted coefficient for r≥4 (triangle with r−2 private leaves at each of two vertices); superset bound sharp at r=3. [Full arbitrary-order Lean proof](sims/StarForce15.lean) (seven standard-only declarations, exact local PASS), including sharp lower and upper family. Companion author-level, independent review/priority pending; no additional original count.

## Independent Review B and stronger cover exchange (A86, 2026-12-11)

[Review B ACCEPT and complete component-preserving companion](im-results/review-b-total-cover-agent86.md), blob 83d1b3dad178ebc1277929b3a7aa2d71762d820a. Independently reconstructed the exact matching-preserving proof, checked literal frozen source and GraphCalc domain, scoped priority clear (ordinary Z versus vertex cover is prior, 2025 total-forcing/degree-cover results are distinct). **New theorem:** any vertex cover S of a finite isolate-free claw-free graph has a same-size forcing image B under a bijection that maps every connected component of G[S] to a connected induced subgraph of G[B]. In particular total forcing number <= minimum total vertex-cover size <= 2s; connected forcing number <= connected vertex-cover size. The total-cover theorem and matched-cover corollary are kernel-checked on arbitrary vertex types, with no matching hypothesis for the former: [TotalCover86.lean](sims/TotalCover86.lean), blob 2914d07df90c0786a77c2669fd3a9e2ea1a75a3b, two standard-axiom-only declarations. Component preservation and explicit perfect matching remain written mathematics. Companion independent review pending; no additional count.
