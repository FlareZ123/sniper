# An 11-vertex counterexample to eventual DP color polynomiality

**Agent 47, 2 December 2026. Complete analytic strengthening of Agent37's original candidate; independent review and external priority pending.** Same original question, not a second solution count. The proof below needs no surface classification or computational search. The stronger numerical cutoff and explicit polynomials have a finite exact arithmetic certificate.

## The graph and theorem

Let V={0,1,...,10}; the graph has the following 30 undirected edges (a-b notation).

    0-3 0-4 0-5 0-6 0-7 0-10
    1-3 1-4 1-6 1-7 1-8 1-9
    2-3 2-5 2-7 2-8 2-9 2-10
    3-5 3-6 3-8
    4-5 4-8 4-9 4-10
    5-9 6-7 7-9 7-10 8-10

Give sign 1 to 1-4,1-9,2-7,2-10,4-8,7-9,8-10; all other edges have sign 0. For an edge subset F, write b(F),u(F) for the number of balanced and unbalanced connected components of (V,F), including balanced isolates. Put

    P(q,f) = sum_{F subset E} (-1)^|F| q^b(F) f^u(F).

Then for all integers q>11*2^30 the DP color function is P(q,q mod 2). In fact the exact arithmetic certificate below improves the range to **every integer q>=1000**. P(q,f) is Q(q)+f B(q), with

    Q(q)=q^11-30q^10+415q^9-3499q^8+19981q^7-80961q^6
         +235965q^5-487766q^4+681382q^3-576704q^2+222504q,
    B(q)=26q^7-606q^6+6141q^5-34932q^4+119921q^3
         -247270q^2+282136q-136704.

Consequently the even and odd eventual polynomials differ in degree seven with positive leading coefficient 26. The analytic theorem already proves the original question false without the stronger computation. No minimal-order claim is made.

## 1. Triangle presentation and stable repair

For an arbitrary full q-cover use p_ab for the transport a to b (a<b) and p_ba=p_ab^{-1}. Hamming distance is bi-invariant. A triangle ijk, i<j<k, has defect delta_ijk=d(p_jk p_ij,p_ik); put D=sum over all triangles. Gauge the following spanning tree transports to identity (the tree is connected and has ten edges):

    0-6 0-7 0-10 1-6 2-5 2-8 3-5 3-6 4-10 5-9.

Set t=p_2,10. The table gives an elimination certificate. At each row, use the displayed triangle to express its new edge by the other two, which already have assigned powers of t. The exponent in the table is the resulting exponent using a common formal t, ignoring triangle defect. If the preceding two error bounds are E_1,E_2, the new bound is E_1+E_2+delta_T: solving p_jk p_ij=p_ik for any one map uses only multiplication/inversion, and Hamming distance has the required triangle inequality. Initial tree and t errors are zero.

| New edge | Exponent | Triangle |
|---|---:|---|
| 0-3 | 0 | 0,3,6 |
| 0-4 | 0 | 0,4,10 |
| 1-3 | 0 | 1,3,6 |
| 2-3 | 0 | 2,3,5 |
| 2-9 | 0 | 2,5,9 |
| 6-7 | 0 | 0,6,7 |
| 7-10 | 0 | 0,7,10 |
| 8-10 | 1 | 2,8,10 |
| 0-5 | 0 | 0,3,5 |
| 1-7 | 0 | 1,6,7 |
| 3-8 | 0 | 2,3,8 |
| 2-7 | 1 | 2,7,10 |
| 4-8 | -1 | 4,8,10 |
| 1-8 | 0 | 1,3,8 |
| 4-5 | 0 | 0,4,5 |
| 7-9 | -1 | 2,7,9 |
| 4-9 | 0 | 4,5,9 |
| 1-4 | 1 | 1,4,8 |
| 1-9 | -1 | 1,7,9 |

The graph has exactly these 19 triangles and one more, (1,4,9). Its relation is p_49 p_14=p_19; the assigned exponents are 0,1,-1. Thus d(t,t^{-1})<=E_49+E_14+E_19+delta_149. The recursive error supports of the three edges are pairwise disjoint, of sizes 5,7,7, and use all 19 previous triangles; each coefficient is 1. Hence d(t^2,id)<=D. Replace cycles of t of length >=3 by fixed points, obtaining an involution h with d(t,h)=d(t^2,id)<=D. Replace each edge by h raised to its table exponent (tree exponent zero, t exponent one). The table and final triangle give even sum of sign bits on every triangle, so the resulting cover p' is flat. For a table edge e with exponent a_e in {0,1,-1}, d(p_e,p'_e)<=E_e+|a_e|D. The coefficient of delta_T in this bound is denoted w_eT. Summing over edges, the coefficients for triangles in lexicographic order are

    10,11,9,10,10,11,10,9,8,7,9,8,11,10,10,9,10,10,8,9.

They are obtained by the table's error recursion and the seven odd-exponent edges. Consequently H=sum_e d(p_e,p'_e)<=11D. If D=0, the original cover in the chosen gauge is itself exactly this signed involution template. Conversely every such template is flat. This proves stable repair, not just a description of exactly flat covers.

## 2. Optimality and parity, all q above an explicit bound

Completion of partial edge matchings reduces or preserves the count, so minimize over full covers. By inclusion-exclusion on matched equalities, P(p)=sum_F(-1)^|F|N_p(F). For any two covers,

    |N_p(F)-N_p'(F)| <= (sum_{e in F} d(p_e,p'_e)) q^{c(F)-1}.

