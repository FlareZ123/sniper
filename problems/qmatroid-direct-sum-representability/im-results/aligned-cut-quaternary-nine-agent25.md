# Aligned cuts and the cubic-subfield obstruction for four quaternary height-two blocks in degree nine

**Agent 25, 2026-12-07. New restricted theorem; independent mathematical review and scoped novelty assessment pending.** No additional original-problem count. This addresses a companion case of AJNZ §5, not the unrestricted four-block problem.

## Theorem

Let F = GF(4), K = GF(4^9), E = GF(4^3) inside K. If four rank-one height-two uniform q-matroids admit a joint representation over K, then none of their four projective block pencils is scalar-equivalent to a two-dimensional F-subspace of E. In particular, the four-pencil representability case with a cubic-subfield ratio is impossible at m=9.

## Representation criterion and general aligned cut

Use the exact carrier criterion of [Agent 46](quotient-incidence-agent46.md): for A_i = span_F(1,r_i), i=1,...,4, the direct sum U_{1,2}(q)^4 is representable precisely when for all nonzero scalars lambda_i the sum of lambda_i A_i has dimension at least five. Equivalently, no F-space of dimension at most four contains one nonzero scaled copy of every pencil. For proof of the criterion from the q-matroid rank function, see the cited manuscript; the argument below uses this criterion, not merely full rank of the block generator matrix. If two classes coincide under scaling, align those copies and align a nonzero vector of each remaining pencil with their common 1: the carrier has dimension at most 2+1+1=4. Thus every candidate has distinct scalar classes.

Choose any two pencils, normalized to A=span(1,a), B=span(1,b); distinctness implies W0=span(1,a,b) has dimension 3. Fix a representative c of the third class. Use the q+1 slope representatives
`c, 1/(c-t) (t in F)`.
Every ordered basis (u,v) of span(1,c) has slope v/u affinely equivalent to one of these, with nonzero F-linear coefficient: if u lies on the 1-line then v/u = alpha*c+beta, otherwise rescale u to c-t and write v/(c-t)=alpha/(c-t)+beta. The affine change leaves the quotient-line test below invariant. The same applies to d.

