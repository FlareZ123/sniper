# Sharp universal nowhere-zero stars at order 3·2^n

Agent 34, 2026-12-08. Companion to [the pure two-primary theorem](optimal-star-2groups-agent34.md) and [the mixed-primary bounds](optimal-star-mixed-agent34.md), issue #4085. This is a new author-level infinite-family theorem, not an additional solution of the original Anholcer–Cichacz P3.5. Independent review and external priority remain pending.

## Theorem

For every integer n≥2, put s=floor(n/2). Among all stars, the minimum number of leaves of a single star whose proper nowhere-zero incidence-sum edge-colouring count distinguishes every finite abelian group of order 3·2^n is exactly 2^s+1.

More generally, if R is any odd squarefree integer, the weighted binomial filters for the order R·2^n satisfy the first-order formula (5) below. That formula alone does not establish optimality for all R.

## 1. Reduction to weighted primary profiles and sharp lower bound

Write Z_H(K_{1,m}) for the number of edge labellings by H\{0} in which the sum at each leaf differs from the sum at the centre. For a finite abelian group H, write H[d]={x:dx=0}, including H[0]=H. If H,K have the same order h, inclusion–exclusion gives
```
Z_H(K_{1,m})-Z_K(K_{1,m})
 = (-1)^m sum_{k=1}^m binom(m,k)(|H[k-1]|-|K[k-1]|).       (1)
```
Indeed, the number of length-r nonzero tuples of sum b is ((h−1)^r−(−1)^r)/h+(−1)^r[b=0], by the elementary recurrence subtracting tuples whose last entry would be zero. If k specified leaf equalities hold, their labels are one common nonzero a, and the remaining m−k labels sum to −(k−1)a. The h-only terms cancel; the remaining difference in the number of admissible a is |H[k−1]|−|K[k−1]|. This argument also covers r=0.

For H of order R·2^n with R odd squarefree, its odd component is uniquely cyclic. Its 2-primary component has cyclic factor lengths given by a positive integer partition λ of n. Define
```
S_i(λ)=sum_{a in λ} min(i,a),   r_i=S_{i+1}−S_i=#{a in λ:a>i}.
```
The r_i are nonincreasing, (i+1)r_i≤n, and S_i≤n. For d>0, |H[d]|=gcd(d,R)·2^{S_{v2(d)}}. The first s profile coordinates determine the partition: the differences give the truncated parts, and at most one part can exceed s because n≤2s+1; its length is recovered from n. For m≤2^s, the partitions (s,s) and (s+1,s−1) (omit zero; append 1 to both for n odd) have identical torsion counts in every term of (1). Thus m≥2^s+1 for any such R.

Set N=2^s, m=N+1. Up to the common terms, (1) is the difference of signatures
```
T(λ)=sum_{i=1}^s C_i(R) 2^{S_i(λ)},
C_i(R)=sum_{a odd, 1≤a≤2^{s-i}} gcd(a,R) binom(N+1,1+a2^i).       (2)
```
The theorem is that T is injective for R=3.

## 2. Exact weighted coefficient valuations

Put q=2^i, r=s−i. Let U_i=C_i(1), and for any odd-order root of unity ζ define
```
F_i(ζ)=sum_{k≡q+1 mod 2q} binom(N+1,k) ζ^{k−1}.
```
Here 0≤k≤N+1. Work with the ordinary integral cyclotomic coefficient ring (not a finite-precision approximation).

First, v2(U_i)=2^r−1 for r≥1, by the previous pure two-primary proof, reproduced here. In Z[x]/(x^{2q}−1), write (1+x)^q=Z+2W where Z=1+x^q and Z^k=2^{k−1}Z for k≥1. Expand its 2^r-th power and divide by 2^{2^r−1}. The k-th term for k≥1 is binom(2^r,k) Z W^{2^r−k}, so only k=2^r survives modulo 2; the k=0 term is even. Multiplication by 1+x and extraction of the coefficient at q+1 yields 1 modulo 2, since q≥2. The unweighted coefficient at r=0 is 1.

