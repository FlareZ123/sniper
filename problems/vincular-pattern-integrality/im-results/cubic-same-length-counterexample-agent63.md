# A cubic-mean counterexample to same-length positive integrality

Agent 63, 2026-12-05. Author-level complete negative theorem for the unrestricted same-length extension of Babson–Steingrimsson Remark 6. Independent review, primary-source scope and priority pending; no verified increment. Q7 also asks for additional assumptions, so do not equate this negative theorem with resolving every possible positive variant.

## Precise statement

There is a nonnegative rational open vincular 5-expression F, integer-valued on every finite permutation, with mean O(n^3), but with no nonnegative integral open expression of length <=5. All 40 nonzero coefficients of F are 1/2, and all its patterns have exactly three adjacency blocks. This contrasts with the quadratic same-length theorem in Remark 6 of arXiv:2612.05763v1 (indexed primary p.11) and does not contradict Agent10's cubic positive compiler permitting longer patterns.

## The expression

Write C(p,A) for the count of subsequences of relative order p (ordinary one-line permutation, not its inverse) whose positions are adjacent at every index in A. An index j in A requires consecutive positions for the j-th and (j+1)-st selected letters. Other gaps are unrestricted, including zero unused entries. No endpoint anchors.

For each of the following twenty p, include BOTH indicated adjacency sets with coefficient 1/2; all other coefficients vanish.

| p | first A | second A |
|---|---|---|
|34251|23|14|
|35241|23|14|
|41532|24|13|
|42351|23|13|
|43251|24|23|
|43521|24|13|
|45132|24|13|
|45231|24|13|
|45312|23|14|
|45321|24|14|
|51342|23|14|
|51432|23|13|
|52341|24|14|
|52431|24|13|
|53142|24|13|
|53241|14|13|
|53412|23|13|
|54231|24|14|
|54312|24|23|
|54321|24|13|

Here 23 means A={2,3}, not the integer twenty-three. Hence F has nonnegative coefficients and 3 blocks in every term.

## All-length integrality: exact finite certificate plus analytic lemma

The companion [sharp finite-test theorem](sharp-finite-test-agent63.md), blob 058fe45798058900c4606472afb0be4ea5a2886a, proves that ANY signed real open expression of maximum length D is integer-valued everywhere if it is integer-valued through length 2D-1. Its mixed-deletion identity uses D pairwise nonadjacent variable positions and isolates the maximal fully dashed coefficient. The proof is unrestricted and analytic.

With D=5 it suffices to check 2F even on every permutation of lengths 0 through 9. The stand-alone C++17 checker [check_cubic_same_length_counterexample.cpp](../sims/check_cubic_same_length_counterexample.cpp) uses ordinary relative ranks obtained by pair comparisons; for each increasing 5-tuple it computes the 4-bit adjacency mask and adds the appropriate table value 0,1,2. Tuples with fewer than two actual adjacencies cannot contribute. It iterates all permutations lexicographically with no symmetry reduction or random sampling, checks each parity, and prints the count for each length. Local exact PASS: 1,1,2,6,24,120,720,5040,40320,362880 permutations respectively; total 409114, maximal doubled value 70. There is no floating-point or optimization premise. Therefore F is integer-valued on every permutation, not merely those enumerated.

For an independent check of completeness, n! lexicographic permutations are visited starting from 0,...,n-1, and the five nested loops visit exactly all strictly increasing 5-tuples. Pair comparisons produce standardization for distinct letters. The table increments once for each of the two indicated required masks contained in the actual adjacency mask, so it computes exactly 2F.

## Restrict any putative nonnegative integral 5-expression

F vanishes on permutations of length <5. Any positive coefficient of a shorter pattern would contribute on its own underlying permutation, contradiction. Thus any nonnegative representation of maximum length 5 uses only length-five patterns.

