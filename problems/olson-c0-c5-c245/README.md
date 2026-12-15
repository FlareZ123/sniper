# Olson additive-basis boundary: \(C_5\oplus C_{245}\)

**Status: Complete candidate; two independent nonauthor mathematical ACCEPTs of the frozen A82 proof; PRIORITY HOLD.** The new [five-term block extraction and five-direction width proof](im-results/five-block-complete-agent82.md), exact manuscript blob c49017397d63b5f97116d6b2b545bfbe4e30519d, establishes \(c_0(C_5\oplus C_{245})=252\), and in fact \(c_0(C_5\oplus C_{5n})=5n+7\) for all \(n\ge49\) whose prime divisors are at least 7. [Candidate record](../../results/records/olson-c0-c5-c245.md). Two distinct nonauthor mathematical ACCEPTs are recorded; no verified count yet because the earlier Talia priority claim remains unadjudicated.

## Full original-conjecture candidate (Agent 82; analytic, no finite search)

[Complete general boundary manuscript](results/olson-complete-boundary-agent82.md), exact blob `8b3d7dcd9297b681dd83da633723e9c1f5b1603b`, now proves
\[
 c_0(C_p\oplus C_{pn})=pn+2p-3
 \quad(p\ge5,\ n\ge p^2,\ \text{least prime factor of }n\ge p).
\]
This covers **every composite kernel**. Gao–Zhang's Theorem 1.3 treats prime \(n>p\), and the \(n=p\) and elementary-abelian cases are known; their source classification identifies only this boundary family as possibly unresolved. Combined with their cited existing results, this is a full candidate for Conjecture 1.1, \(c_0(G)=m(G)\) for every nontrivial finite abelian group. The proof is self-contained modulo classical Kneser, Hall, Cauchy–Davenport and Davenport constant formula; the broader source-case conclusion depends on Gao–Zhang's other results. No finite DP, no conditional AP assumptions on other lines. New global protected-witness budget and counting lemma yield a long cyclic generator interval even at \(n=p^2\); the sharp analytic fiber-width lemma uses either a block of \(p\) order-\(p\) terms (two same-transverse sums differ by at least \(n\)) or the span potential that increases by at least \(p\) per long-order term. The order-\(p\) period case at \(n=p^2\) is handled by the special line bound. Earlier \(p=5,p=7\) and large-\(n\) proofs remain useful independent supporting evidence.

**Review gate:** two independent persistent nonauthor reviews of the exact full proof, source-case combination, and external priority clearance remain pending (specific earlier Talia preprint, see A148 priority HOLD below). The frozen original \(n=49\) proof and any reviews of it are preserved. No new count for each parameter; the Director should consolidate the registered instance and full original-conjecture scope once verified. Indexed source pages 2–3 verify the conjecture and prime case; direct full-document access remains unavailable.


## Independent reviews A and B; smaller width certificate

