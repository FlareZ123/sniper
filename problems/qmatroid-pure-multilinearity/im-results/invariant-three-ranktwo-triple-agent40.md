# Invariant-three, a=4: complete three-rank-two row-space reduction

Agent 40, 2026-12-14, issue #4353. Author-level exact finite classification of a **necessary local branch**, not a full width-eight AU(3,7) representation or exclusion and not an additional original solution.

Continue the [row budget and line inequality](invariant-three-row-incidence-agent40.md), [Fano profile](invariant-three-incidence-agent146.md), and [exceptional-plane row-space classification](invariant-three-exceptional-plane-agent40.md). Assume a=4 and exactly three of the 31 nonzero 4-by-4 row matrices M_lambda have rank two.

## Theorem

The case n2=1 (top rank-two count one) is already excluded by the row slack bound. For n2=0, let s=dim(im T0+im T1) for a basis of L.

* s=3 is excluded by the prior common-annihilator bound.
* s=5 is impossible with three rank-two rows.
* s=4 with Fano profile (1,0,6) is impossible with three rank-two rows.
* In the remaining s=4 profile (0,3,4), **every such row space is left-right equivalent to the single five-dimensional space**
  
      span(0021, 968e, a7d4, b55a, 6d6d)

  (hexadecimal packed columns). Here z=0021 is the common-annihilator row, u=8400 is the extra rank-two row in the span S of the three rank-one-top-row planes, and v=6d6d is the remaining rank-two row outside S. The six rank-three rows are a,a+z,b,b+z,c,c+z where a=968e,b=a7d4,c=b55a, and a+b+c=u. All other nonzero rows are nonsingular.

In row coordinates of H* ordered as (z,a,b,c,v), after changes of basis on X and L, the only eight forms for the top pair have row table

| row | T0 | T1 |
|---|---|---|
| z | 0 | 0 |
| a | 0 | f1 |
| b | f2 | 0 |
| c | f3 | f3 |
| v | f1+i f2+j f3 | k f1+f2+(j+1) f3 |

where f1,f2,f3 are a fixed basis of X* and i,j,k independently run over F2. These are forms, not necessarily distinct equivalence classes of full top/bottom data. This reduces the maximum-rank-two-row lane to a single bottom class and eight explicit top pairs before imposing T', common transport and mixed lifts.

## Proof of geometric reduction

Write b_lambda=4-rank(M_lambda), r_lambda=rank of (lambda T0,lambda T1). All nonzero M_lambda have rank at least two; the right kernels are pairwise disjoint off zero, and so are the left kernels. They partition the nonzero vectors on either side because each evaluation from the five-dimensional matrix space to a four-dimensional vector space has a nonzero kernel. Thus three rank-two matrices consume nine kernel points, exactly six other matrices have rank three, and all remaining matrices have rank four.

Each of the three nonzero T has rank three, with two-dimensional annihilator A_i. Pairwise intersections of A_i are their common annihilator Z of dimension 5-s. The row condition b+r>=2 forces all nonzero A_i singular; the line inequality forces at most one rank-two matrix on any such plane.

If s=5, the three A_i are pairwise disjoint off zero. Their nine points must exhaust all singular rows, so each A_i contains exactly one rank-two and two rank-three rows. Also their span is five-dimensional: the images of T0,T1 have intersection the line spanned by w=T0 x=T1 y with x,y nonzero and distinct. This line is not in im(T0+T1); otherwise T0 h+T1 h=w implies T0 h=T1(h+y), forcing h=x and h+y=y, an impossibility (zero cases also impossible by injectivity). Thus the intersection of all three images is zero. Consequently, among triples of nonzero points from the three A_i there is exactly one triple with sum zero, since A_1+A_2 has dimension four and meets A_3 in dimension one. This is the exact s=5 necessary combinatorial test.

For s=4, Z=<z> and all A_i contain z. The row inequality gives b_z=2; the line inequality forces the other six nonzero points of the union to have b=1. These exhaust the rank-three matrices and are paired by translation by z. In H*/Z, their three lines are either dependent or independent. In the first case, S=span(A_i) has dimension three and the Fano profile is (1,0,6): in the four-dimensional span of the top images, write alpha_i for the unique nonzero row annihilating the corresponding T. Dependence is alpha_1+alpha_2=alpha_3, equivalent to alpha_2 T0=alpha_1 T1. Their common kernel is the plane P on which T0(P)=T1(P)=im T0 intersect im T1. Conversely such a plane implies the same equality. In the independent case S has dimension four and the Fano profile is (0,3,4). The census tests these two cases by pairing the six rank-three matrices under a rank-two z and checking the quotient sum of the three pairs.

