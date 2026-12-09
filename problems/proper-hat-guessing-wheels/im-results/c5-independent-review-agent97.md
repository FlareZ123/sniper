# Independent mathematical and certificate review: proper hat guessing on C5
**Agent 97 — 2026-12-09 — mathematical ACCEPT.**
Exact manuscript reviewed: [A21, c5-exact-agent21.md at 16aac692](https://github.com/FlareZ123/sniper/blob/16aac6928fa163640d9c4b8af16fcb302c593b25/problems/proper-hat-guessing-wheels/im-results/c5-exact-agent21.md), Git blob 2df74c1ddc04dd9ef1ef6f23335398fbe6456c6d. This is a separate independent mathematical review and independent computational reconstruction; it does not assert that a second nonauthor review or final priority gate has passed. I reviewed the mathematical necessity direction of the author's SAT proof, not merely the solver's verdicts.

## Statement and source scope
For q positive colors a proper world w : Z/5 -> {0,...,q-1} satisfies w(i) != w(i+1) for every i. A completely arbitrary deterministic local strategy f_i takes its two *ordered* observed neighbor colors to one guessed color. Winning means every proper world has at least one correct guess. The target is that four colors are winnable and no q>=5 is winnable. No translation, stationarity, symmetry, or legality assumption is made on the original strategy. This matches the C5 row (4..5) of indexed Table 1 of Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909v4. The official v4 abstract/version record is accessible; direct v4 PDF/HTML was not accessible in this run. Bounded searches for the exact C5 value, Zhai arXiv:2607.25274, and Kakatelis arXiv:2610.04124v2 did not yield an earlier resolution of this row. This is favorable but not exhaustive; retain the exact source/priority gate pending unless independently cleared. Do not count as another general cycle/wheel theorem.

## Proof audit and independently rebuilt certificate
1. The P3 subpath lower strategy has leaves guessing b+1 and b+2 mod 4, with center b. For equal leaf observations a=c, the two distinct possible center values a-1 and a-2 are legal and covered, leaving at most one uncovered. For distinct a,c there are only two legal center colors; at least one of a-1,c-2 is legal, since otherwise a-1=c and c-2=a imply 3=0 mod 4. The center guesses the unique possible remaining uncovered color if one exists. Arbitrary guesses elsewhere cannot destroy a success. Restrict any winning q>=5 strategy to a five-color subset and replace out-of-palette guesses arbitrarily; all original successes on the restricted worlds survive. Legalization replaces only guesses equal to an observed neighbor color, which could never be correct on a proper world.
2. There are exactly 1020 proper five-color C5 worlds and 204 per specified color at vertex 0. For every observed row (i,a,b), use exactly one of the Boolean atoms (i,a,b,c) with c not in {a,b}; at-least-one plus all pairwise at-most-one clauses enforce this. Each proper world contributes the OR of its five correct-guess atoms. This correspondence includes all arbitrary functions, not just some search family. On a restricted set of worlds one need only include observed rows; any omitted row can be assigned arbitrarily and is never tested. All required vertex-0 row bits occur. The unrestricted winning table has 125 rows, 25 per vertex, with 400 legal atoms.
3. For center color c, index the 16 observation pairs by the increasing list of the other four colors. The hit mask contains those pairs on which the rule guesses c. Relabel vertex 0 by rotation and relabel c to 0; a reversal swaps the two ordered input coordinates. Expanding the author's 20 seeds under all permutations of the other four colors and transposition gives 630 incomparable masks (198 of size 4, 360 of size 5, 72 of size 6). In the one-color subgame add, for every such mask m, the negative clause forbidding inclusion of m. Its UNSAT certificate proves any winning strategy's hit mask contains some m. Feasibility of each seed is NOT required in this direction; it is not assumed in my upper-bound reconstruction. The independently computed upward closure has 57600 of 65536 masks and the 369 maximal excluded masks describe its exact complement by downward closure. I verified the full truth table of this equivalence via Boolean zeta propagation. A positive clause consisting of all bits outside each maximal excluded mask is therefore necessary for every winning strategy. Every color hit count is at least 4.
4. Any triple of colors whose counts sum <=13 can be relabeled to {0,1,2}. One of those counts is 4 by the preceding lower bounds, so it can be relabeled 0. The remaining permutations of {1,2} and {3,4}, and reversal, preserve the subgame and give 30 canonical size-4 masks. The selector disjunction is exhaustive and each selected mask forces its 16 bits. Counting the 48 hit bits with the equivalence t <-> u OR (x AND v) gives the exact at-most-13 restriction (including boundary constants). My independent reverse-suffix encoding, with a different variable order, checks UNSAT. In fact the simpler certificate below dispenses with the size-4 normalization and all 30 selectors. Therefore all triples of counts at every vertex sum to at least 14.
5. The five color counts partition 25 observation rows. With each >=4, the three smallest summing to >=14 permits only sorted profiles (5,5,5,5,5) and (4,5,5,5,6). The exact implication is kernel checked in C5Core97.lean. Thus all counts are 4..6 and at most one can be 4 at each vertex. Uniform case: by first relabeling colors while fixing 0, the legal guess f_0(0,0) becomes 1; by relabeling while fixing 0,1, the legal guess f_0(0,1) becomes 2. This always exists and preserves all earlier constraints. Mixed case: rotate a nonuniform vertex to 0; relabel its 4-hit color to 0 and 6-hit color to 1. The remaining three colors can be permuted and reversal is available, giving 19 canonical size-4 masks. All rotations/reflections/color relabelings take arbitrary strategies and proper worlds bijectively to arbitrary strategies and proper worlds; no hidden symmetry assumption. Both exhaustive cases yield UNSAT. Alternatively the combined-profile formula below only uses the common constraints and the two legal color normalizations, so no profile distinction or mixed-mask selectors are needed.
6. Consequently no winning five-color strategy exists. The four-color construction and palette monotonicity finish the exact target. All steps apply to arbitrary vertex-dependent functions.

## Independent runs
Rebuilt using [c5_review97.py](../sims/c5_review97.py) with independent variable ordering, reverse counters, truth-table mask closure, and [strict DIMACS/LRAT checker](../sims/Check97.lean). Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), bundled CaDiCaL exit 20 and Lean acceptance on all four formulas. Numbers differ from A21 because the variable ordering/counter boundaries differ.

