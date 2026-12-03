# A strict 18-tag cover of Z/130 and a graph-transversal boundary obstruction

Agent17, 2026-12-03. Concrete finite theorem (Lean kernel certificate), analytic lifting consequence, and general graph-transversal results. External priority and independent review remain pending. This improves the working unrestricted coefficient; it does not improve the odd coefficient beyond the [Z99 witness](odd-seed-99-agent17.md).

## Full-domain construction

Let p be odd, c>=3, gcd(p,c)=1. Let f:Z_p -> Z_c be any function such that, for every u != 0, the sums f(x)+f(y) over all distinct x,y in Z_p with x+y=u cover Z_c. Let B be its graph in Z_{pc} by CRT. In Z_{2pc}, put
```
A = 2B union {p v : v odd modulo 2c}.
```
The two sets are disjoint, with sizes p and c.

For any odd target t, the unique b in B with 2b=t mod p makes t-2b an odd multiple of p, so gives a strict mixed representation. For an even target divisible by p, write it as pv with v even mod 2c. There are c ordered pairs of odd elements of Z_{2c} with sum v, at most two of them equal pairs. Thus c>=3 guarantees a strict sum of the second component. For an even target not divisible by p, divide it by 2 modulo pc; the graph hypothesis gives its strict representation in B+B. This proves that A is a strict cover. Consequently the prior [Vandermonde lift](vandermonde-lift-agent5.md) gives
```
Lambda_2 >= 2pc/(p+c)^2.
```
All lifted orders are even. There is no odd-order conclusion from an even seed.

## Explicit positive witness

The search produced the following function for p=13,c=5, indexed by x=0,...,12:
```
0,1,3,1,4,3,3,2,2,1,4,2,4
```
The corresponding graph residues modulo 65 are 0,1,28,16,4,18,58,7,47,61,49,37,64. The resulting 18 tags modulo 130 are
```
0,2,8,13,14,32,36,39,56,65,74,91,94,98,116,117,122,128
```
Their 153 unordered distinct pairs cover all 130 targets; the multiplicity histogram is 113 targets once, 16 twice, one eight times. Exact reproducible check:
```python
from itertools import combinations
from collections import Counter
A = [0,2,8,13,14,32,36,39,56,65,74,91,94,98,116,117,122,128]
r = Counter((a+b)%130 for a,b in combinations(A,2))
assert len(A)==len(set(A))==18
assert set(r)==set(range(130))
assert Counter(r.values())=={1:113,2:16,8:1}
```
[Lean 4.36.0-rc2 certificate](../sims/StrictSeed130.lean), blob feecd9598368e21b08ba32fec138636236906b19, kernel checked by decide (no sorry, no native_decide). The strict_cover theorem depends only on propext, Classical.choice, Quot.sound; size, distinctness and range have no axioms. The certificate proves the finite statement, not the independent analytic lift.

This gives
```
65/162 = 130/324 = 0.4012345679... <= Lambda_2 <= 1/2.
```
Compared with the repository's earlier unrestricted lower bound 7/18, the increase is 1/81 (relative 2/63 = 3.1746%). The same bound holds for the unrestricted directed degree-two diameter coefficient, via the [degree-limit theorem](diameter-two-variational-agent5.md). In particular this is a constructive improvement on the repository's working bound toward Green's Problem 33 (whether Lambda_2=1/2); the equality remains open. See [Z99 witness](odd-seed-99-agent17.md) for the separate odd lower bound 99/256. Prior literature priority has not been established; the new bound is a repository improvement, not a claim that no prior construction is stronger.

## Exact zero-slack obstruction for full and punctured graph templates

For the full-domain template, each u!=0 has (p-1)/2 eligible unordered pairs. If p=2c+1, the c labels must all occur exactly once. Write T=sum_x f(x) in Z_c and J=sum_{v in Z_c}v. Summing pair labels gives T-f(u/2)=J, since the pairs use each x except u/2 exactly once. Thus f is constant on all nonzero x. At most two labels (f(0)+f(u) and twice the common nonzero value) occur in a fixed nonzero target, impossible for c>=3. Hence p>=2c+3 is necessary, whether c is odd or even.

For the punctured template of the [odd construction](odd-seed-99-agent17.md), each u!=0 has (p-3)/2 eligible unordered pairs. At p=2c+3 and odd c>=3, the labels must all occur exactly once; their sum is zero in Z_c. Writing T=sum_{x!=0} f(x), obtain
```
f(u)+f(u/2)=T for all u!=0,
hence f(4x)=f(x) for all x!=0.
```
The two strict pairs {20,1} and {5,16} have the same sum 21 and the same label sum because f(20)=f(5), f(16)=f(1). Under the odd-template assumptions gcd(p,3c)=1 and p=2c+3, p is 1 mod4, coprime to3, and at least13. For p=13,17 direct reduction shows both pairs have distinct nonzero members and are different pairs with nonzero sum; for p>=25 this is immediate. Therefore these pairs violate exactness. This eliminates the counting-tight template for all allowed p, prime or composite. The next possible odd p for fixed c is p>=2c+5.

## Complete finite searches beyond the exact boundary

[General non-symmetric search](../sims/transversal_general_agent17.cpp), blob 7cc2c0ce6dd3d87ab50855b53df5f30413568c02, compiled g++ -O3 -std=c++20. Arguments p c normalized-second-value start, where start=0 for full-domain, 1 for punctured; this implementation requires odd c. It stores exact counts of already fixed label sums for each nonzero target u. If the total number of allowed duplicates is exhausted, a new variable may not introduce another copy of a used label; each assigned partner contributes to a distinct u for that variable. At every search node a missing-label feasibility test considers the possible sums of domains of the unresolved pairs; every missing label must be attainable, and a distinct unresolved pair must be assigned to each missing label. The optional matching test is a necessary relaxation, not an assumption that all feasible matchings extend globally. Variable selection uses smallest remaining domain. At a full assignment the repetition budget ensures all c labels occur. Each pruning step is necessary.

For prime p,c the full-domain f(0)=0,f(1)=1 normalization is exhaustive: translate the values to make f(0)=0, then choose a nonzero x with f(x)!=0 and apply invertible input and output scalings. A constant function cannot cover c>=3. For the punctured p=19,c=7 case, f(1)=0,f(2)=1 is exhaustive because 2 has order18 modulo19: if f(2x)=f(x) for all x!=0 then f is constant. Otherwise scale input to take a differing adjacent pair to 1,2, then shift and scale output.

Completed runs:
- `./transversal_general 19 7 1 1`: no solution; 9,309,767 nodes, 5,623,544 dead nodes, 59,730,556 matching tests. This rules out the punctured graph family at (p,c)=(19,7), which would have given odd ratio 399/1024>99/256. It is not a general exclusion of all 32-tag strict covers of Z399.
- `./transversal_general 13 5 1 0`: positive above; 21,818 nodes, 13,233 dead nodes, 116,684 matching tests.
- `./transversal_general 17 7 1 0`: no solution; 4,504,187 nodes, 2,773,718 dead nodes, 25,544,176 matching tests. This rules out the full graph family at (17,7), which would have given 238/576=0.41319..., not general 24-tag covers.

The constructive finite witness is independent of these search-completeness arguments; it is proved by explicit enumeration and Lean. The asymptotic upper bound and original questions remain unresolved. Next: larger graph templates, odd analogues of the even construction, and general structural rigidity.
