# Finite-group circular bounds: scalar twisted quotient reduction and full triple theorem

Agent 111, 2026-12-15. **Author-level proof, independent review requested.** This is an extension of the [separating abelian quotient theorem](separating-quotient-agent111.md), not a new count of the already verified abelian original.

Let G be a finite nontrivial group, p its least prime divisor, A a finite nonempty subset of size k, and C_n(A) the ordered n-fold product set with unequal adjacent factors including the closing edge. Write b_n=n(k-2)+1 for even n and b_n=n(k-2)-2 for odd n.

**Theorem.** For every finite group G, the bound |C_n(A)| >= min(p,b_n) holds at n=2 and n=3; also at every n>1 when k<=3 or p<=3. More generally, the bound at every length follows whenever a separating scalar quotient of the type below acts trivially or has a collision on A. Consequently the remaining general finite-group problem reduces exactly to the following scalar finite-field problem:

    Let F be a finite field of characteristic q, p>=5 a prime <=q,
    lambda in F^* have odd order >1 with every prime divisor >=p,
    and B a set of k>=4 distinct field elements. For n>=4, is the
    set of sums sum_{i=0}^{n-1} lambda^i b_i, over cyclically
    proper words in B, of size >=min(p,b_n)?

The converse reduction is literal: realize the scalar data inside F^+ semidirect C_ord(lambda) with A the grade-one coset subset. The group's smallest prime divisor is at least p, so a scalar failure would be a finite-group counterexample. No general solution of this last injective scalar regime is claimed.

## 1. Small primes and small sets

k<=1 and k=2 are immediate from the signed bound and the even alternating word. n=2 is Balister–Wheeler's finite-group restricted product-set theorem (Acta Arith. 140 (2009), 105–118, DOI 10.4064/aa140-2-1). We use throughout the ordinary product-set theorem |XY|>=min(p,|X|+|Y|-1) for nonempty finite X,Y.

For p=2, choose one variable slot whose two neighbors are a fixed equal letter, with at least two alternatives. Such a slot exists in even cycles n>=4 and odd cycles n>=5; n=3 is trivial when k=3 and varying a third letter after a fixed pair handles k>=4. For p=3, even n>=4 and odd n>=7 have two independent such slots: use even alternation, or (ab)^m c and vary its first m-1 b-slots. Each slot has at least two choices, so the ordinary product-set theorem gives three products. Odd n=5 with k>=4 has one independent slot with at least three choices. At n=5,k=3, if all letters commute apply the abelian theorem; otherwise choose a noncommuting pair b,c and the remaining a. The words a x y a z, where (x,y) is (b,c) or (c,b) and z independently lies in {b,c}, give at least three products. At n=3,k>=4, a noncommuting pair b,c has two distinct ordered pair products, followed by either of two other letters, again giving at least three. Commuting A reduces to the known abelian theorem. Thus below assume p>=5 and k>=3.

## 2. Reduction to a scalar coset quotient

Replace G by H=<A>, using p(H)>=p. By the Feit–Thompson odd-order theorem H is solvable. Choose a in A and put B0=A a^{-1}; it contains the identity. Let K=<a^i B0 a^{-i}:i in Z>. Then K is normal in H (invariant under a and under the subgroup K containing B0), H=K<a>, and H/K is cyclic. Since k>=2, K is nontrivial. Let M=K/[K,K], a nonzero abelian group because K is solvable. Conjugation by a induces an automorphism phi of M. The images of B0 generate M under phi; in particular they cannot all be zero.

Take a nonzero primary component M_q and a maximal proper phi-invariant subgroup of that component. Quotienting it and killing the other primary components gives a simple nonzero phi-module V. Because qV is invariant and proper in this finite q-group, qV=0. Thus V is a vector space over F_q on which phi acts irreducibly. It is one-dimensional over the field F=F_q[phi] (the minimal polynomial of phi is irreducible); phi acts as multiplication by lambda in F^*. Let pi:K->F be the quotient homomorphism. The B0 images generate F under lambda, so pi(B0) contains zero and at least one nonzero element. The characteristic q divides |K|, and the order e of lambda divides the order of a, so q>=p and every prime divisor of e is >=p.

If lambda=1, the kernel of pi is normal in H and K/ker(pi) is central in H/ker(pi). Since H/K is cyclic, H/ker(pi) is abelian, and it distinguishes at least two elements of A. Apply the previous separating-quotient theorem. Otherwise e is odd and >=p. Each A-element is written x a with x in B0, and a product of n such elements equals

    (x_0 phi(x_1) ... phi^(n-1)(x_(n-1))) a^n