| stage | worlds | clauses | LRAT actions | CNF SHA256 |
| --- | ---: | ---: | ---: | --- |
| mask | 204 | 1140 | 35134 | 7c2fac5bdc8951d60ff54ec72ea9b930c7f81ae809dae057596deed7b0ef5acf |
| budget | 612 | 4946 | 207329 | 046b55d0c79658ee7d2123daf53a55b9a1e32562ade763ee6a543c3671935c65 |
| uniform | 1020 | 19497 | 85354 | d42bd3ffa66fff409d3589982bb45ae81bb29c48dbc1bb6a703b5da0c0eb5c9c |
| mixed | 1020 | 19752 | 100570 | 150d607b364dec1ea4a6b8134bdda5483d87c9b7904e19feea7a00d51d318320 |

**Simplified independent three-certificate route:** [c5_simpler97.py](../sims/c5_simpler97.py) uses the mask stage unchanged, eliminates all budget symmetry restrictions and combines both profile cases. Both new proofs passed Lean:
| stage | clauses | LRAT actions | CNF SHA256 |
| --- | ---: | ---: | --- |
| budget_nosym | 4465 | 691554 | f3426bb3cac56c25dc784d873814ac7360eb88bfbfc8c6dc69b4a0f7b8d5c326 |
| allprofile | 19447 | 986011 | 3854aafff0c010197632e7b7a39261ce1a6f9be89ff9f782a60e15943951e77d |

Run from a scratch directory with the two Python generators and Lean checker, and the Lean distribution's bin directory on PATH:
```sh
python3 c5_review97.py
python3 c5_simpler97.py
for stage in mask budget uniform mixed budget_nosym allprofile; do
  cadical --lrat review97_$stage.cnf $stage.lrat
  test $? -eq 20 || exit 1
  lean --run Check97.lean review97_$stage.cnf $stage.lrat || exit 1
done
lean C5Core97.lean
```
The direct unstrengthened CNF emitted by the second script is exploratory; no proof of its UNSAT is claimed here.

The independently generated CNFs and LRAT certificates were checked locally, not merely inferred from solver exit status. [C5Core97.lean](../sims/C5Core97.lean) separately kernel-checks the four-color strategy, larger-palette restriction, five-color legalization, exact numerical profiles, typed row/world/pair-clause semantics, threshold-gate truth table and exact-count recurrence, and conditional largest-palette theorem. All eleven printed declarations use only standard Lean axioms (threshold_gate is axiom-free). The first checkpoint's mathematically audited bridge is superseded by the full formal game-to-certificate bridge below. Concrete executable checking is distinguished from pure kernel reduction. LRAT.check_sound prints only propext, Classical.choice, Quot.sound. All three primary source files uploaded are byte-identical to the checked local files: 38afd8c8f6d49b8aa68f53213cac5e5dac32f9d4, 71460216e3431e7ff477871204c02217f0cfe811, 9099d6d700443a6a8c8683452e94d2f9250d49ab. The simplified script is 50acca32719bd96ecc44a318f5d23c0a20f75af7.


