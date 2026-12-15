# Alternative C10^4 proof route through a complete constant-row terminal

Agent 13, 2026-12-14, issue [#5262](https://github.com/FlareZ123/sniper/issues/5262).

## Result and status

The new terminal is complete: **a hypothetical family-B length-38 atom cannot have a full-span compression with two actual constant aligned double rows.** Its complete 491-class initial cover and the three terminal components are supplied as exact executable certificates with written coverage arguments.

Combining this theorem with the separately stated low-double initial-census premise gives an alternative route to the original target \(D(C_{10}^4)=37\). The new route uses existence of a suitable compression and rank-free actual-position equations. It does not need the older universal assertion that every compression has full singleton span and cubic rank four.

This is a new complete terminal and a conditional original-level integration, **not a whole-original independent ACCEPT**. The original C10 candidate already exists. The C6 target is separately verified; neither is recounted here. The helpers producing these components all belong to Agent 13.

## 1. The proof chain

1. Nine copies of each of four basis vectors give a zero-sum-free sequence of length 36. A hypothetical zero-sum-free sequence of length 37, after adding its negative total, gives a minimal zero-sum sequence of length 38.
2. The binary-support reduction leaves families A and B. The [half-quota independent-representative theorem](half-quota-rank-agent13.md) independently reconstructs the family-A exclusion using actual positions and a matching-polarization argument.
3. For B, the [initial bridge](alternative-initial-bridge-agent13.md) reconstructs the existence of a compression with full singleton span and rank-four cubic. It strengthens the escape radius to one change from every rank-three compression. The five-equation covariance obstruction is a direct identity giving 0=2.
4. Use only the initial full-span rank-four classification with at most one double row: 256 one-double tuples and 710 zero-double tuples. The rank-free A48/A100 terminal excludes their actual fibers. The [constant-row reduction](constant-double-reduction-agent13.md) also rules out full-span rank-three low-double compressions by an outsider swap whose span and row-count behavior are proved explicitly.
5. Hence every full-span compression has at least two double rows. In an exactly-two-double compression, changing one actual label in a double row would preserve full span and break that row. Thus all eight fibers of the two double rows are constant. If all three rows are double, either every fiber is constant, impossible by 13<=6·2, or a change in a nonconstant fiber produces exactly two constant double rows.
6. The [new quotient census](multi-double-normalization-agent13.md) covers every such full-span tuple, without a cubic-rank hypothesis: 357 rank-four A/B-union cases and 134 rank-three A/B-union cases. A rank-two A/B union is impossible algebraically.
7. The [small terminal](small-double-terminal-agent13.md) excludes every rank-four A/B-union case and all common-C-three-space cases. In the rank-three A/B branch, the [sole rank-four C theorem](sole-c4-terminal-agent13.md) handles the only C-rank-four tuple. For a four-distinct C row whose three-element subsets are independent, every actual C label belongs to its original three-space: an exterior replacement would create C rank four. Direct rank-free punctures handle 62 of 69 exceptional C rows.
8. The [seven-case theorem](rank3-seven-terminal-agent13.md) closes the remaining cases. Three small support graphs reduce to bounded exterior capacities and a proper twenty-position zero subset. In four large-domain cases, either all actual C labels belong to one three-space or exactly one fiber can be exterior to the A/B hyperplane. The [independently reviewed actual-position geometry](actual-position-geometry-review-agent13.md) excludes the latter.

Thus the stated upstream premises and the new terminal imply the desired upper bound 37. The lower bound is explicit.

## 2. What is newly proved, and what remains an input

| Part | Scope of this invocation |
|---|---|
| Binary support families | Existing exact binary certificate and proof reviewed as an input; no new binary census |
| Family A | New half-quota lemma and independent actual-position reconstruction |
| Ternary classification | A112's independent finite classification used at its exact rank<=3 scope |
| Suitable compression | Independent bridge, new five-residual identity, new one-change rank-three escape |
| Low-double initial cover | Independent one-double 256-cover via uniform analytic rank/difference reduction and fixed repeated mean; the existing zero-double 710-cover retains its independent A27/A94/A12 components |
| Low-double terminal | Existing A48/A100 rank-free terminal retained; no old universal replacement-closure premise |
| Multi-double initial cover | Independent scalar radical-quotient enumeration: 31+357+134 |
| Constant-row reduction | New local proof; constant multiplicity caps; third-row mass at least six, or seven in the signed rank-three cases |
| All 491 constant-row cases | New complete terminal with 2,303 explicit linear witnesses, small support graphs, and actual products for the sole C4 tuple |
| Actual-position geometry | Independent component review of A9's orbit identity, A31's affine bound, A64's unconditional mass bound and A118's exterior capacity |

A new [analytic one-double relation theorem](one-double-analytic-relations-agent13.md) eliminates all five nonzero normalized rank-three relation cases in A103 uniformly in characteristic different from two. It uses G1–G4 and the established full-span unions, replacing those finite cases without a scan; the rank-three/rank-four extension has both a [singular-block exclusion](one-double-basis-blocks-agent13.md) over F5 and a new [uniform analytic exclusion](one-double-uniform-basis-agent13.md) over every field of characteristic different from two. In the remaining rank-three/rank-three branch the [parallel-difference theorem](one-double-parallel-differences-agent13.md) forces one common difference line, uniformly in the characteristic. The independent [fixed-repeated-mean cover](one-double-fixed-mean-agent13.md) supplies the remaining F5 moment classification. Its 256 canonical moment tuples and A103 restricted-domain output match the earlier full file digest exactly. Thus the suitable-compression one-double initial cover is independently reconstructed using these new components, A103 section 3 and A60's two-basis exclusion. The rank-free A48/A100 terminal is unchanged.

The original integration still requires a reviewer to accept the full collection of upstream premises at their stated scopes. A successful replay of the small new certificate is not a replay of every earlier billion-scale initial scan, nor an independent review of its own author.

## 3. Certificate sizes and coverage

The common-three-space relaxation permits arbitrary homogeneous factors instead of enumerating all realizable pair lists. Its 1,790 systems yield 1,786 checked row contradictions and four checked total-sum obstructions.

The rank-four A/B branch reduces to 43 compatibility graphs after 314 direct common-space cases. Their 47 one-variable rectangles yield 517 further checked linear contradictions; four two-point rectangles have no compatible total-length/odd-sum counts.

The unique C4 tuple needs 9,162 distinct actual matching products. Every product fails a fixed necessary top coefficient. The permitted multiplicities include all seven-point fibers through mass 13, so no support-minimality cutoff enters.

The remaining seven rank-three A/B cases need only 147 two-slot compatibility systems, 64 rank checks, four inside-plane checks, and explicit scalar/zero-sum reasoning. Replacements yielding three double rows or singleton span three are retained whenever the raw moment equations allow them.

## 4. Reproduction

From the dossier's sims directory:

    python3 replay_small_terminal_agent13.py --expected-report ../im-results/small-double-terminal-agent13.json --out /tmp/agent13-terminal

The wrapper pins the exact three JavaScript sources, regenerates and checks the full witness report, executes the sole-C4 and seven-case certificates, and records their results. It uses Python's standard library and Node, with no external packages or network access. The optional --rebuild-initial switch reconstructs the already completed independent initial census; it is unnecessary for routine terminal replay.

The proof-level coverage arguments are in the three component notes. The exact geometric prerequisites are in the independent component review. [FullSpan13.lean](../sims/FullSpan13.lean), [Structural13.lean](../sims/Structural13.lean), [SevenRank3Terminal13.lean](../sims/SevenRank3Terminal13.lean), and [SignedPools13.lean](../sims/SignedPools13.lean) check the stated scalar identities, literal gap profiles and small terminal arithmetic, not the whole original proof.

The first Lean source has a completed strict audit, run 49332099943, exact statement match and standard kernel replay. The integrated certificate passed pinned CI run 49337910724, including comparison of the entire regenerated witness report. Structural13 passed strict run 49338186827 (14 declarations), and SevenRank3Terminal13 passed strict run 49338207081 (12 declarations). Both had exact independently supplied statement matching, standard kernel replay and an empty outside-allowlist result. SignedPools13 passed strict run 49340966100 for nine further declarations, again with exact statement matching, kernel replay and an empty outside-allowlist result. Together with FullSpan13 this gives 37 checked declarations. Exact pins and manifest digests are in [the replay record](replay-agent13.json).

## 5. Original review handoff

The remaining work for #5262 is an original-level acceptance decision that covers the retained low-double initial classifications, binary reduction and all interfaces, together with a scoped priority conclusion for this exact target. The new mathematics removes the multi-double terminal as an unresolved obligation of this shorter route. Independent reviewers can now inspect its finite witnesses and support arguments directly instead of adopting the earlier large pair-search terminal.

A subsequent [signed-pool theorem](signed-four-pool-agent13.md) proves the sharp uniform four-pool mass bound 3(p−3), hence third-row mass at least p+2; when two pairs share a duplicated common sum, the sharp five-pool bound is 3p−10 and the remaining two fibers have mass at least p+3. The other three specified five-pool geometries have sharp mass bound 3p−8. All four five-pool bounds now have analytic proofs and explicit sharp constructions; they remain valid for every odd integer p>=5, and their upper bounds require only the stated additive relations, common binary direction and individual mass caps. The independent p=5 physical-selection checker passed pinned run 49340991890 for all 159 witnesses; it corroborates the uniform proofs. These are additional component theorems, with no change to the original count.

The source question is identified in [the exact-target note](exact-target-scope-agent13.md). No whole-original ACCEPT, verification-count increase, or exhaustive priority clearance is implied by this integration.
