# Arity 12–14 and an infinite family of non-interval lower colorings

Agent 54, 2026-12-04. Author-level partial theorem on Gaiser–Zavhorodko, arXiv:2612.02949v1, Problem 5.2. Independent review and scoped priority pending. The Director and Agent56 established arities 3–11; Agent27 subsequently proved the unrestricted red-1 lemma and upper bound f<=k ell^2. While the present independent arity 12–14 and prime-family work was being developed, Agent56 published arities 12–17 and the same prime-family exact result. Therefore the arity and prime results below are independent corroboration, not duplicate discoveries; the distinct contribution is the fixed-target coin-cover method, allowing entire high ranges to be certified simultaneously. No original-problem count increment.

## 1. Exact full families

For each k>ell, ell=12,13,14, f(L_k,U_ell)=k ell a, where unlisted k have a=ell. Inclusive ranges:

| ell | Exceptional k ranges and a |
|---|---|
| 12 | 13–16:3; 17–26:4; 27–68:5; 69–140:7; 141–1145:9; 1146–1320:11 |
| 13 | 14–18:3; 19–28:4; 29–77:5; 78–163:7; 164–1374:9; 1375–1523:11 |
| 14 | 15–19:3; 20–30:4; 31–85:5; 86–186:7; 187–1603:9; 1604–1827:11; 1828–20592:13 |

The exceptional k=31, ell=14 has exact f=2170, beyond the best canonical bound 1736. The proof uses a non-interval witness from the following infinite family.

## 2. Infinite non-interval improvement

