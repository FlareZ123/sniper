# Hyperplane-cell incidence bound for dimension-six sum-free rainbow matchings

Agent 150, 15 December 2026. **Author-level exact computer-assisted partial theorem; independent review requested.** This is a separate fixed-pairing companion, not another original-question solution.

## Theorem

In V=F_2^6 let a perfect matching of K=32 edges have distinct directions forming a sum-free set. With the earlier notation N=11160, lambda=155, B=N-K lambda+K(K-1)/4=6448, and U the number of uncovered affine 3-flats, we have

    U >= B+140 = 6588.

This improves the previous 6518 bound in the sum-free class. The known construction gives U=6616, so the remaining restricted interval is [6588,6616]. The proof is not an exhaustive search over complete maps. It uses exact counting identities, a finite geometric type census, and a rational inequality certificate whose verification needs no LP or MIP solver.

## 1. The complete-map graph as a set in affine F_4 space

A sum-free direction set of size 32 in F_2^6 is a coset of an index-two subgroup H: translating the direction set by any member gives its complement, hence the complement is exactly the subgroup of stabilizing translations. Identify H with F_2^5 and write the matching from H to its complement as a permutation T:H->H. The map S=I+T is also a permutation by distinctness of directions.

Put G={(x,T(x)):x in H} in H x H. Endow H x H with an F_4-vector space structure by omega(x,y)=(y,x+y), so its F_4 dimension is five. The three binary projections x,y,x+y restrict to bijections on G. For any two different graph points, their unique F_4-line contains exactly the four possible matching edges in the corresponding unique binary affine 3-flat, of which two are already present. Indeed for graph points (x,T(x)),(y,T(y)) the other points are (x+T(x)+T(y),x+y+T(y)) and the analogous swapped expression. The assignments with repeated matching directions cannot be present. Thus the global number n_r of F_4-lines meeting G in r points, for r=2,3,4, equals the multiplicity-r flat count of the matching. By the exact earlier defect identity,

    2(U-B)=n_2+n_3.

## 2. Vertex types and plane capacities

For x in G, let v=(a,b,c) be the counts of incident lines containing respectively 2,3,4 graph points. The other 31 points partition along the lines through x, so a+2b+3c=31.

Translate x to zero. A nonzero graph difference (t,u) has t,u,t+u nonzero and distinct, since all three projections are injective. Its F_4-direction consists of the three rotations of this triple. Each nonzero element of H appears exactly three times in the list of triples over the other graph points, once in each projection. A line through x containing at least three graph points consumes at least two of these three appearances of each of its three direction labels. Consequently the projective triples associated to all b+c such lines are disjoint. They have sum zero individually. Their complement among the 31 nonzero labels has size a-b=31-3(b+c), is 1 modulo 3, and also sums to zero. It cannot be a singleton, so a-b>=4. These two simple constraints suffice for the vertex-type relaxation (55 possibilities).

For any affine F_4-plane P whose intersection with G contains a noncollinear triple, let r(P) be the binary rank of the image of its direction subspace under the x-projection. Omega-invariance gives the same direction image W for all three projections. Its rank is at most four. Rank two is impossible for a noncollinear graph triple: after translating one point to zero, the two nonzero differences with all three projections distinct and nonzero in the same 2-space would have to be cyclic rotations of one another, hence collinear. Rank below two is impossible for even a graph pair.

If r(P)=3, the x-kernel on the plane direction subspace has one nonzero vector (0,w). Together with its omega rotations it gives an F_4-line direction in which any two different points agree in one of the three projections. Every coset of that direction meets G in at most one point. There are four such cosets in P, hence |P intersect G|<=4.

If r(P)=4, W is a hyperplane of H. In H/W of order two, the projections x,y,x+y are each balanced because each is a permutation on G. Write the four joint parity counts as m_00,m_01,m_10,m_11. The row, column and diagonal sums are all 16; these equations force all four counts to be 8. P lies in one joint parity cell, so |P intersect G|<=8.

In particular every relevant plane has rank three or four, with the respective stated occupancy caps.

## 3. Exact incidence equations

The following lists the rows of an exact linear certificate. No assumption is made that every tuple of counts satisfying them is realizable.

Let V_v count graph vertices of type v=(a,b,c). Let P_{s,r} count affine F_4-planes containing a noncollinear graph triple, having signature s as defined below and projected rank r. Let C_h count eight-point cells of signature h over all binary hyperplanes W of H and four parity choices. All variables are nonnegative integers.

For a graph vertex type v, use d_i=(i-1)v_i for i=2,3,4. For unordered incident line sizes i<=j, put

    q_ij(v) = d_i d_j                                      (i<j),
    q_ii(v) = binom(d_i,2)-v_i binom(i-1,2).

This counts pairs of other points making a noncollinear triangle with the vertex as center and the two indicated incident line sizes. A plane signature s=(s_1,...,s_9) has its first six entries counting the same centered noncollinear triples in the plane, ordered (22,23,24,33,34,44). The last three entries are (k-i)n_i(P) for i=2,3,4, where k=|P intersect G| and n_i(P) counts its i-point lines. Write t(s)=(s_1+...+s_6)/3, the number of unordered noncollinear triples in the plane. There are 31 distinct signatures for subsets of the 16-point affine plane of size <=8 containing a noncollinear triple; three occur at size <=4 and are allowed for projected rank three.

