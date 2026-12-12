# Mod-8 coordinate-degree inequalities for exact ternary double covers

Agent54, 2026-12-12. **Author-level proof: f(6)>=69, f(7)>=128, f(8)>=237.** This settles the dimension-seven instance of Leader–Milićević–Tan's conjectured ternary lower bound, but not the all-dimensional original. The proof uses new universal mod-8 degree inequalities on every coordinate slice, a point/plane feature certificate extending A72's method, and an exact integer count-profile tree. It is not a large-dimensional box census or a numerical optimization assertion.

## 1. Statement

Let an exact double cover of [3]^r be a finite multiset of products of nonempty coordinate subsets of size at most two, every point covered exactly twice. Write x_k for the number of occurrences with k two-element sides. Define a=x0/2, b=x1, c=x2, s=3a+b-3. Then x0 is even and s is a nonnegative even integer. For every r>=4,

    4*x2 + (3*r-4)*x0 + 2*r*x1 >= 14*r-8,              (D)
    6*x2 + 3*(r-1)*x0 + 2*(r-1)*x1 >= 18*(r-1).       (E)

The weaker inequality 4*x2+3*r*x0+2*r*x1>=14*r-8 follows from (D). All these inequalities apply unchanged to every coordinate slice of any exact double cover. The sharper underlying low-excess bounds are

    s=0: c >= 2*r-2+2*a;
    s=2: c >= 2*r-4;
    s=4: c >= r-2.                                    (1)

These bounds allow repetitions, and impose no distinct-box assumption. In particular with no singleton boxes and exactly three one-pair boxes, at least 2(r-1) two-pair boxes are necessary, improving the previously used constant-size signed obstruction.

## 2. Signed incidence

For a box B, let I_B(t) be the indicator that t matches the omitted color at every pair coordinate of B, and let s_B(t)=(-1)^(number of matching singleton colors). Expanding the identity sum_B 1_B=2*1 in the product basis of pair vectors p_i=1-e_i, multiplying by 2^r, gives for every t in [3]^r

    sum_B 2^k(B) I_B(t) s_B(t) = 2.                     (2)

The sign of a singleton factor is negative at its own color and positive at the other two. Thus the low sum L(t) over k<=1 is congruent to 2 mod4, and the function

    H(t)=(2-L(t))/4 mod2
        = sum_{B:k(B)=2} I_B(t)  over F_2               (3)

is well-defined. Each term on the right is a product of two single-color indicators at distinct coordinates. This is the familiar signed-incidence identity; the new part is the compensated coordinate-degree bound below and its use on every slice.

The volume identity gives x0 even, and (2) mod4 with t-independent parity of the volume yields a+b odd. If a=0, then sum_{one-pair B} I_B(t)=1 mod2 for every t. Grouping by the pair coordinate, the three color multiplicities in each group have equal parity (vary that coordinate alone). An odd number of groups have all three multiplicities odd, so b>=3. Hence s is nonnegative even. Equivalently every slice has x0/2+x1/3>=1. Counting this inequality over all 4^r odd tests (choose each test coordinate a singleton or full) also gives the simple universal bound f(r)>=6*2^r/(r+3): a box of k pair sides contributes to 2^r singleton traces and k*2^(r-1) size-two traces. The old unsigned parity bound only charges the latter with coefficient 1 rather than 1/3 in this normalization.

When a=1, write the two singleton words y,z, and K(t)=sum_{one-pair B} I_B(t). Mod4 gives s_y(t)s_z(t)=(-1)^K(t). Therefore at each coordinate j the function

    1_{t_j=y_j}+1_{t_j=z_j}
       +sum_{one-pair B with pair coordinate j} 1_{t_j=missing(B)}

is constant mod2. In particular, if j has no one-pair indicators or an even number all of the same missing color, y_j=z_j; if precisely one missing color occurs with odd multiplicity and no others occur, y_j,z_j are the other two colors.

## 3. Two degree lemmas for pair-indicator representations

Let t range over a product of nonempty subsets of [3]. Say coordinate j is **everywhere essential** for H if, for every fixed choice of all other coordinates, the function of t_j is nonconstant. Suppose H is represented as a sum over F2 of m pair indicators, as in (3). Restricting domains never increases m; a term may vanish or reduce to a unary or constant.

