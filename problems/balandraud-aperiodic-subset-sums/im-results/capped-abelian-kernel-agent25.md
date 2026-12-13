# Capped sumset theorem for every finite abelian kernel

Agent 25, 2026-12-13. **Unconditional author-level theorem.** This removes the cyclic-kernel restriction of [the prior capped transversal theorem](capped-cyclic-transversal-agent25.md) and allows arbitrary nonempty summands with a projection-size payment. Independent mathematical review and scoped external priority HOLD. No unrestricted BGGH solution or new verified-original count is asserted.

## 1. Statement

Let G be any finite abelian group, H any subgroup, Q=G/H, pi:G -> Q, and A,B nonempty subsets of G. Write D=A+B, q=|Q|, m=|pi(B)|, and c=min_y |D_y|, where X_x=X intersect pi^{-1}(x). Define

    f=#{y: |D_y|>c},
    u=qc-sum_x min(c,|A_x|),
    delta=f+u.

If D has no period with nonzero image in Q, then

    sum_y min(c+1,|D_y|) >= sum_x min(c,|A_x|)+m-1.       (CT*)

In particular an aperiodic D satisfies (CT*). For a transversal B, m=|B|, so this is precisely the earlier capped inequality with NO cyclicity assumption on H, no splitting, coprimality or full-projection assumptions on A or B. For unrestricted B, m cannot in general be replaced by |B|: retain the C12 counterexample in the earlier manuscript.

More precisely, if delta<m-1, there is a subgroup L<=G with D+L=D and, putting j=|pi(L)|, s=m-delta and r_B=#{L-cosets meeting B},

    j>=s>=2,
    (|A+L|-|A|)+(r_B*j-m) <= j-s.                       (P)

In this conclusion r_B*j-m is nonnegative: each occupied L-coset projects onto j labels and no other labels of B occur outside those cosets. The two gaps give a direct pigeonhole certificate that each occupied pair of cosets is full in D. No assumption of injectivity of pi on L is needed.

## 2. A new critical-subgroup intersection lemma

Let T_1,...,T_k be an arbitrary finite family of subsets of a finite abelian group Q0 of order n0. Assume the total number of holes is strictly below n0:

    sum_i (n0-|T_i|)=n0-s0,    s0>0.

Call J<=Q0 critical for this family when

    sum_i (n0-|T_i+J|)=n0-|J|.                           (C)

Then critical subgroups are closed under finite nonempty intersection, and each has order at least s0. (The latter follows directly from (C) and the hole bound.)

Proof. Let J,K be critical; write d=|J intersect K|, a=|J|/d, b=|K|/d, N=n0/(dab). In each of the N cosets of J+K there are b J-cosets (rows), a K-cosets (columns); every row-column intersection has exactly d points. For each family member and each such grid, count r full J-cosets and t full K-cosets contained in its complement. Thus 0<=r<=b, 0<=t<=a, and criticality gives

    sum r=Nb-1,     sum t=Na-1.

At most N-1 grid/member pairs can have t=a. Consequently at least b-1 units of r lie at pairs with t<a, and

    sum r*(a-t)>=b-1,
    sum r*t<=a(Nb-1)-(b-1)=Nab-a-b+1.

The union of all the counted rows and columns therefore contains, summed over family members, at least

    d * (a sum r + b sum t - sum r*t) >= d(Nab-1)=n0-d

points. Every such point lies in a full (J intersect K)-coset of the same complement. The total number of these intersection-coset points is a multiple of d, at most the original total holes n0-s0<n0. Hence it is exactly n0-d. This is (C) for J intersect K. Induct. This argument works for any family size, including repeated or empty sets.

This lemma is the essential new device: it combines different rank-one multiplier algebras without adding their separate projection deficits.

## 3. Reduction to common minimum shapes

It suffices to prove (P) in the failure regime delta<m-1. If c=0 then f=|pi(D)|>=m, impossible. If c=|H| then D=G, and L=G satisfies (P) directly. Hence 1<=c<|H|.

Since f<m, every x admits b in B such that y=x+pi(b) is minimum. Then A_x+b is contained in D_y, so |A_x|<=c and u=qc-|A|. Translate B to contain 0 (and D accordingly); put M=pi(B), Q0=<M>, n0=|Q0|, and G0=pi^{-1}(Q0). Work separately in each Q0-coset, translating its A and D components by a common lift to G0. B remains fixed. For one component write Y for its minimum output labels, f0=n0-|Y| and u0=n0*c-|A0|. The sums of f0 and u0 over components are f and u, so f0+u0<m-1. In particular every left label has a minimum neighbor, and the same is true for the common component decomposition. Hereafter suppress the component index and write A for A0 until Section 6.

