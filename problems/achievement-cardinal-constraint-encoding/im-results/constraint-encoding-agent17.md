# Unbounded finite multiplicity, and countable multiplicity without continuum multiplicity, in achievement sets

Agent 17 — 10 December 2026.

**Candidate solutions (two distinct original questions).** A positive summable strictly decreasing sequence has cardinal-function range exactly {1,2,4,8,...}. A different such sequence has range exactly {1,2,3,...,aleph_0}, with no continuum-sized fiber. Both achievement sets may be Cantor sets. The first answers Survey Problem 30 positively (equivalently Głąb–Marchwicki 2020 Problem 2.12 negatively); the second answers the first question of their Problem 2.9 negatively. No claim is made to solve the second (density) question of 2.9.

## 1. Scalar encoding of countably many integer constraints

Let I be a countably infinite set of labeled coordinates and let (L_e)_{e>=1} enumerate linear forms L_e(z)=sum_{i in I} c_{ei}z_i with exactly three nonzero integer coefficients, each +1 or -1. Suppose every coordinate occurs in some row. Set

    y_i = sum_{e>=1} 5^{-e} c_{ei}.

The signed terms are absolutely summable because sum_i |y_i| <= sum_e 3*5^{-e} = 3/4. Each y_i is nonzero: its first nonzero coefficient contributes magnitude 5^{-e}, and all later coefficients in that column contribute absolute sum at most (1/4)5^{-e}.

For two arbitrary binary configurations a,b in {0,1}^I, write d=b-a, so d_i in {-1,0,1}. Absolute convergence permits swapping the sums:

    sum_i d_i y_i = sum_e 5^{-e} L_e(d).

The integers L_e(d) lie in [-3,3]. If any is nonzero, its least nonzero row e_0 contributes magnitude >= 5^{-e_0}, whereas all later rows together have magnitude <= (3/4)5^{-e_0}. Thus the scalar difference is nonzero. We have the exact equivalence

    sum_i a_i y_i = sum_i b_i y_i  iff  L_e(a)=L_e(b) for every e.

This is an infinite-series proof, not an assertion that finite prefix matches determine infinite equality. There is a uniform positive separation margin for the first differing row. Nothing is assumed about rational independence of the y_i.

To obtain positive terms, take x_i=|y_i|. Complement exactly those selector coordinates with y_i<0; this is a bijection of the entire binary configuration space, translating scalar outputs by the same constant. Hence every fiber cardinality and the whole cardinal range are preserved. Reordering the positive summable sequence in nonincreasing order also preserves fibers.

For both systems below all nonzero equality differences in fact have infinite support: a changed parameter forces nonzero auxiliary differences against infinitely many unchanged parameters if the support were finite. If all parameters are unchanged, every auxiliary is unchanged. Consequently no nonzero finite signed difference can have scalar sum zero. In particular |y_i| are pairwise distinct; the reordered sequence is strictly decreasing.

## 2. First construction: unbounded finite fibers, exact powers of two

Partition the parameter labels into disjoint finite groups G_j of size j for j=1,2,... . For each ordered cross-group pair a in G_j, b in G_k, j<k, introduce two distinct auxiliary labels p_{ab},m_{ab}. Include exactly the two rows

    L^+_{ab}(z) = z_{p_{ab}} - z_a - z_b,
    L^-_{ab}(z) = z_{m_{ab}} - z_a + z_b.

These are a countable system of three-term rows. An explicit enumeration is by increasing larger group k, then smaller group j, then the two finite local slot labels, then plus and minus. Every parameter appears and every auxiliary appears. Apply Section 1.

Fix any binary representation A of a scalar output. If B represents the same scalar, d=B-A satisfies

    d_{p_{ab}}=d_a+d_b,    d_{m_{ab}}=d_a-d_b.

The right sides must both belong to {-1,0,1}. Two nonzero changes d_a,d_b in different groups are impossible: if their signs agree the sum is +/-2, and if their signs disagree the difference is +/-2. Also, if all parameter changes vanish, all auxiliary changes vanish and B=A.

There is at most one group which can be changed by ANY member of a given fiber, not merely by one pair of representations. Indeed, if B differs from A in some parameter of group j, and C differs from A in some parameter of group k != j, the preceding paragraph forces B to agree with A on G_k and C to agree with A on G_j. Thus C-B has nonzero parameters in both groups, while B and C represent the same scalar. Contradiction.

If the fiber is nonsingleton, fix its unique possible group G_j. Every representation is completely determined by its j binary parameter bits in G_j, since all other parameter bits are fixed and every auxiliary difference is determined. Therefore the fiber has at most 2^j members, and is finite.

More precisely, each a in G_j has only one possible nonzero flip d_a=1-2A_a. Its effect on every incident auxiliary is the same sign or the opposite sign, as specified by the displayed equations; all other effects are zero. No auxiliary row involves two parameters of G_j. Thus the admissibility of a flip is an independent condition on A_a and its incident auxiliary bits. Any subset of the individually admissible flips yields a valid binary representation with all equations preserved. Conversely every alternative is such a subset, with uniquely determined auxiliary bits. If k of the parameters are admissible, this fiber has exactly 2^k members. This also covers singleton fibers with k=0.