where phi here also denotes conjugation on K. Hence its projected coset coordinate is sum lambda^i pi(x_i). Different coordinates give disjoint fibers of C_n. Write l=|pi(B0)|>=2 and let the nonempty fiber sizes be s>=t>=w>=... . For any proper projected label pattern the factors vary independently; its product fiber contains at least min(p,1+sum(fiber size-1)) products. A same-label internal adjacent pair can be grouped as a distinct ordered pair of actual elements, giving min(p,2s-3) when its fiber size is s>=2. All such blocks are independent. In proving the bound we may assume |C_n|<p, so all these lower bounds, and quotient sumset bounds with cap p, apply uncapped to the constructed nonempty subsets.

## 3. Weighted pair and triple estimates over a finite field

We include the characteristic-saturation details to avoid assuming a polynomial coefficient remains nonzero beyond its valid factorial range. Let F have characteristic q>=p>=5.

**Pair lemma.** For any finite B subset F of size b>=2 and lambda not 0,1,-1, the weighted restricted pair image R={x+lambda y:x,y in B,x!=y} has size >=min(p,2b-2). To prove this, use the standard Combinatorial Nullstellensatz: if the image has at most T values, enlarge it to a T-element set D and form (x-y) prod_{z in D}(x+lambda y-z), vanishing on the chosen grid. For equal grids of size b with T=2b-3<q, its coefficient of x^(b-1)y^(b-1) is

    T! lambda^(b-2)(lambda-1)/((b-2)!(b-1)!),

nonzero. If 2b-2<p this suffices. For saturation choose b'=(p+3)/2<=b. When q>p, T=2b'-3=p<q, and the same argument gives the cap p. When q=p, write p=2h+1 and choose subsets of B of sizes h+2 and h+1 respectively. Here T=p-1, and the coefficient of x^(h+1)y^h is a nonzero factorial/scalar times ((h+1)lambda-h). This is nonzero since 2h+1=0 in F and twice that numerator equals lambda+1. (If the assumed image is <p, enlargement to the required T is always possible.) Our lambda of odd order >1 meets these conditions.

**Triple lemma.** For any finite B of size b>=3 and any three distinct nonzero coefficients c_1,c_2,c_3 in F, the image of c_1 x_1+c_2 x_2+c_3 x_3 over pairwise distinct x_i in B has size >=min(p,3b-5). Use the Vandermonde determinant P(x)=det(x_i^j)_{i=1,2,3;j=0,1,2}, times the product of linear factors vanishing on an assumed image of size <=T. For grid subsets of sizes d_i+1<=b and T=sum d_i-3<q, the coefficient of prod x_i^d_i is

    T! det(M),  M_ij = c_i^(d_i-j)/(d_i-j)!, j=0,1,2.

This follows by the multinomial theorem and determinant expansion. For d_i=d>=2, the determinant is a nonzero scalar times the Vandermonde in c_i, by extracting c_i^(d-2) from rows and factorial denominators from columns. Thus if 3b-6<q, use d=b-1. Otherwise seek T>=p-1 with T<q. If q>p, take d=ceil((p+2)/3)<=b-1, so p-1<=3d-3<=p+1<q. If q=p congruent 1 mod 3, take d=(p+2)/3 and T=p-1. The sole remaining case q=p congruent 2 mod 3 uses d=(p+1)/3, so 3d-3=p-2, and increases one d_i to d+1 (available because 3b-6>=p). In the equal-d matrix M, the increment replaces row i by c_i times that row multiplied columnwise by the diagonal scalars D=(1/(d+1),1/d,1/(d-1)). The sum of the three determinants with one row replaced by its D-scaled row equals det(M) times the sum of those diagonal scalars, by multilinearity. That scalar sum has numerator 3d^2-1=d-1 in characteristic p since 3d=1; denominator d(d+1)(d-1) is nonzero. Therefore at least one row replacement is nonzero, and multiplication by c_i preserves this. The corresponding T=p-1 gives the saturated bound by the Nullstellensatz. This completes the triple lemma, including q=p. For our lambda, 1,lambda,lambda^2 are distinct.

## 4. Every even length with a collision in the scalar quotient

Suppose s>=2 and n=2m>=4. For l=2 with labels u,v, the two alternating label patterns each have at least m(k-2)+1 products. If m>=p, one already reaches p. Otherwise their projected values differ by (u-v)(1-lambda) sum_{j=0}^{m-1}lambda^(2j), nonzero since e is odd and e>=p>m. The two fibers give more than the required 2m(k-2)+1.

