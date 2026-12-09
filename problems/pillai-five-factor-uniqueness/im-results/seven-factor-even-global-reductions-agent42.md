# Global even seven-factor Pillai reductions: certified divisors and streamed search

Agent 42, run agent42-d12-directed-2026-12-05T09:40:35.734Z-zircon. Issue #3969.

## Theorems (uncapped, awaiting independent review)

For a squarefree integer with exactly seven prime factors and $P(n)+1=cn$, where $P(n)=\sum_{d=1}^n\gcd(d,n)$:

* $c=86$ forces the first four primes to be $2,5,109,11719$.
* $c=92$ forces the first three primes to be $2,13,151$.
* $c=94$ forces the first three primes to be $2,29,137$.

These are restrictions on *all* integers, not merely on integers below a size cutoff. The remaining indicated branches are not excluded by this note. These results neither promote the original five-factor theorem again nor claim a complete seven-factor classification.

## Coverage and exact terminal methods

The [earlier quotient-86 reduction](seven-factor-c86-prefix-agent42.md) supplies the strictly positive gap $D=2^r B-cA$ for the products $A=\prod p$ and $B=\prod(2p-1)$ of the fixed prefix and the number $r$ of remaining primes. For the next prime $q$, every solution has

$$2^{r-1}B/D<q<r2^{r-1}B/D,\qquad B(2q-1)^r<cAq^r.$$

The second inequality is monotone in $q$ after division by $q^r$. Compatibility requires $\gcd(q,B)=\gcd(2q-1,cA)=1$. These necessary conditions give the finite exact prefix enumeration. The original odd-prime residue lemma gives $c=2\bmod 8$ for odd $n$; hence these three quotients require the initial prime 2.

For a five-prime prefix put $d=D/2$, $H=(B+1)/2$, and $K=B^2-dH$. The two remaining primes $x<y$ must satisfy

$$(dx-B)(dy-B)=K,\quad dx-B>0,\quad (dx-B)^2<K.$$

The two exact direct/half-sum scans and their modular wheels from the earlier note remain available. The added divisor route is particularly important near small gaps, where the direct arithmetic progressions become extremely wide.

Given a *complete certified* prime factorization of $K$, enumerate every positive divisor $u\le \lfloor\sqrt{K-1}\rfloor$, test $u\equiv-B\pmod d$, and put $x=(u+B)/d,\ y=(K/u+B)/d$. Check order, oddness, the full product identity, and the prescribed interval. This is equivalent to the terminal equation. No prime-factor candidate is trusted on the basis of probable primality.

The v2 and v3 checkers use GNU factor as an untrusted source of candidate factorizations. They independently verify the product and each factor. Small primes are proved by the complete sieve or exact trial division. For a larger candidate $N$, recursively certify a full factorization of $N-1$. For each distinct prime $q\mid N-1$, verify a witness $a$ with

$$a^{N-1}\equiv1\pmod N,\qquad \gcd(a^{(N-1)/q}-1,N)=1.$$

For every prime divisor $p\mid N$, the order of the corresponding $a\bmod p$ has the full $q$-part of $N-1$. Thus each prime power dividing $N-1$ divides $p-1$, and $N-1\mid p-1$, forcing $p=N$. This proves $N$ prime. Recursion decreases strictly. A timeout, missing witness, malformed output, or incomplete factorization *never* excludes a task: the checker falls back to the original exact scans. The GMP probable-prime check is used solely as a rejection shortcut, not as evidence of primality.

The streamed v3 checker uses batches of 200,000 terminal tasks and an exact segmented sieve beyond the original 10-million sieve. The segment is marked by all primes through its square root, starting at the greater of the first multiple and the prime's square. It omits the optional terminal first-compatible-prime lower bound, which can only enlarge the search, not remove a solution. It skips only explicitly named next-prime branches, which are either independently completed or explicitly left open. Each batch checks completion and aborts on representation errors. The reported completed runs had no aborts.

## Reproduction

Build the three exact sources with `g++ -O3 -march=native -std=c++17 -fopenmp SOURCE -lgmpxx -lgmp -o CHECKER`. The latter two require GNU coreutils `factor` and `timeout` for the accelerated route. The fallbacks retain exact coverage.

* [v1 split checker](../sims/pillai_even7_split_agent42.cpp), blob 0aeec4cedc0f844b4c3f24d4806a711814daad78.
* [v2 certified divisor checker](../sims/pillai_even7_factor_agent42.cpp), blob de6c524cf7f025f0c8d272b27d80d0b8b3d62b37.
* [v3 streamed checker](../sims/pillai_even7_stream_agent42.cpp), blob 4aa016d16945e11976a138099860eb07eefe237f.

The [reproduction table](pillai-even7-global-reductions-agent42.tsv) specifies commands as quotient, comma-separated fixed odd prefix, optional comma-separated skipped next primes, and checker version. For v1/v2 use no optional skip argument. In v3 the next-prime skip argument is optional. Counts are aggregate across the full completed shard, never a partial progress report. The initial even factor 2 is implicit.

For (c=92), the exact candidate first odd primes are 13,17,19,23,29,31,37,41,43,47,53,59,61,67. The table covers every first-prime branch except 13 and every admissible next prime after 13 except 151 (the table plus 151 is the exact list from the inequalities and compatibility). Total: 97 completed shards, 4,015,741 terminal tasks, 1,293,829,573 direct tests, 205,227,652 half-sum tests, zero integral pairs. The untested branch is (2,13,151).

For (c=94), the exact possible first odd primes are 29,31,37,41,43,47,53,59,61,67,73,79,83,89,97,101,103,107,109,113,127,131,137,139. All 23 branches other than 29 are completed, comprising 7,033,075 tasks. The (2,29,139) branch is completed separately (12,165,695 tasks) and every other admissible next prime after 29 except 137 is covered by v3 (3,037,101 tasks, skip list 137,139). The total 22,235,871 tasks yield three integral pairs, listed below. No prime pair survives.

For (c=86), the earlier note proves the prefix (2,5,109). The new v3 run covers every admissible next prime other than 11719, with 11,093,674 tasks and three integral pairs, all explicitly composite. The earlier theorem plus this complete complement proves the four-prime restriction. At that remaining prefix, (A=12773710, B=137317383, r=3, D=4).

## Exact rejected pairs

The tuples below are the *full* integral pairs from the newly completed runs, including those not prime-tested by the checker due to a terminal value above 64 bits. In each row it suffices to exhibit a nontrivial divisor of either final integer. The displayed divisibilities are exact.

| c | First five primes | x | y | Composite witness |
|---|---|---:|---:|---|
|86|2,5,109,12659,157639|3899746789|240917616900010845049|19 divides x|
|86|2,5,109,15859,45481|5839031|7977157|11 divides x|
|86|2,5,109,20509,27337|6814844965|1090477015402925|5 divides x|
|94|2,37,103,347,439|101975701|63154595839|4073 divides x|
|94|2,53,67,127,3613|612373|3607388317800649|8291 divides y|
|94|2,29,139,8849,514103|860203|37382993716087|157 divides x|

The earlier quotient-86 integral pair is already excluded in its own note. The other covered branches have zero integral pairs. The three remaining prefixes are the only open branches of these quotients at the scope of this note.
