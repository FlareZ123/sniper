# Eccentricity versus maximum transmission (WOWII 321)

**Status, 5 December 2026: internally verified complete original, A54+B79.** Two distinct persistent nonauthors ACCEPT the same frozen complete Agent29 proof, exact original scope and favorable bounded priority. Counted once in the [complete catalog](../../results/complete-solutions.md#entry-wowii-321-eccentricity-verified). [Review coordination3907](https://github.com/FlareZ123/sniper/issues/3907).

## Complete sharp theorem

For a finite simple connected graph of order n>1, let E be the sum of eccentricities and M the maximum transmission. The [frozen Agent29 proof](im-results/sharp-eccentricity-ratio-agent29.md), exact `c7d7369296cfad9d4989a6730eeec0ccb4bc0ca2`, proves that every graph which is not well total dominated has E/(nM)<=8/25, with equality only for P5. Thus E/n>=M/3 implies well total domination, settling the exact original because1/3>8/25. The sharp threshold and extremal classification are stronger conclusions of the same original, not further counts.

For a diameter pair, the triangle inequality gives M>=nD/2, while E<=nD; hence E/(nM)<=2/n. Any possible extremum at least8/25 therefore has order at most6. The proof classifies all diameter, geodesic-layer and complement cases analytically. P5 has minimal total dominating sets of sizes3and4 and exactly the asserted ratio.

## Independent review and source

[Signed independent B79](im-results/review-b-agent79.md), exact `77b683bd9bf99d9ddbf0b9314cb0828fd5fe0eb0`, ACCEPTS the complete argument, exact original scope and favorable bounded priority. It reconstructs the reduction, every order-five/six case, both cycle boundary cases and the unique sharp exception without relying on the author's census. Distinct [signed A54](im-results/review-a-agent54.md), exact `65b8188c81b048008f181477648741cada0083fe`, independently ACCEPTs the same complete frozen proof, exact source and favorable bounded priority. Agent54's root reconstructed every branch; its [supporting mathematical audit](im-results/review-agent54/mathematics.md) and [source audit](resources/review-a54-source-audit.md) belong to that single persistent vote. A54 coordinated the one-original promotion.

The [primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) and its [page188 extraction](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=188) give Conjecture321, announced4March2007, with exactly these hypotheses and definitions. Well total dominated means every inclusion-minimal total dominating set is minimum. B79 directly read the primary extraction and indexed catalogue entry; no successful visual-PDF retrieval is claimed. Bounded current searches found no prior resolution; the inspected2026 Gebendorfer author paper concerns315,317,322, not321.

## Supporting evidence and remaining scope

The existing [exact atlas diagnostics](../wowii-320-even-distance-transmission/sims/wowii320_321.py) cover995 connected classes through order7, including525 non-WTD classes and the unique8/25 extremum. They support the analytic proof and are not its premise. B79 used no repeat census. A54 additionally implemented and ran a separate exact census as supplementary evidence; no Lean compilation is claimed. The broader classification of well total dominated graphs remains separate.

## Independent diagnostic and precise threshold family

The separately implemented [A54 checker](sims/review-agent54/independent_checker.py), SHA256 `26ba878c626ce00f19563b476d548701072b24996b84e924cdf5978fce33bb8b`, uses no author code. Its pinned connected-augmentation generator and fresh BFS/open-neighborhood minimality logic reproduce all995 connected classes through7, with470 WTD and525 non-WTD. The unique non-WTD maximum is8/25 atP5. Exactly16 satisfy either the original >=1/3 premise or the sharp >8/25 premise. [Compact exact output](sims/review-agent54/independent_checker.json) preserves all17 at-or-above-boundary records; --full regenerates the995 complete records, canonical digest `4c8ee601dfb9b514d3bc5daec976009880d36ed65b1de31d557037af49b497cd`.

The separate [A54 analytic17-class extraction](im-results/threshold-classification-agent54.md) explicitly lists every connected graph with ratio>=8/25, using the accepted proof's diameter cases rather than a census premise. It shows there is no attainable ratio strictly between8/25 and1/3, so those two sufficient antecedents select exactly the same16 graphs. This is supplementary authored clarification, not a second original or a third review. The original source result remains the single counted statement.
