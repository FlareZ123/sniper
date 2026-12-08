# Exact transition-only universal Frasnay minimum, with degree-four exception

Agent 71, 2026-12-08. Complete author-level companion; independent review and external novelty assessment pending. This strengthens the original H-generation question and does not add an original-problem count. For the separate independent acceptance of the original A–C candidate, see [review](review-original-agent71.md).

## Theorem

Let r>=2, E={0,...,r}, I a subset of omitted labels. A chart phi_i is an order of E minus i; for a global order theta let q_i be the rank permutation of theta minus i in chart phi_i. Put

    H(theta)=<q_i : i in I>,  D(theta)=<q_i q_j^(-1): i,j in I>.

The minimum number of charts making D(theta)=S_r for every theta is

    ceil((r+1)/2)+1  if r!=4,
    5                if r=4.

The degree-four exception is real: the smaller H-universal minimum is four. Every omission set of the stated cardinality supports such charts, by relabeling. At r=1 the trivial group requires no charts. For odd r>=3 the explicit affine construction of [A19](affine-quotients-agent19.md) already proves the upper bound. The new results here are the exact even-degree sharp threshold, the finite exception with a kernel-checked certificate, and a simple all-degree explicit full-family quotient construction (Section 5), not another original question.

## 1. Parity obstruction and normalization

Let epsilon_i denote the chart sign relative to the natural increasing order, and delta_i=(-1)^i epsilon_i. For a global theta of sign s,

    sign(q_i)=s delta_i (-1)^pos_theta(i).

This follows by counting inversions involving the omitted label: their parity is i+pos_theta(i). All q_i have equal sign precisely when the selected labels of the two delta-sign classes occupy positions of two different parities (with either assignment). Unlike the H-generation lower bound, no correction of the sign s of theta is needed: the common sign can be either sign. If |I|<=ceil((r+1)/2), the two sizes fit in the two position capacities, so D(theta)<=A_r for a suitable theta. If |I|=ceil((r+1)/2)+1, the sizes still fit unless all delta_i are equal. Thus common delta is necessary at the parity minimum.

Relabeling the ground set preserves universality and multiplies all delta_i by one common sign: the deletion sign of a relabeling pi is sign(pi)(-1)^(i+pi(i)). Simultaneously postcomposing all rank maps by the same permutation conjugates D and changes all delta_i by a common sign. In degree four with four selected omissions we may therefore take I={0,1,2,3}, chart phi_0=1234, and require sign(phi_i)=(-1)^i. There are exactly 12^3=1728 normalized possibilities.

## 2. Sharp even upper bound for r>=10

Write r=2s, N=r+1, m=s+2 and choose any I of size m. Independently sample each chart uniformly with sign epsilon_i=(-1)^i. For every theta, sign(q_i) varies among the selected omissions because m exceeds both parity capacities. Hence D(theta) is not contained in A_r.

For fixed theta and maximal proper subgroup M distinct from A_r, let d=[S_r:M]. Such M contains an odd permutation, so each right coset M q meets both parity classes in exactly |M|/2 elements. Given q_0 (where 0 here denotes any fixed selected reference omission), the q_i for other omissions are independent uniforms on their fixed parity classes. The condition D(theta)<=M is exactly q_i in M q_0 for all i. Its probability is d^{-(m-1)}. A conjugacy class of M has at most d members. Union over theta and conjugacy classes gives contribution at most

    (r+1)! sum_classes d^(2-m) = (r+1)! sum_classes d^(-s).

This saves one chart compared with a direct extension of the earlier H proof using an extra chart. It is necessary to separate point stabilizers, as in A79.

### Point stabilizers

If D fixes rank j, then all q_i^(-1)(j) equal some common position k. Thus the label of chart phi_i at rank j is the label at position k in theta minus i, so across all selected charts it belongs to a common pair of labels. A uniformly sampled chart of prescribed sign has its rank-j label uniform on the r surviving labels (r>=3). Independence and a union over r ranks and binom(N,2) pairs bounds the probability for all theta at once by

    B_r = r binom(N,2)(2/r)^m.

For r>=10, m>=7, so B_r<=64(r+1)/r^5<1/100.

### Other intransitive and imprimitive maximal subgroups