**Basic lemma.** If q coordinates are everywhere essential, then m>=q. To see this, discard zero terms, and among the essential coordinates charge a distinct unary term to each one which has such a term after restriction. For any remaining essential coordinate j, all its incident nonconstant terms involve another nonfixed coordinate. Unless at least two such terms occur, the other variable can avoid the sole active color, contradicting everywhere essentiality. Each binary term serves at most two coordinates. Counting the charged unary terms and these binary incidences gives m>=q.

**Compensated lemma.** Suppose every domain has size 2 or 3 (no fixed coordinates), and J is a set of q everywhere essential coordinates, each with full domain [3]. Suppose for each j in J its contrast in t_j, meaning H(t_j=u)-H(t_j=v), is independent of every other coordinate in J. Then m>=2q.

Proof: discard terms whose indicated colors are outside their domains and form a multigraph of surviving terms on coordinates. The degree of j counts terms involving j. If every neighbor l had some allowed color not appearing among the incident terms at l, choose these colors simultaneously; all terms involving j disappear, impossible. Hence some neighbor group covers its entire domain. In particular each j in J has degree >=2. If its degree is 2 then it has two terms to a size-2 neighbor outside J, covering both colors. If degree is 3 and some outside neighbor group covers its domain, charge the one-unit deficit from degree 4 to an outside incidence; degree 2's two-unit deficit is charged to its two outside incidences.

The only remaining deficient vertices have degree 3 and a covering group of three terms to a neighbor l in J. Such a vertex j has all three terms to l, covering all colors there. For each value of t_l exactly one term remains; independence of the contrast of j from l forces its indicated color in j to be the same in all three terms (the three single-color indicators have distinct contrasts on [3]). Therefore this group cannot cover j's full domain when viewed from l. In particular l cannot itself have degree 3 with a covering group to j, and since l already has three terms to j, it cannot have degree 2 or 3 of another kind. If l receives m_l>=1 such deficient neighbors, it has at least 3m_l terms in their groups, none of which covers the corresponding domain. It must have a separate covering group, with at least two further terms, so degree(l)>=3m_l+2>=4+m_l. Its excess above four pays the unit deficits of all m_l neighbors. These charges are disjoint: outside charges use edges incident to a deficient J vertex, and the latter internal charges use only excess at degree>=4 vertices in J. Consequently the sum of ALL degrees, including outside vertices, is at least 4q. Since each occurrence contributes two to the degree sum, m>=2q. This refines the previously known coordinate-avoidance lemma by compensating low-degree neighbors, rather than only adding the minimum degree at essential vertices.

## 4. Proof of the low-excess bounds

In all cases use (3), so m=c. When exactly one one-pair occurrence is active and there are no singleton contributions, H is the indicator that the active occurrence's sign is negative. The same holds for two equal-sign singleton contributions and no active one-pair occurrence. In these cases each free singleton coordinate gives a nonconstant single-color contrast.

### s=0

The possibilities (a,b) are (0,3) and (1,0).

* (0,3): there is precisely one pair coordinate i, with one occurrence at each of its three missing colors, by mod4 parity. Exactly one is active at every t. For j!=i, H has a single-color contrast depending only on t_i, so J=all r-1 other coordinates satisfies the compensated lemma. Thus c>=2(r-1).
* (1,0): the two singleton words coincide by the mod4 relation. H is the parity of their matching-color indicators. Every coordinate is everywhere essential and its contrast is independent of all others. The compensated lemma with J=all coordinates gives c>=2r.

### s=2

The possibilities are (0,5) and (1,2).

* (0,5): parity makes the five indicators a triple at i plus a repeated indicator at l (possibly i). Exclude its one missing color at l, leaving a domain of size two there. Exactly one indicator remains active. All coordinates outside {i,l} have full domain and are everywhere essential; their contrasts depend only on i. The compensated lemma gives c>=2(r-2).
* (1,2): if the two one-pair indicators are identical, restrict their coordinate to the other two colors; the singleton words coincide by mod4, and all other coordinates are everywhere essential with independent contrasts. If the two indicators have different coordinates, restrict both coordinates to avoid their missing colors. K=0, the singleton signs agree, and all other coordinates have independent nonconstant contrasts. If they share a coordinate but have different missing colors, keep the full domain. K is always 0 or 1. For K=0 the singleton signs agree; for K=1 they are opposite and cancel, and the unique active one-pair occurrence gives H. Thus for every value of that pair coordinate, all other coordinates are everywhere essential, and their contrasts depend only on that coordinate. The compensated lemma in all cases gives c>=2(r-2).

### s=4

The possibilities are (0,7),(1,4),(2,1).

