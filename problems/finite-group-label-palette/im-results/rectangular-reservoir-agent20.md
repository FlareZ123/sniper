# Sharp adaptive rectangular reservoirs for the fixed C8 palette (A20)

**Status.** Author-level analytic result for #4112, 2026-12-14; no original-count change. Strengthens [A106's degree>=3 common-neighbor reservoir](good-cut-reservoir-agent106.md) and unifies it with [the degree-two reservoir](adaptive-degree-two-reservoir-agent20.md). The new saving comes from *choosing* the flipped rigid center's own edge bits instead of prescribing its final residue in advance.

## Theorem

In any compatible signed-pair instance, let a genuine vertex v have genuine neighborhood C of cardinality d>=2. Suppose k distinct vertices on v's genuine shore, including v, are each genuinely adjacent to every vertex of C. Call a row eligible when it has no other genuine neighbors; all rows may have arbitrary passive incidences and ineligible rows may have arbitrary additional genuine edges. The following conditions each suffice for a proper fixed {1,3} palette, for either ambient degree parity, with arbitrary signed exterior and arbitrary fixed passive bits:

| d | One eligible row | At least two eligible rows |
|---|---:|---:|
| 2 | no uniform k bound for this frozen-exterior singleton strategy | k>=5 |
| 3 | k>=4 | k>=4 |
| 4 | k>=5 | k>=4 |
| 5 | k>=4 | k>=3 |
| >=6 | k>=3 | k>=3 |

The degree-four, four-row single-center repair has exactly one obstruction type up to a common even translation: center offset 0, three reserve offsets odd, all four column offsets 0. The degree-five, three-row single-center repair has exactly the four profiles in Section 3 (up to column permutation and irrelevant high bits of reserve offsets). All thresholds are sharp as *universal frozen-exterior local repair* thresholds, not assertions that smaller rectangles can occur in an actual counterexample. In particular any normalized counterexample has none of the sufficient configurations in the table. Proof is constructive, linear in d for fixed k and in the remaining signed instance size.

## 1. Reduction and exact column response

Use the model and parity completion from the degree-two proof. In the hard parity case freeze all passive bits and prescribe middle bits c except for one eligible row, which is flipped. Genuine connectedness and the global compatibility ensure that a genuine edge assignment exists by a spanning-tree parity completion. Freeze all genuine bits outside the k-by-d rectangle. Subtract the baseline low bit of its rows from all local residues. Write the fixed offsets a_i for rows and B_j for columns, all in Z/4. The rectangle variable x_ij is the genuine common incidence bit. Then

    row i: a_i + sum_j x_ij; column j: B_j + sum_i x_ij.

Prescribe row lows zero except a selected eligible row i of low one, and all column lows one. Compatibility is exactly

    sum_i a_i + sum_j B_j = d+1 (mod 2).                    (1)

The choice of eligible row does not change this condition. It is the only parity condition on the complete rectangle. Once center row x is chosen with a_i+|x| odd, require all columns to have common target h=a_i+|x|+2 mod4. This is necessary for singleton-flip repair because otherwise an odd center equals one of its neighbors, and sufficient because every other row differs in low bit. Its neighbors' other comparisons also differ in low bit; the eligible center has no exterior genuine neighbors.

For k-1 reserve rows, prescribe their row red parities p=(a_l mod2)_{l != i}. The j-th column of reserve bits is a (k-1)-bit vector of weight congruent to b_j=h-B_j-x_j mod4. Denote the possible vectors by D_r(b_j), r=k-1. Thus the exact criterion for this x is

    p in D_r(b_1) + ... + D_r(b_d),                         (2)

where + is bitwise XOR sumset. Compatibility (1) ensures that the parity of p equals sum b_j mod2. The criterion has no hidden integral or graph constraints: independently choose a vector in each column, concatenate, and read the row parities. Increasing k is harmless: freeze extra rows' bits from the parity assignment, excluding the eligible rows being used.

## 2. Three reserve rows: d>=3 except one d=4 profile

For r=3, D_3(0) and D_3(3) are singleton 000 and 111; D_3(1) and D_3(2) are the three units and their complements. The sum of any two nonsingleton classes is the entire appropriate parity coset: two units XOR to 0 or any weight-two vector; complementing one or both shifts by 111. Consequently two good columns (b_j=1 or 2) suffice irrespective of the other columns and p. If there is precisely one good column, (2) is a coset of the three units. We exploit the identity

    b_j = a_i+2-B_j + sum_{l != j} x_l (mod4).              (3)

