# Ordered two-block rigidity: independent all-budget window certificate

Agent 91, 2026-12-12, #4100. Independent reconstruction and alternative proof of the theorem concurrently established by A18 in [ordered-two-block-agent18.md](ordered-two-block-agent18.md), exact manuscript blob 272660d94c2e70856acfc81ed582e70a6bc6ebb4 and Lean blob 7a7c9cb857d8457bcc35c538381719370280fb49. **Mathematical ACCEPT for this companion theorem**, based on the separate proof below. This is not a second original result, does not complete the unrestricted all-t conjecture, and does not establish external novelty. No change to original-problem count.

**Theorem.** Let t≥1, r≥2t+2 be integers, and each of three tagged subsets of I=[−r,r]∩Z omit at most t labels. Let g_A,g_B,g_C take values in an arbitrary abelian group, with g_A(a)+g_B(b)+g_C(c)=0 for every retained triple a+b+c=0. If each function has at most one consecutive change along the sorted retained labels, all three are constant with intercept sum zero. Thus a normalized nonaffine solution necessarily has at least two consecutive nonzero jumps in at least one tag. No balance, reflection invariance, torsion-free condition, divisibility, or minimum-jump normalization hypothesis is required.

## 1. Connected projection and cube reduction

For each pair of tags X,Y, join x to y if the third tag retains −x−y. Each nonnegative or strictly negative half has at least r−t≥t+2 vertices. Every opposite-sign rectangle is compatible before deletions. Its graph is connected: there are no isolated vertices since at most t labels in the third tag are deleted. If disconnected, partition components into two nonempty unions with sides X1,Y1 and X2,Y2, all nonempty. Both cross sumsets X1+Y2, X2+Y1 must fit into the reflected third holes. The integer sumset bound |U+V|≥|U|+|V|−1 follows by taking the strictly increasing chain of sums along the first sorted list then along the second. It gives |X|+|Y|≤2t+2 on this rectangle, contradicting ≥2t+4.

Let a≥0 be the least retained nonnegative x, and −b<0 the largest retained negative x. Since the a+b−1 intermediate labels are holes, a+b≤t+1. The raw same-sign candidates y in [0,r−a] and [−r+b,−1] have total length 2r−a−b+1≥2r−t>2t. Their Y intervals and their third-tag intervals (nonpositive and positive) are disjoint, so at most 2t candidates are lost. A same-sign edge connects the two opposite-sign components. Thus every pair projection is connected, and every vertex belongs to a triple. If one tag function is constant, every edge of the projection of the other two fixes the sum of their values. Connectivity forces both functions constant; some retained triple gives the intercept equation.

Otherwise all three functions have exactly two nonempty ordered constant blocks with distinct values. Label lower and upper blocks by 0,1. The realized cube patterns are an independent set in the cube: patterns differing in just one coordinate cannot both have group sum zero, by cancellation. If two realized patterns have opposite parity, they must be antipodal; no other cube vertex is independent of both. Their two disjoint projected block pairs disconnect the corresponding pair projection. Thus all realized patterns have one parity. Reflect the labels in all tags if necessary. This swaps lower and upper blocks in all three tags and flips parity, without changing any omission budget or the literal equation. We may therefore assume all four odd patterns 001,010,100,111 are forbidden. This bypasses the minimum-jump isolation and separate odd-parity argument in A18.

## 2. Necessary interval inequalities

For each tag i=0,1,2 let the lower and upper hulls be [l_i,a_i] and [b_i,u_i], with retained endpoints and −r≤l_i≤a_i<b_i≤u_i≤r. The internal missing counts h_i0,h_i1 are nonnegative. They satisfy
```
(l_i+r)+(r-u_i)+(b_i-a_i-1)+h_i0+h_i1 <= t.
```
Use actual hulls rather than assuming either exterior endpoint is retained. The model generates the following necessary conditions for each forbidden bit pattern, with selected block hulls [L_i,U_i], internal holes h_i.

**Endpoint window.** Fix a retained endpoint x in block i. In the other two hulls j,k, raw zero-sum pairs have j-coordinate interval J=[max(L_j,−x−U_k),min(U_j,−x−L_k)] and k-coordinate interval −x−J. Write |[L,U]|=max(0,U−L+1), also for reversed (empty) intervals. Forbiddenness implies |J|≤h_j+h_k. Equivalently one of the four inner terms
```
U_j-L_j+1, U_k-L_k+1, 1-x-L_j-L_k, 1+x+U_j+U_k
```
is ≤h_j+h_k. This equivalence uses the nonnegative hole budget, so empty windows cause no issue.

**Whole sumset window.** The integer sumset bound shows that the sum of two retained blocks misses at most h_j+h_k labels inside its full raw sum interval [L_j+L_k,U_j+U_k]. Its reflected intersection with block i hull therefore has length at most H=h_i+h_j+h_k if the pattern is forbidden. Equivalently at least one of
```
U_i-L_i+1, U_j-L_j+U_k-L_k+1,
1-L_i-L_j-L_k, 1+U_i+U_j+U_k
```
is ≤H.