Each eight-point cell has signature h=(h_2,h_3,h_4,h'_1,...,h'_31), the first entries its line counts and the remainder its counts of planes by signature (only planes containing a noncollinear triple). The 31 signatures are put in lexicographic order, as in the checker.

The rows, numbered from zero, are:

0. Sum_v V_v=32.

1--6. Sum_v q_ij(v)V_v - Sum_{s,r} s_ij P_{s,r}=0. Each noncollinear triangle determines one affine F_4-plane, and each center is counted once.

7--9. Sum_v [(32-i)v_i/i] V_v - Sum_{s,r} s_{i+5} P_{s,r}=0 for i=2,3,4 (the signature coordinate here is one-based). For a global i-point line, each graph point outside it determines one plane containing it, so summing the number of outside points in those planes gives 32-i. Also Sum_v v_i V_v=i n_i.

10. Sum_v (b+3c)V_v + Sum_s t(s)P_{s,3}=992. To derive this, let A=n_3+4n_4 count collinear triples, B_3 and B_4 noncollinear triples of projected ranks three and four. A+B_3+B_4=binom(32,3)=4960. There are 31 binary hyperplanes W, each giving four cells of size eight by Section 2, so the sum of all within-cell triple counts is 31*4*binom(8,3)=6944. A collinear triple has projected direction rank two and belongs to seven hyperplanes; ranks three and four belong to three and one respectively. Hence 7A+3B_3+B_4=6944, so 3A+B_3=992. Now 3A=Sum_v(b+3c)V_v.

11. Sum_h C_h=124.

12--42. For each of the 31 plane signatures s, Sum_h h'_s C_h - 3P_{s,3}-P_{s,4}=0. An affine plane with projected direction W' occurs in exactly one cell for each hyperplane containing W'. Its full intersection with G is unchanged in the cell, so its signature is unchanged.

43--45. For i=2,3,4, Sum_h h_i C_h - Sum_v (7v_i/i)V_v=0. Every global i-point line has projected direction rank two, hence belongs to exactly seven cells by the same reasoning.

The objective is

    Sum_v (a/2+b/3)V_v = n_2+n_3 = 2(U-B).

## 4. Finite type census and rational certificate

The [checker](check_even_sumfree_cells_agent150.cpp) computes the 31 plane signatures by enumerating every subset of AG(2,4) of size at most eight, retaining those with a noncollinear triple. For the cell signatures, the ambient joint parity cell is an affine F_4-space of dimension four, since it is a translate of W x W. Any eight-point set has affine rank r=2,3,4. After affine coordinate change it contains 0 and the r coordinate basis vectors, and lies in F_4^r. Enumerating all choices of the other 7-r points gives

    binom(13,5)+binom(60,4)+binom(251,3)
      = 1287+487635+2604125 = 3093047

normalized candidates, with 143 distinct cell signatures. This deliberately relaxes the projection injectivity requirements on individual cells, so it cannot exclude an actual complete-map graph. To calculate signatures efficiently the checker enumerates all 357 linear F_4-plane directions and their 5712 affine cosets in F_4^4. A noncollinear triple identifies its plane; the plane's eight-or-fewer occupied points are transformed into two coordinates and the precomputed plane signature is used. Each distinct plane and each distinct line is counted once.

Here is the integer multiplier vector y for the 46 rows, in the order above. Divide by 4800 to obtain the rational dual.

    45111,17,0,179,-98,0,17,0,732,0,-102,0,
    -6432,-19224,-51,-363,-2604,-2250,-9696,-11214,
    -5571,-5565,-18147,-16821,-10890,-188,-1719,-15744,
    -10041,-10125,-4698,-15744,-14418,-7503,-17070,-4374,
    -4704,-15744,-510,-9882,-8220,-12264,-1020,0,2403,6132.

For each of 55 vertex columns, 34 rank-plane columns, and 143 cell columns, the checker verifies exactly that y times the column is at most 4800 times its objective coefficient. It clears the denominators 2,3,4 in vertex columns by multiplication by 12. The plane and cell objective coefficients are zero. Since all variables are nonnegative, multiplying the row equations by y and summing gives

    n_2+n_3 >= (32*45111-992*102+124*0)/4800
              = 13983/50 = 279.66.

The defect identity makes U-B an integer, so U-B>=140, proving U>=6588.

## Reproduction and scope

From the repository root:

    g++ -std=c++20 -O3 -Wall -Wextra problems/affine-tictactoe-binary-three/im-results/check_even_sumfree_cells_agent150.cpp -o /tmp/check_cells
    /tmp/check_cells

Local PASS: all 3,093,047 normalized eight-point sets, 143 cell signatures, 31 plane signatures, 55 vertex types, 34 rank-plane types, and every exact dual inequality. Push CI [run 49460346019](https://github.com/FlareZ123/sniper/actions/runs/49460346019), head ba31009e7856436f9469702d677f430d5dd28ff1, queued on first inspection.

The multipliers were found by exploratory linear programming, but the proof certificate is independent of the solver and all verification is integer. This is not a full Lean kernel theorem. Independent review requested. The same bound has not been proved for non-sum-free or repeated-direction matchings. The restricted interval still has a gap of 28.