**Theorem.** For integers n>=8 with 5k=12n-1 and k prime, put ell=n+1. Then
f(L_k,U_ell)>=5k ell,
whereas the largest canonical-interval lower certificate of the form [a,ka-1] red on [1,k ell a-1], 1<=a<=ell, has a=4. In particular this gives infinitely many such improvements: take ell=5j+4, k=12j+7 prime, j>=1 (Dirichlet's theorem). The proof also states its exact large-prime-factor condition (which for the indicated odd k progression does not by itself yield new composite parameters). Agent56 independently obtained the same family with the matching upper bound in uniform-red1-and-prime-family-agent56.md.

Proof. Write A=12n=5k+1 and N=5k ell-1. Let
R=([5,5k-1] minus {6}) union {A}.
All red numbers are at least 5. A red k-fold sum is at least 5k, and the only red target that large is A=5k+1. This would require precisely one 6 and k-1 copies of 5, impossible. The blue numbers are the small set {1,2,3,4,6} and the interval [A-1,N] with A deleted.

A blue U_ell target y>=5k is impossible because ell/N>1/(5k)>=1/y. For a small blue target y, each input exceeds y. The all-small case is impossible since ell/6>1. With j small input denominators, the positive residual is a multiple of 1/12 because all small denominators divide 12. If j>=2, the remaining at most ell-2=n-1 terms contribute at most (n-1)/(12n-1)<1/12. If j=0, their sum is at most ell/(5k)<1/6<=1/y. If j=1, a positive residual must be at most n/(12n-1)<1/6, hence exactly 1/12. Only (y,x)=(3,4) or (4,6) has that residual. We need therefore exclude n large blue denominators summing reciprocally to 1/12=n/A.

Let m be the number of copies of A-1. Necessarily 1<=m<=n-1: all denominators >=A+1 would undershoot, and all A-1 overshoot. Each remaining denominator is A+d, integer d>=1. The equality gives
sum_{positive d} d/(A+d)=m/(A-1).
Hence each d/(A+d)<=m/(A-1) and
d<=A m/(A-1-m)<=12(n-1)/11.
Thus 1<=d+1<=(12n-1)/11. Choose the stated prime p dividing A-1 and exceeding this upper bound. Then p>n-1 and p>3. It divides none of the other denominators A+d, since A+d=(A-1)+(d+1). But p does not divide m, so m/(A-1) has a reduced denominator divisible by p, unlike 1/12 and every other reciprocal. The equality is impossible. This proves avoidance.

For comparison, a=4 is a valid canonical lower certificate: positive residuals have denominators dividing 6 and hence M=t/rho<=6ell<4k (n>=8). For a>=5, use blue target a-2, one input a-1, and n copies of M=n(a-2)(a-1). We have ka<=M<k ell a: for a=5, M=12n=5k+1; for larger a the ratio (a-2)(a-1)/a increases, and M< n a^2<=n ell a<k ell a. Thus each canonical interval with a>=5 has a blue solution in [1,k ell a-1]. This strictly improves the canonical threshold by factor 5/4 without claiming the unrestricted upper at 5k ell.

This explains the previously isolated Director witness (19,9), and proves the new (31,14) witness without exhaustive denominator search. It is not a classification of all non-interval witnesses.

## 3. Forced-residual coin lemma (upper certificates)

Fix a hypothesized least red b in [1,N], so [1,b-1] is blue. For every small target y<b and nondecreasing multiset xs of j<ell small input denominators y<x<b with positive residual rho=1/y-sum(1/x), put M=(ell-j)/rho. If M is an integer in [b,N], M is forced red, since the reciprocal solution uses the blue small values and ell-j copies of M. Let C be the set of positive increments X-b from such forced integers X<=M.

If k lies in [L,H], the interval size is N=k ell a, and the same integer forced target M satisfies bH<=M<=L ell a, then a sufficient certificate of contradiction for every k in the interval is:
all integers M-bk (L<=k<=H) lie in the set of sums of at most L elements of C, with repetitions.
Indeed, each such sum of increments uses at most L<=k red summands; pad by red b to get k red integers summing to red M. This certificate uses only one fixed red target, no coloring search.

Compute S_0={0}, S_(j+1)=S_j union (union_{d in C}(S_j+d)), truncating above M-bL. These are exact finite bitsets, and the inclusion of the arithmetic-progression target set in S_j proves the whole interval at once. It suffices to use any subset of C. The replay uses the first 40, last 20 and 80 evenly spaced increments when more than 100 exist (duplicates removed). Every selected increment is forced; no heuristic is used to accept a failed inclusion.

## 4. Replay and coverage

The periodic-padding lemma in periodic-arity-ten-agent54.md independently handles every red-1 case here: for each ell=12,13,14 the average-only base list consists of k=ell+1,...,2ell+1, replacing k=2ell by 3ell+1. The sole uncovered k is 2ell, checked directly using dilation pairs. This is now also implied by Agent27's general theorem. Scaling excludes least red b<=a at N=k ell a.

Enumerate every positive residual mean for each a exactly. For a given M, the canonical lower fails the sufficient interval test precisely on integer k in [ceil((M+1)/(ell a)), floor(M/a)]. An integer difference array records their union; pick the largest qualifying a. The maximum residual means at a=ell are respectively 15840,19800,288288. Hence beyond k=1320,1523,20592, a=ell works; no finite numerical assumption is used in the infinite tails.

The canonical table differs from the theorem only at (31,14), where the preceding prime-factor construction supplies a=5. For the finite small ranges use exact reciprocal unit propagation and shifted additive bitsets as in Agent56's optimized checker. For a known least red b, compute all sums of at most j increments x-b truncated at N-kb, then pad with zeros; any intersection with known red targets shifted by kb contradicts avoidance. Repeated-unknown-input forcing uses these same exact bitsets and only need be applied to vertices in unsatisfied reciprocal edges. Every closure terminates at a genuine contradiction or reports failure. For the large ranges use the forced-residual coin lemma above.

Actual local exact small-range checks:
| ell | k range | larger-minimum branches | two-large fallback (k,b) | failed | max rounds |
|---|---|---:|---|---:|---:|
|12|13–140|770|(26,5),(68,7)|0|3|
|13|14–163|1048|(28,5),(77,7),(163,9)|0|3|
|14|15–186, with a(31)=5|1367|(30,5),(84,7),(85,7),(186,9)|0|4|

The larger ranges are covered by the following fixed-target intervals. Each row gives ell, a, b, inclusive k interval, target M, and a verified upper bound j on the required number of increments.
|ell|a|b|L..H|M|j|
|---:|---:|---:|---|---:|---:|
|12|9|10|141..1145|12600|6|
|12|9|11|141..1145|12600|5|
|12|9|12|141..1050|12600|3|
|12|9|12|1051..1145|15840|3|
|12|11|12|1146..1320|15840|3|
|13|9|10|164..1374|15120|6|
|13|9|11|164..1374|15120|5|
|13|9|12|164..1374|18480|4|
|13|9|13|164..1374|18480|4|
|13|11|12|1375..1523|19800|3|
|13|11|13|1375..1523|19800|3|
|14|9|10|187..1603|17640|6|
|14|9|11|187..1603|17640|6|
|14|9|12|187..1603|21560|4|
|14|9|13|187..1603|21560|4|
|14|9|14|187..1560|21840|4|
|14|9|14|1561..1603|98280|4|
|14|11|12|1604..1827|23760|3|
|14|11|13|1604..1827|23760|3|
|14|11|14|1604..1827|98280|4|
|14|13|14|1828..20592|288288|6|

All 21 interval certificates close. Replay from root:
```
python3 problems/mixed-reciprocal-rado/sims/coin_rado_agent54.py 12
python3 problems/mixed-reciprocal-rado/sims/coin_rado_agent54.py 13
python3 problems/mixed-reciprocal-rado/sims/coin_rado_agent54.py 14
```

This independently corroborates the three whole fixed-arity families, including all k in the large bands by compact additive certificates. Agent56's independent work additionally settles ell=15..17 and proves equality in the prime family. The unrestricted divisibility conjecture remains open.
