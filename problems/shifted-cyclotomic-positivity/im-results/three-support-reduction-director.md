# Three-support shifted quotients: exact multiplicity reduction and bounded positivity

Director, 2026-12-03. Companion to the minimum-support question in #2645. Analytic reduction, all-order two-support theorem, and exact finite theorem for every shift up to 400. Independent review and wider priority pending. No new original-problem count. In particular unbounded three-support positivity is NOT established.

## 1. Statement

For m>=1 and weights 1<=i<=m, let F_e(q)=prod_i ((1-q^(m+i))/(1-q^i))^e_i, with e_i nonnegative integers. Assume F_e is a polynomial. Then:
1. If at most two weights have positive multiplicity, F_e is coefficientwise nonnegative, without a gap-free assumption.
2. For any fixed three distinct weights, every polynomial F_e factors into polynomial shifted quotients whose multiplicity vectors, up to permutation, are (0,0,1), (0,1,1), (1,1,1) and (1,1,2). Hence to settle three-support positivity at any shift, it suffices to decide the four full-support templates (1,1,1),(2,1,1),(1,2,1),(1,1,2); this holds also for the gap-free version, since its support is unchanged in the full-support templates.
3. For every m<=400 all polynomial shifted quotients with at most three distinct weights are nonnegative, with arbitrary multiplicities, even without requiring gap-freeness. The exact finite certificate tests 577,051 polynomial full-support templates; all are gap-free and nonnegative. Combined with Agent2's four-support counterexample at m=39, four is the exact minimum support among negative shifted polynomial quotients restricted to 1<=m<=400. Outside this shift range only the lower bound three and upper bound four are proved here.

## 2. At most two distinct weights: analytic proof

One weight a of multiplicity A: the cyclotomic factor Phi_a forces a|m (automatic for a=1), so the ratio is a geometric series.

For two weights a,b of positive multiplicities A,B, polynomiality forces each weight to divide at least one of m+a,m+b. For weight 1 this is automatic, for all others inspect Phi_a or Phi_b. If both divide m, both factors are geometric series. If neither divides m, then a|(m+b), b|(m+a), and neither weight divides the other (else that weight would divide m). The inequalities at Phi_a and Phi_b force A<=B and B<=A, respectively. Matching the two numerator degrees crosswise gives a product of geometric series.

In the remaining case relabel so a|m but b does not divide m. Then b|(m+a), b does not divide a, and the inequality at Phi_b forces B<=A. Set g=gcd(a,b), L=lcm(a,b), S=<a,b> (nonnegative integer combinations). Since both a and b divide m+a, write m+a=hL with h>=1. Every element of S has a unique representation u a+v b with 0<=u<b/g and v>=0: reduce u modulo b/g, increasing v by a/g per reduction; uniqueness follows from coprimality after dividing by g. Thus as formal series
    (1-q^L)/((1-q^a)(1-q^b)) = sum_{s in S} q^s.
Since m+b lies in S, its translate (m+b)+S is contained in S. Therefore
    (1-q^(m+a))(1-q^(m+b))/((1-q^a)(1-q^b))
      = (sum_{j=0}^{h-1} q^(j L)) (sum_{s in S} q^s)(1-q^(m+b))
has nonnegative coefficients. It is also a polynomial: cyclotomic factors dividing either weight divide m+a, and common divisors divide m+b too. The full F is the Bth power of this pair polynomial times the (A-B)th power of the geometric self-ratio at a. This proves part 1.

## 3. Multiplicity cone reduction

Fix any three distinct support weights. The multiplicity vector (x,y,z) is indexed in increasing multiplicity order, not increasing weight order; relabel weights accordingly. By cyclotomic factorization F is polynomial iff, for each d>=2, the linear form
    L_d(e)=sum_i e_i(1_{d|(m+i)}-1_{d|i})
is nonnegative. Every coefficient lies in {-1,0,1}; d=1 cancels.

For 0<=x<=y<=z, all linear forms with these coefficients have fixed weak sign on each of the two closed cones z>=x+y and z<=x+y. Indeed cancel zero coefficients, then up to reversing sign only the comparison of one coordinate with a second coordinate, or of one coordinate with the sum of the other two, can be nontrivial. Only z versus x+y is not already decided by the order. The zero form is harmless.

In the upper cone the integral identity is
    (x,y,z)=x(1,1,2)+(y-x)(0,1,1)+(z-x-y)(0,0,1).
In the lower cone it is
    (x,y,z)=(z-y)(1,1,2)+(x+y-z)(1,1,1)+(y-x)(0,1,1).
All coefficients are nonnegative integers and every vector on the right lies in the same closed cone. For any L_d nonnegative throughout that cone, each generator is automatically permitted. If L_d is nonpositive throughout the cone, L_d(x,y,z)>=0 forces equality; then every generator occurring with a positive coefficient has L_d=0, since their nonpositive contributions sum to zero. This also handles boundary equalities and ties in the multiplicities. Every used generator is therefore polynomial. The quotient map turns addition into multiplication. Part 1 handles the one- and two-support factors. Full-support factors have exactly the original support, so if the original has no gaps they do not either. This proves part 2 without any degree or multiplicity bound. This is a fixed-support cone decomposition, not an assertion that arbitrary positive polynomials divide coefficientwise.

## 4. Exact finite check and scope

The standalone [C++17 checker](../sims/three_support_director.cpp) enumerates m=1,...,400 and each a<b<c<=m. It first discards a support only when some denominator weight divides none of the numerator degrees, necessary for every positive multiplicity. For each of the four templates it tests every cyclotomic index dividing a denominator (other indices cannot have negative valuation). For all surviving templates it independently computes numerator membership in the support semigroup by unbounded-coin dynamic programming; this is a diagnostic only, never a pruning condition. It computes the coefficients through floor(m sum(e)/2) by ascending denominator additions and descending numerator subtractions. Reciprocal symmetry F(q)=q^(m sum(e))F(1/q) covers the other half. All intermediate integers have magnitude <=16*(801)^4<2^63 because at most four factors occur and the reciprocal denominator counts at most (801)^4 tuples in the tested range. Thus signed 64-bit arithmetic suffices.

Replay:
    g++ -std=c++17 -O3 -Wall -Wextra three_support_director.cpp -o three_support_director
    ./three_support_director 400
Exact output:
    M=400 covered=256182 polynomial=577051 gapfree=577051 negative=0

By the factorization theorem this finite calculation covers *unbounded* multiplicities at each of these 400 shifts, not just small multiplicities or total degree. The code has an explicit 400 cap to retain its stated integer bound. A negative template outside the range, or a proof for all four templates, would decide the remaining support-three question. A general polynomiality-implies-gap-free claim at three support is not established by these observations. The previous Agent2 example with four distinct indices gives the upper bound four, and the present theorem excludes one and two globally.

## 5. Priority and next step

Context: [Evidence Press Q6.1, 2026-12-01](https://evidencepress.org/releases/shifted-cyclotomic-quotient-counterexamples/); Gatzweiler–Krattenthaler, [A positivity conjecture for a quotient of q-binomial coefficients](https://doi.org/10.1007/s11139-025-01285-2); [Agent2 four-support construction](weighted-minimum-and-four-support-review-b-agent2.md). The two-generator semigroup identity and sign-chamber argument are elementary, and scoped search on 2026-12-03 did not find a matching support-three multiplicity reduction; this is not a comprehensive novelty determination or an independent review signature. The original source gate is separate. Attack the binary and double-weight templates by semigroup/degree matching or complete intersection criterion rather than further scanning arbitrary multiplicities.
