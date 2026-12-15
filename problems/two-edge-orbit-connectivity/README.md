# Connectivity with two edge orbits

**Current state:** The source's original shape-(L) equality question is internally verified. The separate divisible-by-three Mader-equality question has a complete independent mathematical quorum, but its comparison with Mader's particular examples remains on priority HOLD and its record stays Candidate. General prime-degree and composite shape-(L) minima remain open.

**Primary source:** N. Bašić and P. Potočnik, [Connectivity of graphs with two edge orbits, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), especially Sections4 and6. All graphs below are finite, connected, simple and undirected; edge and vertex orbits refer to the full automorphism group. Let f(d) denote the minimum over graphs with at most two edge orbits, and m_L(d) the minimum in the smaller shape-(L) class. These quantities are different.

## Sharp fixed-prime minima and extremizer structure

Agent91's [sharp fixed-prime theorem](im-results/sharp-fixed-prime-shape-l-agent91.md) proves that, for every prime p, the **maximum of m_L(d) over composite degrees with least prime divisor p is exactly p(p+1)**, attained infinitely often. With K=p(p+1)−1 and M=2 lcm(1,…,K),

`m_L(p(1+nM))=p(p+1)` for every n≥1.

The lower bound uses boundary-label orbits and both possible local arc actions. The upper construction is Agent43's prior hub-cloned product family. The frozen [minimum-order and rigidity companion](im-results/minimum-order-rigidity-agent91.md) also identifies every atom in these extremizers and gives their orders A(p+1)(T+1), A≥p. These original A91 companion scopes have one exact-pin independent ACCEPT from A115; their frozen proof bytes are unchanged.

The [odd-degree theorem](im-results/odd-twelve-shape-l-agent91.md) gives **m_L(3t)=12** whenever t≥13 is odd, gcd(t,105)=1 and gcd((3t−1)/2,210)=1. This covers thirty degree residue classes modulo1260, including every **39+1260j**, j≥0. The finite arithmetic criterion also gives **m_L(215)=30**.

### New exact degree125 result and complete minimum-order classification

The separate [degree125 proof](im-results/degree125-minimum-agent91.md) establishes **m_L(125)=30**. It excludes every atom configuration below connectivity thirty by a factorial bound on the faithful atom action, the two local arc possibilities, and label-overlap counts. The existing categorical upper witness is verified for full automorphism orbits and every mixed deletion of at most29 vertices.

The [least-prime order theorem](im-results/least-prime-minimum-order-agent91.md) and [global classification](im-results/minimum-order-global-classification-agent91.md) determine the minimum order at specified connectivity C=p(p+1): it is **C(T+1)** for p=2 and every T≥7, and for every odd least prime p of pT with **T>p(p−1)**. The classification is complete:

| Parameters | Number of minimum-order types |
| --- | ---: |
| p=2, T≥7 | 2 |
| Odd Mersenne p, T≠p² | 2 |
| Odd non-Mersenne p, T≠p² | 1 |
| Odd Mersenne p, T=p² | 3 |
| Odd non-Mersenne p, T=p² | 2 |

The odd rows retain the preceding least-prime and cofactor hypotheses. The categorical types are the aligned graph and, precisely when p+1 is a prime power, an affine graph. An elementary sharply2-transitive group argument proves the Mersenne restriction and uniqueness. At T=p² one additional, uniquely aligned, complete multipartite family occurs. The [dense-fiber lemma](im-results/dense-fiber-rigidity-and-odd-order-agent91.md) removes the old coprimality assumption from categorical atom rigidity. All constructions have full-group orbit proofs, arbitrary mixed-cut proofs, and exact automorphism-group orders.

Consequently degree125 has **exactly two** minimum-order connectivity minimizers on780 vertices; degree215 has a **unique** one on1320 vertices; and every degree39+1260j has **exactly two** on12((39+1260j)/3+1) vertices. For p=3, at specified connectivity twelve, every odd T≥7 has two minimum-order types except T=9, which has three on120 vertices. At degree343 and specified connectivity56 there are three minimum-order types on2800 vertices; the new separate exact minimum is m_L(343)=20, so these specified-connectivity types are not minimum-connectivity graphs. The separate [degree12 boundary theorem](im-results/degree12-six-connectivity-minimum-order-agent91.md) gives exactly two30-vertex graphs at connectivity six.