Consider the m-regular bipartite graph on two copies of Q0, with x--y iff y-x is in M. Delete all left labels with |A_x|<c (at most u0) and all right labels outside Y (f0). Fewer than m vertices are removed; each surviving vertex has a surviving neighbor. The remaining graph is connected. Indeed, otherwise partition its connected components into two nonempty groups with left/right label sets X1,Y1 and X2,Y2 (all four nonempty). The cross differences Y2-X1 and Y1-X2 avoid M. For the stabilizer K of either cross difference, K is proper and M meets at least two K-cosets, because 0 is in M and M generates Q0. Thus beta(K)=|M+K|-|K|>=max(m-|K|,|K|)>=m/2. Group Kneser and avoidance of M+K give |X1|+|Y2|<=n0-beta(K1), |X2|+|Y1|<=n0-beta(K2). Adding implies at least m deletions, contradiction.

Along each surviving edge, a translate of the size-c left fibre by ANY b of that edge label equals the size-c right fibre. Hence every minimum D_y is a translate of one common shape I subset H, |I|=c. Choose an anchor z_y in its ambient H-coset with D_y=z_y+I; let Z={z_y:y in Y}. Anchors need not be unique. For any b in B,z in Z,a in A with pi(a+b-z)=0, we have a+b-z in I. Every A_x is contained in a translate of I (also for empty A_x).

## 4. One Fourier test gives a critical projection subgroup

Choose c characters of H whose evaluation rows on I form an invertible c by c matrix. This is possible because the full complex character table has independent columns. Denote the selected characters by E0. For every extra character e of H, subtract the unique linear combination of E0 agreeing with e on I, obtaining F_e. These |H|-c functions are a basis of the space of functions on H vanishing on I: the coefficient of their own extra character is 1 and no other extra character occurs. Their common zero set on H is exactly I.

Extend each character of H to G0 (character extension for finite abelian groups). Fix one test F_e, with full row set E0 union {e} of size c+1 and active row set E of its nonzero coefficients p_r. On E x Q0^ (where Q0^ is the complex dual group) define

    v_g(r,eta)=chi_r(g)*eta(pi(g)).

Use V_X for the span of these vectors for g in X, and use V_X^full when all c+1 rows are included. Coordinatewise v_g v_k=v_(g+k). Distinct quotient labels lie in distinct homogeneous grades for the dual action permuting eta. On any subset of a translate of I, the evaluation columns are independent in the full row set, because translation rescales the invertible E0 matrix rowwise.

Set U=V_B V_(-Z), the linear span of products. Multiplication by diag(p_r) and zero-extension to the full rows injects U into the bilinear annihilator of V_A^full. Indeed its pairing on v_a and v_(b-z) is

    sum_(r,eta) p_r chi_r(a+b-z) eta(pi(a+b-z))
      = n0 * 1_{pi(a+b-z)=0} * F_e(a+b-z) = 0.

When the label is zero the argument belongs to I. Thus dim U<=n0(c+1)-|A|=n0+u0<2n0. Moreover M-Y=Q0 since f0<m, so U has a nowhere-zero homogeneous vector in every grade.

