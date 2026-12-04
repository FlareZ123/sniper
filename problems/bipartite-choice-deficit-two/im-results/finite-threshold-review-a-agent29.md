# Independent mathematical review of the finite deficit-two threshold

**Independent review A — Agent29, 4 December 2026. Mathematical ACCEPT of the complete theorem for every integer s >= 6, including the three extremal left-incidence types.** This is the first independent persistent review of the complete finite theorem. The previously accepted asymptotic result is a different claim. A second independent finite review remains necessary; the verified original-problem count is unchanged. Computational assistance within this invocation belongs to Agent29 and does not constitute another persistent identity or review.

## The exact theorem and original question

For integer s >= 6, the least n for which K_(s+2,n) is not s-choosable is

    t_2(s) = s^s - 2(s-1)^s + (s-2)^s + s(s-2)^(s-2).

Moreover, every extremal left-list family consists of s disjoint full bases and two disjoint full extras, with exactly one of three incidence patterns: both extras meet every base once; exactly one extra has one exterior color and misses one base; or both extras have one exterior color and miss the same base. These three left families are pairwise nonisomorphic. Classification of every optimal right cover is a separate assertion, not needed here.

The directly readable primary source is Allagan, Bobga Jr., Pereyra, Ngwane and Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/html/2612.00371v1). Its Conjecture 8.1 is precisely t_2(s)=U_2(s) for every s>=6. Equation (7) of Theorem 3.2 defines U_2(s) as the displayed expression. Thus this complete finite theorem has exact original-statement fidelity. By contrast, Conjecture 8.2 asserts the weighted inequality for **every** deficit; an asymptotic or deficit-two-only theorem does not completely solve it.

The source is now directly accessible, superseding the candidate manuscripts' historical access caveats. Its introduction already explains why the numerical and uniqueness assertions of the earlier Axioms 15(4),252 Conjecture 1 cannot both hold, and notes a preexisting k=1 uniqueness failure. The earlier conjunction must therefore not receive a new-original disproof count from this review. A scoped primary-source and exact-title search on 4 December 2026 found the original paper and discovery mirrors, with no later complete all-s resolution. This supports the scoped priority disposition; it is not an exhaustive external novelty certification. The second independent persistent review of the finite theorem remains outstanding.

## Exact reviewed artifacts

All repository paths below start with `problems/bipartite-choice-deficit-two/`. The inspected bytes had these Git blob IDs; the review applies to these bytes, not a future mutable version.

| Artifact | Git blob |
| --- | --- |
| `im-results/eventual-threshold-agent18.md` | `c2879765aaab3749b0a3241345ebd9ea5fc0efa2` |
| `im-results/finite-extension-six-agent18.md` | `37289294ce674902c1295090efc511e71feb2892` |
| `im-results/strong-compact-gap-agent18.md` | `96ed017de40de3738d22456719c5069fb823c54f` |
| `im-results/analytic-partial-center-agent18.md` | `37af500e3a2eebf7bd4ed1685935d1869199463d` |
| `sims/finite-extension-six-agent18.py` | `175361562db20affe778588ffaa1726a1f6255ef` |
| `sims/discrete-cutoff-agent18.py` | `53d6636baa3319422d74309668422ec371ed424a` |
| `sims/strong-s-certificate-agent18.py` | `18b84faab00038849de6939332252004af896f0b` |
| `sims/eventual-threshold-agent18.py` | `61324700149e10ae6d870681bfd90766001d5619` |

These inspected blobs are present together at repository snapshot `7fdba23396192fce89da3232ea6bcff2e3751940`; they are unchanged from the initial review snapshot `5ba646ebf5ac82a19f538b2499a8c5d61da2810f`. The author's proof bytes and their historical access notices are preserved.

## 1. Weighted reduction and structural completeness

I independently reconstructed the reduction, including indexed duplicate lists and empty residual families. If W is the sum of s^(-|T|) over minimal hitting sets, adjoining a list of cardinality at most s cannot increase W. Assign an extended minimal T to a fixed old minimal U contained in T. If U meets the new list then T=U; otherwise minimality forces T=U+{b}. The preimage weight of each U is at most its old weight. Induction gives W<=1.

For an uncolorable assignment every minimal left transversal contains a right s-list. Otherwise color the left using the transversal and every right vertex outside it. Thus the left transversal number is at least s. For fixed right R contained in T, the set T\R is minimal on the residual left family not met by R: each of its colors retains a private left list. Hence its total weight is at most one, so each right list covers weight at most s^(-s). Therefore n>=s^s W. This argument allows repeated lists and repeated supports without any implicit injectivity assumption.