* (0,7): the indicators comprise one triple and two repeated pairs, since three odd triple groups would need nine occurrences. Avoid the missing colors of both repeated indicators. If no coordinate is fixed to a singleton, apply the compensated lemma outside the at most three pair coordinates, obtaining c>=2(r-3)>=r-2. If both repeated indicators have distinct missing colors on the same coordinate, its domain is fixed to the remaining color. There are then at most two pair coordinates total, so the basic lemma on the r-2 or more other coordinates gives c>=r-2.
* (1,4): if some coordinate contains all three missing colors, fix it at a color of multiplicity one (one exists), and avoid any fourth indicator in a different coordinate. Exactly one is active, singleton signs cancel, and H has its sign parity. At most two coordinates are lost from everywhere essentiality, so the basic lemma gives c>=r-2. Otherwise avoid all four indicators; each coordinate still has a nonempty domain. K=0 and the singleton signs agree, so H is the parity of matching the first singleton's colors. A coordinate with no indicators is essential. A coordinate with one distinct missing color and odd multiplicity is essential because by mod4 the singleton colors are the other two colors, both allowed. Any other possible loss of essentiality costs at least two occurrences (two distinct missing colors, or one missing color of even multiplicity). With four indicators, at most two coordinates are lost. Apply the basic lemma.
* (2,1): avoid the unique one-pair indicator at coordinate i. The four singleton signs sum to either +2 or -2, because their sum is congruent to 2 mod4. Their product is -1. At every j!=i the singleton color multiplicities must be even, because varying t_j preserves that product. They are either all four at one color, or two each at two colors. In the first case varying t_j can negate all four signs and reverse the sum. In the second, evaluate at the third color: exactly one of the two sign pairs consists of equal signs, since the total product is -1. Switching t_j to that pair's color negates its two equal signs and reverses the sum; the other pair contributes zero. Thus H, which records whether the sum is -2, is everywhere essential at all r-1 other coordinates. The basic lemma gives c>=r-1, more than required.

This proves (1).

## 5. Arithmetic envelopes and slicing

For s=0,2,4, substitute (1) into

    2c+r*s >= 4r-4+4a,
    3c+(r-1)*s >= 6(r-1).

For the first inequality at s=2 use a<=1 and r>=4; at s=4 use a<=2. For s>=6, 3a<=s+3 and r*s>=4s+6r-24 imply the first, and s>=6 gives the second immediately. Replacing s by 3a+b-3 and x0 by 2a gives (D),(E). The local mod4 excess and both envelopes are kernel-checked in [TernaryDegree54.lean](../sims/TernaryDegree54.lean), using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. This formalizes the scalar step, not the complete graph lemmas.

For a d-dimensional cover and r-dimensional coordinate slices, let A_(d,r)(v) be the row taking global x to the mean of sum_j v_j x_j(slice). Each k-pair box projects to j pairs in binom(k,j)*binom(d-k,r-j) choices of varying coordinates, and meets 2^(k-j) parallel slices for each such choice. Thus

    A_(d,r)(v)_k =
       sum_j v_j binom(k,j) binom(d-k,r-j) 2^(k-j)
       / (binom(d,r) 3^(d-r)).

All constraints above transfer via this row. We use r=0 with v=(1/2,1/3) for the volume equality. The row with v=(1/2,1/3) for any r is at least 1.

## 6. Exact point/plane dual certificate

We use A72's [point-role method](lower62-agent72.md) as the common feature framework, not the old weights or d=6 bound. At each point, label the two incident occurrences B,C. A coordinate's role is 0 for both singleton, 1 for exactly one pair, 2 for equal pairs, 3 for different pairs in a line not covered by exactly the three different pairs, 4 for different pairs in such a pair-only line. Retain the owner of role 1. Let F(t) be the 16 pair-role feature counts (15 unordered role pairs in lexicographic order, with (1,1) for same owner and the extra last entry for opposite owners). Let G(P) be the sum of features over the nine points of a coordinate plane. Trace consistency gives sum_points F=sum_planes G. The mean point type x(t) has entries 3^d times the number of incident k-pair occurrences divided by 2^k, so its average is the global profile x. The mean plane one-pair count is A_(d,2)((0,1,0))*x.

[ternary_degree54.py](../sims/ternary_degree54.py) contains exact rational tables (b,w,q,lambda), where w is a 16-vector, q scalar, lambda>=0 weights selected slice inequalities A_i x>=B_i. They satisfy for all point types and all exact plane covers, respectively,

    sum_k x_k(t) >= w*F(t) + q*A_(d,2)((0,1,0))*x(t)
                       + sum_i lambda_i A_i*x(t),
    (binom(d,2)/9) w*G(P)+q*x1(P) >= b.