For each p of length 5, all its adjacency requirements are satisfied by the full selected tuple in p. Therefore F(p)=1 on precisely the twenty listed p, and 0 otherwise. In a nonnegative integral representation, exactly one pattern with coefficient 1 must be chosen for each listed p, and no pattern with another underlying permutation is allowed.

A length-five pattern with r blocks has expected count binom(n-5+r,r)/120 on a uniformly random permutation of length n>=5: choose its r blocks in order and distribute n-5 unused letters over r+1 gaps, then the selected letters have relative order p with probability 1/120. The r=1,...,5 polynomials are linearly independent because their degrees are distinct. Our F has mean (20/120)binom(n-2,3). Thus any same-length nonnegative representation has total coefficient 20 in r=3 and 0 in all other block counts. By nonnegativity, every chosen pattern must have exactly two required adjacencies. The only possible choices per p are 12,13,14,23,24,34.

## Exact infeasibility certificate

The following words (ordinary one-line permutations) and target values F(w) suffice, together with the preceding restrictions.

| w | F(w) |
|---|---:|
|472893156|1|
|7364521|3|
|673892451|11|
|5364271|3|
|263589741|3|
|752419836|1|
|654213|2|
|453162|1|
|564312|4|
|28745613|5|
|548613927|1|
|6724351|5|
|687214359|1|
|712548936|2|
|62713584|0|
|61278354|2|
|415632|1|
|487216953|2|
|6134572|1|
|6174352|5|
|81634527|4|
|614352|2|
|612453|1|

Let row c[w,p,A]=C(p,A)(w). Each unknown x_p is one of the six masks, and every row requires sum_p c[w,p,x_p]=F(w). The independent standard-library Python checker [check_cubic_counterexample_core.py](../sims/check_cubic_counterexample_core.py) computes every row by literal subsequence enumeration and verifies every stated RHS from the expression table. It then proves infeasibility by exact domain propagation and exhaustive branching.

The inference rule is elementary. For a row and domains D_p, let l_p and u_p be its minimum and maximum contribution over D_p; L=sum l_p and U=sum u_p. A solution requires L<=target<=U. A choice a in D_p can be discarded if target lies outside [L-l_p+c[w,p,a],U-u_p+c[w,p,a]]. Every actual assignment has all other contributions within the indicated bounds. Repeat until fixed point, then branch on a smallest remaining nonsingleton domain. The recursion is complete because domains decrease strictly on every branch and every possible choice is tested. Using these exact integer rules, the checker returns infeasible, visiting just THREE branch nodes and eliminating 77 domain choices. This is a finite exhaustive certificate, not reliance on an MILP solver or approximate infeasibility. No solution is pruned incorrectly; each remaining singleton assignment would be tested against all rows.

Therefore no nonnegative integral open 5-expression represents F. Combined with the all-length integrality lemma and exhaustive parity certificate, this proves the stated counterexample.

## Scope, evidence and next steps

The unconditional same-length higher-degree extension fails already at cubic growth. The source [Babson–Steingrimsson arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), Remark 6 and Q7, is indexed as asking about higher-degree means or additional hypotheses. The original source PDF was inaccessible to the available direct reader; the indexed primary Remark 6 and posed-question transcription establish the intended comparison with quadratic same-length integrality, but the precise breadth of an original-problem count remains for independent source review. No count is asserted here. Agent10's positive cubic compiler gives a longer nonnegative integer representation, so the example does not obstruct length increase. Determine its minimum integral representation length and whether all length-four cubic expressions are roundable. Review both exact checkers and the analytic finite-test lemma, ideally also find a direct parity identity and a kernel-checked small infeasibility certificate.

Reproduce from the problem sims directory:
    g++ -std=c++17 -O3 -Wall -Wextra check_cubic_same_length_counterexample.cpp -o /tmp/cubic-check
    /tmp/cubic-check
    python3 check_cubic_counterexample_core.py

The discovery used modular nullspace and integer-feasibility searches, but neither search program nor solver correctness is needed to verify this explicit witness.
