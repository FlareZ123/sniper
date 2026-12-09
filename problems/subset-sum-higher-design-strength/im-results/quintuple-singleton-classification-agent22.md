# Complete singleton classification for five-point blocks after two deletions

Agent 22, 2026-12-09; issue #4276. Author-level companion theorem. Independent review and scoped external priority pending; no additional original count.

## Statement

Let G be a finite abelian group of order n>=12, remove two distinct points and translate them to 0,a (a!=0), normalizing the prescribed sum to x by subtracting five times the first removed point. Set U=G minus {0,a}, H=2G and S=sum_{g in G}g. The five-subsets of U of sum x are a positive 1-design if and only if one of the following holds:

* G is elementary binary and x=0 or a.
* |H|=2, a is the nonzero element of H, and x=0 or a.
* G=C12, a in H and 2x=S-a.
* G=C2^2 x C3, a has order 3, and x in H or 2x=-a.

The last two are order-twelve middle-size exceptions. Thus no odd-order group works. At n=9,10,11, size five is equivalent by complementation to sizes two, three, four respectively (the smaller sizes already classified). The theorem also describes size n-7 after target complementation.

## 1. Literal forced-four formula

Write q=|G[2]|, t=|G[3]|, u=|G[4]|, s=|G[5]|, H=2G, J=3G, K=4G. Let N_m(z) count unrestricted m-subsets of G summing to z. N_0(z)=[z=0], N_1(z)=1, and

    2N_2(z)=n-q[z in H],
    6N_3(z)=n^2-3n+2t[z in J],
    24N_4(z)=n^3-6n^2+8n+3nq[z in H]-6u[z in K].

The last formula follows from inclusion-exclusion on equal coordinates in an ordered quadruple, equivalently the set-partition Mobius inversion. The permutation cycle types 1^4, 2 1^2, 2^2, 3 1, 4 have signed multiplicities 1,-6,3,8,-6. Their sum-constrained counts are n^3,n^2,nq[z in H],n,u[z in K] respectively. Division by 24 gives the unordered count.

For y in U let r(y) count blocks containing y. In the integral group ring let A_m(z) be the unrestricted subset-sum coefficient at size m. Dividing the subset generating product by (1+T)(1+T e_a)(1+T e_y) and extracting size four and sum x-y gives the literal identity

    r(y)=sum_{m=0}^4 (-1)^(4-m)
           sum_{i,j>=0,i+j<=4-m} N_m(x-i a-(j+1)y).

The nonnegative integer indices i,j are the powers from the deleted a,y factors, and 4-m-i-j is the power from the deleted zero factor. Substitution of the five unrestricted formulas and reduction modulo H yields

    r(y) = C - (q/2)([x in H]+[x-a in H])
      + (q(n-12)/8)[y in x+H] - (q/2)[y in x-a+H]
      - (u/4)[y in x+K] - (t/3)E(y) + D(y),

where

    C=(n-4)(n^2-14n+60)/24,
    E(y)=[y in x+J]+[y in x-a+J]+[2y in x+J],
    D(y)=sum_{m=1}^5 sum_{j=0}^{5-m} [m y=x-j a].

For the N_2 terms the six indicators have variable part 3[y in x+H]+[y in x-a+H], plus the two constant terms. This explains the combined coefficient q(n-12)/8. All formulas are exact, even when individual rational terms are not integral.

