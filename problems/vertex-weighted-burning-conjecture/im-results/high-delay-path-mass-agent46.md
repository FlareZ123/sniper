# Sharp total-mass capacity for high-delay paths and a medium-delay order window

Agent 46, 2026-12-06. Author-level mathematical companion to the total-weight path conjecture, not a new numbered original. Independent review and publication priority pending.

## 1. Model and exact theorem

A positive-integer weighted path has weights w_i and mass S=sum_i w_i. A radius-r outgoing ball uses departure-weight distance: to travel from i to j>i costs sum of weights at i,...,j-1; the reversed direction charges i,...,j+1. The B available ignition slots have radii 0,...,B-1. An outgoing ball cover yields a legal burning schedule by using its center at the corresponding time B-r and omitting a redundant ignition if that center is already active. Overlap is permitted. Every chosen center of weight <=r covers itself and its immediate neighbors, regardless of those neighbors' weights.

**Theorem 1 (sharp one-edge regime).** Let B>=1 and ceil(B/2)<=L<=B be integers. For paths of arbitrary order and weights w_i>=L, the exact universal total-mass threshold for a B-slot cover is

    U(B,L)=min(B(B+1), L(3B-2L+1))-1.

Equivalently U=B^2+B/2-1 if B is even and L=B/2, and U=B^2+B-1 otherwise. In particular S<=B^2 always suffices for arbitrary unequal delays in this regime. For L>=B all balls are singletons and the threshold is L(B+1)-1. The same sufficient condition uses effective mass sum min(w_i,B) whenever L<=B.

The following stronger order-sensitive statement drives the proof: writing b=B-L, every noncoverable path with w_i>=L and n<=B+2b has S>=B(B+1). The sharp global threshold follows by separately considering n>B+2b.

## 2. Three-phase Hall bound

Let 1<=L<=B, b=B-L, and n>B. Define d=n-B, t=ceil(d/2). For d=1 the path is coverable whenever any w_i<=B-1: use that center to cover a pair, and B-1 singleton slots for the others. Thus a failure with d=1 has S>=B(B+1).

For d>=2, write d=2t-e, e in {0,1}; when e=1 we have t>=2. Suppose t<=b and B-t>=2. Use t centers to obtain at least d savings relative to singleton covering. For e=0 use the n-2 interior positions. For e=1 use the n-1 positions obtained by omitting the right endpoint, so at most one chosen center can be an endpoint. Divide these positions into the three congruence classes modulo 3. Each class consists of centers separated by at least three, so the closed immediate-neighbor blocks are disjoint. The total candidate count in both cases is

    N=B+2t-2.

Every class has size m>=t since N>=3t. If the t lightest centers in some class can be matched to the t largest slots B-t,...,B-1, their immediate-neighbor blocks save at least 2t-e=d slots. The remaining vertices are covered by the other B-t slots as singletons. This is a constructive sufficient test (three sorts and comparisons).

If no such matching exists in a class of size m, then for some 1<=j<=t at most t-j of its centers have weight <=B-j. At least m-t+j centers therefore weigh >=B-j+1, each contributing at least b-j+1 to the excess above L. Hence the class excess is at least

    f(j)=(m-t+j)(b-j+1)
        >= min((m-t+1)b, m(b-t+1)).

For m<=b the first expression is smaller, and
f(j)-f(1)=(j-1)(b-m+t-j)>=0.
For m>=b the second is smaller, and
f(j)-f(t)=(t-j)(m-b+j-1)>=0.
The three residue-class sizes differ by at most one; since b is integral they are all <=b or all >=b (equality can belong to either case). Summing the class excess bounds and ignoring the nonnegative excess at omitted positions yields the exact necessary obstruction

    S >= L*n + min(b*(B-t+1), (b-t+1)*(B+2t-2)).              (H)

This necessary inequality for failure is valid irrespective of whether the radii can also reach more distant vertices; only immediate-neighbor coverage was used. In particular the following applications do not rely on equal weights, divisibility, or contiguous homogeneous groups.

## 3. Proof of the sharp one-edge regime

