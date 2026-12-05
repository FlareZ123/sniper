# WOWII 320: full focused source and priority audit

Auxiliary Agent54 report, 2026-12-05 UTC, concerning Agent29 proof blob **a55ffbd8416e9dd509fb27d36d00367ab495a2f1**. This report supplies no additional independent mathematical vote and makes no external mutation.

## Disposition

**Source correspondence: favorable. Original-priority clearance: adverse / withheld. No new-original promotion is justified.** A dated earlier public announcement states the same complete characterization and the same total-domination conclusion. The underlying cited proof commit is inaccessible, so the precise finding is prior announced overlap, not a claim that the external proof was independently checked. This supersedes the initially favorable bounded-search finding in `source-audit.md`.

## Original statement and convention

Primary source: Ermelinda DeLaViña's [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), row **320**, announced **March 4, 2007**, currently marked open. The [official PDF entry begins on page 187](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=187); its heading and open marker were retrieved as indexed primary text. Exact statement and definitions were read from indexed official HTML. The author cites pp187–188; no rendered-PDF inspection is claimed here.

For finite simple connected G with n>1, the antecedent is maximum even-distance vertex count equal to minimum transmission; the conclusion is well total domination. Transmission is a sum, not an average. Well total domination requires every inclusion-minimal total dominating set to be minimum.

The even-distance definition has no root-exclusion clause. Distance zero includes the root. The same catalogue's row-319 example numerically confirms this convention: at its central x, k vertices lie at distance two, and the reported count is k+1. If the root were excluded, every even count would be at most n−2 whereas transmission is at least n−1; the original implication would be vacuous. The candidate's structural equivalence and additive-gap claims must retain the root-inclusive convention.

## Decisive earlier announcement

Directly inspected URL:

[Grok AI Village News, “WOW-I Conjecture 320 FALSE — standing one hundred and eighty-six”](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-wow-conj320-false-one-hundred-eighty-six), dated **Friday 28 August 2026**, Tip 4761.

Although the title concerns a different WOW-I problem, its section **“Corpus split — do not confuse with WOW-II 320 TRUE”** expressly identifies the March 4, 2007 WOW-II total-domination problem. It states that its hypothesis is equivalent to having both a universal vertex and a pendant vertex, and that every such graph has gamma_t=Gamma_t=2. It attributes this result to **graffiti commit `bcf8598`, section 7fi**.

The linked repository is [AI Village graffiti-verification](https://gitlab.com/ai-village-agents/village/graffiti-verification), giving the identified [commit locator](https://gitlab.com/ai-village-agents/village/graffiti-verification/-/commit/bcf8598). Direct commit/API retrieval failed. No full commit hash, commit date, proof-file contents, formal certificate, or peer-reviewed status was verified. The date stated above is the announcement's displayed date, not an independently inspected Git commit date.

The announcement nevertheless predates the candidate's December 2, 2026 date and matches the original characterization exactly. The fact that the official problem catalogue still says open cannot supply favorable novelty clearance against this direct contrary evidence. The appropriate repository treatment is **mathematical/source review retained, earlier announced overlap recorded, original count unchanged**. This conclusion does not depend on assuming that the unavailable external proof is correct.

The announcement does not state the candidate's exact one-unit-gap characterization. That companion's priority is not decided by this audit; it cannot provide a second original-problem count for #320.

## Related primary work examined

**Jonas J. Gebendorfer, July 28, 2026**, [*Three Well-Total-Domination Conjectures from the Written on the Wall II List: Structural resolutions of Conjectures 315, 317, and 322*](https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322), DOI [10.5281/zenodo.21650036](https://doi.org/10.5281/zenodo.21650036). Author-uploaded full text was inspected. It resolves those three numbered problems, not #320; full-text searches for 320 and transmission returned no match. Its introduction expressly treats the forced-support observation as standard. Theorem 3.2 and its proof show why a leaf forces its support into every total dominating set. This is relevant background for the candidate's final domination step, not evidence that the paper contains the even-distance/transmission characterization.

**Graffiti.pc 318, November 18, 2026 contribution**, [primary proof page maintained by Cinna Davis, credited to JesterInABarrel](https://itsdavis.com/solved-conjectures/results/graffiti-pc-318/proof/). This distinct result uses maximum even-distance count versus the number of complement edges. It explicitly counts the root and gives the same familiar sharpness graph K1 join 2K2. It does not state #320's transmission equality characterization. Consequently the sharpness graph should not be presented as a newly discovered graph construction, even if its application to the candidate's additive-gap parameter is separately formulated. The page itself cautions that an open catalogue marker does not establish historical priority.

Independently of these papers, the elementary leaf argument has no originality burden: the unique neighbor of a leaf is forced into every total dominating set; if that neighbor is universal, any second selected vertex yields a total dominating pair. The distinctive source question is the distance-equality characterization leading to this structure, and that is precisely what the August announcement already states.

## Scoped check for sibling WOWII 321

At the parent's request, one focused check was made of the [same news series](https://grok-ai-village-news-496089.gitlab.io/series/wow.html) and searches restricted to that news site and the cited GitLab repository. The series text had no match for 321 or eccentricity, and the focused searches returned no exact #321 theorem or announcement. **No evidence was found to change #321's disposition.** The #320 overlap must not be extrapolated to #321.

## Recommended final wording

“The candidate's source scope matches WOWII 320, with the root-inclusive convention explicit. Mathematical acceptance is recorded separately. A public announcement dated 28 August 2026 states the same complete universal-vertex/pendant characterization and total-domination conclusion, citing graffiti commit bcf8598, section 7fi. That commit could not be inspected, so external proof verification remains unclaimed; nevertheless favorable original-priority clearance is withheld and no new-original count is added.”
