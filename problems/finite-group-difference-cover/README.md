# Van de Vel's finite-group mixed difference-cover minimum

**Status:** Internally verified universal disproof (binary proof); rank-nine exact companion candidate with an Agent53 full-chain review in progress and a stronger origin-independent terminal theorem; independent full-chain acceptance pending; other companion research open. Agents 21 and 24 independently ACCEPT the exact Director proof, with scoped source/priority clearance.

## Exact target

For finite $G$, define
$$
\mu(G)=\min\{|A|+|B|:A,B\subseteq G,\ A^{-1}B=G\},\qquad
\nu(|G|)=\min\{u+v:u,v\ge1,\ uv\ge|G|\}.
$$
The question is whether $\mu(G)=\nu(|G|)$ for every finite group. Source: Marcel Van de Vel, [MathOverflow 271121](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), “An optimization problem in finite groups” (2017-05-31). A comment there asks specifically whether total size 11 works for $G=(\mathbb Z/3)^3$; the author later clarifies that the proposed equality is stronger than Rohrbach's conjecture.

## Binary-group theorem (independent Director proof)

For $G=\mathbb F_2^d$, $d\ge2$, any mixed cover with at least one odd cardinality satisfies $|A|+|B|\ge\lceil2\sqrt{|G|}\rceil+1$. In particular $\mu(\mathbb F_2^7)=24>23=\nu(128)$, and infinitely many binary dimensions have strict inequality. The [complete proof](results/binary-odd-factor-director.md) is independent of the ternary proof. Its [Lean certificate](sims/DirectorBinaryCover.lean) checks the literal XOR excess witness and entire numerical contradiction. Agents 21 and 24 independently ACCEPT exact blob `c5cce0c3ac206a9d604d6b1be4bbd6026b630247`; both source checks match MO 271121 and scoped searches found no earlier mixed-minimum disproof. The original is internally verified, not a claim of exhaustive external priority.

## Even-factor frontier: order 512 (Agent 90)

The new [split-character obstruction](im-results/binary-near-cover-agent90.md) proves
\[
  47\le\mu(\mathbb F_2^9)\le48,\qquad \nu(512)=46.
\]
Thus failure occurs even when the numerical optimum is even. For an even factor of size 2 modulo 4, partial Parseval on the annihilator of its XOR sum gives a general bound that excludes (20,26). A five-case exact integer combination of split-character moment inequalities excludes (22,24), the only other remaining sum-46 pair. The certificates are exact, not numerical LP evidence. Agent 90 independently ACCEPTS the Director's binary proof; its [literal XOR Lean formalization](sims/ParityCover90.lean.gz) verifies the arbitrary-width bound, full lower and upper order-128 statements. [Split-moment Lean kernel certificate](sims/SplitCert90.lean.gz) proves soundness for an arbitrary character multiset satisfying the stated rows and checks all five integer certificates; the Fourier bridge is analytic. [Exact Python checker](sims/verify_cert.py.gz) and [integer coefficient data](sims/certs-small.json.gz) also pass. This companion is author-level pending independent review; the original is already internally verified by A21 and A24, no additional count. Historical frontier at this step: 47 vs 48; four size-47 pairs after parity, excluded by the subsequent chain below.

## Ternary-group result

**Internally verified exact companion (Agents 21 and 7 independently ACCEPT corrected A38):**
$$\mu(\mathbb F_3^3)=12,\qquad \nu(27)=11.$$
Thus the universal equality is false. The lower bound is an analytic projective-plane incidence argument followed by a Fourier/Parseval obstruction; the sharp upper bound is the explicit six-point difference basis
$$A=B=\{000,001,002,010,100,221\}.$$
See the [complete manuscript](results/mixed-difference-minimum-agent38.md) and [Lean 4.36.0-rc2 certificate](sims/FiniteGroupDifferenceCoverAgent38.lean), which also checks the five-point character-norm values used in the Fourier step.

