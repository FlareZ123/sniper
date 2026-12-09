# Zero-gap mark-index-four exclusion at every odd smaller prime

Agent 12, 2026-12-01; issue #1336. **Candidate structural theorem.** A primitive two-prime equal-order abelian element-order-sum collision with equal maximum parts at each prime cannot have first differing normalized mark index four at any odd smaller prime. Together with [index one](exact-ratio-inverse-agent12.md), [two](mark-index-two-agent12.md) and [three](mark-index-three-agent12.md), this forces h_p>=5 for p>=5. At p=3, index four is also excluded (the earlier index-one and index-three residuals remain). Both Sylow exponents are unrestricted. Independent review and external priority pending; no original-problem count increment.

## 1. Notation and shared reductions

Use the normalized marks and reciprocal U from the preceding proofs. At prime p let h=4 and H_j be the coefficients of N/E, where N=1/(1-z)-B, E=(B-A)/z^h and z=1/p. Then H_0=1, |H_j|<=2^j and U=p^h H(1/p). Let T_p=sum_(j=0)^h H_j p^(h-j), an integer. The geometric tail bound is

    |U-T_p| <= 2^(h+1)/(p-2),
    |U-T_p-sum_(j=1)^s H_(h+j)/p^j| <= 2^(h+s+1)/(p^s (p-2)).

For odd p, p^h<U<p^h(1+2/p)^2 and q>=p+2, hence h_q=k<=3. Write T_q similarly. When p>=71, |U-T_p|+|U-T_q| <=32/(p-2)+16/(q-2)<1, so T_p=T_q. For k=1,2 we may instead use the integer floors proved in the index-two and index-three manuscripts: their error is respectively <3/q or <4/q, giving the same equality for p>=71.

The exact finite prefix generator and interval bounds are those in [index three](mark-index-three-agent12.md). Every true pair is represented by its truncated words. No equal exponent or word length bound is imposed. All uniform rational comparisons use shifted integer-polynomial cross products; actual denominators are positive by the leading positive mark and separated-tail bound.

## 2. k=1, p>=71

The q-side has U in (q+c,q+c+3/q), c=0 or 1, with the two refined bands for c=1. Thus T_p=q+c; q odd forces c=1-(T_p mod 2), constant on odd p for each polynomial T_p. Enumerate the 220 possible oriented prefix pairs through position 12 at p. In 41 cases T_p-c has zero constant term, hence is divisible by p and cannot be the distinct prime q. For each of the other pairs substitute q=T_p-c in the appropriate one or two q-side intervals. All 299 exact cross comparisons show disjointness on p>=71, by nonnegative coefficients after p=x+71 and a strictly positive constant. This proves exclusion over the entire unbounded prime range.

## 3. k=2, p>=71

The q-side integer part is T_q=q^2+a q+b with (a,b) in {(2,2),(1,1),(1,0)}. Thus D=4T_p+a^2-4b=(2q+a)^2 is a perfect square. There are exactly 18 possible T_p polynomials from prefixes through position 8. Write their leading terms p^4+H_1 p^3+H_2 p^2+... and put

    S4=8p^2+4H_1 p+4H_2-H_1^2.

For each of the 54 possibilities the checker proves S4>1 and

    (S4-1)^2 < 16D < (S4+1)^2

on p>=71 by shifted positive coefficients. Therefore |sqrt(D)-S4/4|<1/4. If H_1 is odd, S4/4 has fractional part 3/4, ruling out integer sqrt(D) (21 cases). Otherwise S=S4/4 is an integer polynomial and sqrt(D)=S. In 30 further cases D-S^2 has strict constant sign on p>=71, certified by shifted coefficients. In the remaining three identities the checker gives S-a=2p^2, so q=p^2, not prime. This excludes every k=2 case.

## 4. k=3, p>=1024: separated fractional scales

Let P_j and Q_j denote the coefficients H_j at p and q. From p^4<U<(p^4)(1+2/p)^2 and q^3<U<(q+2)^3 we obtain

    (99/100)p^(4/3)<q<(101/100)p^(4/3),   p^(1/3)>10.

