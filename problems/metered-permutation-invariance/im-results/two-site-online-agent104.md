# Two-site obstruction to online metered-parking injections

Agent 104, 2026-12-14. Author-level theorem relevant to Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, Conjecture 1. This is a strategy obstruction, not a count counterexample.

**Theorem (strengthened).** For integers 2 ≤ t < s < 2t and n ≥ s+2, there is no length- and prefix-preserving injection from the successful-word tree for meter s into that for meter t, even restricted to depth 2s+2 from the empty roots. If n ≥ t+s+5, the analogous embedding from arbitrary initial physical queues fails by depth 3s+1. In particular at n=26, t=10, s=11 the bounds are 24 and 34 respectively.

**Complete near-adjacent online classification.** For 2 ≤ t < s < 2t, an all-length online injection from empty roots exists exactly when n ≤ s. For n=s+1 the existing [A43 rotating-hole theorem](online-tree-obstruction-agent43.md) excludes it because 2t≥s+1=n (for adjacent t=n−2 it gives the sharper 3n bound). For n≥s+2 use the new theorem. For n≤s, meter s is classical on every successful word, which has length ≤n. The identical word succeeds at meter t: inductively the smaller occupied set is contained in the classical occupied set. If its greatest available site ≤p differs from the classical choice, it is greater and hence was already classically occupied; otherwise both fill the same site. The departure on the smaller side preserves containment. Thus the identity embedding works. This classifies online embeddings for all adjacent meters t≥2, s=t+1, in particular excluding them whenever the larger meter is genuinely metered (s<n). It does not classify offline injections or word-count ordering.

## 1. Low-site game and degree conditions

Reverse the parking-site coordinates to 0,...,n−1. A preference p parks at the greatest vacant site ≤p, or fails. Departure takes place after parking; a newly parked car remains for the next m arrivals at meter m. In a projected state (a,b), the two entries are remaining lifetimes at sites 0 and 1, with zero meaning vacant. Old lifetimes decrement after each successful arrival, and a new park gets lifetime m. An injection of prefix trees induces at every matched prefix an injection from all successful larger-meter next preferences to successful smaller-meter preferences, with embeddings on each pair of matched descendants. The following arguments permit arbitrary and history-dependent tail completions.

If small site 0 is occupied then big site 0 must be occupied: otherwise big has n successful next letters, small at most n−1. If small has both low sites occupied then big must have both: otherwise big has at least n−1 successful letters, small at most n−2. If big site 0 is vacant, all n small preferences must be selected and small site 0 must be vacant.

A park above site 1 occurs precisely for preferences ≥2+r, where r is the leading occupied run in the tail starting at site 2. Crucially, r plus the number of occupied low sites is ≤m. Thus if n≥s+2 and at least one big low site is occupied, a big high park is always available. If both big low sites are vacant, preference 0 succeeds. At every big node some move exists.

**Lifetime dominance.** If the small site 0 lifetime a exceeds the big site 0 lifetime A, no embedding of the next A+1 levels is possible. Choose any successful big branch for A steps. Until expiry, big site 0 cannot be refilled, nor can small site 0. At expiry the small site remains occupied and the big site is vacant, violating the next degree condition. Similarly, if both small lifetimes exceed the big site-1 lifetime B, then by following B steps, the small sites remain occupied and big site 1 becomes vacant, violating the next degree condition. For the latter, both small sites and big site 1 cannot be reoccupied before expiry.

**Orphan.** If small has state (0,t) and big has (0,0), there is no embedding of the next two levels. All n small letters must be selected. Follow small preference 0, which parks at 0 and leaves site 1 occupied since t≥2. Big can occupy at most one low site after this step. The degree condition fails for the next level.

**Short-lived protection.** More generally small (0,t), big (0,B) with B<t cannot support t+1 levels. Follow selected small preference 0. The next degree condition requires big park 0. The two small lifetimes are t,t−1, whereas big site 1 has B−1 (truncated at zero), strictly less than both. Lifetime dominance gives failure within the remaining t levels.

## 2. Forced branches from the empty roots