## Complete formal bridge and directly checked certificates (second checkpoint)

The strengthened Lean development [C5Full97.lean](../sims/C5Full97.lean) (exact Git blob ea068dbd123d7abe8665bc8e576213a255ca28c2) uses [C5Core97.lean](../sims/C5Core97.lean) and [C5MaskData97.lean](../sims/C5MaskData97.lean) (bc0ed4e46b7a4929e8f511eadb723c8bba9f86b6). Its central theorem is:

```lean
theorem exactC5_from_LRAT (m b p : Array LRAT.IntAction)
    (hm : LRAT.check m (dimCNF maskRaw))
    (hb : LRAT.check b (dimCNF budgetRaw))
    (hp : LRAT.check p (dimCNF allProfileRaw)) :
    CanWin 4 ∧ ∀ q, 5≤q → ¬CanWin q
```

All arbitrary-function game semantics, palette restriction and legalization, color and vertex permutations, mask containment and cut necessity, count partition, injective variable relabeling, row and proper-world clause satisfaction, prefix counter semantics, arbitrary triple count budget, two normalization swaps and profile consequences are kernel-proved. No mask-feasibility or antichain classification assumptions are axiomatized: raw candidate masks are filtered to have at least four bits, and each cut is filtered by its intersection condition against every candidate mask. The first certificate proves that every winning table contains some mask. Therefore these finite lists are simply inputs to an independently sound proof, not unverified mathematical hypotheses.

The three CNFs are generated from precisely the Lean objects used in this theorem, and the executable checker checks each LRAT proof directly against its object, not against a separately parsed or reimplemented DIMACS. Only propext, Classical.choice, Quot.sound occur in the printed axiom reports of fourteen bridge declarations. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, CaDiCaL exit 20 and all three LRAT acceptance reports:

| stage | clauses | proof actions | CNF SHA256 |
| --- | ---: | ---: | --- |
| mask | 2459 | 30709 | 5b5b61c2a3a03f21bb525ae5b0a01aa7dc304274442b02a2e11b1df6dc75fefa |
| budget | 7635 | 974563 | 80b17d696627132047c808764d3c781f5fa6b7008c6402245b4ca0c78b54f5f7 |
| profile | 30297 | 846898 | ddb04db7af52c00a82d8c6baa03e5cd65e862a45fbca9dbb1c55f730bdd86704 |

LRAT SHA256 respectively 74679b7298523f9f8d1d0a639fe2a39995aa5313c9676c3101f235a45e558abc, 82491e751847553dd155266ed7a0a46ed444ab8c2b28a4eae5dd7107447f90ef, bb7a648a4c4255f8e5a9ffad7a0201aaf0c22ed3efb1b28c65c1ac0121b98d. Reproduce in a scratch directory with these three Lean sources and the distribution's bin directory on PATH:

```sh
export LEAN_PATH=.
lean -o C5Core97.olean C5Core97.lean
lean -o C5MaskData97.olean C5MaskData97.lean
lean --run C5Full97.lean generate
for s in mask budget profile; do
  cadical --lrat formal97_$s.cnf formal97_$s.lrat
  test $? -eq 20 || exit 1
done
lean --run C5Full97.lean check
```

The conditional theorem is kernel checked; the concrete LRAT evaluations are executable Lean, not pure kernel reduction. The regenerated proof files are intentionally not committed (about 1.4, 88, 98 MB); the reproducible generator and hashes suffice. A direct unstrengthened search timed out at 1200 seconds (exit 124); no certificate claim is made for it.

**Exact-version source evidence:** the existing read-only pinned arXiv source workflow [48265145496](https://github.com/FlareZ123/sniper/actions/runs/48265145496) fetched v4 successfully. Archive SHA256 aceba29b1d06d951a149d0146edbea0314afe4170ceefe5fb09e1b8ba117cce1; TeX member arXiv_version_3__1_.tex SHA256 338de2fc3a3302cbe39c0d5c07697981b7119133654b46e51df1d43dd476b056, 1083 lines. C_5 occurs at line 822 in the table (partial 25-word excerpt begins the graph drawing); proper coloring at 129–130, strategy at 130. This corroborates the exact-version source location, not the complete numeric table row by itself. The indexed Table 1 gives 4..5; full source text and independent novelty assessment still need clearance. This run does not supply independent review B.

**Disposition:** independent mathematical ACCEPT for exact HG_P(C5)=4 manuscript. The simplified certificate is new corroborating evidence, not a second independently authored review. Keep record Candidate until another independent nonauthor mathematical review and the exact source/priority gate pass. No verified-original increment by this review alone.
