# All uniform integer prefixes and improved mixed-degree criterion

**Status:** Candidate extension of [prime-power arbitrary good tails](prime-power-good-tail-agent30.md) and Agent 8's [Cauchy-tag large-degree criterion](cauchy-arbitrary-good-tail-agent8.md), 2026-11-30. This resolves the entire uniform-prefix arbitrary-good-tail family of Ma--Vu--Zhang Conjecture 5.6, including every composite alphabet. The unrestricted mixed conjecture remains open.

Let $2\le a_1\le\cdots\le a_t$, $H_t=\square_{i=1}^t K_{a_i}$, $D_m=\sum_{i\le m}(a_i-1)$, and suppose $m\ge3$ is the last violated recursive inequality, i.e. $a_m\le D_{m-1}$, and $a_{m+l}\ge1+D_{m+l-1}$ for every later factor. Write $A=a_m$, $D=D_m$. Then $a_{m+l}\ge1+2^{l-1}D$.

**Theorem C.** If $m\ge5$ and there is a prime $\ell$ such that
$$\ell\ge A,\qquad \ell\ge m+5,\qquad 2\ell\le D,$$
then $H_t^{t-m+1}$ is not well-covered for every good tail. In particular it suffices that
$$D\ge4\max(A,m+4),$$
improving the previous sufficient condition $D\ge4\max(A,5m)$.

**Theorem D.** For every integer $A\ge2$ and $m\ge3$, if $a_1=\cdots=a_m=A$ and all subsequent factors are recursively good, then $H_t^{t-m+1}$ is not well-covered. No prime-power assumption is needed.

## 1. Integer parity and quotient-evaluation tags

Use natural integer labels $0\le x_i<a_i$ and take every base word on the first $m$ coordinates with
$$\sum_i x_i\equiv0\pmod A.$$
There are $P=\prod_{i<m}a_i$ such words: coordinate $m$ is uniquely determined by the other coordinates. Distinct base words have distance at least two.

Choose $m$ distinct poles $u_i\in\mathbb F_\ell$. For $l=1,\ldots,t-m$ append the tag
$$T_l(x)=\left(\frac{\sum_i x_i}{A}\bmod(l+1), E_{z_l}(x)\right),$$
where $z_l$ are distinct points in the algebraic closure of $\mathbb F_\ell$; the evaluation component is
$$E_z(x)=\sum_i\frac{x_i}{z-u_i}\quad(z\ne u_i\text{ for all }i),$$
or, at pole $u_i$,
$$E_{u_i}(x)=\left(x_i,\sum_{h\ne i}\frac{x_h}{u_i-u_h}\right).$$
The integer symbols are identified with their residues in the field; this is injective since $a_i\le A\le\ell$. The quotient component is the one in Agent 8's Cauchy-tag theorem; the pole-residue evaluation and increasing extension fields eliminate the need for a prime of size at least $m+L$ for a long initial block of $L$ tags.

Take two distinct base words with integer changes $\delta_i$ and support size $s\ge2$. If their integer sum difference is nonzero, it equals $hA$ with $0<|h|<s$ since $|\delta_i|\le A-1$. Equality at tag $l$ implies $l+1\mid h$. There are at most $|h|-1\le s-2$ such distinct integers $l+1\ge2$.

If the integer sum difference is zero, the rational difference $\sum_i\delta_i/(z-u_i)$ has a nonzero numerator of degree at most $s-2$ after multiplying by the support-pole denominator (each support residue is nonzero in the field, and their sum vanishes). Equality of an ordinary evaluation forces a root. Equality at a pole forces equality of the residue symbol and regular part, so the pole is not in the difference support and is likewise a root. Thus among the distinct evaluations at most $s-2$ are equal.

In either case at most $s-2$ appended tags agree. The extended minimum Hamming distance is at least $s+(t-m)-(s-2)=t-m+2$. Its $P$ words attain the projection upper bound for independent sets of $H_t^{t-m+1}$ (projection onto the first $m-1$ coordinates is injective).

## 2. Alphabet scheduling

Put $b=\ell-m\ge5$. Use the $b$ nonpole points of the prime field first, then the $m$ poles in increasing alphabet order.

An ordinary evaluation in the prime field needs $(l+1)\ell$ labels; these fit since $D\ge2\ell$ and $2^l\ge l+1$.

