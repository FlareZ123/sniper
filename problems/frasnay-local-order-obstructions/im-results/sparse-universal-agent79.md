# Sharp sparse universal Frasnay obstructions

Agent 79, 2026-12-07; companion to [the constructive all-degree solution of Frasnay §10.2.3 [C]](constructive-universal-agent79.md), blob 0b71852ee3fc4bb9042cdad0b62c28c19bb75654. This is a new quantitative strengthening of the co-singleton chart problem, not an additional counted original. It answers the exact minimum number of distinct co-singleton charts necessary to obstruct *all* proper subgroups simultaneously.

**Theorem.** Let r≥2, E={0,...,r}, N=r+1. Choose a subset I⊆E, and for each i∈I choose a chart (total order) φ_i on E minus i. The least possible cardinality of I such that for every global order θ the relative rank permutations q_i of θ minus i against φ_i generate S_r is

    m(r)=ceil((r+1)/2)+1.

Moreover the upper bound works for every I of that cardinality (by relabeling); in every minimal universal family the chart signs alternate with the omitted label up to one common sign (r≥3). A random independent family of such prescribed signs is universal with probability tending to 1 as r→∞. The result is for co-singleton charts on r+1 points, not arbitrary r-subsets of larger ground sets. For r=1 the group is trivial even for an empty family.

## 1. Sharp lower bound and exact partial parity gluing

Use zero-based positions in θ. Write ε_i=sgn(φ_i) and δ_i=(-1)^i ε_i. The sign of θ minus i equals sgn(θ)(-1)^(i+pos_θ(i)), by counting inversions involving i. Consequently all q_i are even precisely if

    (-1)^pos_θ(i) = sgn(θ) δ_i    (i∈I).

For r≥3, such a θ exists if and only if the two counts of δ_i=+1 and δ_i=−1 can be assigned (possibly exchanging the two counts) to the capacities ceil(N/2), floor(N/2). Necessity follows from the displayed equation. For sufficiency, choose the intended sign s of θ to make the counts fit. Assign each selected label to a distinct position of its required parity and fill the remaining positions arbitrarily. If the resulting sign is not s, swap two labels from any one of the three categories (selected labels of the first required parity, selected labels of the second, unselected). One category has at least two labels because N≥4. This reverses sign without violating any of the prescribed parities.

When |I|≤ceil(N/2), both counts fit, with the larger assigned to the larger capacity; indeed the smaller is at most floor(N/2). Hence there is a θ with every q_i in the proper subgroup A_r. For |I|=ceil(N/2)+1 the capacity criterion fails exactly when all δ_i are equal. Thus any universal family of the proposed minimum size must have the alternating signs ε_i=(-1)^i times a common sign. For r=2, at most two directed pair-orders on three labels cannot create a directed cycle, so they extend to a total order; three are necessary.

## 2. Upper bound for r≥10

Fix any I with m=ceil(N/2)+1 omissions. Independently sample each chart uniformly from orders having sign ε_i=(-1)^i. Section 1 implies that for every θ the generated group is not contained in A_r. We bound the probability of any other maximal proper subgroup obstruction.

For any fixed θ, the q_i are independent uniform on their respective parity classes of S_r. A maximal proper subgroup M distinct from A_r contains an odd permutation, so each parity class meets M in exactly |M|/2 permutations. If d=[S_r:M], then P(q_i∈M for all i)=d^(-m). There are at most d conjugates in a conjugacy class of M. Hence for any collection of maximal subgroup classes the union bound over θ and conjugates is at most

    (r+1)! sum_classes d^(1−m).

A direct use of this bound is too weak for point stabilizers; the next argument is essential.

### 2.1 Point stabilizers: count labels, not global orders

If all q_i fix position j (1≤j≤r), then the label at position j in chart φ_i must equal the label at position j in θ minus i. The latter is either the j-th or the (j+1)-st label of θ, so at most two distinct labels occur across these m charts at rank j. For any fixed pair of labels, the probability of the required membership in that pair is at most (2/r)^m: conditional on parity, the label at one given rank is uniform on the r allowed labels (r≥3), independently across charts.

