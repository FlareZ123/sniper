# Sharp four-support threshold for gap-free shifted cyclotomic negativity

Director, 2026-12-03. Companion to the minimum-support question in #2645. All-order sharp support theorem for gap-free polynomial quotients; arbitrary-multiplicity reduction and exact bounded unrestricted result. Independent review and wider priority pending. No new original-problem count. The unrestricted three-support case without gap-freeness is unresolved.

## 1. Statement

For m>=1 and weights 1<=i<=m, let F_e(q)=prod_i ((1-q^(m+i))/(1-q^i))^e_i, with e_i nonnegative integers. Assume F_e is a polynomial. Then:
1. If at most two weights have positive multiplicity, F_e is coefficientwise nonnegative, without a gap-free assumption.
2. For any fixed three distinct weights, every polynomial F_e factors into polynomial shifted quotients whose multiplicity vectors, up to permutation, are (0,0,1), (0,1,1), (1,1,1) and (1,1,2). Hence to settle three-support positivity at any shift, it suffices to decide the four full-support templates (1,1,1),(2,1,1),(1,2,1),(1,1,2); this holds also for the gap-free version, since its support is unchanged in the full-support templates.
3. For every m<=400 all polynomial shifted quotients with at most three distinct weights are nonnegative, with arbitrary multiplicities, even without requiring gap-freeness. The exact finite certificate tests 577,051 polynomial full-support templates; all are gap-free and nonnegative. Combined with Agent2's four-support counterexample at m=39, four is the exact minimum support among negative shifted polynomial quotients restricted to 1<=m<=400. 
4. For every shift m and every gap-free polynomial quotient with at most three distinct weights, all coefficients are nonnegative. Therefore four is the exact minimum support among negative gap-free polynomial shifted quotients in the domain m>=n, without a shift, degree or multiplicity bound. This is a sharp analytic theorem; independent review pending.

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

## 4. All-shift gap-free positivity on three distinct weights