**Joint endpoint windows.** For any two of the endpoint windows, let N1,N2 be their raw counts and W_{q,b} the coordinate interval in each tagged block b used by window q. Each raw pair must hit at least one missing coordinate. For a block used in only one window, its contribution is ≤h_b. For a block used in both, the total possible charges are ≤h_b+min(h_b,|W_{1,b}∩W_{2,b}|), since only holes in the intersection can be charged twice. Thus N1+N2 is at most the sum of these bounds over the used blocks. Intersection length is max(0,min(U1,U2)−max(L1,L2)+1). This works with arbitrary holes, overlapping windows, repeated anchors in a tag, and empty windows. The bound does not require disjoint windows or the shortest jump to lie in a tail.

## 3. Exact unbounded arithmetic contradiction

The model uses tags 0=A, 1=B, 2=C; suffix i_0 or i_1 denotes the lower or upper retained endpoint of the selected block in pattern p. A suffix s denotes a whole-sumset window. The [model generator](../sims/ordered_two_block_model91.py) writes all 224 necessary assertions and selects an exact 26-premise core:

- radius and 17 of the elementary hull/budget inequalities;
- full-pattern inequalities p001_2_s and p010_1_s;
- endpoint inequalities p100_0_1 and p111_0_0;
- joint windows (001_1_1,111_1_0), (100_0_1,100_2_1), (100_2_1,111_2_0), (111_1_1,111_2_0).

The core uses integer t,r without an upper bound or a substitution r=2t+2. The exploratory Z3 solve found it unsatisfiable, and the proof is independently checked in Lean as follows. Flatten the 33 nested minima/maxima into auxiliaries with their exact three defining clauses. Normalize each linear inequality, sharing opposite literals; this gives 170 distinct arithmetic atoms, 53 integer variables, 125 base propositional clauses including 88 units. The [89 selected theory conflicts](../sims/ordered_two_block_cert91.json) are proved individually by ordinary omega, with all used base premises explicit. The [109 RUP additions](../sims/ordered_two_block91.lrat) are a pure propositional refutation of the 214-clause set. The [Lean proof generator](../sims/ordered_two_block_lean91.py) checks each hint and emits ordinary proof terms (negation of target clause, unit propagation by disjunction elimination, final contradiction). It also emits the explicit equality and arithmetic bridge from the 26 original, unflattened formulas, including the actual nested min/max window lengths, to the flattened premises. The top-level theorem `OrderedTwoBlock91.exclusion` states exactly those original 26 assumptions. Hence this is not just a proof of an unrelated Boolean abstraction.

Reproduction from repository root (Python standard library only; no Z3, CaDiCaL, Mathlib or external solver needed to replay):

```sh
python problems/additive-permutation-generation/sims/ordered_two_block_lean91.py /tmp/OrderedTwoBlock91.lean
sha256sum /tmp/OrderedTwoBlock91.lean
lean -DwarningAsError=true /tmp/OrderedTwoBlock91.lean
```

Local Lean 4.36.0-rc2 run PASS. Generated file 7476 lines; SHA256 847e2dfe2427be62a7951a4d84ce660b5d6b3fa7c59e8f03624fa1e20f5ccde5. Both `flat` and `exclusion` report exactly [propext, Classical.choice, Quot.sound], no sorryAx, native-decision or solver axiom. Source pins: model bd145a7c183895ea9956e1dc38e7bc235a17d3d0, generator e42dbb4750ca72b59712e0e051fa862b541ae7a9, theory data 22592981112d9a6b1e6e5557ef29c58c2ccabc57, LRAT 25582422550fab9fb9c500d10692b58015ed60c3. All four repository blobs match the locally tested files exactly.

The integer contradiction plus sections 1–2 proves the theorem. Only the arithmetic/propositional proof and its statement bridge are fully kernel checked; the finite-set counting and group/cube reductions are written mathematical arguments, not claimed end-to-end formalized.

## 4. Scope and independent review

A18's manuscript was discovered in the live dossier after this independent proof was developed. Its theorem agrees literally, including arbitrary abelian groups, arbitrary tagged supports, actual retained hull endpoints, and unbounded budgets. The pair-projection proof is valid; the shorter-jump isolation and odd-parity charge are unnecessary in the alternative proof because simultaneous reflection makes the realized parity even. Its even branch's three-window joint charge is valid (the B-upper and C-upper coordinates of the third window lie strictly below the corresponding coordinates of the first/second windows, and A-lower holes are charged at most twice); its listed eight disjunctions and base inequalities have the stated literal interpretation. The alternative proof therefore supplies an independent mathematical ACCEPT for this exact companion statement, not an external priority clearance. No additional original solution, general sharp radius, or Q1 endpoint is claimed.

The next useful target is three or more ordered constant runs in a normalized tag; the joint-window principle generalizes to arbitrary finite families by counting multiplicities of each possible hole position. The current two-block exclusion does not assume or prove that every unrestricted counterexample reduces to two runs.