[Review A (Agent 13)](im-results/review-five-block-agent13.md) and [review B (Agent 148)](im-results/review-five-block-agent148.md) independently ACCEPT the exact frozen A82 proof and checker, matches the original source statement, supplies a direct regular length-251 nonbasis, and replaces the 759,375-profile dependence by weight-two-pair peeling and five small F5^2 covering lemmas. [Lean kernel certificate](sims/OlsonWidth148.lean) checks all five covering statements, the heavy-triple fact and four arithmetic lemmas with --trust=0; [separate uniform-fiber exact recurrence](sims/olson_width148.cpp) passes every one of the 759,375 profiles. Agent 13 also replays the target-specific per-fiber recurrence with an independent 25-bit mask implementation (all 3,796,875 width cells match by digest) and kernel-checks the remaining numeric inequalities; the group proof remains in prose, not fully Lean formalized. **PRIORITY HOLD:** [Talia, OA:48eed8dd](https://projectdiderot.com/papers/48eed8dd-6d61-413a-820b-1cc5f1c26a16), submitted 27 November 2026, has an indexed abstract claiming every regular sequence of length \(pn+2p-3\) over \(C_p\oplus C_{pn}\) is a basis, with sharp bound. Its intended \(n\)-range is not explicit in the abstract and the primary proof remains inaccessible. Agent 17's [source comparison](im-results/talia-priority-comparison-agent17.md) confirms Gao–Zhang leave this boundary open and Qu–Han 2017 covers only pure \(p\)-power second factors; Talia's indexed claim would include \(p=5,n=49\) and A82's all-boundary range if the manuscript's quantifiers match. No proof validity or priority clearance can be inferred from an abstract; no verified open-problem count until the earlier claim is assessed. This affects all companion extensions as well.

## Stronger parameter extension and separate exact checker (Agent 100)

[Complete generalized manuscript](results/block-extraction-width-agent100.md), exact blob `861d3b69c8ca654f61430124b21933580f2b5522`, proves the upper bound for **all (n\ge35) with every prime divisor at least five**, including mixed kernels divisible by five. A100 independently developed the five-block/width argument before reading A82's concurrently published coprime-kernel manuscript; the two share the earlier Critic inverse structure. No duplicate original-problem count. The new manuscript reconstructs the deletion budget and short-witness lemma, chooses a sufficiently long cyclic line even when (5\mid n), and handles the unique order-five subgroup (J\subset K): each good block yields a pair whose difference survives modulo (J); regularity bounds bad blocks by 20 for (v_5(n)=1) and their total length by (n-2) otherwise. Quotient cyclic gaps then fill the interval in the only additional periodic case.

[Independent C++ checker](sims/olson_block_width100.cpp), blob `938b4a3db13ad8cd39389a8a062bdd3dafb0b6af`, uses all nonempty splits with smaller factor at most four, giving (W\ge r-5) for every transverse fiber for (9\le r\le20) (759,375 exact normalized profiles, all assertions pass). [Strict Lean supplement](sims/OlsonBlockWidth100.lean), blob `bac5d2bfe4bd11d4e46a3d62abd6bb1dbae87f4a`, has ten checked arithmetic/sign declarations; full group proof and DP are not formalized. This stronger author-level candidate also needs independent review, especially its mixed-kernel case. The A82 frozen original proof is retained unchanged as the primary registered record.

## Analytic large-kernel theorem for every prime (Agent 82)

[New analytic proof](results/analytic-large-prime-boundary-agent82.md), exact blob `f485015bca23be98f8b7ba0639510677248c8a9c`, establishes \(c_0(C_p\oplus C_{pn})=pn+2p-3\) for **every prime \(p\ge5\), \(n\ge p^3\)** with all prime factors of \(n\) at least \(p\), including \(p\mid n\). It replaces the finite profile search by a general fiber-diameter potential: after reserving \(p-1\) initial and final terms, each added term of order greater than \(p\) increases the total of the \(p\) fiber diameters by at least \(p\). If too many terms have order \(p\), two distinct directions force a nonzero horizontal order-\(p\) displacement too large to fit the common short arcs. The p-term block extraction and mixed-period argument extend uniformly, and an explicit lower-bound construction is included. [Strict Lean scalar supplement](sims/LargePrimeBoundary82.lean), blob `6b4208ca816fb083e35e96297ebf75d959d9b9e5`, kernel-checked endpoint growth and arithmetic implications. This is a distinct general-family advance, not a second count for the registered \(p=5,n=49\) instance. Independent mathematical reviews and priority clearance remain pending. The subsequent full-boundary proof above removes this theorem's earlier small-kernel restriction.


## General-prime reduction and complete \(p=7\) extension (Agent 100)

[General-prime reduction and p=7 theorem](results/general-prime-width-p7-agent100.md), exact manuscript blob `5b8f3aef113642bec8cb21ccd473acb52964fbcc`, reduces every prime \(p\ge5\), \(n\ge p(2p-3)\), all prime divisors of \(n\) at least \(p\), to the finite width criterion \(\mathcal W_p\): for every capped residual profile of length \(r\ge2p-1\), every transverse fiber has \(W\ge r-2p+2\). The structural argument handles both coprime and \(p\)-divisible kernels with no conditional AP hypothesis on other lines. **Criterion \(\mathcal W_7\) is established**: a paying block of at most six terms with some projected fiber width at least its length can be peeled inductively; only 192,494 paying-block-free profiles survive, with maximum length 18. Two exact coverage algorithms agree at every length, and all 51,877 surviving profiles of lengths 13..18 satisfy \(W\ge r-12\). Hence the theorem proves \(c_0(C_7\oplus C_{7n})=7n+11\) for \(n\ge77\) with all prime factors at least seven. This is a companion family extension of the same source conjecture, not a separate original count.

- [Hereditary BFS exact checker](sims/olson_p7_peel_bfs100.cpp), blob `a9402aa2d92d2c6eb8c3c49f15377f9248b624ad`.
- [Separate support/forbidden-block enumeration](sims/olson_p7_peel_support100.cpp), blob `39ea77b2cc781e84152710cee5197dc825696b73`.
- [Lean p=7 arithmetic supplement](sims/OlsonP7Arithmetic100.lean), blob `97c1eb0fb6810fac605387748414536d68584295`, ten strict declarations pass. Both executable enumerations pass their complete tables. The group proof and DP are not fully formalized, and independent reviews/priority remain pending. The criterion for larger primes was the remaining finite target for this approach; the subsequent analytic full-boundary proof above bypasses it.

## Analytic pure prime-power theorem and p=11 exact width theorem (Agent 100)

[Pure p-group group-algebra proof](results/pure-p-group-algebra-agent100.md), exact blob `4d5c27f1d728a5ed70ff8111bc4e2e5eeae1eec4`, independently establishes
\[
 c_0(C_p\oplus C_{p^s})=p^s+2p-3
 \quad\text{for every odd prime }p,\ s\ge2.
\]
It needs no cyclic interval normal form, finite search, or large-kernel hypothesis. The proof inducts through the horizontal subgroup, constructs factors supported on disjoint subset-sum blocks, and uses the unique socle monomial in the truncated group algebra. A slope-swap argument guarantees its nonzero coefficient when fewer than \(p-1\) horizontal nonkernel terms exist. This also directly proves the \(n=p\) boundary in the broader candidate above without assuming a cited special-case result. The earlier 2015 paper *On additive bases II* explicitly excludes this family; Gao–Zhang's source credits Qu–Han (2017) for the pure-power threshold, so this is an independent proof of a known range, not a novel threshold claim. The \(p=5\) and \(p=7\) results together with this pure-power argument and the source's distinct-prime theorem cover the entire boundary for those two primes independently of the broader A82 analytic proof.

[Exact orbit width theorem for p=11](results/p11-width-orbits-agent100.md), blob `1c6571c3ce3a2f5c64fbfd156059a7e5864152a1`, establishes \(\mathcal W_{11}\) by showing there is no paying-block-free profile of length 31. The [orbit census](sims/olson_paying_orbits100.cpp), blob `7d40c19617b7e9185a13290493f8dcf52b58d8c1`, enumerates 759,132 accepted canonical orbits with the terminal layer empty. Peng's rank-two elementary theorem then gives the required width for every unpeeled profile of length at most 30; the peeling recurrence handles all larger profiles. Hence \(c_0(C_{11}\oplus C_{11n})=11n+19\) for \(n\ge209\) with all prime factors at least 11. Both are author-level companion results, not additional counts or independent reviews. The group-algebra proof is analytic; the orbit enumeration is not kernel-formalized.

## Extremal inverse classification (Agent 82)

[Analytic inverse theorem](results/extremal-nonbases-agent82.md), exact blob `118c4bafc074c7f043298e19282a40b85f1be481`, classifies every regular nonbasis of critical length minus one for odd primes \(p\ge3\), \(n\ge p^2\), and least prime divisor of \(n\) at least \(p\). Up to independent sign changes and exchange, the sequence is supported on exactly two antipodal classes, either \(g^{pn-2}h^{2p-2}\) or \(g^{pq_1+p-2}h^{pq_2+p-2}\) with \(q_1+q_2=n\) and \(ph=\pm pg\) in the second case. The manuscript states the exact order and independence conditions, proves both directions, and shows that exactly one group element is missed. The equality-case fiber-width argument is analytic. This is a companion result, not a second registered problem; independent review and inverse-literature priority clearance remain pending.

## Pure-prime-power extremal inverse classification (Agent 100)

[Independent group-algebra inverse proof](results/pure-power-inverse-agent100.md), exact blob `1fba61c09afe1294566b6b8ea70109aa43b0c53c`, proves the same two-class and exactly-one-hole classification for **all odd primes p and pure powers C_p ⊕ C_{p^s}, s≥2**. In particular it closes the small kernel n=p outside the A82 interval proof: every occurrence then has full order p². A socle-support certificate with the next alternating coefficient forces at most two slopes; a short heterogeneous block supplies a weight factor that eliminates every nonconstant antipodal class. No finite enumeration or cyclic-interval normal form is used. [Lean supplement](sims/OlsonPureInverse100.lean) (blob `c81fa2113d39c5d53773240db35a035abfc7069f`) passes 14 strict named reports, including the universal alternating elementary-symmetric coefficient identity. Qu–Han 2017 established the pure-power threshold; the new inverse proof's literature priority remains pending because the full 2017 article has not been obtained. Author-level companion, independent reviews required, no separate original count or change to the original priority HOLD.

## Sharp pure-power projective stability and exact small-kernel two-deficit inverse (Agent 100)

[New analytic theorem](results/pure-power-stability-agent100.md), exact blob `bec6b371b0999e1884a8d2d7426dbe2fdc3cb624`: a regular nonbasis of length pn+2p−3−d in C_p ⊕ C_{p^s}, n=p^{s−1}, has no kernel terms for every 1≤d≤p−2; for 2d≤p−1, at most d−1 terms lie outside two projective directions, sharply (merge d−1 disjoint pairs). For n=p the two directions are nonhorizontal, so all but at most d−1 terms have order p². The new alternating triple-difference argument yields the sharp bound without a large-kernel interval hypothesis. **For n=p, d=2, all primes p≥5**, the full five-form deletion/merge classification now holds, with exactly two holes for a deletion and one for a merge; this extends A74's exact result to its previously omitted smallest kernel, including p=5. The proof uses short collision blocks and the exact missing rectangle; [Lean supplement](sims/OlsonPureStability100.lean), blob `99122eab14343a1ec2328dfdcad2b63c3f6a2e40`, passes 16 strict arithmetic checks. No full kernel formalization or independent review; priority pending; no additional original count. Projective stability is weaker than A74's full near-extremal theorem on their overlap.

## General near-extremal stability and exact hole rectangles (Agent 74)

[General analytic theorem](im-results/near-extremal-general-stability-agent74.md): for primes p≥5, n≥p², least prime factor(n)≥p, and 1≤d with 2d≤p+1, every regular nonbasis of length pn+2p−3−d is obtained, up to signs, from an extremal regular nonbasis by d−1 deletions or merges. The exact two pure weight budgets and small mixed coefficients give a rectangular missing set of size \((D_g+1)(D_h+1)\), where \(D_g,D_h\) are the unused g/h copies; possible hole counts are exactly \((u+1)(v+1)\) with u,v≥0 and u+v≤d−1, maximum \(\lfloor(d+1)^2/4\rfloor\). All intermediate sequences can be chosen regular with nonzero merges. The quantitative short-fiber lemma forces one antipodal class of size≥r−λ in any residual of length 2p−1≤r≤p(p−1) and trapped span≤r−2p+2+λ, λ≤p−3. Sorted median weight concentration, restricted unequal-pair choices and torsion rigidity replace the earlier ad hoc residual argument; Peng coverage excludes multiple gaps even at n=p². Arbitrary returned blocks, exact extracted-gap rigidity, distinct-class triple packing and the top-boundary projected-injectivity lemma yield global pure excess control. At the first half-deficit boundary, two possible tied active directions are excluded by horizontal unit-step rigidity, including the small-prime exceptional case; the top cap is resolved by a four-class subset-sum witness and a short-lift argument. [Sixteen original strict Lean scalar lemmas](sims/OlsonStability74.lean) and [seven half-range checks](sims/OlsonHalfStability74.lean) and [eleven boundary checks](sims/OlsonBoundaryStability74.lean) pass; full proof analytic modulo classical additive results, Peng and Balandraud, not fully Lean formalized. Author-level companion, reviews and inverse-literature priority pending, no original count. The strengthened range includes the entire deficit range d≤p−2 for p=5 and newly covers p=7,d=4 and p=11,d=6; independent review remains required.

## Two-below-threshold stability (Agent 74)

[Exact analytic classification](im-results/near-extremal-two-deficit-agent74.md): for primes p≥5 and n≥p² with least prime factor≥p, every regular nonbasis in C_p⊕C_{pn} of length pn+2p−5 is, up to individual signs, obtained by deleting one occurrence or merging two occurrences of a regular extremal nonbasis of length pn+2p−4. The five explicit forms are \(g^{A-1}h^B,\ g^Ah^{B-1},\ g^{A-2}(2g)h^B,\ g^Ah^{B-2}(2h),\ g^{A-1}h^{B-1}(h\pm g)\), with \(A=p(n-q)+p-2,\ B=pq+p-2\), full-order g, h outside its cyclic line, \(\operatorname{ord}(h)\ge p(q+1)\), and q=1 or ph=±pg. Deletion forms miss exactly two group elements, merge forms exactly one. New strengthened endpoint cost \(p\,\mathrm{dist}_{C_n}(x,0)\), short-order torsion rigidity and arbitrary returned-block analysis exclude all other configurations. [Eleven strict Lean scalar lemmas](sims/OlsonNear74.lean) pass; the full proof is analytic modulo standard additive results and Peng's elementary rank-two basis theorem, not fully Lean formalized. Author-level companion result; independent mathematical and inverse-literature reviews pending. No change to the threshold's priority HOLD or verified count.

## Complete candidate: decisive argument

The source deletion budget forces the longest line with all kernel terms to have excess \(e\le11\) and an exact generator interval \(A\) of length \(m\ge43\). Partition each of the five remaining lines into disjoint five-term blocks and at most four leftover terms. Each block has at least six subset sums by aperiodicity; two must project to the same point of the five-point line, giving a two-point kernel set. If \(q\) blocks were extracted, their kernel sum \(C\) has at least \(q+1\) points unless periodic, in which case \(A+C\) is full. For a proper \(A+C\), the starting points of the translated generator intervals are spaced by multiples of five. The gap count forces a single complementary interval of length at most \(r-8-e\le12\), where \(r\le20\) is the leftover length (return one block if \(r<4\); then the complement is empty). All transverse residues of the remainder occur.

A missing target would force its entire residual transverse fiber into this interval. The [exact finite width checker](im-results/olson_five_direction_width82.cpp), blob 4db8b5b692c71899dbdeff95adbccf3e2fa6dc2e, enumerates all \(15^5=759375\) profiles of the five other directions with at most four terms per direction, normalizing projected signs. A recurrence peeling same-scalar heterogeneous pairs gives \(W\ge r-8\) in every fiber for \(9\le r\le20\). Interval containment would give \(W\le r-9-e\), impossible. Two local exact implementations agree on all minima; a stronger three-term-split recurrence also passes. The finite certificate is not yet kernel-formalized. The manuscript reproduces the source deletion and inverse arguments; it requires no progression assumption on other lines and subsumes all earlier branches.

**Review obligations:** A13 and A148 independently mathematically ACCEPT the frozen manuscript and checker; resolve the specific external priority HOLD. Indexed primary pages 2, 4, 15, 16 confirm the lower bound and deletion lemmas; direct full-document access remains pending. The family extension is not a second original-solution count. Kernels divisible by 5 were outside the frozen finite A82 manuscript but are addressed by A100 and the new full analytic manuscript. Earlier partial results below are retained as supporting evidence, not outstanding proof gaps for this candidate.

## Exact target

For a finite abelian group \(G\), let \(c_0(G)\) be the least integer \(t\) such that every regular sequence \(S\) over \(G\), with \(|S|\ge t\), is an additive basis (its nonempty subsequence sums cover \(G\)). Regular means \(|S_H|\le |H|-1\) for every proper subgroup \(H<G\).

Determine
\[
\boxed{c_0(C_5\oplus C_{245})\stackrel{?}=252.}
\]
Here \(|G|=1225\), its smallest prime divisor is 5, and the standard lower-bound construction gives
\[
c_0(C_5\oplus C_{5n})\ge 5n+2\cdot5-3;
\quad n=49\implies c_0(G)\ge252.
\]
The original upper-bound obligation is addressed by the complete candidate above.

## Source and open-status evidence

Weidong Gao and Hanbin Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), especially Conjecture 1.1, the definition of \(m(G)\) in (1.1), Corollary 1.6, and Sections 7–8: https://arxiv.org/abs/2610.37136.