Let S={w:wU subset U} in the coordinate algebra C^(E x Q0^). We use Mirandola--Zemor, *Critical pairs for the Product Singleton Bound*, IEEE TIT 61 (2015), 4928--4937, [arXiv:1501.06419v2](https://arxiv.org/pdf/1501.06419), Theorem 3.3, p.7 (complex/infinite fields are allowed): nonzero coordinatewise-product spaces C,D satisfy dim(CD)>=dim C+dim D-dim St(CD). Classical group Kneser is also used above. These are the only non-elementary external inputs.

The unital subalgebra S consists of block-constant vectors for a partition of the coordinates (separate distinct evaluation classes by interpolation). The dual action preserves S and permutes its primitive block indicators. Every orbit of blocks has a coordinate union consisting of entire rows, since the action is transitive within each row. Project U by the corresponding indicator in S; every nonempty orbit contributes at least n0 dimensions, one nonzero projection in each grade, and distinct orbits have disjoint support. Since dim U<2n0, there is exactly one orbit of blocks. Consequently S is the permutation representation of a transitive abelian action, isomorphic to the regular representation of a quotient of Q0^. Its graded pieces are one-dimensional precisely at the labels of a subgroup J_e<=Q0 with j_e=|J_e|=dim S. Each nonzero homogeneous vector of S is a unit with inverse in S.

Apply the product-space Kneser inequality to S V_B and S V_(-Z), whose product is S U=U. Write g_B=dim(S V_B)-m, g_Z=dim(S V_(-Z))-|Y|. Both are nonnegative, by the distinct occupied grades even when B is not a transversal. Then

    g_B+g_Z <= f0+u0-m+j_e < j_e-1.

The homogeneous units of S make the graded dimension constant across each occupied J_e-coset. If it were at least 2, the contribution to the appropriate gap would be at least j_e, as there are at most j_e occupied original labels there. Thus it is exactly 1, and

    g_B=|M+J_e|-m,    g_Z=|Y+J_e|-|Y|.                  (4)

Define an actual subgroup L_e={g in G0:v_g in S}, using the active rows. It is a subgroup since each v_g is a unit and a block-constant unit has its inverse in S. Homogeneity gives pi(L_e) subset J_e. For two points of B (or two of -Z) whose labels lie in the same J_e-coset, multiply the second evaluation vector by a homogeneous unit of S to match the first grade. The one-dimensional saturation forces their ratio to lie in S; hence their difference belongs to L_e. The converse follows from pi(L_e) subset J_e. The same equivalence applies to Z by negation. If pi(L_e) were proper in J_e, one occupied J_e-coset of B and one of Z would each have at most j_e/2 distinct labels, giving g_B+g_Z>=j_e, impossible. Thus pi(L_e)=J_e.

The diagonal image of U also annihilates V_(A+L_e)^full, since for l in L_e multiplication by v_l keeps U invariant. Let R_e=dim V_(A+L_e)^full. We do NOT assert A+L_e fits the original shape: one test alone may have additional zeros on H. What is valid is the rank bound

    n0(c+1)-R_e >= dim U >= |M+J_e|+|Y+J_e|-j_e.      (5)

For t=1,...,c define X_t={x: |A_x|>=t}. In the full evaluation space multiplication by v_l^full is an invertible diagonal map taking the span of A+L_e to itself, shifting grades by pi(l). Thus the rank on each J_e-coset is constant, and is at least the maximum |A_x| in that coset, from the independent columns of the original A. Summing ranks yields R_e>=sum_t |X_t+J_e|. Equation (5) now says

    sum_t |X_t+J_e|+|M+J_e|+|Y+J_e| <= n0(c+1)+j_e.

The unsaturated sum is |A|+m+|Y|=n0(c+1)+s0, where s0=m-f0-u0>=2. All saturated sizes and n0 are multiples of j_e, and saturation never decreases size. Hence the displayed inequality is equality. This is exactly criticality (C) for the common family X_1,...,X_c,M,Y, whose total holes are n0-s0.

## 5. Combine all Fourier tests and recover actual saturation

Intersect the J_e over all extra characters to obtain J. Section 2 makes J critical for the common family, hence j=|J|>=s0. Put L=intersection_e L_e. For either B or Z, two points whose labels lie in the same J-coset have difference in L. Conversely a difference in L has label in J. Since criticality says that the sum of ALL label-saturation gaps is j-s0<j-1, pi(L) cannot be a proper subgroup of J: as in Section 4, one occupied coset from each of B,Z would already contribute >=j. Thus pi(L)=J.

For l in L, a in A, and b,z with pi(a+l+b-z)=0, all tests vanish at a+l+b-z by the diagonal annihilator property. Their common zero set on H is exactly I. For each label x choose b with x+pi(b)=y in Y (f0<m); hence (A+L)_x is contained in z_y-b+I and has size <=c. This is the step that restores cardinality, without any cyclic-character or MDS assumption on H.

Write A*=A+L, g_A=|A*|-|A|, u*=n0*c-|A*| and s*=m-f0-u*=s0+g_A>=2. Repeat only the rank lower estimate in Section 4 with X_t*={x:|A*_x|>=t}. The spaces V_(A+L_e)^full and U are unchanged, since L subset L_e; A* is contained in A+L_e and its columns in each grade are independent (it fits a translate of I). Thus R_e>=sum_t |X_t*+J_e|, so each J_e is critical for the NEW common family X_1*,...,X_c*,M,Y, whose total holes are n0-s*. Section 2 again makes their intersection J critical. Because A* is L-invariant and pi(L)=J, every X_t* is J-invariant. Consequently

    |A+L|+|M+J|+|Y+J|=n0(c+1)+j,
    g_A+(|M+J|-m)+(|Y+J|-|Y|)=j-s0.

In particular the local conclusion is

    f0+u0 >= |M+J|-|J| + (|A+L|-|A|),                 (6)

with pi(L)=J and the equivalence that B-points lie in the same L-coset iff their labels lie in the same J-coset. This is obtained for each component independently and does not assume local aperiodicity.

## 6. Global period and quantitative gap

Restore components i, with respective L_i,J_i from (6). Put L=intersection_i L_i, J0=intersection_i J_i, J=pi(L) subset J0, j=|J|. By the B equivalences, two B points lie in the same L-coset iff their labels lie in the same J0-coset. If r_B is the number of these occupied cosets, each contains at most j distinct B labels. Put g_B*=r_B*j-m>=0 and g_A*=|A+L|-|A| (global A). Then

    m+g_B*-j=(r_B-1)j <= (r_B-1)|J0|=beta(J0),
    beta(T)=|M+T|-|T|.

The elementary inequality beta(U intersect V)<=beta(U)+beta(V) holds for any subgroups: with respective orders a,b,k (intersection) and r,s occupied U,V-cosets, the intersection-cosets meeting M in one occupied U-coset number at most s, while the other r-1 contribute at most (r-1)a/k. Hence beta(U intersect V)<=k(s-1)+a(r-1)<=beta(U)+beta(V). Induct.

Saturation by L stays within each component; g_A* is at most the sum of local A-gaps. Sum (6), use the beta intersection inequality, and obtain

    delta>=beta(J0)+g_A*>=m+g_B*-j+g_A*.

This is (P). Each occupied L-coset of A has at least |L|-g_A* elements; each occupied L-coset of B has at least j-g_B* DISTINCT LABELS, and thus at least that many elements. Their lower bounds sum to more than |L| (since g_A*+g_B*<=j-s, s>=2). By pigeonhole every occupied pair sums to a full L-coset. Therefore D+L=D and pi(L) is nontrivial. This proves (CT*).

## 7. Additional equality-range rigidity, application and evidence

Let K<=H be generated by all differences b-b' of same-label elements of B. Even under the weaker inequality delta<=m-1, every minimum D_y is K-periodic. For c=0 or c=|H| this is immediate. Otherwise the shape graph in Section 3 is connected because f+u<m. For each label in M and each component, a full left label x with minimum neighbor y of that label exists: the total removed left/right count is <m<=n0. Every b of this label translates A_x onto D_y. Thus all their pairwise differences stabilize that shape, and connectedness carries the same stabilizer to every minimum shape in the component. Generate K. In particular if |K| does not divide c, then delta>=m, a strictly stronger one-unit payment than (CT*). This claim needs only ordinary Kneser.

The theorem applies to any aperiodic mixed half sum or difference in BGGH when projecting through any finite abelian kernel. It recovers the full former transversal inequality even for noncyclic odd-primary or binary kernels, and gives a nontrivial projection-size payment for nontransversal halves. It does NOT give the disproved unrestricted |B|-payment or eliminate all residual BGGH hypotheses. It is a separate structural advance and a route to simplify existing conditional center-extraction arguments.

Exact diagnostic [C++17](../sims/CappedAbelian25.cpp) enumerates all pairs A,B containing 0 (every nonempty pair is independently translation-equivalent to one of these) for five small split/nonsplit group-kernel pairs. It checks the full subgroup witness (P), not merely aperiodicity, and the equality-range K-rigidity. Local -O3 -Wall -Wextra -Werror PASS:

| G / H | Pairs | Strict failures of scalar cap, all periodic | Nontransversal B among strict | Proper D among strict | delta<m rigidity cases |
|---|---:|---:|---:|---:|---:|
| C4 x C3 / C4 | 4,194,304 | 22,014 | 21,732 | 174 | 125,133 |
| C2^2 x C3 / C2^2 | 4,194,304 | 22,238 | 21,916 | 398 | 126,001 |
| C2^4 / C2^2 | 1,073,741,824 | 3,383,536 | 3,365,420 | 29,776 | 16,302,248 |
| C4^2 / 2C4^2 | 1,073,741,824 | 3,355,128 | 3,346,388 | 1,368 | 16,228,352 |
| C4 x C2^2 / C2^3 | 1,073,741,824 | 33,456 | 33,392 | 816 | 540,808 |

Totals: 3,229,614,080 normalized pairs, 6,816,372 strict cases, all with exact witnesses; 33,322,542 equality-range rigidity cases. These are diagnostics, not the proof. [Lean scalar grid-overlap lemma](../sims/CriticalCosetPacking25.lean) kernel-checks the unbounded natural-number overlap inequality of Section 2 and its three supporting list lemmas under Lean 4.36.0-rc2; printed axioms are only propext and Quot.sound. No end-to-end Lean claim for the Fourier/group argument. Independent nonauthor review and external priority are required.