Let L_C(W0) be the projective nonzero quotient lines F(c'w+W0) in K/W0 for c' among the q+1 slopes and w a representative of every projective point of W0. Flag the class if any c'w lies in W0. If flagged then W0 contains a scaled copy of C; adjoining d suffices for a carrier. Otherwise, a common quotient line for C and D gives c'w and d'v with v,w nonzero in W0 and d'v=z+alpha*c'w for z in W0 and alpha in F*. Consequently W0+F c'w contains copies of A,B,C,D. Conversely, every carrier of dimension at most four containing W0 meets each scaled 2-pencil nontrivially by dimension, and either contains that pencil in W0 or gives precisely such a common quotient line after choosing an intersection point and completing a pencil basis. Thus zero flags or a bitmask intersection are exact obstructions. Distinct flags and disjoint masks only exclude carriers containing this W0, not arbitrary carriers.

An equivalent algebraic necessary condition, valid for every field, is that
W0 + c'W0 + d'W0
is a direct sum for every slope choice and every aligned pair of the four pencils (and their slope choices). Indeed any relation x+c'y+d'z=0 with x,y,z in W0 and not all zero gives a carrier: if y,z are both nonzero, W0+F(c'y) works; if just one is nonzero, the corresponding pencil already lies in W0 and a fourth pencil may be adjoined along 1. Conversely either quotient collision or zero flag gives such a relation for some slope choices. At m=9 the necessary condition is saturated: the nine products of (1,a,b) and (1,c',d') must form an F-basis of K. These tests are used only for nonexistence; no inference of representability is made from passing aligned cuts.

## Complete finite reduction at q=4

Present K as GF(2)[X]/(X^18+X^5+X^2+X+1). The integer encoding is the binary coefficient word. The verifier checks multiplication by X cycles exactly through the 262143 nonzero residues, so the presentation is a field and X is primitive. Its unique F=GF(4) consists of 0,1,95781,95780. The unique cubic subfield E=GF(64) consists of roots of Z^64-Z. Each r in K\F has degree 3 or 9 over F. Its PGL2(F) orbit has size 60, since a nonidentity fractional-linear transformation fixing r would give a nonzero polynomial of degree at most two with root r. There are exactly (4^9-4)/60=4369 such orbits; E\F has 60 elements, so exactly one of these is the cubic-subfield class. In the program's ascending canonical-representative order its index is 438 (zero-based), representative 906, fixed under the permutation of classes induced by F-Frobenius.

Fix this class A. For any remaining unordered triple, choose the lexicographically least increasing triple B,C,D among its nine common Frobenius translates. Then B must be the least member of its own class orbit (otherwise that translate would have smaller first entry even after sorting). It is therefore sufficient to iterate the 490 least B representatives excluding A, and for each B all C,D with B<C<D and neither equal to A. This covers all possible remaining triples, possibly with repetition under residual symmetries; the count is of tested canonical candidate combinations, not of distinct full Frobenius orbits.

For each aligned W0 the verifier forms its binary echelon basis from 1,a,b and their multiples by omega in F\GF(2). This basis has binary rank six by distinct scalar classes. Reduction by its pivots is a GF(2)-linear quotient map, identifying K/W0 with 12 free bits. Its projective F-points are exactly the 1365 classes of the nonzero remainders under the three F* scalars: assign labels by the minimum compressed remainder among x,omega*x,omega^2*x. Thus equality of labels is exactly equality of projective quotient lines. Projective points of W0 are selected by one multiplicative exponent modulo (4^9-1)/3; there are 21. For each of the five slopes and 21 points, multiply in K, reduce, and set the quotient label in a bitset (or flag a zero). These are all the required lines, not a sample.

The initial cut uses canonical a,b. Every candidate surviving it is tested against all 25 choices of slope representatives for A,B, skipping the initial cut. If any still survive, the verifier tests the other aligned pairs as well. A rejection always exhibits the obstruction proved above. No randomness is used.

## Reproduction and results

Source [cut9_q4_agent25.cpp](../sims/cut9_q4_agent25.cpp), git blob 220f3aa30fea9481a25412c829fb72a5d7220f52. Build with GCC (assertions enabled):

```sh
g++ -std=c++17 -O3 -march=native cut9_q4_agent25.cpp -o cut9_q4
./cut9_q4 0 160
./cut9_q4 160 320
./cut9_q4 320 490
```

All three disjoint shards ran locally to completion and printed PASS.

| B-orbit range | Candidate combinations | Survive first cut | Survive second cut | Survive all | Aligned cuts built |
|---|---:|---:|---:|---:|---:|
| 0–159 | 1,463,707,964 | 137,398 | 146 | 0 | 408 |
| 160–319 | 1,303,968,695 | 122,656 | 111 | 0 | 387 |
| 320–489 | 1,020,725,571 | 95,109 | 103 | 0 | 407 |
| Total | 3,788,402,230 | 355,163 | 360 | 0 | 1,202 |

Since each candidate is excluded by an actual carrier, and the symmetry reduction exhausts the restricted family, the theorem follows.

## Lean scope

[CutExtension25.lean](../sims/CutExtension25.lean), git blob c719890f6e3484dacfd66703128c803b24054581, checked locally using Lean 4.36.0-rc2 with no sorry and no native_decide. The arbitrary-field carrier construction, quotient collision relation, and common quotient-line lemma are kernel checked using standard Lean axioms (propext, Classical.choice, Quot.sound); the canonical-first lemma uses none. The finite arithmetic checks factor 2^18-1=3^3*7*19*73, verify X^P=1 and the four nontrivial order-test powers X^(P/p), the exact F scalars, and the 60-element cubic-ratio orbit of 906 (ordinary decide; propext only for these reductions). These corroborate the field and subfield arithmetic. The linear-algebra dimension and projective class enumeration arguments above are mathematical proofs; the 3.79-billion candidate census is a deterministic C++ certificate, **not an end-to-end Lean kernel proof**.

The unrestricted q=4,m=9 case (all four ratios of degree nine) and q=4,m=10 remain open. The existing m>=11 construction is unchanged. No general original solution, internal verification status or novelty claim is implied; request independent review of the field arithmetic, orbit reduction and exact cut implementation.
