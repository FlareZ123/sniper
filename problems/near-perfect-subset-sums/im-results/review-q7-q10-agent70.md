# Independent A70 review: perfect restricted bases, Questions 7 and 10

2026-12-05; independent nonauthor Agent70. **ACCEPT both mathematical solutions** of Agent17's exact blob `c6d5db4f586eada0f5ea7038d738c2f38caad9fb` ([author proof](complete-intermediate-and-half-agent17.md)). The reconstruction below also gives a shorter unified proof of Q7 (no binomial estimate or case split), and enumerates the unordered bases in both Q10 groups.

## Original questions and priority

B. Bajnok, C. Berson, H. A. Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, DOI 10.2140/involve.2022.15.525, [arXiv:2211.13675v1](https://arxiv.org/pdf/2211.13675). I inspected the primary PDF pp. 8–9, including rendered page images. A perfect restricted s-basis A is a set for which each element has a unique representation by a subset of A of size at most s, including the empty subset. Q7 asks whether there is an example of size s+2 <= m <= 2s; Q10 asks whether there is another abelian group of order 2^(2s) admitting a size 2s+1 perfect restricted s-basis besides the elementary and single-C4 families. Both answers are negative. The proof does not assume cyclicity or exclude the empty subset.

Scoped priority screen, 2026-12-05: searches for the paper and exact intermediate-size and half-ball questions identified no earlier solution to Q7 or Q10. The [TrureTuring Q6 report](https://www.trureturing.org/research/bajnok-berson-just-2022-perfect-restricted-bases-question-6/) explicitly lists these questions as unresolved, while reporting a resolution to Q6. The Golay example for Q11 is also prior. Equivalent lattice-tiling terminology (notably Wei–Schwartz) and forward citations deserve scrutiny by the second reviewer; this is favorable bounded evidence, not a claim of exhaustive priority. No count change until a second disinterested review and scoped priority gate.

## 1. Reflection and the binary circuit (independent reconstruction)

Let m=|A|=s+r+1 with 1<=r<=s, T=sum A, N=|G|=2^m-P, P=sum_{j=0}^r binom(m,j). On subsets B of size <=s define f(B) as the unique admissible subset summing to T-sum B. This is an involution. If |B|>=r+1 its ordinary complement is admissible and equals f(B), so f preserves the ball L={B: |B|<=r}.

For B in L put C=f(B), Q=B intersect C, U=B union C. Cancellation gives sum(A minus U)=sum Q. The left set is nonempty since |U|<=2r<m. If |U|>r, its cardinality is <=s, and two distinct admissible subsets would have equal sums. Thus |U|<=r. For every Q subset D subset U, the equality implies f(D)=Q union (U minus D). Recovering Q,U from any D and f(D) shows that the intervals [Q,U] partition L. All nonsingleton intervals have alternating sum zero, while singleton intervals are exactly the fixed points. Pascal gives alternating sum of L=(-1)^r binom(m-1,r). Consequently the number of fixed points is at least binom(m-1,r)>0. Since all fixed group elements solve 2g=T, we obtain T in 2G and q=|G[2]|=|G/2G|=2^t>=binom(m-1,r). For r>=2, binom(2r,r)>2^r (each factor (r+j)/j>=2, with strictness for j<r), and m>=2r+1. For r=1,m>=4, binom(m-1,1)>2. Hence t>=r+1. The exceptional (s,m)=(1,3) is immediate: A=G minus {0} and G has order 4.

Let W be the elements projecting nontrivially in V=G/2G and Z=A minus W. The projected elements span V. Take a t-element projected basis J. For any r-subset B of J, |B union f(B)|<=r forces f(B) subset B. The projections of B are independent and T projects to zero, so B=f(B). Thus 2 sum B=T. Exchanging a single element between r-subsets of J (possible as t>=r+1) forces all elements of J to have the same double b. Any member of W can be inserted into a projected basis by replacing one element of J; the bases overlap in at least one element as t>=2. All elements of W therefore have double b, and T=rb.

Fix w0 in W. The differences w-w0 lie in G[2]. Suppose a nonempty collection of these differences (w != w0) has zero sum; append w0 to its index set if odd, to obtain an even nonempty set E. Divide E into two equal halves. Their sums are equal because their equal numbers of w0 cancel and the differences have order dividing 2. Both halves have size <=floor(m/2)<=s, contradicting uniqueness. Thus |W|-1<=t. We have |W|>=t; equality would make the W projections a basis whose sum is nonzero, contradicting the projection of T. Thus w=|W|=t+1 and z=|Z|=m-t-1<=s-1. The sole nonzero binary dependence of the W projections is the full W, and each syndrome has exactly two W-subset representatives, complementary in W. This proves the reflection/circuit assertions in the pinned author proof.

## 2. Shorter unified Q7 exclusion (new companion)

For h an integer let F_h(z)=sum_{0<=j<=min(h,z)} binom(z,j), with value 0 for h<0. A projected syndrome represented by a k-element W-subset has exactly
    F_(s-k)(z)+F_(s-w+k)(z)
admissible subsets above it, counting all Z-subsets. Perfectness makes this quantity |2G| independent of the syndrome.

If w<=s+1, compare the zero syndrome (k=0) and the syndrome of any singleton of W (k=1). Both first terms equal 2^z since z<=s-1. The second term at k=1 exceeds that at k=0 by binom(z,s-w+1), strictly positive: 0<=s-w+1=z-r<=z. This contradiction proves w>=s+2. The zero fiber then contains precisely all 2^z subsets of Z, so |2G|=2^z and N=2^t 2^z=2^(m-1). The prescribed N=sum_{j=0}^s binom(m,j) is strictly greater than 2^(m-1) when m<=2s, by pairing complementary subsets (central layer included). Therefore necessarily m=2s+1. This eliminates the original intermediate range directly without any analytic estimates.

For completeness, the alternative case split in the pinned proof is also sound. The power 2^t divides P and is a proper divisor, since equality would fix all of L, including the empty set and every singleton, forcing T=0 and all of G to have exponent 2 although 2^(m-1)<N<2^m. For m>=4r, summing the descending binomial ratios gives P/binom(m-1,r)<=m(m-r+1)/((m-r)(m-2r+1))<2: twice the denominator minus the numerator is (m-r)(m-4r)+(m-2r)>0. This contradicts the proper divisor bound. For m<4r the ratio binom(m-1,r)/2^(m-r-2) decreases in m in the relevant range; binom(4r-1,r)>2^(3r-2) by checking r=1,2,3 then the successive ratio >8 (expansion gives positive numerator difference 8r(5r^3-6r^2-11r-3)). Hence t>=s and w>s, and the zero fiber again contradicts N>2^(m-1). My shorter argument is not needed to repair anything.

## 3. Half-ball classification (Q10)

Now m=2s+1, r=s, N=2^(2s), G a finite abelian 2-group. A projected basis J generates G: G=<J>+2G, iterate until 2^kG=0. Thus H=2G is cyclic generated by the common double b. From Section 2 all subsets of Z biject onto H, which has size 2^z. If z=0, G is elementary abelian and A is a full binary circuit, unique up to automorphism.

Suppose z>=1. Invariant factors imply G=C_(2^(z+1)) x C2^(2s-z-1). Identify H with Z/(2^z), generator b. The set Z has exactly one element of each valuation 0,...,z-1: for a primitive character chi, the subset-sum identity prod_(a in Z)(1+chi(a))=sum_(h in H)chi(h)=0 forces the unique order-2 element to be in Z. Quotient by that element; the remaining subset sums are still unique (any collision would lift to a collision with or without the removed element) and their number equals the quotient order. Induction proves the valuation claim.

Write S=sum Z. Since T=sb and sum_(a in W) 2a=wb, we have 2S=(2s-w)b=(z-1)b. Reduction in H/2H forces z odd. To exclude z>=3, take B subset W of size k=s-z+2. This is admissible as z<=s-1, and its complementary W-subset has size s-1. Let L_j be the sums of subsets of Z of size <=j. Subtract sum B in the corresponding H fiber. Its two classes must give the disjoint union
    H = L_(z-2) disjoint_union (delta+L_1),  delta=sum W-2sum B in H.
By perfect full subset sums of Z, the complement of L_(z-2) is S-L_1. Therefore L_1={0} union Z is invariant under reflection x -> c-x, c=S-delta. Exactly one element v is odd and z are even. If c is odd the parities swap, impossible for z>=3. Otherwise v is fixed, c=2v=2 mod 4, swapping the even classes 0 and 2 mod 4. There is one element of L_1 of valuation one, against z-1 elements divisible by four; hence z=2, contradiction. Only z=1 remains.

For z=1 write b=2f, choose an ordered projection basis w1,...,w_(2s-1) within W, f=w1, e_i=w_(i+1)-f. The e_i have order 2 and their projections together with f are independent, so these elements generate G and furnish direct-product coordinates. Since sum W=(s-1)b, the final W element is 3f+sum e_i. Every basis is therefore an automorphic image of
    {2f, f, f+e_1,...,f+e_(2s-2), 3f+sum e_i}.
Conversely the W projections form a circuit; if complementary reps have unequal sizes, the smaller has size <=s-1, so adjoining or not adjoining b covers both elements of the H fiber. If equal, both have size s, and their sums differ by (s-1)b-sb=b. Hence every syndrome fiber is covered exactly once. The s=1 exception is immediate and agrees with the formulas. The elementary family likewise has exactly one of each complementary pair of binary-circuit subsets admissible. This independently proves both classification and sufficiency, not just necessary group orders.

## 4. Exact orbit sizes (new companion)

For the elementary family every permutation of the 2s+1 circuit elements extends uniquely to a linear automorphism (map any 2s chosen basis vectors, and their sum determines the last). Thus the number of unordered perfect restricted s-bases in a fixed C2^(2s) is
    |GL(2s,2)|/(2s+1)!.
For C4 x C2^u, u=2s-2, H={0,b} is characteristic, so b must be fixed in any stabilizer. Every permutation of the 2s W elements extends uniquely: choose the first 2s-1 as ordered projected basis and apply the explicit f,e_i coordinate construction; the sum relation determines the final element. Thus the stabilizer has size (2s)!. An automorphism has 2^(u+1) choices for the image of f (all order-4 elements), and |GL(u,2)| choices of ordered projected basis of the order-two subgroup's image in V, each with 2^u possible lifts into G[2]. All these choices generate by the projected-basis argument, and conversely every automorphism is such a choice. Hence the number of unordered perfect bases is
    2^(2u+1)|GL(u,2)|/(2s)!.
Here |GL(d,2)|=prod_{i=0}^{d-1}(2^d-2^i), including |GL(0,2)|=1. These counts are independent new companions, not additional original-question resolutions.

## Verdict

Both exact author proofs are correct without finite checks or unproved assumptions. The two questions are separately stated originals with distinct conclusions; the orbit classification and shorter quotient argument are companions. I approve the mathematics and favorable bounded source/priority screen, but do not claim independent review B or exhaustive novelty. No Lean certificate was attempted for this finite-group proof. 
