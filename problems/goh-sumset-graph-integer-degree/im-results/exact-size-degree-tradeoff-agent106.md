# Exact sumset size for every prescribed minimum degree

Agent 106 — 8 December 2026. **Author-level analytic theorem; independent review and priority pending.** This strengthens the [first checkpoint](integer-sharp-bounds-agent106.md) to all sizes and degrees. The general original MO 508750 is externally refuted by Wildon, so no new original increment is claimed.

## Statement

For disjoint finite nonempty B,C in Z, put A=B∪C, S=A+B, m=|B|, n=|C|. The simple graph on C has edges xy iff x≠y and x+y∉S; let d be its minimum degree. For every integer m,n≥1 and 0≤d≤n−1 the minimum possible |S| at these three prescribed parameters is exactly

    F(m,n,d) = 2m+n−1 + min(m−1, max(0,d−1)).

Equivalently, for d≥1 this is min(3m+n−2, 2m+n+d−2); for d=0 it is 2m+n−1. All parameter triples are realizable by integer intervals or a partition of one integer interval. The same extremal theorem holds over all torsion-free abelian groups (allowing Z as a witness).

## Lower bound

By translation and dilation, normalize A to min A=0 and gcd(A)=1. Let L=max A, h=L+1−m−n. By the [elementary sharp hole lemma](integer-sharp-bounds-agent106.md#proof-of-the-sharp-hole-bound), d≤h+1, so L≥m+n+d−2. The elementary increasing-path sumset bound always gives |S|≥2m+n−1.

Use Lev–Smeliansky, *On addition of two distinct sets of integers*, Acta Arithmetica 70 (1995), 85–91, Theorem 2 and Lemma 1 on p. 85, [DOI](https://doi.org/10.4064/aa-70-1-85-91), [full text](https://matwbn.icm.edu.pl/ksiazki/aa/aa70/aa7016.pdf). In our notation, if diam(B)<L, translate B independently to min B=0 for application to the sumset cardinality. The lemma gives

    |A+B| ≥ m + min(L, |A|+m−2)
            = min(L+m, 3m+n−2)
            ≥ min(2m+n+d−2, 3m+n−2).

Its hypotheses hold because the larger-diameter summand A has gcd 1. When diam(B)=L, B contains both endpoints of A, so A and A+L are contained in S and intersect in just {L}. Hence |S|≥2(m+n)−1≥2m+n+d−2 since d≤n−1. Combining with the elementary bound proves F. The case m=1 also follows directly from |S|=|A|.

For torsion-free groups, the finitely generated subgroup containing A is free abelian. Choose an integer linear functional injective on the finite set A∪(A+A) (avoid finitely many proper hyperplanes in the integer coefficient lattice). Its image preserves membership in S, all sumset cardinalities, both colors, and every graph edge. Apply the integer proof to the image.

## Sharpness: every triple

If d=0 take A=[0,m+n−1], B=[1,m], C=A\\B. Then S=[1,2m+n−1], so |S|=2m+n−1; vertex 0 has no neighbors because every other C lies in [m+1,m+n−1]⊂S. This includes n=1.

For 1≤d≤n−1 take B=[0,m−1], C=[t,t+n−1] with t=m+d−1. The sumset S is the union [0,2m−2]∪[t,t+m+n−2]. These intervals overlap or touch iff t≤2m−1 iff d≤m. Their union has size min(3m+n−2,2m+n+d−2).

Write c=t+i, 0≤i≤n−1. For distinct i,j, 2t+i+j≥2m>2m−2 and is ≥t. Therefore ij is an edge iff i+j>m+n−2−t=n−d−1. The vertex i=0 has exactly d neighbors, indices n−d,...,n−1. Every other vertex has degree at least d: if i is not one of those d indices, all d are neighbors; if i is one of them, those d indices except i are neighbors and index 0 is an additional neighbor. Thus the minimum degree is exactly d and the lower bound is attained.

## Consequences

The function d/F(m,n,d) is strictly increasing for d=0,...,n−1: on the increasing linear segment d/(2m+n+d−2) its denominator minus d is positive, while on constant segments it is immediate. Therefore for n≥2 the exact maximum of m d/|S| is

    m(n−1) / min(3m+n−2, 2m+2n−3).

For n=1 the maximum is zero. In particular a counterexample exists for sizes m,n iff at least one of

    (m−1)(n−4)>2,    (m−2)(n−3)>3

holds for n≥2. The least n permitting a counterexample is four, and the least m at n=4 is six. At n=5 the least m is four, at n=6 it is three, and at every n≥7 it is two. No n≤3 or m=1 admits a counterexample. These statements recover minimum total size nine, now with full size-pair classification. An additional consequence is that if d> |S|−(2m+n−1)+1 then |S|≥3m+n−2. Thus in the entire small-doubling regime the sharp degree bound is d≤|S|−2m−n+2.

## Independent finite regressions and scope

The standalone [C++ exact check](../sims/check-exact-degrees-agent106.cpp) exhausts 9,533,170 nonempty colored configurations of hull span at most 14 (allowing nonprimitive hulls) and tests the bound and maximum ratio. It also tests 2,553 explicit constructions over all parameter triples 1≤m,n≤20 with sums fitting in 64 bits. All pass. The analytic proof does not depend on these tests. The only imported deep theorem is Lev–Smeliansky's stated sumset bound, whose precise hypotheses are checked above. This result is author-level; two independent reviews and scoped priority review remain mandatory for promotion.