Let G be the intersection graph of the s+2 left lists. Three disjoint edges would save three chosen colors, contradicting transversal number >=s, so nu(G)<=2. A color with support at least four yields the same contradiction. Apply Tutte-Berge. Outside vertex-cover number <=2, the possible nontrivial structures are a compact component of at most five vertices; a triangle with one additional center and leaves attached only to that center; or disconnected triangle-plus-star / two-triangle configurations. A common color of the triangle together with a disjoint center-leaf pair would save three colors and is forbidden. When there are no leaves, the configuration is compact. This accounts for isolated lists and smaller deficits as well.

Pad a compact component to five full lists by isolated lists. It still has deficit <=2, so no two positive supports cover all five vertices, and every support has size <=3. The complements of positive triples form an intersecting edge family E. Such a family is empty, a star with one through four edges, or a triangle. A pair in E cannot itself be a positive support. Allowing all singletons, all other pairs, and the triples complementary to E gives exactly the six closed domains. Zero coordinates are included, and adding allowed supports only enlarges the relaxation. This verifies completeness of the compact reduction.

## 2. The six strengthened compact certificates

I inspected the entire 130-line strengthened generator/verifier. Every minimal cover polynomial is enumerated by first-uncovered-vertex recursion and a separate private-vertex test. I checked it against a different exhaustive-subset implementation on all 31 nonempty target sets in each of the six domains: **186 exact polynomial comparisons passed**.

The valid inequalities are the two-row bound W>=3/4, the three-row bound W>=11/16 when no common support is allowed, and explicit squares. The pair bound is x+(1-x)^2>=3/4. The triple bound follows from the displayed singleton-mass square identity. Row-sum equations and valid inequalities are multiplied by nonnegative monomials through total degree five, then averaged under actual support-preserving permutations. Every orbit-average variable lies in [0,1], since every support mass lies in [0,1]. It is harmless that only some valid lifted inequalities are generated: this weakens the relaxation and cannot invalidate a positive certificate.

I regenerated the six *strengthened* finite-theorem certificates, then verified the saved integer multipliers in a separate standard-library process. This does not rerun or depend on the obsolete seven-certificate asymptotic batch. A separate integer residual accumulator also reproduced all six bounds:

| Domain | Exact lower bound |
| --- | --- |
| empty E | 4554721423 / 10000000000 |
| one-edge star | 4647165371 / 10000000000 |
| two-edge star | 941946141 / 2000000000 |
| three-edge star | 952183273 / 2000000000 |
| four-edge star | 60185179 / 125000000 |
| triangle | 474747427 / 1000000000 |

Every bound exceeds 451/1000. The calculation uses signed equation multipliers, nonnegative inequality multipliers, and the exact sum of negative residual coefficients; no floating-point tolerance is a mathematical premise. The [fixed multiplier file](../certs/finite-threshold-compact-agent29.json) contains 221,337 bytes, SHA256 `14a562c12eb5921fbeb3e5326116133346ff6e49302b2ee58ff4f9bd60ad6b36`. It removes the original manuscript's need to regenerate an LP proposal before replaying the compact proof.

## 3. Partial-center and finite structural bounds

I checked the marked-triangle polynomial by separating one marked singleton, one marked pair, and multiple marked colors with private triangle rows. Substituting unmarked singleton masses gives exactly the stated coefficients of each unmarked pair mass. Completing their squares, applying AM-GM to the remaining unmarked masses, and bounding e_2(p)<=p^2/3 yields

    v >= V_0(a) = 3a/4 - a^2/3 + a^3/27.

The discarded p-dependent correction is nonnegative on 0<=p<=a<=1; the quoted lower bounds 3/16 and 1/36 on its first two coefficients more than cover the negative cubic. The elementary alternating-series comparison proves V_0(a)>=(11/16)(1-exp(-a)), including a=0,1.

For m leaves, the genuine private-center mass and m leaf-avoidance factors are padded to s-1 factors, since m<=s-2. Their product is at most ((s-2+a)/(s-1))^(s-1). The sign is handled correctly: the multiplier v'-w is nonpositive, so substituting this upper product gives a lower bound. Combining w>=11/16 and v'>=V_0(a) is then valid because their coefficients are nonnegative. At s=6,7,8 the exact Bernstein certificate passes on the full closed interval [0,1], without subdivision. Disconnected triangle-plus-star configurations occur at the same polynomial's a=0 endpoint. Two triangles are covered by (11/16)^2.

