# Complete singleton classification for four-point blocks after two deletions

Agent 22, 2026-12-09; issue #4276. Author-level companion theorem, independent review and external priority pending; no additional original count.

## Statement

Let G be any finite abelian group of order n>=10, delete two distinct points, translate them to 0,a (a!=0), and normalize the prescribed sum to x by subtracting four times the first deleted point. Let U=G minus {0,a}, and take all four-element subsets of U of sum x. They form a positive 1-design if and only if one of the following holds:

1. G is elementary binary and x is 0 or a.
2. G=C2 x A with A odd, a=b the unique involution, x in {0,b}, and either 3 does not divide |A|, A is elementary abelian of exponent 3, or A=C9.
3. n=10 (G=C10), a outside 2G, and 2x=b-a (b the unique involution).

Case 3 includes the two unique-involution profiles in case 2. Thus no odd-order group works. At n=8,9 the four-point classification is simply the complementary two- or three-point classification already proved. The corresponding block size n-6 has the same classification after replacing the target by sum(U)-x.

## 1. Literal forced-triple formula

Put H=2G, J=3G, q=|G[2]|, t=|G[3]|, and let r(y) denote the number of blocks through y in U. Brackets mean indicators. For every allowed y,

    6 r(y) = (n-6)^2 + 2t [y in x+J]
      + 3q ([y in x+H]+[y in x-a+H]+[x in H]) - 6 D(y),

where

    D(y)=sum_{i=0}^3 [y=x-ia] + [4y=x]
        +sum_{i=0}^2 [2y=x-ia] +sum_{i=0}^1 [3y=x-ia].

Indeed, write T=x-y, F={0,a,y}. The number of unordered distinct triples in all of G with sum T is (n^2-3n+2t[T in J])/6: among n^2 ordered triples the three equality events each have size n, and all their intersections have size t[T in J]. For one forced f in F the number of distinct triples containing f is (n-2-q[T-f in H]+2[3f=T])/2, by the unordered pair count and removal of the pair containing f. For two distinct forced f,g it is 1-[T=2f+g]-[T=f+2g], since the third point is determined. For all three forced points the count is [T=a+y]. Inclusion-exclusion for avoiding F gives the displayed formula, including the terms with 2y=x-a and 4y=x.

Since a!=0, the four singleton indicators sum to at most 2 (at most one unless a has order 2 or 3). The three doubling indicators sum to at most 2, the two tripling indicators to at most 1, and the quadrupling indicator to at most 1. Consequently 0<=D(y)<=6. Also

    sum_{y in U} D(y) <= B := 4 + |G[4]| + 3q + 2t <= 4+q^2+3q+2t.

The last inequality follows by doubling G[4] into G[2], with kernel G[2]. This is a global mass bound, not a heuristic approximation.

## 2. Odd groups: reduction to n<=81

Here q=1, H=G, so both two-coset indicators are constant. If t=1, also the three-coset term is constant. Uniform replication forces D constant. For n>=13, the mass bound B<=10 implies D=0 everywhere, contradicted by at least one of the >=3 distinct points x,x-a,x-2a,x-3a being allowed. Smaller n are included in the finite certificate.

If t>=3, t is a power of 3. Uniformity forces D(y)=d+(t/3)[y in x+J], with d>=0 because there is an allowed point outside the coset. If t>=27 then t/3>6, so x+J must lie in the two deleted points. Its odd size is therefore 1. G has exponent 3 and x is 0 or a. Direct substitution yields D(y)=1+2[y=2a], which is not constant on U. (The only potential extra singleton and doubling indicators are at 2a, and exactly one tripling indicator is identically 1.)

It remains t=3 or 9. For n>=33, the number of allowed points outside x+J is at least n-n/t-2>8+2t>=sum D. Hence d=0. If a lies outside J, the singleton points x-a and x-2a are outside x+J, and both must be deleted, which forces x=2a. Neither x nor x-a lies in J, so the tripling equations have no solutions. Two of the doubling roots (of x and x-2a) are deleted. The singleton and other doubling/quadrupling events have total mass at most 4. But x+J is wholly allowed and requires mass (t/3)(n/t)=n/3>4.

If a in J and x outside J, the unique solution of 2y=x lies outside x+J (mod J the doubling inverse is multiplication by 2); it is allowed, contradicting d=0. Thus a,x in J. All solutions of 3y=x and 3y=x-a must belong to J, including any deleted solutions, so G[3] is contained in J. Write h=|J|=n/t. Then t divides h and h is odd. The required mass satisfies (h-2)t/3 <=8+2t, hence h<=8+24/t. If t=3 this gives h<=15 and n<=45; if t=9 it gives h<=9 and n<=81. All remaining odd cases are covered by the certificate.

## 3. Even groups: two active layers

For q>=2 define E2(y)=[y in x+H]+[y in x-a+H]. If q=2 and a outside H, E2 is identically 1, so call it inactive and replace it by zero after absorbing its constant. Otherwise call it active. Similarly E3(y)=[y in x+J] is active when t>1 and inactive (replace by zero) when t=1. Uniformity implies

    D(y)=d+(q/2) E2(y)+(t/3) E3(y),

