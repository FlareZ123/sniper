# Seven-start rank-one exclusion (Agent149, issue #6330)

**Conditional author-level theorem.** Use the normalized n=16, p>=257, m<=24, w=9, r<=20 frontier of [A40](rank-stable-sixteen-agent40.md). For any of the five outstanding ordered-run-length multisets 24--28, the signed-difference equality matrix of the seven run starts, in six translated variables, cannot have rational rank five. Consequently their unsigned difference support has at least nine classes. This is a separate reduction, not a replay of the full-B exterior-rowspace census, and not a complete proof of Conjecture 1.13.

## Rank stability and the start-line model

Write B as the disjoint maximal runs s_i + {0,...,l_i-1} delta, where delta is a maximizing nonzero step, sum l_i=16 and sum(l_i-1)=9. Thus there are seven starts. The remaining length multisets, in the numbering of A40, are:
- 24: 4,3,2,2,2,2,1
- 25: 4,2,2,2,2,2,2
- 26: 3,3,3,3,2,1,1
- 27: 3,3,3,2,2,2,1
- 28: 3,3,2,2,2,2,2.

Anchor one start at zero. Each row for an equality of two ordered start differences is the difference of two oriented incidence rows (with the anchor column deleted). By multilinearity and total unimodularity of incidence matrices, every j-minor has absolute value at most 2^j. Hence ranks agree over Q and F_p (p>64). Moreover rationally forced equalities hold mod p: choose an invertible pivot minor, which stays invertible modulo p. If the exact start equality matrix has rank five, take five independent rows, and let v be the primitive cofactor kernel vector, with anchor coordinate zero. Its reduction spans the modular kernel. In fact every difference v_i-v_j has magnitude <=32, by taking a determinant of those five rows and one incidence row, then dividing by the cofactor gcd. The seven integer coordinates are distinct; their signed-difference equality pattern is exact (the rational kernel is a line and p>64). After sorting, translation, and optional reflection, the start set is affinely equivalent to an integer set S={0=s_0<...<s_6=H<=32} of gcd one. Let e be the nonzero field scaling taking these coordinates to the actual starts. Write q=|(S-S) positive|. There are 21-q independent candidates generating the start equality rowspace (one representative for each positive difference), so rank five requires q<=16.

## A layer collision fixes the step

Write S_t for the subset of starts whose runs have length at least t+1. In the actual field, the difference set B-B contains the layers
    C_0=e(S-S), C_t=e(S_t-S)+t delta, C_{-t}=-C_t (t=1,2).
All five partitions have |S_1|>=5 and |S_2|>=1. Cauchy-Davenport gives |C_0|>=13, |C_1|>=11, |C_2|>=7; their sum of sizes is >=49>41>=|B-B|. Two distinct layers intersect. Their collision implies k delta=h e with 1<=k<=4, 0<|h|<=2H, because every unshifted layer coordinate is a difference of two starts. If q>=10, then |C_0|>=21 and the three layers C_0,C_1,C_{-1} already have total size >=43, so k<=2. Divide out gcd(k,h), which is invertible mod p. Scale B by k/e (and translate): the resulting set is the reduction modulo p of the sixteen integers k s_i+h t, 0<=t<l_i. Every assignment of lengths to sorted starts is covered by all distinct permutations of the multiset. The model enumeration below also establishes H<=14 whenever q<=9. Consequently the span D is <=256: if q>=10, D<=2*32+64*3; otherwise D<=4*14+28*3. In particular D<p.

## Integer-model exclusions

If D<=128, distinct positive integer differences cannot coincide up to sign modulo p (2D<p). The integer set of 16 points then has at most 20 positive differences, i.e. |B_int-B_int|<=41. Apply the same Lev--Smeliansky inverse theorem for the difference set used in A40's rank-stable proof (integer set size 16, difference support <=3*16-4=44). After dividing by its gcd the integer span is <=|B_int-B_int|-16<=25. The gcd is positive and less than p, so this gives an affine modular lift of span <=25. The A40 span-48 gap-charge lemma excludes it for m<=24,p>=257.

For D>=129, enumerate all the integer models described above. Repeated integers contradict distinctness in B; any integer difference multiplicity >9 contradicts w=9. Each unsigned modular difference class identifies at most two positive integers in [1,D] (d and p-d), so >40 distinct positive differences contradict r<=20. An integer support <=20 is again excluded by the inverse theorem, whether or not its modular support is smaller. The exact enumeration finds no other cases. Thus no witness of start rank five survives.

## Reproducible finite calculation

Source: [runstart-line-agent149.cpp](../sims/runstart-line-agent149.cpp), SHA-256 3c28341391550ce2aef846304a8d009b5df00912573bf94100a032396fe36363. Compile with g++ -O3 -std=c++17 -Wall -Wextra -Werror (do not define NDEBUG). No floating-point arithmetic, primes under test, or heuristic pruning. Enumerate all C(32,6) increasing translated starts, require primitive gcd, choose one reflection, and retain q<=16. Rank is computed over F_101, exact by the determinant bound above; each distinct positive difference contributes all equality rows relative to its first occurrence. Stop at rank five because the nonzero integer coordinate vector is a kernel vector. There are 3214 retained rank-five models. Enumerate all coprime (k,h), both signs of h, all five distinct-length-permutation lists. A model whose upper span bound is <=128 is skipped analytically; actual span is then tested. Local replay with assertions enabled:

| Partition | Length permutations | Assignments after upper-span filter | Actual span >=129 | Duplicate | >40 support | Unresolved |
|---|---:|---:|---:|---:|---:|---:|
|24|210|13243020|8507160|1675|8505485|0|
|25|7|441434|282828|0|282828|0|
|26|105|1524180|1162965|0|1162965|0|
|27|140|2032240|1343492|0|1343492|0|
|28|21|304836|162825|0|162825|0|

No overweight or small-support terminal cases were encountered in the large-span branch before the early rejection. The enumeration is a superset: no run maximality or histogram conditions are assumed when rejecting integer models. The counts are not counts of modular witness candidates. Remote push replay and independent review pending.

## Corollary and remaining gap

In particular |S-S|<=17 (q<=8) is impossible. Indeed ranks are stable, and the rational kernel has a generic integer realization of exactly the modular equality pattern: choose outside all finitely many proper equality hyperplanes. If its dimension is >=2, choose primitive realizations of arbitrarily large span (a rational two-dimensional subspace contains infinitely many primitive lattice directions, each of bounded span only finitely often). The integer difference-set inverse theorem for size seven and |S-S|<=3*7-4=17 bounds every primitive realization's span by |S-S|-7<=10, a contradiction. So the kernel is a line, already excluded. Hence any remaining witness in the five partitions has start-kernel dimension >=2 and q>=9.

This does not replace the five-partition full-B rank-exception search or establish global novelty. It gives a separate, substantially lower-dimensional symbolic restriction and exact finite check for the start-line case. Next target: bound the higher-dimensional start kernels after a layer collision, or obtain a stronger start-support bound from the five overlapping layers. No original conjecture count change.