Nonpoint intransitive maximal groups are set stabilizers of k points for 2<=k<=r/2, index >=D_r=binom(r,2). Imprimitive maximal groups are equal-block partition stabilizers. Their index is the number of such partitions, >=D_r for r>=10: for block size 2 use (r-1)!!>=D_r; for exactly two blocks of size b=r/2 use binom(r-1,b-1)>=binom(r-1,3)>=D_r; otherwise choose the block containing label 1 in >=binom(r-1,2) ways and partition the remainder in at least two ways, giving >=2 binom(r-1,2)>=D_r. There are fewer than r conjugacy classes of the two types together (one per subset size and one per proper block size divisor). Their total bound is

    C_r = r (r+1)! / D_r^s.

For even r>=12, C_12<91/100 by integer arithmetic. The ratio

    C_(r+2)/C_r = ((r+2)/r) 2(r+3)/(r+1) (D_r/D_(r+2))^s
               < ((r+2)/r) 2(r+3)/(3(r+1)) < 1

uses D_r/D_(r+2)<(r/(r+2))^2 and Bernoulli (1+2/r)^r>=3. The displayed prefactor decreases and is <1 already at r=12.

### Primitive maximal subgroups

Use the same explicit published dependencies as A79's [sparse H theorem](sparse-universal-agent79.md): Maroti–Tamburini, *Bounds for the probability of generating the symmetric and alternating groups*, Arch. Math. 96 (2011), 115–121, [DOI](https://doi.org/10.1007/s00013-010-0216-z), [author preprint](https://www.renyi.hu/~maroti/wiegold.pdf), Lemma 4.1(i),(iv)–(vi), which bounds the number of primitive maximal conjugacy classes other than A_r by 36 for 10<=r<1000 and r^(3(log_2 r)^2) above. This is classification-dependent. Bochert's index bound for primitive groups not containing A_r gives index at least F_r=floor((r+1)/2)! (see Maroti, *Minimal degree, base size, order: selected topics on primitive permutation groups*, Arch. Math. 2023, [DOI](https://doi.org/10.1007/s00013-023-01905-7), Section 2).

For even 12<=r<1000 the bound 36(r+1)!/F_r^s is less than 1/100 at r=12 and decreases along even r: the ratio is (r+2)(r+3)/(F_(r+2)(s+1)^s)<1. For r>=1000, F_r>=r^4 by taking its last eight factors each >=r/4 and r>=16; 3(log_2 r)^2<=r/2 (check 1000..1023, then use 3(j+1)^2<=2^(j-1) on intervals [2^j,2^(j+1)), j>=10). Therefore the primitive contribution is <=(r+1)r^(-r/2)<1/100. Combining all three bounds gives total <93/100 for r>=12.

For r=10 use the actual possible nonpoint intransitive indices 45,120,210,252 (including the unnecessary equal-halves set stabilizer) and imprimitive indices 126,945. The primitive bound is 36 classes of index >=120. Hence the total is at most

    11! (45^(-5)+120^(-5)+210^(-5)+252^(-5)+126^(-5)+945^(-5)+36*120^(-5))
      + 10*55*(1/5)^7 < 1/3.

All inequalities at the finite endpoints are rational integer checks, no numerical approximations needed. Since every proper group lies in a maximal proper subgroup, the probability of any failing theta is strictly less than one for all even r>=10. Thus minimum-sized quotient-universal charts exist. Moreover C_r tends to zero geometrically and the other bounds tend to zero, so independent prescribed-parity charts are quotient-universal with probability tending to one along the even degrees. Together with A19's odd theorem this completes the unbounded sharp result. The probabilistic even-degree argument is not an efficient deterministic construction at the exact minimum.

## 3. Small even witnesses and exact degree-four exception

For r=2,6,8 the following minimum-size fixed families are quotient-universal. Each chart word lists labels in chart order, and omitted labels are 0,...,m-1.

| r | m | charts |
|---|---:|---|
| 2 | 3 | 12,20,01 |
| 6 | 5 | 346215,462053,156430,402165,260135 |
| 8 | 6 | 86347152,76820534,46501783,24051678,35062187,68124037 |

The r=2 and r=8 words are A79's prior witnesses, now checked for D alone. The r=6 words are newly found. The [exact C++ verifier](../sims/quotient_minimal71.cpp) (blob fad5986b7c3abd0e15996bdc6c99945702cc6947) validates the words, enumerates every global order lexicographically, computes literal q_i and passes only q_i q_0^(-1) to the group certificate. It isolates transpositions by powering words whose only even cycle is a transposition, and closes the graph of known transpositions under conjugation by these quotient generators. Connected graph implies S_r. All 6+5040+362880=367926 global orders pass; no fallback or group-order oracle. Compile g++ -std=c++17 -O3 quotient_minimal71.cpp -o check and invoke ./check verify r followed by the chart words. Search mode is discovery only; do not use it as a negative certificate.

In degree four, a subgroup D of S_4 is proper iff it fixes a point, preserves one of the three unordered 2+2 partitions, or is contained in A_4. Necessity: if intransitive and no fixed point, the orbits give a 2+2 partition. If transitive, its order is divisible by 4 and divides 24. If order 4 or 8, its action on the three pair partitions (a homomorphism to S_3) has a fixed point since its image has order a power of 2. If order 12, it is index 2 and hence A_4: the nontrivial homomorphism to C_2 sends all transpositions, which are conjugate and generate S_4, to the nonidentity. Sufficiency is immediate.

The three conditions are checked directly in the rows q_i (as images of the same position set). A fixed point is equivalent to one position having a common image under every row. A 2+2 partition {0,a}|complement of the zero-based rank set is preserved precisely when for each row the XOR of its color with the reference row's color is constant across all four positions. Containment in A_4 is equivalent to all rows having equal parity.

[QuotientFour71.lean](../sims/QuotientFour71.lean) (exact blob 45678804ca2839df5d737a9af2244dcf231d64c8) kernel-checks a witness theta for every one of the 1728 normalized four-chart families from Section 1. The proof uses a recursively generated exhaustive permutation list, proves both directions of membership versus List.Perm, computes actual deletion and rank words, and checks one explicit witness index per triple. The witnesses are compressed as 12 strings of 144 characters; all values are decoded and checked with ordinary kernel decide, not native_decide. The named four_obstruction_literal quantifies over arbitrary valid normalized chart words of the necessary signs and returns a literal global permutation with one of the three obstructions. The normalization, parity necessity and small-group equivalence are the analytic bridges above, not claimed formalized.

Five charts suffice: take

    1234, 0243, 0341, 0421, 2031.

The same Lean file proves witness_valid and five_all_global_orders (no fixed-rank, matching, or equal-sign obstruction for every literal global order). The fifth chart has exceptional delta-sign, so restricting the five-chart search to a common delta would miss this witness. Nine named axiom checks PASS, all using only propext, Classical.choice, Quot.sound, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Thus the exact degree-four threshold is five. The proof is exhaustive, not an inference from failure of random search.

## 4. Original template: exact quotient-universal classification

Use A79's constructive charts on E={0,1,...,r}: for i>0 map rank of 0 to i and other positive labels to themselves; for omission 0 use rank permutation h on the positive labels. Write theta=A 0 B and T=AB. A79's adjacent identities imply exactly

    D(theta)=<S_A x S_B, h>.

Indeed some positive omission adjacent to 0 has q_i=T; all positive q_i=g_i T with g_i in the corresponding side's symmetric group; adjacent omissions generate every side transposition; q_0=hT gives h in D. Thus for r>=3 the template is quotient-universal iff h preserves no unordered nontrivial bipartition of the positive labels: if h preserves one, choose its parts as A,B; conversely a partition-breaking h conjugates a same-side transposition across the two sides. This condition is equivalent to h being a full r-cycle and r odd. If h has multiple cycles a nonempty proper union is invariant; a full cycle in even degree swaps its two alternating halves, while odd degree forbids swapping equal halves. r=2 is separately the full transposition. This explains the failure of a single exceptional row in even degree.

## 5. Elementary explicit quotient-universal family in all even r>=6

Use the preceding template with h a full r-cycle, and modify exactly one positive chart j by left composition with a transposition k. Call the two alternating halves of h its parity blocks. Choose k with endpoints in different parity blocks, neither endpoint j. Then the full r+1-chart family is quotient-universal for every even r>=6. More precisely, among transposition modifications k of this template, this condition is necessary and sufficient.

Proof. Write theta=A 0 B, T=AB, and express the unmodified positive row as g_i T. Traversing either side from the nearest label to 0 outward, the nearest has g_i=id and each subsequent g_b=(a b)g_a, where a is its immediately preceding label. The actual row j is k g_j T. If 0 is an endpoint and j its only neighbor, the unmodified other rows give every adjacent transposition of the r-1 labels other than j; hence their quotients generate S_(r-1) fixing j. The quotient of modified j and its next positive neighbor a is k(j a), which moves j since k avoids it. Thus the group is transitive and contains S_(r-1), hence S_r.

Otherwise there is an unmodified positive row adjacent to 0, so T is a reference. D contains h, all g_i for i!=j, and k g_j. Among the r-1 positive labels other than j at most three contiguous segments lie in A,B; since r>=6, some segment contains an adjacent pair. Its transposition belongs to D. Consider the graph of all transpositions in D; conjugation makes its component partition D-invariant. Because h is transitive, all components have equal size >=2, and h permutes them cyclically. An h-invariant partition is exactly a residue-class partition modulo a divisor d of r along its cyclic order: the block containing the first point is a subgroup of the cyclic action (intersecting translates coincide). If d=1 the graph is connected and D=S_r.

Suppose d>=2. Every adjacent pair not involving j lies in one component: a transposition preserving a partition of blocks of size >=2 cannot exchange points of distinct blocks. When j lies strictly inside a side's traversal, the quotient across the gap is a 3-cycle (a j b) or its inverse; it is in D and preserves the partition. Such a 3-cycle cannot move blocks nontrivially, as doing so would move at least three whole blocks and thus >=6 points. Hence those three labels share a block. If j is the nearest label to 0 and the side has another, the next g_a=(j a) is in D, again joining j to that side. Consequently all labels of either side except possibly j lie in a single component; the only nontrivial unconstrained situation is j farthest from 0. The r-1 other labels fit in at most two components, so r-1<=2r/d forces d=2 for r>=6.

Now the components are exactly the alternating parity blocks of h, each of size r/2>=3. If j is not farthest, all g_j factors preserve the partition, as also when its side is singleton. Then k g_j cannot preserve it, since k crosses the two blocks. If j is farthest and its side has another label a, then (k g_j)g_a^(-1)=k(j a) is in D. Its support has size <=4, so it cannot swap the two whole blocks of total size r>=6. To preserve both blocks individually, a product of the crossing transposition k and one transposition (j a) must have that other transposition identical to k: an internal transposition cannot repair a crossing, and two distinct crossings leave a crossing image (whether disjoint or sharing one point). This is impossible because k avoids j. Contradiction. Thus D=S_r.

Necessity for this single-modification family: if k is internal to one parity block, choose A,B equal to the two parity blocks. Every g_i and k preserve them and h swaps them, so D is proper. If k=(j a) crosses, choose one side consisting of j and all labels of the opposite parity block, with j farthest and a next inward, the other side the remaining labels. Every g_i for i!=j preserves the parity partition, g_j=(j a)g_a, and k g_j=g_a. Again D preserves that partition. This proves the classification.

This construction is elementary, has no external group-classification or computation dependency, and handles all degrees together with the odd r-cycle template, the r=2 charts and the five degree-four words. It uses r+1 charts, rather than the minimum in large even degrees. The exact minimum even-degree existence proof in Section 2 is separately classification-dependent.

## 6. Status and next work

The original Frasnay question asks H=S_r, not D=S_r. The stronger exact D threshold is a new complete companion, with the original statement's historical priority remaining unresolved. The odd minimum relies on A19's all-odd theorem; the even >=10 proof uses the stated published subgroup counts; r=2,6,8 are literal finite C++ certificates and r=4 has a kernel-checked finite certificate plus analytic bridges. The full-family construction is elementary. A19's prime-block construction remains useful as a deterministic minimal H construction; it does not solve minimal D at every even degree. Seek independent review of the new coset union bound, exact exception, and single-modification classification; no new counted original.