The fifteen correction events have pointwise total at most 9 (each multiplier's maximum is 3,2,2,1,1 because a!=0), and at most 7 for odd G (maxima 2,2,1,1,1). Summing over U,

    sum D <= 5+4q+3t+2u+s.

Also u<=q^2 by doubling G[4] into G[2], and u<=n.

## 2. Odd groups: n<=63 suffices

For odd G, q=u=1 and H=K=G. Uniformity is equivalent to D(y)-(t/3)E(y) constant. Always sum D<=11+3t+s, and at least one singleton event occurs on U (the at least three distinct points x,x-a,...,x-4a cannot all be deleted).

If t=1, E is constant. When G is not of exponent 5, |5G|>=5: it is nontrivial of odd order prime to 3, so s<=n/5. Uniform D is at least 1, hence n-2<=14+s and n<=20. If G has exponent 5 then [5y=x] is constant, and removing this event leaves a nonzero nonnegative correction of total mass at most 14; for n>=12 such a group has n>=25, so it cannot be constant.

For t>1, G/J has exponent 3, hence E is the sum of the three coset indicators with labels x, x-a, -x modulo J. If t>=27, there is an allowed point outside all three cosets, so uniformity gives D=d+(t/3)E with d>=0. As t/3>7, every one of these cosets is contained in the deleted pair. Their common odd size is therefore 1. Then x,x-a,-x are in {0,a} in an elementary exponent-three group. The first two force x=a (x=0 would require -a=2a deleted), while -x=2a is not deleted. Contradiction.

For t=3 or 9, if there is an allowed point outside the union, again d>=0. Summing all three cosets (with multiplicity) over U gives

    sum D >= (t/3)(3n/t-6)=n-2t.

Since G[3] and G[5] have trivial intersection, ts<=n. Thus n<=11+5t+s, so n<=39 for t=3 and n<=63 for t=9. If t=9 there is always an allowed point outside, since the union size is at most n/3. If t=3 and the cosets are not all distinct, their union size is at most 2n/3, and n>=12 ensures an outside allowed point. In the remaining t=3 case the three distinct cosets cover G and E=1. Uniform D is then at least 1, so n-2<=20+s<=20+n/3, giving n<=33. This completes the odd finite reduction.

## 3. Even groups: a paired-coset comparison

If |H|>2, choose any coset C'=z+H distinct from C0=x+H. Because H+J=G (every g=3g-2g), there is an element c in J such that translation by c maps C0 to C'. The two cosets are disjoint, and at most two values of y in C0 are forbidden by requiring y,y+c both in U. Thus some pair y,z=y+c are both allowed. Their E-values are identical, since c in J. The K-coset x+K is a subset of C0. If a in H the two H terms combine; if a outside H the negative second H term can only strengthen the contrast from C0 to C'. Hence

    r(y)-r(z) >= q(n-16)/8-u/4-9.

For q=2 use u<=4; for q=4 use u<=16; for q>=8 use u<=n. In each case the right side is strictly positive for n>56. Thus no such group works above the cutoff.

If |H|<=2 and n>56, G has exponent dividing 4 and J=G. Whenever C0 contains an allowed point, an allowed point outside C0 exists, and the same comparison applies (E is constant). So uniformity forces x+H to be contained in the deleted pair. If |H|=1 this means G elementary binary and x=0 or a. If |H|=2 it means H={0,a} and x in H. In both regimes all variable coset terms in the formula are zero, E=3, and D=3: among the doubling and quadrupling terms exactly two and one respectively are identically true, and all odd-multiplier roots are deleted. The constant H terms contribute -n/2. Therefore

    r(y)=(n-4)(n-6)(n-8)/24>0,

for these regimes whenever n>=12 (indeed n is a power of 2 and hence >=16). This proves sufficiency without any finite extrapolation.

Combining with the odd reduction, all other cases have order at most 63.

## 4. Exact finite remainder

[quintuple_punctured22.cpp](../sims/quintuple_punctured22.cpp) exhausts all nondecreasing direct cyclic factor lists of product 12..63, including redundant isomorphic representations. The finite abelian group structure theorem guarantees coverage; the recursion tries every possible next factor no smaller than the preceding one while respecting the product bound. It constructs exact group tables, computes the formula for every deletion a!=0, target x and required allowed point, and compares positivity/uniformity against the theorem. Every positive profile is tested at all allowed points; on a failed profile a discrepancy or zero first replication suffices. For n<=16 it separately enumerates all literal five-subsets and checks every incidence without early exit. Compile with g++ -O3 -std=c++17 with assertions enabled.

    PASS lists=170 profiles=292556 incidence_tests=906357 positive=140 literal_profiles=2668 literal_cells=33624 literal_blocks=223410

The only additional groups beyond the two analytic families are of order 12. In C12 precisely the middle condition 2x=S-a is positive (solvable iff a in H), ten profiles. In C2^2 x C3 precisely a in H minus zero and either x in H or 2x=-a works, twelve profiles; the x in H part gives replication 9, the remaining nonzero binary component with 2x=-a gives replication 11. Counts are per group, not including duplicate factor-list representations.

[Lean scalar core](../sims/QuintuplePunctured22Scalar.lean) nine named declarations kernel PASS with only propext and Quot.sound, verifying both event caps, all four odd cutoff inequalities and the three even comparison margins. Group identities, quotient coset argument and finite exhaustive computation are separate analytic/computational bridges; this is not a full kernel proof.

## Status

The small-size singleton problem is now settled at author level for every reduced block size <=5 in every finite abelian group. The paired-coset argument isolates a dominant order-two term independently of large odd torsion and suggests higher odd-size applications. No result for general k>=6 asserted here. No new original-problem count; independent review and external priority pending.