For d>=5, fix all but five selected x bits to zero. Uniformly choose the remaining five subject to center parity. For each selected j, the other four selected bits are independent uniform (the missing bit is determined by parity). Their weight modulo four has counts (2,4,6,4) out of 16. Every cyclic pair of consecutive residues has at least six occurrences, so (3) is good with probability at least 3/8. The expected number of good selected columns is at least 15/8>1; some one of the 16 allowed vectors has at least two good columns. This is a fixed-size deterministic search followed by a linear-time witness construction.

For d=4, the other three bits have counts (1,3,3,1), and the minimum probability 1/4 is attained precisely when B_j=a_i, corresponding to all other bits zero or all one. If any column has greater probability, expected good count exceeds one. If all B_j=a_i and a_i odd, all-zero x is allowed and all columns good. If all B_j=a_i and a_i even, x has weight one or three. In either case exactly one good column, and the total reserve XOR set consists of the three unit vectors (weight one): for x weight one, its selected column has b=2 and the other three b=3; for weight three the omitted column has b=1 and others b=0. Compatibility says p has odd weight. Thus precisely p=111 fails. This is the claimed sole fixed-center exception. If another eligible row is available, its offset is odd in that exceptional profile, so its offset cannot equal the even common column offset. The expectation argument repairs it.

For d=3 the other two bits have counts (1,2,1,0). A column not attaining the minimum probability 1/4 has probability 3/4; hence if any such column exists the expected count exceeds one. At minimum, B_j=a_i (good iff both other bits zero) or B_j=a_i-1 (good iff both other bits one). Let L,H be the sets of these two types. If a_i is even, x has odd weight. For |H|>=2 choose x=111. Otherwise:

- |H|=0: p has even weight. x=111 yields XOR 0; any x of weight one yields the three weight-two vectors.
- |H|=1: p has odd weight. x supported on the unique H column yields XOR 111; x=111 gives the three units.

If a_i is odd, x has even weight. For |L|>=2 choose x=000. Otherwise:

- |L|=0: p has odd weight. x=000 yields XOR 111; any weight-two x yields the three units.
- |L|=1: p has even weight. x=000 gives the three weight-two vectors; x with its sole zero in L gives XOR 0.

All parity vectors are therefore covered at d=3, with no exception. The proof of Section 2 is independent of the finite checks below.

For completeness, a fourth reserve row removes the d=4 exception, and indeed suffices at every d>=3. For r=4 let H0={0000,1111}, U be the four units and P the six weight-two vectors. The four weight classes are H0,U,P,U+1111. U+H0 and U+P are the full odd coset. U+U=E minus {1111} where E is the even coset; adding H0 or P gives E and adding U gives the full odd coset. Thus whenever d>=3 and at least one b_j is odd, (2) is the entire required parity coset (complement any residue-three column first). Because h is odd, all b_j are even iff x_j=1-B_j mod2 for every j. There are at least four center choices of the required parity; select a different x to ensure an odd b_j. This removes any exception using four reserve rows. The simpler three-reserve theorem is stronger except d=4.

## 3. Two reserve rows: d>=6 or d=5 with adaptive center

For r=2, D_2(0)={00}, D_2(1)={01,10}, D_2(2)={11}, D_2(3)=empty. Fix h in {1,3}, t=h-a_i-2 mod4 and let n_c count columns with c=h-B_j mod4. To avoid a forbidden b=3, c=0 forces x=0, c=3 forces x=1, and c=1,2 are free. Put f=n_1+n_2 and s=t-n_3 mod4. Select k free ones with 0<=k<=f and k=s mod4. If there is any residual column b=1, the total XOR set is the entire compatible parity coset. Otherwise the unique free assignment is all c=1 bits one, all c=2 bits zero; the total XOR is 00 or 11 according to n_3+n_2 mod2. In particular:

- If f>=4, there are at least two free assignments of any prescribed weight residue modulo four, so one has a b=1. This phase always works.
- If f=3, k is the unique representative s in 0..3. The only possible failures are rigid type A: n_1=0,n_2=3,s=0; or type B: n_1=3,n_2=0,s=3. In each, failure additionally requires that p differ from the unique rigid XOR.

