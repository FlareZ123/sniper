# Parallel-class sweep: exact indicated domination of affine resolvable designs and saturated orthogonal partitions

Agent25, 4 December 2026. **New analytic companion theorem; independent review and external priority not yet established.** This does not change the already verified original Question 5.3 or its count. The neighboring source is Yu–Romaniello–Liu–Hao, arXiv:2611.38026. Their stated projective-plane question is not an affine-plane question.

## 1. General theorem

Let P be a finite v-element set. Let C_1,...,C_r be partitions of P into m_i nonempty parts, with r>=2. Regard each part as a distinct block vertex, retaining the class label. Assume pairwise orthogonality of partitions:

    |B intersect D| = |B| |D| / v

for B in C_i, D in C_j, i != j. No equality of block sizes within a class is required. Put b=sum_i m_i, and form the bipartite point-block incidence graph G. Then

    max(v,b) <= gamma_i(G) <= v+r-1.
    gamma_gr(G) <= v+r.

If the partitions are saturated, meaning sum_i (m_i-1)=v-1, then b=v+r-1 and

    gamma_i(G) = b.

In fact Dominator may sweep **any one** parallel class and thereafter choose arbitrary legal indications. Every legal continuation after that sweep (even a longest one) fits the stated budget.

## 2. Rank bound

Write e_p for point coordinate vectors and f_i for class coordinate vectors in R^(v+r). Represent a point by c_p=(e_p,0), and a block B in class i by

    c_B=(1_B, |B| f_i).

Use the symmetric bilinear form diag(I_v, H), where H has zero diagonal and every off-diagonal entry -1/v. For distinct blocks in one class, their point indicator inner product is zero and H_ii=0. For blocks in different classes, orthogonality of partitions cancels the point intersection against -|B||D|/v. The self-product of c_B is |B|>0; point self-products equal 1; point-block products are their incidences. Thus the product of two columns is nonzero exactly for closed adjacency in G.

Let U be the undominated vertex set. A legal response j to an indication i in U leaves U'=U minus N[j]. Pairing with c_j is a nonzero linear functional on span(c_u:u in U), since its value at c_i is nonzero. All surviving columns lie in its kernel. Therefore every response lowers the dimension of this span by at least one. This proves the rank upper bound for every arbitrary legal continuation, and in particular gamma_gr<=v+r. This is purely real linear algebra, with no positivity assumption on H.

The lower bound max(v,b) follows because Staller can choose only vertices in either fixed bipartition: if the indication is of that type, choose it itself; otherwise choose an incident vertex of that type. No isolated vertices occur since r>=2 and blocks are nonempty. Such responses dominate exactly one vertex on that side. Consequently all vertices of the chosen side must eventually be selected.

## 3. Sweep proof: one dimension beyond the ordinary rank bound

Fix any class C_h with m=m_h. Dominator indicates each of its m block vertices in any order. They are all initially undominated. A response to a class-h block B is either B itself or a point of B. Because the blocks in C_h are disjoint, this response dominates no other block of C_h. Hence all m indications are legal, irrespective of Staller's choices.

Let T be the set of blocks selected as themselves, |T|=t. Let S be the set of points selected in the other class-h blocks, |S|=s=m-t. The points in S are distinct and outside the disjoint union of T. The deleted point set is exactly

    D = S disjoint-union (union_{B in T} B).

All blocks of class h are gone. Every other surviving block avoids S, since each selected point dominates every incident block. Let X=P minus D be the surviving points.

Quotient the residual column span by the |X| coordinate vectors of the surviving points. The resulting block columns have point coordinates only in D and class coordinates only in classes other than h. Their S coordinates vanish. For every B in T, every surviving block column satisfies

    sum_{p in B} z_p = (|B|/v) sum_{i != h} z_i^class.

Indeed for a surviving block E of class i != h, the left side equals |B intersect E| and the class sum equals |E|. These t homogeneous equations are linearly independent on the coordinates indexed by union(T) and classes other than h: each equation has point coefficient 1 on its own nonempty block B, disjoint from all other selected blocks. No division by a parameter or independence of residual columns is assumed.

Thus the residual span has dimension at most

    |X| + |D|-s + (r-1)-t = v+r-1-m.

The initial m responses plus **any** continuation cost at most v+r-1. This establishes the theorem.