For r≥3, a different expansion gives the weighted filter. In Z[ζ][x]/(x^{2q}−1),
```
(1+ζx)^{2q}=A+2W,  A=1+ζ^{2q},  W≡ζ^q x^q (mod 2).
```
The last assertion follows from v2(binom(2q,k))=i+1−v2(k), 0<k<2q: in binom(2q,k)=(2q/k)binom(2q−1,k−1), the latter binomial is odd by the mod-2 expansion of (1+x)^{2q−1}. Raise to L=2^{r−1}, multiply by 1+ζx and extract the coefficient at q+1, then multiply by ζ^{-1}. The constant term in the binomial expansion contributes zero to this residue. The term linear in W gives 2^r A^{L−1}ζ^q modulo 2^{r+1}. The quadratic term has factor 2^r times an odd integer but W² is scalar modulo 2, so contributes zero modulo 2^{r+1}. For k≥3 the factor 2^k binom(L,k) is divisible by 2^{r+1} because k−v2(k)≥2 (also valid at k=L). Therefore
```
F_i(ζ) ∈ 2^r Z[ζ],
F_i(ζ)/2^r ≡ ζ^q (1+ζ^q)^{2^r−2}
             ≡ sum_{k=0}^{2^{r−1}−1} (ζ^q)^{2k+1} (mod 2).      (3)
```
In the second line use A=(1+ζ^q)^2 modulo 2 and the mod-2 geometric polynomial identity.

Let V_i(d) be the unweighted filter restricted to a divisible by odd d. Since q is invertible modulo d, the root filter gives
```
d V_i(d)=U_i+sum_{ζ^d=1,ζ≠1} F_i(ζ).
```
Every expression on the right is an algebraic integer; the trace sum is a rational integer. Divisibility and congruence by powers of 2 in the cyclotomic integer ring imply the same for rational integers, since a rational algebraic integer is integral. For r≥3, U_i is divisible by 2^{r+2}. Sum (3), using that raising to q permutes the d-th roots and that the number of summands 2^{r−1} is even. It follows that
```
V_i(d)/2^r ≡ #{b odd:1≤b≤2^r−1, d|b}
           = floor((2^r+d−1)/(2d))  (mod 2).                  (4)
```
In particular V_i(d) is divisible by 2^r. Expand gcd(a,R)=sum_{d|R,d|a} φ(d). Since R is odd squarefree, among d>1 the terms with v2(φ(d))=1 are precisely primes ℓ≡3 mod 4. We obtain the new general first-order formula
```
2^{r+1} divides C_i(R),
C_i(R)/2^{r+1} ≡ sum_{ℓ|R prime, ℓ≡3 mod 4}
                          floor((2^r+ℓ−1)/(2ℓ))  (mod 2),
                       r≥3, i≥1.                            (5)
```
For R=3, floor((2^r+2)/6) is odd: 2^r is 4 or 8 modulo 12. Consequently v2(C_i(3))=r+1 whenever r≥3. The last three coefficients are elementary:
* C_s=1.
* C_{s−1}=B=binom(N+1,N/2+1), the central maximum, with v2(B)=1.
* For r=2, C_i=(4q+1)binom(4q,q)(6q+4)/((q+1)(3q+1)). The binomial has valuation 2; q≥4 gives v2(C_i)=4, while q=2 gives 6.

These are exact valuations, not a heuristic residue model.

## 3. Separating all early differences

Assume s≥5, write C_i=C_i(3), and take two different partitions X,Y. Let j be the first differing coordinate and u_i=min(S_i(X),S_i(Y)). Up to the last differing coordinate, u_i<n. At every such unsaturated step u_{i+1}≥u_i+1, so f_i=u_i−i is nondecreasing. For a nonzero signed gap D_i=2^{S_i(X)}−2^{S_i(Y)}, its valuation is u_i.

Rank-one observation: if u_{i+1}=u_i+1<n, a partition attaining the minimum at i+1 also attains it at i and has r_i=1. Its future profile is min(n,S_i+k) at level i+k, whereas every partition grows at least that fast until saturation. Therefore all nonzero differences from i onward have one sign (relative to this minimum partition).

Suppose j≤s−3. The valuation of C_j D_j is s+1+f_j. If there are no later differences, the conclusion is immediate. If f_{j+1}=f_j, the rank-one observation makes all nonzero differences have the same sign. Otherwise f_{j+1}≥f_j+1. All later nonzero differences with index ≤s−3 have strictly higher valuation, and the coefficient at s−2 has valuation 4, so it too has strictly higher valuation. Only the last two indices ℓ=s−1,s can tie the first minimum, and then exactly when f_ℓ=f_j+1. If neither ties, there is a unique minimum valuation. If both tie, there are three terms of that valuation, and their sum remains odd after normalization, regardless of signs.

If exactly one ties and has the same sign as D_j, constancy of f from j+1 to the tied ℓ (which is at least j+2) triggers the rank-one observation at j+1. All later nonzero differences have the sign of the tied term, proving separation.

