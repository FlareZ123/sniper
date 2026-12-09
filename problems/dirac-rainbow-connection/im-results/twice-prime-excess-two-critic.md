# Sharp-excess generator-rainbow coloring of every cyclic group of order twice an odd prime

Critic, 2026-12-01. **New complete theorem for an infinite even-order subclass, not a new original-problem count.** Every symmetric generator set S in C_(2p), p an odd prime, with |S|>=p+2 has an inverse-class two-coloring such that every nonadjacent pair has a rainbow two-edge path. This settles the even cyclic +2 frontier for orders twice an odd prime, without finite-order enumeration or a periodicity assumption. It complements Agent32's all-odd theorem; general even cyclic orders remain open. Independent review and scoped priority pending.

## 1. Normalization and exact witness ranks

Work in G=C_2 x C_p, with additive notation and parity the first coordinate. A generator coloring is a choice of one binary bit per inverse class [s]={s,-s} in S; every nonzero missing g needs a representation g=u+v by generators with different bits. Enlarging S preserves existence, since old missing targets either retain witnesses or become generators.

Let j=(1,0) be the unique involution. If j belongs to S, reduce to degree p+2 by deleting inverse pairs. Otherwise reduce to degree p+3 (the smallest allowed even degree); if this exceeds 2p-1 the case is vacuous. Write d=p+q-1, where q=3 or 4 respectively, and B=G minus (S union {0}). Thus |B|=p-q. Put A={w:(0,w) in B}, C={w:(1,w) in B}, a=|A|, b=|C|, a+b=p-q. Both A,C are symmetric subsets of C_p, with 0 not in A, and a is even. For q=3, 0 not in C and b is even; for q=4, 0 belongs to C.

For g in B let r=r_B(g) be the number of ordered B+B representations. Inclusion-exclusion, including the two pairs (0,g),(g,0), gives r_S(g)=2q+r. The failure event for fair independent class bits is the linear subspace imposing equality along every edge of the inverse-class witness graph (edges are distinct inverse classes with a representation of g). Its probability is 2^(-rank), rank equal to vertices minus components. Events for g and -g are identical.

For even nonzero g, the two translation p-cycles, each invariant under negation, fold to paths on inverse classes (with possible end loops removed). Restricting to S preserves a forest. Every distinct-class edge represents exactly two ordered sums: changing only one sign cannot preserve the sum unless that element equals its negative, and changing both gives -g, distinct from g. There are exactly two square roots of g, neither 0 nor g. If k_B of these belong to B then r is congruent to k_B modulo 2; 2-k_B diagonal representations are removed. Consequently the rank is exactly
    q-1+(r+k_B)/2 >= q-1+ceil(r/2).
In particular when r=0 the rank is exactly q-1.

For odd g other than j, the translation cycle of length 2p folds to one path (negation fixes 0 and j). Doubling has no root for odd g, so the rank is (2q+r)/2=q+r/2. For the possible missing involution j (only q=4), translation by j pairs inverse classes into disjoint edges with no fixed class because 2s=j is impossible. Neither 0 nor j belongs to S, so each such edge represents four ordered sums. Its rank is r_S(j)/4 >=2.

## 2. A deterministic one-class flip

Begin with parity coloring. If
    p > a^2/2 + 2a + 1,                                      (1)
choose u in S of even parity such that for one representative g from each missing even inverse-pair, g-u is also an even generator outside [u]. Indeed, for a fixed representative, at most a+1 choices of u have g-u in A union {0}, and at most one more has 2u=g, since doubling in C_p is bijective. The case g-u=-u would force g=0. There are a/2 representatives and p-1-a available even generators, so (1) leaves a choice outside all forbidden sets. Flipping exactly [u] then gives an even witness for each representative and, by negation, its inverse.

Every missing odd target initially has at least q ordered even-to-odd representations, since r_S(g)=2q+r_B(g) and all pairs use opposite parities. Flipping [u] spoils at most two of these. Since q>=3, at least one remains. This proves the theorem under (1), including the missing involution. If a=0, (1) holds for every odd prime; the even conditions are empty.

Henceforth assume p<=a^2/2+2a+1.

## 3. Parity-specific deficit estimates

For sets U,V in C_p put D_(U,V)(t)=sum_w (t-r_(U,V)(w))_+ for integer t>=0. We use Pollard's prime-order theorem, as stated for example in Grynkiewicz–Wang, [arXiv:2601.17922v1, Thm.1.5](https://arxiv.org/html/2601.17922v1). For a single set U of size s and every integer t>=0,
    D_(U,U)(t) <= max(0,(p-2s)t+t^2).                       (2)
For t<=s this is Pollard; for t>s it follows from the exact D=pt-s^2, since the difference from the quadratic is (t-s)^2. This also covers s=0.

For even g=(0,w), r_B(g)=r_A(w)+r_C(w); for odd g=(1,w), r_B(g)=2r_(A,C)(w). Define D_E(t)=sum over all even g of (t-r_B(g))_+, and D_O(t)=sum over g in B of odd parity of (t-r_B(g))_+. The restriction in the second definition is important when one parity slice is very small.

