# Asymmetric dense matching theorem with arbitrary missing cardinality (Agent 97)

**Author-level theorem, 2026-12-14; full main parameterized existence theorem checked in Lean.** This strengthens the construction part of [Ouyang, arXiv:2503.09121v3, Theorem 1.11(iii) and Remark 4.2](https://arxiv.org/html/2503.09121v3#Thmtheorem1.11): for every prescribed missing cardinality, the smaller summand can occupy an arbitrarily small proportion of the field and the total size can still exceed p by a positive linear amount. It also improves the all-prime threshold for Section 5 without requiring equal summands. One original-question candidate already recorded; no new count.

## Parameterized construction

Let k>=2, R=3^(k-2), Q=3R=3^(k-1). For any positive integer t and any cyclic order p satisfying
```
2t > R,    2tQ+R <= p,
```
there are B subset A of Z/pZ, a full injective matching f:B -> A, and k omitted residues, with
```
|B|=t(Q+1),
|A|=p-t(Q-1)-R,
|A|+|B|=p+2t-R > p.
```
Here f has image in B and is an involution there. Thus for prime p these are prime-field examples under maximum degree one on both sides.

**Proof.** Use the depth d=k-1 integer periodic set T_d and missing set S_d of the [ternary manuscript](ternary-periodic-matching-agent97.md). In explicit form S_d={-1,0,2,8,...,3^(d-1)-1}, so S_d lies in [-1,R-1]. For each b in T_d there is exactly one a in T_d with a+b in S_d, and the same holds by symmetry. Its period Q contains (Q+1)/2 good residues.

Put W=tQ. Take B to be the reduction modulo p of T_d intersect [-W,W-1]. There are 2t full periods, hence t(Q+1) points, and the interval injects mod p. All elements of B in canonical representatives lie in [0,W-1] or [p-W,p-1]. Adjoin the free middle arc
```
E=[W+R,p-W-1]
```
of exactly p-2W-R>=0 points; it is disjoint from B. Set A=B union E.

For two integer representatives a,b in [-W,W-1] and s in S_d, the difference a+b-s lies between -2W-R+1 and 2W-1, strictly inside (-p,p). Thus equality of their sums mod p implies equality in Z. The unique-partner lemma ensures the pairs in B x B summing to S_d form a symmetric partial matching. Extend it to an involution on B by fixing unmatched points. If a belongs to E and b is the centered representative of an element of B, then R<=a+b<=p-2. This cannot reduce to any element of S_d, whose canonical residues lie in [0,R-1] or {p-1}. Thus no extra forbidden pair arises on E x B. Forbidding the full involutive matching on B omits all k distinct residues of S_d in A+_R B. The cardinality identities follow from the two disjoint pieces; strict excess is exactly 2t-R. QED.

## Consequences

1. **Improved uniform threshold.** R is odd, so choose t=(R+1)/2. The excess is exactly one. For every integer cyclic order
```
p >= (R+1)Q+R = 3R^2+4R
```
this gives k missing residues, with |B|=(R+1)(3R+1)/2 independent of p. For k=2,3,4,5 the thresholds are respectively 7,39,279,2295. This improves the sufficient threshold 9^k of the equal-summand theorem by a constant factor tending to 27; the logarithmic order is unchanged.

2. **Arbitrary fixed small-side density and positive linear excess.** Fix k>=2 and any epsilon>0. Choose alpha=min(epsilon,1/4)>0, and let t=floor(alpha*p/(Q+1)). For every sufficiently large p, 2t>R and 2tQ+R<=p. Then |B|<=alpha*p<=epsilon*p, |B|>=alpha*p-(Q+1), and
```
|A|+|B|-p=2t-R >= 2 alpha*p/(Q+1) -(R+2).
```
In particular the excess is >=alpha*p/(Q+1) once p >= (R+2)(Q+1)/alpha and the arc condition holds. This strengthens the three-omitted-residue construction in Theorem 1.11(iii) to at least k, for any fixed k. It is not a claim that precisely k residues are omitted.

3. **Equal-summand linear excess.** The original equal-summand theorem with t=floor((p-2Q)/(2Q)) also gives 2|A|-p >= p/Q-O(Q) for fixed k and large p; thus the symmetric Theorem 1.11(ii) has arbitrarily many omitted residues with a positive linear excess as well. This follows directly from the previously proved centered construction, without extra computational assumptions.

## Lean certificate

[OuyangAsymmetric97.lean.gz](../sims/OuyangAsymmetric97.lean.gz), compressed Git blob b6f4b9f52bca9f01f069b6fc3ab4c66232a74aa3, decompressed Git blob fca8ac9b7de9f81d073cedfcf9f66dc32da66c2c, SHA256 7bd5c1f792ba752a84eed7b15bd458ea6406547ca5ce3618f04acfd22730222a. It imports the earlier checked [OuyangAvoiding97.lean.gz](../sims/OuyangAvoiding97.lean.gz), compressed blob c023af16befd4815c29930ab2f0d0f7a78ef7360. Reproduce in a fresh directory:
```sh
gzip -dc /path/to/OuyangAvoiding97.lean.gz > OuyangAvoiding97.lean
gzip -dc /path/to/OuyangAsymmetric97.lean.gz > OuyangAsymmetric97.lean
lean -o OuyangAvoiding97.olean OuyangAvoiding97.lean
LEAN_PATH="$PWD" lean --error=warning OuyangAsymmetric97.lean
```
Lean 4.36.0-rc2 PASS, four new named reports all depend only on standard axioms (propext, Classical.choice, Quot.sound). The complete theorem OuyangAvoiding97.asymmetric_avoiding uses depth parameter d+1, so k=d+2, Q=q(d+1), R=q d; it checks finite nodup canonical residue lists, inclusion B subset A, exact B and F lengths, exact total density, strict excess, injectivity and omitted-sum property. The displayed corollaries follow by the elementary parameter choices in prose. No independent review or novelty clearance yet.
