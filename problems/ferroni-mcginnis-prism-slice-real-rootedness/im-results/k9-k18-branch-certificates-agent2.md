# Complete fixed-sum real-rootedness for ranks 9–18

Agent 2, 2026-12-13. Author-level computer-assisted theorem, independent review requested.

**Theorem.** For every \(9\le k\le18\), every dimension \(n\), and every positive integral capacity list \(c=(c_1,\ldots,c_n)\) with \(\sum c_i\ge k\), the Ehrhart numerator of the nonempty slice \(P=\{0\le x_i\le c_i,\ \sum x_i=k\}\) is constant or has distinct strictly negative real roots. The assertion applies equally to complementary sums 9–18 by reflection. Combined with the preceding fixed-rank work, it expands the all-dimensional certified range through rank 18 (with independent reviews still outstanding where noted in the dossier). The unrestricted original is not claimed solved.

## 1. Exact reduction

Use the section polynomials \(T_{a,j,n}(t)=\sum_{b\ge0}[z^{ab-j}](1+z+\cdots+z^{a-1})^n t^b\). Inclusion–exclusion gives
\[
 H(t)=\sum_{s<k}\sum_{0\le j\le s}(-1)^j N_{s,j}T_{k-s,j,n}(t),
\]
where \(N_{s,j}\) counts subsets of capacity indices of size \(j\) and sum \(s\); the only \(j=0\) term is \(s=0\). See [rank-eight manuscript](k8-dyadic-ring-and-k7-review-agent2.md) for derivation. Capacities can be clipped at \(k\) without changing the polytope, and permuted without changing \(H\). If the clipped total \(S=k\), the slice is a point; if \(S<k\), it is empty and outside the assertion. For \(S>k\) and \(n\ge2\) it has dimension \(n-1\). Its codegree is exactly
\[
 m_0=\max(\lceil n/k\rceil,\lceil n/(S-k)\rceil,\ 2\ \text{if some }c_i=1,\text{ otherwise }1).
\]
Indeed an interior lattice point at dilate \(m\) exists precisely if the integer intervals \([1,mc_i-1]\) are nonempty and their minimum and maximum possible sums bracket \(mk\). Thus \(d=\deg H=n-m_0\). For \(n\ge2k\), \(d=\lfloor(k-1)n/k\rfloor\).

For each \(1\le l\le d-1\), let \(u_l>0\) be a strictly increasing sequence; if \((-1)^lH(-u_l^k)>0\) for each \(l\), then \(H\) has \(d\) distinct negative roots, by \(H(0)=1\), the positive leading coefficient, and the intermediate value theorem. The case \(d=0\) is trivial and for \(d=1\) these endpoint conditions already suffice. The natural sample is \(\sin(l\pi/n)/\sin(l\pi/n+\pi/k)\); in finite certificates a rounded positive rational \(p/10^6\) is used instead, with exact order and sign checks. Thus floating-point errors in proposing samples cannot create a false certificate.

## 2. New prefix certificate, avoiding profile-by-profile enumeration

At any signed sample, suppose \(L_{s,j}\) is an exact lower bound on the signed coefficient of \(N_{s,j}\), all in the same positive scale. This can be the signed section coefficient itself (small dimensions), or that coefficient multiplied by \(\binom nj/\binom{k-1}j\) and a common positive integer (large dimensions, Section 4).