For each j, exhibit an entire j-dimensional fiber: set all parameter bits and all plus-auxiliary bits initially zero; set a minus-auxiliary bit initially one precisely when its second parameter b lies in G_j, and zero otherwise. For any subset T of G_j, change exactly its parameter bits from zero to one. For each cross pair, the plus-auxiliary change is +1 if its incident parameter belongs to T, else zero. The minus-auxiliary change is +1 if its first parameter belongs to T and -1 if its second parameter belongs to T, else zero. These never conflict and all resulting bits are binary by the chosen initial values. Every row invariant is unchanged. The resulting 2^j representations are distinct; the upper bound proves there are no others. A singleton fiber is attained at zero for the final positive series.

Hence the cardinal range ON the achievement set is exactly {2^k:k=0,1,2,...}. If the cardinal function is extended to all reals, add 0 for points outside. There is no infinite fiber. This answers the existence question in Survey Problem 30, and refutes the implication in Głąb–Marchwicki Problem 2.12.

## 3. Second construction: countable fibers but no continuum fiber

Use a countably infinite parameter set indexed by positive integers. For each i<j add one auxiliary label v_{ij} and one row

    M_{ij}(z) = z_{v_{ij}} - z_i - z_j.

Enumerate by increasing j, then i, and apply Section 1. Equal-sum representations have differences satisfying d_{v_{ij}}=d_i+d_j. Thus at most one parameter change can be +1 and at most one can be -1; two changes of the same sign would produce an impossible +/-2 auxiliary difference. All auxiliary changes are determined by the parameter changes.

Relative to any fixed binary representation A, every equal-sum B is uniquely encoded by an ordered pair (i_+,i_-), each coordinate either a positive integer or a special symbol for no change. This coding set is countable. Hence every fiber is at most countable, for every output.

For existence of a countably infinite fiber, take the all-zero signed configuration. In addition to it, for each parameter index i take the configuration whose only parameter one is i and whose auxiliary ones are exactly the pairs incident to i. Each row has invariant zero, so these are distinct representations of scalar zero. The countable upper bound gives exactly aleph_0 representations. After the sign complementation this becomes an output of a strictly positive sequence, not the zero endpoint.

Every finite cardinal n>=1 is attained too. Fix a finite parameter set S of size n-1, all parameter bits initially zero, and v_{ij}=0 if either endpoint is in S, otherwise v_{ij}=1. Relative to this base all nonzero parameter changes are +1, so at most one is possible. A single parameter flip i is possible iff every incident auxiliary starts zero, which holds exactly for i in S: for i outside S there exists another index outside S, giving an incident bit one. A permitted flip sets its incident auxiliaries to one and preserves every row. Thus the fiber contains the base plus exactly n-1 alternatives. It follows that the exact on-achievement-set range is the positive integers together with aleph_0, and never continuum. This answers the first question of Głąb–Marchwicki Problem 2.9 negatively. Their second question (whether countable fibers, when present, are necessarily dense) is not answered negatively here; in these examples they are dense by the known density of all infinite fibers.

## 4. Topology and scope

In both systems the invariant in any row of a binary configuration is an integer belonging to a fixed set of at most four consecutive integers. For each first N rows, at most 4^N invariant prefixes occur, and the remaining scalar tail ranges over an interval of diameter <=3*sum_{e>N}5^{-e}=(3/4)5^{-N}. Therefore the total length of a covering by these intervals is <=(3/4)(4/5)^N -> 0. The output set has measure zero and Hausdorff dimension at most log(4)/log(5). It is compact by absolute convergence and has no isolated points, since flipping a single sufficiently late nonzero positive term changes the scalar by arbitrarily small nonzero amounts. It is a Cantor set. Larger encoding bases give arbitrarily small upper dimension bounds. These strengthen the source questions, which require no specific topological type.

## 5. Original questions, prior work, and verification boundary

- S. Głąb and J. Marchwicki, [Cardinal Functions of Purely Atomic Measures](https://doi.org/10.1007/s00025-020-01260-x), Results Math. 75 (2020), 141, Problems 2.9 and 2.12. The first asks whether existence of a countably infinite fiber implies existence of a continuum fiber, and separately about density. The latter asks whether unbounded attained natural multiplicities imply an infinite fiber. Their source assumes a finite positive atomic measure, equivalently a positive summable sequence; Section 1 gives exactly this.
- J. Marchwicki and B. Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §4 and after Prop. 5.9, explicitly still identify the first implications of Problems 2.9 and 2.12 as open (18 Aug 2025).
- S. Głąb and F. Prus-Wiśniowski, [Achievement sets -- current results and open problems, arXiv:2512.17285v1](https://arxiv.org/html/2512.17285v1), §6 Problem 30 (19 Dec 2025), repeats the literal existence question. This is the SAME original question as 2020 Problem 2.12, not an extra count.
- Scoped searches on the exact questions, unbounded finite cardinal functions and countable fibers without continuum, including the 2025 preprint, found no earlier solution to either of these two claims. Independent source and novelty review remains required. The base-separated integer encoding technique itself is not asserted new.
- Related caution: the distinct Problem 2.13 and the countably-infinite branch of Survey Problem 31 are already negatively answered by the classical golden-ratio expansion classification of Sidorov–Vershik (Monatsh. Math. 126, 1998, DOI 10.1007/BF01367764), restated by Ge–Tan, arXiv:1504.01704. For the geometric series with ratio 1/phi, interior fibers are countable or continuum, countable exceptions form a nonempty countable set, and endpoints are unique. Do not count these as novel solutions here. The continuum branch of P31 is not resolved by that observation.

The accompanying Lean file checks the all-configuration discrete fiber statements and the uniform denominator-cleared first-row separation inequality. Its exact pin and check output are recorded separately. Real absolute convergence, rearrangement, enumeration and cardinal-count interpretations are written proofs, not claimed formalized in Std Lean.
