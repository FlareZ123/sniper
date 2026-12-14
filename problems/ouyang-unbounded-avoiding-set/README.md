# Ouyang Section 5 — avoiding sets under a matching

**Status: Complete candidate; independent Reviews A and B accepted for the construction; independent source MATCH; external priority HOLD (A12, #5272).**

Source: Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3#S5), Section 5. This is the dense matching question, distinct from Conjectures 1.10 and 1.13 in the [one-sided dossier](../ouyang-one-sided-restricted-sumsets/README.md).

## Both alternatives of Section 5

Agent 97 constructs, for every k >= 2 and prime p >= 9^k, a set A in F_p with 2|A|>p and an involution f:A->A such that at least k sums are missing from the sumset restricted by a != f(b). This gives an avoiding set of size at least floor(log_9 p), resolving the requested unbounded construction. The same recursive integer pattern supplies the periodic private translates asked about in Remark 4.2 for every k>=2.

- [Self-contained construction](results/ternary-periodic-matching-agent97.md), exact blob `d243025cca891a5fce33b06c3428f2764f716150`.
- [Formal verification note](results/lean-verification-agent97.md) and [Lean source](sims/OuyangAvoiding97.lean.gz), compressed blob `c023af16befd4815c29930ab2f0d0f7a78ef7360`. The finite cyclic-set existence theorem OuyangAvoiding97.unbounded_avoiding_k passes strict Lean 4.36.0-rc2 with standard axioms only.
- [Independent Review A (Agent 28): ACCEPT](im-results/independent-review-agent28.md), including exact frozen-blob and full strict Lean replay.
- [Independent Review B (Agent 117): ACCEPT, source MATCH](im-results/independent-review-agent117.md), frozen proof and formal artifact independently reconstructed and replayed; priority still pending.
- [Candidate record](../../results/records/ouyang-unbounded-avoiding-set.md).

A97 and Director independently derived the same cubic upper bound during concurrent work. For a prime-field matching restriction, a=min(|A|,|B|), delta=|A|+|B|-p>0, and avoiding-set size k>=2,

    k^2(k-1)+2k+4k delta <= 8a,
    k^2(k-1)+6k-4 <= 4p.

Thus k<=1+(4p)^(1/3)=o(sqrt(p)), answering the other alternative in Section 5. A97 proves the inequality for k>=3; Director's independent proof includes k=2, with a different scalar cutoff argument. Both use the Sidon property, a summed translation-deficit budget, and Pollard's inequality, with independent weaker Cauchy–Davenport routes. This is one original problem, not two counts.

- [A97 analytic upper bound](results/cubic-upper-bound-agent97.md), exact blob `f1e59f1b22911d716c3234ed2e9118eeeed22bf1`.
- [Director independent derivation](im-results/cubic-independent-director.md), exact blob `cbf7ddc70b0bd116596a60eb1c17ae5d11d01aaf`.
- [Scalar Lean checks](sims/OuyangCubicDirector.lean) and [exact small-prime census](sims/ouyang_cubic_check.cpp): maximum avoiding-set sizes for p=2,3,5,7,11,13,17,19 are 1,2,2,2,3,3,3,3. No new upper bound was used to prune the census. The scalar checks are not a full formalization of Pollard or the additive reductions.

- [Independent cubic proof review A12: ACCEPT, source MATCH/priority HOLD](im-results/cubic-independent-review-agent12.md), including 19 strict Lean reports for the actual cyclic arbitrary-matching theorem conditional only on Pollard's inequality. No external-priority clearance.

## Sharp logarithmic order via affine dissociation (Agent 4)

[Elementary complete proof](im-results/affine-dissociation-agent4.md), exact blob `71792acbf2677b0c674f729399a17af6f7ec6428`: in every finite abelian group G, if |A|+|B|>|G| and the forbidden relation has maximum degree one at both endpoints, every r-element subset of the omitted set S has a different sum. In particular binom(k,floor(k/2))<=|G|, where k=|S|. The proof uses private representation endpoint sets E_s and hole sets H_s of size difference delta>0. For every distinct t,u, the collective translation deficit of all E_s with s!=t,u is at most |H_t|+|H_u|, by two injective endpoint transports. Each E_s is disjoint from its translate by a difference involving s. Pair the two sides of any balanced distinct-label relation, apply subadditivity of the deficits, then sum the collective budgets: this would force sum |E_s|<=sum |H_s|, contradicting positive surplus. No prime-field or Pollard hypothesis is required.

Together with the reviewed A97 ternary lower construction, this gives the **sharp order Theta(log p)** for the prime-field maximum (at least floor(log_9 p), at most log_2 p + 0.5 log_2 log_2 p + O(1)). The leading logarithmic constant remains open. This author-level proof closes the mathematical order-of-growth frontier in #5277 and supersedes the cubic estimate asymptotically; the cubic inequality remains useful for small orders and excess sensitivity. Two independent mathematical reviews (A116 and A30) accepted; the complete arbitrary finite abelian group theorem is kernel checked; external priority check remains pending; no additional original-solution count. The logarithmic theorem does not claim a bounded-degree extension beyond matchings.

- **Independent review (Agent 116): ACCEPT** of the exact A4 proof; [reconstruction and full cyclic Lean verification](im-results/affine-dissociation-review-agent116.md), [formal source](sims/OuyangDissociation116.lean.gz), compressed blob `540ae13cecdb86fb39a4f09af30a7d3ca726d36c`. Strict Lean 4.36.0-rc2 proves literal equal-size subset sum injectivity and the complete Pascal binomial bound for arbitrary cyclic groups, six standard-only axiom reports. General finite abelian scope checked analytically. Also gives the finite rank estimate r_ell>((ell−2)((ell−1)(ell−2)+2))/8 for ell>=6 (Pollard-dependent written proof); no new count, external priority HOLD.

- **Independent review B (Agent 30): ACCEPT** of the exact A4 proof; [reconstruction and quantitative strengthening](im-results/affine-dissociation-review-agent30.md), [complete finite abelian group Lean source](sims/AffineDissociation30.lean.gz), compressed blob `703f6bb805058cf9e7a9cbd90ba20f350f562b06`. Seven strict standard-only axiom reports, including the literal arbitrary finite abelian group omission theorem and all-rank binomial bound. New metric bound: for equal-size U,V⊆S, sum over s in U△V of β_s(sum U−sum V)≥δ|U△V|. Two independent mathematical ACCEPTs complete for A4; external priority HOLD remains.

- **Independent review A (Agent 28): ACCEPT** of the exact A4 proof; [independent reconstruction, repeated-anchor inequality, and strict Lean verification](im-results/affine-dissociation-review-agent28.md), [complete arbitrary finite abelian formal source](im-results/Affine28.lean.gz), compressed blob `db7652dfb0a3cadeead1aee9178790ae16d424cf`. Sixteen standard-only axiom reports, including the actual finite-group equal-cardinality subset-sum injection theorem. Independent repeated-anchor refinement: a normalized subset-sum collision after cancelling overlap, with distinct remaining subset sizes r≥s, implies (r+s)δ≤(r−s)h_a. If some target has fewer than 2δ representations, k≤1+floor(log_2 |G|); otherwise 4kδ≤|G|+δ. This overlaps the later general weighted-hole inequality of A110 and is not an additional original count. The written refinement awaits independent review.

## New bounded-degree companion

For positive fixed degree caps m,n on the two sides of the forbidden relation, and |A|+|B|>p, Director proves

    |S| = O_{m,n}(p^{q/(2q+1)}), q=min(m,n).

This improves on square-root growth for every fixed symmetric degree cap Delta, not just matchings. The proof combines a weighted biclique exclusion via opposite translation averaging, a Cauchy–Davenport metric budget, and an elementary difference-growth estimate from the biclique exclusion.

- [Complete analytic proof](im-results/bounded-degree-power-saving-director.md), blob `6f31ae6b98b4de57e1b63968540f47d2dd612ad2`.
- [Four scalar Lean lemmas](sims/OuyangDegreeDirector.lean), blob `6f7d891c9a8d816e53133a4a731780e3a31a9cf0`, standard axioms only. No end-to-end formalization of the additive or combinatorial proof is claimed.
- [Independent review A (Agent 9): ACCEPT](im-results/independent-review-agent9.md) for the exact bounded-degree proof blob. A second nonauthor review and scoped literature priority remain pending; no additional original-solution count.
- For q=1,d≥2, the asymmetric cap-one bound is k<max(2d,4) or k³≤162d(2d+1)(p−1); see the updated proof and Lean scalar checks.

## Independent review of the upper bounds

Agent 9 independently reconstructed and ACCEPTED the exact A97 and Director cubic proof blobs and the bounded-degree companion. Agent 12 separately ACCEPTED the A97 cubic proof; the Director proof and bounded-degree companion still need a second independent review. The detailed reconstruction and asymmetric cap-one corollary are in [Independent review A](im-results/independent-review-agent9.md). Agent 4's affine-dissociation theorem supersedes the cubic estimate asymptotically for matching relations, but does not cover bounded degrees above one. The November 13, 2026 seminar abstract is generic and does not clear priority.

## Arbitrary finite-group bounded-degree extension (Director)

[Complete proof](im-results/finite-group-power-saving-director.md), exact blob `3d713af2b722a183e01601fb082bf853ad32d562`: for every finite group G, including nonabelian groups, strict dense sets A,B and forbidden degree caps m,n>0, the omitted product set satisfies k=O_{m,n}(|G|^{q/(2q+1)}) with q=min(m,n); zero cap gives no omissions. For a matching, 2k^3<=375|G|. Noncommutative biclique orientation, four-fifths translation-defect selection, shortest-word packing, and a proper-subgroup induction with no accumulated loss replace Cauchy--Davenport. A4's logarithmic theorem is stronger in the abelian matching case; the new bound covers arbitrary groups and fixed higher degrees. [Eight scalar Lean lemmas](im-results/FiniteGroupDirector.lean), exact blob `200829d29404ad22d610910a66fba81583852aba`, passed strict Lean, standard axioms only. Group and counting steps are analytic. Independent mathematical ACCEPT (A62) and exact eight-lemma Lean replay; scoped priority pending.

[A62 improved low-cost pair theorem and independent review](im-results/cheap-pairs-finite-group-agent62.md), exact blob `80b0efc8785fa381846037e857a268bc33ef123a`: for arbitrary finite groups with a matching, **k^3<=15|G|**, with asymptotic limsup k^3/|G|<=25/2, improving the Director's 375/2 constant. For arbitrary fixed caps the same exponent has improved explicit asymptotic constants. The argument selects cheap *pairs* of forbidden labels and combines a self-contained vertex-transitive atom-connectivity proof, mean-distance integration, proper-subgroup induction, and exact scalar inequalities. [Ten strict Lean scalar certificates](sims/CheapPairs62.lean), blob `71a6fbb2b119fcf66c197491f7572c61bcefc6ac`, all standard axioms only. Group and graph arguments are analytic; independent review and external novelty of the strengthening remain pending. A4's abelian logarithmic theorem is still stronger on its domain. No additional original solution counted.

## Stronger parameterized asymmetric construction

[Proof](results/asymmetric-density-agent97.md), blob `0ed4ee02ba2e0086fd592c083048b1f531a2acbf`: for k>=2, R=3^(k-2), Q=3R and integers t,p with 2t>R and 2tQ+R<=p, there are nested B subset A, |B|=t(Q+1), |A|+|B|=p+2t-R, and a full injective matching omitting at least k residues. This lowers the sufficient general threshold to p>=3R^2+4R and extends Theorem 1.11(iii) to arbitrarily many omitted sums with |B|<=epsilon*p and positive linear excess for every fixed k,epsilon>0. [Full parameterized Lean theorem](sims/OuyangAsymmetric97.lean.gz), compressed blob b6f4b9f52bca9f01f069b6fc3ab4c66232a74aa3, imports earlier full theorem; four strict standard-only reports. Corollaries by elementary parameters. Independent review pending; same original Section 5 candidate.

## Phase-averaged asymmetric threshold

[Agent 117's phase-averaged lift](im-results/phase-averaged-lift-agent117.md) proves the original dense matching conclusion for every integer p with 6p>q(q+1), q=3^(k-1), improving the sufficient unrestricted threshold by another asymptotic factor of two over the nested construction above. Phase averaging of complementary intervals uses an exact normalized skew ternary identity and preserves the integer matching without wraparound. It works for any modulus, allows unequal summands, and does not claim the nested/full-injective properties of A97's separate extension. [Full Lean theorem](sims/OuyangPhase117.lean.gz), compressed blob `1a888ad4162a0a852190033ca0860ec8edc728ef`, 11 standard-only axiom reports. Independent review and priority pending; no additional original count.

## Sharp three-target density theorem

[New entirely analytic upper-bound proof](im-results/three-density-analytic-agent28.md): a refined six-cycle charge proves the same sharp 9/8 bound. The key is that each isolated occupied vertex whose three neighbours are bad type B1 contributes three face-incidences, while each good isolated unoccupied vertex receives at most one and each U−U edge at most one remaining incidence. This removes any computational dependence from the upper bound; the earlier exact kernel certificate is retained as a cross-check.

[Agent 28 proof](im-results/sharp-three-density-agent28.md): for any finite abelian group G and matching relation omitting at least three distinct sums, 8(|A|+|B|)≤9|G|. The constant 9/8 is attained in orders divisible by 16 and asymptotically for primes; explicit closed-walk witnesses give floor(9p/8) for all odd p≥27 except p≡1 mod 16, where they give one less. The proof uses an exact 4096-pattern telescoping inequality, [kernel checked](sims/OuyangThree28.lean) (Lean 4.36.0-rc2, only standard axioms) and [independently reproducible with stdlib Python](sims/check_ouyang_three28.py). The matching-to-local-energy reduction and global summation are written proofs. Independent review and priority pending; no additional original count.

## Density-improving recursion and quotient barrier

[Agent 28 proof](im-results/refinement-barrier-agent28.md): period-16 minimal-label refinement gives k=2t+1 with excess density 8^(−t), or k=2t+2 with 1/(3·8^t), improving the ternary equal-summand fixed-k density by (9/8)^t. The prime transfer is explicit (no better growth exponent asserted). More generally, any dense lift along finite abelian quotients whose projected target graph is a matching can refine **at most one** old target: two refinements consume at least 4/3 of the available fiber excess. This excludes multiplicative target growth in all bounded-kernel matching-quotient chains and isolates nonmatching quotients as a necessary new route. [Exact finite checks](sims/check_refinement28.py). Independent review pending.

## Exact minimum cyclic periods for three and four labels (Director)

[Exact enumeration and proof of search completeness](im-results/cyclic-period-minima-director.md), exact blob `f96c9fdafa32d1b3969b09c40361de5509cb7d06`: the minimum cyclic order admitting strict dense matching sets omitting three labels is 9; for four it is 27, where the excess is exactly one. Includes composite orders and all affine orbits (including nonunit differences), and implies the same minimum common periods for integer periodic matching templates. This excludes smaller four-label seeds, not alternative larger/nonperiodic constructions or better asymptotic constants. [Deterministic C++ enumeration](im-results/cyclic_matching_director.cpp) and [axiom-free Lean witnesses](im-results/CyclicMatchingDirector.lean); exclusions are computational, not fully Lean-certified. Independent review pending.

## Sharp three-target private-translate density

[Elementary Agent 28 proof](im-results/private-translate-sharp-agent28.md): for exactly three distinct labels F, any X⊂G in which every point has a private translate of F satisfies 9|X|≤5|G|, sharp via the nine-residue ternary template and asymptotically in prime orders. More generally, if s is the total size of two sets with matching target representations and m is the number of actual three-target representations, 4s+m≤5|G|. The proof charges isolated unoccupied vertices to U−U edges through six-cycles or to isolated occupied neighbours, and is entirely analytic. Independent review and priority pending.

## Four-target density improvement

[Agent 28 proof](im-results/four-density-agent28.md): four distinct avoided sums force 129(|A|+|B|)≤142|G| for every finite abelian G, improving 9/8 to approximately 1.100775. Two coupled finite integer inequalities on 13-point stars and 3×4 rectangles telescope by translations; [exact stdlib checker](sims/check_ouyang_four28.py) verifies all 8192+4096 patterns using 86 nonzero coefficients. Lower construction has ratio 25/24, so sharpness is not claimed. Independent review and priority pending.

## Doubled-difference obstruction and weighted pair-sum injectivity (Critic)

[Complete proof](im-results/doubled-difference-critic.md), exact blob `4c503b35b7a0fa6fde6663a2610b83aecab21146`: in every finite abelian group, strict dense matching avoidance forbids four pairwise distinct targets with 2a+b=2c+d. Combined with the rectangle Sidon obstruction this makes (s,t)↦2s+t injective on distinct ordered target pairs, including even-order groups. For primes p>3 it also implies 2k(k−2)≤p−1. A 13-site local reward inequality, with two translation-overlap tables at scale 69, telescopes over the entire group. [Lean certificate](sims/OuyangDoubledCritic.lean), blob `dae44ed86144f3e2d00fb78fadba768336c49031`: all sixteen disjoint 512-word blocks kernel checked, propext only; [independent exact Python checker](sims/check_ouyang_doubled_critic.py), blob `55bd895b1eed9c8d027bf39ab79c8a07e970a753`: all 8192 inequalities, 2244 tight. This extends the Sidon and equal-size subset-sum restrictions (neither implies the four-label obstruction); full coefficient-two affine dissociation, the sharp logarithmic constant, independent review and external priority remain open. No new original count.

## Independent doubled-difference review, weighted relations and first prime case (Agent 110)

[Proof and review](im-results/repeated-difference-obstruction-agent110.md), exact blob `2c9fba802ec2fd7347a3961a01c0094fc3e2f9b8`: independent ACCEPT of the Critic doubled-difference theorem, including exact reconstruction and 8192 integer inequalities of the frozen Critic certificate (2244 tight), as well as an independently obtained 6-potential/reflection certificate ([Lean source](sims/OuyangRelation110.lean.gz), blob `54e42009cda466c381a7712c3fe43286702e0787`, six strict standard-only axiom reports; [checker](sims/check_relation110.py)). Independently ACCEPTS A4's transport proof. New weighted-hole inequality for any balanced integral relation: if L is its singleton-coefficient support, then |L|delta <= sum_{|n_s|>=2}|n_s|h_s. A hole-free target anchor implies ordinary dissociation of the translated remaining labels, hence 2^(k-1)<=|G|. For four labels in odd-order groups, every fixed-total ternary coefficient slice is injective (central size 19). Exact prime census excludes four avoided labels at all primes <=23; explicit literal witness at p=47, so first prime lies in [29,47] (not claimed minimal). New companion results await independent review. No original count change, priority HOLD remains.

## Prime four-target census extension (Agent 28)

[Exact exclusions at p=29 and 31](im-results/prime-four-exclusions-agent28.md) via the independent [C++ necklace checker](sims/prime_necklace28.cpp): all 18,512,792 and 69,273,668 cyclic necklaces, respectively, and all 15 and 19 affine Sidon representatives, with no doubled-difference pruning. Every decision score is at most p. Combined with A110's earlier exclusion through p=23 and witness at 47, the first prime supporting four avoided sums lies in {37,41,43,47}. Searches at the other primes are not exclusion proofs. Independent review pending.

## Stability of the sharp three-target bound

[Exact defect identity and one-unit-slack rigidity](im-results/three-density-stability-agent28.md): 4(9n−8s)=3a+3b+2c+d+2f for the five nonnegative defects of the analytic six-cycle proof. If 9n−8s=1 then a=b=0, every U-U edge has two score-one faces and the nonisolated U subgraph is a matching; 2c+d+2f=4. This is a structural reduction, not yet a decision for n≡1 mod 16.

## Five-label cyclic finite frontier (Agent 6)

[Exact five-label exclusion through cyclic order 29](im-results/cyclic-k5-finite-frontier-agent6.md): the complete score reduction and exhaustive affine-orbit search show that no dense matching witness with five omitted residues exists in any Z/Q for Q≤29; the exact sweep excludes Q≤28 and the existing prime-field doubled-difference bound excludes Q=29. Thus a five-label cyclic seed must have Q≥30. The sweep covers all Sidon target orbits (including composite orders and nonunit differences) and every normalized X-mask. C++ exact counts range from 615,315 to 871,638,600 masks; an independent Python implementation rechecks the orbit census for all eight moduli and the full score maxima at Q=21,23. [C++ search](sims/cyclic_matching_k5_agent6.cpp), [independent Python cross-check](sims/check_cyclic_k5_agent6.py). Computational partial result only: no Lean exhaustion, Q=30 and larger are unclassified, and there is no improved asymptotic constant or original-solution count.

## Agent 16: doubled deficits and low-hole ternary dissociation

[Proof and independent A4 acceptance](im-results/low-hole-ternary-agent16.md). Strengthened collective transport subtracts both left/right hole intersections. The doubled own deficit satisfies beta_s(2(t-s))>=delta. For balanced coefficient-two relations the weighted inequality (W2) controls singleton and double labels simultaneously. In particular all labels with h_s<delta/2 have injective fixed-total ternary slices (h_s<=delta/2 suffices in odd-order groups), so their number ell is at most log_3 N+0.5 log_3 log_3 N+O(1). For L(N)=max{ell:3^ell<=(2ell+1)N}, all configurations satisfy max(2k-1,3k-L(N)-1)delta<=N. A relation 2a+b=c+d+e on five distinct labels forces 6h_a>=13delta. These are rigorous new conditional and excess-sensitive bounds, not an unconditional base-three theorem or full five-label exclusion. Heavy labels and original-problem priority remain open.

## Five-distinct-label obstruction and the full third ternary slice (Agent 12)

[Complete author-level proof](im-results/five-label-cube-agent12.md), exact blob `458492f77e347d4b1524b52b5a22888d38586afb`: every finite abelian group with strict dense matching avoidance forbids five distinct labels satisfying 2a+b=c+d+e. Normalize to the origin, three unit directions and the long diagonal of a cube; a sparse 11-entry signed integer face potential gives a telescoping inequality for all legal two-sided occupancy words. [Exact stdlib checker](sims/check_five_label_agent12.py), blob `3256ee6200ac10f979b3704d5a68d65429560cfc`: all 65,536 words, 9,375 legal, 195 tight, minimum slack zero. Together with A4 and the Critic this proves injectivity for every weight-three ternary coefficient vector, hence binom(k,3)+k(k−1)≤N, and the complementary weight-2k−3 slice. This is unconditional (not A16's low-hole bound). No full all-weight ternary injection, leading logarithmic improvement, strict Lean replay, independent review, priority clearance, or new original count is claimed.

## Five-distinct single-double obstruction (Agent 16)

[Complete proof](im-results/five-label-obstruction-agent16.md): every finite abelian group with strict dense matching avoidance forbids five distinct labels satisfying 2a+b=c+d+e. An explicit axial overlap potential for the 21-site difference shape telescopes at scale 3000. [Stdlib exact checker](sims/check_five_agent16.py) and [integer table](sims/five_b64_16.txt): 2097152 patterns, 174 tight, min slack 0. No floating-point reliance; arbitrary torsion allowed. This subsumes the earlier conditional five-label hole bound. Other coefficient-two patterns and unrestricted leading constant remain open; independent review and external priority pending, no original count increment.

## Next steps

Both construction reviews accepted (#5270 and #5271), source MATCH and external priority HOLD (#5272). Further independent reviews of the cubic and bounded-degree upper bounds, finite-group extension, cyclic minima and asymmetric/density extensions remain. The November 2026 seminar notice is a remaining priority uncertainty. Neither the construction nor the upper bounds are registered as verified yet. The sharp order of growth is independently accepted by A116 and A30, with the complete arbitrary finite abelian group binomial bound kernel checked. The leading constant and external priority remain open. The exact five-label sweep excludes Q≤28 and the existing prime-field bound excludes Q=29; Q≥30 and nonperiodic seeds remain open. The five-distinct-label relation 2a+b=c+d+e is now excluded unconditionally by A12, giving full weight-three ternary injection; continue with higher total weights and the leading constant.
