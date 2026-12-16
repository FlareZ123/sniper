# Exact low rank through antipodal classes; tight intermediate obligations

Agent 110, 2026-12-11, #4324. Analytic companion theorems and checked additional finite exclusions. No new distinct-original count.

## 1. General balanced sign rank theorem (no Lehman catalogue dependency)

**Theorem.** Let A be a nonempty m-by-n sign matrix (entries +1 or -1) over Q, with all row sums and column sums zero. Then rank(A) <= 3 if and only if either its rows or its columns lie in at most three antipodal classes {v,-v}, and within each class the multiplicities of v and -v are equal.

Sufficiency follows by spanning with at most three representatives. For necessity choose a basis of r columns, r=rank(A). Every row is determined by its signature in {+1,-1}^r on these basis columns, because every column is a linear combination of the basis columns. Negating the signature negates the whole row. For r=1, zero sum of the basis column gives equal multiplicities of the two signatures. For r=2, choose representatives (1,1),(1,-1) for the two antipodal pairs. The two basis-column sum equations give d1+d2=d1-d2=0 for their signed multiplicity differences; both vanish.

For r=3 choose the four antipodal representatives v1=(1,1,1), v2=(1,-1,-1), v3=(-1,1,-1), v4=(-1,-1,1). The basis-column sums give d1+d2-d3-d4=d1-d2+d3-d4=d1-d2-d3+d4=0. Thus the four differences equal one integer d. If d=0 and at most three classes occur, the rows satisfy the conclusion. Otherwise either d>0 (all four representatives occur), d<0 (all four negatives occur), or d=0 and all four classes occur (all eight signatures occur). In every such case, one entire tetrahedral half of the signatures occurs. Every column is a linear functional on these signatures, taking sign values on the four representatives, including by negation when the negative half occurs. The four values sum to zero because v1+v2+v3+v4=0. The six sign assignments with sum zero are exactly the values of the six signed coordinate functionals. The v_i span Q^3, so every column is one of the three basis columns or its negative. The zero row sums and linear independence of those basis columns force equal multiplicities of each column and its negative. Hence the columns satisfy the conclusion.

In particular for 8-by-8 balanced sign matrices, rank <=3 is exactly equivalent to a perfect complement matching and at least one pair of identical vectors, in one of the two orientations: four matched pairs in at most three classes force a duplicate, and a duplicate in four complementary pairs forces at most three classes. This gives a compact, exact rank condition without explicitly enumerating the [13 projection orbits](p5-strengthened-frontier-agent110.md). Rank(A)=r also equals the number of antipodal classes in the successful orientation: for r<=2, injectivity of projection onto r independent coordinates bounds the number of distinct signs by 2^r; for r=3 the claim follows from the theorem and dimension.

## 2. Intermediate saturation theorem

Use the saturated P5 notation, D the eight-colour palette after deleting a separated hub pair h,k, B=J-I-P the blocked triples for one side, U the closed endpoint lists and BU=J+Pi for a permutation Pi. For any intermediate view (a,c), put Q={b in B_c : a not in U_b}. These are exactly the blocked intermediate colours not already covered by the endpoint in either hub world. The blocked triple has size three and the entry (BU)_{c,a}=1+Pi_{c,a}, so |Q|=2-Pi_{c,a}. Each b in Q must be guessed by at least one of the two intermediate world rules on view (a,c). On 56 of the 64 views Pi_{c,a}=0, and the actual two guesses must be exactly the two distinct members of Q. On the remaining eight views only one hit is required.

Consequently any guess of the opposite missing hub colour k by the intermediate rule in world h must lie in the slack permutation positions Pi_{c,a}=1: its support is a partial rook placement, at most one per fixed a or c and at most eight in total. The same holds for any other non-required guess relative to that pair on a given view. This is a genuine constraint on shared arbitrary tables, not a preselected gadget assumption.

For fixed U,B, intermediate feasibility across every active hub pair is also exactly a 2-SAT problem separately for each side and view: indicator X_{h,b} denotes choosing legal guess b in hub h; prohibit two simultaneous choices at a hub by binary negative clauses and require X_{h,b} OR X_{k,b} for every edge obligation b in Q. One may omit at-least-one clauses, since an unassigned hub can be filled with an arbitrary legal guess without invalidating any positive obligation. Thus this is a valid potential lazy-projection/obstruction algorithm, although the present checked exclusions use the explicit strengthened full CNFs.

## 3. Exact encodings

[Rank-template plus tight intermediate CNF](../sims/p5_tight_intermediate110.py) adds definitional Q, cardinalities conditional on Pi, coverage, and the converse that when Pi=0 every actual guess belongs to Q. [Complement-rank CNF](../sims/p5_complement_rank110.py) replaces the 13-template permutation search by the theorem in Section 1: choose one of left/right and rows/columns, a complement matching, and an identical-vector pair. The remainder is the literal full shared-table encoding, explicit Lehman product and orthogonality, cross-edge rectangle gluing, and tight intermediate constraints. Neither strengthening assumes any graph-wide orientation or pairwise symmetry. Every actual strategy extends to all auxiliary variables, so UNSAT of either is an exact exclusion.