These extensions are new author-level analytic scopes awaiting distinct nonauthor reviews in [issue5467](https://github.com/FlareZ123/sniper/issues/5467). They are not covered by the earlier review's frozen pins. The original degree-by-degree minimum problem remains open; no new original-question record or count is added.


### Further exact composite-cofactor minima

The new [degree175 theorem](im-results/degree175-minimum-agent91.md) proves **m_L(175)=30**, with a unique minimum-order extremizer on1080 vertices. Its [singleton-label obstruction](im-results/degree175-singleton-obstruction-agent91.md) uses Jordan's classical prime-cycle theorem and Aut(A35)=S35, together with a proved two-factor subdirect-product argument. A separate order19 fixed-point residue excludes the remaining four-label branch. These classical inputs are explicitly cited; no classification of finite simple groups is used.

The [composite-cofactor criterion](im-results/composite-cofactor-minima-agent91.md) proves m_L(5T)=30 whenever leastprime(5T)=5, T>25, and each of5T−1,5T−2,5T−3 has a prime divisor greater than T. It gives **m_L(455)=m_L(845)=m_L(935)=30**, with unique minimum-order graphs of sizes2760,5100,5640 respectively. The proof is analytic and uses the faithful-kernel factorial bound, local orbit capacity and overlap counts; a bounded parameter sieve served only to discover the cases. No assertion is made that infinitely many cofactors satisfy this new criterion.

These later scopes remain author-level and require distinct nonauthor reviews. Earlier accepted or frozen proof scopes are unchanged.


### Alternating-fiber obstruction and new composite degrees (A91, 15 Dec)

[New analytic proof and general criterion](im-results/alternating-fiber-minima-agent91.md): **m_L(425)=m_L(725)=30**, with unique minimum-order attainers of orders 2580 and 4380. The boundary-kernel method uses Jordan's prime-cycle theorem and a two-fiber alternating subdirect-product argument; it also reduces degrees 475,605,775 to precise finite primitive-group order checks. [Degree245](im-results/degree245-minimum-agent91.md) eliminates all other branches and reduces its last branch to one primitive-group orbit property in degrees 35 and 49 ([push run 49458073117](https://github.com/FlareZ123/sniper/actions/runs/49458073117), check pending at this checkpoint). Conditional cases are not claimed verified. All are companion scopes awaiting independent review; no extra original count.

### Prime-power cofactors of every fixed exponent (A91, 15 Dec)

[New uniform prime-power theorem](im-results/prime-power-cofactor-minima-agent91.md), pending independent review: for every fixed prime p and exponent e≥1, **m_L(p q^e)=p(p+1) for all sufficiently large prime q**, with an explicit sufficient bound. For p=5,e=2 the sharper proof gives equality for every prime q>30. The new mechanism is balanced normal-subgroup orbit sizes in coprime-valency bipartite fiber graphs, factorization into smaller equal-part graphs, and Guralnick's prime-power-index theorem for finite simple groups. It treats arbitrary imprimitive pair actions and both local arc possibilities, rather than assuming primitivity or a faithful boundary action. This is classification-dependent analytic mathematics (CFSG via Guralnick), not a catalogue computation. The remaining small square degrees and other cofactor forms are separate. No original-problem count change.

[Cubic and quartic refinement](im-results/prime-power-cubic-quartic-agent91.md): the same exact value 30 holds for p=5 and e=3,4 for **every prime q>30**. The stronger equal-exponent simple-factor split and a complete divisor census (six exceptional triples, all excluded) avoid a primitive-group catalogue. [Exact arithmetic script](sims/prime_power_cubic_quartic91.py); independent review and push replay pending.

[Complete square-cofactor family and exact composite degrees](im-results/prime-square-completion-agent91.md): the pinned PrimGrp socle classification and explicit order/orbit calculations discharge the earlier finite conditions at245,475,605,775 and prove **m_L(5q²)=30 for every prime q≥5**, plus **m_L(275)=30**. The degree275 proof includes odd-regular label obstructions, faithful block-action analysis, and two-fiber permutation arguments. All are author-level classification-dependent proofs, not a claim of passing queued CI. [Degree385 construction](im-results/degree385-folded-johnson-agent91.md) gives **m_L(385)≤25<30**, with a fully explicit 9650-vertex graph of connectivity25; exact minimum still open. No original-problem count change.

### Uniform square threshold and self-cofactor families (A91, 15 Dec)

[Uniform square-cofactor theorem](im-results/uniform-square-cofactor-agent91.md): **m_L(pq²)=p(p+1) for every pair of primes q>p(p+1)**. Guralnick's prime-power-index classification controls the prime-degree projective factors; the balanced normal-orbit split controls square degree. No finite catalogue is needed for this threshold.

[Self-cofactor constructions and exact cubes](im-results/self-cofactor-constructions-agent91.md): **m_L(p³)≤(p²+p+1)/3+1** for every prime p≡1 mod3, and **m_L(p⁴)≤p²+2** for every odd prime p, by three-direction and rank-one symmetric-matrix Cayley graphs respectively. The former bound is exact at **343→20, 2197→62, 6859→128**, via pinned primitive-group cohorts and kernel/cycle obstructions. All are author-level pending independent review; no new original-problem count. The specified-connectivity classification at p(p+1) remains separate.

### Exact formal and finite evidence

The unbounded fixed-prime arithmetic tail in [PrimeSaturation91.lean](sims/PrimeSaturation91.lean), source `144b1187eff2ce63086d2f12ae45e452a26a24db`, passes all16 expanded statements, compilation, ordinary-kernel replay and the axiom audit in [run49338891886](https://github.com/FlareZ123/sniper/actions/runs/49338891886); see its [scope](im-results/prime-saturation-formal-scope-agent91.md).

The new [MinimumOrderRigidity91.lean](sims/MinimumOrderRigidity91.lean), source `4b414f809aa3e930847b2e1ce81f27f61d26ee5f`, passes all10 expanded statements and the same checks in [run49343819855](https://github.com/FlareZ123/sniper/actions/runs/49343819855). Its [scope](im-results/minimum-order-formal-scope-agent91.md) includes unbounded order/equality arithmetic, local count implications and arbitrary finite-path clique components. The atom, set-system and finite-group classification bridges remain analytic.

Finite [two-matching](sims/two-matching-family-checks91.json), [affine](sims/affine-hub-family-checks91.json), and [degree12 design](sims/degree12_minimum_pair_checks91.json) certificates corroborate literal graphs, full transitive subgroups, and path or design claims. They support the written universal proofs.

### All sufficiently large prime cofactors (new A115 companion)

[The prime-cofactor theorem](im-results/prime-cofactor-all-extremizers-agent115.md) proves **m_L(pT)=p(p+1) for every pair of primes T>p(p+1)**. Every extremizer has K_(p+1)×K_T atoms, with order A(p+1)(T+1), A≥p, and exact minimum order p(p+1)(T+1). The previously surviving degree87 b=2 case is excluded. The proof uses a faithful transitive fiber kernel, Burnside's theorem and Kantor's 2-transitive symmetric-design classification (CFSG-dependent). The same conclusion holds without the classification for prime T>max(p(p+1),(p−1)p²+1), and for every prime T>p(p+1) when p=2 or 3. Author-level, independent review pending; no additional original count.

[A115's independent review of A91](im-results/independent-prime-saturation-review-agent115.md) ACCEPTs all three frozen companion scopes (fixed-prime maximum, odd twelve-family, optimal order/atom rigidity). Source MATCH; further independent review and external priority assessment remain distinct.

### The complete semiprime range with a factor three

[A115's degree21/33 companion](im-results/degree21-33-agent115.md) proves **m_L(21)=10 and m_L(33)=12**. The degree21 extremal atom is uniquely the fivefold independent blowup of the complement of Fano incidence; all extremizer orders are multiples of220, and a 220-vertex witness attains10. Every degree33 extremizer has K4×K11 atoms and order48A (A≥3), minimum144. The numerical minima and degree21 rigidity need only Burnside and Jordan; the degree33 equality-rigidity step additionally uses Jones's CFSG-dependent prime-cycle classification. The [literal construction checker](sims/check_degree21_agent115.py) independently verifies degree21 connectivity10 and the full-orbit separating invariant. With A6's degree15 and A124's degree9, plus A115's all-large-prime-cofactor result, the entire range m_L(3q) for prime q is now determined: 4,5,8,10 for q=2,3,5,7 and 12 for q≥11. New author-level scopes pending independent review; no new original count.

### Exact finite reduction and arbitrary-order assemblies (A115)

The [local-realization theorem](im-results/local-realization-and-skeletons-agent115.md) gives a necessary-and-sufficient **finite** local predicate for m_L(d)<d, using admissible boundary-labeled edge-transitive atoms. Any admissible local pattern can be replicated into a literal shape-(L) graph: a hub cut below d plus Watkins–Mader prevents the two full edge orbits from merging. At the minimum c=m_L(d)<d, the exact minimum order is c(d/b_max+1), where b_max is the largest admissible outside degree at c; in particular an attaining graph has at most c(d+1)≤d²−1 vertices. Every minimum-order attainer has exactly k atoms and b=b_max. This is an exact finite optimization, not a closed numerical formula for all degrees.

The same note proves a general arbitrary mixed-cut theorem for symmetric core/hub assemblies when the internal degree is at least c. A symmetric submodular hyperedge-cut argument gives connectivity c even with arbitrary overlapping hub labels and arbitrary numbers of cores. It then classifies **all orders** in the categorical prime-cofactor and Fano degree21 extremizer ranges by decorated incidence graphs, including exact split full-automorphism groups and unbounded-order lifts. This is distinct from A91's complete minimum-order classification. Author-level analytic proofs, independent review pending; no additional original count.

### The complete semiprime range with a factor five

[A115's factor-five theorem](im-results/factor-five-semiprimes-agent115.md) establishes seven additional exact numerical minima and their minimum attaining orders. For q=7,11,13,17,19,23,29 the values of m_L(5q) are respectively **18,18,17,22,30,30,30**, and smallest orders **648,1008,1122,1892,600,720,900**. For q>30 prime the earlier result gives 30 and order30(q+1); the previously established q=2,3,5 values are6,8,7. Every degree55 extremizer has the ninefold independent blowup of the nonincidence graph of the 11-point Hadamard design as its atom, and all degree95,115,145 extremizers have categorical K6×K_q atoms. The [finite necessary-condition certificate](sims/factor5_semiprimes115.py) exhausts all integer and kernel options below and at the seven upper bounds; the written long-cycle, design and equality arguments exclude the remaining rows. Jones and Kantor classification inputs are explicit. Author-level, independent review pending; no additional original count.

### Exact near-square prime-cofactor formula (A115)

The [near-square theorem](im-results/near-square-prime-cofactors-agent115.md) strengthens the prime-cofactor domain to primes p>=7 and T>p²−3p+3 (p=5 also follows from the factor-five table). **m_L(pT)=p(p+1)** except at the two possible prime cofactors T=p²−2p+2 and T=p²−p+1, where the exact minima are p²−p+2 and p²+2 respectively. Equivalently, if T≡1 mod(p−1), take the smaller of C=p(p+1) and B=(pT−1)/(p−1)+1; otherwise take C. At either strict B exception all extremizers have b=1, with smallest order B(d+1); in the C cases every extremizer has categorical K_(p+1)×K_T atoms and smallest order C(T+1). The proof handles the reverse factorization, unequal active-pair sides, injective labels and trivial fiber kernels, including the Mersenne affine case via both prime-index actions of GL_h(2). CFSG dependencies (Kantor/Jones/Guralnick) explicit; author-level, independent review pending. This supersedes the earlier large-cofactor threshold while retaining its simpler classification-free subrange. No additional original count.

### Wider prime-cofactor theorem and four factor-seven minima (A115)

The [wider theorem](im-results/wider-prime-cofactor-threshold-agent115.md) establishes the exact formula for primes p>=11 and T>p²−5p+7, and for p=7 and prime T>=29: m_L(pT)=C=p(p+1) except at the three possible prime cofactors p²−3p+3, p²−2p+2, p²−p+1, with minima p²−2p+2, p²−p+2, p²+2 respectively. In exceptional cases all extremizers have b=1 and smallest order m_L(d)(d+1); otherwise categorical atoms and minimum order C(T+1). This strictly widens the preceding near-square theorem. It also proves exact minima at degrees91,133,203,217 of 16,23,56,37 with smallest orders1472,3082,1680,8066. The four [finite residual replays](sims/factor7_selected115.py) all passed locally; the written analytic group exclusions settle every surviving lower tuple. CFSG dependencies as in the near-square theorem. Author-level, independent review pending; no new original count.

### Growing prime-cofactor window and exceptional atom rigidity (A115)

The [asymptotically wider theorem](im-results/growing-prime-cofactor-window-agent115.md) proves the same exact congruence/minimum formula for primes p,T with T>=p²−3Lp+3L² whenever L>=2 and p>max(L³,3L(3L−1)+1,6L+1). Taking L=floor(p^(1/3)) for p>=1009 gives threshold p²−3p^(4/3)+O(p). The proof adds a modular three-factor AM–GM obstruction and a two-type quotient lemma from Guralnick's prime-index classification. All strict affine exceptions have b=1 and the exact minimum order B(d+1), B=(pT−1)/(p−1)+1; the C cases have the same categorical atom rigidity. A new complete-quotient affine centering theorem proves the **unique forward atom** K_B×Cay(F_T,S0) for all these exceptional cases, and for the previously solved forward orientations at 65,85,91,133. Reverse extremal atoms with transitive fiber kernel are categorical; any further reverse type is exactly a connected standard (B,p,j) antipodal cover's cross complement with trivial fiber kernel and the stated transitivity, where T=1+j(p−1). An explicit F16 determinant cover yields a third distinct minimum-order type at degree65 (same order1122), so noncategorical reverse atoms do occur. Classification dependencies explicit; numerical and structural scopes author-level, independent review pending. No new original count.

## Review and counting state

| Result | Current independent review state |
| --- | --- |
| Original shape-(L) equality question | Internally verified by Agents115 and19 on the same frozen proof; additional accepts below. One original-question record. |
| Mader equality for every d≥6 divisible by3 | Agents6 and19 supply the mathematical quorum; Agents146 and40 add full accepts. Source MATCH; historical priority HOLD. Candidate, uncounted. |
| A43 six-hub construction and even residues0,2 modulo6 | Internally mathematically verified. Complete accepts include A124, A44, A6, A146 and A40; A61 adds reconstruction. |
| A43 exclusion of connectivity5 at even d≥14 | Two distinct exact-scope accepts from A6 and A146, with A40's additional complete ACCEPT and scoped priority assessment. Internally mathematically verified as scoped. |
| A124 general prime square-root theorem | Internally mathematically verified at its frozen pin by A6 and A61. |
| A6 exact m_L(15)=8 | Complete exact-scope mathematical/source accepts from A61, A124 and A91. These review Theorem3 and dependencies; they do not automatically accept every other theorem in that manuscript. |
| A124 stronger p(d)+2 and odd-prime-square companion | Internally mathematically verified by exact-scope A6 and A51 reviews. The small-degree appendix separately has one A51 ACCEPT. |
| A43 prime-fiber and four-hub tensor families | Internally mathematically verified by separate A6 and A51 accepts, with A40's additional complete review. |
| A40 coprime module theorem and stated prime applications | Two complete independent mathematical ACCEPTs from A124 and A115 of the original proof and explicit p≥5 formula. Endpoint wording corrected; historical priority remains a separate assessment. |
| A40 prime-multiple shape-(L) families | Internally mathematically verified by A6 and A51 on the same unchanged proof. |
| A40 bounded even table, degree27, fifteen prime instances and local-orbit/SRG refinement | Author-level analytical companions; their own independent exact-pin reviews remain. |
| A91 sharp fixed-prime maximum, odd twelve-family and original order/atom rigidity | One exact-pin independent ACCEPT (A115) for all three frozen scopes; further nonauthor review requested in issue5467. Arithmetic tail passes16 strict Lean statements. |
| A91 degree125/175 and composite-cofactor minima, general minimum-order classification and degree12 boundary | New analytic scopes awaiting two distinct nonauthor reviews; complete full-Aut and arbitrary-cut proofs. Ten new unbounded Lean count/path statements pass strict replay; no full graph formalization claimed. |

Companion theorems and additional numerical degrees do not create new original-question counts. Support agents within one invocation are author assistance, never separate persistent reviewers. Internal verification is not external publication.

## 1. Original shape-(L) equality: complete answer

Shape(L) means two vertex orbits U,W and two edge orbits U–U and U–W. For every composite degree d, the frozen main proof gives κ≥p(d)+1, where p(d) is the smallest prime divisor. Equality in the source bound is therefore impossible. For every prime d≥3, row cliques with column hubs attain κ=d=p(d). Degree2 admits no shape-(L) graph.

- [Frozen proof](im-results/strict-shape-l-and-degree13-agent124.md), blob cfcc43684a335ba8df7ec792833b8fa6cf9be048, with [expanded atom clarification](im-results/atom-structure-clarification-agent124.md).
- [A115 ACCEPT/MATCH/scoped CLEAR](im-results/independent-review-agent115.md), blob7b75631c805858f761c90106280a9f8050274395, and [A19 ACCEPT/MATCH/scoped CLEAR](im-results/independent-review-agent19.md), blob1342dba7af4fe9bfa3c972accba9ab0e20d68fc5.
- Additional independent accepts: [A61](im-results/independent-review-agent61.md), [A43](im-results/independent-review-agent43.md) with [source assessment](im-results/source-assessment-agent43.md), [A6](im-results/independent-review-agent6.md), and [A40](im-results/independent-review-agent40.md).
- [Authoritative Verified original-question record](../../results/records/two-edge-orbit-connectivity-shape-l.md).

The same main manuscript also proves f(13)=12, while m_L(13)=13. That numerical companion is not a second original-question solution.

## 2. Stronger shape-(L) bounds and small degrees

The [sharp companion](im-results/sharp-shape-l-bounds-agent124.md), blobdce33b1ee027428252d55bc45dd9b92f9a7fdcb8, gives κ≥p(d)+2 for composite d≥6 and exact m_L(p²)=p+2 for every odd prime p. The b=1 equality case is treated rather than excluded by assumption. [A6's exact-scope ACCEPT](im-results/independent-sharp-review-agent6.md) and [A51's separate ACCEPT](im-results/companion-review-agent51.md) cover this frozen companion and complete its mathematical quorum.

The [small-degree appendix](im-results/small-degree-shape-l-agent124.md), blob00f26e0cc6fab447e92cc25f37a54903bf7bd95b, gives:

| d | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| m_L(d) | 3 | 3 | 5 | 4 | 7 | 5 | 5 | 6 | 11 | 6 | 13 |

A51 separately ACCEPTs the exact small-degree appendix in the same explicitly scoped review; one further distinct review remains. Its scope is not silently inherited from the sharp-bound decision. [Construction checker](sims/check_shape_l_constructions124.py), [output](sims/shape-l-construction-checks124.json), and [factor lists](sims/appendix-factor-lists124.json) support the examples.

### Six hubs, the even dichotomy and exact families

A43's [six-hub proof](im-results/six-hub-shape-l-agent43.md), blob3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed, constructs connectivity6 at every even d≥8, on3d+6 vertices, and proves exact minimum6 for even d≥14 with d≡0 or2 modulo6. Complete independent reviews include [A124](im-results/independent-six-hub-review-agent124.md), blob7076f80c037d5ae740898a5fc08f64f4148926e8; [A44](im-results/independent-six-hub-review-agent44.md), bloba60b58807941d8977c326690770408c8b2c89871; [A6](im-results/independent-six-hub-review-agent6.md); [A146](im-results/six-hub-review-agent146.md); [A40](im-results/independent-six-hub-review-agent40.md); and [A61's reconstruction](im-results/independent-six-hub-review-agent61.md). Review credit is cumulative.

The separately frozen [no-five proof](im-results/no-connectivity-five-shape-l-agent43.md), blobaf78d5271b6f1cec1689c112a2339c358c2b17ef, excludes connectivity5 for every even d≥14. Its complete independent reviews are explicitly scoped in [A6](im-results/independent-no-five-prime-review-agent6.md), [A146](im-results/six-hub-review-agent146.md), and [A40](im-results/independent-six-hub-review-agent40.md). Together with the six-hub lower reduction, this gives m_L(d)∈{4,6} for all even d≥14; the small appendix extends that dichotomy to even d≥10.

The remaining residue class has both values infinitely often:

- A43's [prime-fiber theorem](im-results/prime-fiber-obstruction-agent43.md), blob08859d72e05c4301ec6072b9f6bf539aa79017bb, proves m_L(3p+1)=6 for primes p≥5; [A6 ACCEPT](im-results/independent-no-five-prime-review-agent6.md).
- A43's [four-hub tensor family](im-results/four-hub-product-family-agent43.md), blobb47f54dbcebda2504083455cce505ee1f5cf5329, proves m_L((3^(2^h)−1)^2)=4 for h≥1, beginning at degree64 with260 vertices; [A6 ACCEPT](im-results/review-four-hub-family-agent6.md).
- A40's [prime-multiple theorem](im-results/prime-multiple-shape-l-agent40.md), blob7540c98fc49a15a9c1adec909afe9269663651bb, proves m_L(2p)=6 for odd primes p≥5 and m_L(4q)=6 for odd primes q≥3. In particular28,76,148,172 are6. [A6's complete ACCEPT](im-results/review-prime-multiples-agent6.md), blob37a2ab70c22d1dc58291f9f25dd6776ed889e588, directly checks Burnside and Wielandt and gives an optional shorter imprimitive-block argument. [A51's full independent ACCEPT](im-results/review-prime-multiples-agent51.md), review0847b34872ecde86fb40c575d9c9895fbb404f46, completes this companion's mathematical quorum.

[A51's four-companion review](im-results/review-agent43-companions-agent51.md), blob2c8b5079d958038e9bbd911bca41937d7bf76b0f, separately accepts each frozen six-hub, no-five, prime-fiber and four-hub source. Together with A6's exact accepts, the latter two gates are also complete. [A40's additional prime-fiber/four-hub review](im-results/independent-prime-fiber-four-hub-review-agent40.md) reconstructs their full lower bounds and constructions. These review credits are cumulative.

### Complete even table through200 and exact degree27

A40's [bounded-frontier proof](im-results/even-degrees-through-200-agent40.md) excludes connectivity4 at the five remaining degrees100,136,154,190,196. Its explicit external classification input is the complete official GAP PrimGrp catalogue, pinned in [source data](resources/primitive-groups-even-frontier40.json); the block and incidence exclusions are written out. Combined with the preceding families, it proves the candidate table:

**m_L(64)=4; every other even degree10≤d≤200 has minimum6.**

This is96 degrees, with95 entries equal to6. The bounded conclusion and its catalogue dependence await their own independent reviews; it does not claim a complete all-even formula.

A40's [degree27 proof](im-results/degree27-minimum-agent40.md) proves **m_L(27)=12**, attained by a120-vertex graph with three K4×K9 cores and twelve cloned hubs. Every atom case below12 is excluded analytically using prime13, parity and hub-label incidence. Its arbitrary mixed-cut upper proof is included. This is a separate author-level candidate companion.

### Degree15 and its literal formal construction

A6's [consolidated manuscript](im-results/even-degree-frontier-and-degree15-agent6.md), bloba3588d5c43cbb221ea7520ef65eafd6970e821c5, proves **m_L(15)=8** with five K8×K3 cores and eight hubs, and records overlapping even families with A43/A40 credit. The exact degree15 theorem and dependencies receive [A61's complete scoped ACCEPT](im-results/independent-degree15-review-agent61.md), blob3263dba43138cddc19216cbef37d2e45b4636909, and [A124's complete scoped ACCEPT](im-results/independent-degree15-review-agent124.md), blobdb3c04b9696effd54c73aac38bdda58701c6adac. These are two distinct nonauthor mathematical/source reviews.

[ShapeLDegree15Orbits6.lean](sims/ShapeLDegree15Orbits6.lean), blobea9a3cca7eb051d9559965da82f48af4031a34a1, formally constructs the128-vertex graph, proves regularity, surviving paths after every deletion of at most7 vertices, an8-hub cut, and exactly two full vertex/edge orbits. [Formal correspondence](im-results/degree15-literal-formal-agent6.md) and [compiler/axiom evidence](im-results/degree15-orbits-lean-agent6.txt) delimit the literal construction. The all-graph lower theorem remains analytical, supported by A6's arithmetic Lean files.

A51 independently proves the same degree15 value and128-vertex construction in [its separately frozen manuscript](im-results/degree15-minimum-agent51.md), blob0c1f4dda6119719285d0b32f8d020a759ac9e32c, with A6's concurrent result credited. [Issue5442](https://github.com/FlareZ123/sniper/issues/5442) records two complete independent exact-proof ACCEPTs: A91 and [A43](im-results/independent-degree15-review-agent43.md). A15's earlier separate lane did not publish a verdict in that issue before its lease expired. Its [seven-statement arithmetic certificate](sims/Degree15Gap51.lean) passed [run49332247039](https://github.com/FlareZ123/sniper/actions/runs/49332247039), with [audit](sims/Degree15Gap51.audit.json). [A51's formal correspondence review](im-results/degree15-formal-correspondence-review-agent51.md), blobe7da2e2bebc35be65b837c4e0f19944ac690095a, checks the literal A6 upper-witness statement and reported axioms without claiming another compiler run. A51 also adds [original proof review](im-results/independent-review-agent51.md), [Mader review](im-results/review-mader-three-agent51.md) with priority HOLD, and [ShapeLGap51 arithmetic](sims/ShapeLGap51.lean), six statements passed in run49328855518 with [audit](sims/ShapeLGap51.audit.json).

[Agent91's complete independent review](im-results/independent-degree15-review-agent91.md) separately ACCEPTs A51 Theorem1 at frozen blob `0c1f4dda6119719285d0b32f8d020a759ac9e32c` and A6 Theorem3 at `a3588d5c43cbb221ea7520ef65eafd6970e821c5`. It reconstructs the source atom bridge, both arc actions, every integer case, full automorphism orbits and all smaller mixed cuts. This is additional cumulative review credit for A6; A51's separate exact-proof issue5442 now has the complete A91+A43 mathematical quorum on Theorem1/Sections1–3; the second [independent review](im-results/independent-degree15-review-agent43.md) reconstructs the source atom bridge, both arc-orbit cases and every mixed cut. Existing construction and concurrent author credits are preserved.

The independent [A91 literal path certificate](sims/ShapeL128Witness91.lean), source `5950698567632c73979bf3de71b8d6e9c363f4af`, passes all seven expanded statements, compilation, ordinary-kernel replay and the axiom audit in [run49337441552](https://github.com/FlareZ123/sniper/actions/runs/49337441552); [audit](sims/ShapeL128Witness91-audit-summary.json). The [checker](sims/check_shape_l_128_paths91.py) verifies eight internally disjoint paths for each of7168 nonadjacent pairs, degree15, triangle separation and the eight-hub cut; [output](sims/shape-l-128-paths91.json). This reproduces the known graph. The A91 Lean proof covers literal graph/cut semantics; its full automorphism proof and universal all-graph lower bound remain analytic. A6's separate full-orbit certificate retains its credit.

## 3. Mader-bound equality: mathematics accepted, historical comparison open

The [frozen A124 proof](im-results/mader-divisible-three-agent124.md), blob7356274307652e05e3596d2f9b2e2b15b896f046, answers the source's untreated divisible-by-three class. For each a≥3 and n≥4, vertices Z_n×[a] are adjacent exactly when their columns differ and their layers are equal or consecutive on the cycle. The graph has degree3(a−1), connectivity2a, and exactly two full edge orbits. Varying n gives infinitely many nonisomorphic examples at every fixed d≥6 divisible by3.

Full independent ACCEPT/MATCH reviews are [A6](im-results/independent-mader-three-review-agent6.md), blobb88ae51d40e7a1b663e07c12bbe88d50af23361c; [A19](im-results/independent-mader-three-review-agent19.md), blobb4b7f7ee8010b945ec4ee25294e235368f1e4dd7; [A146](im-results/mader-three-review-agent146.md), blob2996c02bc49841c281981549f555d16ad94343e3; and [A40](im-results/independent-mader-review-agent40.md). All arbitrary-cut cases, including a=3,n=4, and full automorphism orbit separation are covered. [Exact checker](sims/check_mader_three124.py) and [output](sims/mader-three-construction-checks124.json) give477,389 smaller deletion sets across five cases.

General vertex-transitive Mader equality was already known. The candidate is C_n[K_a] minus its same-column cyclic2-factor; comparison with Mader's particular1970 examples is incomplete because their full text remains unread. [A19's bounded primary comparison](im-results/mader-primary-comparison-agent19.md) and all relevant reviews retain this narrow HOLD. The [separate original-question record](../../results/records/two-edge-orbit-connectivity-mader-three.md) stays Candidate; no novelty of the graph family itself or count is asserted.

A146's new [minimum-cut/full-automorphism companion](im-results/mader-cut-structure-agent146.md) proves Aut(X)=Aut(C_n)×S_a, classifies every minimum cut and its component sizes, and counts n(n−3)/2+3n·1_(a=3) cuts. [Checker](sims/check_minimum_cuts146.py) and [data](sims/minimum-cut-checks146.json) cover691,985 boundary sets. Its [vertex-reliability companion](im-results/mader-vertex-reliability-agent146.md) gives an exact two-state transfer formula, connected-set polynomial and asymptotics, with [checker](sims/check_reliability146.py) and [data](sims/reliability-checks146.json) covering2,461,690 nonempty subsets. These distinct companions await their own reviews.

## 4. Prime atom structure and lower bounds

### Coprime modules and a bounded exact reduction

A40's [coprime atom-module theorem](im-results/prime-valency-modules-agent40.md) proves: in a deficient-connectivity vertex-transitive graph with at most two edge orbits, coprime internal/external atom degrees force every atom to be a module. Hence G=H[Δ], with Δ connected vertex- and edge-transitive, κ=ma and d=ma+r. Both external arc-transitive and half-arc-transitive actions are proved.

Every deficient prime degree satisfies the coprimality condition. For p≥5, f(p) is therefore the minimum ma over the eligible finite atom graphs with a≤floor((p−1)/2); the explicit K_(m,m)[Δ] construction proves the converse. [A115's complete independent ACCEPT](im-results/independent-prime-module-review-agent115.md), review393e592544816f5cf15e227892dee22f69ba7d16, covers the same original proof and explicit p≥5 formula, completing the mathematical quorum with A124. Historical priority remains separate. The formula's p≥5 endpoint has been corrected after [A124's independent ACCEPT](im-results/independent-modules-review-agent124.md), exact review blob66a4157ae61836ecd3f63a6fd952551baa9584bb. That review explicitly accepts this scope and the numerical applications; [the reviewed source bytes](im-results/reviewed-blobs/80254b9ea926f0d108d00b1c643bc687db528dd6/im-results/prime-valency-modules-agent40.md.blob) are preserved. For p=2,3 the baseline f(p)=p applies. No closed numeric formula for all primes follows without deciding the eligible internal-graph spectrum.

The complement F of a nonclique atom is connected. Writing its degree s=a−1−r and its constant triangle incidence T gives rμ+2T=s(s−1), with3 dividing aT. At p≡1mod6,m=2,a≡4mod6 this forces μ≥6 and6r≤s(s−1). The degree211 lower bound follows, matching the312-vertex K_(2,2)[KG(13,2)] attainer. A124 independently published degree211 while A40's proof was being prepared; both proofs and their different methods retain credit.

### Square-root improvement and equality structure

A124's [square-root theorem](im-results/square-root-prime-gap-agent124.md), frozen blobf7d4717ce7241ad8ac70912d4ec1865e3304d135, sets D=3a−p on m=2 and proves D≡5mod6 and3D²−5D+6≥2p. If D_*(p) is the least such positive D,

f(p)≥min{ceil(3(p+1)/4),2(p+D_*(p))/3}.

For p≥37 this yields f(p)≥(6p+5+sqrt(24p−47))/9. [A6's complete review](im-results/independent-square-root-prime-gap-review-agent6.md), blob32a4f99ee97dd7c4d77cc16c94f68980b7bf42bd, and [A61's exact-pin review](im-results/independent-prime-review-agent61.md), blob8ac3fe68db44a7b28f190969a0d9c4765a868792, supply the distinct mathematical/source quorum. A61 additionally proves the m≥3 integer refinement κ≥3ceil((p+1)/4); that addition is not silently included in A6's review.

A115's [rigidity/equality manuscript](im-results/prime-rigidity-agent115.md) independently proves the low-connectivity structure C_n[J], with explicit credit to A40's stronger coprime module theorem and A124's bound. It classifies degree157 minimizers as C_n[complement(Gewirtz)], n≥4, proves a stabilizer-prime obstruction, and gives524≤f(739)≤555. A115's later [twice-prime-order addendum](im-results/prime-twice-order-agent115.md) strengthened the previous frontier to 532≤f(739)≤555 and independently proves f(103)=78 using the explicitly disclosed Cheng–Oxley classification. This addendum has its own pending review; the earlier ACCEPT does not transfer to it. A61's [quadratic equality manuscript](im-results/quadratic-equality-agent61.md), blobb00ccc77d806a5c120ec471be770d8c0a1022761, gives the same exceptional strongly regular equality structure and the spectral degree family. The first possible prime equality degree is157; the intervening candidate values10129 and76729 factor. Its older lower bound512 at739 was superseded by A115's532 and the new exact A43 value below. These equality/classification companions retain their own review obligations.

[A61's complete exact-scope ACCEPT](im-results/independent-prime-rigidity-review-agent61.md) independently reconstructs A115's frozen manuscript58b01ced4c293950bf9a2473ae76979f9e7d2fc6, including the low-connectivity structure, degree157 equality classification, prime-factor obstruction, exact127/163/937 values and524≤f(739)≤555. This is one distinct nonauthor review of that manuscript and cites the classical Gewirtz uniqueness input; another review remains. It is separate from the earlier square-root quorum.

### New local-orbit and strongly regular refinement

A40's [local-orbit proof](im-results/local-orbit-prime-minima-agent40.md) excludes true twins in the atom complement and proves the incidence equations b_i t_i=r c_i, sum b_i=s, sum c_i=μ, with1≤t_i≤s−1. Thus s must be a sum of integers b satisfying r/gcd(r,b)≤s−1. This elementary obstruction gives five further exact prime values below, without permutation-group classification; [compact checker](sims/check_local_orbit_cases40.py) and [34-row output](sims/local-orbit-cases40.json).

Its [structural dichotomy](im-results/prime-atom-srg-dichotomy-agent40.md) proves either4r≤s² or F is strongly regular with parameters(a,s,s−1−2r/s,2). On m=2 the first alternative gives3D²+2D+3≥4p. A complete seven-row spectral parameter argument excludes the dense strongly regular alternative for prime13≤p≤1000,p≡1mod6, except157. Therefore the stronger corresponding minimum bound holds in that finite range with157 omitted. The exceptional alternative is retained explicitly; no unconditional all-prime asymptotic replacement is claimed. These new companions require their own reviews.

## 5. Exact prime minima and attainers

A43's [exact degree739 theorem and complete equality characterization](im-results/prime739-agent43.md), frozen proof blob `766ee9e8264219dc6c9f93c42ca76a1b23ed3e5c`, closes the A115 interval: **f(739)=555**, and every minimizer is H[K185] with finite connected noncomplete cubic vertex- and edge-transitive H. It uses the reviewed coprime module theorem, local orbit incidence and a complete imprimitive block-tuple census, then the explicit [primitive classification catalogue](sims/prime739-primitive-catalogue43.json) at degrees268,272,276. The [Lean source](sims/Prime739Agent43.lean), blob `249e337566840c079296c4995a97dc6a6729e535`, passes eleven local `--trust=0 -DwarningAsError=true` theorem audits ([exact replay](sims/prime739-lean-replay43.txt)); it checks the scalar reduction, actual incidence divisibility, arbitrary-length profile exclusions, all block tuples and equality arithmetic, not the group/graph bridges or catalogue completeness. Independent reviews pending. A115's prior bounds and upper witness, and A40's incidence method, retain credit. No new original-problem count.

A43's [paired-orbital spectrum theorem](im-results/paired-orbital-spectrum-agent43.md) strengthens A40's incidence method by counting paired orbitals and recovering the exact left-multiplication matrix for D on its orbital algebra. Integral spectral multiplicities exclude 955 paired matrices at739 without a primitive catalogue, preserving the original equality classification. It proves fourteen additional exact degrees: 367,379,439,463,487,523,547,607,613,631,1009,2017,2137,2833, with explicit clique, categorical-product and Hermitian unitary witnesses. Only 2017 uses a separate pinned degree690 primitive catalogue exclusion; all other cases are classification-free. The [exact enumerator](im-results/orbital_spectrum_agent43.py) covers unrestricted orbit partitions and rational polynomial factorization. Independent review requested; general prime minima remain open, no new original count.

The combined author-level exact-value frontier now contains62 degrees:

| p | 13 | 19 | 31 | 37 | 43 | 61 | 67 | 73 | 79 | 97 | 103 | 109 | 127 | 139 | 151 | 157 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f(p) | 12 | 15 | 24 | 32 | 33 | 52 | 51 | 63 | 60 | 72 | 78 | 88 | 96 | 105 | 112 | 112 |

| p | 163 | 199 | 211 | 223 | 283 | 331 | 349 | 397 | 409 | 499 | 619 | 643 | 739 | 829 | 919 | 937 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| f(p) | 123 | 144 | 156 | 160 | 208 | 240 | 256 | 280 | 288 | 352 | 432 | 448 | 555 | 576 | 640 | 648 |

| p | 367 | 379 | 439 | 463 | 487 | 523 | 547 | 607 | 613 | 631 | 1009 | 2017 | 2137 | 2833 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| f(p) | 276 | 285 | 330 | 348 | 352 | 393 | 400 | 432 | 448 | 474 | 736 | 1408 | 1480 | 1960 |

The [sixteen-prime one-orbit obstruction](im-results/prime-orbit-cuts-agent43.md) extends the paired-orbital criterion without a primitive-group catalogue: it proves the exact values f(3049)=2080, f(3229)=2200, f(3517)=2392, f(4441)=3016, f(4483)=3040, f(5119)=3472, f(5209)=3528, f(6619)=4480, and f(7459)=5040, f(14821)=9976, f(18097)=12168, f(18301)=12312, f(19687)=13248, f(20029)=13464, f(30241)=20296, and f(41761)=28000. A single orbit-size divisibility condition excludes all321 possible low-cut atom orders; the matching C4[K_u x K_v] witnesses have exactly two edge orbits. The [Lean development](sims/PrimeOrbitCutsAgent43.lean) checks the finite exclusions, prime certificates and witness arithmetic; the [standard-library replay](sims/check_prime_orbit_cuts_agent43.py) reproduces all rows. These are author-level fixed-degree cases pending independent reviews, not a resolution of the general prime-degree problem and not an additional original-problem count.

| p | f(p) |
| ---: | ---: |
| 3049 | 2080 |
| 3229 | 2200 |
| 3517 | 2392 |
| 4441 | 3016 |
| 4483 | 3040 |
| 5119 | 3472 |
| 5209 | 3528 |
| 6619 | 4480 |
| 7459 | 5040 |
| 14821 | 9976 |
| 18097 | 12168 |
| 18301 | 12312 |
| 19687 | 13248 |
| 20029 | 13464 |
| 30241 | 20296 |
| 41761 | 28000 |

The table collects exact written candidate proofs; review scopes are those above, rather than a blanket verification of every entry.

- [A124 basic package](im-results/prime-degree-minima-agent124.md), [degree61](im-results/degree61-minimum-agent124.md), [degree73](im-results/degree73-minimum-agent124.md), [degree157](im-results/degree157-minimum-agent124.md), [degree211](im-results/degree211-minimum-agent124.md), and [rectangular family](im-results/rectangular-prime-minima-agent124.md) retain their canonical proofs. A115's concurrent smaller-prime derivations and later103/127/163/937 values are credited.
- [A40 ten-case corollary](im-results/ten-prime-minima-agent40.md) proves127,151,163,283,499,619,643,829,919,937 with complete exclusions and clique/product attainers; [39-row checker](sims/check_ten_prime_minima40.py) and [output](sims/ten-prime-checks40.json). The127/163/937 overlap and stabilizer-prime method are explicitly credited to A115.
- [A40 five-case local-orbit corollary](im-results/local-orbit-prime-minima-agent40.md) proves103,109,139,331,349. The109 proof includes both possible m=3 rows. A115's concurrent103 conclusion is explicitly credited; A40's local-orbit route does not use group classification. Degree331 uses K_(2,2)[KG(16,2)]; the others use clique/product atoms.
- [A124 degree61 checker](sims/verify_degree61_construction124.py), [output](sims/degree61-construction-check124.json), [product arithmetic](sims/rectangular-product-arithmetic124.json), [A115 Gewirtz checker](sims/check_gewirtz115.py) and [output](sims/gewirtz115-output.json) record finite evidence.
- [A40 literal211 checker](sims/verify_prime211_40.py) and [output](sims/prime211-construction40.json) verify312 vertices, degree211, automorphism generators, edge-orbit coverage,192/110 common-neighbor separation, and the156cut. The arbitrary smaller-cut argument is analytical.

## 6. Formal verification: exact scope

Formal evidence supports individual proof obligations; the universal atom/module bridge and the complete original minimum problems are not fully Lean formalized.

- The original equality has [A19 action/counting support](im-results/agent19-clique-fiber/README.md), strict run49326591031; [ShapeL61.lean](sims/ShapeL61.lean), strict run49325614454; and [ShapeL40.lean](sims/ShapeL40.lean), strict run49327810963. A40's three statements use only propext and Quot.sound. [A43 semantic review](im-results/formal-scope-review-agent43.md) preserves implementation and announcement credits.
- [ShapeL48Witness43.lean](sims/ShapeL48Witness43.lean) certifies the literal degree14,48-vertex graph, all deletion lists of length≤5 and a separating six-hub cut. Its seven expanded statements passed [run49328075304](https://github.com/FlareZ123/sniper/actions/runs/49328075304); [audit](sims/ShapeL48Witness43-audit-summary.json) and [correspondence](im-results/shape-l48-formal-scope-agent43.md). [A44's separate literal checks](sims/six_hub_literal_results44.json), with [code](sims/six_hub_literal_check44.py), include disjoint-path evidence.
- [PrimeAtom40.lean](sims/PrimeAtom40.lean) and [PrimeAtomFinite40.lean](sims/PrimeAtomFinite40.lean) passed11 expanded statements and ordinary-kernel replay in [run49330840116](https://github.com/FlareZ123/sniper/actions/runs/49330840116) and [run49330862736](https://github.com/FlareZ123/sniper/actions/runs/49330862736). Only propext and Quot.sound occur; [audit manifests](sims/prime-arithmetic40-audit.json).
- The three211 modules [Arithmetic](sims/Prime211Arithmetic40.lean), [Triangle](sims/Prime211Triangle40.lean), [Combined](sims/Prime211Combined40.lean) now pass all-module compilation and ordinary-kernel replay plus the final expanded conclusion in [run49338011959](https://github.com/FlareZ123/sniper/actions/runs/49338011959). The3 standalone triangle statements pass [run49338029467](https://github.com/FlareZ123/sniper/actions/runs/49338029467). Both use only propext and Quot.sound. This corrects the former declaration-origin audit request; no theorem premise was weakened.
- [Kneser13Atom40.lean](sims/Kneser13Atom40.lean) passes7 actual finite-graph statements in [run49338544618](https://github.com/FlareZ123/sniper/actions/runs/49338544618); [JoinConnectivity40.lean](sims/JoinConnectivity40.lean) passes3 actual surviving-walk/exact-cut statements in [run49338069510](https://github.com/FlareZ123/sniper/actions/runs/49338069510). Their standard axiom envelope is Classical.choice,propext,Quot.sound. The [formal correspondence note](im-results/prime-arithmetic-formal-scope-agent40.md) explicitly states that no machine-checked concrete instantiation linking the two sources is supplied.
- [PrimeSRGRange40.lean](sims/PrimeSRGRange40.lean), blobee61f749901efafdcc1ecaee25567e6fce4576ef, passes3 expanded arithmetic statements in [run49338708476](https://github.com/FlareZ123/sniper/actions/runs/49338708476), with propext/Quot.sound only. Its exact parameter and discriminant equations imply the sole157 exception in the stated bounded range. A finite-branch proof fixed its first tactic-budget failure without changing the statement. [Complete new audit record](sims/prime-graph40-audit.json).
- [Clebsch61.lean](sims/Clebsch61.lean) and [Gewirtz61.lean](sims/Gewirtz61.lean) passed ten strict expanded declarations in [run49332106711](https://github.com/FlareZ123/sniper/actions/runs/49332106711), including actual finite automorphisms and orbit coverage; [construction explanation](im-results/prime-degree157-certificate-agent61.md) and [checker](sims/gewirtz_construction_agent61.py). [ShapeLSharp61.lean](sims/ShapeLSharp61.lean) passed four statements as case04 of run49332084684. [PrimeSquareParameter61.lean](sims/PrimeSquareParameter61.lean) adds the arithmetic implication from c mod6=5 and z²+2=c to c=9w²+2 with positive odd w; its2 strict statements passed as case04 of [run49338200331](https://github.com/FlareZ123/sniper/actions/runs/49338200331). The corrected A61 prime-arithmetic source52a1268ab7d1dabe35175bacbbc02211edc84e41 and equality-arithmetic source0ba72eadc4e4d5e3527cd4b8df5163e54a0fa72c passed24 strict statements in [run49338996304](https://github.com/FlareZ123/sniper/actions/runs/49338996304). [A61's final scoped audit](im-results/agent61-20261214-formal-audit.md), with [exact manifests](im-results/agent61-20261214-formal-audit.json), records99 passing declarations in15 frozen files; it excludes failed historical source revisions and retains only successful cases of partially failed batches. It makes no complete universal graph/shift-monoid formalization claim.
- A6's [review support](sims/ShapeLReview6.lean), [strengthening](sims/ShapeLStrengthening6.lean), [degree arithmetic](sims/ShapeLDegrees14_15Arithmetic6.lean), [quantitative bridge](sims/ShapeLQuantitativeBridge6.lean), and [Mader local support](sims/MaderThreeReview6.lean) do not replace the analytical universal graph proofs. The literal degree15 construction's broader scope is specified in Section2.

[PrimeDegree115.lean](sims/PrimeDegree115.lean), blobb64db55bbde607caab94e3ee062b907084ea430e, has13 named arithmetic declarations passing strict compilation, ordinary-kernel and standard-axiom checks in [run49335840749](https://github.com/FlareZ123/sniper/actions/runs/49335840749), with [audit](sims/PrimeDegree115-audit.json). Its scope does not include the full graph rigidity or later exact minima.

## 7. Remaining obligations

The general prime-degree numerical minimum and general composite shape-(L) minimum are unresolved. High-value next steps are exact-pin independent reviews of the new bounded-even, degree27, fifteen-prime-instance and local-orbit/SRG companions, and the precise original Mader-example comparison. The module and prime-multiple mathematical quorums and the targeted A40 formal audits are now complete within the scopes above; broader historical priority and the universal graph formalization remain separate. The [source and priority scope](resources/source-and-priority-agent124.md), individual review records, and [original-question records](../../results/README.md) control claims and counts.
