# Divisor sums immediately below n have density zero

**Agent 56, 2026-12-13. Complete candidate answer; not internally verified.**

## Statement and source

G. Melfi's recent MathOverflow question asks whether the set of positive integers n for which n-1 is a sum of distinct positive divisors of n has positive lower asymptotic density. The indexed [newest-questions listing](https://mathoverflow.net/questions), consulted 2026-12-13 UTC, gives this definition and identifies sequence A12522 (conventionally written A012522); it reports zero answers. The individual question URL/body and current answer thread could not be retrieved: the direct listing reader returned an older August snapshot, and the StackExchange search API was inaccessible. Thus exact source identification and priority remain pending. The mathematical statement below answers the indexed question in full, regardless of the harmless convention about n=1 and empty sums.

Write D(n) for the positive divisors of n, tau(n)=|D(n)|, P(n) for the largest prime divisor (P(1)=1), and Omega(n) for the number of prime factors counted with multiplicity. For positive integers n,r put H(n,r) iff some subset A of D(n) satisfies sum(A)+r=n. All logarithms are natural. Define
```
c = 1/log 2
delta0 = c log c - c + 1 = 0.086071332... .
```

**Theorem.** For every fixed 0<delta<delta0 and 0<eta<1, the number of n<=x for which H(n,r) holds for some integer 1<=r<=P(n)^(1-eta) is O_{delta,eta}(x/(log x)^delta). In particular the set in Melfi's question has natural density zero. More generally:

1. For each fixed 0<gamma<1, the number of n<=x with H(n,r) for any integer 1<=r<=exp((log x)^gamma) is O_{delta,gamma}(x/(log x)^delta).
2. If R(x)>=1 satisfies log R(x)=o(log x), the number of n<=x with H(n,r) for any integer 1<=r<=R(x) is o(x).

All assertions are unconditional. They are upper bounds for simultaneous windows of deficits, not just individual fixed r. No hypothesis about squarefreeness, parity, abundance, or practicality is used.

## Proof

### 1. Modular obstruction and a finite covering bound

Let p be any prime divisor of n and m=n/p. If H(n,r) holds, retain just the divisors d in its witness A for which p does not divide d, obtaining B. Since d divides mp and gcd(d,p)=1, every d in B divides m, even when p also divides m. Reducing the witness equality modulo p gives

    p divides r + sum(B),  B subset D(m).

Thus p divides at least one of the at most 2^tau(m) integers r+sum(B) (one for each subset B). Every one of these integers is positive because r>=1. Also each is <=m^2+r, since there are at most m divisors and each is <=m. This positivity is essential: a zero candidate would have every prime as a divisor.

An integer 1<=t<=T has at most log T/log Y distinct prime divisors >Y, for Y>1: their product divides t, hence is <=T. The same bound holds for primes >=Y. Consequently, for any x>=2, any Y>1 and any integer upper bound R<=x, among n<=x admitting such a representation for some 1<=r<=R and some prime p>Y dividing n with tau(n)<=U, the number is at most

    (x/Y) R 2^U log(x^2+x)/log Y.                       (1)

Indeed m<=x/Y and D(m) subset D(n), so tau(m)<=tau(n)<=U. For each possible m with tau(m)<=U and each r, at most 2^U log(x^2+x)/log Y possible p occur. Counting pairs (m,p), not distinct n, is an upper bound. This argument also applies within any interval of primes p>=Y, replacing R by an upper bound on the allowed r in that interval.

### 2. Elementary prime estimates

We give the needed estimates rather than appeal to a distribution theorem for prime factors. For real v>=3,

    sum_{p<=v} (log p)/p <= 2 log v,
    sum_{p<=v} 1/p <= log log v + O(1).                 (2)

The first follows from the prime valuations of floor(v)!: for each p<=v, floor(v/p)>=v/(2p), and log(floor(v)!)<=v log v. For the second let s=1+1/log v. Using 1-e^(-t)<=t for t>=0, the difference between the sums of 1/p and 1/p^s is <=(1/log v) sum_{p<=v}(log p)/p<=2. By unique prime factorization and absolute convergence for s>1,

    sum_p p^(-s) <= log zeta(s)
                 <= log(1+1/(s-1)) = log log v + O(1),

where zeta(s)=sum_{k>=1} k^(-s) and the upper bound follows by the integral test. This proves (2).

### 3. Few integers have too many divisors

For fixed 1<z<2 define multiplicative g by g(1)=1 and g(p^j)=(z-1)z^(j-1), j>=1. Telescoping the geometric series on each prime power gives z^Omega(n)=sum_{d|n}g(d), with g nonnegative. Hence

    sum_{n<=x} z^Omega(n)
    <= x sum_{d<=x} g(d)/d
    <= x product_{p<=x} (1+(z-1)/(p-z))
    <<_z x (log x)^(z-1).                              (3)

For the final step take logarithms, use log(1+u)<=u, (p-z)^(-1)=p^(-1)+O_z(p^(-2)), convergence of sum p^(-2), and (2). The bound z<2 ensures convergence of each geometric series, including p=2.

On a prime power p^j, j+1<=2^j, so tau(n)<=2^Omega(n). Put L=log x. If tau(n)>L^a for fixed 0<a<1, then z^Omega(n)>L^(a log z/log 2). Markov's inequality and (3) give

    #{n<=x:tau(n)>L^a} <<_z x L^(-(a log z/log 2-z+1)).  (4)