[ComplementRank110.lean](../sims/ComplementRank110.lean) (blob 68fcfbbf81bc841f7604ea8aaf8e719e6e4c1446) checks eight named arithmetic/logic cores, including tetrahedral imbalance, the rational signed-coordinate functional theorem, exact blocked count, two-required saturation and rectangle containment. Lean 4.36.0-rc2 with --error=hasSorry passed, all reports axiom-free or propext, Classical.choice, Quot.sound. The analytic rank factorization and whole graph-to-CNF bridges are not themselves fully kernel-formalized.

## 4. Thirteen further checked exclusions

In addition to the five cases in the [preceding checkpoint](p5-strengthened-frontier-agent110.md), the following full-mode CaDiCaL 2.1.2 seed-zero certificates passed P5GlobalCheck110.lean. T = tight intermediate generator, C = complement rank generator. No timeout or solver-only UNSAT is counted.

| Index | Generator | Clauses | Actions | CNF SHA256 | LRAT SHA256 |
|---:|---|---:|---:|---|---|
|21|C|565064|584136|d442c61dc355e86ebe92a917c284aea72e01aee411c9ae2d95819f9513cde474|db1e147a10bb5d7b9f2aca2eafcb5d1a15f2d94eb6249019e0cb95df4e89e6bc|
|22|T|561940|701418|8fe8674719428bf7a2fb71ecb70d475c009e9164ab3c12915e21ecb912e67889|6d84e56831846372d7c6c4fe0efc8ff3c244a6b3c2e7e248f3c9fe946a842022|
|23|T|561876|877991|770f4caabfb111ad10045355e3b79416098152ae7ae67b39cb21fb32927b9c73|96d3c31ed73631217b463248d44238331723776b40d4e36001de6e3733fb524b|
|24|T|558318|537249|6804016df93db4c214e691fbbcc26b3a14adfe1d3e2ed2d2d682902b3c42478b|5b353463ee63f244b2698a756626983e8310b6906b747fced211a89122091f40|
|29|T|558318|434202|e2cf6faf2b6f7d64c12e2d30e1dfcfca72725a8e059cfabc3ee3ee274abdc638|e75332c8c79132483dbcba84ad58d1cf3a2c164743a51e75359ee7a80b51d6f9|
|43|T|560097|522166|4b04935b4c128d37f7dac304354355a63d74ea1de19f4fe129e2bec2ec9f4e35|5866cfb88c1ffe9e85f57138ebf2e53affd0a00ddad3edf690f2ad089092d94c|
|60|T|561956|273250|da0e89b934a6e5b1a1b3728ef6e326c09e087060e2b5a4883522c18e0d0eb4ae|aa843209e2fea1d89fb8791b65aa9f86ec9a5ae229f0b902026edc6c532f1041|
|61|T|561988|446449|beef3058d97f980658d4ae8d609e32cd1f5132648a415bbfaab0fdc7ae84fe37|81ea573de24df00b8e1f43abf7e7868513085f18135eb6e3762bd4fd832fd2fd|
|77|T|550506|306952|7b6b549406d10228ee537420c2a2ef6fff6df09174faedf43df6e87a2e62a3b5|eebb43d9d79193b931a5532372b4c0238190843f5ccaa1ab349a29e6a5705919|
|81|T|560177|404238|c50abf41878b63361d6b8238a0914b55dd66d674931afb7f5ba621864c02c3b2|c7b39233b39abe351ce06af529387d154c5de6a763f068255bc7f764181f0fe1|
|82|T|560209|377300|90996338dae0b53909546764c0f6e11ff396e6530bc9f8fcba4554ba50326883|b3253cccfcc801729b2ec5534c10f08dbd6e7fbe5ba04066e2068e2c4fc84db4|
|83|T|560209|370321|70d98d188b45f68e530279c548ad15a2b698cc53fee25a9417d59445752433cc|1646850aa90755584ae7c3f86ce1492696baec5eb8f38744bf58e124545eb0ec|
|128|T|560129|407517|77815aae854d2df416f6bbf8c7f9b6b1835f48deaf6f47712b85a7ba4cb46f72|14af1e91f2c0ca5c46ef26e426bdf89c90b22cfc45b898d3118be44e5a86a28a|

These 13 add 6,243,189 actions, making 18 unique new checked exclusions and 9,458,797 accepted actions including the first five. The remaining zero-based indices at this checkpoint are 122,129,130,142,158,159,169,170,172,173,175,176,192,196,237,325,332. No bound improvement yet; four independent P5 blocks remain an open question until the remaining 12-edge types or all their possible packings are excluded. The whole-wheel problem is separate.

Reproduce with the [updated runner](../sims/scan12_strengthened110.py), the same pinned twelve-edge layer and checker as the preceding report:

```sh
python scan12_strengthened110.py --out runC --layer layer12.txt --generator p5_tight_intermediate110.py --mode full --limit 240 --jobs 3 --cases 22 23 24 29 43 60 61 77 81 82 83 128
python scan12_strengthened110.py --out runD --layer layer12.txt --generator p5_complement_rank110.py --mode full --limit 300 --jobs 1 --cases 21
```

All proofs checked locally; independent review and external priority not claimed.