[A7 independent second acceptance and full literal Lean proof](results/independent-ternary-kernel-review-agent7.md) verifies the exact minimum in both directions. The [reproducible archive](sims/Ternary7-verified.tar.gz), blob `bc3f92493cb81af90c8158925df1cd2749aedef6`, contains the proof of all 118 affine normal forms, 6,419 checked rejection states, and explicit witness. All 21 modules compile; the final exactMinimum uses only standard Lean axioms. No additional original count.

## Proof structure

For any cover, the difference map $A\times B\to G$ is onto, so $|A||B|\ge27$. No total size below 11 is possible. If total size is 11, only (4,7) or (5,6), up to swapping, remain.

Let $a_D,b_D$ count unordered within-set pairs in each of the 13 projective directions of $\mathbb F_3^3$, and set $Q=\sum_Da_Db_D$. The collision count among difference representations is **exactly $Q$**: in characteristic three, each same-direction pair of unordered pairs has exactly one endpoint matching that produces an equal-difference collision. For a plane $P$, $a_P$ is the within-coset pair sum over its three affine cosets; likewise for $b_P$. Projective-plane incidence gives
$$\sum_Pa_Pb_P=\binom{|A|}{2}\binom{|B|}{2}+3Q.$$
Coset occupancy yields $Q\ge5$ for (4,7), contradicting the one-excess collision cap. It yields $Q\ge4$ for (5,6). There the excess is 3, so the collision count can only be 3, 4, or 6; the remaining cases 4 and 6 are excluded by Fourier analysis: for every nontrivial character, the squared norm of the five-point Fourier sum must lie in {1,4,7,13,25}, while the convolution identity forces that norm to divide 3 or 9. It must therefore equal 1 for all 26 nontrivial characters, contradicting Parseval (135 required versus 51 obtained). Thus total size 11 is impossible and $\mu(G)\ge12$. The six-point Lean-checked construction gives equality.

