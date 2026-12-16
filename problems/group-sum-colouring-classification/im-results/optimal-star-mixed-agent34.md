# Mixed-primary optimal stars: sharp lower bound, collisions, exact families (Agent 34)

2026-12-08; distinct universal-star lane of issue #4085. Author-level companion; independent mathematical review and scoped priority pending. No new original P3.5 increment.

## 1. General lower bound and genuine counterexamples

Let h be nonsquarefree with prime exponents n_p, and

    M(h)=max_{p:n_p>=2} p^floor(n_p/2).

A universal nowhere-zero star at order h must have at least M(h)+1 leaves. Indeed take a prime attaining M, set s=floor(n_p/2), use the two p-primary partitions (s,s) and (s+1,s-1) (append 1 for odd n_p, omit zero), and take identical components at other primes. All positive d<M have identical torsion t_H(d)=|H[d]|. The star difference formula

    Z_H(K_{1,m})-Z_K(K_{1,m})
      = (-1)^m sum_{k=1}^m binom(m,k)(t_H(k-1)-t_K(k-1))

then vanishes for m<=M (k=1 also agrees since t_H(0)=h). See the [primary star proofs](optimal-star-odd-agent34.md) for derivation by inclusion-exclusion. For mixed orders this lower bound need not be attained.

At h=216=2^3*3^3, take H=(C2)^3 x C27 and K=C8 x (C3)^3. For m=4 their differences at d=2 and d=3 are 6 and -24, weighted by 4 and 1, so they collide. The exact minimum is five leaves, as proved below. This counterexample persists upon multiplication by any squarefree R coprime to 6.

A stronger example is h=108000=2^5*3^3*5^3, M=5, exact minimum m=10. Here the signatures sum_{d=1}^{m-1} binom(m,d+1)t_H(d) collide at each m=6,7,8,9. The following triples specify the partitions for the 2,3,5-primary components (1^k means k ones):

| m | H partitions | K partitions | common signature |
|---|---|---|---:|
| 6 | (2,2,1); (1^3); (1^3) | (1^5); (3); (3) | 897 |
| 7 | (5); (1^3); (1^3) | (1^5); (3); (3) | 2049 |
| 8 | (5); (2,1); (1^3) | (2,1,1,1); (2,1); (3) | 4639 |
| 9 | (5); (3); (1^3) | (3,2); (1^3); (2,1) | 11819 |

At m=10 all 7*3*3=63 group signatures are distinct, checked by the exact certificate in Section 4. All four collisions and the m=10 separation persist with squarefree factors having primes >5: any d<=9 divisible by such a prime is just the prime 7 and has group-independent torsion. This disproves even the proposed general bounds M+2, M+3 and M+4.

## 2. Exact theorem with two varying low-exponent primes

Let h=p^a q^b R, p<q distinct primes, a,b in {2,3}, R squarefree and coprime to pq. Then the exact optimum is q+1, except p=2,q=3,a=b=3, when it is 5.

Proof. The general lower bound is q+1. At m=q+1, the q-primary component contributes only at d=q, with coefficient 1 and t_q(q) in {q,q^2} or {q,q^2,q^3}. No positive d<=q is divisible by both p and q. The p-primary partitions of 2 or 3 have coordinatewise comparable torsion profiles, and distinct types already differ at d=p by at least p(p-1). Any fixed R contributes the same positive multiplier gcd(d,R), equal to 1 at d=p and d=q. Thus if the p-primary types differ, their total difference has a single sign and magnitude at least p(p-1)binom(q+1,p+1); the opposite q-primary contribution is at most q^3-q.

For p>=3 and q>=7, if p=q-2 the displayed lower bound exceeds q^3-q because (q-2)(q-3)>2(q-1). If p<=q-4, both p+1 and q-p are >=4, hence binom(q+1,p+1)>=binom(q+1,4); multiplication by p(p-1)>=6 gives a strict bound since q-2>4. For p=2 and q>=11 instead use d=6, where v_2(d)=1, and gcd(6,R)>=1. The difference is at least 2 binom(q+1,7)>=2 binom(q+1,5)>q^3-q since (q-2)(q-3)>60. If only q differs, its sole term is nonzero.

The residual cases are finite and can be read directly:
* p=3,q=5: the possible positive p-differences at m=6 are a subset of {90,270,360} and the q-differences a subset of {20,100,120}; disjoint.
* p=2,q=5: at m=6, p-primary weights at d=2,4 are 20,6. For a=2 the difference is 40; for a=3 the three signatures are 64,128,208 (differences 64,80,144). Disjoint from {20,100,120}.
* p=2,q=7: at m=8 put A=56+8 gcd(6,R), B=56. A is 64 or 80 (R either contains 3 or not). For a=2 the difference is 2A; for a=3 the three signatures are 2A+4B,4A+8B,8A+8B, with positive differences 2A+4B,4A,6A+4B. Neither choice meets {42,294,336}.
* p=2,q=3: at m=4 the p-differences are {8} or {8,16,24}; q-differences are {6} or {6,18,24}. A collision occurs exactly if a=b=3, as above. At m=5 for a=b=3 the p-signatures are 24,48,88, q-signatures 15,45,135; their positive difference sets {24,40,64}, {30,90,120} are disjoint. R introduces no factor at d<=4.

This proves the full infinite family classification.

## 3. Two more infinite sufficient conditions

### 3.1 Arbitrarily many square-primary factors in the upper prime interval

Suppose all varying prime exponents are exactly two and every varying prime p is greater than 2M/3, where M is their largest prime. Allow arbitrary squarefree R coprime to them. Then m=M+1 is optimal. Every positive d<=M divisible by a varying prime is exactly that prime; all contributions from other d are group-independent. The binary choice at p changes the signature by

    W_p=p(p-1)binom(M+1,p+1).