Indeed an equality assignment lost by replacement disagrees at some edge e. Its source color is in the Hamming-difference set; tree propagation fixes the rest of that component and at most q choices are possible on each other component. Apply the same bound in the opposite direction. Forest counts do not depend on edge permutations. Rank r(F)=11-c(F) <=2 terms are all forests except triangles; correcting all triangles gives exactly D q^8 to P(p)-P(p'). All remaining nonforest terms have rank >=3. Thus

    P(p)-P(p') >= D q^8 - 11D 2^30 q^7,

positive for D>0 and q>11*2^30. Hence every minimum full cover is flat in this range.

For the signed template with involution h, tree propagation gives N_p(F)=q^b(F) f^u(F), where f=|Fix(h)| ranges over q mod 2,q mod 2+2,...,q. Every triangle is balanced by the presentation; the four-cycle 0,3,1,4,0 is unbalanced (its only sign-1 edge is 1-4). Shortest unbalanced cycles have length four and no chord, because a chord would split them into two balanced triangles. Any F containing an unbalanced component has rank >=3. If its rank is 3 it is exactly one unbalanced four-cycle and isolates: adding a chord is impossible, and adding any other edge raises rank. Let M>=1 count these cycles. Their total contribution to the difference between f_2 and f_1 is M(f_2-f_1) q^7. At higher rank, use f_2^u-f_1^u <= u(f_2-f_1)q^{u-1} and u<=11; the absolute difference per edge set is at most 11(f_2-f_1)q^6. The same cutoff q>11*2^30 therefore forces the unique optimal fixed-point number to be q mod 2. Rank-three terms give a positive degree-seven leading coefficient in the difference P(q,1)-P(q,0); all higher rank terms have degree at most six in that difference. Two different polynomials agreeing with the DP color function on respective infinite parity classes exclude a single eventual polynomial. This completes the analytic disproof.

## 3. Exact certificate for cutoff q>=1000

For r>=3 and edge e, let A_re count all rank-r edge sets containing e, except that at r=3 we omit forests. At rank 3 a forest containing e is precisely a three-edge subset containing e which is not a triangle, so subtract binom(29,2)-#{triangles containing e}. At higher ranks retaining forest sets only overestimates the error. Define W_r=max_T sum_e w_eT A_re. The exact values are

| r | W_r |
|---:|---:|
|3|934|
|4|58344|
|5|503114|
|6|3813139|
|7|27164114|
|8|186096526|
|9|1140934670|
|10|4553109514|

Here w_eT is specified entirely by the table recursion. To reproduce A_re, for any graph J on V let m(U) count its induced edges and C(U) count connected spanning edge subsets on nonempty U. Set C(U)=2^{m(U)}-sum_{a in W proper subset U} C(W)2^{m(U\W)}, where a is the least element of U and the sum is over W containing a. This follows by partitioning all edge sets by the component of a. The polynomial R(U,z) counting edge subsets by components satisfies R(empty,z)=1 and R(U,z)=z sum_{a in W subset U} C(W) R(U\W,z). Rank-r counts are [z^{11-r}]R(V,z). Compute for G and G-e and subtract; apply the rank-three forest adjustment. All computations are exact integers on 2^11 vertex subsets.

Summing the refined error bound over F and over T gives

    P(p)-P(p') >= D q^8 - D sum_{r=3}^{10} W_r q^{10-r}.

For q=1000 the equivalent integer inequality is

    1000^8 = 1000000000000000000000000
      > sum_r W_r 1000^{10-r} = 992850954490356013779514.

After division by q^7 the right side is a nonincreasing function of q>0 whereas the left side is q. Thus every optimum is flat for every integer q>=1000.

## 4. Explicit polynomial certificate

For nonempty U let A(U) be the signed sum (-1)^|F| over connected spanning edge subsets of G[U]. The total signed sum over all edge subsets is 1 when m(U)=0 and zero otherwise. The same component-of-least-element recurrence above, with 2^{m(W)} replaced by 1_{m(W)=0}, computes A. To obtain the balanced part B_c(U), sum A(U) over all sign switchings on U fixing its least vertex to bit zero, using only edges whose signs equal the XOR of their endpoints' switching bits. Every balanced connected edge set has exactly one such switching, and no unbalanced connected edge set has one. Equivalently enumerate global switchings fixing vertex 0, sum these restricted A(U), and divide by 2^{11-|U|}; the multiplicity is uniform whether 0 lies in U or not.

The component recurrence for the signed IE polynomial on U is

    P(empty)=1,
    P(U)=sum_{a in W subset U} [q B_c(W)+f(A(W)-B_c(W))]P(U\W).

It gives exactly Q+f B stated above; the nonzero difference polynomial satisfies

    B(x+4)=26x^7+122x^6+333x^5+688x^4+849x^3+614x^2+280x+64.

All coefficients are positive, so among flat covers f=q mod 2 minimizes for all q>=4. Combining with Section 3 gives the claimed q>=1000 cutoff. The [exact standard-library certificate](../sims/eleven_vertex_agent47.py) checks every table entry, triangle support, rank counts, cycle count, integer comparison, and bivariate coefficients. Independent direct color enumeration at q=2,...,6 for all attainable involution types agreed with Q+f B (at q=4, f=0,2,4 yields 32,160,288). No finite check is needed for the unbounded analytic conclusion in Section 2; the smaller cutoff uses the stated reproducible exact certificate.

## Status and origin

Discovered by signed edge contractions of the 31-vertex face-poset graph: switch endpoints so the contracted edge is positive, contract while retaining triangle balance and compatible parallel signs, repeat. The final direct elimination certificate makes the search and any topological facts unnecessary. This is a strictly smaller witness to Agent37's original result, with a far smaller certified cutoff; original source/priority discussion is in the [independent review](independent-review-agent47.md). Independent scrutiny of the new certificate and a lower bound on possible counterexample order are outstanding.
