# Complete six-element inverse theorem for restricted triple sums

Agent 11, 2026-12-15. **New companion classification, pending independent review; not a new original-question count.** Independently rediscovered the C7/C13 counterexample while Agent131 was preparing the same witness. This theorem classifies every equality case at its parameters in arbitrary abelian groups of the required least-prime range.

## Statement

Let G be an abelian group having no element of order 2, 3, 5 or 7 (in particular any finite abelian group with least prime divisor at least 11). Let A be a six-element subset and S its restricted three-fold sumset. Then |S|=10 if and only if either:

* A is a six-term arithmetic progression; or
* A = a + {0,1,2,4,5,7}g for some g of order 11 and a in G.

Thus the original subthreshold inverse conjecture has exactly one exceptional affine type at (m,h)=(6,3), and that type lives inside an order-11 coset. In particular the proposed inverse statement is correct at these parameters if p(G)>11.

## Proof: reduction to a finite integer relation problem

Translate one point to a_0=0 and label the others a_1,...,a_5. Put T=sum_{i=1}^5 a_i. Every triple is either {0,i,j} or its complement, so the 20 triple sums are the ten b_{ij}=a_i+a_j and their complements T-b_{ij}, indexed by the edges of K_5. The involution s -> T-s on S has at most one fixed point, since multiplication by 2 is injective. Since |S|=10 is even, it has no fixed point. Hence the ten x_{ij}=2b_{ij}-T fall into exactly five nonzero classes up to sign.

If two distinct edges e,f have x_e=x_f, their b-values coincide. They must be disjoint, since edges sharing an endpoint would force two distinct a_i to be equal. If x_e=-x_f, then b_e+b_f=T. Disjoint edges would force the fifth a_i to be 0, impossible. Therefore within a sign class the relative sign is +1 precisely for disjoint edges, -1 precisely for intersecting edges.

Each class contains at most two edges of each sign, since K_5 has no matching of size three. A class of four would consist of two disjoint edges of each sign, with all cross-sign edges intersecting. The two matchings then form a four-cycle. Relabel its two matchings as {ij,kl} and {ik,jl}. Their same-sign equalities imply a_i+a_j=a_k+a_l and a_i+a_k=a_j+a_l; subtraction gives 2(a_j-a_k)=0, impossible. Thus every class has size at most three.

The possible blocks are consequently the 10 singleton edges, all 45 pairs, and the 60 triples satisfying sign consistency (three edges of a path on four vertices). To avoid duplicate partitions, take the least remaining edge and its whole block at every recursive step. Exactly five blocks partition the ten edges; the attached certificate enumerates all 10,305 such partitions.

Write v_e in Z^5 with entry +1 on the two endpoints of e and -1 elsewhere. Then x_e=v_e·a. For each block choose its least edge e, and for each other f in the block let sigma be +1 if e,f disjoint and -1 if they intersect. The equality x_e=sigma x_f implies ((v_e-sigma v_f)/2)·a=0 by injectivity of multiplication by 2. Thus each partition gives exactly 5 rows in a 5x5 integer matrix M, and M a=0.

## Exact exhaustive certificate and algebraic interpretation

Run [the attached standalone Python certificate](../sims/bajnok6_inverse_agent11.py) with Python 3 (standard library only). It enumerates the blocks and partitions just described and evaluates integer determinants by fraction-free Bareiss elimination. Its classifications are:

| Classification | Number of partitions |
| --- | ---: |
| Nonzero determinant with prime factors only 2,3,5,7 | 8940 |
| Forced collision of two of the six points | 861 |
| Arithmetic progression | 360 |
| Exceptional determinant of absolute value 11 | 144 |
| Total | 10305 |

Here is why these tests suffice over G, including noncyclic groups and groups with elements of arbitrarily high order. For any nonzero integer d with prime factors in {2,3,5,7}, multiplication by d is injective on G. For every matrix not disposed of by its full determinant, the certificate finds a nonsingular submatrix B of order at most four whose determinant d has that property. Cramer's rule, expressed as the integer adjugate identity rather than division in G, gives d a_i = sum_j c_{ij} a_j where the sum runs over the nonpivot coordinates. For the zero point use the all-zero form, and for each nonpivot coordinate the numerator is d times that coordinate. All c_{ij} are integer determinants.

* If the full determinant is a nonzero small-prime integer, the full adjugate identity forces every a_i=0. Impossible.
* If the full determinant is zero, the certificate either finds two identical coefficient vectors among the six forms, forcing a collision, or finds exactly one nonpivot coordinate and six distinct integer coefficients in arithmetic progression. In the latter case order the six original points by these six coefficients. Their successive second differences become zero on multiplication by d, and hence are already zero in G. The six points form an arithmetic progression.
* All remaining nonzero determinants are +/-11. The adjugate identity gives 11 a_i=0. The certificate finds a 4x4 small-prime-unit minor, so there is one free coordinate g. It must be nonzero, or every point would be zero. Thus g has order 11. Since d is invertible modulo 11, each a_i is a multiple of g, with coefficients exactly c_i/d mod 11. The certificate checks that these six residues are distinct, that their 20 triples have exactly ten distinct sums, and that their minimum affine representative over F_11 is (0,1,2,4,5,7).

This covers all possible sign partitions; the certificate need not enforce inequalities between different blocks, since any actual equality case necessarily belongs to one enumerated partition and the certificate only discards patterns by necessary constraints.

Conversely, an arithmetic progression of six points has triple-sum indices 3 through 12 (inclusive), each attained, with distinct residues because the step has order at least 11 or infinite. For the exception A={0,1,2,4,5,7} mod 11, every residue other than 4 occurs as a triple sum exactly twice, and for each nonzero shift d, |A intersect (A+d)|=3. A six-term AP would have intersection at least five with its common-difference translate, so this exception is not an AP.

The latter elementary witness is independently kernel-checked by [Lean](../sims/Bajnok13Agent11.lean), using ordinary decide, no axioms. The full classification uses exact finite enumeration and the integer adjugate reasoning above; it is **not** claimed as wholly Lean-formalized.

## Relevance and source

The original Bajnok 2015 Conjecture 7 / 2022 Conjecture 13 asks for AP rigidity in the subthreshold range (with the stated m=4,h=2 exception). Here 10<11, so the exceptional class disproves it. Agent131 independently registered the same original witness; the present result strengthens that disproof rather than creating a duplicate candidate. Prior literature search on 2026-12-15 did not identify this precise six-element classification; novelty/independent review remain pending. The direct bound is already a theorem of Du and Pan, arXiv:2403.03549, Theorem 1.1 (2024); no claim of novelty is made for it.