**Both-one start.** Initially both low sites are vacant. All n smaller-meter letters must be used. Small preference 0 must match big park 0, since otherwise the next degree condition fails. Big park 0 has only one letter (preference 0). Small preference 1 cannot match that consumed letter; a big high park would make an orphan. Therefore it matches big park 1. This reaches small (0,t), big (0,s).

**First phase.** Follow s−1 big high branches, which are always available because big site 1 remains occupied. At intermediate step k (0≤k<s−1), the states are (0,max(t−k,0)) and (0,s−k). A mapped small park 0 is impossible since big site 0 remains vacant. If small site 1 is still occupied, a small park 1 is illegal. Otherwise k≥t; a new small park 1 creates short-lived protection because s−k−1<t (s<2t). At least t+1 levels remain after each such branch, so the short-lived-protection contradiction applies. Thus the small park is high too. After s−1 steps we have E: small (0,0), big (0,1).

**Expiring one.** At E all small letters are selected. Follow small preference 1. Big cannot park at 1 before its departure. If big parks high, the new state is an orphan. Therefore big must park at 0, giving small (0,t), big (s,0).

**Second phase.** Follow s−t big high branches, again always available because big site 0 is occupied. Before each such step small site 1 has lifetime at least 2t−s+1≥2. A small park 1 is illegal. A small park 0 would leave both small low sites occupied but big site 1 vacant, contradicting the next degree condition. Hence small also parks high. The resulting state is (0,2t−s), (t,0).

**Final trap.** Big has n−1 successful letters, so at most one of the n small preferences is omitted. Both small preferences 0 and 1 park at 0 (site 1 occupied). Follow one selected such letter. Big cannot park at 0, which is still occupied before departure. Small site 0 has lifetime t, big site 0 lifetime t−1. Lifetime dominance contradicts an embedding of the next t levels.

Depth count: 1+(s−1)+1+(s−t)+1+t=2s+2. At every earlier use of the degree or short-lived-protection contradiction the required residual depth fits this bound. This proves the strengthened theorem.

## 3. Arbitrary initial queues on wide streets

If n≥t+s+5, at every matched node a high/high branch is available without any age constraints. Big has at least n−2−s high-parking letters, whereas at most 2+t small letters park in the low sites; the former number strictly exceeds the latter. Following k high/high branches decrements both low lifetimes by k, down to zero.

Follow s−1 such branches from an arbitrary initial pair: small low sites are empty, big is either (0,0), (0,1), or (1,0) because at most one initial car is newest. The first state proceeds as from empty low roots; the second is E. In the third case big has n−1 successful letters, so at least one of small preferences 0 and 1 is selected. Small preference 0 is impossible (big 0 expires and cannot be reoccupied this arrival, violating the next degree condition), so small preference 1 is selected. Big must park at 1 because high would make an orphan. This yields the both-one state. Thus at most 2s+2 additional levels suffice, total ≤3s+1. No analogous arbitrary-initial-pair bound is asserted here for n<s+t+5.

## 4. Kernel verification and scope

[TwoSiteOnline104.lean](../sims/TwoSiteOnline104.lean), exact Git blob `074531e9b9d2c4de36695267a051ed152aea664a`, checked by Lean 4.36.0-rc2 with no errors, warnings or sorry. `noOnlineTwoVacancies` proves the strengthened theorem in the capacity-respecting relaxed game `CapEmb`; `noOnline`, `noOnlineFromAny`, `highMany`, and `prefix01` preserve the earlier wide-street game and results. All five named reports use only `propext`, `Classical.choice`, and `Quot.sound`. Reproduce with `lean problems/metered-permutation-invariance/sims/TwoSiteOnline104.lean`. The finite preference-level matching games and the depth contradictions are fully kernel-checked; the projection of physical FIFO queues into these games, and the classical/one-hole classification corollaries, are analytic.

This supersedes the earlier n≥t+s+5 restriction for empty roots. Independent review and external priority are pending; no solved-original count increment. The target n26 all-length cardinality inequality remains unresolved. It is important not to infer a count counterexample from an online obstruction.