For integers d>=3 with 2M/3<d<M, W_{d+1}/W_d=(d+1)(M-d)/((d-1)(d+2))<1. The two-step ratio is (d+1)(M-d)(M-d-1)/(d(d-1)(d+3)) < d/(4(d-1)) <=3/8. Distinct odd primes are at least two apart, so W_p exceeds the sum of all subsequent W_q (geometric series ratio <=3/8). For M=2 the one component is trivial to distinguish. Hence the binary subset sums are injective, matching the lower bound. The same argument allows exponents two or three if all varying primes satisfy p>=M-sqrt(M)/4, M>=5: the two-step ratio is at most 1/(2M) since p(p-1)>=M^2/8, and each higher prime's largest possible difference is (q+1)W_q <=(M+1)W_q. The geometric sum is less than W_p.

### 3.2 A finite periodic criterion with one varying odd primary

Let h=p^n R, p odd, R squarefree coprime to p. At m=p^s+1, s=floor(n/2), the coefficient C_i for level i<s is weighted by gcd(a,R), where d=a p^i and a ranges over units 1<=a<p^r, r=s-i. The normalized first-order residue is

    C_i/p^r = H_r(R) mod p,
    H_r(R)=sum_{1<=a<p^r,p not dividing a} (-1)^(a-1) gcd(a,R)/a mod p.

If all H_r(R) for 1<=r<s are nonzero, v_p(C_i)=s-i, and C_s=1. The rank-one minimum-valuation proof of the odd-primary theorem therefore gives the exact optimum. In particular for non-Wieferich p, this holds for every n if every prime divisor of R is 1 mod p, since gcd(a,R)=1 mod p.

There is a finite test independent of n: H_r(R) is periodic in r with period ord_{2R}(p). Expand gcd(a,R)=sum_{d|R,d|a} phi(d). Then

    H_r(R)=sum_{d|R} (phi(d)/d) sum_{1<=b<=floor((p^r-1)/d),p not dividing b} (-1)^(db-1)/b mod p.

The inner summand is periodic in b with period 2p, and every full period sums to zero (if d is odd the two blocks of p cancel; if d even use the zero sum of all nonzero reciprocal residues). Its partial sum depends only on the upper bound mod 2p. When r changes by ord_{2R}(p), p^r changes by a multiple of 2pR, so all these bounds retain their residues. Thus finitely many H_r tests suffice for every n. This is a sufficient criterion, not a necessity. The order-2 fixed factor extension at p>=5 and w<=2 is proved separately in [the Wieferich refinement](optimal-star-wieferich-agent34.md).

## 4. Exact finite-threshold classification for arbitrary orders, M<=19

The following is not a cutoff in h. It covers arbitrarily large orders with largest relevant prime power M<=19, including arbitrarily many squarefree factors beyond M.

For each prime p<=M, enumerate all exponents e_p from 0 through 2 floor(log_p M)+1, retaining vectors with some p^floor(e_p/2)=M. At any m<=2M+1, a prime q>M dividing a positive d<m must have d=q (since d<=2M<2q); its exponent in h is 1, and this term has group-independent torsion. Thus all primes outside this finite core are irrelevant to pairwise differences throughout the search. Enumerate integer partitions of each e_p, take their Cartesian products, compute exact signatures sum_{d=1}^{m-1} binom(m,d+1) product_p p^S_{v_p(d)}, and sort. A duplicate is equivalent to failure; no duplicate is equivalent to universality, by the exact star formula. Starting at M+1 and stopping at first success proves the minimum for that core vector.

The [C++ exact certificate](../sims/optimal_star_mixed_threshold_agent34.cpp) uses unsigned 128-bit integers. For M<=19 all exponents <=9, m<=39, t(d)<=d^9<2^54 and sum binom<=2^39, so no overflow occurs; binomial recurrence intermediates are also below 2^128. The largest required m was 21; all searches succeed within the allowed range. Complete histogram by minimum m:

| M | Core vectors | Group types checked at M+1 | Histogram m:count |
|---:|---:|---:|---|
| 2 | 2 | 5 | 3:2 |
| 3 | 8 | 35 | 4:7, 5:1 |
| 4 | 8 | 84 | 5:7, 6:1 |
| 5 | 48 | 665 | 6:46, 7:1, 10:1 |
| 7 | 192 | 4655 | 8:180, 9:3, 10:8, 11:1 |
| 8 | 128 | 8918 | 9:108, 10:19, 11:1 |
| 9 | 256 | 26460 | 10:226, 11:14, 12:16 |
| 11 | 1536 | 209475 | 12:1513, 13:19, 15:4 |
| 13 | 6144 | 1466325 | 14:5680, 15:437, 16:24, 20:3 |
| 16 | 3072 | 2372188 | 17:2942, 18:103, 19:15, 20:12 |
| 17 | 30720 | 22125215 | 18:29880, 19:531, 20:226, 21:83 |
| 19 | 122880 | 154876505 | 20:121548, 21:1332 |

Totals 164994 core vectors, 181090530 group types at the lower-bound candidate, 2855 exceptional core vectors. The 108000 example above is the unique core vector with M=5 and minimum m=10. Compile the certificate with g++ -O3 -std=c++17 and run it with argument 19; use a second argument to print every exceptional vector, or inspect the histograms. This is an exhaustive integer certificate with an analytic reduction, not a stochastic experiment or a claim that the minima increase monotonically in m.

The general mixed-primary optimum beyond these families and threshold range remains open. The primary power exact theorem and its Wieferich extension are separate. No original P3.5 increment; review and priority pending.