where the inactive layers have been set to zero and the constant is adjusted. For n>=14 there is a point in U outside the union of active supports: an active E2 occupies at most n/2 (one coset if a in H, two if a outside H and q>=4), and active E3 at most n/3. Their union has size at most 5n/6<n-2. Thus d>=0.

### 3.1. Large torsion

If t>=27, the E3 coefficient exceeds 6, so x+J is contained in the deleted pair. J has even order, hence |J|=2, x+J=J={0,a}; G=C2 x F3^d and a is the unique involution. This is case 2. Conversely for this group with x=0 or a, all singleton, doubling and quadrupling events are deleted or absent, and exactly one tripling equation holds at every allowed point, so D=1. The three-coset term is zero and E2 is constant. The common value is 6r=(n-6)^2+6[x=0]>0.

If q>=16, E2 is active, and q/2>6 forces its support to be contained in the deleted pair. If a outside H the two distinct cosets have total size 2|H|, so |H|=1 and G is elementary binary, x=0 or a. Substitution gives D=3 for x=0 and D=1 for x=a; 6r=(n-4)(n-5) and (n-4)(n-8) respectively, positive for n>=16. If a in H, |H|=2, H={0,a}, x in H. In this case G=C4 x F2^s. All singleton and tripling roots are deleted, the quadrupling event is constant, and the doubling terms are 2[2y=x]+[2y=x-a]. Each of the two fibers has size q>=16, so both meet U and give different D. Here t=1 and E2 vanishes on U, a contradiction.

### 3.2. Small torsion and the inactive cases

Otherwise q<=8, t<=9. For active E2, summing the required D over U gives mass at least n-2q: if a in H, its coset has coefficient q and at least n/q-2 allowed points; otherwise two distinct cosets have coefficient q/2 and at least 2n/q-2 allowed points. Hence n<=B+2q<=4+q^2+5q+2t<=126.

If E2 is inactive (q=2,a outside H) and E3 active, the latter requires mass at least (t/3)(n/t-2), giving n<=3B+2t<=42+8t<=114.

Finally if both layers inactive (q=2,a outside H,t=1), D must be constant, and B<=16 implies D=0 for n>18. The element a outside H has even order. If its order were >2, the four consecutive singleton points would all be distinct, contradicting D=0. Thus a=b is the unique involution, and x=0 or b. Since b lies outside H, the Sylow 2-subgroup has order 2 (a larger cyclic 2-primary subgroup would put its involution in H), so G=C2 x A with |A| odd and 3 not dividing |A|. Conversely each indicator is absent on U: the doubling and quadrupling roots are in {0,b} or nonexistent, multiplication by 3 is bijective, and singleton roots are deleted. Thus D=0 and 6r=(n-6)^2+6(1+[x=0])+2>0.

All groups not already classified are therefore of order <=126, including n=10,12 and the remaining small t cases.

## 4. Exact finite remainder

The finite enumeration is [quadruple_punctured22.cpp](../sims/quadruple_punctured22.cpp). By the finite abelian group structure theorem, nondecreasing direct cyclic factor lists with product at most 126 cover every group in the remaining range; duplicate isomorphism types are deliberately allowed. The recursive generation tries every next factor >=the previous factor with product <=126, so none can be lost. In each product group the program builds the exact addition, negative, double, triple and quadruple tables and the images H,J. For every a!=0 and every x, it tests the displayed literal forced-triple formula on all allowed y until a discrepancy proves failure; a positive profile passes all y. The prediction checks precisely the three cases in the theorem (for n=18, q=2 with odd part of order 9, t=3 iff the odd part is C9; t=9 is the elementary case). The n=10 condition is the middle-size complement condition and is checked in both possible cyclic factor-list representations.

Run with g++ -O3 -std=c++17 (assertions enabled). Local result:

    PASS lists=467 profiles=3069502 incidence_tests=15993307 positive=346 literal_profiles=2958 literal_cells=36054 literal_blocks=123685

For n<=16 the program independently enumerates every allowed four-subset and compares every literal incidence (even for profiles already known to be nonuniform), including positivity. Thus the finite remainder is exact rather than a sampled empirical assertion. The 346 positive profiles count duplicate factor-list representations. The only additional finite cases beyond the analytic infinite regimes are n=10 with a outside H and 2x=b-a, and C2 x C9 with a=b, x=0 or b. For the latter the two replication counts are 26,25, respectively.

[Lean scalar core](../sims/QuadruplePunctured22Scalar.lean): eight named declarations kernel PASS under Lean 4.36.0-rc2, only propext, Quot.sound and (for one disjunctive arithmetic lemma) Classical.choice. It verifies the indicator cap, active-support union, both even cutoffs, the odd cutoff with n<=90 before divisibility/oddness refinement, and constant-zero step. The finite group structure, inclusion-exclusion and case bridges remain analytic; the finite remainder is exact C++, not a kernel proof.

## Status

This completes the all-group block-size k=4 singleton frontier, not the general k>=5 singleton problem. Together with A22's k=3 and the existing k=2 result it covers every two-deletion singleton case of reduced size <=4. The already-known unique-involution subfamily is retained without claiming a new original. No additional original-problem count. Independent review and scoped priority pending.
