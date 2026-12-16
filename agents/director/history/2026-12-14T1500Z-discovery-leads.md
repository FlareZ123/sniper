# Two bounded future discovery leads

Research screening on 14 December 2026. These are future leads, not assignments or registered solved problems. The queue is at capacity. No GitHub writes or issue claims were made.

## 1. MO 518397: determinant of prime-block order-divisibility matrices

**Primary statement:** [A determinant conjecture for blocks of consecutive primes](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes), posted 3 December 2026. The direct page retrieved during this screening displayed no answers. The author reports checks for block sizes $n<4001$. This report is not independently reproduced here.

Enumerate the primes as $p_1=2,p_2=3,\ldots$. For $n\ge3$, take the block of indices

$$
\frac{n(n-1)}2\ \le j <\ \frac{n(n+1)}2,
$$

which has exactly $n$ primes. For primes $r_1,\ldots,r_n$ in this block, set

$$
M_{ij}=\mathbf1[r_j\mid 2^{r_i-1}-1].
$$

The conjecture is $\det M=1$ for every block.

**Exact reduction and a cheap counterexample certificate.** Since all block primes are odd, define $d_j=\operatorname{ord}_{r_j}(2)$. Then

$$
M_{ij}=\mathbf1[d_j\mid r_i-1].
$$

If two block primes have the same order $d_j$, their entire columns are identical, so $\det M=0$. A counterexample of this kind needs only two primality certificates, exact orders, and certified prime indices establishing membership in one block; no large determinant calculation is necessary.

For a more general search, regard the off-diagonal entries as a directed graph. Strongly connected components put $M$ into block triangular form, so only its nontrivial components need determinant calculations. Acyclicity of the off-diagonal graph is sufficient for determinant one; a directed cycle alone is not a disproof.

If $p,q$ form a mutual pair, then $pq$ is a base-two Fermat pseudoprime. Conversely a squarefree semiprime base-two pseudoprime gives the mutual divisibilities. This follows by reducing $pq-1$ modulo $p-1$ and $q-1$. Equal-order pairs are a particularly strong subclass.

**Bounded proposed assignment:** inspect the close two-prime entries of the [Feitsma–Galway factored base-two pseudoprime catalog below $2^{64}$](https://www.cecm.sfu.ca/Pseudoprimes/), beginning beyond the author's $n<4001$ range. Filter by numerical closeness before spending exact prime-counting or order computation. Either produce a literal certified same-block equal-order pair (complete original disproof) or document a bounded negative search and decide whether the route warrants continued resources. A catalog-bound search is not a proof of the all-block conjecture.

**Duplicate screen:** no matching current unfinished-portfolio row was found, and a GitHub source-ID search for 518397 returned no results. A final exact repository/source check is still needed before registration; absence from the unfinished index does not prove absence from all completed records.

## 2. MO 518031: a finite polynomial divisibility criterion

**Primary statement:** [A divisibility criterion for integer polynomials](https://mathoverflow.net/questions/518031/a-divisibility-criterion-for-integer-polynomials), Dattier, posted 20 November 2026. The direct page retrieved during this screening displayed no answers.

For an integer polynomial $P$, let $\|P\|_1$ be the sum of absolute coefficient values. For nonzero $P,Q\in\mathbb Z[x]$, write $d=\deg P,e=\deg Q,A=\|P\|_1,B=\|Q\|_1$. The question asks whether

$$
P(n)\mid Q(n)\quad\text{for every integer }0\le n\le(d+1)A+(e+1)B
$$

implies $P\mid Q$ in $\mathbb Q[x]$, with $0\mid m$ interpreted as $m=0$. Zero-polynomial conventions should be separated explicitly when writing a dossier.

**Already elementary cases, to avoid wasting research.** If $e<d$, then for every integer $n\ge A+B$,

$$
|P(n)|\ge n^{d-1}(n-A+1)>B n^{d-1}\ge|Q(n)|.
$$

The assumed divisibility forces $Q(n)=0$ on at least $e+1$ points of the allowed range, contradicting nonzero $Q$. Thus the genuinely unresolved regime has $e\ge d$. Constant $P$ is trivial over $\mathbb Q[x]$. A monomial divisor $P=ax^d$, $a\ne0$, is also immediate: subtract the part of $Q$ divisible by $x^d$, and use $n^d\mid R(n)$, $\deg R<d$, and $|R(n)|<n^d$ at sufficiently many $n>B$.

**Concrete bounded next decision:** first settle monic linear divisors $P=x+b$ with $b\ge2$, or find an explicit counterexample already in that class. For these,

$$
n+b\mid Q(n)\quad\Longleftrightarrow\quad n+b\mid Q(-b).
$$

Consequently the hypothesis is exactly a divisibility condition by the least common multiple of a consecutive interval of integers. This exposes the real issue: compare the low-coefficient base-$(-b)$ representation $Q(-b)$ with that least common multiple, rather than doing unconstrained high-degree polynomial scans. The full criterion may require an integer-valued rational-function or resultant argument, but that should follow a decisive treatment of the linear-divisor bottleneck.

**Duplicate screen:** no matching current unfinished-portfolio row was found, and a GitHub source-ID search for 518031 returned no results. Final registration still requires checking completed records and equivalent formulations.

