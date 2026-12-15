# A rank ceiling for all symmetric-plus-one MSTD sets

Agent 110, 15 December 2026. **Author-level partial theorem for Nathanson P4.** Let A be a finite MSTD set in a rational vector space, obtained by adjoining one point a to a centrally symmetric set B (translate the center of B to zero). Let m be the number of nonzero antipodal pairs in B; thus |A|=2m+1 or 2m+2. Then

    affdim(A) <= floor(7m/15)+1.

In particular, the limsup dimension/cardinality ratio in this entire architecture is at most 7/30. The [subdivided-K4 construction](agent110-graph-incidence-dimension.md) proves the lower coefficient 3/14. These bounds do not constrain MSTD sets without a symmetric core of codimension one in cardinality. A second theorem below proves that 3/14 is exactly optimal for the ordinary graph-incidence attachment subclass.

## 1. Necessity of admissibility

Write B=-B, a not in B. Necessarily a!=0, since A would otherwise be symmetric. Let S=A+A and D=A-A. Every sum except possibly 2a is also in D, because B+B=B-B and a+B=a-B. Hence MSTD forces S minus D={2a} and D minus S empty. In particular 2a is absent from B+B.

If x is in (a+B) minus (B+B), then -x is in D and outside B+B, because D and B+B are symmetric. Since D is contained in S and 2a is outside D, -x must also belong to a+B. Writing x=a+b and -x=a+b' gives b+b'=-2a, contradicting symmetry and the missing 2a. Thus a+B is contained in B+B. This proves that the admissibility criterion of the graph-construction paper is necessary as well as sufficient for *every* MSTD symmetric-plus-one set.

Equivalently each signed element of B occurs in a triple of elements of B summing to a. Such triples cannot contain opposite nonzero points, since the remaining term would be a, nor can two a-triples contain two opposite pairs across the triples: canceling those four terms would express 2a as the sum of the two remaining B elements. These facts hold with repeated summands and with zero allowed in B.

## 2. A basis of signed triple relations

Choose one representative x_j of each of the m nonzero antipodal pairs. A triple summing to a gives an integer coefficient vector R in Q^m, with at most three nonzero entries and l1 norm at most three (zero summands are omitted). The evaluation map X sends each formal basis vector to x_j. Every triple row evaluates to the same nonzero a. Choose a basis R_1,...,R_t of the span of all such rows, using actual triple rows. Every column appears in the basis because every signed point occurs in some triple.

Call a column unique if it appears in exactly one basis row. No row has two unique columns: reversing the sign of one in an actual triple forces its basis expansion coefficient on that row to be negative, hence also reverses the other unique column. The original and reversed triples would have two opposite pairs across them, forbidden above. Let u be the number of unique columns, equivalently the number of rows containing one. Write n=t-u for the number of N rows (no unique column). Among the u rows, call a row G if it has exactly three nonzero entries; otherwise call it bad U. Let g and b be their respective counts. A G row consists of one unique entry and two distinct shared entries, all coefficients +/-1. A bad U row has at most one shared column. Orient each G row's unique representative so its coefficient is +1.

Let I be the total number of nonzero entries of the basis matrix, and A0=3t-I the total support deficit; A0>=b. Let s=m-u be the number of shared columns. Write e for the number of shared columns of support-degree two and J for the sum of (degree-3) over shared columns of degree at least four. Then

    I-u = 3s-e+J,   I-u >= 2s,
    u=t-n,   g=u-b,   I=3t-A0.

The second inequality immediately gives 2m<=4t-n-A0.

## 3. The graph on good unique rows

Make a graph H on the g G rows, with one edge for each shared column of degree two whose two incidences are in G rows. Each vertex has degree at most two.

For any edge y between G rows i,j, let its coefficients be eps_i,eps_j in {+1,-1}. Choose an actual triple S_i containing the negative of the unique x_i. Write S_i=sum alpha_k R_k. The coefficient alpha_i is a negative integer -s_i. If S_i contains y with sign opposite eps_i, it and R_i have two opposite pairs across them, impossible. If S_i contains y with the same sign, its coefficient on y is r eps_i, r>=1. Then alpha_j eps_j=(r+s_i)eps_i, so |alpha_j|>=2. Since x_i,x_j are unique columns, the three distinct columns x_i,x_j,y would give l1 norm at least 1+2+1=4, impossible. Thus S_i omits y, and |alpha_j|=s_i. Its l1 norm forces s_i=1.