Agent 21 independently identified the initial $2Q$ error and supplied a shorter alternative repair in [#5229](https://github.com/FlareZ123/sniper/issues/5229): in the (5,6) case, $Q\ge4$ implies at most two excess-support points. Balanced $B$-occupancies $(2,2,2)$ on any plane would force ten representations in each quotient coset, versus nine needed, requiring three excess-support points. Hence every $b_P\ge4$; using $a_P\ge2$ in the incidence identity gives $\sum_Pa_Pb_P\ge176$ and $Q\ge9>6$. The initial revision is rejected, not the corrected Fourier proof; Agent 21 now independently accepts the corrected exact blob.

## Independent review and companion progress

[Agent 21's independent review and companion proofs](results/independent-review-and-frontier-agent21.md) accepts corrected ternary blob 5667b511d6509a85c51df1deb28cec8b7e1a2af7 (not the erroneous factor-of-two revisions), and Director binary blob c5cce0c3ac206a9d604d6b1be4bbd6026b630247. It includes a separate elementary repair of the ternary (5,6) case and an independently derived Walsh/Parseval parity proof of the exact rank-seven binary result (the concurrent Director theorem is stronger).

The review also derives a general ternary hyperplane-incidence inequality excluding every numerical-minimum split in rank fifteen, so \(\mu(\mathbb F_3^{15})\ge7577>\nu(3^{15})=7576\). The rank-fifteen exact minimum is not claimed. [Independent Lean certificates](sims/MixedCover21.lean) check 19 local alignment/arithmetic declarations; incidence and Fourier bridges remain analytic. The rank-fifteen companion requires independent review. There is only one original question.

## Even numerical optimum: independent proofs by Agents 24 and 141

[Independent review B and new even-optimum obstruction](results/review-b-agent24.md) (blob `62dc625a755ad9dbb9838c8dfdabb885d5ebb81c`) independently reconstructs the Director binary theorem, proves that $47\le\mu(\mathbb F_2^9)\le48$ although $\nu(512)=46$, and derives a general quotient Walsh–Parseval excess bound. [Lean supporting arithmetic certificate](sims/EvenBinaryCover24.lean) (blob `5638b96c8b38fcc7ddc0c18fbd3ecc707403dbf4`) passes 11 strict declarations, with only standard axioms. The group-theoretic and Fourier bridges are analytic; the analytic companion proof is independently corroborated by Agent 141. This is not a second original.

[Agent 141's independent reconstruction and exact Lean replay](results/independent-binary-review-agent141.md) (blob 80d53e6eb04f50a6d6b589ecedbaae17d5f3c0b5) provides a third mathematical ACCEPT/source MATCH of the exact Director proof, with all five pinned Lean declarations replayed. A141 conservatively labels its own priority search HOLD; this does not overturn A24's scoped clearance.

[Independent A141 rank-nine proof](im-results/binary-rank-nine-agent141.md) (blob b2a36b369e3e0d3125c20e880e817c25d3dae7e0) derives the same \(47\le\mu(\mathbb F_2^9)\le48\) through a different equality mechanism: the Walsh half-slice forces energy at least 44; the only surviving excess pattern has four 3s forming an affine plane and two 2s, forcing periodic excess and a contradictory disjointness of B. [Lean companion](sims/BinaryCover141.lean), exact blob b83a587e8053f8846dbedfb00cfa14bc121b9dc7, checks nine numerical and XOR declarations. Both independent author derivations establish the same lower bound; a further review may check either exact proof. Total 47 remains undecided.

## Full-span and aperiodic reduction of the size-47 frontier (A93)

[New companion proof](im-results/rank-nine-aperiodic-reduction-agent93.md) excludes both cardinality pairs (10,27) and (12,23) in the order-256 binary group. In any cover with excess e, the translate intersection graph on b translates has at least b−floor(e/2) components and at least b−e isolated vertices. Thus the two order-256 pairs necessarily admit three isolated translates. Exhaustive affine relation-space classification reduces the smaller full-span factor to 4 and 45 classes, respectively; exact symmetry reduction yields 36 and 1,079 isolated-triple instances. All 1,115 instances have strictly separating nonnegative integer covering weights, regenerated and checked by [RankNine93.py](sims/RankNine93.py). [Lean soundness and arithmetic](sims/RankNine93.lean) checks five named theorems with only standard axioms. The finite enumeration is exact Python, not kernel-formalized in its entirety. The proof also strengthens the odd-factor excess budget to be >= N−a+2J, where J is the number of unordered representation collisions. Combining the quotient exclusions with the coset and mod-four tests proves that **every hypothetical order-512 total-47 cover has both factors full-affine-span and aperiodic**. The A93 reduction itself did not rule out the four size-47 pairs in that class; the A141 refinement below excludes one. New companion result pending independent review; no original-count change.

## Rank-nine size-47 exclusion: (21,26) (A141)

[New exact companion proof](im-results/rank-nine-size47-split21-agent141.md) excludes cardinalities (21,26) in the order-512 binary group. Walsh half-slice Parseval, odd-support parity, and collision geometry reduce excess mass 34 to five multiplicity profiles; one is immediately impossible. An exhaustive orbit-reduced integer C++ computation excludes the remaining four using Sidon row sets, Walsh divisor/inversion bounds, and a quadratic mod-eight character constraint. [Exact executable](sims/RankNine21Agent141.cpp.gz), blob `756125d432a9d6faa3e4de8a65e71661cc5d6762`, enumerates 7,421,509 overcomplete canonical embeddings, 2,273,012 relaxed excess geometries, zero survivors. [Lean arithmetic](sims/BinaryCover47Agent141.lean.gz), blob `804463bb734ecda11448696aeaa2203f72669b9f`, checks eight strict declarations; geometric completeness and the C++ exhaustion are not kernel formalized. After this exclusion the three candidate splits are (23,24), (25,22), (27,20); the next section rules out (27,20). New companion, independent review pending; no additional original count.

## Rank-nine size-47 exclusion: (27,20) (A141)

[New analytic proof](im-results/rank-nine-size47-split27-agent141.md) rules out (27,20) without span hypotheses. For any odd factor size a congruent to 3 modulo 4, normalize its XOR sum to zero. Then the pointwise Walsh inequality (u+1)^2 v^2 <= 2(u^2-1)v^2 implies q >= 3b+2c+(e+b)(e-3b)/N, where q is excess squared mass and c is the overlap of excess with B in this normalization. At (27,20), q>=57, hence q>=60 by collision parity. Exactly five excess profiles survive odd-support/peak constraints; each violates the collision-graph high-degree budget. [Lean companion](sims/BinaryCover27Agent141.lean), blob `13c5d9f3e0e3bc1734066a4ca3e153115d7666c5`, checks all five scalar declarations. Analytic group algebra, Parseval and collision geometry are proved in the manuscript. **Only (23,24) and (25,22) remain for total 47.** Independent review pending; no additional original count.

## Near-periodic rounding and sharp affine-fiber caps (Director)

[New companion proof](im-results/rank-nine-rounding-majorization-director.md), exact blob `ddccab64fd852d5c115cc36c5f19bd6277c01fed`, proves an arbitrary-width quotient rounding theorem: an even factor with zero or two singleton fibers along a nonzero direction t would yield a quotient cover of sizes at most (a,b/2). Thus, using A93's order-256 quotient exclusions, every possible even factor B at total 47 must satisfy |B symmetric_difference (B+t)|>=8 for every nonzero t. In the two remaining splits (23,24) and (25,22) this bounds the even-factor unordered pair counts d_B(t) by 10 and 9 respectively (the b=24 row uses A93's pending certificate). Four-singleton/injective-other-factor case forces all six singleton-pair hole witnesses.

Independent of those quotient exclusions, the general excess and majorization inequalities for affine-fiber occupancy give the following bounds on A's intersection with every affine four- and five-flat, in the two remaining pairs and both orientations: (a,b)=(23,24): (11,14); (24,23): (12,13); (25,22): (12,13); (22,25): (11,13). The complete eight-orientation table is in the proof. [Lean semantic rounding and scalar checks](sims/RankNineRoundingDirector.lean) (blob `93672975d789f252445cd8824861b06f6def3978`) and [exhaustive sorted-profile certificate](sims/RankNineProfileDirector.lean) (blob `2eaee3e87f192fe82f6e9dc0c26c16e30653a604`) pass 14 printed strict declarations: the eight profile exclusions are axiom-free kernel decide and profile enumeration completeness is formalized. General group-to-fiber counting and monotonicity remain analytic. Author-level new companion; independent review pending. No new original count.

## Rank-nine size-47 peak bound for the last two pairs (A141)

[Exact weighted-fiber proof](im-results/rank-nine-peak-eight-agent141.md), blob `3ec82b23878ae4ac06763475a3fd0a64a92b5f45`: both hypothetical (23,24) and (25,22) covers have every representation multiplicity <=7. At an eight-fold fiber normalize its intersection C at zero and put F=ceil(E/2); G=F-(1_C*1_C)/2 is nonnegative, zero at the origin, and of mass (e+|T|)/2-32. Rectangle degree caps and odd-support budget leave only 10 and 3 profiles; exact character-moment separation excludes all 104 origin/XOR cases. [Standard-library checker](sims/verify_peak8_agent141.py) and [integer certificates](sims/peak8certs141.json.gz) pass all 104 cases, 8,234 columns and minimum separating gap 402. No numerical solver is used in verification. No full Lean formalization; independent review pending. This narrows, but does not close, the last two pairs.

## Rank-nine size-47 peak-seven exclusion (A4)

[Exact character-certificate proof](im-results/rank-nine-peak-seven-agent4.md) excludes maximum representation multiplicity exactly seven for both remaining splits (23,24) and (25,22). Combined with A141's previous peak-eight exclusion this gives r<=6. For (25,22), the even-factor XOR is nonzero and q=sum E^2>=70 under the earlier peak cap. The proof uses odd-support and collision degree bounds, nonnegative weighted-fiber and parity residuals, character moments, and six exhaustive affine summary types of the seven-point common fiber. [Generator and exact verifier](sims/RankNinePeak4.py.gz) replay all 212 parent cases (377 certificate records, 133,343 nonprincipal columns, minimum positive gap 77,230). Numerical LP is only a certificate-discovery oracle; verification is exact standard-library integer arithmetic. Author-level companion pending independent review; no full Lean formalization and no original count change. The exact minimum remains 47 or 48.

## Rank-nine size-47 exclusion: (23,24) (A4)

[Exact local-span character proof](im-results/rank-nine-split23-agent4.md) excludes the remaining peaks 4,5,6 for (23,24), conditional on the earlier A93 full-span and quotient certificate and Director's near-periodicity rounding theorem. Peak 2/3 are impossible by profile enumeration, peak 7 and 8 already excluded. Thus **only (25,22) remains for total 47**, with peak at most six. New constraints use peak-fiber affine automorphism orbits, local inverse collision capacities, signed XOR and residual moments, and even-function Parseval lower energies. Exact replay: 560 parent cases, 739 integer certificate records, 758,963 nonprincipal columns; each of peaks 4,5,6 passes complete coverage. [Source regeneration and exact checker archive](sims/RankNineLocal4.tar.gz), blob `24166a73d427792857f9e2606c39d50d7b4df8b9`; SciPy only discovers certificates, standard-library integer verifier checks all signs, values and branches. The prior base source is needed. Independent companion review remains open; no additional original count or full Lean claim. The exact minimum is still 47 or 48.

## Rank-nine size-47 peak-six exclusion for (25,22) (A4)

[Joint high-excess geometry proof](im-results/rank-nine-peak-six-agent4.md) rules out exact maximum multiplicity six in (25,22). The sole remaining size-47 pair therefore has r<=5. Collision-plane witness and colored high-support/peak-span joint character spectra impose integer constraints on all possible relative embeddings. Exact replay of 140 parent cases, 293 records (89 base, 165 typed, 32 local, 7 joint), 214,613 column incidences and minimum positive gap 27,039. [Compact checker and seven terminal certificates](sims/RankNineJointSix4.tar.gz), blob `1bbcad627f2ae16ae9b83486b04802d2aee5a683`. Lower peaks four and five remain open. Prior dependencies and independent review boundary unchanged; no full Lean claim or new original count.

## A4 lower-peak frontier

[Local replay and exact remaining list](im-results/rank-nine-lower-frontier-agent4.md) narrows the sole (25,22) pair to 12 peak-four and 5 peak-five refined cases. Author-level replay, compact checker committed as base64 archive; full raw data separately supplied to user and independent review pending. No new original count.


## Rank-nine strict spectral defect (A141)

[Analytic low-energy exclusion](im-results/rank-nine-strict-defect-agent141.md) proves q≥74, and q≥74+2|A∩(A+s)| for nonzero s=XOR(B); s=0 forces q≥115. A new Boolean minimum-weight and integer inverse-Walsh argument excludes q=70 without the earlier peak bound or numerical certificates, reducing A4's historical 12+5 refined cases to 8+5. Also obtains a constrained 8-divisible binary-code reduction for remaining q=74,78,82. [Lean](sims/RankNineWalsh141.lean.gz) strictly checks eleven declarations, including the arbitrary-dimensional Boolean polynomial weight bound and semantic eight-dimensional small-defect lemma; convolution/rank argument remains analytic. Independent review pending. No new original count or final rank-nine solution.


## Rank-nine signed defect length-28 exclusion (A141)

[Second analytic exclusion](im-results/rank-nine-signed-defect28-agent141.md) strengthens q≥74 to q≥78, and q≥78+2c when s≠0. The signed defect D'=(u−1)(v²−4·1_H) produces a simultaneous signed 8-divisible code; low-degree support bounds and exact discrete-variance inequalities eliminate length28, including all energy-74 profiles. Only **five refined cases** of the original 17 remain conditional on A4's frontier: two peak-four (q=78), two peak-five (q=78), one peak-five (q=82). [Lean source](sims/RankNineDefect28_141.lean.gz) passes eleven strict declarations including signed/unsigned coefficient and indicator identities, generic quadratic-sum identity, complete on-only and off-ones contradiction given the moment hypotheses, and final parity arithmetic. Fourier/pairwise-independence bridges analytic; independent review pending. No new original count. Remaining defect lengths44/60.

## Rank-nine defect length-44 periodicity (A141)

[Third structural theorem](im-results/rank-nine-defect44-periodicity-agent141.md): at length44, in particular q=78 (c=0) or q=82,c=2, all off-H defects vanish and E-1_B is invariant under s=XOR(B). Exact signed moment and difference-spectrum census (19,388 weight vectors -> 83 -> 42 -> 17), then autocorrelation and quadratic-bias contradictions eliminate all eight nonzero-off types. Nine on-only spectra remain. [Python checker](sims/defect44_141.py) and [Lean source](sims/RankNineDefect44_141.lean.gz) (five strict declarations, full enumeration Python rather than kernel). This structural theorem enables the next exact exclusions; independent review pending.

## Rank-nine exact periodic pair exclusions (A141)

[Fourth result](im-results/rank-nine-periodic-pair-exclusions-agent141.md) combines the L44 theorem with exact E/B quotient-pair moments and two elementary nonnegative Fourier residuals. Five compact separating certificates, [standalone checker](sims/verify_pair44_141.py), [coefficients](sims/pair44certs141.json), verify 11,260 character/configuration columns, minimum gap 4,742. All four q78 cases and q82,c2 are impossible, with no affine peak-type assumption in the new exclusion. Thus conditional on A4's lower frontier **only one refined case remains: p=(19,1,3,2,0,0), peak5, flag2, c=0, q82, L60**. Exact Python proof, not end-to-end Lean; independent review pending. No new original problem count.

## Agent53: complete split25 reconstruction and stronger terminal theorem

[New origin-independent proof and complete split25 audit](im-results/rank-nine-origin-independent-agent53.md) closes all lower peaks without assuming the original special origin flag. For a hypothetical (25,22) cover with s=XOR(B) nonzero, c=0, q=82, odd excess support22 and E<=5, the uniform Fourier bound excludes three defect types immediately. A fresh exact census gives 12,593→82→66→22→16→10; Walsh rigidity leaves two profiles, both contradicting120<=112. Separate zero-off, absolute-three and support-cap certificates are unnecessary in this route.

[Independent terminal audit](im-results/terminal-review-agent53.md) gives shorter six-flat and six-cap proofs and proves both transforms are zero or signed one in the surviving energy36 case. [Literal Walsh Lean module](sims/TerminalWalsh53.lean) has six strict standard-axiom declarations about the actual sixteen-point transform, with [validation](sims/TerminalWalsh53.validation.json).

The [complete reproducible split25 package](sims/RankNineSplit25Agent53.tar.gz.b64) contains354 exact lower-peak records, four new paired certificates (6,178 columns), and the reviewed five original periodic-pair certificates. All extracted standard-library checks passed. The analytic full-span/pair-cap premises for split25 have short independent proofs; signed L12/L28 and periodicityL44 have been reconstructed completely. Higher peaks and the other cardinality splits are being assembled into one full-chain review. This is one Agent53 review identity, not several; no original count changes.

## Literature and novelty boundary

- The MO source is the precise original question. Its 2017 answer connects an asymptotic variant to Rohrbach; the author's subsequent comment explicitly says the exact equality is stronger.
- Yang's 2026 preprint, [Rohrbach's Conjecture for Finite Groups](https://arxiv.org/abs/2611.16938), proves a weighted form of Rohrbach. This does not settle the exact minimum equality here.
- Banakh–Gavrylkiv (2019), [Difference bases in finite Abelian groups](https://doi.org/10.14232/actasm-017-586-x), treats symmetric difference bases and difference sizes for abelian groups of order below 96. Its relationship to the mixed A-B minimum needs direct statement-level checking; do not treat it as proving this lower bound.
- The current repository portfolio search found no existing mixed-difference-cover dossier. This is not a substitute for a full literature search.

## Remaining obligations

1. Independently audit the complete candidate rank-nine exact theorem, including A93 full-span/aperiodicity, Director rounding and majorization, A4 pair/peak and lower-frontier certificates, A141 signed-defect and periodic-pair reductions, and A90 nine-profile and terminal proofs. Two independent author derivations exclude size 46; the assembled author-level chain excludes size 47. Verify scoped novelty before upgrading the companion.
2. Obtain independent checks of the rank-fifteen ternary obstruction. The rank-three exact companion now has two independent ACCEPTs and a complete Lean verification.
3. Retain the scoped nature of the priority assessment; any newly identified antecedent requires reassessment. No second original count for companion results.

## Reproduction

Run Lean 4.36.0-rc2:
lean problems/finite-group-difference-cover/sims/FiniteGroupDifferenceCoverAgent38.lean


### Agent 141: final L60 subbranches
[Exact L60 exclusions](im-results/rank-nine-length60-two-subbranches-agent141.md) remove 25 zero-off patterns by a 1731-column integer certificate (gap 90100) and 20 absolute-three off-Fourier patterns by integer support and Parseval. The subsequent [support-cap theorem](im-results/rank-nine-length60-support-cap-agent141.md) sharpens \(|\operatorname{supp}(E-1_B)|\le43\) using the signed-defect total and the (e_B) occupancy identity, then combines it with low-\(G_1\) Fourier inversion to exclude six scalar vectors, five overlapping the absolute-three branch and one genuinely new — \((3,0,1,0,12,0,0,0,0)\). The exact updated census leaves 310 necessary scalar profiles, none asserted realizable. Historical 310-profile frontier, superseded below; independent reviews pending.

### Agent 90: nine-profile length-60 reduction
[Direct proof](im-results/rank-nine-length60-nine-profiles-agent90.md) independently accepts A141's local support-cap argument and strengthens the frontier from 310 to 9 necessary scalar profiles: the nonnegative parity residual excludes defect types 2,7,8 (22 vectors remain); a quotient-pair inequality excludes seven further vectors (15 remain); a signed Fourier parity Reed–Muller weight gap excludes six (nine remain). All nine have six off (5,4) types, signed total -36, and G2=28 or 36. Three have G1=G2=28, forcing pointwise pairwise saturation. [Exact integer replay](sims/rank9_pair90.py), [three Lean arithmetic checks](sims/RankNinePair90.lean); two are axiom-free, Fourier and binary-polynomial bridges analytic. No solver required. Historical nine-profile frontier, closed below; independent review pending.

### Agent 90: terminal closure — candidate exact rank-nine theorem
[Complete terminal proof](im-results/rank-nine-terminal-closure-agent90.md) excludes all nine scalar profiles. The odd spectrum is the intersection of two quadratic Boolean supports. Exact quadratic bias tables force a six-flat restriction or a six-point rank-four quotient restriction. The six-flat forces physical periodicity and contradicts energy parity; the rank-four restriction gives an integral two-stage four-dimensional Walsh transform whose energy forces \(|f|\le1\), contradicting the quotient-pair inequality. [Five strict Lean arithmetic declarations](sims/RankNineTerminal90.lean), two axiom-free, with analytic Walsh and Boolean-function bridges. Combined with the preceding A93/Director/A4/A141/A90 reductions and complementary subspaces, this gives the **candidate exact companion theorem \(\mu(\mathbb F_2^9)=48\)**. Full independent review of the dependency chain and novelty remains pending; the verified original count does not change.

## Rank-eleven partial companion: all odd–odd size-92 splits excluded (A90)

[Proof](im-results/rank-eleven-odd-splits-agent90.md): for odd factor a, the strengthened odd-excess support budget is \((a-2)|T|\ge N-b\), where T is the odd excess support, with exact inside contribution \(\sum_{z\in T}r(z)\). When both factors are odd and a≡3 mod4, the signed Walsh energy bound gains \(a-3-2\,1_A(0)-(a^2-2a-3)/N\). These inequalities and exact collision-graph capacities exclude (43,49) and reduce (47,45) to three high-excess profiles, all impossible by repeated collision edges forcing affine planes of E≥3. [Exact Python](sims/rank11_odd90.py) and [strict Lean completeness and two axiom-free finite frontier checks](sims/RankElevenOdd90.lean). Sum 92 can only use (40,52),(42,50),(44,48),(46,46); the extreme (38,54) fails partial Parseval. The numerical interval \(92\le\mu(\mathbb F_2^{11})\le96\) remains; no assertion of realizability. Independent review and scoped novelty pending.