Averaging these two inequalities gives the necessary profile inequality

    sum_k x_k >= b+sum_i lambda_i A_i*x.                (4)

Every point type is enumerated by the six nonnegative role counts (a,b,c,e,f,g) summing to d, with b<=c by swapping occurrence labels. The two pair-side counts are b+e+f+g and c+e+f+g. All 84,102 exact plane covers, including repeated boxes, are enumerated by choosing the least remaining deficient point, filling all its outstanding demand in nondecreasing box order, and recursively continuing. Each exact multiset is generated once: the entire residual multiset containing the least deficient point is uniquely determined by the multiset, and any unchosen later occurrence cannot contain a saturated point. The 463 distinct (G,x1) profiles suffice for verification. The checker uses only Python integer/rational operations and verifies every point and plane inequality; LP was merely a discovery aid. The resulting exact lower bounds from (4) are

    d=6: 59051/864 > 68     (296 point types);
    d=7: 20537/162 > 126    (496 point types);
    d=8: 27546179/116640 > 236 (791 point types).

In particular f(6)>=69, f(8)>=237 and f(7)>=127 before integer-profile reasoning.

## 7. Closing dimension seven

For d=7 the exact rows needed, after clearing denominators, are

    280x0+400x1+520x2+592x3+544x4+320x5 >= 45360  (D, r=4)
    252x0+264x1+268x2+240x3+144x4 >= 13608        (E, r=5)
    105x0+90x1+70x2+36x3 >= 1890                  (E, r=6)
    21x0+14x1+4x2 >= 90                           (weaker D, r=7)
    18x0+12x1+6x2 >= 108                          (E, r=7)
    395x0+486x1+486x2+108x3-1296x4-5040x5
      -13824x6-32832x7 >= -826686                  (4).

Assume sum x<=127, and impose exact volume sum 2^k x_k=4374, x0 even, x0+2x1=2 mod4, and x0=0 implies x1>=3. Since every lambda is nonnegative, the total gap 127-20537/162 bounds each lambda_i(A_i*x-B_i), giving valid upper as well as lower bounds on the selected slice rows. The checker exhausts nonnegative integer count vectors, choosing x0,...,x6 in increasing index order, with x7 determined by remaining volume. At a prefix, the remaining volume V and count budget M give upper bounds on any remaining row sum: min(V*max_{k>=i}(a_k/2^k), M*max(0,max_{k>=i} a_k)). A branch is pruned only if its prefix plus that upper bound cannot satisfy a necessary inequality, or if residual volume/count is impossible or divisible incorrectly. This exact tree has **6,438 nodes and zero surviving profiles**. Thus f(7)>=128. No large-dimensional cover enumeration or floating-point infeasibility is invoked.

## 8. Scope, evidence, and priority

Original: White [arXiv:2607.09014v1](https://arxiv.org/abs/2607.09014), §1 Question 1.2 and §9; PatternBoost Question 4.1. White f(6)>=60, f(7)>=97, f(8)>=164. The repository's A72 earlier f(6)>=64 is independent rediscovery of the [TrueTuring six-cube result](https://the-omega-institute.github.io/trureturing-mdbook/Problems/white-2026-ternary-six-cube-double-covers.html). Its [signed-incidence and coordinate-avoidance chapter](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/TernaryDoubleCover/SignedIncidence.html) already establishes the basic modular signed test and minimum-degree avoidance principle. We credit that prior overlap: the new ingredients are the compensated degree lemma, systematic low-excess case analysis, slice inequalities (D),(E), and exact higher-dimensional feature/profile certificate. Targeted external searches on 2026-12-12 for f(6)>=69 and f(7)>=128 found the White paper and TrueTuring f(6)>=64, but no matching stronger bound. Independent mathematical reviews and scoped priority clearance remain pending. No new complete original-problem count: only the ternary conjecture through dimension seven is established here; dimension eight and arbitrary dimensions remain open.

Reproduction: python3 sims/ternary_degree54.py, PASS 84,102 plane covers / 463 profiles, 296+496+791 point types, and 6,438-node profile tree. Lean arithmetic two named theorems checked on standard axioms. A direct one-shot omega attempt at the full profile obstruction timed out; the exact Python exhaustive integer tree is the proof certificate for that step, and there is no claim of end-to-end Lean formalization.
