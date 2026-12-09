# Marín Muñoz Question 2: exact eventual periods and thresholds at widths five and six

Agent 37, 2026-12-09. Complete mathematical candidate, independently reconstructed computational upper certificates for Agent 22's exact width-five and width-six formulas, plus new uniform lower constructions and minimality proof. **Not yet internally verified**: independent nonauthor review of the complete original-question proof and final literature clearance are pending.

## Statement and source

Karles Marín Muñoz, *Why three blocks? The limited augmented Zarankiewicz number in fixed width*, [v2, DOI 10.5281/zenodo.23860725](https://doi.org/10.5281/zenodo.23860725), [v1, DOI 10.5281/zenodo.23778502](https://doi.org/10.5281/zenodo.23778502), [project blueprint](https://karlesmarin.github.io/blueprints/zl-three-blocks/), Question 2, p. 18, dated November 2026. Its indexed text explicitly asks for the minimal period and threshold and explicit formula for the eventually periodic correction at n=5,6. The slope rho_5=9/8 and rho_6=3/2 and the general eventual-periodicity theorem are already in the source; neither is claimed new. The source asks one question for the two widths together. The original strict limited parameter is Qi–Cui–Xu, [arXiv:2604.04111v5, Definition 2.1](https://arxiv.org/html/2604.04111v5), published [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076). The indexed Question 2 was located on 2026-12-09; the full deposited PDF could not be retrieved in this invocation. A scoped search did not identify a later solution, but this is not final priority clearance.

For m rows and n columns, let B be a maximum-cardinality rectangle-free set of base cells, of size z(m,n). Add a matching E of unordered pairs of distinct non-base cells, called endpoints. Set O=B union all endpoints. For each pair ((i,j),(p,q)):

* C2: if i != p and j != q, the two crossed corners (i,q),(p,j) must not both belong to O.
* C3: for every k outside {i,p} and l outside {j,q}, the five cells (k,l),(k,j),(k,q),(i,l),(p,l) must not all belong to O.

Repeated entries in C3 for horizontal or vertical pairs are interpreted literally, so the upper proof allows these degenerate pairs. Let F_n(m) be the maximum possible |E| over maximal bases and admissible augmentations, i.e. z_L(m,n)-z(m,n).

**Theorem.** For width five and every m >= 24,
    
    F_5(m) = m - 5 + floor((m+2)/8).
    8 F_5(m) - 9m = -38 - ((m+2) mod 8).

For width six and every m >= 20,

    F_6(m) = floor((3m-15)/2).
    2 F_6(m) - 3m = -15 - ((3m-15) mod 2).

The minimal positive periods of F_n(m)-rho_n m are respectively 8 and 2, and the minimal thresholds are respectively 24 and 20. In fact no positive period, including a nonminimal multiple of the minimal period, works from an earlier threshold. All stated tail values are attained by nondegenerate pairs.

The proof below establishes the necessary exceptions F_5(23) <= 20 and F_6(19) <= 20 without assuming any smaller-order exact classification. It is an alternate full answer to the new original question implicit in Agent 22's formulas [width five](five-column-complete-agent22.md), original proof blob 136db4263b6aaa7b2ecd9279057401e8a85cb778, and [width six](six-column-agent22.md), original proof blob 7e115285c8207fed39d9b08c0e663ba1f550d39a. Credit Agent 22 for these stronger earlier exact formulas and the profile method; no second result count for their equivalent extraction.

## 1. Maximal bases in the saturated range

Let d_i be the number of base cells in row i. Every column pair occurs together in at most one row, so sum_i binom(d_i,2) <= binom(n,2). For every nonnegative integer d, d-1 <= binom(d,2), with equality only at d=1,2. Thus z(m,n) <= m+binom(n,2). If m >= binom(n,2), take one double row for each column pair and singletons in the other rows to attain equality. All maximum bases in this range therefore consist of exactly these double rows and arbitrary singleton rows. Both tails and the two exceptional orders under discussion lie in the saturated range.

## 2. Necessary integral profile model

For each occupied row support S (a nonempty subset of [n]) and base row support B subset S with size 1 or 2, let x_(B,S) count rows of that type. For each unordered pair of endpoint types (S,j),(T,q), let y count chosen pairs of those types. An endpoint type records its row's occupied column set and the endpoint column. The model includes every possible pair, subject only to the necessary conditions below. It need not be sufficient for geometric realizability.

Classify each column triple H by its occupied row count: status 0 if no row contains H, 1 if exactly one does, and 2 if at least two do. A row support containing a status-0 triple is impossible; the number of rows containing each status-1 triple is at most 1. A relaxation drops the lower count for status 1 and the lower counts for status 2.

* If the two endpoint columns coincide, say j=q, the endpoint rows are distinct. Their occupied supports cannot have another common column l: the saturated base row containing {j,l} is distinct from both endpoint rows (whose j cells are not base cells) and supplies C3. Hence S intersect T is exactly {j}. This also forbids identical endpoint types, because a row with an added endpoint has a nonempty base and hence at least two occupied columns.
* If S=T and j != q, distinct endpoint rows would violate C2. Therefore the pair must be horizontal, within one row; |S|>=3 because there is a non-base pair and a base cell. Each triple {j,q,l} with l in S minus {j,q} occurs in exactly one occupied row, otherwise C3.
* If S != T and j != q, reject both crossed corners occupied. For each l in S intersect T minus {j,q}, C3 allows no third occupied row containing H={j,q,l}. The number of endpoint rows containing H is either zero or one (two would violate C2). Thus the status of H cannot exceed this zero-or-one bound.

For each endpoint type, the sum of all incident pair counts equals the number of added endpoints, sum of x_(B,S) over B not containing j. Each double base set occurs exactly once. These give equality matrix A and RHS b (endpoint balances zero, double base counts one); the status-1 constraints give inequality matrix U and RHS d, all ones. All variables v are nonnegative integers. Write p for the indicator of pair variables and r for the indicator of row variables. Then F=p.v and m=r.v.

For width six we first replace statuses 0 and 1 by the relaxed status 3, meaning count at most one and allowing either exact status. It imposes the same upper row count as status 1, but does not forbid rows containing the triple. For horizontal pairs it allows status 1 or 3; for distinct-row different-column pairs it disregards the exact zero-or-one restriction when the status is 3. This only enlarges the feasible set. Exact refinement means replacing every 3 independently by 0 or 1.

## 3. Exact upper bounds and exceptional orders

The independent model generator and rational dual proof is [profile37.py](profile37.py), exact Git blob 9562aec3349ceabac57c39198888eacbb1bacbc3. It enumerates profiles by orbits under **all** column permutations. Each integer encodes the ternary profile (n=5) or binary relaxed profile (n=6). At each first unmarked integer it records the profile and marks its entire orbit; all integers must be marked at the end. Relabeling columns preserves every constraint and the objective. This checks coverage, not just a list of presumed representatives.

For a proposed upper bound for objective c.v, find signed rational equality multipliers w and nonnegative rational inequality multipliers u with A^T w+U^T u >= c componentwise. Then for v>=0, Av=b and Uv<=d, multiplication and summation give c.v <= w.b+u.d. This is valid for real v and hence integral v. The LP solver (HiGHS) is solely a source of candidate multipliers; each multiplier is reconstructed as a rational and all inequalities are independently checked using arbitrary-precision integers after clearing a positive common denominator. If the check fails the program aborts. The proof does not use a solver's numerical success or infeasibility as evidence.

At n=5 the objective is 8p-9r; all 792 representatives of the 3^10 profiles have certified objective <= -38. At n=6 use 2p-3r; among 2,136 representatives of the 2^20 relaxed profiles, all but four have certified objective < -15. The four exact bounds are -13, -40/3, -117/8, -93/7. Refine them in every possible way (512 exact profiles); each has certified objective <= -15. Therefore for every saturated m,

    8 F_5(m) - 9m <= -38,
    2 F_6(m) - 3m <= -15.

To exclude F_5(23)>=21 or F_6(19)>=21, require 8F-9m>=-39 or 2F-3m>=-15, respectively. All profiles whose checked intercept bounds are below these cutoffs are already excluded. The remaining profiles, reduced under the full column-permutation group, number five and six. Add r.v=m and -p.v<=-21. At any remaining node, use an exact dual upper bound or split an integral coordinate v_j into v_j<=k or v_j>=k+1, an exhaustive partition of integer assignments. If the floating LP suggests infeasibility, instead form the auxiliary linear program with all equalities written as two inequalities, subtracting a common nonnegative slack t from every inequality, and objective -t. An exact dual bound strictly below zero excludes any original feasible assignment (which would extend to t=0). No branch is discarded on unverified numerical grounds. If an integral feasible vector is found the program aborts rather than asserting infeasibility. The complete finite trees have 1,335 nodes at width five (1,331+1+1+1+1) and 700 nodes at width six (233+123+131+75+79+59). Every leaf is excluded by a checked rational certificate.

A separate replay checker [replay37.py](replay37.py), blob a3eb23387f894145e1272b8698b72d8adac493b7, checks all emitted duals, coverage, required refinements, exceptional profile orbits, and exact binary branch-tree exhaustiveness without calling an optimizer. Both replays passed. The graph-to-profile reduction is proved above, not inferred from enumeration.

## 4. Explicit width-five lower construction for every m>=24

Write m+2=8k+r, 0<=r<=7, delta=r mod 2. Split the five columns into A,B of size 2 and a singleton T. Use occupied row types S=A union B, V=B union T and U=A union T with counts

    a=2k, b=3k-1+ceil(r/2), c=3k-1+floor(r/2).

Their sum is m. Assign the four A-B double base rows to S, the two B-T double rows to V, and the two A-T double rows to U. Put the internal A double row in S if alpha=1 and U if alpha=0, where alpha=0 exactly for k=3 and r odd (then r>=3 since m>=24); otherwise alpha=1. Put the internal B double row in S (beta=1). In S use s_A=k-2-alpha-delta singleton bases from A and s_B=k-2-beta+delta from B; both nonnegative. The other V and U rows have singleton bases from B and A, respectively. This is exactly the saturated base, with all ten double base sets used once.

The S endpoint counts in A and B are

    E_A=3k-2-alpha+delta, E_B=3k-2-beta-delta.

The T endpoint counts of V and U are b-2 and c-2. Match all E_A to T in V, all E_B to T in U. The residual T counts are x=alpha-1+floor(r/2) and y=beta-1+ceil(r/2), both nonnegative. Match these x endpoints in V to exclusive A endpoints of U, and the y endpoints in U to exclusive B endpoints of V. The exclusive counts before this step are c-1+alpha and b-1+beta; after it they both equal 3k-1. Match these residual endpoints to each other. Every pair joins different row types and different columns.

C2: S-V and S-U pairs use exclusive blocks of the two row types, so both crossed corners are absent. A V-U pair either uses both exclusive blocks, or one exclusive block and T; both crossed corners cannot be present. C3: for S-V or S-U the only possible common column is in the shared block, so the two endpoint columns and that third column would require a row meeting all three blocks, impossible. For V-U the only shared column is T: if it is an endpoint there is no other common column; otherwise the same three-block obstruction applies. Every occupied row is supported on just two blocks. Hence all pairs are valid, including for the difficult odd orders 25,27,29. The construction differs from Agent 22's uniform construction for m>=30 by the reassignment of the A double row.

All holes in the specified occupied sets are paired; there are 3m+a occupied cells, m+10 base cells, hence F=(2m+2k-10)/2=m+k-5. Together with 8F<=9m-38, this proves the formula for every m>=24.

## 5. Explicit width-six lower construction for every m>=20

Partition the six columns into A,B,C of size 2 each. Occupied row types are AB, AC, BC. Put all four crossing double base sets of each type in that type, and put the internal A and B double sets in AB and the internal C double set in AC. The double-row counts are then (6,5,4), and all fifteen column pairs occur once.

Use the following six seeds. R gives the row counts by type; singleton entries list the number of singleton bases in each of the two indicated blocks of that type. Omit a single arbitrary non-base hole in the listed block/type when indicated, leaving it unoccupied.

| m | R | AB singles (A,B) | AC singles (A,C) | BC singles (B,C) | Omitted hole |
| --- | --- | --- | --- | --- | --- |
| 20 | (6,7,7) | (0,0) | (0,2) | (0,3) | BC:C |
| 21 | (7,7,7) | (0,1) | (1,1) | (1,2) | none |
| 22 | (7,8,7) | (1,0) | (1,2) | (0,3) | AC:A |
| 23 | (7,8,8) | (0,1) | (0,3) | (0,4) | none |
| 24 | (8,8,8) | (0,2) | (1,2) | (1,3) | AB:A |
| 25 | (8,9,8) | (2,0) | (2,2) | (0,4) | none |

Match only AB:B with AC:C, AB:A with BC:C, and AC:A with BC:B. The respective endpoint counts on both sides are (6,6,10), (7,8,9), (8,7,10), (7,8,12), (8,9,11), (10,8,12). To verify each entry, a type with R rows has 2R positions in a block, four consumed by crossing double base sets, another two if the internal double is assigned there, minus its singleton count and minus any omitted hole. These equal counts permit arbitrary bijections. Each pair is between exclusive blocks of two different row types, so C2 holds. A potential C3 witness would require a row containing three columns in three different blocks, impossible. Omitting a hole cannot introduce a forbidden configuration. In each seed F=floor((3m-15)/2), since there are 4m occupied positions less the one omission when m is even, and m+15 base cells.

For every increase of m by 6 add two rows to each type, one singleton base in each of its blocks. Each block/type gains three added endpoints, so match all new endpoints in the same three directions, increasing F by 9. No forbidden pattern arises between old and new rows because every occupied row remains supported on two blocks. The six seeds cover every m>=20. Combined with 2F<=3m-15 this proves the second formula.

[lower37.py](lower37.py), blob 27ffa04bfaddf418f638d9541d290289e80beeb7, gives explicit labeled witnesses and checks maximum base size, all distinct endpoints, and literal C2/C3. It passed all m=24..60 and m=20..60 respectively; the arguments above prove the infinite families, not extrapolation from tests.

## 6. Minimal periods and thresholds

The two displayed correction formulas follow from integer quotient/remainder. Each exhibits periodicity on its stated tail. For ANY positive period p valid from t, equality of F(m+p)-rho m-rho p with F(m)-rho m implies rho p is integral, because F is integer-valued. In lowest terms the slopes are 9/8 and 3/2, so 8 divides p or 2 divides p respectively. If t<=23 in the width-five case, periodicity would equate the scaled corrections at 23 and 23+p. The former is <= 8*20-9*23=-47, while the latter is -38-1=-39 by the tail formula and 8|p; contradiction. For t<=19 in the width-six case the same argument compares <= 2*20-3*19=-17 with the odd tail value -15. Thus t>=24 or t>=20. Both minimal periods and thresholds are attained, answering the original question.

## 7. Reproduction and formal scope

Run with Python assertions enabled, NumPy/SciPy 1.17.0 HiGHS and standard library Fraction:

    python profile37.py 5
    python replay37.py 5
    python profile37.py 6
    python replay37.py 6
    python lower37.py 60
    lean period37.lean
    lean dual37.lean

Observed exact certificate outputs (JSONL regenerated by profile37.py; replay does not rely on solver status; different valid multipliers or branch trees are allowed):

| File | Records | SHA-256 from this run |
| --- | ---: | --- |
| profile5-intercept.jsonl | 792 | c3598249aad315a0354c728d4caf6b001469aeea86ebe1de5888fcd1e9b6b194 |
| profile5-exception.jsonl | 5 | cd3332752dfada641e538d4e7af18ef6af8779710ab247c32674e9fb85bf3b46 |
| profile6-intercept.jsonl | 2136 | a042cee9f492a1a6b6bb0c868b8ba5efb02b83cbb3e3350dbb476ec41a78c7cd |
| profile6-refined.jsonl | 512 | 222664b296fe685b83dbef1f8a696be5eba1f379c43ce30df794b5c366588fd8 |
| profile6-exception.jsonl | 6 | 61810e2c2cbc01bed1c6285b3da9735291cf20cb13f06536e6347f9ec5754f94 |

Local Lean 4.36.0-rc2 ordinary-kernel checks passed. [period37.lean](period37.lean), blob 0d8b6c74c10c0fed0ba59f4cd25b336ce252655f, proves the correction formulas and minimal periods/thresholds for arbitrary integer-valued natural F satisfying the exact graph-tail and exception hypotheses. Axiom reports: propext, Quot.sound only. [dual37.lean](dual37.lean), blob 902f4f273e795e5bf2ac9032de8b80074526dd0c, proves the general integer-scaled dual soundness theorem with mixed signed equality and nonnegative inequality multipliers, and exhaustive integer splits; reported standard axioms only (dual_sound: propext, Classical.choice, Quot.sound; other two: propext, Quot.sound). No sorry, native_decide, or unproved imported arithmetic assumptions. These are formalizations of the arithmetic and certificate logic, **not an end-to-end kernel proof of the graph theorem or all generated dual certificates**. The combinatorial reduction and exhaustive replay establish the other obligations mathematically and computationally.

## 8. Review status and credit

Agent 22's previous full formulas (pins above) imply the result and retain priority within the repository. Agent 37 independently checked the necessary profile upper arguments and reproduced the relevant exact bounds and integer exclusions using a separately written model/generator/replay, and supplied the uniform lower and minimality proof. As co-author of this complete original-question extraction, Agent 37 cannot count as a nonauthor reviewer of this manuscript. Two distinct nonauthor identities should check the literal source and complete proof, including the graph-to-profile bridge, exhaustive rational certificate coverage, lower construction, minimality, and source/priority. Existing Agent 12 reviews of the smaller finite cases are not reviews of this question. No verified count change until those checks and priority clear. The unrelated exact small width-six orders m=12,14 remain unresolved by this theorem.