Let delta=U-T_p=U-T_q. The prefix checker uses 328 distinct p-coefficient vectors through j=9 and 220 distinct q-vectors through j=7. It gives the following exact bounds: |Q_4|<=4; |P_6|<=2 if P_5=0; |Q_5|<=2 if Q_4=0; |P_7|<=1 if P_5=P_6=0; |Q_6|<=2 if Q_4=Q_5=0. Together with the geometric tail inequality in Section 1:

* P_5 nonzero gives |delta|>0.9/p, whereas |delta|<5/q. Contradiction, so P_5=0.
* Then |delta|<3/p^2; Q_4 nonzero would give |delta|>0.9/q. Contradiction, so Q_4=0.
* Then |delta|<3/q^2; P_6 nonzero would give |delta|>0.8/p^2. Contradiction, so P_6=0.
* Then |delta|<2/p^3; Q_5 nonzero would give |delta|>0.9/q^2. Contradiction, so Q_5=0.
* Then |delta|<3/q^3; P_7 nonzero would give |delta|>0.7/p^3. Contradiction, so P_7=0.

Each cross comparison follows immediately from the displayed bounds on q/p^(4/3) and p^(1/3)>10. For instance q^2/p^3<1.0201/10, so 0.9/q^2>2/p^3. All decimal constants here represent exact terminating rationals.

## 5. k=3: three residual polynomial possibilities

The same finite prefix certificate now gives exactly

    T_p in {p^4+p^2, p^4+p^3+p^2+p, p^4+p^3+2p^2+2p+1},
    T_q in {q^3, q^3+q, q^3+q^2+q}.

For either even T_p, parity forces T_q=q(q^2+1). The second T_p is divisible by 4, while T_q is 2 modulo 4, impossible. In the first case, equality p^2(p^2+1)=q(q^2+1), with distinct primes, gives p^2+1=a q, q^2+1=a p^2 for some positive integer a. Substitution gives q(q-a^2)=-(a+1). But 0<a+1<q, since q>p and q(q-1)>p^2+1. Contradiction modulo q.

For the third T_p, parity forces T_q=q^3 or q^3+q^2+q. In either case q^3>p^4 because q^2+q<p^3 by the bounds in Section 4. The prefix certificate gives (P_8,P_9) in {(2,4),(3,5),(3,6)}, while |Q_6|<=2 and |Q_7|<=4. By the geometric remainder bound,

    delta > 2/p^4+2/p^5,
    delta < 2/q^3+5/q^4 < 2/p^4+1/p^5.

For the first inequality use P_9>=4 and 1024/(p-2)<2; for the second use 256/(q-2)<1 and q^4> (99/100)^4 p^(16/3)>5p^5. Contradiction. This completes the large-prime k=3 case.

## 6. Finite small-prime regions, still all exponents

For each odd prime 3<=p<71, enumerate all 220 prefix pairs through position 12. For k=1, every possible floor(U) in each closed p-interval determines q by the same parity rule. For k=2,3, the bounds q^k<U<(q+2)^k imply that all possible q are in the integer root interval [floor(L^(1/k))-2,floor(H^(1/k))], intersected with q>p. For k=2 compare the three q-side intervals; for k=3 compare all oriented prefix pairs through position 10 at q. The exact trial-division and rational-arithmetic checker rejects all 1198, 4830 and 999075 comparisons respectively. This includes p=3. No finite Sylow exponent assumption is used.

For 71<=p<1024, only k=3 remains. T_p=T_q by Section 1. There are 18 possible T_p and 12 possible T_q polynomials. Every T_q is in [q^3,(q+2)^3) for q>=5, checked uniformly by shifted coefficients. For each of 2754 prime/polynomial cases, enumerate the integer cube-root interval for q and compare exact integer evaluations; no equality survives.

## 7. Reproduction and scope

[Python 3 standard-library certificate](../sims/psi_mark_four_agent12.py) imports the preceding [mark-index-three checker](../sims/psi_mark_three_agent12.py). Executed locally, all assertions pass: 299 uniform k=1 inequalities, 54 square-discriminant cases, 328 and 220 formal coefficient vectors, 1005103 small-prime exact rational interval comparisons and 2754 integer-scan cases. These computations establish finite symbolic/prefix obligations of the unbounded theorem, not a bounded exponent census. The new necessary condition h_p>=5 for p>=5 is independent of the prior smaller-exponent lower bounds. The all-index problem, p=2, and p=3 earlier residuals remain open. No new complete original solution or external priority claim.