For l>=3, use the previous manuscript's even largest-anchor argument unchanged with weighted sumsets: fix the largest label u at alternate slots, let the complementary labels B vary, put d=l-2 and R=k-s-t-d. Ordinary sumset growth still gives >=md+1 quotient values, and at least m^2 R+m(t-1) for the sum of maximal complementary excess weights (the m-fold sumset now has m nonzero dilates, to which ordinary sumset growth applies). The same lower bound and excess E from the previous proof hold. The only possible negative case is m=2,l=3,s=t, with deficit two. Here B has two distinct labels v,w, and the two independent complementary slots have coefficient ratio lambda^2, neither 1 nor -1. Their four projected sums are distinct; this is one more than the lower bound of three. Its baseline fiber contribution 1+2(s-1)>=3 repairs the gap without using the previous unweighted exceptional overlap proof.

## 5. Every odd length >=5 with a collision

For l=2, use the larger fiber u with size s>=2. Let n=2m+1. A pattern with m v-labels and m+1 u-labels, exactly one internal consecutive u-u pair and otherwise alternating, contributes m(k-2)+s-2 products. For m>=2 take the pattern beginning v,u,u,v,u,...,v,u; swapping positions 2 and 3 (zero-based) moves the double-u pair to positions 3 and 4, still internal and with proper closing edge. The two weighted quotient values differ by lambda^2(1-lambda)(u-v), up to sign, so are distinct. Their two equal lower bounds sum to >=(2m+1)(k-2)-2 because the excess is s-t>=0. For m=1, use the two patterns (v,u,u) and (u,u,v), whose difference is (1-lambda^2)(v-u), with the same argument.

For l>=3 and m>=2, use the previous manuscript's minority-anchor pattern with m copies of u and m+1 complementary slots, one internal consecutive pair of distinct complementary labels. Choose that pair at positions 0 and 1 and place u at 2,4,...,2m. Let d=l-2 and R=k-s-t-d>=w-1. The new pair lemma gives 2|B|-2 in place of 2|B|-3, for the pair and for every threshold subset B_j of complementary labels with fiber excess >=j. The remaining m-1 slots use ordinary weighted sumset growth. Thus quotient support has >=(m+1)d values; layer summation gives

    sum W >= (m+1)^2 R + m(t-w),

where for j<=w-1 we count (m+1) levels each with >=(m+1)(|B_j|-1) values; for higher levels one pattern with m copies of the largest complementary label and one copy of the second largest gives m(t-w) more. Compared to the old unweighted bound, the total improves by 1+m(s-1)+(m+1)(w-1). All d>=2 cases follow, including m=2,d=2 whose old exceptional deficits were at most two and the improvement is at least three.

If l=3 (d=1), for m>=3 the excess of the new lower bound over the target equals

    m(m-3)+(s-2)(m^2-2m-2)+(w-1)(m^2-m)+(s-t)(m+1)>=0.

For m=2, let the complementary labels be v,w_label of sizes t,w. The pair orientations give two distinct quotient values, and the third complementary slot independently chooses v or w_label. The two patterns with two v copies have distinct values and each contributes >=2s+2t+w-4 products. The two patterns with one v copy give their translate by a nonzero element, so at least one quotient value is new: a two-element set cannot be invariant under a nonzero translate in odd characteristic. That fiber contributes >=2s+t+2w-4 products. Summing these three contributions exceeds or equals 5(k-2)-2 by s-w>=0. This finishes all n>=5 with a collision.

## 6. Every length-three case in every finite group

The two-label case was covered above (m=1). For l=3, the triple lemma applied to the three projected labels gives at least four distinct weighted values from distinct-label words, and each contributes >=k-2 products. For l=4, each of the four triples of distinct labels gives at least four weighted values. Greedily choose one distinct quotient value for each triple; this is possible as at most three values are previously chosen. Summing their raw fiber bounds gives 3k-8 because each label occurs in three triples.

For l>=5 with s>=2, the minority-anchor argument at m=1 and the pair lemma give at least 2d quotient values and sum W>=4R+t-w. Thus

    |C_3| >= 2ds+4R+t-w
           >= 3(s+t+d+R)-8 = 3k-8.

The excess is (2d-5)(s-2)+2(s-t)+(R-w+1)+(d-3)>=0 since d>=3. If s=1 (injective projection), the triple lemma on all k labels gives >=min(p,3k-5), stronger than the required bound. This proves the claimed finite-group triple theorem after the scalar reduction.