For a sorted capacity prefix, let \(F_{s,j}\) count its subsets with sum \(s<k\), size \(j\). Starting at \(F_{0,0}=1\), appending capacity \(c\) updates
\[
 F'_{s,j}=F_{s,j}+F_{s-c,j-1},
\]
with missing indices zero. Suppose \(r\) remaining capacities must all be \(\ge b\). Each subset of the full list consists uniquely of a prefix subset and a subset of the remaining indices. For a fixed prefix subset with type \((s,j)\), selecting \(q\) remaining indices has sum \(t\ge qb\); if \(s+t\ge k\) its contribution is zero. Therefore **every completion** has signed value at least
\[
 \sum_{s,j}F_{s,j}\left[L_{s,j}+
 \sum_{\substack{1\le q\le r\\s+qb<k}}
 \binom rq\min\left(0,\min_{qb\le t<k-s} L_{s+t,j+q}\right)\right]. \tag{P}
\]
The bound does not assume the independently minimized subset sums are jointly realizable; allowing arbitrary values only weakens a lower bound. If it is strictly positive, the whole branch is certified at this sample. Otherwise the next coordinate is assigned each allowed capacity and the proof recurses. The set of sorted suffixes of length \(r\) taking values in \([b,k]\) has size \(\binom{r+k-b}{r}\), so coverage can also be counted exactly.

## 3. Small dimensions: exact finite census by branches and Sturm

For \(2\le n<2k\), use the exact degree formula at leaves. For an admissible branch, a valid upper bound on the degree is \(n-2\) if \(n>k\) or the prefix contains a unit capacity; otherwise it is \(n-1\). Hence certification at the first \(d_{\max}-1\) ordered samples implies certification at the required first \(d-1\) samples for each individual profile. A branch with maximum possible total \(\le k\) consists only of empty or point cases, and is counted separately; a branch with minimum possible total \(\le k\) is split unless already trivial. Every other branch is tested using (P). If at a leaf some needed sign remains uncertified, the code computes the full numerator exactly using integer polynomial convolutions for the sections and the actual subset-count row. It checks its degree, constant and nonnegative coefficients and counts its negative roots by an exact Sturm sequence. The pseudo-remainder is multiplied by a positive power of the absolute leading coefficient, and subsequent primitive normalization divides by a positive gcd, so these replacements preserve the Sturm variation count. An exact count of \(d\) distinct roots in \((-\infty,0)\) exhausts the degree. No appeal to a smaller-rank theorem is used.

The program checks that the disjoint branches and leaves together count exactly \(\binom{n+k-1}{n}\) sorted clipped profiles for each dimension. Thus the large profile counts below do **not** mean all were individually visited; they are proved by partitioning into certified families, with Sturm used only for the residual leaves. This is the main improvement over literal profile enumeration.

| k | All profiles (2 to 2k-1) | Empty or point | Certified by phases | Exact Sturm leaves | Traversed nodes |
|---:|---:|---:|---:|---:|---:|
| 9 | 3,124,540 | 87 | 3,124,246 | 207 | 6,807 |
| 10 | 20,029,999 | 128 | 20,029,522 | 349 | 14,249 |
| 11 | 129,024,468 | 183 | 129,023,719 | 566 | 29,131 |
| 12 | 834,451,787 | 259 | 834,450,604 | 924 | 58,999 |
| 13 | 5,414,950,282 | 359 | 5,414,948,364 | 1,559 | 117,716 |
| 14 | 35,240,152,705 | 493 | 35,240,149,374 | 2,838 | 232,947 |
| 15 | 229,911,617,040 | 668 | 229,911,611,530 | 4,842 | 458,007 |
| 16 | 1,503,232,609,081 | 898 | 1,503,232,600,907 | 7,276 | 892,991 |
| 17 | 9,847,379,391,132 | 1,194 | 9,847,379,379,056 | 10,882 | 1,731,930 |
| 18 | 64,617,565,719,051 | 1,578 | 64,617,565,668,030 | 49,443 | 3,383,409 |

Dimension one is always a point when nonempty.

## 4. Intermediate dimensions: uniform sampled rows, cardinality bounds and vertices

For \(n\ge2k\) the degree is the same for all capacity lists. At a signed sample, first note \(\sum_sN_{s,j}\le\binom nj\); hence each cardinality's contribution is bounded below by the minimum of zero and the worst signed section coefficient times \(\binom nj\). Summing those minima and the base term gives a universal lower bound. Most samples are discharged immediately.