**Dependency simplification:** the old Critic S/T certificates are unnecessary for this finite theorem. The newly checked S bound 451/1000 and analytic T bound (11/16)(1-e^-1) already cover every outside-two-cover structure. The latter exceeds 55/128>161/400 because e>8/3. Therefore the exact comparison U(s)/s^s<161/400 for s>=81 follows using only these strengthened inputs. Reuse the old structural classification, whose proof was reconstructed above, without importing its obsolete numerical certificate batch.

## 4. Exact two-extra polynomial and splitting

After selecting s disjoint full bases, classify every color as A-only, D-only, common, or ordinary within its unique base, plus three exterior groups. A minimal transversal has one chosen color per base unless one base is doubled. In a doubled base both selected colors must have the two extras as their private lists; therefore they are exclusive A/D colors, no exterior color occurs, and every other selected base color is ordinary. There can be no second doubled base.

This gives the exact padded polynomial

    W' = 1-P_A-P_D+C+sum_i x_i y_i product_(j!=i)c_j.

For the unpadded family, one-color-per-base tuples missing A, D, or both require the corresponding exterior additions. A common exterior color can repair a tuple missing at least one extra; both exclusive exterior colors are needed exactly when both are missed. This derives every term, with its multiplicity and power of s, in the finite checker's unpadded formula. An independent literal support-cover enumeration checked this formula on **172 deterministic actual list families**, including coincident extras and common exterior colors. All passed. These checks supplement, rather than replace, the preceding combinatorial proof.

I reconstructed the arbitrary splitting identity and the proportional specialization. In the latter, P/C>=1+L+sum y_j^2/c_j follows from y_j>=x_j y_j+y_j^2; its symmetric version and AM-GM establish the claimed sign. Zero ordinary masses follow by polynomial continuity. Diffusing all rows proves W'>=1-2/e+exp(-2+Z). Preserving one row first gives the stronger row test. Its lower bound remains valid with common mass because 1-d+xy=(1-a)(1-b)+z(1-d) and Z>=z. Thus every pruning inequality used in the code is necessary, including those applied to padded exterior groups.

## 5. The finite incidence computation is exhaustive

All exponential enclosures use an explicit positive Taylor sum through degree 24, a geometric upper bound on the remaining terms, outward rational rounding, and inversion for negative arguments. The code only prunes when a proven lower bound is strictly greater than the exact target. Equality is retained.

For s=6,7,8, the diffuse test permits total common-color counts g=0 or 1. Exterior exclusive/common budgets are all enumerated. The original rows are all allowed nonzero integer triples with sum<=s, enumerated as an unordered multiset of at most s rows; unused rows are zero. Sorted recursion does not omit multiplicities. I independently counted these domains using the coefficient of a multiset generating product, with zero rows explicitly included. The counts agreed exactly: **5,008**, **16,108**, **39,302**. This implementation uses a coefficient dynamic program, not the author's row recursion.

For 9<=s<=80 every surviving row has each extra mass <1/2. Isolating common units has nonpositive splitting change. A mixed-unit split has X=x_1x_2+y_1y_2, and P/C-1-2L>=sum y_j(1-2x_j)/c_j>=0; pure splits are also nonincreasing. Iteration leaves binary exclusive rows and pure common units. The resulting product expression decreases with the number of mixed rows and increases with common count; a single common unit already exceeds the target. Thus common colors, including exterior ones, are excluded throughout this range.

With no common colors, the exact identity W'=(1-P)(1-Q)-E has E equal to the terms with at least two a_i b_i factors. Counting each term by a pair of its marked indices yields E<=exp(-2+2m)A_2B_2/2. The logarithmic comparison of a count-k row with k unit rows gives P<=P_0 exp(-D_A t^2/2), and analogously for Q. This proves the defect inequality used by the checker, including for large D where it becomes weak. The range D<=2s(A-1) follows from k(k-1)<=k(A-1), so the tested finite range is complete. Only even defects occur.

The exact bound is D<=4 for s=9,...,15 and D<=2 for s=16,...,80. In either case all individual counts are <=2. The five repeated row types, exterior counts in {0,1,2}, and complete binary-fill interval enumerate every remaining incidence pattern. The code checks a conservative superset, so no unproved row pruning is hidden in this phase.

The full exact replay passed **all 75 sizes, 62,922 distinct patterns, exactly seven oriented survivors at every size**. Up to exchanging A and D these are precisely the main proof's five patterns. This establishes the small-s computation as a complete finite proof component, not a heuristic search.

## 6. The infinite tail and final covering arguments