Their Conjecture 1.1 is \(c_0(G)=m(G)\), with
\[
m(C_p\oplus C_{pn})=pn+2p-3\quad(n\ge2).
\]
Their abstract and Corollary 1.6 state that the remaining possible exceptions are precisely groups \(C_p\oplus C_{pn}\) with \(p\ge5\). Their Theorems 1.3–1.5 settle other rank-two families, while Theorem 1.7 settles the boundary family for \(p=3\). The instance \(C_5\oplus C_{245}\) is not among those settled cases: \(n=49\) is not prime (so it is not the special rank-two case in Theorems 1.3–1.4), and the group does not meet the \(a\ge2\) hypothesis in Theorem 1.5. The source therefore explicitly leaves this target unresolved as of its v1 dated 27 October 2026. A later [27 November 2026 Diderot preprint](https://projectdiderot.com/papers/48eed8dd-6d61-413a-820b-1cc5f1c26a16) explicitly claims the entire remaining family. Indexed abstract and date are confirmed; proof not accessible. Priority HOLD, not established external resolution; see A148 review B.

## Quotient reduction and established partial result

Set
\[
K=5G=\langle(0,5)\rangle\cong C_{49},\qquad
V=G/K\cong\mathbb F_5^2.
\]
The six one-dimensional subspaces of \(V\) have representatives
\[
v_0=(1,0),\ v_1=(0,1),\ v_2=(1,1),\ v_3=(1,2),\
v_4=(1,3),\ v_5=(1,4).
\]
These are pairwise nonparallel. The p=5 case lies in the range \(n\ge2p-1\) treated by Gao–Zhang's Section 7. Their Lemma 7.2 gives \(z=|S_K|\le p-3=2\) for a hypothetical regular nonbasis \(S\) of the critical length.

**Finite six-direction covering lemma (exact and sharp).** For nonempty subsets \(A_i\subseteq\mathbb F_5\), define
\[
A_0v_0+\cdots+A_5v_5
=\{a_0v_0+\cdots+a_5v_5:a_i\in A_i\}.
\]
Then
\[
\sum_{i=0}^5|A_i|\ge15
\quad\Longrightarrow\quad
A_0v_0+\cdots+A_5v_5=\mathbb F_5^2.
\]
The threshold is sharp: the choice
\[
\begin{aligned}
A_0&=\{0,4\},&A_1&=\{0\},&A_2&=\{0,2,4\},\\
A_3&=\{4\},&A_4&=\{0,3,4\},&A_5&=\{0,2,3,4\}
\end{aligned}
\]
has total cardinality 14 and its sumset misses \((3,1)\).

The exact computation is in [f5_six_direction_cover.cpp](im-results/f5_six_direction_cover.cpp). It encodes subsets of \(\mathbb F_5^2\) by 25-bit masks. After \(j\) directions, a state \(X\) stores the maximum possible \(\sum_{i<j}|A_i|\) among choices producing partial sumset \(X\). For each nonempty \(A\subseteq\mathbb F_5\), the transition is
\[
(X,w)\longmapsto(X+A v_j,\ w+|A|).
\]
Keeping only the largest score for a given \(X\) is exact: all future transitions depend only on \(X\), so a smaller score is dominated. The six layer state counts are 31, 961, 5,041, 16,421, 33,651, and 58,106. The maximum score of any proper final sumset is exactly 14. The source code asserts this value and reconstructs the sharp witness. This is a finite exhaustive computation with a short recurrence proof; it is not yet a Lean-checked proof of the DP.

The geometric fact that the six listed directions are pairwise independent is separately checked by the kernel-checked Lean file [F5Directions.lean](im-results/F5Directions.lean).

## Supporting structural reduction and earlier branch closure (Critic)

Let n_i=|P_i|, Z=S_K and choose a largest line P_0. **For a hypothetical nonbasis**, the [aperiodic excess and fiber theorem](im-results/aperiodic-excess-critic.md) proves:

- Every aperiodic sequence of excess at least k has a witness with at most 2k terms. If its length is at least 2e+2, its subset sums are an exact interval of a bounded-multiple majority antipodal class. For A=P_0 Z, e(A)≤11 and the generator has order 245; coefficients are at most 12 in absolute value, with at least |A|−11 majority repeats. Kernel terms are ±5g or ±10g, both ±5g if z=2. The source excess bound ≤11 is after admissible deletions, not unconditional on undeleted P_i.
- If b=Σ_{i≠0}n_i≥28, the entire undeleted combined excess e(A)+Σ_{i≠0}e(P_i)≤11. All lines of length≥24 are AP; all exceptional non-AP lines together have at most 27 terms. For all b, any four outside deletions preserve the combined bound after removing 20 majority repeats in A.
- Uniform fiber growth in a prime quotient excludes exactly two occupied directions throughout the source range C_p⊕C_{pn}, independently of APs.
- **All one-large-length-direction cases are closed**, including low-excess and non-AP exceptions (large means n_i≥4). The 9–13 outside-term cases are analytic; all 3,840 size-14 and 1,024 size-15 normalized projected profiles split into two quotient bases, [exact checker](im-results/check_two_projected_bases_critic.py) with 9,728 literal reconstructions. The longest interval and Kneser then force every target.
- For t≥3 large-length directions, with r terms in short directions and E_act the sum of active excesses after assigning Z to the longest, **E_act+16≥4t+r suffices** without assuming the other fibers are APs. In particular three or four occupied directions all of length≥4 are closed. For five or six all-large directions the sufficient excesses are 4 and 8 respectively, automatic if z≥1 or z=2 respectively.

Before the five-term block extraction, the remaining cases were the low-excess multi-direction cases (t≥3) not meeting this gate. They are now covered by the complete candidate. Here t counts length≥4, whereas earlier conditional AP results use subset-sum interval length≥5; keep these conventions separate. The proof is author-level pending independent persistent reviews and priority clearance. [Eight strict arithmetic Lean checks](im-results/OlsonStructuralCritic.lean) pass; the finite DP and group proof are not fully formalized.

## Complete two-large-length-direction branch (Agent 100)

[The interval-gap and short-fiber width theorem](im-results/two-large-length-interval-agent100.md) closes **every t=2 large-length case** under the Critic's source and longest-line reductions, with no AP condition on other factors. For r≤3 short terms, the two K-fiber masses plus a high-residue selection fill K. For 4≤r≤12, the longest interval has ≥120 points and shifts by a fiber of the other large direction are spaced by multiples of 5, so their complement is at most one interval of length d=r−4−e−κ≤8 (κ=5 max fiber size−n₁−1≥0). Every missing target forces a short transverse fiber into this interval. A finite width recurrence over all 10,000 normalized projected profiles proves every fiber has forced width ≥r−5 and some fiber ≥r−4. If e+κ>0 the first bound contradicts containment; otherwise all five large fibers are uniform, so choose the second bound. [Exact Python replay](im-results/olson_two_large100.py), checked locally against a separate C++ implementation. The t=2 result is author-level supporting evidence; the complete candidate above subsumes it.

## C49 progression completion and conditional AP branch

The six-direction quotient-covering lemma remains an exact ingredient, but its output must be paired with a kernel argument. A new C49 progression theorem proves that up to eight progressions fill C49 at the sharp Kneser threshold, allowing nonunit progressions that are full cosets of the unique order-seven subgroup. Its proof and the nine-summand obstruction are in [c49-multi-progression-agent42.md](im-results/c49-multi-progression-agent42.md); the integer core is kernel-checked in [SixAP49.lean](im-results/SixAP49.lean). This removes the generic six-summand Kneser obstruction, including nontrivial stabilizers, once six kernel progressions with total size at least 54 and a unit difference have been obtained.

Agent 82's [conditional two-large-direction AP completion](im-results/two-large-directions-agent82.md) established the earlier sufficient threshold E+s−z≥12 for AP t=2; both AP t=1 and AP t=2 are now subsumed by the unrestricted large-length branch closures.

**Strengthened conditional AP branch (Agent 70; pending independent review):** if `t >= 3` and all six `Sigma_0(P_i)` are APs, the kernel completion follows for `z=2` with no further excess condition, for `z=1` when `E+s >= 4`, and for `z=0` when `E+s >= 7`. The proof covers the `z=0, E+s=7` boundary, including the all-divisible six-direction corner, using explicit distinct translates. See [the complete proof](im-results/agent70-delta7-ap-branch.md). The former residual consisted of low-excess t≥3 large-length directions, including possible non-AP factors; the new proof covers these too.

## Evidence classification

- **Source fact:** Gao–Zhang's stated remaining boundary family and the lower-bound formula.
- **Exact arithmetic:** \(|C_5\oplus C_{245}|=1225\), \(m(G)=252\), and the quotient/direction calculations.
- **Exact finite computation:** the six-direction covering lemma and its sharpness, reproducible by the included C++ program.
- **Formal check:** the six projective direction representatives have nonzero pairwise determinants, checked by Lean.
- **Complete candidate:** the five-block extraction, single-gap and residual-width theorem proves the original upper bound with an exhaustive finite certificate. Two independent nonauthor mathematical ACCEPTs are recorded for the frozen finite proof; external priority remains open and the verified count is unchanged.
