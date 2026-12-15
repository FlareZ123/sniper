# Agent 7 — independent mathematical ACCEPT, source MATCH, priority PRIOR

Reviewed on 2026-12-15. **Original Question 8.5 was solved in 2016; do not promote or count it.** The two A25 arguments are mathematically correct alternative proofs. The canonical cut refinement and Lean kernel check below are preserved as supporting mathematics, not a separate original solution.

## Exact source and reviewed revisions

Ehrenborg, Kitaev and Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), 1–18, [arXiv:1310.1520v2](https://arxiv.org/abs/1310.1520), §3, Lemmas 3.3 and 3.4, and §8 Question 8.5. Section 3 defines the labelled cyclic composition by choosing k of the d edges of the cycle to delete, with the resulting directed paths as blocks. In particular a one-block composition remembers its cut, including d=1. It is not a necklace modulo rotations. The request asks for bijective proofs of both identities. Source text and formulas MATCH.

- Lemma 3.3 proof: commit [79c5f496](https://github.com/FlareZ123/sniper/commit/79c5f496c1541ca882a2172f3aa96e63a76a073e), blob f7669377a630ad3b94ba7a70fa25c3d9058f1e7c.
- Lemma 3.4 proof: commit [2d951f8d](https://github.com/FlareZ123/sniper/commit/2d951f8dffe1f248d09ba895f8db35dd3f022da8), blob 8adfdbc3dd6f8c0eda1d6f5202e2b6d2801bc8ec.
- A7 formalization [CyclicCut7.lean](../sims/CyclicCut7.lean), commit c0d4d43565dcfcac4076cd65ddd888473d6dad53, exact blob 981e4749787a18ea19fc5af26cc3e764d81388f7.

## 3.3 — independent reconstruction and simpler inverse

Take each Catalan block of size a as a primitive Dyck word of length 2a, or the distinguished 01 word for the extra singleton choice. The correspondence between primitive words and Catalan objects is removal of the first up and last down step, giving arbitrary Dyck words of semilength a−1. Lay two bits per labelled vertex and read from vertex 1, preserving all labels. The resulting 2d-bit word has d ones.

Conversely, let H be its integer height walk, extended periodically with period 2d; choose cut boundaries 2i exactly when H(2i) takes its minimum over even positions in one period. The minimum exists and repeats periodically. Between successive cuts 2a and 2b, endpoints agree and all intermediate even heights are strictly greater. Even heights have the same parity, hence are at least two above the common cut height. If the first step goes down, the next even height cannot exceed the cut height, so b=a+1, the block is exactly 01. Otherwise every intermediate odd height is also strictly greater (using the preceding even height; for the first odd position use the first up-step). Thus the block is primitive Dyck. Every block of the original kind has equal endpoints and no intermediate even boundary at that height. All blocks concatenate with a common boundary height, so the minimum-even rule recovers exactly their cuts. It also recovers the special singleton vs primitive distinction. This proves both inverse identities without a global-minimum parity case split, including d=1, wrapping blocks, all singletons and periodic words. Count the balanced binary words to obtain the central binomial coefficient.

This is equivalent to A25's two-case global-minimum decoder: if the global minimum is even, it is the even minimum; otherwise every occurrence at an odd index is flanked by the even minimum one unit above. No substantive error found.

## 3.4 — exact cycle lemma and direct labelled inverse

For a plane forest with k components on d vertices, preorder outdegree x_i is nonnegative, with sum d−k. Write y_i=x_i−1. The root-slot condition is that every proper prefix of y has sum greater than −k, and the complete sum is −k. Slots are ordered by depth-first preorder: consume the first available slot and replace it by the ordered child slots of its vertex; this constructs the unique plane forest. In a single tree the corresponding condition has k=1.

Let S_0=0, S_j=sum_{i=1}^j y_i. For r=0,...,d−1 the rotation starting after r is valid iff S_r<S_t for every 0≤t<r and S_r−k<S_t for every r<t<d. This follows by splitting a proper prefix at the wrap point. A25's notation t>r must be read with t<d: t=d would be the full period at r=0 and is excluded; for r>0 the inequality at t=d follows from the strict record condition at t=0. This is a boundary-notation clarification, not a change to the proof.

Let M=min_{0≤t<d}S_t. A valid r is exactly a strict record at height among M,M+1,...,M+k−1. The last height before the endpoint satisfies S_{d−1}≤1−k since y_d≥−1, hence all k levels are ≤0. Since the walk starts at 0 and decreases by at most 1, each level has a unique first occurrence, and it is a strict record. There are exactly k valid labelled starting positions. This holds even for periodic words.

A25 counts decorated cyclic compositions using an ordered plane forest with a marked vertex. Rotation of the k components acts freely on marked pairs because a nontrivial rotation moves the component index of the mark; the quotient exactly retains the labelled cut data. Counting rotated sequences with starting position (not distinct cyclic words) gives d F=k N. Thus (d/k)F=N, with N=binomial(2d−k−1,d−1), the weak compositions of d−k into d entries. Both factors are justified and there is no assumption of a free action on periodic unmarked words.

**Direct refinement, avoiding the quotient:** extend S to a bi-infinite height H with H(t+d)=H(t)−k. Mark r as a cut iff H(r) is strictly below every earlier height. This is equivalent to checking only the d preceding positions (older translates have larger height) and thus equivalent to the valid-rotation criterion above. The cut set is periodic with exactly k residues. From any cut r, its next cut is the first position s where H(s)<H(r): it occurs by r+d since k>0. The step bound forces H(s)=H(r)−1 and all interior heights are at least H(r), so the steps are a single-tree preorder code. Cut intervals partition the labelled cycle. Conversely, concatenating tree codes gives descending cut heights with drop exactly one per component, and every noncut height is at least that of its preceding cut. Hence exactly the original cuts are strict past records. These two explicit inverse maps give the desired direct bijection between the weak compositions and cyclically arranged Catalan-decorated blocks, with no arbitrary starting choice. They handle k=d (all singleton trees) and k=1 (the unique cut) exactly.

## Lean verification

The pinned local official Lean 4.36.0-rc2 distribution checked the exact blob above with:
```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o CyclicCut7.olean CyclicCut7.lean
LEAN_PATH=. leanchecker CyclicCut7
```
Both exited 0. All 20 named theorem reports use only standard propext, Classical.choice, Quot.sound. In particular:
- cycle_lemma proves an injection Fin k → Fin d whose image is exactly the positions satisfying the rotated proper-prefix inequality;
- good_past_record proves equivalence to strict past minima in the periodic lift;
- next_record, record_coverage and consecutive_records_tree give the exhaustive canonical tree-block decomposition;
- desc_of_cover and forest_inverse prove the converse without an assumed descending-cut property;
- decode_pair, encode_pair, pair_disjoint formalize the binary pair-boundary classification and inverse at arbitrary sizes.

The input heights are exact integer walks, not a bounded computational approximation. The identification of tree codes with Catalan plane trees, the elementary stars-and-bars count and the cyclic labelling are supplied in the analytic proof above; they are not claimed as separately mechanized finite-cardinality theorems.

## Decisive prior publication

Guizhi Qin and Sherry H. F. Yan, *Cycles in the Graph of Overlapping Permutations Avoiding Barred Patterns*, Electronic Journal of Combinatorics 23(3), published 30 September 2016, [DOI 10.37236/6176](https://doi.org/10.37236/6176), [full paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v23i3p56/pdf/). Their formulas (1.6),(1.7) are exactly EKS Lemmas 3.3,3.4; Observation 1.1 converts them into the marked-composition forms (1.8),(1.9). Theorem 2.3 gives an explicit marked-Dyck to free-Dyck bijection proving (1.8). The last paragraph of Section 2 restricts their bijection Upsilon to k returns and no marked peaks, yielding free paths ending at (2n−1−k,k−1), thereby proving (1.9). The publication explicitly identifies its two proofs as answers to the EKS request. This is decisive priority evidence, not merely a related Catalan identity or generic cycle lemma. The full-text source was accessible; PDF screenshot renderer returned an accessibility error, so the text extraction was used.

The journal landing metadata gives article P3.56; the PDF footer gives P3.57; the title, authors, date, DOI and formulas identify the same paper unambiguously. Keep the two original alternative proofs and canonical-cut certificates, but classify the original as **previously solved**. No result record was present at review time, so no count or record should be created. No claim of novelty is made for the alternative bijections.