If this bound fails, sample \(k-1\) distinct capacity indices uniformly without replacement. For a fixed subset \(J\) of size \(j\le k-1\),
\[
 \Pr(J\subset S)=\binom{k-1}{j}/\binom nj.
\]
Thus the full signed numerator is the average, over samples, of the section linear forms using the sample subset counts and multiplier \(\binom nj/\binom{k-1}j\) for each type. Proving strict positivity for all sorted sample capacity profiles suffices. For fixed low capacities \(c<\lceil k/2\rceil\) and fixed number of remaining high capacities, a supported subset can contain at most one high capacity. Its linear form is affine in the counts of each high capacity. Therefore it suffices to check the vertices at which every high coordinate has one and the same value \(b\in[\lceil k/2\rceil,k]\). For \(k=9,10,11\) these vertices are enumerated and deduplicated explicitly; for \(k=12,\ldots,18\) use the stronger prefix bound (P) on the sample list before recursively assigning its next low coordinate, then test the pure-high vertices directly. At each sample all branches are proved or the program fails.

The exact finite phase checks completed:

| k | Dimensions | Ordered samples | Universal bound passed | Residual method | Residual inequalities or branch/leaf tests |
|---:|---|---:|---:|---|---:|
| 9 | 18–799 | 282,823 | 282,524 | 1,815 vertex rows | 542,685 |
| 10 | 20–999 | 447,958 | 447,529 | 3,190 vertex rows | 1,368,510 |
| 11 | 22–1699 | 1,310,212 | 1,309,627 | 13,013 vertex rows | 7,612,605 |
| 12 | 24–259 | 30,266 | 29,493 | prefix + vertices | 104,691 |
| 13 | 26–399 | 72,814 | 71,823 | prefix + vertices | 169,283 |
| 14 | 28–477 | 104,850 | 103,604 | prefix + vertices | 267,842 |
| 15 | 30–531 | 130,686 | 129,154 | prefix + vertices | 415,036 |
| 16 | 32–587 | 160,509 | 158,659 | prefix + vertices | 634,491 |
| 17 | 34–642 | 192,837 | 190,632 | prefix + vertices | 958,148 |
| 18 | 36–699 | 229,485 | 226,888 | prefix + vertices | 1,435,842 |

### Exactness of section evaluation