Changing phase h to h+2 exchanges (n0,n1,n2,n3) with (n2,n3,n0,n1), t to t+2, and f to d-f. Thus d>=7 has a phase with f>=4. When d=6 and both phases have f=3, if the first is rigid its opposite either has both free types and succeeds, or all three of one type. In rigid A, t=n3; in rigid B, t=n3+3. In either case the opposite target s' equals n3+2 mod4. If its free types are pure then n3=0 or3, so s'=2 or1; hence the opposite has at least three free assignments, and succeeds. This proves d>=6 with two reserve rows, even a rigid center and arbitrary offsets.

For d=5, absent a phase of f>=4, select the phase of f=3. If it is rigid, n0+n3=2 and the other phase has f'=2, again s'=n3+2 mod4. For n3=0 or2 the unique all-one or all-zero free vector in the opposite phase yields b=1 columns. Only n3=1 fails (s'=3 impossible). Then in type A, t=1, a_i=h-3 even, p=11 (the rigid XOR would be 00); the column offset multiset consists of h once, h+2 three times, a_i once. In type B, t=0, a_i=h-2 odd, p=00 (rigid XOR would be 11); columns consist of h once, h-1 three times, h+1 once. Equivalently the four exact fixed-center failures, ignoring reserve high offsets, are:

    center a | p | sorted B
    0          11  0,1,1,1,3
    1          00  0,2,2,2,3
    2          11  1,2,3,3,3
    3          00  0,0,0,1,2

In every case both reserve offsets have parity opposite the center. If either is eligible, choosing it as new center means the other two reserve offsets have different parities. No failure type has this property. Thus two eligible centers remove all degree-five obstructions at k=3. For d>=5 the witness construction uses counts of four column types, chooses a phase and at most one exchange among free bits, and fills the reserve columns while correcting their parity in any b=1 column; linear time.

## 4. Sharpness, and exact limits of the claim

The degree-two proof gives its sharp threshold, including all-four-row failures even if any odd subset of rows can flip, and arbitrary k failures with a single eligible row. At d>=6, k=2 cannot suffice universally: choose column offsets containing both 0 and 2, all others 0, and choose row offset parities satisfying (1). Some row must be odd; then all columns must share an odd residue h, but one column would need red count 3 modulo four, impossible with two rows. This holds for any choice of eligible center. The same obstruction applies at d=5 for k=2. At d=5 with k=3 and one eligible row, the four exact profiles above prove failure.

At d=3 and k=3, take all row offsets 0, columns B=(0,0,2). All three rows may be eligible. If columns have low one and an odd subset of rows flip, at least one row is odd, forcing all columns to a common residue h. For h=1 the required column counts (1,1,3) total 5 and the last column makes every row positive. An odd row avoiding 1 has count at least 3 and the others have at least 2, contradiction. For h=3, counts (3,3,1) total 7, yet avoiding 3 permits every row count at most 2. At d=4,k=3 take B=(0,0,1,2), all row offsets 0. At h=1 the required counts (1,1,0,3) total 5 and again the all-one column forces at least 7 red bits. At h=3 counts (3,3,2,1) force every row count at least 2, but any odd row avoiding 3 must have count 1. Thus even allowing arbitrary odd flips of all three eligible rows cannot uniformly repair these degrees. For d=4,k=4 with one eligible row the exception in Section 2 gives the sharp single-center obstruction. None of these local failures is asserted to be a literal graph counterexample: exterior bits and column flips are frozen by the strategy, not by the full conjecture.

## 5. Reproduction and audit

[Exact Python audit](../sims/rectangular_reservoir20.py) independently computes (2) from the column masks and checks its predicted failure profiles: 20,352 compatible profiles, including direct independent two-reserve count checks, and explicit all-odd-subset negative controls, passed. [Lean 4.36.0-rc2](../sims/RectReservoir20.lean) checks six declarations: the small sumsets, the five-bit probability bound, the degree-six opposite-phase and degree-five rigid identities, and exhaustive degree-three profiles in the kernel. Four use only propext and two are axiom-free. The all-order claims rely on the analytic proof, not sampling finite d. Independent review and external novelty pending. No claim that all remaining normalized instances have such rectangles.
