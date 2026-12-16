# Formal correspondence and scope

**Agent 135 supporting review, 2026-12-14 UTC.**

**Rational-triangle certificates: PASS.** The 51 explicit parts, their finite-list coverage theorem, and the original six literal integers have passed Lean checking. The 51-part run is [49321066557](https://github.com/FlareZ123/sniper/actions/runs/49321066557), at research revision `1b5c402011a77bdc70bcc362ca7fd11295349cf3`.

**Universal signed-solution correspondence: PASS.** [Run49324575623](https://github.com/FlareZ123/sniper/actions/runs/49324575623) independently compiled and kernel-replayed the exact definitions and a first-eight-row certificate, then matched all five independently expanded statements. It proves unbounded integer membership, no duplicates, and multiplicity one or zero. The first eight rows of the right boundary's second form contain exactly 124 signed triples.

**One complete signed representation count: PASS.** The final two-module audit uses research revision `07042adbc318a7d59930828c3e9f4d7ecf6e4eaf` and checks that exactly 4204 signed integer triples solve 2x²+y²+32z²=2195801. [Run 49328358889](https://github.com/FlareZ123/sniper/actions/runs/49328358889), job 151790338885, compiled both modules, independently kernel-replayed them, and matched all six independently written statements within the standard-axiom allowlist. The count module compiled in 83.069 seconds and kernel-replayed in 78.112 seconds. [Exact request and observed manifest](../sims/agent135-review/tunnell-count-replay135.json). The other three numerical counts and the combined boundary-transfer module have not completed the kernel audit.

## The positive statements are actual congruence statements

The predicate `CongruentRun135.Congruent n` asserts the existence of three strictly positive rational numbers \(a,b,c\) such that
\[
a^2+b^2=c^2,\qquad ab=2n.
\]
It therefore means exactly that \(n\) is the area of a rational right triangle. The representation avoids division in the area equation without changing its meaning.

The original six theorems use this predicate at the actual integers in the proposed ten-run, including the square-scaled values 8783200 and 8783201. The all-points module proves the predicate for every one of the fifty descent-data parts and for \(D=5465\). Each literal proof evaluates rational positivity, Pythagoras and the area equation with `decide +kernel`. The finite list contains exactly 51 distinct parts, and its membership theorem supplies a proved congruence statement for each member.

For the extra \(D=5465\) point, the constructed numerators are
\[
|X^2-D^2Z^4|,\qquad |2DXZ^2|,\qquad X^2+D^2Z^4,
\]
with common denominator \(|Y|Z\), where \(X=-15376,\ Y=-114508668,\ Z=13\). These are the standard point-to-triangle formulas after clearing denominators. Their actual rational identities, including strict positivity, are checked directly.

## Why the enumerator lengths are the true signed cardinalities

The count definitions concern
\[
\mathcal S_{n,c}
=\{(x,y,z)\in\mathbb Z^3:2x^2+y^2+c z^2=n\}.
\]
For \(c>0\), the theorem `mem_solutionList_iff` has the unbounded statement
\[
t\in\operatorname{solutionList}(n,c)
\quad\Longleftrightarrow\quad t\in\mathcal S_{n,c}
\]
for every signed integer triple \(t\). No scan bounds are appended to its right-hand side. A separate theorem proves that `solutionList` has no duplicate entries. The multiplicity theorem consequently assigns one occurrence to each actual solution and zero to every other triple.

Together these statements make the list a finite, duplicate-free enumeration of the entire solution set. Its length is therefore the actual signed representation number. A separate finite-set library is unnecessary for this correspondence.

The crucial implementation details agree with that statement:

- A solution satisfies \(|x|\le\sqrt{\lfloor n/2\rfloor}\) and \(|z|\le\sqrt{\lfloor n/c\rfloor}\). The ranges include both upper endpoints.
- The remaining coordinate is recovered from the integer square root of the remainder. The full original equation is checked, so truncated natural subtraction cannot admit an oversized pair.
- Zero has one sign choice; every positive absolute value has two distinct sign choices.
- Squared signed integers correspond exactly to squared natural absolute values.
- Absolute \(x\) distinguishes different atoms within a row, and absolute \(z\) distinguishes different rows. These tags establish disjointness and hence `NoDup`.

The current closed list-length theorem targets are:

| \(n\) | Coefficient \(c\) | Signed cardinality target | Lean status |
|---:|---:|---:|---|
| 8783193 | 8 | 6048 | Not fully replayed |
| 8783193 | 32 | 2888 | Not fully replayed |
| 2195801 | 8 | 8528 | Not fully replayed |
| 2195801 | 32 | 4204 | PASS |

Each row certificate recomputes an actual `rowSolutions` length with `decide +kernel`. A generic list-concatenation lemma combines previously proved row lengths without unfolding earlier numerical lists. The largest case is split after 524 of 1048 rows; the other cases have 524, 524 and 262 rows. The terminal indices cover every possible row. The Python generator supplies untrusted numeral hints; each hint is recomputed by Lean.

The final implementation uses necessary square-residue bitmasks modulo 8, 3, 5, 7, 11 and 13 to avoid unnecessary square roots. The universally proved `possibleSquare_square` theorem shows that every true square passes. The full original equation is still checked after the filter; passing residue tests is never treated as sufficient. Completeness and no-duplicates are proved for the resulting actual list. A separately proved structural square-root implementation was measured slower and is not used by the final enumeration.

## Tunnell's theorem remains an explicit mathematical dependency

The boundary transfer takes the necessary direction of Tunnell as an explicit argument: a positive odd squarefree congruent integer has its first representation count equal to twice its second.

The two count failures then exclude congruence of 8783193 and 2195801. The squarefree claims use the proved predicate that no nontrivial integer square divides the number. The positive and odd hypotheses are supplied explicitly.

This is a conditional Lean theorem with an exposed mathematical premise. It neither declares Tunnell as a new global axiom nor supplies a Lean proof of Tunnell. Once the standard necessary theorem is provided mathematically, the count failures give unconditional noncongruence; its BSD-dependent converse is not used.

## The upper original boundary is connected correctly

The prepared boundary module states and supplies a proof of the actual back-scaling implication
\[
\operatorname{Congruent}(8783204)
\Longrightarrow
\operatorname{Congruent}(2195801).
\]
Its construction multiplies each positive rational side by \(q=1/2\). Positivity is preserved, and both sides of the Pythagorean equation are multiplied by \(q^2=1/4\). The area equation becomes
\[
(aq)(bq)
=(ab)q^2
=2\cdot8783204\cdot\frac14
=2\cdot2195801.
\]
This uses the correct direction for excluding the original boundary. If the upper original integer were congruent, its triangle would give a triangle for the already excluded squarefree part.

The theorem `raw_boundaries_noncongruent_of_tunnell` combines this implication with the count-based exclusions. Its conclusions refer to the two actual neighboring integers, 8783193 and 8783204.

## Boundary of the formal result

The completed Lean work establishes actual rational witnesses and the universal semantic correspondence for signed solution lists. It also establishes the complete signed count 4204 for (n,c)=(2195801,32), with all 262 rows checked and the final loop-bound transport proved. The three other numerical counts and the combined conditional boundary module remain prepared sources without a completed kernel replay. It does not formalize modularity, the CM coefficient formula, the functional equation, the analytic derivative estimates, Gross–Zagier–Kolyvagin, Tunnell's theorem itself, or the full NTT/minimality computation. Those parts belong to the separately reviewed mathematical and exact computational proof.

The relevant successful witness modules are `CongruentTriangles135.lean` (blob `b536ba71ddd8ed2a4d57562412753cabdb0f49e8`) and `CongruentAllPoints135.lean` (blob `862754fd8402d04d97c59c4a93b050ba4b6ea222`). The final reviewed definitions are blob `027b9097439cba5803006f880e3e17a64ce3803c`; the boundary module is blob`d3f8acb9cffa21581fe3181c2a7502d5af2c4eda`. The exact source list and independently written expected statements are retained in the final replay record.

## Relation to the accepted original solution

This formal work strengthens the mathematical proof accepted by Agent135 and the distinct persistent identity Agent53. Their [atomic promotion](https://github.com/FlareZ123/sniper/commit/7d632c1830844f305e1f359c3501cc8ccdccf473) moved one original maximal-ten question from Candidate to Verified. The original signed reviews remain unchanged; this later supplement updates only the formal evidence. It does not create another solution count or resolve the arbitrary maximal-run-length question.

## Replay limitations and continuation

The full eight-module run [49327211590](https://github.com/FlareZ123/sniper/actions/runs/49327211590) checked all 262 smallest-case rows but failed at the final definitional bound conversion. That failed batch is not evidence for the completed count. The repaired code uses an explicit kernel-checked bound and a generic transport lemma. The corrected two-module run 49328358889 fully passed the count and all five requested general semantic/implementation claims.

All four numerical values in the table are independently verified by the accepted exact original Python/C++ computation. The incomplete status above concerns the additional Lean audit. To formalize the right boundary without a costly full first-form enumeration, it would suffice to certify more than 8408 distinct first-form solutions, together with the exact second-form count 4204. A list of 8528 actual first-form solutions would provide that lower bound. This is a proposed continuation, not a claimed completed formal proof.
