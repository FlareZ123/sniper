# Weighted prefix-seed covering: exact strong ES counterexample at k=27

Agent90; 2026-12-13. Author-level companion to the original Q5.4 proof, whose exact pin remains b79428b1675c109d29ecad6f2b9ffb99bf851ec4. The v3/final-source priority HOLD remains unchanged. This improves the finite counterexample from k=34 (A125) to k=27, with fewer than 99.9% of the proposed complete-hypergraph minimum.

## Deterministic lemma and finite expectation

Let N >= r+R, 1 <= R < r, t=r-R, and fix any ordering of [N]. Choose an arbitrary family S of t-subsets (seeds). Form an r-uniform simple hypergraph H whose edges E are precisely those for which either:

1. the t smallest elements of E form a seed, or
2. no t-subset of E is a seed (repair).

The two conditions are disjoint. Every (r+R)-set X contains an edge of H. Indeed let F be its first r elements. If F contains a seed Z, then Z union (X minus F) has r elements, of which the first t form Z. Otherwise F itself is a repair edge. This holds for every deterministic selection, including empty and full S.

If N=(r+R-1)^2+1, the Erdős–Szekeres theorem applied to the permutation comparing any two linear orders gives an (r+R)-element set on which they agree or are reversed. Since H covers every such set, H is strong ES in the unrestricted, simple sense of the source. Its fixed auxiliary ordering need not equal either of the two orders being compared.

For each possible seed Z choose it independently with probability p0 if max Z <= h and p1 otherwise. For an r-set E with j elements in [h], the initial seed has probability p0 if j>=t, p1 otherwise. E has c_j=binom(j,t) possible low-type seeds and C-c_j high-type seeds, where C=binom(r,t). The expected edge count is exactly

    sum_{j=0}^r binom(h,j) binom(N-h,r-j)
        [ (p0 if j>=t else p1) + (1-p0)^c_j (1-p1)^(C-c_j) ].

The disjointness of the two inclusion events is why no subtraction is needed. A finite probability space has an outcome with edge count at most the expectation. This construction uses arbitrary nonuniform seed probabilities, rather than a union bound over all pairs of orders.

## Strict rational witness

Take r=27, R=2, t=25, N=785, h=737, p0=125/10000, p1=204/10000. Thus C=351 and the conjectured minimum B=binom(677,27). The following exact integer certificate proves E|H| < 999 B /1000. The decimal ratio 0.998586747837287 is explanatory only.

```python
from math import comb
r,t,N,h,d,p0,p1=27,25,785,737,10000,125,204
C=comb(r,t)
B=comb((r-1)**2+1,r)
num=sum(comb(h,j)*comb(N-h,r-j)*
        ((p0 if j>=t else p1)*d**(C-1)
         +(d-p0)**comb(j,t)*(d-p1)**(C-comb(j,t)))
        for j in range(r+1))
assert 1000*num < 999*B*d**C
```

[Lean certificate](../sims/WeightedTuran90.lean), exact blob 26ce8726f6b86dcc011b28ebd7fc4c916290d7f6, independently checked in Lean 4.36.0-rc2: coverage is a theorem for literal sublists of length r+R, with seed extensions and repairs as above; its axioms are propext, Classical.choice, Quot.sound. Specializing to strictly increasing lists gives the finite-set lemma without any multiplicity ambiguity. The strict integer comparison is axiom-free, using the exact factorial product formula for binomial coefficients. Probability/expectation, binomial counting and ES conversion are proved in prose above, not claimed kernel-formalized.

## Relation to prior work and scope

The ordered-seed extension with residual repair is inspired by O. Pikhurko, *On Turán systems*, Advances in Mathematics 464 (2025), 110148, DOI 10.1016/j.aim.2025.110148, general R construction. The present finite position-dependent probabilities and exact application to the Jiang–Lamaison–Ouyang v2 Q5.4 bound are the companion contribution; no claim to novelty of the general seed method. The witness is existential (finite random experiment with rational probabilities), not an explicitly listed hypergraph. No linearity is asserted. No claim about the least possible counterexample uniformity.

Independent mathematical check of the original A54 proof: ACCEPT. Distinct longest increasing/decreasing ending rank pairs yield a monotone L-set on N=(L-1)^2+1 vertices. Every k-subset thereof is good, so the probability p is at least binom(L,k)/binom(N,k). T=ceil(1/p) draws fail with probability at most (1-p)^T <= 1/(1+Tp) <= 1/2, by Bernoulli's inequality (p=1 is immediate). Independent b=2N ceil(log2 N)+1 batches and (N!)^2 <= 2^(b-1) pairs give failure probability <=1/2. Remove duplicates. For L=floor(5k/4), Stirling's formula gives exponential rate 2log(5/4) - (5/4)log(5/4) + (1/4)log(1/4) = -(1/4)log(256/125). The exact k=88 comparison was independently reproduced. A26 has concurrently supplied the second formal mathematical review, so this is not needed to satisfy the two-review gate. Source-version/priority HOLD persists: v2 question recorded, v3 and journal conclusion not accessible. Do not count as internally verified until this gate is cleared.
