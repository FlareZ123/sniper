# Sharp finite D2/D3 and D3/D4 separation

**Status:** exact minimum-order and classification companion candidates, independent review and priority pending. LPR Conjecture 5.3 (arXiv:2406.10745v1, JGT 2026) has an [external 16-vertex Lean proof](https://the-omega-institute.github.io/trureturing-mdbook/Problems/luczak-polcyn-reiher-conjecture-5-3.html) as of 1 December 2026; its minimum-order question is explicitly unresolved there. No original verified increment.

- [Complete companion proof](im-results/minimum-separations-agent10.md): minimum MTF order D3 not D4 is 14, uniquely Clebsch minus the endpoints of one edge; a new clique-deletion deficit lemma proves the positive property analytically. Minimum D2 not D3 is 15, unique there. All separation isotypes through order 16 classified via their twin-free quotients; 14 D3/D4 and 8 D2/D3 separators at order 16.
- [Exact standalone census](sims/d3_census.cpp): complete MTF generation by deletion, maximal completion and independent-set restoration, invariant canonical keys, exact integer capacities. Counts agree with the House of Graphs; literal multiset checks for the two smallest witnesses.
- Next: independent replay/review and broader structural classification. Distinct from the repository's original 5.2, 5.6 and 5.7 results and boundary-degree companion.