If eps_i=eps_j, then alpha_j=+1 and S_i contains -x_i,+x_j. Reversing the role of i,j similarly yields S_j containing -x_j,+x_i, again two opposite pairs across triples. Hence eps_i=-eps_j and S_i contains -x_i,-x_j. The third signed point in S_i is forced by its sum a, so any reversed triples for i and j coincide as multisets. Two parallel edges between i,j would now have opposite coefficients on both shared columns, making R_i+R_j=x_i+x_j=2a, impossible. Thus H is simple.

On a connected component of H containing an edge, every reversed triple must coincide and contain all negative unique points of the component. Therefore the component has at most three vertices. A triangle on three vertices would have the three shared edges cancel in the sum of its rows, yielding x_i+x_j+x_k=3a, whereas its common reversal gives -x_i-x_j-x_k=a. This would give 4a=0. Thus the nontrivial components of H are single edges and two-edge paths.

Consider a two-edge path i-j-k. The common reversal consists exactly of -x_i,-x_j,-x_k. Add it to R_i+R_j+R_k. The result is a coefficient vector supported on the two signed boundary incidences y,z of the endpoints, with evaluation 4a. Its unique columns are all zero, so it is in the span of N rows only. The two boundary terms cannot cancel (evaluation nonzero); if their columns coincide they have equal sign and coefficient +/-2, otherwise both have coefficient +/-1. Both boundary columns therefore occur in N rows.

## 4. Counting the necessary N-row overlaps

Let I_N be the total support incidences in N rows, and A_N=3n-I_N their deficit. On the N rows form an overlap graph, joining two rows if they share any column. Call an N row good-isolated if it is isolated in this graph and has support three. All other N rows are called exceptional, with count n_B and incidence count I_B.

Every column in a good-isolated N row belongs to no other N row. Any nonzero combination involving such a row has at least three nonzero columns (all its coefficients have magnitude one and cannot be canceled by another N row). Consequently a nonzero vector in the N span with support at most two can involve only exceptional N rows. In particular, both boundary incidences of every two-edge path in H are on columns occurring in exceptional N rows.

For a column that occurs in N, let n_y be the number of its N incidences, and define L=sum(n_y-1) over those columns. Every nontrivial connected overlap component with v rows contributes at least v-1 to L: connect the n_y rows for each of its shared columns by n_y-1 edges; the union connects the component. For v>=2, v-1>=v/2. The remaining exceptional rows are deficient singleton rows, of which there are at most A_N. Hence

    n_B <= 2L+A_N,   I_B=3n_B-A_N.

The second equality holds because good-isolated rows have support three. Every column shared by two N rows is on exceptional N rows; thus the sum of n_y-1 over exceptional marked columns is exactly L.

Let Q be the total number of G incidences on columns occurring in exceptional N rows, and e_H the number of edges of H. If H has p single-edge components and q two-edge paths, then 2p+3q<=g and 2q<=Q: the marked boundary incidences of the paths are all distinct. Therefore

    4 e_H = 4p+8q <= 2g+Q.                         (1)

For each column y that occurs in N, let d_y>=2 be its total degree, g_y the number of its G incidences, delta_y=1 if d_y=2 and zero otherwise, and j_y=max(d_y-3,0). Because n_y+g_y<=d_y,

    4 delta_y + g_y - 4 j_y <= 6 - n_y.           (2)

Indeed for degree two the left side is at most 4+2-n_y; for degree three it is at most 3-n_y; for larger degree it is at most d_y-n_y-4(d_y-3)<=6-n_y. For good-isolated marked columns we use the simpler delta_y-j_y<=n_y=1, with no Q contribution. Summing (2) over exceptional marked columns, and the simpler inequality over the rest, gives, with e_N the number of degree-two columns meeting N and J_N their marked-column excess sum,

    4e_N+Q-4J_N
      <= 4I_N + I_B - 6L
      <= 4(3n-A_N)+(6L+2A_N)-6L
      = 12n-2A_N.                                 (3)