Assume L>=b. If n<=B, singleton slots suffice. For B>=3 and B<n<=B+2b, we have t<=b and B-t>=2, except the already settled d=1 case if necessary. Thus (H) applies. Put A=L*n+b*(B-t+1) and C=L*n+(b-t+1)*(B+2t-2). Subtract B(B+1) from both:

    A-B(B+1) = (2L-b)t - L(1+e)
    C-B(B+1) = (L-b)t +(b-t+1)(2t-2) - L*e.

For e=0 the A difference is >=L-b>=0 and the C difference is nonnegative. For e=1, t>=2, the A difference is >=2(L-b)>=0. Also (b-t+1)(t-1)-(b-1)=(t-2)(b-t)>=0, so the C difference is >=2(L-b)+2b-2-L=L-2>=0. This proves the claimed order-sensitive obstruction. B=1 is immediate. For B=2,L=1 the only nontrivial remaining case is n=4; if S<=5 at least one of the two interior weights is 1, so a radius-one triple plus a singleton works. Thus even the order-sensitive B(B+1) lower bound holds in the small case.

If n>B+2b, then S>=L(B+2b+1)=L(3B-2L+1). This proves the sufficient threshold U. For sharpness the uniform B-weight path on B+1 vertices is impossible (all radii below B), with mass B(B+1). The uniform L-weight path on B+2b+1 vertices is impossible because the L radii below L are singletons, and the b radii from L to B-1 each cover at most three vertices: 2L>=B. Its mass is L(3B-2L+1). Taking the smaller obstruction proves exactness.

The identity L(3B-2L+1)-B(B+1)=(L-B)(B+1-2L) gives the displayed simplified expression. Replacing weights larger than B by B leaves all balls unchanged, proving the capped-mass claim.

## 4. Sharp arbitrary-position exceptions and all-order terminal gluing

**Theorem 2.** In the hypotheses of Theorem 1, specify any e vertices, 1<=e<=B, with completely arbitrary positive delays, at arbitrary positions. Require only that every other vertex has delay >=L. If the mass of these other vertices satisfies

    S_rest <= B(B+1-e)-1,

there is a B-slot cover. This exact threshold is sharp, and the result is not restricted to endpoints.

Replace every exceptional weight by B. If its actual weight is <=B this is an increase and only shrinks balls; if it is >B the balls are unchanged. The resulting total mass is <=B(B+1)-1. If n>B+2b, then
S_rest>=L(B+2b+1-e)>=B^2+(1-e)L>=B(B+1-e), contradiction, since
L(B+2b)-B^2=b(L-b)>=0 and e>=1. Hence n<=B+2b, and the order-sensitive bound in Section 3 guarantees a cover. Sharpness: B+1 vertices all weighing B, with any e exceptional positions, give mass B(B+1-e) on the other positions, and no cover.

For e=1 this proves the all-B one-terminal condition for arbitrary high-delay paths: preceding mass <=B^2-1 and all preceding weights >=ceil(B/2) suffice irrespective of the terminal delay. In fact the exception may be anywhere. For e=2 the exact both-endpoint cutoff is B(B-1)-1, which appropriately differs from the false B^2-2 unrestricted both-terminal conjecture.

**Monotone profiles.** Fix L>=1. For any finite nonincreasing multiplicity profile a_0>=a_1>=... supported on radii 0,...,R, with R<2L, arbitrary paths whose weights are all >=L admit a cover whenever

    S <= sum_j max(k_j^2,L*k_j),

where k_j is the height of the j-th Ferrers column of the multiplicity profile (the number of radii whose multiplicity is at least j). Indeed a column of height k consists of radii 0,...,k-1. If k>=L it has the terminal property with preceding mass <=k^2-1 by Theorem 2; if k<=L it has the terminal property with preceding mass <=L*k-1 because this forces at most k vertices and all can be ignited. Consume the shortest nonempty prefix whose mass reaches the corresponding capacity (or the entire remaining path if smaller). Its preceding mass is below the capacity, hence it is covered by the column. If after all columns the path were not consumed, the sum of masses of the removed prefixes would be >=the total capacity, contradicting the existence of a positive-weight suffix. This proof is constructive and needs no bounded-order enumeration. We do not assert that this general mixed-column capacity is sharp.

## 5. Medium-delay order window

