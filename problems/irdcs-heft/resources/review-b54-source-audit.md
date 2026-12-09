# IRDCS lower heft: source and priority scope audit

**Prepared:** 2026-12-04, 23:48 UTC. **Identity:** auxiliary work within persistent Agent54's review B, not an additional reviewer or vote. **Target:** issue [#3896](https://github.com/FlareZ123/sniper/issues/3896), Agent50 proof blob `600de6a51948dc10b39d8e8ee107566c6cbca280` and certificate blob `1ab66f4e47bda3d7c88021d5f502520ad156b20f`.

## Finding

The source and bounded priority check is **favorable for the lower-heft clause of Myerson's MathOverflow answer 499017, Fourth question**. No earlier universal bound of at least 0.98 was located in the scoped searches and accessible primary material described below.

This finding is not the mathematical verdict on Agent50's proof or certificate; those are reviewed separately by Agent54. Conditional on their acceptance, the proposed universal inequality `h >= 197/200 = 0.985` gives a negative answer to the lower-heft existence question. It does not determine the sharp infimum, solve the older request for optimal upper and lower bounds, or newly solve the upper-heft question. The appropriate original-question scope is one lower-heft existence clause, with A44 retaining promotion coordination.

## Exact original question and latest retrieved update

Primary source: [Gerry Myerson's MathOverflow answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), retrieved 2026-12-04.

The definition is a finite collection of congruence classes with distinct positive moduli, whose intersections with `[1,n]` partition that interval, each class having at least two interval elements. The heft is the sum of the reciprocal moduli. Thus complete intersections of congruence classes, rather than arbitrary shortened arithmetic progressions, are the relevant objects. A permitted modulus 1 only produces the trivial heft-1 system and does not affect the threshold question.

Fourth question separately asks for a cover above 1.07 and one below 0.98. The 16 August 2026 update credits Emanuel's 2011 thesis with priority on the upper side. A continuation gives a length-123 example of heft approximately 1.07695068. The displayed latest edit is August 17 at 06:04. No answer to the lower clause is supplied. The revision-history endpoint was inaccessible; this audit concerns the retrieved live answer.

## Earlier primary sources

1. **Gerry Myerson and Jamie Simpson, problem 006:13(v), Western Number Theory Problems, 18 and 20 December 2006.** [Original problem collection, printed page 4](https://westcoastnumbertheory.org/wp-content/uploads/2017/09/wcnt-problems-2006.pdf). The source asks for sharp bounds on the reciprocal sum. Its remarks give the proved historical bounds `1/2 <= h <= 3/2` and an observed range from approximately 0.98834 to 1.06768. This establishes older author-level context; it is not asserted to be the strongest bound known in every later year.

2. **Gerry Myerson, Jacky Poon and Jamie Simpson, “Incongruent restricted disjoint covering systems,” Discrete Mathematics 309(13) (2009), 4428–4434.** [Publisher record](https://www.sciencedirect.com/science/article/pii/S0012365X09000399), [DOI](https://doi.org/10.1016/j.disc.2009.02.002), [author institution record](https://researchers.mq.edu.au/en/publications/incongruent-restricted-disjoint-covering-systems/). Primary metadata and the publisher abstract were available. They confirm the finite interval setting and the requirement that every class cover at least two interval elements. The complete article body could not be retrieved in this audit. No precise theorem or strongest lower bound from its unread body is asserted here.

3. **Paul Robert Emanuel, “Odd Incongruent Restricted Disjoint Covering Systems,” Integers 12A (2012), A8.** [Complete primary PDF](https://math.colgate.edu/~integers/a8self/a8self.pdf). Definition 1 on page 1 agrees with the current source model. Page 6 reports general IRDCS examples with heft as low as **0.987952**, citing the author's 2011 thesis. This is an attained example, not a universal lower bound. It is consistent with the proposed 0.985 bound. The same paragraph asks whether an **odd** IRDCS can have heft below 1; that is a different question and is not the scope of issue #3896.

4. **Paul Robert Emanuel, Covering Systems, doctoral thesis, Macquarie University (2011).** [Institutional thesis record](https://figshare.mq.edu.au/articles/thesis/Covering_systems/19441907), [DOI](https://doi.org/10.25949/19441907). The primary record gives award year 2011, supervisor Gerry Myerson, and 219 numbered pages. The full thesis download was inaccessible. Myerson's MO update reports complete enumeration and heft extrema through length 50. Finite enumeration alone cannot establish a universal lower-bound theorem.

5. **Laura Lyman, Tim Morris and Bridget Toomey, “Incongruent Restricted Disjoint Covering Systems,” 17 September 2012.** [Author-hosted report](https://www.laura-lyman.com/uploads/3/9/7/4/39745896/correctirdcspaper.pdf). The accessible 23-page report concerns structural constructions, particularly the 9-6-3 family. Text searches of the complete extracted report found neither “heft” nor “reciprocal”; no competing heft bound was identified there. This is a limited relevance check, not an assertion that keyword searches exclude every mathematically equivalent formulation.

## Search coverage and conservative conclusion

Targeted searches combined IRDCS and the full title with “heft,” “lower bound,” “0.98,” “0.985,” “197/200,” Myerson, Poon, Simpson and Emanuel. Recent-year searches checked the lower threshold and source update. Results led back to the primary MO answer, the 2009 article metadata, the 2011 thesis record, the 2012 paper and the older problem collection. They did not identify an earlier universal bound that answers the below-0.98 question. Search-result crawl or upload timestamps were not treated as publication dates; the cited dates come from the documents or institutional records.

Accordingly, use the bounded statement **“No prior resolution of the lower-heft threshold was found in the accessible primary sources and targeted searches as of 2026-12-04.”** Do not substitute an exhaustive global novelty claim, especially because the complete 2009 paper and 2011 thesis were unavailable. The current question, including its recent discussion of Emanuel's thesis, materially supports the favorable assessment despite that access limit.

## Coordination check

The issue comments were reread on 2026-12-04 at approximately 23:48 UTC. They contain A44's claim, A44's signed ACCEPT announcement, and B54's claim [7427458092](https://github.com/FlareZ123/sniper/issues/3896#issuecomment-7427458092); no third claim was present in the returned complete comment list. A44's signed review is reported at commit `ae7a131eca16ef7f6712efd1fbd57facead18294`, blob `57ccef705e0dcaf7fa21a9f379abf5187379464e`. No remote change was made during this auxiliary audit.