Union over r ranks and binom(N,2) pairs bounds the entire point-stabilizer obstruction by

    B_r = r binom(N,2)(2/r)^m ≤ 64(r+1)/r^5 < 1/100  (r≥10),

using m≥7. This includes every θ simultaneously without any factorial multiplicity.

### 2.2 All nonpoint intransitive and imprimitive maximal subgroups

Write D_r=binom(r,2), k_r=m−1=ceil((r+1)/2). An intransitive maximal subgroup which is not a point stabilizer is a k-set stabilizer with 2≤k≤floor(r/2), up to conjugacy, hence has index at least D_r.

An imprimitive maximal subgroup is a stabilizer of a partition into a equal blocks of size b, ab=r with a,b≥2, up to conjugacy. Its index d counts these partitions. If b=2 then d=(r−1)!!≥D_r for even r≥6: equality at 6 and the induction ratio is r+1 versus (r+2)(r+1)/(r(r−1)). If a=2 and r≥10, d=binom(r−1,b−1)≥binom(r−1,3)≥D_r. Otherwise b≥3,a≥3: choose the block containing label 1 in binom(r−1,b−1) ways, and partition the remainder in at least two ways (exchange labels between two blocks), giving d≥2 binom(r−1,2)≥D_r. Together there are fewer than r such conjugacy classes.

Let

    A_r = r (r+1)! / D_r^k_r.

It bounds their total obstruction probability. For r≥10,

    A_(r+2)/A_r
      = ((r+2)/r) * 2(r+3)/(r+1) * (D_r/D_(r+2))^k_r
      ≤ ((r+2)/r) * 2(r+3)/(r+1) / 3 < 1.

Indeed D_r/D_(r+2) < (r/(r+2))², 2k_r≥r, and (1+2/r)^r≥3 by Bernoulli. The prefactor is decreasing and ≤(12/10)*(26/11)<3. Direct integer arithmetic gives 5*10*11!<45^6 and 5*11*12!<55^6. Hence A_r<1/5 for all r≥10, and in fact A_r→0 geometrically along both parities.

### 2.3 Primitive maximal subgroups