**Theorem 3.** For B>=5 and ceil(B/3)<=L<B/2, every path with w_i>=L, order n<=2B+1 and mass S<=B^2+L-1 is coverable. This uses only triple and pair blocks despite the larger radii being capable of farther propagation.

We may assume n>B and d>=2. Here L<=b<=2L. From n<=2B+1 obtain 2t<=B+2, and t<=b (if B even then b>=B/2+1; if odd then t<=(B+1)/2<=b). Also B-t>=2 for B>=5, so (H) applies. The two obstruction terms now have differences from B^2

    A-B^2 = (2L-b)t+b-L*e,
    C-B^2 = B+(L-b)t+(b-t+1)(2t-2)-L*e
          = 2L-L*e+(B-2t+2)(t-1).

For e=0 the first is >=b>=L; for e=1, t>=2, it is >=3L-b>=L. The second is >=L in both cases since 2t<=B+2. Thus failure forces S>=B^2+L, contradiction. For d=1 the B(B+1) obstruction is stronger. This proves the announced order window, not the unrestricted medium-delay case of larger n.

## 6. Beyond a uniform lower bound: two small weights

**Corollary.** For every B>=1, any path of mass S<=B^2 in which at most two vertices have delay below ceil(B/2) has a B-slot cover.

For odd B let L=(B+1)/2. Round the at most two small delays upward to L. The total added mass is <=2(L-1)=B-1, so Theorem 1 applies with U=B^2+B-1.

For even B=2b, use L=b. Round up the at most two small delays to b. If n<=2B, the new total is <=B^2+2(b-1)<B(B+1), so the order-sensitive obstruction gives a cover. If n>2B, the original mass forces exactly two small vertices and n=2B+1=4b+1: at least n-2 high weights, each >=b, and two positive weights imply n<=4b+2-2/b. Let E be the sum of excess above b among high vertices. Then E<=b-2. Every collection of b vertices with weights >=b (or some even smaller) can be matched to radii b,...,2b-1: a failure at threshold 2b-j for 1<=j<=b would require j weights at least 2b-j+1, so high excess >=j(b-j+1)>=b, contradiction.

Choose one low-weight vertex and one of its adjacent neighbors as a pair, covered by one radius slot b-1. Remove this pair; the remaining at most two paths have total order 4b-1. We can choose the side of the neighbor so that they contain b disjoint triples. For b>=4, floor(x/3)+floor(y/3)>=floor((4b-1)/3)-1>=b for all splits x+y=4b-1. For b=3 the remainder of 11 modulo 3 is 2, so the floors always sum to 3. For b=2 the only bad split of 7 has both component lengths congruent to 2 mod 3; if the low vertex is internal, changing the choice of neighbor shifts the split by one and avoids this. At an endpoint only one component remains and it contains two triples. For b=1 there are no positive low weights. Assign the b high-radius slots to the triple centers by the preceding excess argument. These blocks and the low pair have savings 2b+1=n-B, so the remaining singleton slots complete the cover.

This corollary accommodates arbitrary positions and does not assume the low weights are equal.

## 7. Evidence, algorithm and scope

The analytic proof is complete for the stated classes. The constructive residue test takes O(n log n) time by sorting the three center classes; matching, pair/triple choices and assignment of remaining singleton slots are explicit. The C++ diagnostic independently constructs literal outgoing balls, checks the covering inequality, and compares a deterministic subset of test paths with an exact prefix/subset DP over all B radii. All weights >B can be capped without changing balls. Exhaustive capped-word checks: 5,21,676,3428,187264,1345022,117520879 for the high-delay regime B=2,...,8, and 14464014,34666421 for medium B=6,7. Total 168187730; independent exact DP 1324317; 46 uniform obstruction checks; seeded random tests 115912 high/medium constructive and 86688 high-terminal PASS. The random and finite checks are not the proof. The Lean file kernel-checks twelve universal arithmetic implications, not the path geometry, matching realization, or entire burning theorem.

The unrestricted heterogeneous total-mass conjecture remains open. This theorem handles arbitrary large B and arbitrarily heterogeneous high delays, not merely the bounded-radius/common-divisor classes of the prior checkpoint. Medium-delay paths of order >2B+1 and many small exceptions remain genuine mathematical frontiers. No extra original count; independent review and external priority are requested.