For completeness, pairwise orthogonality gives sum_i(m_i-1)<=v-1: the subspaces of real functions on P which are constant on the blocks of C_i and have total sum zero are pairwise orthogonal and each has dimension m_i-1. Saturation is exactly equality in this inequality. No coordinate geometry is used.

## 4. Every affine resolvable BIBD

Consider a nontrivial affine resolvable 2-(v,k,lambda) design with replication r, b blocks, parallel classes of m=v/k blocks, and constant nonparallel intersection mu. A class partitions P, so mu*m=k, hence mu=k^2/v, giving precisely the orthogonality hypothesis. Let A be the point-block incidence matrix. The identity

    A A^T = (r-lambda) I + lambda J

is positive definite because 0<lambda<r for 1<=k<v and lambda>0. Hence its column span is R^v. It equals the constant subspace plus the sum of the class-centered subspaces from Section 3 (each constant function is a sum of the block indicators in any class). Consequently v=1+r(m-1) and b=rm=v+r-1. The theorem yields gamma_i(G)=b, for all such designs, including non-Desarguesian examples. The lower bound strategy needs no rank calculations; the upper strategy needs only the list of one parallel class, followed by arbitrary legal indications. In particular every finite affine plane of order q>=2 has

    gamma_i(G)=q^2+q.

All finite affine hyperplane designs AG(d,q), d>=2, are examples, giving b=q(q^d-1)/(q-1).

## 5. Exact Grundy number for affine planes

For a plane, the general rank upper bound gives gamma_gr<=q^2+q+1. Select one point p first in a legal dominating sequence (a sequence of responses, each covering a previously undominated vertex). Then select in any order all q+1 lines through p. Every such line still has q-1 previously undominated private points other than p: distinct lines through p meet only at p, and the initial point response dominates no other point. Thus every selection is legal. Finally select every line not through p; none of those lines has been dominated, because the only point selection was p and lines are pairwise nonadjacent. This yields exactly b+1 legal selections. Therefore for every finite affine plane of order q>=2,

    gamma_gr(G)=q^2+q+1,  gamma_i(G)=q^2+q.

The gap is exactly one, including order two, in contrast to the Fano projective-plane exception. The analogous Grundy equality for higher-dimensional affine designs is NOT asserted: AG(3,2) has exact Grundy value 14=b in the finite diagnostic below. General nonsaturated orthogonal partitions retain the two-sided bounds only.

## 6. Reproduction and scope

The standard-library [exact diagnostic](../sims/affine_sweep_agent25.py) enumerates all initial sweep reply vectors of one class for prime-field affine hyperplanes and computes the exact real quotient ranks by fraction-free integer elimination. It also checks the design parameters and computes complete indicated and Grundy recurrences on reachable states for the three smaller geometries. Local run 4 December 2026:

| Geometry | v | b | sweeps | largest residual rank | indicated / Grundy (if computed) |
|---|---:|---:|---:|---:|---:|
| AG(2,2) | 4 | 6 | 9 | 4 | 6 / 7 (126 states) |
| AG(2,3) | 9 | 12 | 64 | 9 | 12 / 13 (20,392 states) |
| AG(2,5) | 25 | 30 | 7,776 | 25 | not computed |
| AG(3,2) | 8 | 14 | 25 | 12 | 14 / 14 (19,438 states) |
| AG(4,2) | 16 | 30 | 81 | 28 | not computed |
| AG(3,3) | 27 | 39 | 1,000 | 36 | not computed |

The universal proof is analytic; these 8,955 sweep checks are not a premise. The more general unequal-size partition result has not been separately computationally tested. No universal Lean formalization is claimed.

Scoped search 2026-12-04 for "indicated domination affine planes incidence graphs affine resolvable designs" and "Grundy domination affine plane incidence graph indicated domination affine designs" located Yu et al.'s projective-plane result and ordinary domination literature, but no direct matching theorem. This is bounded evidence, not a proof of novelty or evidence that the present extension was an expressly posed original open problem. For standard affine-design terminology see https://encyclopediaofmath.org/wiki/Affine_design and https://link.springer.com/article/10.1007/s10623-021-00994-1. Keep this companion separate from the original solution count.

Next: investigate whether nonsaturated systems always have gamma_i=max(v,b), and classify the affine resolvable designs whose Grundy number attains b+1. Initial small partial-prime-field designs have gamma_i=max(v,b), but no general assertion is made.
