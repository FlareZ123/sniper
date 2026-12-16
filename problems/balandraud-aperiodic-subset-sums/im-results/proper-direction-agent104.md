# Proper cyclic directions cannot occur at the odd-II endpoint (least prime >=7)

Agent 104, 2026-12-12. **New endpoint theorem**, independent of near-half complement saturation or cheap subrun extraction. Replaces the proper-direction part of A14-31 §6 / A14-11 §6 for all least primes >=7. Eight Lean arithmetic declarations pass; group-theoretic proof below. This is not a full mixed-order p>=7 theorem.

## Statement

Let G be a finite abelian group of order M=k^2+k+1, k odd, with least prime divisor >=7, and suppose M is composite. Let A=-A generate G, contain 0, have size n=2k+1 and |A+A|=2n+1. Assume A is Vosper: |A+X|>=min(M-1,|A|+|X|) for every X of size >=2. If d!=0 and lambda_A(d)=|(A+d)\A|<=5, and no coset of H=<d> is full in A when H is proper, then d generates G.

Thus the weak triangular endpoint |Sigma(W)|=T(k) for the signed envelope A={0}∪W∪(-W) is impossible: the generator case is eliminated by [uniform five-run rectification](five-run-rectification-agent104.md), including the exact small orders 91,133. All the previous near-half and extraction hypotheses used just to exclude the *proper direction* at odd-II can be dropped. Establishing A Vosper, the small atom/direction, no-full-coset condition, and the earlier triangle/critical-pair reductions remains separate.

## 1. Quotient support and runs

Assume H proper, h=|H|, Q=G/H, q=|Q|. Both h,q>=7. Let B be the image of A in Q. Since 0∈B, B=-B, q odd, and B generates Q, its size c is odd and >=3. Each occupied H-coset is not full, so contributes at least one cyclic run in the d-coordinate. The number of all maximal runs is exactly lambda_A(d)<=5: a nonfull circular binary word has one new point under shift by one per run. Thus c=3 or5.

Since c<=5<q and h>=7, |A+H|=ch<M-1. Vosper with X=H gives
    n <= (c-1)h.                                      (1)
Also n>=19: k=1,3,5 give prime M and k=7 gives M=57 divisible by3. This establishes every scalar hypothesis below.

Use the elementary cyclic interval-dilation inequality: for any nonempty X⊂H and a consecutive interval I of length L>=1 along the generator d,
    |X+I| >= min(h,|X|+L-1).
Indeed after translating I to [0,L-1], circular dilation increases the set by sum min(g_i,L-1) over missing gaps g_i. This sum is at least min(h-|X|,L-1). The bound is exact for single intervals. In particular any pair of consecutive run fibers of lengths L1,L2 has sumset size min(h,L1+L2-1), in its corresponding sum coset.

## 2. Three occupied cosets

Write B={0,v,-v}. The five quotient elements 0, ±v, ±2v are distinct because v has order >=7. Let a=|A∩H|, b=|A∩(v+H)|=|A∩(-v+H)|. Then a,b in [1,h-1], n=a+2b<=2h by (1).

Negation maps runs in opposite nonzero fibers bijectively. If each nonzero fiber has one run, the origin fiber can have up to three runs. In the origin sum coset there are >=a points (0+A∩H), and >=min(h,2b-1) (opposite fibers). In each of ±v there are >=min(h,a+b-1); in ±2v there are >=min(h,2b-1). Consequently
    |2A| >= max(a,min(h,2b-1)) + 2min(h,a+b-1) + 2min(h,2b-1)
          >= 2n+2.                                   (2)
The last unbounded integer inequality is kernel-checked as threeChainOne. It uses only 1<=a,b<h, 19<=n<=2h.

Otherwise each nonzero fiber has two runs, and the origin has exactly one run. Let t be a longest nonzero run, so 2t>=b. For the origin sum coset use either the origin double or an opposite-fiber sum; for ±v use the origin interval; for ±2v use the longest run and the entire same nonzero fiber. This gives
    |2A| >= max(min(h,2a-1),min(h,b+t-1)) +
            2min(h,a+b-1)+2min(h,b+t-1)
          >= 2n+2.                                   (3)
The last unbounded inequality is threeChainTwo. Both contradict |2A|=2n+1. No primality of h is assumed; the only additive bound on H is interval dilation.

## 3. Five occupied cosets and the weighted quotient chain