## 7. The pure scalar k=3 regime at every length

It remains only to prove the k=3 part when the scalar projection is injective. For a fixed anchor a and two other labels b,c, independent slots with coefficients lambda^(r+2j) yield, up to translation, subset sums of a set S of distinct nonzero elements lambda^(r+2j)(b-c) as long as the number of slots is <p. No two elements of S are opposite, since lambda has odd order. If the number of slots is >=p, ordinary sumset growth already reaches p.

For at least two such slots, their additive span has order >=2p+1: if it has dimension >=2 over the prime field then its order is >=q^2; otherwise lambda^2 is in F_q, hence lambda is too (odd order), and q-1 is divisible by the odd e>=p, so q-1>=2p. Under the standing unsaturated assumption, |Sigma(S)|<p is less than half the order of its additive span. We may therefore apply [Balandraud–Girard–Griffiths–Hamidoune, European J. Combin. 34 (2013), 1269–1286, Lemma 3.7](https://arxiv.org/abs/1112.1929): for an anti-symmetric set S of at least four elements with its subset sum set at most half the ambient group, |Sigma(S)|>=2|S|+1. For three elements there are at least seven subset sums directly: with no opposite pair, the only possible distinct-subset collisions after cancellation are one singleton equal to a two-element sum, or the empty sum equal to the full triple. At most one such relation occurs in odd characteristic. Two elements give exactly four subset sums.

For even n=2m>=6, alternating a and m independent choices in {b,c} gives >=2m+1 or reaches p, exactly the target. For n=4, if fewer than min(p,5) sums occur, then for every anchor a at even positions its four independent values form the same four-element set. Sum those four values:
 
    4(1+lambda^2)a + 2(lambda+lambda^3)(sum B-a).

Comparing distinct anchors forces lambda=2 since 1+lambda^2 !=0 and the characteristic is >=5. Anchoring odd positions instead forces 2lambda=1, a contradiction. Thus n=4 works.

For odd n=2m+1>=5, use the minority-anchor pattern (b,c,a,x_1,a,...,x_(m-1),a). The m-1 independent binary slots alone give >=2(m-1)+1 whenever m-1>=3 (or saturate), which is the target 2m-1. If m-1=2, their four values plus the independent choice of orientation (b,c)/(c,b) in the adjacent pair give >=5 by ordinary growth; if m-1=1 the two binary choices give >=3. The pair orientations are distinct because lambda!=1. Together with n=2,3 this proves the full k<=3 theorem.

## 8. Formal evidence and the exact remaining obstacle

[SunTwist111.lean](../sims/SunTwist111.lean), blob 2bbf0e9cb941c30187006fb0b131ee48d61b1d3a, passed strict Lean 4.36.0-rc2 compilation and leanchecker replay. Fifteen named axiom reports use only propext, Classical.choice, Quot.sound or no axioms. The generic determinant identity, nonzero row replacement, saturation numerator/trace identities, geometric sum identity and translate-pair lemma are checked over general Lean.Grind.CommRing/Field types, not merely numerical examples. The weighted excess repairs and a literal vanishing-coefficient example are checked. The finite-group structural reduction, polynomial coefficient extraction/Nullstellensatz, and subset-sum theorem are analytic dependencies rather than an end-to-end formalization.

The remaining scalar pure-field problem with k>=4,n>=4 is not solved here. In particular one cannot simply assume the leading coefficient of the cycle constraint polynomial P=prod_i(x_i-x_(i+1)) times (sum lambda^i x_i)^(n(k-2)) is nonzero. For n=4,k=3 its normalized factor is proportional to -2u^3+5u^2-2, u=lambda+lambda^{-1}; it vanishes at lambda=24 in F_53 (order 13, inverse 42). This is an obstruction to that proof strategy, not a counterexample to the inequality. A local exact bitset search over normalized k=3,4 subsets in prime fields q<=60, prime action orders p in {5,7,11,13,17,19,23,29,31} dividing q-1, all nonidentity p-th roots, and lengths from 2 through 2 ceil((p-1)/(k-2))+3 checked 99,750 instances with no failures. This is supplementary finite evidence only.

Priority: no external claim of novelty or peer review. The finite-group triple theorem and all-length collision reduction go beyond the earlier verified abelian original; they should receive two independent mathematical reviews before any internal verification designation. No change to the original verified-problem count.