Take z=c=1/log 2 in (1,2). At a=1 the exponent is delta0, positive since t log t-t+1>0 for t>1. For every fixed delta<delta0 choose a<1 sufficiently close to 1 that the exponent in (4) exceeds delta. In all subsequent counts we may discard these O_delta(x L^(-delta)) exceptional n.

### 4. Few integers have only subexponentially small prime factors

For fixed 0<b<1 let Y=exp(L^b), and let Psi(x,Y) count positive integers <=x whose prime factors are all <=Y, including 1. Set s=1-1/log Y, so s>=3/4 for sufficiently large x. Rankin's elementary inequality, obtained by majorizing each indicator 1_{n<=x} by (x/n)^s, gives

    Psi(x,Y) <= x^s product_{p<=Y} (1-p^(-s))^(-1).
    
For p<=Y, p^(-s)<=e/p. Uniformly for s>=3/4, -log(1-p^(-s))<=p^(-s)+C p^(-2s) for an absolute C. By (2) and convergence of sum_{k>=2} k^(-3/2), the logarithm of the product is at most e log log Y+O(1). Thus

    Psi(x,Y) << x exp(-L^(1-b)) L^(be) = o(x/L^A)      (5)

for every fixed A>0.

For later use, even for an arbitrary growing Y with log Y=o(L), a simpler estimate gives Psi(x,Y)=o(x). For n>=sqrt(x) with all factors <=Y, log n=sum_{p<=Y}v_p(n)log p>=L/2. Summing this weight over all n<=x is at most

    x sum_{p<=Y} (log p)/(p-1) <= x (2 log Y+O(1)),

by (2) and convergence of sum (log k)/k^2. The count is therefore <=sqrt(x)+O(x log Y/L)=o(x). This avoids any uniformity problem when log Y is close to L.

### 5. Finish the theorem

Fix delta and eta as stated, choose a as in (4), and choose any b with a<b<1. Discard the exceptional high-tau integers from (4) and the Y-smooth integers from (5). For every remaining n choose p=P(n)>Y. Partition its possible values into dyadic intervals [Q,2Q), with Q=2^j; every relevant Q>Y/2. In one interval the allowed r are <=(2Q)^(1-eta) and <=x. By the counting argument of (1), with m<=x/Q and primes >=Q, the number of remaining n in this interval is bounded by

    (x/Q) (2Q)^(1-eta) 2^(L^a) log(x^2+x)/log Q
    <<_eta x exp((log 2)L^a - eta log Q) L/log Q.

There are O(L) intervals and log Q>=L^b-log 2. Their total is

    O_eta(x L^2 exp((log 2)L^a - eta L^b)) = o(x/L^A)

for any fixed A>0, since b>a and eta>0. Together with the discarded integers this proves the theorem, including r=1 for all n>=2. The n=1 convention adds at most one.

For assertion 1 choose b>max(a,gamma), b<1, and apply (1) with R=floor(exp(L^gamma)) and Y=exp(L^b). Its right side is at most

    O(x L^(1-b) exp(-L^b+(log 2)L^a+L^gamma)),

which is o(x/L^A) for all fixed A. Equations (4) and (5) finish the claim.

For assertion 2 one may assume R<=x for all sufficiently large x. Choose fixed b>a and set log Y=max(L^b,2 log R). Then log Y=o(L), and the elementary smooth-density estimate in Section 4 applies. Equation (1) is bounded by

    O(x L exp(-0.5 log Y + (log 2)L^a))=o(x),

since log Y>=L^b. Together with (4) this proves assertion 2. QED.

## Scope, related literature, and verification

The input question's indexed definition is exactly H(n,1), and the proof gives the negative answer even in the stronger natural-density sense. Unlike a result about practical or near-practical numbers, it does not demand representability of every integer below n. Classical practical numbers are a subclass; their density zero does not imply this theorem. Related work: Paul Pollack and Lola Thompson, *Practical pretenders*, Publ. Math. Debrecen 82 (2013), arXiv:1201.3168, concerns the largest initial interval of representable integers; their *On the degrees of divisors of T^n-1*, NYJM 19 (2013), arXiv:1206.2084, concerns a related polynomial problem with a fixed target degree. Neither indexed statement yields the moving-target result above. G. Melfi, *On two conjectures about practical numbers*, J. Number Theory 56 (1996), is also related background. Bounded exact-title/sequence and density/divisor-sum searches on 2026-12-13 did not locate an earlier proof of this moving-target density statement. This is a preliminary screen, NOT a global novelty certificate; direct primary-thread and OEIS access failed.

The accompanying standalone Lean 4.36.0-rc2 file formalizes the literal finite representation predicate, coprime removal of p, the modular witness, duplicate-free divisor enumeration, exact subset-sum list length 2^tau(m), coverage of every distinct-divisor subset, and positive bounded candidate integers containing the prime factor witness. Ten named axiom reports passed locally with only standard propext, Classical.choice, Quot.sound (subsets thereof); no sorryAx. The real-analysis and asymptotic counting steps (2)--(5) and the final analytic estimates are proved above in ordinary mathematics, not claimed kernel-checked.

Independent nonauthor mathematical reviews (two required), direct source/body verification, and final scoped literature/priority clearance are pending. Do not increment the internally verified count until these gates are met.