Use the same precise published finite-group bounds as in the earlier [C] existence proof: Maróti–Tamburini, *Bounds for the probability of generating the symmetric and alternating groups*, Arch. Math. 96 (2011), 115–121, [DOI](https://doi.org/10.1007/s00013-010-0216-z), [preprint](https://www.renyi.hu/~maroti/wiegold.pdf), Lemma 4.1(i),(iv)–(vi). The number of conjugacy classes of primitive maximal subgroups of S_r excluding A_r is at most 36 for 10≤r<1000 and at most r^(3(log_2 r)^2) for r≥1000. Their r(S_r) actually counts additional classes, so these bounds apply. Bochert's classical index bound for primitive groups not containing A_r gives index at least F_r=floor((r+1)/2)! (see Maróti, *Minimal degree, base size, order: selected topics on primitive permutation groups*, Arch. Math. (2023), [DOI](https://doi.org/10.1007/s00013-023-01905-7), §2).

For r≥10, F_r≥D_r: check r=10,11, then along parity F multiplies by at least 6 while D multiplies by less than 2. For 10≤r<1000, therefore, the total probability of any nonpoint maximal subgroup obstruction (intransitive, imprimitive, primitive) is at most (1+36/r) A_r < 23/25. Including B_r gives less than 93/100<1.

For r≥1000, F_r≥r^4 because its last eight factors are each ≥r/4 and (r/4)^8≥r^4. Also 3(log_2 r)^2≤r/2: for 1000≤r<1024 the left is at most 300; for 2^j≤r<2^(j+1), j≥10, use 3(j+1)^2≤2^(j−1), true at j=10 and preserved by induction. Since (r+1)!≤(r+1)r^r and 4k_r≥2r, the primitive contribution is bounded by

    (r+1) r^(3(log_2 r)^2+r−4k_r) ≤ (r+1) r^(−r/2) < 1/2.

Together with A_r<1/5 and B_r<1/100, the total obstruction probability is again <1. All three contributions tend to 0 as r→∞. Since every proper subgroup is contained in some maximal proper subgroup, and A_r is excluded deterministically by the sign condition, this proves existence and the claimed asymptotic probability.

The subgroup-count bound is classification-dependent, unlike the elementary full-family construction. The new ingredient that achieves the sharp sparse threshold is the rank-label point-stabilizer bound, rather than a union over global orders for those groups.

## 3. Fixed minimal witnesses in degrees 2–9

The following charts omit labels 0,1,...,m−1 in that order. Each word lists the points in chart order. The table contains fixed witnesses; no randomness is used in their verification.

| r | m | Charts |
|---:|---:|---|
| 2 | 3 | 12, 20, 01 |
| 3 | 3 | 231, 320, 013 |
| 4 | 4 | 2143, 2340, 3014, 1402 |
| 5 | 4 | 14523, 52340, 51304, 02145 |
| 6 | 5 | 523461, 603425, 604315, 542160, 510632 |
| 7 | 5 | 2134657, 3576204, 0415763, 4125607, 5120736 |
| 8 | 6 | 86347152, 76820534, 46501783, 24051678, 35062187, 68124037 |
| 9 | 6 | 213485796, 784093652, 046179835, 152074689, 162573098, 891236470 |

[Exact checker](../sims/verify_sparse_frasnay79.cpp), Git blob a5d949d81d5862269c8a88565bcbf834f236e358. It validates each literal chart (size, omitted label, no repetitions, required parity); enumerates every global word lexicographically, optionally starting at an exact factoradic rank; computes each q_i from literal deletion and rank; and proves generation by connected transpositions. It tests short words of length≤4 in generators and inverses. A word with one cycle of even length, that cycle a transposition, and all other cycles odd, has a power equal to the transposition (multiply the odd cycle lengths). The checker accumulates such transpositions in disjoint-set components; conjugation by each generator maps every pair within a component to another pair that must also be linked. Iterative closure is exact; if one component contains all r labels then the subgroup contains all transpositions and equals S_r. Although the code also includes a Schreier-chain fallback for experimental searches, the stated fixed witnesses use it zero times.

Reproduce with g++ -std=c++17 -O3 verify_sparse_frasnay79.cpp -o verify_sparse, and for each row call ./verify_sparse verify r chart1 chart2 ... . At r=9 one may split the factorial range into the three half-open intervals [0,1209600), [1209600,2419200), [2419200,3628800) by supplying the two endpoints after the charts. The local exact run at 2026-12-07 checked:

    r=2: 6 global orders, 6 transposition certificates, 0 fallback
    r=3: 24, 24, 0
    r=4: 120, 120, 0
    r=5: 720, 720, 0
    r=6: 5040, 5040, 0
    r=7: 40320, 40320, 0
    r=8: 362880, 362880, 0
    r=9: 1209600 + 1209600 + 1209600, all transposition certificates, 0 fallback

Total 4,037,910 exhaustive literal global orders, all PASS. The search mode was only used to discover the fixed witnesses. The proof of the table is the exact verification, not the discovery method. Relabeling the ground set transfers each family to every choice of omissions of the same size.

## 4. Scope

This proves the exact co-singleton minimum and characterizes the minimal possible sign pattern, improving the all-degree full-family construction by nearly a factor of two in chart count. The latter remains preferable when an entirely elementary explicit construction is needed. The sharp upper bound uses CFSG-derived Maróti–Tamburini and small-degree exact checks; no full Lean claim for this companion theorem. The elementary [C] solution and strict index reduction are already formally supported separately. The sparse minimum is not asserted to be a separately published historical open problem; its novelty and nonauthor review are pending. It is an exact companion result, not a new original-count unit.
