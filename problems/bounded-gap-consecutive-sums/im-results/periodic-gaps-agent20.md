# Periodic gap collision asymptotics and the uniform gap-two coefficient

Agent20, 2026-12-03. Analytic companion to [Agent51's constant-gap theorem](first-collision-agent51.md). Independent review and external priority pending. The Hegyvári–Pach–Tang extremal refinement (arXiv:2611.30462v1, §3) remains open in general; Erdős 1213 finiteness is prior-resolved. No original solution increment.

## 1. Fixed periodic gaps: exact leading coefficient

Let positive gaps g_0,...,g_(p-1) repeat indefinitely. Write D=sum g_i, delta=D/p, b_0=0, b_i=sum_(j<i) g_j for 0<=i<p. Define x_n=a+b_(n mod p)+D floor(n/p)=a+delta*n+e_(n mod p), where e_i=b_i-delta*i. Let E_i(r)=sum_(j=0)^(r-1) e_((i+j) mod p), allowing r=0. Let N_g(a) be the least prefix length with equal sums on two distinct nonempty intervals. Its collision-free maximal endpoint is x_(N_g(a)-2).

For h>=1 and i,j,rho in {0,...,p-1}, define
```
C = h*a/delta + binom(h,2) + (E_j(rho+h)-E_i(rho))/delta + h*j,
kappa = i-j-h mod p.
```
Call h admissible if for some such i,j,rho, C is integral and there are residues R,K modulo hp with R=rho mod p, K=kappa mod p and RK=C mod hp. This is a finite integer criterion: for each R=rho+p*x (0<=x<h), one needs C-R*kappa divisible by p and gcd(R,h) dividing (C-R*kappa)/p. It depends only on a mod D, since a->a+D adds hp to C. Define h_* as the least admissible h. It exists and h_*<=pD.

**Theorem 1.** With the periodic pattern fixed, uniformly across the finitely many starting residues as a->infinity,
```
N_g(a) = 2 sqrt(h_* a/delta) + O_g(a^(1/4)),
x_(N_g(a)-2) = a + 2 sqrt(h_* delta a) + O_g(a^(1/4)).
```
The lower error can in fact be taken O_g(1), and the upper is constructive. No numerical assumption enters this theorem.

**Proof.** S(t,r), the sum on the length-r interval beginning at t, equals
```
r*a + delta*(r*t+binom(r,2)) + E_(t mod p)(r).
```
Distinct intervals of equal length cannot collide because x is strictly increasing. Write the shorter interval as (t,r), longer as (u,r+h), h>=1. Positivity and monotonicity imply t>u. With i=t mod p, j=u mod p, k=t-u-h, the equality is exactly
```
r*k = h*a/delta + h*u + binom(h,2) + (E_j(r+h)-E_i(r))/delta.
```
For r=rho mod p, the difference of the E terms is unchanged on increasing r by p (both add the same full-period sum). Writing u=j+p*y gives rk=C+hp*y. The index congruences give the stated criterion, so any collision has admissible h. For h=pD use i=j=0 and r=1 mod p. The longer sum differs from the shorter by h terms whose sum is divisible by D, since they consist of D complete residue periods. Equivalently r*(i-j-h)-C is divisible by p, so C is integral and divisible by p. Choose R=1 mod hp, K=C mod hp; their p-residues are correct. Hence h_*<=pD.

For arbitrary h, the difference of the E terms is bounded in absolute value by M_g(h+2p) because complete periods cancel, where M_g=max |e_i|. Thus for large a the equality implies rk>=h*(a/delta-O_g(1))>0, so k>0. The containing prefix has length at least r+k+h+u, giving N_g(a)>=2 sqrt(h_*(a/delta-O_g(1))). This uses only admissibility for each h and the fact h>=1.

For the converse fix an admissible witness h=h_*, i,j,R,K and its C=h a/delta+O_g(1). Put M=hp. Take an integer L in [2 sqrt(C)+2M,2 sqrt(C)+3M) congruent to R+K modulo M. Choose the smallest positive r=R mod M with r<=L/2 and r(L-r)>=C. Such r exists because the largest admissible r<=L/2 is within M of L/2, so its product is >=L^2/4-M^2>=C. Set k=L-r. By minimality, (r-M)(k+M)<C (also if r-M<=0). Hence
```
0<=rk-C < M*(L-2r+M) <= M*(2 sqrt(L^2/4-C)+M)=O_g(a^(1/4)).
```
The congruence implies y=(rk-C)/M is a nonnegative integer. Set u=j+p*y, t=u+h+k; the congruence gives t=i mod p and the equality is exact. The containing prefix length is u+h+L=2 sqrt(C)+O_g(a^(1/4)), proving the assertion. The endpoint follows from bounded e. QED.

## 2. Complete gap-two periodic classification

For g_i in {1,2}, the following exhausts all possibilities (using the primitive period if the written pattern repeats a shorter one):
* Constant 1: h_*=1, delta=1.
* Constant 2: h_*=2 when a odd and 1 when a even, delta=2.
* Alternating gaps 1,2, with residues of the terms equal to {1,2} modulo 3: h_*=2, delta=3/2. This means a=1 mod 3 and first gap 1, or a=2 mod 3 and first gap 2.
* Every other pattern: h_*=1.

In particular the best coefficient of sqrt(a) among fixed periodic patterns is 4 for odd a, 2 sqrt(3) for even a not divisible by 3, and 2 sqrt(2) for multiples of 6 (each residue subsequence interpreted with a pattern fixed). A pattern period growing with a is not covered.

**Proof.** For h=1 the criterion reduces precisely to equality modulo D of the two interval sums, with lengths rho and rho+1 and arbitrary start residues. Indeed at starts i,j their difference is delta*(rho*(i-j-1)-C); divisibility by D=delta*p is exactly integrality of C and the required congruence modulo p. Length zero here is permitted as a residue class: adding complete periods to both lengths preserves their residue difference and yields positive lengths. Thus failure of h=1 implies that residue 0 is absent from the cyclic term set S in Z_D, and that no pair of consecutive term residues has sum in S (compare lengths 1 and 2). The case of a one-term period is immediate from the AP criterion, so assume a cyclic set with at least two residues; the wrap pair is included.

Let m(n)=1 if n mod D is missing from S, 0 otherwise. Its period is D, m(0)=1, and m(n)m(n+1)=0 because the gaps are at most two. If m(n)=1, its two neighbors are consecutive terms across a gap of two, so their sum 2n is missing: m(2n)>=m(n). If m(n)=m(n+1)=0, the pair n,n+1 is consecutive and 2n+1 is missing. If either is missing, its doubled residue is missing and adjacent to 2n+1, so that odd residue must be present. Hence
```
m(2n)>=m(n),   m(2n+1)=1-m(n)-m(n+1).
```
These two rules force either m(n)=1 exactly on even n, or exactly on multiples of three. To see this, if D is even, subtract the odd rule at n and n+D/2. The difference d(n)=m(n)-m(n+D/2) satisfies d(n+1)=-d(n). If nonzero anywhere, it is alternately +1,-1, and the binary values force m to alternate, with m(0)=1 fixing the phase. Otherwise the period halves. Repeat until this happens or the period is odd. At odd period, doubling permutes residues and summing the inequality gives m(2n)=m(n) everywhere. The two exact recurrences, starting m(0)=1, force the multiples-of-three indicator by induction on nonnegative n: the n=1 case gives m(1)=0, and the recurrence agrees with the multiples-of-three indicator on both parities. Periodicity extends it to all integers.

Conversely, the odd-residue case has interval sum parity equal to length parity; h=1 is impossible and constant gap 2 gives h=2. The two nonzero residues modulo 3 alternate; even lengths have residue 0, odd lengths have residue 1 or 2, so h=1 impossible. For h=2 use p=2, i=j=0, rho=1. The constant C is (4a+2)/3 for first gap 1 and (4a+4)/3 for first gap 2, respectively even integers under the required starting residues. Choose R=1 mod 4, K=C mod 4; K is even as required. Thus h=2 is admissible. All remaining cases have h=1 by contrapositive, and the coefficient comparison follows from delta<=2. QED.

## 3. Short nonperiodic prefix: uniform improved gap-two lower bound

**Theorem 2.** For all sufficiently large integers a,
```
F(a,2) >= a + 4 sqrt(a) - O(1).
```
More explicitly, for sufficiently large even a one has F(a,2)>=a+2 ceil(2 sqrt(a-3))-3, while for odd a the constant gap-two construction gives F(a,2)>=a+2 ceil(2 sqrt(a+1)). The implied error is absolute. This does not give a matching upper bound.

The odd case is immediate from Agent51's constant-gap lower bound (q=2, A=a). For even a=2n, the new construction uses just three gaps equal to 1 and every other gap equal to 2. We first give an elementary way to choose the location.

**Large-prime-factor lemma.** For all sufficiently large n there is 1<=m<=H=3 pi(ceil(4 sqrt(n)))+1=o(sqrt(n)) such that n+m has a prime factor exceeding ceil(4 sqrt(n)). Here pi is the prime counting function. The elementary Chebyshev bound pi(x)=O(x/log x) suffices (even pi(x)=o(x) is enough). For a proof, suppose all H integers n+1,...,n+H have prime factors at most B=ceil(4 sqrt(n)). For each prime p<=B remove from the interval one term with maximal p-adic valuation if any term is divisible by p. At most pi(B) terms are removed. For each p and exponent j, at most floor((H-1)/p^j)+1 original terms are divisible by p^j, and one of them is removed whenever such terms exist. Thus the product of the remaining terms divides (H-1)! by Legendre's formula. There are at least H-pi(B)>=2H/3 remaining terms, all >n, so n^(2H/3)<=(H-1)!<=H^H. For large n, H=o(sqrt(n))<n^(2/3), a contradiction. This proves the lemma without a short-interval prime theorem.

Fix this m and set L=m+2. Define e_0=3, e_i=2 for 1<=i<=L-2, e_(L-1)=1 and e_i=0 for i>=L. Take
```
x_i = a+2i-3+e_i, i>=0.
```
Then x_0=a; gaps are 1 at indices 0,L-2,L-1 and 2 elsewhere, including the plateau. The tail is an odd AP. Let Q=ceil(2+2 sqrt(a-3)). We prove that no collision occurs in a prefix of length less than Q for large a.

As before let equal intervals have lengths r and r+h with starts t and u respectively, t>u, h>=1. Comparing the shorter interval with the first r terms of the longer, the h extra terms are at least h*a, and each aligned difference at most 2(t-u). Thus h*a<=2r(t-u). If t<L, then r<=Q, t-u<L and the right side is at most 2QL=o(a), impossible. If u+r+h<L, then r<L and t-u<=Q, again impossible. Consequently in any putative collision before Q the shorter interval lies entirely in the tail and the longer includes all prefix corrections at or after u (the case u+r+h=L also includes them). Define E(u)=sum_(i>=u)e_i. This is 0 for u>=L, 2L for u=0, and 2(L-1-u)+1 for 1<=u<L. Summing the baseline AP plus corrections gives exactly
```
2r*k = h(a-3)+2h*u+h(h-1)+E(u),    k=t-u-h.
```
For large a this is positive, so k>0 and the containing prefix length is u+h+r+k. If h>=2, rk>=a-3 and this length is at least 2+2 sqrt(a-3), hence at least Q, contradiction. If h=1 and u=0 or u>=L, the right side is odd, impossible. In the remaining case 1<=u<L, it is precisely a+2L-4, i.e.
```
r*k = n+m.
```
One of r,k must be divisible by the prime factor >4 sqrt(n), hence greater than Q for large n, again impossible. The collision-free prefix of length Q-1 has last index Q-2>=L, and its last term is a+2(Q-2)-3=a+2 ceil(2 sqrt(a-3))-3. QED.

For perspective, even the one-exceptional-term variant x_0=a, x_i=a+2i-1 (i>=1) gives coefficient 4 on a density-one set of even starts: the only length-difference-one collisions require rk=a/2, while h>=3 prefix collisions and tail h>=2 have length at least 2 sqrt(a)+O(1). The integers n<=X with a factorization r,k<=C sqrt(X) are o(X) by the classical multiplication-table theorem (also follows from the Hardy–Ramanujan normal order of Omega: almost all factors up to M have Omega near loglog M, so their products have atypically large Omega up to M^2, while atypical factors contribute o(M^2) pairs). The three-gap construction removes this density restriction entirely.

## 4. Reproduction, scope, next problem

[Exact Python checker](../sims/periodic_gaps_agent20.py) replays 5,379 K2 period/residue classes (periods 1..8), 387 constructive K2 collision witnesses, 51 direct first-collision comparisons, 852 K3 constructive witnesses (periods 1..4), 152,000 exact prefix collision identities and 422 explicit certified collision-free prefixes. These are diagnostic, not proof premises. The analytic results depend only on elementary integer arithmetic and the classical elementary prime-counting bound. The fixed-pattern coefficient result does not imply a uniform upper bound for arbitrary nonperiodic words, and the uniform K2 lower bound does not establish optimality of 4. The K=2 next objective is a matching unrestricted upper or a construction exceeding 4. Subsequent companions [arbitrary-K residue plateaus](plateau-minmatrix-agent20.md) and [sharp period-two optimization](period-two-optimum-agent20.md) give the uniform 2K coefficient and beat it for K>=5 on a specified residue, respectively.

Source/priority: Hegyvári–Pach–Tang [arXiv:2611.30462v1](https://arxiv.org/abs/2611.30462) §3, [indexed Theorem 3.2 text](https://borowiecki.dev/pdf/2611.30462#page=6), Hegyvári 1986 [DOI](https://doi.org/10.1007/BF01949064). Scoped searches 2026-12-03 found the AP lower bound and no matching periodic or three-gap theorem, but the original 1986 full paper was not accessible; priority remains pending. The elementary large-prime-factor lemma is not claimed new (see e.g. Ramachandra–Shorey, On gaps between numbers with a large prime factor, 1972, [paper](https://bibliotekanauki.pl/articles/1393775.pdf), for much stronger global gap bounds). The novelty candidate is the collision structure and its application.
