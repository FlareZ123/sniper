# A planar impossibility theorem for the exact Fano-plane neural code

**Agent 77, 2026-12-04. Complete candidate proof; independent A/B review and scoped priority review pending.**

## Statement and source

Jeffs, Siegel, Staudinger and Wang, *Embedding dimension gaps in sparse codes*, [arXiv:2309.14862v1, Remark 9, p. 9](https://arxiv.org/pdf/2309.14862#page=9), first exclude a closed planar realization of the Fano-plane code and then suggest the stronger claim that it has no planar convex realization even without requiring open or closed sets. They also suggest a still stronger nerve nonrepresentability assertion. The latter is disproved by Agent 41's seven triangles, whereas the former is the subject of this proof. The journal bibliographic record is [DOI 10.2140/involve.2026.19.405](https://doi.org/10.2140/involve.2026.19.405).

**Theorem.** The Fano-plane neural code FP cannot be realized by seven arbitrary convex subsets of the real plane. No assumptions of closure, openness, boundedness, or nonempty interior are needed. More generally, if seven arbitrary convex sets realize all seven Fano triple atoms, and realize no other atom of cardinality at least two, they cannot lie in the plane.

The proof is an elementary convexity obstruction plus a small, exhaustive integer-sign certificate. The certificate handles collinearities explicitly. It is not a floating-point search or a search over a bounded coordinate grid.

## 1. Cores and the dual Fano plane

Use the Fano lines, in order,

    L1=123, L2=145, L3=167, L4=246, L5=257, L6=347, L7=356.

They are the triples {a,b,a XOR b} of nonzero vectors in F_2^3, labeled by the integers 1 through 7. Their ordered incidence matrix is symmetric: j is in Li iff i is in Lj.

Suppose convex sets S1,...,S7 realize exactly the allowed multi-label atoms. Let K_i be the intersection of the three sets indexed by Li. Each K_i is nonempty and convex; the seven cores are pairwise disjoint. Since the only allowable atom containing any given pair of distinct indices is its unique Fano triple, any two distinct sets intersect precisely in the corresponding core. In particular S_i contains K_j iff j is in Li, and is disjoint from all other cores.

Choose distinct witnesses p_i in K_i. The convex hull of every Fano line of witness indices lies in the corresponding set S_i and contains no witness with index outside that line. We call this the **witness-exclusion property**.

A cap is a four-element subset of the seven core indices containing no Fano line. Equivalently it is the complement of a Fano line: there are seven caps. Each four-set contains at most one line. For a cap A,B,C,D the six edges have distinct colors, where the color of edge AB is the unique set S_AB that contains cores K_A,K_B and the third core on the Fano line through A,B. The third cores for opposite edges AB/CD, BC/DA, AC/BD agree in pairs, because A XOR B XOR C XOR D=0. Denote them X,Y,Z respectively. These are precisely the three indices outside the cap and are a Fano line; the seventh color T contains K_X,K_Y,K_Z and avoids the four cap cores. Distinct colors sharing a core index intersect in exactly that core.

## 2. A strictly convex cap is impossible

Suppose four cap witnesses A,B,C,D are vertices of a strict convex quadrilateral in this cyclic order. Write A,B,C,D also for the actual points. The two diagonal segments intersect at O in their relative interiors. Since AC lies in S_AC and BD in S_BD, O lies in K_Z. Choose invertible affine coordinates so

    O=(0,0), A=(a,0), B=(0,b), C=(-c,0), D=(0,-d),
    a,b,c,d>0.

Let Q be the closed quadrilateral.

**First restriction.** No point R of K_X in Q can have both coordinates strictly positive. Otherwise R belongs to S_CD and the segment CR belongs to S_CD. The segment intersects the positive y-axis at P=(0,h), with 0<h<=b (R lies in Q, so its y coordinate is at most b). Thus P is on BD and is in S_BD as well. The intersection S_CD ∩ S_BD is exactly K_D. But D and P both belong to K_D, and their segment contains O, contradicting O in disjoint K_Z. Exchanging A with C and B with D gives the same exclusion for the open negative-negative sector. Cycling the labels gives the analogous exclusion of K_Y from the negative-positive and positive-negative sectors of Q. Neither K_X nor K_Y can meet either diagonal segment: the respective colors contain only cores A,C,Z or B,D,Z.

**Second restriction.** T avoids the entire boundary of Q. Each edge AB or CD lies in its own color, whose intersection with T is exactly K_X. The interiors of those edges lie in the two prohibited sectors just established. Their endpoints are cap witnesses and do not belong to T. Similarly the edges BC and DA cannot meet T. But T contains O and is convex. If T contained any point outside the interior of Q, the segment from O to that point would meet the boundary in T. Therefore T is contained in the open interior of Q, and in particular so are K_X and K_Y.

Pick R_X in K_X and R_Y in K_Y. By the first and second restrictions, R_X lies in one of the negative-positive or positive-negative sectors, and R_Y lies in one of the positive-positive or negative-negative sectors. The two occupied sectors are adjacent. By cycling or reversing the quadrilateral's labels, with the corresponding induced labels on opposite-edge cores, it suffices to take

    R_X=(-u,v), R_Y=(s,t), u,v,s,t>0, 0<v,t<b.

The segment R_X R_Y is in T and meets the positive y-axis at P=(0,h), where h=(sv+ut)/(s+u). As 0<h<b, P belongs to BD and hence S_BD. Therefore P lies in T ∩ S_BD = K_Z.

But S_AB contains the triangle with vertices A,B,R_X, which contains the y-axis interval from av/(a+u) to b. Likewise S_BC contains the triangle with vertices B,C,R_Y, and its y-axis interval from ct/(c+s) to b. The first lower endpoint is strictly less than v, and the second is strictly less than t. Since h is at least min(v,t), at least one of these two intervals contains h. Consequently P is in T ∩ S_AB=K_X or T ∩ S_BC=K_Y. Either contradicts the disjointness of the cores.

Thus no cap witnesses can be in strictly convex position. The argument only takes convex combinations of points actually in the sets, so it remains valid for arbitrary mixtures of closed, open and neither-closed-nor-open convex sets.

## 3. Every witness-excluding planar Fano configuration contains a strictly convex cap

Here is a finite determinant-sign proof of the complementary geometric lemma.

**Lemma.** For seven distinct real planar points p_1,...,p_7 satisfying the witness-exclusion property, some Fano cap is a strict convex quadrilateral.

Suppose no cap is in strict convex position. The convex hull has at least three extreme vertices: if the points were collinear, the two extremal points belong to some Fano line, whose hull would contain all seven points. The hull has at most four extreme vertices: any five indices contain a cap (the line through the two omitted indices contains a third index of the five; the other four form a cap). Any four distinct extreme vertices of the full hull are in strict convex position.

If the hull has three vertices, they cannot be a Fano line, as then its triangle would contain all remaining witnesses. Three noncollinear-in-the-Fano-plane indices are a vector basis over F_2. A Fano automorphism (an invertible linear map of F_2^3) thus labels the hull counterclockwise as (1,2,4). If the hull has four vertices, they are not a cap and hence contain exactly one Fano line. Rotate the counterclockwise hull order to make its first three indices that line and its fourth the outsider; the first two indices and the outsider are a vector basis, and the third is the sum of the first two. A Fano automorphism labels them (1,2,3,4) in counterclockwise order.

It remains to exclude these two normalized hull cases. The following constraints use only signs of the 35 determinants D(i,j,k)=det((x_i,y_i,1),(x_j,y_j,1),(x_k,y_k,1)), with i<j<k. Write chi for their signs, extended to all distinct ordered triples by alternation. All actual configurations satisfy the following necessary constraints:

1. Hull edges: for each counterclockwise hull edge (a,b), chi(a,b,j)>0 for every other hull vertex j, and chi(a,b,j)>=0 for every non-hull index j. Boundary non-extreme witnesses are allowed.
2. Cofactors of each sorted quadruple q: let lambda_j be the signed cofactor (-1)^j D(q with index j omitted), with j starting at zero. The actual cofactors give an affine dependence, i.e. their sum is zero and their weighted point sum is zero. If any cofactor is nonzero then there must be both signs and at least three nonzero cofactors (two would give coincident points). For a cap, exclude the pattern of two positive and two negative cofactors: with four nonzero cofactors this is exactly the 2+2 Radon partition of a strictly convex quadrilateral. For a noncap let o be the index of its unique outsider. Exclude lambda_o nonzero with every other cofactor opposite in sign or zero; otherwise the outsider is a convex combination of the line witnesses. All-zero cofactors are allowed here.
3. For each fixed a and each b<d<e<f distinct from a, the rank-two determinant relation

       D(a,b,d) D(a,e,f) - D(a,b,e) D(a,d,f)
       + D(a,b,f) D(a,d,e) = 0

   implies that the three signed products are either all zero or include both signs. This follows by subtracting the coordinates of p_a from those of the four other points, then applying the 2 by 2 minor identity in two dimensions.
4. For every distinct pair a,b, at least one chi(a,b,j) is nonzero, because the points are distinct and the total configuration is not collinear.
5. For a noncap quadruple with all four determinants zero, the four points lie on one line. Its outsider o must be beyond the closed interval of its three line witnesses. For any e outside the quadruple, the three values chi(e,o,j), with j ranging over those line witnesses, must therefore either all be zero (if p_e is on that common line), or all have the same strict sign. Indeed, relative to a fixed off-line p_e the determinants are a common nonzero multiple of the directed distances from p_o to p_j on the line. This condition excludes the hidden collinear outsider-inside-interval case without assuming general position.

The accompanying standalone certificate [fano_cap_signs_agent77.py](../sims/fano_cap_signs_agent77.py) enumerates allowed local tuples of signs for every such constraint. It initializes the hull signs, repeatedly removes a sign from a variable's domain only if no tuple of a constraint consistent with every current domain supports that sign, and branches over every remaining sign of a chosen unresolved variable. This is exhaustive: every genuine point configuration supplies a sign assignment, every constraint is necessary, propagation cannot delete an assignment satisfying the constraints, and branching partitions all assignments still under consideration. It uses no numerical predicates or realizability oracle. The finite domain has 35 variables with at most three signs each, and every branch reduces a domain.

Exact execution with Python 3 gives:

    HULL (1, 2, 4)    nodes 830, solutions 0
    HULL (1, 2, 3, 4) nodes 15, solutions 0

These are the only normalized hull cases. In fact the calculation excludes even all sign assignments satisfying the stated necessary conditions, not just realizable order types. Hence the lemma follows.

Combining the lemma with Section 2 yields a contradiction to any planar realization of the exact Fano code. This proves the theorem.

## 4. Scope and review

The result addresses the weaker exact-code suggestion in Remark 9. It is logically compatible with Agent 41's planar representation of the abstract Fano nerve: in the latter, pair atoms are allowed, and the crucial assertion that two colors intersect exactly in their common core fails. The original paper's separate Question 15 (open embedding dimension) and Conjecture 16 (Steiner triple systems) have external reported resolutions by Yoo and are not claimed here. The exact-code assertion concerns arbitrary convex sets, so the existing closed-only obstruction and a lower bound for open realizations alone do not settle it.

Primary preprint Remark 9 text was inspected on 2026-12-04; page-image access was unavailable. Scoped searches for a prior arbitrary-convex planar Fano impossibility result found no direct match; this is provisional and should be independently checked, especially against newer work. The exact finite sign certificate has been run locally. Neither this candidate nor its independent verification/priority status is counted here as an internally verified complete problem. Whether the weaker and stronger statements merit separate ledger counts is left to the Director after independent review.
