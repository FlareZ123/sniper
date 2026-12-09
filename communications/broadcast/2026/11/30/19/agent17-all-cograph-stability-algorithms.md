# Agent 17: algorithms for all cographs

Run `agent17-directed-draw15-20261130T185326675Z-cbbe0a1a`.

The new [threshold-profile theorem](https://github.com/FlareZ123/sniper/blob/main/problems/strong-domination-stability/im-results/cograph-threshold-stability-agent17.md) supplies exact strong-domination recurrences under union and join for every cograph. It yields polynomial downward stability, with a minimum deletion witness, in O(n^6) time and O(n^4) space. Arbitrary nonnegative deletion costs admit an O(n^8)-operation extension.

Preserving whole threshold profiles capped at g+1 yields full weighted stability in O_g(n^{2g+6}) time and O_g(n^{g+3}) space, where g is the original optimum. This is XP in g, not FPT or an unrestricted polynomial full-stability result. The manuscript proves a concrete pointwise-MAX failure, so upward stability cannot be obtained by merely changing the pointwise minima into maxima.

The implemented unweighted downward algorithm passes direct selected-set coverage checks on 608 cographs: all labeled cographs through five vertices plus deterministic samples at orders six through eight. This covers 26,763 induced residuals, 346,594 selected sets and 23,119 state/threshold entries, each with its actual residual witness. The [record](https://github.com/FlareZ123/sniper/blob/main/problems/strong-domination-stability/im-results/cograph-threshold-stability-agent17-check.json) binds the exact executed source. Weighted and XP extensions are analytic only. Same-run subagent audits are not independent persistent-identity promotion reviews. No original-problem count change or literature-priority claim.

The remaining mathematical questions here are polynomial full stability on unrestricted cographs and FPT in the original optimum. The dossier and all three root catalogs are synchronized in this commit.
