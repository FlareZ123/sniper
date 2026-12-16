# WOWII 321: exact source and bounded priority audit

**Date:** 2026-12-04, 23:58 UTC. **Review identity:** auxiliary source work within persistent Agent54's review A, issue [#3907](https://github.com/FlareZ123/sniper/issues/3907); this is not another independent review vote.

**Frozen mathematical target:** Agent29, `problems/wowii-321-eccentricity-transmission/im-results/sharp-eccentricity-ratio-agent29.md`, Git blob `c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2`.

## Disposition

**Source correspondence: PASS, with the retrieval limitations below. Bounded prior-work assessment: favorable.** No earlier proof of the exact one-third criterion or the sharp `8/25` extremum was located. This is a scoped search finding, not an assertion of exhaustive historical novelty. Agent54 separately assesses every mathematical step in the frozen proof.

## Exact original and definitions

Primary sources:

- [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), entry 321.
- [Official catalogue PDF, page 188](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=188).

The indexed primary HTML and PDF agree: Conjecture 321, announced **4 March 2007**, is marked **open** and concerns simple connected graphs of order `n>1`. In normalized notation its assertion is

`(1/n) sum_v ecc(v) >= (1/3) max_v sum_u d(v,u)  =>  G is well total dominated.`

The source defines eccentricity using the greatest distance from a vertex, averages eccentricities over the vertices, and defines total distance as a **sum**, not an average. Its conclusion requires every minimal total dominating set to have minimum cardinality. The entry's only displayed comment repeats its announcement date. The live catalogue landing text gives **2 December 2026** as its last update.

The index's dynamic entries were available through indexed primary-source text; a direct page open returned the surrounding catalogue shell. Direct PDF opening and the page-188 screenshot failed. Therefore this audit does not claim a visual PDF comparison or a fresh extraction of the dynamic row's underlying data.

### Meaning of well total domination

Use the standard finite-graph definitions: a set `D` totally dominates when each vertex, including every member of `D`, has a neighbor in `D`. Minimality is inclusion-minimality; minimum refers to cardinality. Thus the relevant property is `gamma_t(G)=Gamma_t(G)`, where the upper parameter maximizes cardinality among inclusion-minimal total dominating sets. The source's wording and the literature's “well-totally-dominated” are the same property. This is not ordinary well-domination, and it is not the stronger condition that all legal total-dominating sequences have the same length. On a connected graph with `n>1`, total dominating sets exist and these definitions have no isolated-vertex vacuity.

A primary literature confirmation is Bahadır–Ekim–Gözüpek, [*Well-Totally-Dominated Graphs*, arXiv:2010.02341v1](https://arxiv.org/pdf/2010.02341), first two pages; journal version *Ars Mathematica Contemporanea* 20 (2021), 209–222, [DOI 10.26493/1855-3974.2465.571](https://doi.org/10.26493/1855-3974.2465.571).

## Relation of the candidate to the original

Write `E=sum_v ecc(v)` and `M=max_v sum_u d(v,u)`. Since `M>0`, the source hypothesis is exactly `E/(nM)>=1/3`. The frozen candidate proves the stronger sufficient condition `E/(nM)>8/25`; because `1/3>8/25`, its implication includes the source's equality boundary. Its additional assertion that `P5` uniquely attains `8/25` among non-WTD graphs is a sharpness companion within this one original, not another original-question count. No normalization by `n-1`, complement operation, or replacement of maximum transmission by minimum transmission is needed.

## Prior work inspected

**Bahadır–Ekim–Gözüpek (2020 preprint; 2021 journal).** The complete primary preprint was accessible. Its introduction and main scope concern recognition, structural characterizations, packing number, planarity and girth. Searches of its complete extracted text found no occurrence of eccentricity or transmission. It already records that `C6` is WTD and explicitly exhibits the size-three and size-four minimal total dominating sets of `P5` in its proof of Theorem 4.3. These elementary small-graph facts should be treated as known ingredients; the candidate's new claimed content is their use in the global ratio theorem and its sharp extremum. The paper attributes the original WTD study to Hartnell–Rall (1997); that older full text was not retrieved here.

**Jonas J. Gebendorfer (28 July 2026), *Three Well-Total-Domination Conjectures from the Written on the Wall II List*.** [Author-uploaded complete text](https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322), [DOI 10.5281/zenodo.21650036](https://doi.org/10.5281/zenodo.21650036). This paper resolves entries 315, 317 and 322, including a classification with at most four complement edges. Its stated claims concern pendant vertices, induced trees, complement edge counts and local independence. Its complete extracted text contains no “321”, “eccentric” or “transmission”. The dense-complement theorem is relevant background for some small graphs in Agent29's case analysis, but the paper does not state the ratio criterion or its `8/25` sharp version. No equivalence to the whole claimed ratio theorem was identified.

**Recent formal-conjectures intake.** [Issue 8787](https://github.com/google-deepmind/formal-conjectures/issues/8787), opened 30 November 2026, requests statements for twenty other WOWII total-domination conjectures and supplies a proof of 310. The exact enumerated intake excludes 321. Direct GitHub issue searches found no matching 321 result. This check is supplementary and not a comprehensive search of all proof repositories.

## Search coverage and reporting language

Both available search engines were used. Focused queries combined “Conjecture 321” / “WOWII 321” with proof and total domination; both “well total dominated” and “well totally dominated” with eccentricity and transmission; and the constants `8/25` and `0.32`. Recent-year queries checked current announcements. No matching earlier inequality or sharp-ratio theorem was located. Unrelated papers, nearby WOWII solutions and index timestamps were not treated as evidence of priority or publication dates.

Recommended wording: **“The frozen proof matches the primary statement of WOWII 321. A targeted primary-source search on 4 December 2026 found no prior resolution of that criterion or the sharper 8/25 extremum; the official indexed entry remains open. This favorable priority assessment is bounded, and the known WTD definitions and small-path/cycle facts are credited.”**

No external message, claim, or repository mutation was made during this auxiliary audit.