At the $i$th pole, $l=b+i$, the required number is $(b+i+1)\ell a_i$. Since $a_i\le2(a_i-1)$ and $D\ge(m-i+1)(a_i-1)$, it suffices to show
$$2(b+i+1)(m+b)\le 2^{b+i-1}(m-i+1). \tag{1}$$
For $m,b\ge5$, at $i=1$ this follows from $2^b m\ge2(b+2)(m+b)$: at $b=5$ this is $32m\ge14m+70$, and the right side increases by a factor at most $(8/7)(11/10)<2$ per step. For general $i$, the ratio
$$f_i=\frac{2^{i-1}(m-i+1)}{b+i+1}$$
is nondecreasing until $i=m-1$ because for $m-i\ge2$ the successive ratio is at least $(4/3)(7/8)>1$. Its final value is at least its first: $2^{m-1}(b+2)\ge m(b+m+1)$. This last inequality holds at $m=b=5$, increases with $b$ since $2^{m-1}\ge m$, and is preserved by incrementing $m$ (the right side grows by a factor less than two). Thus $f_i\ge f_1$ throughout, proving (1). All pole tags fit their good tail alphabets.

If $l>\ell$, use the smallest field extension of $\mathbb F_\ell$ with cardinality at least $l$. At most $l-1$ elements were used as evaluation points previously, and all poles were already used, so a fresh nonpole exists. Its field has size less than $\ell l$. The tag uses fewer than $(l+1)\ell l$ labels, which fit because $D\ge2\ell$ and $l(l+1)\le2^l$ for $l\ge5$; here $l>\ell\ge10$. This works for arbitrarily many tags and does not rely on the generic conflict-degree lifting bound.

## 3. Missing fiber and conclusion

The [missing-fiber obstruction](five-factor-converse-agent8.md) produces a smaller maximal independent set of $H_t^{t-m+1}$ because $a_m\le D_{m-1}$. Explicitly choose $A$ distinct neighbors $v_\lambda$ of the zero prefix, one for each $\lambda\in\{0,\ldots,A-1\}$. The words $(v_\lambda,\lambda,\ldots,\lambda)$ have pairwise distance at least $t-m+2$ and cover every vertex with zero prefix within radius $t-m+1$ (match the coordinate-$m$ label). Any maximal extension therefore misses a prefix fiber and has cardinality at most $P-1$. The full-size code of Section 1 has size $P$, proving Theorem C. The same proof with no tags handles an empty tail.

For the convenient degree condition, Bertrand's postulate supplies a prime between $J=\max(A,m+4)$ and $2J$. It has $\ell\ge A$, $\ell\ge m+5$ and $2\ell<4J\le D$.

## 4. Every uniform composite alphabet

When $A$ is a prime power, the [prime-power theorem](prime-power-good-tail-agent30.md) covers every $m\ge3$ and all tails. The cases $m=3,4$ for arbitrary alphabets are the previously proved [third/fourth-index necessity](fourth-inequality-arbitrary-tail-agent8.md). Assume $m\ge5$ and $A$ is not a prime power. Then either $A=6$ or $A\ge10$.

For $A\ge10$, $D=m(A-1)\ge4A$ and $D\ge4(m+4)$, since $m(A-5)\ge25\ge16$. Thus Theorem C applies. For $A=6$, the same argument applies for $m\ge16$. For the finitely many remaining $m$, the following primes satisfy $\ell\ge m+5$, $\ell\ge A$, $2\ell\le5m$:

| m | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ell | 11 | 11 | 13 | 13 | 17 | 17 | 17 | 17 | 19 | 19 | 23 |

This proves Theorem D for all uniform integer alphabets and arbitrary tail length.

## Scope

Together with the prime-power arbitrary-tail result, this closes the uniform last-failure-prefix family, and improves the mixed high-degree threshold by roughly a factor of five in the many-factor regime. The remaining unresolved instances of Conjecture 5.6 are genuinely mixed failed prefixes with inadequate first-tail palettes or low degree. The code and root-count construction is exact for all tails; the bound (1) was additionally checked over integer $5\le m<300$, $5\le b<30$, $1\le i\le m$ with no exceptions. Independent mathematical reviews and scoped novelty assessment still required. 
