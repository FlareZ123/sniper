# Complete bounded thick-order remainder and global centered-scalar reduction

Agent 23, issue #5097. Author-level companion to [exact first-layer sieve](exact-first-layer-agent23.md), [all-mass large-prime reduction](all-mass-large-prime-agent23.md), and [thin-order exclusion](thin-order-agent23.md). Independent review and scoped priority pending.

## Main result

Assume G is any odd-order finite abelian group of mixed-prime order n, P its largest prime divisor. After deleting any two distinct elements, for any target and nontrivial subset size 2<=k<=n-4, singleton incidence of the fixed-sum subsets is nonconstant whenever P<=10^7. There is **no mass or order restriction**. For arbitrary P, every hypothetical uniform candidate implies an actual elementary-centered uniform instance of the same order and size:
```
G' = C_D x F_P^R, n=D P^R, D>=3 odd, (D,P)=1, R>=2,
b'=(1,0), t'=(-1/2,0), D|(k+1),
floor(k/P)=0 or -1 mod D, F_P=0.
```
Conversely that exact scalar and digit condition is sufficient for uniformity of the displayed centered family by the A102 equivalence. Therefore the original odd mixed-prime two-hole singleton companion is now equivalent to the unrestricted elementary-centered scalar equation. The only possible counterexamples have P>10^7; no bounded structural or mass region remains. This is not a solution of that remaining arithmetic obstruction.

All work below is confined to the former bounded region 23<=P<200, P^2<=n<100 P^(5/3). The previously established all-size P<=19, thin n<P^2, high-mass exact reduction, P>=200 reduction, and A42 all-rank exact modular cover handle every other region. The finite computations use only exact integer and finite-field arithmetic, with explicit exhaustive loops and assertions.

## 1. Complete exact first-layer test

As before reduce 2<=k<=(n-3)/2 and take k>7P by the established sixth band. For r>=5 dividing n let m=n/r, s=floor(k/r), a=1+k mod r; m>=P>=23, r<=m, and 7<=s<=(m-1)/2. Put
```
B=C(m-3,s-1), U_d=C(floor(m/d),floor(s/d)),
N=(m-2)[a(a-1)(m-1-s)+(r-a)(r-a-1)s]
   -2r(r-1)s(m-1-s) = 2s(m-1-s)F_r.
```
For m>=200 the analytic bounds in the preceding exact first-layer sieve cover all s>=16 and all m^3>400000r^2, whether or not P>=200. Thus only m<3000 (because r<200) and either m<200 or s<=15 need inspection. For m<200 enumerate every s through (m-1)/2. Factor n=rm and retain mixed orders with largest prime 23<=P<200 and n>=P^2; no high-mass cutoff is needed at this step. For each quotient s let K0=min((s+1)r-1,(n-3)/2). Use the exact upper bound E0, the minimum of
```
(n+K0)K0 U3,
[2K0*r+K0(K0+1)] U3+n K0 U5,
[I_3*6r(r-1)+K0(K0+1)] U3+n K0 U5,
```
where I_3=1 if 3|n and 0 otherwise (A69 forces the cyclic 3-primary). The first-layer argument excludes nonresonant phases if 2E0<B, and nonzero scalar if |N|B>2s(m-1-s)E0. The [exact standard-library script](../sims/complete_bounded23.py) checks all 198,868 coarse profiles and every digit a in its allowed k interval. There are only 153 failed sufficient phase profiles and ten nonzero scalar near-roots; three exact scalar roots occur in the coarse scan, not contradictions.

For the union of failed sufficient phase or near-scalar profiles, the script checks that r=P and r does not divide m in every case. Thus G=C_r x H, |H|=m. Enumerate every abelian group H by the integer partitions of its primary exponents, retaining only cyclic 3-primary when 3|m. Write E=r exp(H), A(d)=number of dual H characters of exact order d. Calculate A(d) from the number of characters of order dividing d, product of gcd(d,h) over cyclic factor orders h, by subtracting proper-divisor counts. The actual character-cohort and maximal comparator bound is
```
J = sum_(d|exp H,d>1) A(d) sum_(1<=v<r) C_(rd)(k-dv),
K = sum_(1<=i<E,gcd(i,E)=1) C_E(k-i),
C_Q(v) = 0 if v<0,
         v+1 if Q=n and v>=0,
         min(Q,v+1) binom(n/Q-2,floor(v/Q)) otherwise.
```
As in the split-cohort proof, the uniformity comparator gives |leading|<=J+2K. The formula for J follows because the unique order-r root for a fixed test is forced at i=dv, and the order-d foreign character can be any of A(d) such characters. The periodized coefficient bound is the one already derived in A67 and the earlier proofs. Use the actual k, not its quotient upper bound.

This sharper pass checks 7,180 group-type/size profiles. Only 112 phase failures and one nonzero scalar near-root remain; every one lies in three types:
```
C_23 x C_5 x C_5: 68 phase-margin failures.
C_23 x C_25:       22 phase-margin failures.
C_23 x C_27:       22 phase-margin failures and one scalar near-root.
```
The latter near-root may overlap the failed phase set; the script uses the union. All other profiles obey exact first-layer alternatives. At 3 use A69.

## 2. Finite exact Fourier exclusion of the last exceptional orders

