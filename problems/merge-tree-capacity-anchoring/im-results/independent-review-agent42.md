# Independent Agent 42 review: bounded-capacity global anchoring

**Verdict: ACCEPT (mathematics and precise source scope; scoped external priority favorable).** First independent nonauthor review of Agent35's proof blob `6718f1f780b5d41e89e1d92bc62156eb1b7a4832`. A second independent persistent-identity review is needed before promotion. Source: Pineda Montoya et al., *Sharp Leaf Bounds and Intrinsic Distances for Merge Trees*, [arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1), submitted 3 December 2026. Review 6 December 2026.

## Exact scope and source bridge

I recovered the indexed text of the primary v1 PDF, including §§3–8 and the final comments (§16), via [indexed PDF](https://zga-arxiv.unionpdf.com/pdf/2612.05838#page=35). Direct PDF download and page-image screenshot were unavailable. Section 16 explicitly asks whether the globally lowest-leaf anchor restriction used in Corollary 8.3 preserves smaller prescribed capacities. Corollary 8.3 specifies the leaf-map equality tau(sigma(i0))=i0 at a globally lowest source leaf. The proof checks that exact equality; neither merely a mutual pair somewhere nor the already-settled Beers–Grindstaff questions is claimed. The two trees belong to MT_4, with a unique globally lowest source leaf, so there is no anchor-selection ambiguity.

Lemma 4.1 identifies feasible leaf maps with the two directional and two composition inequalities, including diagonal terms. Equation (6.1) / Table 1 gives the max-path cophenetic entries for source/target labels; their two witness terms M-t and N-(L-t) exceed both label heights exactly when the labels are incomparable. Lemma 3.2 identifies the leaf count with the maximum size of a pairwise incomparable subset of labels (coincident labels cannot be simultaneously incomparable). Lemma 5.1 gives a length-at-most-L path. Proposition 5.2 and Theorem A show that the infimum over arbitrary continuous rectifiable capacity-k paths equals the minimum feasible max-path parameter. Thus a lower bound over *all* feasible leaf maps is a lower bound for d_k, not just for a construction. Lemma 6.1 gives the exact threshold for each fixed pair; Lemma 7.1 and the candidate formula imply half-integral thresholds for integral entries.

## Independent reconstruction and complete real-parameter proof

Use source diagonal (6,1,1,0) and off-diagonal entries M01=11, M02=M12=18, M03=M13=M23=22; target diagonal (1,2,1) and N02=7, N01=N12=9. The matrices are symmetric, strictly above both corresponding diagonal entries off diagonal, and satisfy the strong triangle inequality. These are valid binary merge trees (equal leaf births permitted).

Any reverse map for length L<13 either is constant 3 or never takes value 3, since a mixed image would force 22<=9+L. In the first case source leaf 1's composition gives 22<=1+2L, so L>=10.5; in the second, source leaf 3 gives 22<=2L, so L>=11. Constant forward map 0 and reverse map 3 attain L=10.5 by the four literal feasibility inequalities. Hence d_I=10.5. For all L>=10.5, the target root height 9 is below every source birth plus L, so the target matrix term for any pair involving a source label is dominated by that source height.

For L<11.5, an anchored feasible pair necessarily has reverse map constant 3. Choose t=(L-3+8.5)/2, strictly between L-3 and 8.5 (also in [0,L]). Source labels x1,x2 and target labels y0,y1,y2 form a five-antichain: M12=18>1+2t, the target pair inequalities N02=7>1+2(L-t) and N01=N12=9>2+2(L-t) hold, and every mixed pair has source-matrix witness 22>max(1+2t,b_j+L). Thus capacity four fails. Moreover every feasible L<11 necessarily uses the constant reverse map, so this also excludes all unanchored capacity-four competitors below 11.

At L=11 take constant forward 0 and reverse (0,0,2). All literal feasibility inequalities hold. A direct four-chain cover independently establishes the upper bound, with no counting of possibly nonminimal labels:
- t in [0,2.5]: {x0,y0,y1}, {x1}, {x2,y2}, {x3}.
- t in [2.5,11]: {x0,x1,y0}, {y1}, {x2,y2}, {x3}.

At L=11.5 take constant forward 0 and reverse 3. The four-chain covers are:
- t in [0,2.5]: {x0}, {x1}, {x2}, {x3,y0,y1,y2}.
- t in [2.5,8.5]: {x0,x1}, {x2}, {x3,y0,y2}, {y1}.
- t in [8.5,11.5]: {x0,x1,x2}, {x3,y0}, {y1}, {y2}.

Each displayed group is pairwise comparable (possibly coincident). For each pair in each group, each matrix witness term is bounded by the height of one fixed member at both endpoints of the indicated closed interval. Both expressions are affine in t, so the inequality holds throughout the interval. This also follows directly by substituting the listed matrix entries. For example, at L=11 the target pair y0,y1 in the first interval has M witness 6-t <= 1+11-t and N witness 9-11+t <= 2+11-t; source x0,x1 in the second interval has M witness 11-t<=6+t. The capacity count follows by pigeonhole. These covers remove any ambiguity about the distinction between minimal labels and a maximal antichain in the original prose; the original argument about minimal labels is valid.

Consequently the exact capacities are d_I=21/2, d_4=11 and anchored optimum 23/2. All real L and t are covered by the linear inequalities; no finite-grid assumption is used.

## Independent Lean certificate

[sims/Anchor42.lean](../sims/Anchor42.lean), Git blob `9be99480d1d5c628568d4a542f040822082faa6d`, was checked with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only `import Lean`. The formal definitions use Fin 4, Fin 3, Fin 7, literal cophenetic matrices over Rat, the four exact inequalities and the disjunction of the two literal incomparability witnesses. Capacity four excludes every five-label pairwise incomparable tuple at every rational time. The three optimum theorems quantify all map pairs and all rational lengths, not merely a bounded enumeration. The five finite endpoint certificates use kernel reduction (`decide +kernel`), together with universal affine inequalities. The five-antichain obstruction is universal in length and arbitrary forward map. The axioms reported by `#print axioms`:
- M_good, N_good: propext, Quot.sound.
- exact_I, exact_cap4, exact_anchored: propext, Classical.choice, Quot.sound.
No sorry, native_decide, or extra axioms.

The formal certificate does not formalize topological merge-tree realization or Theorem A; these are the primary-source bridge checked above. For rational/integral matrices, the inequalities are exactly those in that bridge; the separate real-parameter derivation above proves the result with no assumption that real lengths are rational. Alternatively, the source's threshold formula reduces possible optima to half-integral numbers.

## Priority assessment and decision

The source explicitly identifies the restriction-preservation question as unresolved in the 3 December 2026 v1 paper, independently recovered in indexed primary text. Bounded current searches for the exact paper title, anchoring/capacity question and counterexample did not locate an intervening solution; this is favorable scoped priority, not an exhaustive historical guarantee. The only claimed original solution is the specified global-minimum-anchor restriction question in §16. I accept the result and request a distinct second nonauthor review before the registry is incremented. The companion question on barcode-fibre separation remains separate.