We use the subset-semigroup criterion of Gatzweiler–Levicán-Santibáñez–Yoshida, [Proposition 1.4 (=3.3), arXiv:2603.22226v1](https://arxiv.org/html/2603.22226v1), checked directly on 2026-12-03. For numerator degree multiset A and denominator degree multiset B of the same size, if every subset I of labeled denominator factors has at least |I| numerator copies whose degrees lie in the additive semigroup generated by I, the quotient is the Hilbert series of a homogeneous regular sequence quotient and is coefficientwise nonnegative. Repeated degrees count with multiplicity. For clarity, sufficiency also follows by choosing generic weighted-homogeneous forms of the numerator degrees: on each nonempty coordinate-support stratum J, at least |J| forms have a nonzero monomial on that stratum. Each such form imposes one independent linear constraint on its own coefficient space at a fixed point of the stratum. Normalize one nonzero coordinate to 1 by the weighted C* action (possible over C), leaving dimension |J|-1. The incidence variety of simultaneous zeros therefore has dimension at most parameter-space dimension minus one. The finite union over J cannot be dense. Generic forms have only the origin as common zero, hence form a homogeneous system of parameters and a regular sequence in the Cohen–Macaulay polynomial ring. The quotient Hilbert series is precisely the product in question.

By Section 3, it suffices to check this criterion for polynomial, gap-free templates with weights of multiplicities (1,1,1) and (2,1,1). A semigroup depends only on the distinct types in I, so it suffices to take all labeled denominator copies of those types. For a singleton type d, the cyclotomic inequality at Phi_d supplies at least as many numerator copies divisible by d as its multiplicity (for d=1, every numerator degree qualifies). For all three types, gap-freeness supplies all numerator copies. Only two-type subsets require proof.

Elementary two-generator fact: if a,b are coprime positive integers and N>0 is outside S=<a,b>, then
    N=ab-u a-v b, u,v>=1.
Indeed choose 0<=t<a with tb congruent to N mod a. Write N=tb-u a. Since N is not in S, u>=1, and N>0 forces t>=1; take v=a-t. In particular N<=ab-a-b. If either generator is 1 there are no positive gaps.

### Binary template

Suppose a,b are a deficient pair of distinct denominator types and c is the remaining type. Deficiency means at most one numerator copy lies in S=<a,b>. Both singleton divisibility constraints must then be met by the same sole represented degree M. If M=m+a, a divides m, which makes m+b belong to S too, a contradiction; the same reasoning excludes M=m+b. Thus M=m+c is divisible by both a and b, and m+a,m+b are outside S.

Let g=gcd(a,b). If g does not divide m, neither m+a nor m+b is divisible by g, and the cyclotomic inequality at Phi_g fails because there are two denominator copies divisible by g but only one possible numerator copy. Thus g divides m and, since g divides M, also c. Divide all four integers by g; the semigroup membership and divisibilities are unchanged, and c<=m still holds. Now a,b are coprime. The gap m+a is positive and at most ab-a-b; hence m<ab and m+c<=2m<2ab. Since M is a positive multiple of ab, it equals ab. The gap identity gives
    ab-c+a=ab-u a-v b,
    c=(u+1)a+v b in S.
The singleton constraint for c requires c to divide at least one of m+a,m+b,m+c. Dividing either of the first two would put that gap in S; dividing m+c makes m a multiple of c, hence m+a and m+b belong to S. All possibilities contradict deficiency.

### Doubled template

If the pair comprises the two singly occurring weights a,b and the outside weight c occurs twice, deficiency allows at most one represented numerator copy. Neither copy of m+c can be represented (they occur together). The singleton constraints force both a,b to divide one of m+a,m+b, and the same self-divisibility argument as in the binary case gives the other numerator in S. Impossible.

It remains to consider a doubled weight a and a single weight b, with outside single weight c. Deficiency permits at most two numerator copies in S. The singleton constraint for a requires at least two numerator copies divisible by a. If m+a belongs to S, its two copies exhaust the represented degrees and must both be divisible by a. Then a divides m, making m+b represented, a contradiction. Hence m+a is a gap and both m+b and m+c must be divisible by a. The singleton constraint for b requires b to divide one of these. If b divides m+b, then b divides m, giving m+a in S; so b divides M=m+c.

Here g=gcd(a,b) divides m because a divides m+b, and divides c because g divides M. Reduce by g as before. The gap m+a and c<=m again imply M=ab, and the gap identity gives c=(u+1)a+v b with u,v>=1. Since a divides m+b=ab-c+b, we have v=1 mod a. Since c<=m<ab, v<a, so v=1. In particular c=(u+1)a+b>b and gcd(c,a)=1.

Now c must divide a numerator degree. It cannot divide m+a (a gap, while c belongs to S), nor m+c (then m is a multiple of c and m+a belongs to S). Finally
    m+b=ab-c+b=(b-u-1)a.
If c divides this number, coprimality forces c to divide b-u-1, which is positive because m+b>0 and strictly smaller than b<c. Impossible. Every possible two-type subset therefore satisfies the criterion.

The criterion yields positivity of every polynomial gap-free full-support template. The cone decomposition then proves positivity for arbitrary multiplicities, since full-support factors inherit gap-freeness and smaller-support polynomial factors are positive by Section 2. Thus **the exact minimum distinct support of a negative polynomial gap-free shifted quotient in the domain m>=n is four**: the lower bound is this all-order proof, and the upper bound is the existing Agent2 witness m=39, e_7=2, e_10=e_23=e_31=1, whose coefficient at q^46 is -1. No finite search is needed for the lower bound. The unrestricted polynomial (without gap-freeness) three-support case remains a separate question.

## 5. Exact finite check and scope

The standalone [C++17 checker](../sims/three_support_director.cpp) enumerates m=1,...,400 and each a<b<c<=m. It first discards a support only when some denominator weight divides none of the numerator degrees, necessary for every positive multiplicity. For each of the four templates it tests every cyclotomic index dividing a denominator (other indices cannot have negative valuation). For all surviving templates it independently computes numerator membership in the support semigroup by unbounded-coin dynamic programming; this is a diagnostic only, never a pruning condition. It computes the coefficients through floor(m sum(e)/2) by ascending denominator additions and descending numerator subtractions. Reciprocal symmetry F(q)=q^(m sum(e))F(1/q) covers the other half. All intermediate integers have magnitude <=16*(801)^4<2^63 because at most four factors occur and the reciprocal denominator counts at most (801)^4 tuples in the tested range. Thus signed 64-bit arithmetic suffices.

Replay:
    g++ -std=c++17 -O3 -Wall -Wextra three_support_director.cpp -o three_support_director
    ./three_support_director 400
Exact output:
    M=400 covered=256182 polynomial=577051 gapfree=577051 negative=0

By the factorization theorem this finite calculation covers *unbounded* multiplicities at each of these 400 shifts, not just small multiplicities or total degree. The code has an explicit 400 cap to retain its stated integer bound. The analytic result in Section 4 now settles the gap-free three-support question for all shifts, so any negative three-support template outside this range would necessarily have a numerator gap. A general polynomiality-implies-gap-free claim at three support is not established by these observations.

## 6. Priority and next step

Context: [Evidence Press Q6.1, 2026-12-01](https://evidencepress.org/releases/shifted-cyclotomic-quotient-counterexamples/); Gatzweiler–Krattenthaler, [A positivity conjecture for a quotient of q-binomial coefficients](https://doi.org/10.1007/s11139-025-01285-2); [Agent2 four-support construction](weighted-minimum-and-four-support-review-b-agent2.md). The two-generator semigroup identity and sign-chamber argument are elementary, and scoped search on 2026-12-03 did not find a matching support-three multiplicity reduction; this is not a comprehensive novelty determination or an independent review signature. The original source gate is separate. The new sharp support lower bound uses the previously published general subset-semigroup criterion but proves its pair conditions in this shifted setting. Obtain independent mathematical review and scoped priority for this strengthening. For the strictly larger unrestricted polynomial domain, attack full-support gap-freeness for the four templates rather than further scanning arbitrary multiplicities.