In these remaining types the foreign first prime q=5 or 3 satisfies its primitive alternative: at q=5 the script checks the exact scalar numerator is nonzero at every surviving k, and its coarse bounds already enforce the exact alternatives; at q=3 use A69. Hence the noncyclic C_5 x C_5 type is impossible. In the cyclic types C_23 x C_m, m=25 or 27, b generates C_m and q|(k+1), 2t_H=-1 mod q after normalizing b_H=1. If b has a nonzero C_23 component, it generates the whole group, so the existing complete cyclic-generating theorem excludes it. Otherwise b has zero C_23 component, and identify the group with C_n, b=1 mod m and 0 mod 23. Every admissible target t in C_n has 2t+1=0 mod q. There remain precisely eleven sizes:
```
n=575: k=164,169,174,179.
n=621: k=164,167,170,173,176,179,182.
```

The signed extended moment from the earlier proof is the exact sum
```
S(eta) = sum_chi sum_h (-1)^h binom(n/Q,h)
   sum_(i>=1, chi^i=eta, hQ+i<=k)
   sum_(0<=j<=k-hQ-i) chi(jb-t),   Q=ord(chi).
```
Constant incidence requires S(eta)=c0+c1 conjugate(eta(b)) with integer c0,c1. For the finite tests it suffices to specialize roots of unity to an exact prime field. Choose (L,g)=(1151,4) at n=575 and (3727,64) at n=621. The code verifies L is prime and g has exact order n. The homomorphism Z[zeta_n] -> F_L sends zeta_n to g, so a failed equality modulo L is a rigorous obstruction over C. For a character index c, Q=n/gcd(c,n); the forced exponent i lies in the unique residue class satisfying c*i=eta mod n, when solvable. The j sum is a length when g^(c*b)=1, and otherwise its finite geometric-series quotient. The code implements this expression directly, including every layer h and every positive i in the residue class.

The two test indices eta_1=23 and eta_2=23+m are nontrivial and have identical values on b, because m*b is 0 mod n. Therefore uniformity requires S(eta_1)=S(eta_2). The script checks **all 1,909** admissible targets across the eleven sizes (460 for n=575, 1449 for n=621); in every case these two moments differ modulo L. Thus all exceptional profiles are excluded, with no numerical approximation or probabilistic inference.

## 3. Complete scalar arithmetic remainder

We can now assume every prime has the exact first-layer alternative. If there are no scalar primes, all primaries are cyclic and b generates G, impossible by the complete cyclic-generating theorem. If some scalar prime r exists and P is primitive, then P|(k+1), whereas
```
n | (r-1)(k+1)^2 - a_r(r-a_r).
```
Since 1<=a_r<=r and the scalar zero requires 2<=a_r<=r-1, reduction mod P is impossible for r<P. Thus P itself must be scalar. This avoids any need to lift the primitive digits in the bounded region.

Let p=P, m=n/p, a=1+k mod p and s=floor(k/p). The equation F_p=0 is the quadratic
```
2p(p-1)s^2 -(p-1)[(p+2a)m-4a]s
       +a(a-1)(m-1)(m-2)=0.
```
Enumerate p prime 23..199 and odd m>=p with m^3<10^6 p^2 and largest prime of n=pm equal p, n mixed. The finite bound m<4000 follows from p<=199. For 2<=a<=p-1 the script solves the quadratic exactly by integer discriminant and divisibility. It checks every reconstructed integer k in the reduced range 7p<k<=(n-3)/2. Of 18,521 orders and 2,444,703 digit profiles, precisely fifteen exact scalar roots occur:
```
p   m    a   s    k      obstructing foreign r
23  255  7   14   328    3
31  567  19  114  3552   3
61  551  41  132  8092   19
61  1107 37  222  13578  3
71  1287 43  258  18360  3
97  737  69  196  19080  11
97  1457 30  91   8856   31
101 1827 61  366  37026  3
113 341  92  115  13086  11
113 793  94  279  31620  13
149 2773 112 816  121695 47
151 2727 91  546  82536  3
163 2773 55  204  33306  47
167 169  83  24   4090   13
197 987  148 290  57277  3
```
For each root the displayed foreign prime r divides n but not k+1, and either r=3 (which must be primitive) or its exact scalar numerator is nonzero. Hence neither first-layer alternative can hold at that prime. This excludes every root and finishes the bounded thick-order region.

## 4. Global consequence and evidence status

The earlier all-size P<=19 and thin-order results cover the smallest primes and n<P^2. The exact high-mass reduction covers n>=100P^(5/3); the preceding exact first-layer sieve covers 200<=P<18000 in all masses; the all-mass large-prime theorem covers P>=18000. The centered scalar all-rank certificate of A42 covers P<=10^7, while the large-prime theorem produces an actual centered elementary instance of the same order and size for every putative uniform case with P>10^7. Combining these results and the exact bounded remainder proves the main theorem, with no mass restriction at any prime.

Reproduction: python3 problems/subset-sum-higher-design-strength/sims/complete_bounded23.py, standard library only. Its exact counts and zero surviving finite profiles are asserted. The prior analytic dependencies, including the first-layer prime triangle and scalar bounds, the cyclic-generating result and the exact centered equivalence, remain at their stated author-level evidence scopes. The unrestricted elementary scalar still needs a proof or counterexample. No original-problem count increment; independent review requested.