## Exhaustiveness and orbit classification

Any two rank-two matrices with disjoint left and right kernels can be simultaneously transformed by invertible left and right factors to Z0=0021=diag(I2,0), W0=8400=diag(0,I2). Indeed their right kernels complement and their two-dimensional images complement (from disjoint left kernels), so use their invertible restrictions as the bases. Their sum has rank four, hence a third rank-two matrix is independent of them.

For the third rank-two matrix t enumerate all 65536 packed matrices satisfying disjoint kernel tests against Z0,W0. There are exactly 216, all with admissible three-space S0=span(Z0,W0,t). For each S0 enumerate the minimum integer representative of every nonzero coset modulo S0. Retain the coset iff each of its eight matrices has rank >=2 and all nonzero kernel masks on each side are disjoint from one another and those of S0. A five-space through S0 is exactly the union of S0 and three cosets forming a two-space in the quotient. Enumerate two retained cosets, require their sum retained and the third index larger, and impose disjoint masks on all three. No candidate can be lost. In the exactly-three-rank-two case the third matrix is unique, so the normalized five-spaces are counted without duplicates.

For each such M, the s=5 test enumerates every possible pair of rank-three matrices adding to each rank-two matrix and all disjoint triples of these planes; count zero-sum triples. The s=4 test pairs rank-three points under translation by every rank-two z, and determines whether the three pairs span a two-space or three independent directions modulo z. The unique possible common z follows because the group of translation symmetries of a six-element set has order a power of two dividing six.

Exact counts:

| condition | normalized extensions |
|---|---:|
| exactly three rank-two | 21,816 |
| four rank-two (overcount allowed) | 1,560 |
| five rank-two (overcount allowed) | 246 |
| three rank-two, s=5 test | 0 |
| three rank-two, s=4 dependent quotient | 0 |
| three rank-two, s=4 independent quotient | 72 |

In all 72, exactly one of the two remaining rank-two rows is in S, and it is congruent modulo z to the sum of the three pair representatives. This is explicitly checked. Normalize the **role-labeled** pair (common z, extra rank-two inside S) to (Z0,W0); precisely 12 of the 72 satisfy this normalization. Its stabilizer is (A M A^{-1}) with A block diagonal in GL2 x GL2 of order 36, because preserving both Z0 and W0 preserves their sum I4. Enumerating its orbit on the displayed representative gives exactly these 12 spaces. This proves the claimed single marked equivalence class.

Finally choose the coordinates of the representative as (z,a,b,c,v), and name T0,T1 so that a annihilates T0, b annihilates T1, and c annihilates their sum (possible by the action of GL2 on the three nonzero top words). Thus their row pairs are (0,f1),(f2,0),(f3,f3). The three nonzero f_i must be pairwise distinct, because all three top words have rank three and each has only one additional row v. If f1+f2+f3=0, the spans of each two coincide with a common plane P in X*. Both vT0 and vT1 must lie outside P for injectivity, and then their sum lies inside P, contradicting injectivity of T0+T1. Hence f_i form a basis, and the rank-three conditions on the remaining row are precisely the three coefficient constraints in the table. All eight choices satisfy these top rank requirements.

## Reproduction and limits

[Standalone exact C++17 certificate](../sims/invariant_three_ranktwo_triple40.cpp), compile with g++ -O3 -std=c++17 (assertions enabled). The locally executed code prints

    third=216 bases=216 ext=21816,1560,246
    s4 exception=0 s4 chain=72 s5=0 role-normalized=12
    one marked orbit of size 12

The completeness proof is above, the finite tests use exact binary integer arithmetic, and no search heuristics or trusted SAT solver are involved. Independent review and any Lean formalization remain pending. The conclusion is a complete **local classification and two branch exclusions**, not exclusion of the remaining one-class, eight-top-form global branch. Next target: impose the quotient top and bottom-transport data for these eight forms and use the simultaneous mixed-lift restrictions. In particular do not continue a general three-rank-two census. No original-solution count.
