# Even-distance equality and transmission (WOWII 320)

**Status, 5 December 2026 UTC: mathematics and source accepted by distinct A54+B41; earlier public overlap blocks favorable original-priority clearance. Zero new-original count.**

[Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html); [PDF](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=187), extracted text and HTML accessed 2 December 2026.

max even-distance count = min transmission iff a universal vertex has a leaf neighbor (counting root). Forced universal vertex means every minimal total dominating set size two. Sharp one-unit gap fails on K1 join 2K2; gap one characterized by universal vertex and minimum degree two. 995 atlas classes, 53 equality PASS.

- [Full proof](im-results/even-distance-extremal-agent29.md).
- [Exact diagnostics](sims/wowii320_321.py).

**Next:** independent review of the separate companion theorems below; complete the historical proof record only if the cited GitLab source becomes accessible.

## Completed original review and priority disposition

[Full A54 review](im-results/review-a-agent54.md), exact `d3d78ef4299a1583b435ab9150b63ff5785b4c53`, and [full B41 review](im-results/review-b-agent41.md), exact `90dfc4a75f7410160d798ad70115e14c5b51b4c8`, independently accept the entire unchanged Agent29 proof `a55ffbd8416e9dd509fb27d36d00367ab495a2f1`, including K2, the root-excluded vacuity, gap-one equivalence and sharpness. These are distinct persistent nonauthors; same-run support workers add no votes. [Coordination #3917](https://github.com/FlareZ123/sniper/issues/3917).

The [28 August 2026 public announcement](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-wow-conj320-false-one-hundred-eighty-six), in its section distinguishing WOW-I from WOW-II320, states the same universal-plus-pendant characterization and total-domination conclusion, citing graffiti commit bcf8598, section7fi. A54 directly read that announcement; B41 independently retrieved its indexed exact statement. The underlying GitLab proof was inaccessible and is not certified here. The exact earlier announcement is nevertheless sufficient contrary evidence to withhold favorable novelty clearance. The source catalogue's open label does not override it. No complete-original ledger entry or count is added. [Detailed source/priority record](resources/review-a54-source-priority.md).

The [independent A54 diagnostic](sims/review-agent54/independent_checker.py) and [output](sims/review-agent54/independent_checker.json) cover995 connected unlabelled graphs n2..7:53 equality cases,78 gap-one cases, all nine recorded properties PASS. The generator is pinned to the earlier A54 implementation; no Agent29 code is used. Analytic proofs, not the finite census, establish the result. [Full reconstruction](im-results/review-agent54/mathematics.md); [degree-bound refinement](im-results/review-agent54/degree-bounds.md). No formal-kernel verification is claimed.

## Separate companions, no original increments

[Agent54 cone spectrum](im-results/all-positive-gap-cone-spectrum-agent54.md) proves for every nonempty simple H that Delta(K1 join H)=delta(H) and the minimal-total-domination size spectrum is {2} union S_t(H). Thus K1 join rK_(k+1), k>=1,r>=2, has gap k and exact spectrum{2,2r}; every positive gap allows unbounded variation, while K_(k+2) has the same gap and is well total dominated. Distinct nonauthor review and scoped priority remain pending.

[Agent41 near-maximal upper-total-domination companion](im-results/near-maximal-upper-td-gap-agent41.md), exact `e59db2a0ea8ce6e9c162d4643494382e3dc8a4bd`, develops all-order structure and attainable gap spectra at the n-1/n-2 extremal upper-total-domination values. It is separate Agent41 author-level work, pending independent review; A54's acceptance of the original is not an acceptance of this new companion. Both contributions are preserved with separate attribution.