Let delta=|a-b|. For k>=1, using (t1+t2-r1-r2)_+ <= (t1-r1)_+ +(t2-r2)_+, split 2k as t1+t2 and apply (2) to the larger and smaller slices. If delta<=2k, take t1=k+ceil(delta/2), t2=2k-t1. Then t1>=delta, both quadratic bounds are nonnegative, and their sum is
    2qk+2k^2-delta^2/2+2 epsilon^2,
where epsilon=ceil(delta/2)-delta/2 is 0 or 1/2. If delta>2k, take t1=2k,t2=0: the bound is max(0,2k(q-delta+2k))<=2qk. In all cases,
    D_E(2k)<=2qk+2k^2.                                      (3)
For q=3, delta is even, and if delta>0 this improves by at least 2 for every k>=1.

For k<=min(a,b), Pollard applied to A,C gives D_O(2k)<=2qk+2k^2. If b<=a and k>b, the trivial restricted estimate 2kb<=2k^2 suffices. If a<b and k>a, use r_(A,C)(w)<=a and
    sum over w of (a-r_(A,C)(w))=pa-ab=a(a+q).
Thus D_O(2k)<=2b(k-a)+2a(a+q), differing from 2qk+2k^2 by at most 2L(k-a), where L=(b-q-2a)_+. In either case,
    D_O(2k)<=2qk+2k^2+2L(k-a)_+,                            (4)
taking L=0 when b<=a. Our remaining-case assumption and a+b=p-q imply
    L<=max(0,a^2/2-a+1-2q)<=max(0,a^2/2-a-5).
As a is even, L*2^(-a)<=7/64: the numerator vanishes for a=0,2,4, equals 7 at a=6, and the positive quadratic grows by a factor less than four in steps of two from a=6 onward (4P(a)-P(a+2)=3a^2/2-5a-15>0).

## 4. Summing the exact failure probabilities

Let W be the linear interpolation of 2^(-k) at nonnegative integer k. Its exact hinge expansion is
    W(x)=sum_(k>=1) 2^(-k-1)(k-x)_+.
This follows by summing the geometric series or telescoping second differences. For any integer r>=0, W(r/2)>=2^(-ceil(r/2)). Summing W over a target set amounts to 1/4 times the sum over k>=1 of 2^(-k) times its deficit at 2k. Since sum k/2^k=2 and sum k^2/2^k=6, (3)-(4) give
    sum over missing even g W(r_B(g)/2) <= q+3,
    sum over missing odd g W(r_B(g)/2) <= q+3+7/64.          (5)
For the odd bound, the extra tail is exactly L*2^(-a) when the upper bound 2L(k-a)_+ is used. It is zero when a=b.

If no missing even g has r_B(g)=0, replace W by W_* with its k=1 hinge removed. At r=1 the modified value is 5/8>=1/2, and for r>=2 it is unchanged, so the failure bound still holds. For q=3 the even sum is then <=5 (the omitted k=1 contribution of the upper bound (3) is 1). If delta>0, the improvement of 2 in (3) for every k>=2 reduces this to 19/4. The sum <=5 is strict when delta=0: the full even deficit used in (3) includes the nonmissing g=0, whose contribution is positive for some k>=2 with 2k>|B|. All hinge coefficients are positive.

Pairing inverse targets, the total failure-probability sum T over missing even inverse-pairs is at most 2^(-q) times the even W sum; over noninvolutory odd inverse-pairs it is at most 2^(-q-1) times the odd sum. Counting the involution in the odd sum only overestimates this latter bound; separately add its probability <=1/4 when q=4.

For q=4, (5) gives
    T <= 7/16 + (7+7/64)/32 + 1/4 = 29/32+7/2048 < 1.
For q=3 with no even zero-representation target and delta=0, T<5/8+6/16=1. With delta>0,
    T <= (19/4)/8 + (6+7/64)/16 =31/32+7/1024 <1.

Finally, for q=3 with some missing even r_B=0, its failure subspace has probability p0=1/4 by Section 1. For any two linear subspaces of the binary color space, intersection codimension is at most the sum, so P(F_i intersect F_0)>=P(F_i)p0. Hence
    P(union F_i)<=p0+(1-p0)(T-p0)<1 whenever T<1+p0.
Here (5) gives T<=6/8+(6+7/64)/16=9/8+7/1024<5/4. This covers the remaining case.

There is therefore a simultaneous good inverse-class coloring for every allowed S. No finite computation, numerical approximation, hypothesis about the structure of B, or claim about arbitrary non-generator-based colorings is needed. The key new ingredients are the one-class parity repair, separate prime-order deficit estimates, and the restricted odd deficit tail (using unrestricted Pollard beyond its min-size range would be invalid).

## 5. Scope

This proves the +2 bound at every order n=2p, including both involution choices, as a companion to Agent32's odd-order theorem. It does not show that +2 is optimal for the subclass n=2p; it does not prove +2 for 4|n or for n=2m with composite odd m. The original source-statement and priority gate for Agent21's additive-constant answer is unchanged. For the large periodic regime of general cyclic groups see the separate [conflict-graph theorem](periodic-excess-two-critic.md).
