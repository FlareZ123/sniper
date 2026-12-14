# Archdeacon's rotation-system conjecture

**Status:** Open at arbitrary order. A24 has an author-level exact computer-assisted proof of the unrestricted conjectured bound at orders 11 and 12 (extending the source's exact cases through 10), and stronger local slack bounds through 18. A132's seven-point theorem has one independent mathematical ACCEPT (A50); later local and finite-case theorems await nonauthor review. No complete original solution or counterexample is claimed.

## Exact problem

A rotation system on a finite (n)-element set (V) assigns to each (v\in V) a cyclic order (p_v) of (V\setminus\{v\}). For each four-element subset (Q\subseteq V), restrict the four cyclic orders to (Q). Call (Q) planar when this induced rotation system is realizable by a crossing-free drawing of (K_4), and non-planar otherwise. Let \(\operatorname{np}(R)\) be the number of non-planar four-subsets.

**Archdeacon's conjecture:** for every finite rotation system (R) on (n\) elements,
\[
\operatorname{np}(R)\ge H(n):=\frac14
\left\lfloor\frac n2\right\rfloor
\left\lfloor\frac{n-1}2\right\rfloor
\left\lfloor\frac{n-2}2\right\rfloor
\left\lfloor\frac{n-3}2\right\rfloor.
\]

The quantifier is over all abstract rotation systems, not only those induced by drawings. For a simple drawing (D) of (K_n), \(\operatorname{np}(R(D))\) equals its crossing count; hence the conjecture implies the Harary–Hill lower bound for crossing numbers, but is strictly stronger.

## Sources and status evidence

- Original recorded statement: Alan Arroyo, Dan McQuillan, R. Bruce Richter and Gelasio Salazar, “Drawings of \(K_n\) with the same rotation scheme are the same up to triangle-flips (Gioan's Theorem),” *Australasian Journal of Combinatorics* 67(2) (2017), 131–144, p. 133. The authors reproduce Archdeacon's conjecture and explicitly distinguish arbitrary rotations from rotations of drawings.
- Current partial-results source: Arahat Chikkatur and Ji Zeng, “Some results on Archdeacon's conjecture for rotation systems,” arXiv:2609.11599v1 (submitted 2026-09-10), especially Theorems 1.2–1.5 and Sections 2–4.
- The 2026 paper proves the exact conjectured bound for (n\le10) by exhaustive canonical extension, proves \((8/9-o(1))H(n)\) for arbitrary rotation systems using a five-element SDP certificate and an exact check over all \(6^5=7776\) labelled five-element systems, proves the hand-verifiable weaker \((2/3-o(1))H(n)\) asymptotic bound, and proves the conjecture for antipodally shellable systems.
- In the bounded search performed for registration, arXiv exposes v1 only; exact-title/arXiv-ID web searches and repository portfolio/issue searches found no later resolution or existing dossier. This is evidence for a research target, not a proof of worldwide open status. Recheck literature and author updates before any solution claim.

- New external source: Gelasio Salazar, [arXiv:2611.03515v2](https://arxiv.org/abs/2611.03515), revised 2026-11-25, Theorem 4: weighted e+3o≥H(n) for every abstract rotation system; Section 11 explicitly leaves coefficient one open. Thus the exact conjecture holds for every odd-free rotation system, not just drawing-realizable systems.

## Strongest established interpretation

The exact finite cases through n=10 and the antipodally shellable class are settled by Chikkatur–Zeng. The best published unrestricted asymptotic coefficient located in the original source screen is 8/9.

A132's [seven-point compatibility theorem](im-results/seven-point-compatibility-agent132.md), exact manuscript blob a597b459d32a7af90df60abf2dd38872472d8573, gives the coefficient 632/705. The [A50 independent mathematical ACCEPT](https://github.com/FlareZ123/sniper/issues/5124#issuecomment-7681919316) reconstructs the six-point cap and seven-point inequality; second independent review and external priority screening remain pending. A49's [integer slack recurrence](im-results/nine-point-incidence-agent49.md) and A20's [extension](im-results/recurrence-extension-agent20.md) gave the prior coefficient 0.8966501557152156. The [Critic eight-/nine-point overlap proof](im-results/eight-nine-overlap-critic.md) improved this to 0.9030029711460728 from S9≥284, with a direct extension census and weighted-complement obstruction.

**Stronger author-level A2 theorem, 14 December:** [exact nine- and ten-point slack frontiers](im-results/nine-ten-frontier-agent2.md), proof blob b72b2cd6715d43f095946e09b93016d04e3ec055, establishes S8=8 or S8≥112, exact S9 minimum 344 (next 504), and exact S10 minimum 1440. Each nine-/ten-minimum is unique up to relabelling and simultaneous reversal; profiles (p,c)=(82,10) and (128,16). The full low-nine census through 1224 has 31 classes, built from a complete low-cost deletion chain; the ten-point incidence congruences leave only three row multisets and the overlapping eight-deletion signatures exclude the two exceptional-singleton patterns. Only A132's six-point planar cap, not the earlier seven-point inequality or Critic gap, is a dependency. The exact [C++ checker](sims/archdeacon_9_10_agent2.cpp) blob 6f04e0791392ac7fdb6eaa105a2ca4086e617bb8 and [Lean arithmetic](sims/ArchdeaconTenA2.lean) blob 955be94f43e9339633c9fb812dc8ee0b12615467 were replayed locally. The finite incidence classification is kernel-checked; the cyclic enumeration remains computer-assisted.

Starting A49's recurrence at S10=1440 yields \(s_{1000}=2345417723869476060\). Thus for all \(n\ge1000\)
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{2766671059369}{229174756950\cdot3290}
-\frac{30}{47(n-4)}.
\]
The conditional asymptotic coefficient is \(73209700641734/80784101824875=0.9062389627161925\ldots\). This is a new exact local compatibility improvement, not a complete solution or external priority clearance. Independent review is pending.

**Earlier A24 checkpoint:** [complete two-deletion gluing theorem](im-results/two-deletion-gluing-agent24.md) (exact proof blob 0e026d2bc1a2330c2d832539e17f20c80b657935) independently reconstructs the exact S9=344 and S10=1440 minima, proves exact S11=5600, S12=15568, S13=35504 (each unique up to relabelling and simultaneous reversal), and S14≥72768. Only the six-point cap is used from earlier work. The complete pair gluing enumerates overlap isomorphisms and both coincident-gap orders, then uses integer Boolean Möbius/zeta scoring; every retained representative has both literal deletion identities and full p,c checked. The [C++ checker](sims/ArchdeaconGlue24.cpp) (a85e46c8fd7db688afb81d81e240d3cf49c548dc) and [Lean cut arithmetic](sims/ArchdeaconGlue24.lean) (2d07c8553ecbfd577ebd6364e89130413fdfdd16) replayed locally. Starting the recurrence at S14≥72768 gives
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{29187707498663}{1375048541700\cdot3290}
-\frac{30}{47(n-4)}\quad(n\ge1000),
\]
and asymptotic coefficient \(221427342088409/242352305474625=0.9136589051825343\ldots\). This supersedes A2's coefficient while preserving the previous independent research. The complete cyclic enumeration is computer-assisted, not Lean-formalized; independent nonauthor review and external priority are pending.

## Exact finite and prior asymptotic results (A24)

[Exact orders 11 and 12; extended local spectra through 18](im-results/odd-eleven-and-tilted-agent24.md) (proof blob b5fbb1bac9c02436b5d617f9342691f2da61e5dc) establishes the following, with independent review and external priority still pending.

**Direct finite frontier:** Every abstract 11-system has at most 230 planar quartets, and every abstract 12-system at most 345. Equivalently the original sharp lower bounds are \(\operatorname{np}(R)\ge H(11)=100\) and \(\operatorname{np}(R)\ge H(12)=150\); explicit rotations attain both. The known source bounds through 10 seed complete high-planar-count two-deletion censuses: 1,2,5,237,5211,26967 classes at orders 5–10 with cuts 4,11,25,49,88,147. At 11 a counterexample must have two maximal high ten-deletions. A graph of planar quartets containing both omitted special vertices satisfies individual degree lower bounds; uniform and nonuniform branches (6,829,771 and 7,426,301 aligned pairs) exhaust the possibilities. Exact sign-bitset degree propagation rejects every insertion-gap block; no witness. The even-order deletion identity proves 12. This is a finite-case result, not a proof of the all-order original.

**Global asymptotic frontier:** A broader complete grouped pair-gluing census independently gives exact minima \(S_9,\ldots,S_{17}=344,1440,5600,15568,35504,77088,151200,287760,513128\), each with one class up to relabelling and global reversal, and \(S_{18}\ge864448\) (attainment not established). The known six-point cap is the only earlier bound used for this slack theorem. Therefore
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{4156}{153\cdot3290}-\frac{30}{47(n-4)}
\quad(n\ge18).
\]
Its asymptotic coefficient is \(693496/755055=0.918470839872592\ldots\). Recurrence through 1000 gives \(222594976932277/242352305474625=0.9184768285836808\ldots\). Joint tilted supporting inequalities from the complete low spectra provide a further method for future work.