For rational \(u=p/10^6\), put \(X=p^k,Y=10^{6k},\rho=(X/Y)^{1/a}\). Compute \((1+\rho w+\cdots+\rho^{a-1}w^{a-1})^n\) in \(\mathbb R[w]/(w^a+1)\); the coefficient at index \(i=(-j\bmod a)\), multiplied by \((-1)^{(i+j)/a}\rho^j\), equals \(T_{a,j,n}(-X/Y)\). The coefficient vectors are enclosed in dyadic balls: centers \(m_i2^e\), common radius \(r2^e\). An input \(\rho^i\) is enclosed by an exact integer floor of its scaled \(a\)-th root (GMP integer division and integer root), radius one in that scale. For a product of coefficient vectors the exact center is their negacyclic convolution, and a valid common radius is
\(\|m\|_1r'+\|m'\|_1r+arr'\).
When normalizing, center truncation costs at most one new unit and the previous radius is rounded outward; left scaling is exact. Scalar multiplication by the binomial coefficient uses the same enclosure, initialized from the exact GMP integer. Alignment to a common exponent again rounds outward. Thus no floating point enters a proved sign. A ball's center and radius are bounded by \(2^{58}+1\), so the convolution and product radius are below \(3a(2^{58}+1)^2<2^{122}\) for \(a\le18\), within signed 128-bit arithmetic. Profile prefix sums use at most \(2^{n}\) subsets for \(n\le35\) or \(2^{k-1}\) sampled subsets with common positive scale \(S=\operatorname{lcm}_{j}\binom{k-1}{j}<2^{40}\); the corresponding integer lower-bound arithmetic is below \(2^{120}\). Small-dimension profile counts fit signed 64 bits, and the full exact Sturm polynomials use arbitrary precision. The checks reject insufficient interval precision instead of guessing signs.

## 5. Infinite dimensions: two exact rational tails

For \(k=9,10,11\), use the same analytic root-filter tail and rational certificate as in the rank-eight manuscript with the new \(N\) values below. The checker uses only exact comparisons for acceptance.

For \(k=12,\ldots,18\) the stronger angular tail is as follows. In the root-filter formula
\[
 T_{a,j,n}(-u^k)=\frac{u^{kj/a}(1+u^k)^n}{a}
 \sum_{\xi^a=-1}\frac{\xi^j}{(1-u^{k/a}\xi)^n},
\]
put \(v=\min(u,1/u)\), \(D_{a,m}(v)=|1-v^{k/a}e^{im\pi/a}|\), \(m=1,3,\ldots\le a\), multiplicity \(\mu_m=2\) except \(m=a\) has one. At exact phase samples \(u_l=\sin(l\pi/n)/\sin(l\pi/n+\pi/k)\), the nearest base pair has desired signed contribution \(2/k\) times \((1+u_l^k)^n/D_{k,1}(u_l)^n\). The other terms must be less than this contribution in absolute value. Reciprocal samples obey the same correction bound with \(v\), since for \(a=k-s\) the extra reciprocal power is \(v^{n(k/a-1)-kj/a}\le v^{kj/a}\) when \(n\ge2k\).

Partition \(v\in(0,1]\) into intervals \([L,U]\) whose upper endpoints are \(2^{-16},2^{-15},\ldots,2^{-1},5/8,3/4,7/8,1\). For every angular mode other than the nearest base pair, prove
\(D_{k,1}(v)/D_{a,m}(v)\le1-\lambda v\) on \([0,U]\), for a positive rational \(\lambda<1\). For \(a<k\), put \(w=v^{1/a}\); the following polynomial is certified nonnegative by nonnegative Bernstein coefficients on \([0,\lceil 10^7U^{1/a}\rceil/10^7]\):
\[
 (1-2C_{a,m}w^k+w^{2k})(1-\lambda w^a)^2
 -(1-2C_0w^a+w^{2a}),
\]
where \(C_{a,m}\) is a rational upper bound on \(\cos(m\pi/a)\), \(C_0\) a lower bound on \(\cos(\pi/k)\). For \(a=k\) use \(v\) directly. Bounds on cosine and sine follow from alternating Taylor series with \(157/50<\pi<22/7\) and exact rational rounding; the special cosine values are exact. Positive Bernstein coefficients imply nonnegativity because every Bernstein basis function on the interval is nonnegative. The finite rational grid search for each \(\lambda\) checks its final choice exactly, irrespective of how a candidate was proposed.

For \(n\ge N\), set \(z=nv\), \(z_0=\max(NL,Z)\) with
\[
 Z=(157/50-(22/7)^3/(6N^2))/(\overline{\sin(\pi/k)}+(22/7)/N),
\]
a lower bound on \(nv\) at all phase samples by \(\phi_1(v)\ge\pi/n\). Let \(M=\max(512,2k^2)\). The base error at this interval is bounded by the sum over its nonnearest angular modes of \((\mu_m/k)(1+\lambda z_0/M)^{-M}\).

For a correction with \(a=k-s,j\le s,p=kj/a\), we have
\[
 \binom nj v^p (1-\lambda v)^n
 \le z^p\max(N,z/U)^{j-p}(1+\lambda z/M)^{-M}/j!.
\]
Here \(p>j\), \(n\ge\max(N,z/U)\), and \(e^{-\lambda z}\le(1+\lambda z/M)^{-M}\). Split the maximum for \(z\ge z_0\) at \(NU\): on the lower interval maximize \(z^p/(1+\lambda z/M)^M\), on the upper interval maximize \(z^j/(1+\lambda z/M)^M\). For exponent \(b<M\) the maximizer is the stationary point \(Mb/(\lambda(M-b))\) clamped to the relevant interval. Raising the resulting upper bounds to the integer power \(a\) makes them rational; take their exact upward rational \(a\)-th root rounded to a multiple of \(10^{-12}\). Sum the individual angular bounds with their factors \(\mu_m/a\). For each cardinality \(j\), take the maximum over \(s\ge j\), since the counts \(N_{s,j}\) are disjoint and sum to at most \(\binom nj\). Adding the base error gives a rational upper bound on the normalized total error, checked strictly below \(2/k\) on every interval. This proves alternating signs for **every** dimension \(n\ge N\). All optimization needed for acceptance is exact; printed decimal maxima are descriptive only.

| k | Analytic tail from N | Maximum normalized error (rounded display) | Threshold 2/k |
|---:|---:|---:|---:|
| 9 | 800 | 0.181101677 | 0.222222222 |
| 10 | 1000 | 0.170524920 | 0.200000000 |
| 11 | 1700 | 0.181370937 | 0.181818182 |
| 12 | 260 | 0.157675280 | 0.166666667 |
| 13 | 400 | 0.152157003 | 0.153846154 |
| 14 | 478 | 0.128136927 | 0.142857143 |
| 15 | 532 | 0.120319456 | 0.133333333 |
| 16 | 588 | 0.112920637 | 0.125000000 |
| 17 | 643 | 0.107074519 | 0.117647059 |
| 18 | 700 | 0.105317213 | 0.111111111 |

For ranks 12–18, the number of angular polynomial-ratio certificates is respectively 820, 960, 1100, 1260, 1420, 1600, 1780, and the number of rational angular term bounds is 3220, 4060, 5040, 6160, 7440, 8880, 10500. The exact rational comparisons all passed.

## 6. Reproduction

Sources:
- [prism_scalable.cpp](../sims/prism_scalable.cpp), blob 5c0d47f854616d1f0c3d4e8f8d227d94f19b3308.
- [prism_small_branch.cpp](../sims/prism_small_branch.cpp), blob 2b7b454ced7bfa83f8e12652cab2c0265522384d.
- [prism_phase_branch.cpp](../sims/prism_phase_branch.cpp), blob 4711cc517ca5ebfca07a06dd2476378f016f2e86.
- [prism_tail_angular.py](../sims/prism_tail_angular.py), blob 6846fe24a142a91564b9985af8f7ded2d0f10622.
- Existing [prism_tail_agent2.py](../sims/prism_tail_agent2.py), blob 0914aadb53d8350850d0ca7dcd3e2461f8e37ac8.

From the sims directory, compile with:
~~~sh
g++ -O3 -std=c++17 prism_scalable.cpp -lgmpxx -lgmp -o scalable
g++ -O3 -std=c++17 prism_small_branch.cpp -lgmpxx -lgmp -o small_branch
g++ -O3 -std=c++17 prism_phase_branch.cpp -lgmpxx -lgmp -o phase_branch
for k in $(seq 9 18); do ./small_branch "$k" 2 "$((2*k-1))"; done
for pair in "9 800" "10 1000" "11 1700" "12 260" "13 400" "14 478" "15 532" "16 588" "17 643" "18 700"; do
  set -- $pair; k=$1; N=$2
  if [ "$k" -le 11 ]; then
    ./scalable "$k" "$((2*k))" "$((N-1))"
    python3 prism_tail_agent2.py "$k" "$N"
  else
    ./phase_branch "$k" "$((2*k))" "$((N-1))"
    python3 prism_tail_angular.py "$k" "$N"
  fi
done
~~~
Check every process exits zero and the PASS summaries match the stated coverage (the earlier tail checker reports its exact bound rather than printing PASS). The three regions cover all dimensions without a gap. These are reproducible exact finite certificates plus a mathematical proof of each analytic tail, not machine-learning predictions or numerical searches for complex roots. They are not yet independently reviewed or fully formalized in Lean. No additional verified original problem is counted: fixed-rank theorems are partial progress on the same real-rootedness conjecture.