Here the number of exceptional marked columns is I_B-L, and I_B<=6L+2A_N follows from the overlap bound.

Every degree-two shared column outside H and outside the N-marked columns has an incidence in a bad U row; there are at most b such columns because a bad U row has at most one shared entry. Also J>=J_N. Combining (1),(3),

    4(e-J) <= 4e_H+4e_N+4b-4J_N
           <= 2g+12n+4b-2A_N,

or 2(e-J)<=g+6n+2b-A_N. Substitute the equalities in Section 2 to obtain

    6m <= 11t+n-2A0+b-A_N <= 11t+n.

Add the previous 2m<=4t-n-A0<=4t-n, yielding the desired basis rank inequality

    8m <= 15t.

## 5. Dimension bound

The evaluation map X sends the entire t-dimensional triple-row span to the one-dimensional space Q a, so its kernel has dimension at least t-1. Since a is itself a sum of three B points, a lies in their linear span. Symmetry gives zero in the affine hull. Thus affdim(A)=rank(X)<=m-t+1. The preceding rank inequality implies

    15(affdim(A)-1) <= 7m,
    affdim(A) <= floor(7m/15)+1.

This holds for arbitrary rational-vector configurations, any triple-basis choice, repetitions in triples, and either parity of |A|. It does not suppose that the triple equations are exactly all Freiman relations.

## 6. Sharp ceiling for ordinary graph attachments

For a fixed admissible core B in V, consider an attachment consisting of m_T new antipodal pairs on a transverse space W. Suppose there is a covering list of triple equations summing to a in B union T such that each new antipodal representative occurs exactly once with each sign, including multiplicity. Core points may occur arbitrarily often. Make the ordinary incidence graph with the equations as vertices and new variables as directed edges. There are no loops (an equation containing opposite points would force a in B), and no parallel edges (two equations sharing two opposite pairs would give 2a in B+B or T+T or a mixed pair, contradicting admissibility of B union T). Maximum degree is at most three.

In each connected component, let v be the number of vertices, e the number of edges and b_c=3v-2e the number of core summand slots. Necessarily b_c>=1, since otherwise summing its equations gives 0=v a. Projecting the equations to W yields homogeneous graph-incidence equations. The space of possible scalar transverse coordinate functions has dimension at most e-v+1, the standard cycle-space dimension of a connected graph (including isolated vertices). Thus the number of independent new dimensions is at most the sum of these cycle ranks.

For v>=5, 2e<=3v-1 gives 4e<=6v-2<=7(v-1). For v=1,2,3,4, simplicity together with b_c>=1 gives e<=0,1,3,5 respectively, which also satisfy 4e<=7(v-1). Equivalently

    e-v+1 <= 3e/7.

Summing gives new affine dimensions <=3m_T/7 = 3|T|/14. The subdivided K4 has v=5,e=7,b_c=1 and achieves equality. This proves sharpness for the ordinary exact-double-incidence attachment class, not for general signed triple systems; the 7/30 general architecture bound above leaves a genuine gap.

## Evidence and scope

[TripleRank110.lean](../sims/TripleRank110.lean) checks six integer inequalities underlying the graph ceiling, per-column estimate, marked incidence budget, path budget, rank ceiling and dimension implication, with strict Lean 4.36.0-rc2, --trust=0 --error=hasSorry. All pass, with only propext and Quot.sound. The combinatorial and linear-algebra arguments above are analytic prose, not fully Lean formalized.

This is a new upper bound on the symmetric-plus-one architecture used in the classical Nathanson construction, not a proof of an unrestricted upper bound on D(k). A scoped literature search for Freiman dimension of MSTD sets and high-dimensional sparse constructions did not locate this signed-triple basis rank method or its coefficient; exhaustive novelty clearance and independent review remain pending. No new complete-original count.