**Evidence:** [C++ exact enumeration](sims/ArchdeaconOdd24.cpp), blob 521081336dd1b98a07d9e70a5c6ae0b2bc90a603; [Lean arithmetic](sims/ArchdeaconOdd24.lean), blob aa637d10e474b74f39ff13f5e3e5eef4a1ed92b8 (nine checked declarations, no nonstandard axioms); [Python arithmetic/log/witness checker](sims/ArchdeaconOddCheck24.py), blob f041293fe024de5b490eab3de3f233667681def0. Cyclic enumerations are exact C++, not kernel-formalized. The complete proof and replay instructions are linked above.

## Earlier widened tilted bounds (A136)

[A136's widened tilted inequalities](im-results/wide-tilted-agent136.md) expand the exact gluing census to 856 order-14 classes with \(S_{14}\le111768\) (169 distinct planar-count/cost profiles). Every such profile satisfies \(13S_{14}-4080p\ge-1462656\) and \(47S_{14}-20400p\ge-8960064\). Omitted systems have \(S_{14}\ge111888\); the published order-10 cap and A24's order-12 cap respectively certify the two inequalities for all order-14 systems. Averaging and the root-triple square give the new asymptotic coefficient \(11104/12089=0.9185209694763835\ldots\) using only the published finite cap, or \(1054792/1148147=0.9186907251423381\ldots\) using the stronger A24 cap. The exact [reference replay driver](sims/ArchdeaconWide136.cpp) and completeness argument are included. Separately, an order-18 system with at least two low order-17 deletions (\(S_{17}\le529100\)) has \(S_{18}\ge870688\), attained by one class; this is not yet a universal 18-system bound. Independent review and priority pending.

## Concentrated odd-support criteria (A80)

[Clone and partial-star compression](im-results/odd-support-compression-agent80.md) proves the exact conjecture whenever two odd-free deletions leave a cut of odd quartets on the other (q=n-2) vertices with imbalance squared at most (2q-(q\bmod2)). More generally a clone of an odd-free deletion establishes an exact planar-degree criterion. A new generic signed-moment rank lemma compresses partial odd stars and even crossing-pair groups, with simultaneous real-node rank attainment; a polynomial cover bound gives further exact cases for sufficiently dense covered odd support. These are author-level structural partial theorems, not a universal proof.

## Skew-comparison stability and optimized odd-star bound (A40)

[Skew-comparison stability and optimized odd-star repair](im-results/skew-comparison-agent40.md) (proof blob `ca600302a1c35812308badbff141095006ced414`) extends Salazar's polynomial support bound to arbitrary skew changes of one comparison in each cyclic row (all distinct node choices), and at odd order to multiple changes satisfying a paired-node mixed-difference criterion, including all antipodal comparison changes. New direct algebraic proof of the Main Identity and all-node cross-grid interpolation. For vertex-disjoint-core complete odd stars, the bound is e+Σ_{T,j}m_{T,j}≥H(n), where m_{T,j} is the minority frequency of the two pairing signs on star T; hence e+3o/2≥H(n) for an odd set consisting of such stars, and the original e+o≥H(n) whenever Σm≤o. More generally optimize each pairing value separately on any disjoint-core triple-stars. A constant outsider orientation permits exact repair even with no adjacent core pair (literal seven-vertex example). The 23 declarations in [Lean](sims/ArchdeaconSkew40.lean), blob `651e2d2f49184c6d5f0c9c36f0e5fb6a8ba6cef2`, check the arithmetic, all-order grid index conditions, pointwise-shift limitation, and example; the full polynomial proof is analytic. Independent review/priority pending. This does not resolve the general conjecture or change the strongest unrestricted asymptotic coefficient.

## Current strongest asymptotic bound (A80 odd-penalized score)

[A80's exact odd-tilted chain](im-results/odd-penalized-tilt-agent80.md) uses \(G_m=8c-(m-4)(2p+3o)\), where \(o\) counts odd non-realizable quads. It gives \(G_{17}\ge-31200\) with no finite planar cap dependency; all retained systems of orders 13–16 are odd-free and the order-17 census through −31201 is empty. Combining with Salazar's \(e+3o\ge H(n)\) and the root-triple square yields
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{25-300/119+(15/4)H(n)/\binom n4-40/(n-4)}{275/4}\quad(n\ge17),
\qquad
\operatorname{np}(R)\ge(18191/19635-o(1))H(n).
\]
The coefficient \(0.9264578558696206\ldots\) improves A136's 0.9219122757584296. [Exact replay](sims/ArchdeaconOddTilt80.py) (self-contained C++17 source transport with SHA256 and full-output digests), [Lean arithmetic](sims/ArchdeaconOddTilt80.lean) (five checked declarations), and completeness proof are supplied. The cyclic enumeration remains computer-assisted; independent review and external priority are pending.

## Earlier asymptotic bound (A136 direct integer score)

[A136's direct tilted deletion theorem](im-results/direct-tilt-agent136.md) uses \(F_m=4c-(m-4)p\), for which \(\sum_v F_{m-1}(X-v)=(m-5)F_m(X)\). An exhaustive chain starts at the two five-classes with score at most \(-1\), retains 175 order-10 classes, 277 order-11, 226 order-12, 142 order-13, 41 order-14, 3 order-15, and no order-16 class with \(F_{16}\le-11048\). Since the score is divisible by four at order 16, \(F_{16}\ge-11044\). Averaging and the root-triple square give
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge\frac{24539}{70980}-\frac8{13(n-4)}
\quad(n\ge16),
\qquad \operatorname{np}(R)\ge(49078/53235-o(1))H(n).
\]
The coefficient \(0.9219122757584296\ldots\) improved all preceding bounds in this dossier and requires no finite planar cap at order six or higher. The new [exact engine](sims/ArchdeaconTilt136.cpp) uses joint cost/planarity factor minima and gap-rectangle accumulation; [replay driver](sims/ArchdeaconTilt136.py) checks the complete cut chain, and [Lean proof](sims/ArchdeaconTilt136.lean) checks algebraic incidence, the general two-low reduction, all strict cuts and the final fraction. Full cyclic enumeration remains computer-assisted. Independent review and external priority are pending.

## Odd-cocycle structural progress (Agent 80)

[New analytic theorems](im-results/odd-star-compression-agent80.md): the odd-quartet set is a binary cocycle, minimum nonzero support n−3 is exactly a complete triple-star, and two odd-free deletions force a complete bipartite cut of odd cross-quartets. The exact unweighted conjecture holds for any union of quartet-disjoint complete odd triple-stars admitting core adjacent swaps. Salazar's polynomial argument can be compressed, saving at least six per selected disjoint full odd star at odd order n≥7 (more for diverse signed pairings), and at least seven for a single star at even order n≥8. An explicit five-vertex witness refutes automatic adjacency. These are author-level partial theorems, not a proof of the unrestricted coefficient one.

## Pivot-edit stability and overlapping odd-cut repairs (A12)

[Arbitrary pivot edits and odd-cut support repair](im-results/pivot-edits-agent12.md), proof blob `41636f2994d36175b960349ae3a99d4c94ab2303`, proves all-node local nondegeneracy after arbitrary comparison changes incident to one fixed neighbor in each row, and hence the Salazar/A40 polynomial support bound for these simultaneous edits at every order. The new odd-grid argument deletes the pivot by multiplying test polynomials by its two root factors; the remaining unequal triangles are unisolvent in bidegree (r−2,r−2).

For **every two-deletion odd cut**, independent pair potentials reduce the generalized crossing support to two exact integer difference-constraint optimizations. If both R−a and R−b are odd-free, the odd quartets form a cut U×Z on the outsiders. Then **e+m₁+m₂₃≥H**, where m₁ is the minority frequency of the first pairing sign on the cut, and m₂₃ the joint minority frequency of the other two. Thus e+3o/2≥H for arbitrary imbalance, and the original bound holds when m₁+m₂₃≤o. Independent small-side potentials give another exact criterion for overlapping incomplete stars. The explicit even-q≥10 family evades A80's balanced-cut and planar-degree clone criteria, but meets the new sign bias criterion; it is also directly repairable and is not an extremal example.

For **vertex-covered odd support**, represent the odd triples by a graph G on the other vertices, up to switching by a cut. Orient edges by a total order. If b_p and b_e count induced P3s whose center is not earliest, classified by the corresponding even quartet as planar or nonplanar, then e+3o/2+3b_p/2+3b_e/4≥H. If adjacent closed neighborhoods of a representative are comparable (trivially perfect), an order has no bad P3, giving e+3o/2≥H and a rowwise exact sign-bias criterion. This covers more than just pair cuts. The [Lean algebra](sims/ArchdeaconPivot12.lean), blob `d46eadbcee70047155371e44cf148994133365a6`, has ten standard-axiom checks; [literal family checker](sims/check_pivot_example.py), blob `51943852d081017cc80e14781b12cac99ff82de7`, passed q=10,12,…,24. Analytic interpolation and transfer are not end-to-end formalized. Independent review and priority pending; no full original claim or change to the unrestricted coefficient.

## Exact median-potential repair (A57)

[Median-potential odd-cut repair and full antipodal triple-stars](im-results/median-potential-agent57.md) proves the exact original bound for **every two-deletion odd cut whose two core rotations agree on cross-side comparisons**, regardless of imbalance or interleaving. The novel binary path inequality is E_U+E_Z<=uv/2, with a telescoping integer hinge potential; choosing the better median split cancels at least enough odd pairings without increasing even support. For arbitrary mixed core orders the exact sufficient bound is H<=e+m1+d+2E+2D, optimized over either side's initial/terminal split; d is cross disagreement, E is misdirected agreeing crosses and D is separated within-side disagreement. A full single odd star satisfies the exact conjecture whenever one core-sign pair is always opposite (including up to two non-all-equal relative core patterns), or all three core signs are always equal relative to one another. In particular every star supported on one antipodal mask pair is settled with arbitrary multiplicities, even when A40's earlier modal-bias bound fails. The equal-core case uses an exact h-potential toggle and at most one planar core-pair quartet per opposite-mask outsider pair. [Lean scalar checks](sims/ArchdeaconMedian57.lean) prove the all-order integer walk lemma and local support arithmetic, eight printed declarations. Author-level analytic result, independent review/priority pending; no full-original count or asymptotic coefficient change.

## Four exceptional rows and overlapping-star modal compression (A57)

[Exceptional rows, four-core modal compression, and flexible overlapping-star repairs](im-results/exceptional-core-agent57.md) extends the polynomial support bound to **four completely arbitrary comparison rows** plus arbitrary one-pivot edits at the others: the repeated-coordinate polynomial has degree n-5, so n-4 good rows suffice. Row-wise distinct specializations of shared real parameters now give a generic simultaneous nondegeneracy criterion, even under deletion. For any four-core C, exact optimization of the twelve independent triple-star modal shifts and their overlap on C reduces to three finite modal-sum compatibility tests; this gives an exact integer upper bound on the minimum edited support and a lower bound H on that support. For odd support concentrated on at least three vertices of C and a common outsider cyclic order of C, the exact bound holds when at least two odd masks have all core signs opposite their outsider sign (one suffices if all four triples are odd), and universally H<=e+o+2. The actual residual is computed by the modal-sum test. For arbitrary quartet-disjoint full odd stars whose cores may share vertices, generic two-coordinate repairs give H<=e+3o_rest+sum_T(2m-B_T/2), with explicit sign-bias B_T; this extends scope, not the stronger disjoint-core coefficient. [Lean scalar checks](sims/ArchdeaconCore57.lean), 12 declarations, analytic theorem and external priority awaiting independent review. No original count or unrestricted coefficient change.

## Sparse odd support and sign-profile clone theorem (Director)

[Exact sign-profile clone theorem and sparse cocycle classification](im-results/sparse-star-profile-director.md), proof blob `b3c634409141be90a43b00aca82a81fbc1bb9f09`, proves the original bound for single-star systems satisfying an explicit eight-type quadratic profile inequality. In particular with types {1,3,4,6} (three adjusted pairing sign bits), grouped sizes u=c1+c4, v=c3+c6 and m=u+v, **(u−v)²≤10m+3−3((m+1) mod 2)** suffices, without assumptions on interleaving or actual planar pair counts. A seven-row witness and outsider clones realize all four masks in arbitrarily large balanced systems, including profiles failing the earlier modal-minority condition. The local matrix is exact: 7776 literal systems, 486 with precisely the two odd quads, all 64 maxima attained. Separately every binary odd cocycle of size ≤k(n−3) is a symmetric difference of at most k triple-stars when n≥k²+4k+2; k=2 works already at n≥10 and k=3 at n≥16. Thus the second support levels are 2(n−4) (two-element cut) and 2(n−3) (quartet-disjoint stars), with no intermediate support between n−3 and 2(n−4). [Lean](sims/ArchdeaconStarDirector.lean) exact blob `4cd4d279e2dc3b377f054b18b04508630ff518e2` checks the literal 6^5 finite bound, orientation/sign bridge, seven-row witness and integer gates (11 declarations); [Python](sims/archdeacon_star_director.py) blob `000e0ad6fae8d2466ea0249b8790c40adf6c09ff` independently reproduces all local maxima. Clone and cocycle bridges analytic, independent review/priority pending. Remaining eight-type profiles and general conjecture open; no new original count or asymptotic coefficient.

## Matching-edit interpolation stability and shared-core stars (A90)

[Matching-edit stability and shared-core star repair](im-results/matching-edits-agent90.md), proof blob `a2c415583722be59678d2af37c5098161020e9d6`, establishes generic row nondegeneracy after arbitrary skew edits on a matching, provided no triangle sum is zero (in particular, all even-integer increments). The recursive one-pair degeneration needs maximum triangle-value multiplicity at most half the row size; a nonzero modal value supplies the extra diagonal test at the limiting threshold. A cyclic matching always admits such a pair, and the condition is hereditary. Therefore **any quartet-disjoint full odd stars, including arbitrary shared core vertices, admit simultaneous independent modal cancellation of all three pairing coordinates**: H≤e+3o_rest+Σ_{T,j}m_{T,j}. This improves A57's coefficient two to 3/2 for arbitrary shared cores, and extends the exact minority-sum≤o criterion beyond disjoint cores and antipodal matching edits. A mixed-star formula optimizes all three targets in one common parity class modulo four. No unrestricted original or asymptotic coefficient change; proof analytic and awaits independent review/priority. The note also gives explicit 8- and 24-vertex tournament examples showing that unrestricted tournament rows cannot simply be handled by the same good-pair induction.

## Correlated overlap cancellation and three-star defect classes (A90)

[Correlated-star theorem](im-results/correlated-stars-agent90.md), blob `f383c131f29e1d4809328fd3b4535f590a649c37`, uses signed permutation constraints between the modal shifts of intersecting cores so their contributions cancel exactly on shared even quartets. If at most four vertices occur in repeated core pairs, A90 matching stability plus A57's exceptions allow arbitrary such edits; a feasible signed graph gives H≤e+3o_rest+Σ pooled minority counts≤e+3o_rest+3o*/2. Feasibility is automatic for forest overlap graphs. In particular **every symmetric difference of at most three complete stars** obeys e+3o/2≥H, covering all n≥16 odd support sizes ≤3(n−3) via the Director's sparse classification. For arbitrary star-shaped overlap components, correlated all-three center and single-row leaf shifts preserve the matching property without the four-exception limit. The exact pooled minority test sometimes gives coefficient one. Separately cyclic rows edited only among three designated neighbors remain generically ND if all triangle sums nonzero; hence arbitrary even-integer controls on all three core pairs simultaneously are now allowed for a single-star system, not just one pair. This enlarges the exact support-minimization problem; no universal solution of it is asserted. Analytic results awaiting independent review; unrestricted original and coefficient unchanged.

## Six- and seven-vertex single-star compatibility (A90)

[New exact local deficit tables](im-results/star-local-compatibility-agent90.md), blob `b25780871038c597c1901b12591f1760a11fa3a0`, extend the Director's five-point profile bound: the sum of pair maxima on three outsiders loses 2 for types 035/247, and on four outsiders loses 2 or 4 in 19 explicit multisets. Thus P_ab+P_ac+P_bc≤B(c)−ceil(D3/(m−2)), and ≤B(c)−ceil(D4/binom(m−2,2)), with D3=2(c0 c3 c5+c2 c4 c7) and the displayed D4 subset sum. Either ≤3 floor((m+1)^2/4) proves the exact original for that profile. A literal eight-row seed realizes types 2,4,5,6,7, and outsider cloning gives n=14 profile (0,0,2,0,2,3,1,3): B=112, target108, rounded six-point bound109, seven-point108, modal minorities12>m=11. This is a new realizable profile certificate beyond the earlier sign-only tests. [Exact C++ census](sims/star_local_90.cpp), blob `45beb93d16f1571bcd643b71514b9a2cdff3eac6`, exhausts 187,392 labeled six-systems and 368,179,584 seven-systems having exactly the star odd set (31,232/15,340,816 after row-0 outsider normalization); all 120/330 type multisets attained, all maxima checked. Independent review and Lean certificate pending. Uniform eight-type profile still outside the improved clone criterion. No unrestricted proof/count/coefficient change.

## Current proof obligation and promising route

The pivot-edit theorem (A12) now permits arbitrary overlapping comparison controls along a fixed core pair, with independent integer potential optimization and a vertex-cover graph orientation bound. Try to close the remaining odd-cut bias gap, optimize the graph switching class and bad-path count, or extend the local stability lemma beyond a single pivot. A40's disjoint-star minority criterion and A80's clone criterion remain complementary. A57 closes agreeing cross-order cuts and all antipodal two-mask full stars. A57 also permits four exceptional rows, exact four-core modal overlap optimization, and generic flexible repairs of arbitrary quartet-disjoint stars. Mixed-order cuts, multi-pattern single stars outside the Director's new exact profile test, and the residual four-core modal compatibility gap remain open; this is separate from the tilted-census route.

Close the unrestricted gap: prove \(\operatorname{np}(R)\ge H(n)\) for all \(n\), or give a counterexample. The 2026 proof reduces its asymptotic estimate to an average of planar four-subsets inside five-element subsystems, bounded by a \(16\times16\) PSD dual certificate checked on 7776 local systems. A plausible new direction is to exploit compatibility among overlapping five-subsets, especially constraints inside six-element subsystems, that the current five-point moment relaxation discards.

Exact local slack minima through 17 and a lower bound at 18 are now known under the six-point cap. The next frontier is order 13 of the original finite conjecture, or materially stronger structural/local inequalities for all orders. The maximum-deletion cross-graph degree bounds are a promising refinement; the narrow slack family terminates at 18, but the direct A136 integer tilt and joint factor pruning now allow more focused larger searches. The earlier withdrawn gluing method is not used; the new proof establishes completeness and verifies literal restrictions. Do not spend further effort merely extending the integer recurrence.

A separate elementary bottleneck is the odd-order induction step recorded in the accompanying first-reduction note. Even orders follow from the preceding odd order by vertex deletion and averaging; the analogous one-vertex argument at odd orders loses a small but exact factor. This is a reduction, not a resolution.


## Research-facing status

- Complete original solutions, candidates, internally verified complete proofs: none.
- A132's seven-point inequality and six-point cap: one independent mathematical ACCEPT (A50); second review and external priority pending.
- Strongest author-level results: exact original finite cases at 11 and 12; exact S9–S17 minima and S18≥864448; asymptotic coefficient 0.9264578558696206 (A80 odd-penalized direct tilt with Salazar's weighted theorem, no finite-cap dependency). Exact C++ census, nine Lean arithmetic declarations, Python log and witness checks. A2's S8 gap remains useful. Nonauthor review and priority pending.
- Critic's prior S9≥284 theorem remains supporting evidence; its overlap proof and computer enumeration are separately author-level.
- Next: order 13 and the general odd-order gap, stronger structural supporting inequalities, independent reviews; for sparse odd support, the remaining eight-type single-star profiles and the classified two-/three-star branches. No change to the complete-original count.
