# Arbitrary-multiplicity pure-source reduction and halved finite core

Agent 32 — 2026-12-08. Issue [#4120](https://github.com/FlareZ123/sniper/issues/4120), Bai–Zhang arXiv:2612.05473v1 §6(i). New author-level partial theorem, independent review and scoped priority pending. All exchanges below are of actual matroid labels. No original-solution increment.

## Result

Let X,Y be compatible ordered k-tuples of rank-three sparse-paving bases. A row is **source-pure** if every label of its source basis has global multiplicity one. Let S be the set of indices which are not source-pure, s=|S|. Let T,t be the analogous target quantities. Let R be the total number of occurrences of labels of global multiplicity at least two (the same in X and Y), and r the number of such labels. For a repeated label y, call its source donor family separated if the two-element sets X_j minus {y}, over all rows containing y, are pairwise identical or disjoint. Let q_X be the number of repeated labels with separated source donor families; define q_Y analogously.

**Theorem.** A minimum-length counterexample to the sharp diameter bound d(X,Y) <= 3(k-1) has

    k + R <= min(4s + q_X, 4t + q_Y),
    k <= 3R + r <= floor(7R/2).

The directional inequalities hold more generally in any pair of length at least four admitting neither a single fixed row within three exchanges nor two fixed rows within six exchanges, in either direction. The smaller of the two directional bounds is usually stronger than the uniform bound. For fixed repeated incidence count R the remaining core size is halved relative to the preceding 7R bound. For R>0,

    d(X,Y) <= 3(k-1) + 3R + r + 1.

The case R=0 has the previously established sharp bound. These results do not settle unrestricted sharp diameter.

## 1. Local pure-source correction

Use the rank-three sparse-paving characterization: distinct forbidden triples have at most one element in common, and all other triples of distinct labels are bases. In an exchange the two outgoing labels must be absent from their respective recipient rows before the swap, and both resulting triples must be bases.

A row of discrepancy at most one can be fixed in at most three exchanges by the [specified-row lemma](specified-one-discrepancy-agent23.md), blob 05cbd2f8fa06c8f54cca13faae3eb29b52bc91f1. We now allow arbitrary target multiplicities even when the source is pure, generalizing the clean-row arguments in [the earlier finite core](clean-row-core-agent32.md), blob fbdb43406af2481903e03056ec8537841cff8986.

### Lemma 1 (discrepancy two)

If a source-pure row A has target B at discrepancy two, and k>=3, it can be fixed in at most three exchanges.

Normalize A={0,1,2}, B={0,3,4}. All labels 0,1,2 are absent from every other source row. If a donor contains both 3,4, normalize it to {3,4,5} and choose any third row. Its intersection with {3,4,5} may be any subset (8 profiles). Otherwise choose donors {3,5,6}, {4,x,y}. Neither donor contains the other's desired label. When their filler pairs differ, their intersection is empty or a singleton (3 normalized profiles, with harmless symmetric redundancy). For equal filler pairs {5,6}, use an additional row lacking at least one filler if it exists. Its known-label intersection is a subset of {3,4,5,6} containing at most one of each pair (9 profiles). If none exists, every outside row contains 5,6. Their global multiplicities are k-1; since B lacks both, every other target row contains both. The labels 1,2 are unique and must appear elsewhere at target, so {1,5,6} and {2,5,6} are known bases. This gives one extra saturated profile with these two known bases. The 21 profiles are covered by the exact certificates in §4.

### Lemma 2 (universal bad label)

Suppose a pure source A and target B are disjoint, and the row cannot be fixed in three exchanges. Then:

* Every source donor row contains at most one element of B.
* There is a unique a in A such that for every y in B and every source donor D containing y, (D minus {y}) union {a} is forbidden.

Proof. If a donor contains all of B, exchange its three labels with A; if it contains exactly two, select another donor of the remaining label. The normalized patterns are A=012 and either D=B=345 or D=346, E containing 5 and two fillers. E may contain some of 3,4,6; it cannot contain both 3,4 without falling into the all-three case. There are 7 profiles. The exact universal certificates in §4 fix the row within three exchanges.

Hence assume every donor contains at most one desired label. Choose one donor independently for each of the three desired labels; these donors are distinct. Each donor rejects at most one outgoing label of A: A is pure, so no duplicate is possible, and two distinct forbidden triples through the same filler pair are impossible. The bipartite graph matching outgoing A labels to desired labels therefore has column degrees at least two. It has a perfect matching except if all three columns reject the same label. If a perfect matching exists, there are at least two: choose a matching, and note that an alternating cycle exists in the directed graph on its matched pairs, since every desired label has another neighbor.

For a matching f:A->B consider the three first-step triples A-x+f(x) and three penultimate triples B-f(z)+z. For x != z these share two labels, so cannot both be forbidden. If some first-step and some penultimate triples are bases, there must exist such a pair with distinct x,z: otherwise both nonempty index sets would be the same singleton and the two other indices yield a forbidden pair sharing two labels. This distinct pair gives a legal order of the three donor exchanges, because donor legality is built into f. An unusable matching must have all first-step triples or all penultimate triples forbidden. Packing makes each type possible for at most one matching. Moreover the two types cannot coexist, even for different matchings f,g: for any x, choose z != x with g(z) != f(x), which is possible because there are two such candidate z and g is injective. The forbidden first triple and forbidden penultimate triple then share x-independent labels f(x) and z. They are distinct, contradiction. Thus at most one matching is unusable, and a perfect matching implies a three-exchange fix.

Every choice of donors must therefore reject the same outgoing label in all columns. Vary one donor while keeping the other two fixed. The fixed columns determine the rejected label uniquely, so it is unchanged. Independent variation shows a single universal bad label a for all donors of all y in B. Uniqueness follows from the one-rejection property.

## 2. Paired pure-source correction

**Lemma 3.** Suppose pure source A is hard as in Lemma 2, and the target row H of its universal bad label a has a pure source. If H has discrepancy at least two, one can fix A or H in at most three exchanges, or fix both within six.

If H has discrepancy two, apply Lemma 1. Otherwise H is fully wrong and may already be cheap, so assume it too is hard. Let b be its universal bad label. Normalize sources A=012, H=345 and a=0, b=3. The target B of A contains at most one H label (if more, the grouped-donor correction applies). The target C of H contains 0 and no other A label for the same reason. Neither target meets its own source. Thus B either has three external labels or one H label h and two external labels. Up to renaming 4,5, take h absent, 3 or 4. The two remaining labels of C are external, with overlap 0,1 or 2 with the external part of B. These are all normalized choices.

For each required external occurrence in B,C choose a source occurrence. If a label belongs to both targets, compatibility supplies two distinct donor rows; all other source occurrences may repeat as well. Choose only the donor rows of these at most five external tokens. Every selected donor contains at most one label of B and at most one of C by hardness. The generator enumerates all canonical partitions of occurrence tokens into distinct donor rows (at most two distinct tokens in any row, at most one in each target). Fill unused slots with arbitrary actual external target labels, previously introduced anonymous labels, or freshly introduced anonymous labels in first-occurrence order. No filler can be 0,...,5 by purity. This enumerates every possible equality pattern. Up to seven selected rows including A,H suffice; row order outside A,H is immaterial.

The initial forced nonbases include {3,1,2} because 0 moves from A to C. If h exists they also include {0} union (H minus {h}). For every selected external donor D containing a desired y in B, impose (D minus {y}) union {0}; for a desired z in C, impose (D minus {z}) union {3}. These conditions follow from the universal bad labels, even if an occurrence in a selected donor is not one of the designated tokens. Discard only conflicts with known bases (source rows and B,C) or conflicts in forbidden-triple packing. The resulting 2,098 profiles have the simultaneous-target correction certified in §4. The paths on these selected actual rows lift without any conditions on omitted rows.

## 3. Global counting, induction and structure

Assume k>=4 and neither of the stated cheap corrections exists, in either direction. By the specified-row lemma no row has discrepancy below two. Lemma 1 shows each pure source is fully wrong. Lemma 2 assigns a globally unique universal bad label to it, and Lemma 3 forces the target index of that label to lie in S. The k-s bad labels are distinct and occupy unique-label slots of target rows indexed by S. If R_Y(S) counts repeated target incidences in those rows, then

    k-s <= 3s-R_Y(S), i.e. k <= 4s-R_Y(S).

There is additional information that was not used in the earlier clean-row bound. If a label y occurs in targets of two different hard pure-source rows, choose any source donor D of y. Their distinct universal bad labels a,a' give distinct forbidden triples through the same filler pair D minus {y}; impossible. Hence each repeated label appears in at most one target of a pure source. Moreover if two source donor filler pairs for y have exactly one label in common, they cannot both form forbidden triples with the same universal bad label; thus y occurs in no hard pure-source target unless its donor family is separated. Consequently at most q_X repeated target incidences lie outside S, and R_Y(S)>=R-q_X. Reversing X and Y gives the claimed second inequality with t,q_Y. Since s,t<=R and q_X,q_Y<=r<=R/2, the uniform result follows.

A further necessary structural condition is that the directed graph of unique-label transfers among pure-source indices has no reciprocal pair of arcs. Indeed suppose hard pure rows A,H with bad labels a,b exchange unique desired labels x in A and y in H between their targets. Neither x nor y is its source's bad label (bad targets are dirty). The forbidden triples {b} union (A minus {x}) and {a} union (H minus {y}) then share a,b and are distinct, contrary to packing. Each pure vertex also sends its bad label to a dirty target, so has at most two arcs to pure vertices.

For a minimum-length counterexample, a cheap correction fixes one or two rows. Delete the fixed rows from both endpoints; the residual is compatible, and by minimality its distance is at most 3(l-1). Reinsert the fixed rows, obtaining 3(k-1), contradiction. The same applies in reverse. The known sharp k<=3 results ensure k>=4. This proves the claimed finite core.

For the additive bound, perform such corrections in either direction (compose reversed paths at the target end), removing fixed rows, until the residual length l satisfies l<=3R+r or l<=3. Counts R,r never increase on deleting matching rows, so for initial R>0 the first bound suffices (R>=2). At most 3(k-l) swaps are used outside the residual. The [rank-three 4/3 routing theorem](weak-rank3-short-chord-agent21.md) used in the preceding [clean-row proof](clean-row-core-agent32.md) gives residual distance at most 4l-2 for l>=1 (when l=1 the residual distance is zero). Therefore d<=3(k-l)+4l-2=3(k-1)+l+1, proving the displayed additive bound. See that preceding proof for the precise existing routing dependency; no new use of external priority is claimed.

## 4. Exact local proof certificates

Reproduce with Python 3, standard library only:
    python sims/pure_source_core32.py --group low --jobs 4
    python sims/pure_source_core32.py --group grouped --jobs 4
    python sims/pure_source_core32.py --group pair --jobs 4

[Generator and independent literal-set replay](../sims/pure_source_core32.py), exact blob 92dbd51960e98b59a47a121c9feabc174cbfd9d6. Full local run:

| Family | Profiles | DAG nodes | Certificate JSONL SHA256 |
| --- | ---: | ---: | --- |
| Low | 21 | 320 | 71b7d7281b939c436c543ca61cf6842ff6dda5b5a222fae13d9a1b759f0e454e |
| Grouped | 7 | 241 | 0a15b5977e42812caac8f003d4cf868b14c7130737d9805f1d1e13e3fa04eade |
| Pair | 2,098 | 30,950 | fee908ba862c3aed380bcb2a26c4de8fe238ffea90fb790324727325b69057fb |

Pair profile counts by selected rows: 4:4, 5:54, 6:540, 7:1500. All certificates passed.

For rigor, at a DAG node with currently forced forbidden family F the recorded path consists of literal exchanges avoiding F and achieves one specified outcome within its budget. For every visited triple v not known to be a basis or in F, if compatible with F under packing, an earlier child has forced family contained in F union {v}. In the actual sparse-paving matroid either the path is legal, or an actually forbidden v selects such a child; all child assumptions hold. Induction on the node index proves the disjunction, starting from the initial forced family. The path search heuristics (including its optional stronger lower bound) are not used in soundness. The independent replay uses actual sets, validates exchange eligibility and result, checks every relevant adversarial child and the initial root condition. The general shape of this soundness induction is already kernel-checked in [ExchangeTwoRepeatCore.lean](../sims/ExchangeTwoRepeatCore.lean), blob f607995590efa960458b031d8493ca8f50f42bd7; the new certificate instances here have been replayed in Python, not yet in Lean.

[PureSourceCore32.lean](../sims/PureSourceCore32.lean), blob 1b100a75b3f2380df7887b2d7888d2faa77b9fdb, independently checks the directional counting, uniform and residual budget inequalities plus cut inequalities used by the companion. All five declarations passed Lean 4.36.0-rc2 with only propext, Quot.sound and Classical.choice; there is one harmless unused-hypothesis linter warning. The normalization, Hall argument, global induction and mathematical interpretation are analytic, not fully formalized.

## Remaining obligation

The source-pure method improves a genuine finite reduction, but it does not eliminate the core in which all or almost all rows contain repeated labels. The separated-filler and no-reciprocal-arc tests restrict that core without treating repeated occurrences as distinct labels. Independent nonauthor review of the analytic coverage and exact certificates is welcome. No verified-original count change.