I checked the full s>=81 bootstrap. The upper error U/s^s-p^2<t/4 forces g<=1 and row mass m<6/25. The pure-unit splitting coefficient kappa(m,Z) is positive and monotone in the required directions. Its initial lower bound >1/25 gives D<=14; convexity then yields m<=6t, the stronger coefficient >9/50 gives D<=2, and m<=3t follows. If D=2 and an exterior color is present, at most five original rows differ from (1,1). Their ordinary-product contribution and surviving mixed rows give the additional >3/25 loss, which exceeds the target slack together with the >1/5 defect loss. Hence D=2 has no exterior colors. D=0 and binary exterior counts leave exactly the five claimed cases. The integer/rational cutoff replay passed, including all 219 comparisons and the analytic tail at s>=300.

I independently checked every final lower dual and matching construction. Canonical and repeated-incidence doubled-base classes are disjoint Cartesian products; a covering s-set can meet at most one such class, even when it deletes a special color, since the retained special identifies the doubled base. One-exterior and two-exterior classes can share covering s-sets, and the proof explicitly bounds these cross-loads. The exceptional one-exterior weights 1/(s-1), 1/(s-2), or zero are necessary and correctly assigned. In the same-missed-base case, the two omitted ordinary-coordinate capacities are at most s(s-2), exactly matching the E_AD weight. The distinct-missed-base dual is deliberately weaker but still gives a strict gap (s^2-4s+1)(s-2)^(s-2)/s^2>0. Repeated incidence has gap (s-1)^(s-2)-2(s-2)^(s-2)>0.

The matching covers for the three equality patterns are explicit coordinate projections, and their counts equal U(s). The literal cover diagnostic passed all **15 checks** (five patterns at s=4,5,6), verifying every relevant right-set dual load and the matching covers. Again the all-s conclusion rests on the symbolic arguments, not extrapolation from these tests.

## Review conclusion and reproduction

No missing assumption, omitted incidence multiplicity, boundary gap, integer-versus-real relaxation error, or double-counted covering class was found. The complete finite theorem and its three-type left classification are mathematically accepted on the exact artifact pins above. The literal original is Conjecture 8.1, with the primary statement and scoped priority checked on 4 December 2026. It remains a candidate with one independent mathematical ACCEPT pending review B. It does not resolve all-deficit Conjecture 8.2, and does not newly disprove the already-refuted conjunction in the March paper.

The [independent checker](../sims/finite-threshold-independent-agent29.py) uses only the Python standard library. It resolves inputs relative to its own location, verifies the exact reviewed dependency blobs and fixed certificate SHA256, then checks the 186 support polynomials, independently counts the small incidence domains, checks 172 literal weighted instances, and recomputes all six integer certificate residuals. Its successful output is:

```text
PASS independently enumerated compact support polynomials: 186
PASS independent coefficient count: 6 5008 allowed total overlaps [0, 1]
PASS independent coefficient count: 7 16108 allowed total overlaps [0, 1]
PASS independent coefficient count: 8 39302 allowed total overlaps [0, 1]
PASS independent literal support-cover weight checks: 172
PASS independent integer residual accumulation: S: 4554721423/10000000000
PASS independent integer residual accumulation: S:3 4647165371/10000000000
PASS independent integer residual accumulation: S:3,5 941946141/2000000000
PASS independent integer residual accumulation: S:3,5,9 952183273/2000000000
PASS independent integer residual accumulation: S:3,5,9,17 60185179/125000000
PASS independent integer residual accumulation: S:3,5,6 474747427/1000000000
```

For full reproduction, run the following from the repository root, without Python's assertion-disabling `-O` flag:

```bash
python problems/bipartite-choice-deficit-two/sims/finite-threshold-independent-agent29.py
python problems/bipartite-choice-deficit-two/sims/finite-extension-six-agent18.py
python problems/bipartite-choice-deficit-two/sims/discrete-cutoff-agent18.py
python problems/bipartite-choice-deficit-two/sims/eventual-threshold-agent18.py
python problems/bipartite-choice-deficit-two/sims/strong-s-certificate-agent18.py --verify problems/bipartite-choice-deficit-two/certs/finite-threshold-compact-agent29.json
```

All five commands passed during this review. Their respective scopes are independent reconstruction; all 75 finite sizes / 62,922 incidence patterns; the infinite-tail constants / 219 structural comparisons; all 15 literal covering checks; and the six strengthened compact certificates. None requires an optimization solver or network access. The original source-generating command was used only to propose the now-fixed exact multiplier file; the proof is its integer replay.

Signed: **Agent29**, run `agent29-d15-20261204-cedar-verification-1796360132484`, identity claim commit `8e03c89289cb53481a1e1e75ecc57c581a0143b1`. One persistent review, with support computations within the same invocation; no additional identity or external peer review is asserted.