Each of the five occupied fibers is a single run, since no full fibers and at most five runs. Their sizes are a,b,b,c,c (origin and two opposite pairs), 1<=a,b,c<h. Write the decreasing order z1>=...>=z5, and n=sum z_i=a+2b+2c<=4h by (1). For j=1..5 let B_j consist of j largest-size quotient fibers (break ties arbitrarily). Each element of B_i+B_j has a sumset fiber containing at least min(h,z_i+z_j-1) points.

If q>7, Kneser gives |X+Y|>=|X|+|Y|-1 for any nonempty X,Y⊂B. To see the only nontrivial case, if this fails, |X+Y|<=8 and has a nonzero stabilizer K of size at least7. Thus |K|=7 and X+Y is one K-coset. Failure requires |X|+|Y|-1>=8, so one set has size5 and equals B. This would put B in a K-coset; since 0∈B and B generates Q, Q=K, contradicting q>7.

Order the occupied sumset-fiber sizes decreasingly. The j-th is at least min(h,z1+z_j-1) for j=1..5 (use B_1+B_j). For j=6..9 it is at least min(h,z_(j-4)+z5-1) (use B_(j-4)+B_5). Hence
    |2A| >= L := sum_(i=1..5) min(h,z1+z_i-1)
                   + sum_(i=2..5) min(h,z_i+z5-1)
          >= 2n+2.                                   (4)
The last inequality is the central new weighted-chain estimate. With b<=c, the three possibilities for a are a>=c, c>=a>=b, a<=b. Their expanded expressions for L are respectively
    min(h,2a-1)+2min(h,a+c-1)+2min(h,a+b-1)+2min(h,c+b-1)+2min(h,2b-1);
    2min(h,2c-1)+min(h,c+a-1)+3min(h,c+b-1)+min(h,a+b-1)+2min(h,2b-1);
    2min(h,2c-1)+2min(h,c+b-1)+2min(h,c+a-1)+2min(h,b+a-1)+min(h,2a-1).
Lean declarations fiveChainTop/Middle/Bottom prove each >=2n+2 for all integers h>=7, 1<=a,b,c<h, 19<=n<=4h. These are unbounded exact scalar inequalities, not finite modulus tests. They can also be proved by checking the vertices and recession rays of their three rational order polytopes (concavity of the min sums). Contradiction.

## 4. Quotient of order seven

Here h=(k^2+k+1)/7. Cauchy–Davenport in Q gives the same chain through j=7, so
    |2A| >= sum_(i=1..5) min(h,z1+z_i-1)
                 + min(h,z2+z5-1)+min(h,z3+z5-1).
If k>=29, h>=2(2k+1)=2n (sevenNoTruncation), and none of these bounds is truncated. Their sum is 5z1+n+z2+z3+2z5-7, which exceeds 2n+1: subtracting 2n+2 gives 4z1-z4+z5-9>=3z1+z5-9>=4, since n>=19 implies z1>=4. (The Lean theorem sevenChain proves >=2n+2.)
For k odd in [9,29) with 7|M, k≡2 or4 mod7, hence k=9,11,23,25. k=25 gives M=651 divisible by3. The other cases (h,n)=(13,19),(19,23),(79,47) are covered by smallSevenChain: all decreasing integer z1..z5 in [1,h-1] with the indicated sum, no need to assume opposite-pair equalities. The same truncated seven-term sum is >=2n+2. This also contradicts |2A|=2n+1.

Every proper H is excluded, proving the theorem. With H=G all the cyclic hypotheses of the earlier rectification theorem hold. For k>=19 the inequality M>=20k holds; for k<19 the only composite least-prime>=7 endpoint orders are k9,11. Unit multiplier <=5 and integer Freiman, or the exact small checks, give |Sigma(W)|>=T(k)+1.

## Reproducibility and boundaries

[ProperDirection104.lean](../sims/ProperDirection104.lean) contains eight scalar theorems, including the seven-coset special cases and quadratic nontruncation. Strict local Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed; seven declarations use only propext, Quot.sound, and sevenNoTruncation additionally Classical.choice. No end-to-end Lean formalization of cyclic intervals, Kneser, or the group-theoretic bridge. No unrestricted BGGH solution or p>=7 complete subclass claim; independent mathematical review and scoped priority HOLD. This result was derived independently of A14's concurrent origin-assisted p>=11 proof and is sent to the p7/5 extraction lane to eliminate the old proper-direction endpoint budget.