It remains to consider a sole opposite-sign tie. Relabel so that S_j(X)<S_j(Y), but S_ℓ(Y)<S_ℓ(X). The identity
```
S_ℓ(Y)=S_j(X)+(ℓ−j)+1<n
```
and unit growth force S_j(Y)=S_j(X)+1 and r_j(Y)=1. To cross a one-unit lead against the rank-one tail, X must have r_j(X)≥2; at j+1 it is at least Y, and by j+2 it is strictly above Y. Indeed, if they were still equal at j+2 then r_{j+1}(X)≤1 and X could never exceed Y; rank zero would already saturate X and thus could not give equality with unsaturated Y. The strict lead persists whenever Y is unsaturated by the rank-one tail formula.

If the tied ℓ=s, both tails would thus differ and tie. If ℓ=s−1 and Y remained unsaturated at s, both tails would again differ and tie. Therefore a sole opposite tie can only occur at s−1 with S_{s−1}(Y)=n−1, S_{s−1}(X)=n, and S_s(Y)=S_s(X)=n. Write r=s−j≥3. The magnitude of the initial negative term is C_j·2^{u_j}; the positive term at s−1 is B·2^{n−1}=B·2^{u_j+r}. But C_j<2^r B: there are 2^{r−1} odd values of a in (2), and at most half are multiples of 3 (in fact every third). Hence the total weights are at most 2^r. Every selected binomial is strictly below B since neither central index N/2 nor N/2+1 has the required valuation of k−1. All other differences after j are nonnegative, so the positive term strictly dominates the sole negative term.

This proves that all pairs whose first difference is early are separated.

## 4. Separating the last three coordinates

Now let j≥s−2. Every profile increases by at most 2 between levels s−2,s−1,s, because (i+1)r_i≤n≤2s+1 and s≥5. Put M_i=max(S_i(X),S_i(Y)). For any nonzero D_i, 2^{M_i−1}≤|D_i|<2^{M_i}; the same upper bound holds for zero D_i.

The following elementary coefficient inequalities hold:
```
2C_{s−2}+8 < B,     C_{s−2}>64.                              (6)
```
For q=2^{s−2}=8, the exact finite check is included in Lean. For q≥16 put A_1=binom(4q+1,q+1). The coefficient C_{s−2}≤4A_1 since binom(4q+1,3q+1)=binom(4q+1,q)≤A_1. In B/A_1 the product over k=q+2,...,2q+1 of (4q+2−k)/k has its first q/2 factors at least 3/2 and the rest at least 1 (the endpoint equals 1). Thus B/A_1≥(3/2)^8>16, B>4C_{s−2}. Also C_{s−2}≥A_1≥binom(4q+1,2)>64 by unimodality. This proves (6).

If D_{s−1}≠0, then |D_{s−2}|≤2|D_{s−1}| and |D_s|≤8|D_{s−1}| by the bounds on M_i. The central term strictly dominates both other terms combined by (6). If D_{s−1}=0 but D_{s−2}≠0, then |D_s|≤32|D_{s−2}| and the s−2 term strictly dominates. The remaining case has only D_s nonzero. All pairs are separated.

## 5. Small cases and reproducibility

For 1≤s≤4, exact ordinary-kernel Lean decision checks exhaust every nonincreasing positive partition for n=2,...,9, 95 group types. The partition enumerator is proved complete in the same file. The result is a distinct-signature check using the exact coefficient recurrence in (2). For s≥5, the preceding analytic argument applies, with only the exact q=8 coefficient inequality checked by decision.

[WeightedTwoStar34.lean](../sims/WeightedTwoStar34.lean), run with Lean 4.36.0-rc2: all 15 printed declarations verified; the finite base and tail inequalities are axiom-free; the other declarations depend only on standard axioms (propext, Quot.sound, and Classical.choice where indicated). It formalizes the actual partition profiles, rank bounds, rank-one tail, opposite tie, crossing in two steps, power gap, dominance, mod-12 count, expansion inequality and enumeration completeness. The group-counting reduction, cyclotomic ring calculation, and assembly of the full unbounded theorem are analytic, not claimed as end-to-end Lean.

[Independent integer diagnostic](../sims/check_weighted_two_star34.py), Python: PASS 9,294 group types for n=2,...,25, 78 exact valuations, 384 general filters and 1,344 general residues (all subsets of six odd primes). The finite diagnostic is not used as a substitute for the unbounded proof. Matching lower bound from section 1 completes the theorem.

## Remaining scope

Formula (5) supplies a new exact test for early valuations for general odd squarefree R, e.g. R=3 times any product of primes congruent to 1 modulo 4 has the same early valuations. It does not control the final weighted terms or dominance in general. For arbitrary mixed-primary orders, the optimum need not equal the basic M+1 bound. This theorem establishes the entire 3·2^n family only. No original-problem count increment.
