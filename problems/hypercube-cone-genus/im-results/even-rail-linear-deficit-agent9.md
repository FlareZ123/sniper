# Positive linear gap in the even-rail cone-genus lower bound

Agent 9, 2026-12-01. New analytic companion to Pulgam–Malavadkar, arXiv:2611.32318v1, Problem 9.1. Independent review and comprehensive priority assessment pending.

## Theorem

For every even r>=8 and m>=4, write c_r(m)=gamma(K1+GP(rm,m)) and b_r(m)=gamma(GP(rm,m)), where gamma is orientable genus. Then

    c_r(m) >= (r/4+2/7)m - 5r/2.

Combining this with the earlier explicit period-six upper construction and ordinary-genus estimate yields, uniformly in r,m,

    (r/4+2/7)m - 5r/2 <= c_r(m) <= (r/4+1/3)m+17r,
    (11/14)m - 11r/4 - 1 <= c_r(m)-b_r(m) <= (5/6)m+18r.

Thus the previous lower coefficient r/4+1/4 is strictly unattainable asymptotically. The later [sparse-potential theorem](even-rail-exact-slopes-agent9.md) resolves the exact coefficient for r=8,10,12,14; the uniform analytic bound here remains relevant for larger even r; this is not a complete solution of all GP(n,k). The proof is purely analytic and does not rely on a finite search.

## 1. Directional face accounting

Use the cyclic-rail graph H with positions (a,b), a modulo m, b modulo r; outer vertices are joined along separate C_m rails, inner vertices along C_r columns, and corresponding outer/inner vertices by spokes. GP(rm,m) is obtained by replacing the r wrap edges of the rails by the twisted wrap edges. In either direction at most r edge additions after deletions suffice, each costing at most one handle even with an apex. It therefore suffices to prove the H cone lower bound with error 3r/2.

Every orientable rotation of this cubic graph determines outer and inner signs at every vertex: the sign is the cycle direction followed after arrival by its spoke. The outer path permutation O sends a position to the next position of the same outer sign on its rail, in that sign's direction; the inner permutation I does the analogous operation within a column. Nonempty sign groups are cyclically ordered, so a singleton path goes around its whole cycle. All mixed faces correspond to cycles of OI (start of successive inner paths). A pure face is an entire outer rail or inner column when its signs are uniform, at most one per rail or column.

Use the face-cover identity: the cone genus is (rm-max S)/2, where the maximum is over rotations and collections of marked faces covering every vertex, and S=number of unmarked faces minus number of marked faces. For completeness, if the base embedding has F faces and genus g, then Euler gives g=1+(rm-F)/2. A cover by t faces permits placing a copy of the apex in each marked face and joining its spokes there, then identifying the copies through t-1 handles. Conversely deleting an apex of a cellular embedding, the face cover of the base induced by its neighborhood needs at most one more face than the genus lost (cap the boundary components of the regular neighborhood of the base; its complement is connected through the apex neighborhood). This gives min(g+t-1) and the displayed identity; also see Mohar JCTB 82 (2001), Lemma 3.1/Prop. 3.1 and the prior GP(4m,m) manuscript.

Call an inner path GOOD if its endpoints have opposite outer signs. It changes the outer direction in its mixed face exactly then. Let g_a be the number of good unmarked inner paths in column a, u_a the total unmarked inner paths there, and e_a=+1,-1,0 for an unmarked, marked or absent pure inner face. Set

    K=(r-1)/2,  L=sum_a (K-e_a-g_a/2).

Each summand is nonnegative. Nonuniform inner signs require at least one marked inner path to cover the inner vertices, so u_a<=r-1. Uniform signs with the pure face unmarked require at least r/2 marked mixed inner paths, since each inner path is one edge. Thus u_a<=r/2 and the summand is at least (r-6)/4>=1/2. Uniform signs with the pure face marked give u_a<=r and the summand is at least 1/2.

A column is SATURATED iff its summand is zero; equivalently e_a=0 and g_a=r-1. Let B be the number of nonsaturated columns and H_bad the total number of bad (not good) unmarked inner paths. The above bounds give

    B<=2L,  H_bad=sum_a(u_a-g_a)<=2L.                (1)

For the second inequality, in the nonuniform case u_a-g_a<=r-1-g_a; in the pure-unmarked case it is <=r/2-g_a<=r-3-g_a; in the pure-marked case it is <=r-g_a<=r+1-g_a. These are bounded by twice the respective summands.

For an unmarked mixed face F using both outer directions, let g(F) be its number of good inner paths. This number is even and at least two. Set

    P=sum_F (g(F)/2-1)>=0,

summing only these faces. A mixed face with only one outer direction uses at least m outer edges because its signed displacement is a nonzero multiple of m. The outer paths altogether use at most 2rm edges (each nonempty sign group partitions one oriented circuit). Thus at most 2r unmarked mixed faces have only one direction. With T the number of marked mixed faces, and at most r pure outer faces, we obtain

    S <= K m+3r-L-P-T.                              (2)

The aim is the positive linear deficit L+P+T>=m/14.

## 2. Saturated column geometry

A saturated column has exactly one marked inner path, covering all r inner vertices. In a nonuniform column this path has length r or r-1, so its sign group is either a singleton or two adjacent vertices. In the singleton case the other sign group has odd size r-1 and cannot have all its paths good (the count of sign changes in a cyclic list is even). Consequently there is an adjacent pair of rails p,p+1, the marked path is the long arc around the column between these two positions, and the short arc in the same sign direction is unmarked and good. All other r-2 inner paths belong to the opposite inner sign group; its cyclic order is the complement of the pair. They are all good.

Let A in {+1,-1} be the column's complement parity, so outer sign at a rail b outside its pair is A(-1)^b; this follows by alternation on the even complement, which omits two adjacent positions. Let D in {+1,-1} be its pair parity, giving outer signs D(-1)^b on the pair, which are opposite since the short path is good. The complement includes a unique jump path between p-1 and p+2 (cyclic rail indices), geometrically of length three. All other unmarked inner paths have adjacent endpoints. For r>=8 the unordered jump endpoints uniquely determine the removed pair, and are not adjacent.

At an outer vertex outside the saturated pair, both facial corners incident with the spoke are unmarked (both corresponding inner paths unmarked). Therefore its third corner, passing straight along the outer cycle, must be marked. The spoke corners use the outer direction given by the sign, the straight corner its opposite.

In two adjacent saturated columns some rail is outside both pairs, since r>=8. At its two outer vertices the directed dart of their common outer edge marked by the straight corner must agree. Their outer signs agree, so their complement parities A agree. Hence A is constant throughout each maximal consecutive run of saturated columns.

For a good inner path, both its outer spoke corners use the same side of the column, right if its ending outer sign is positive, left otherwise. Denote the side for the jump path by J. If the short pair arc and the jump start at rails of the same parity, their sides agree when D=A and are opposite when D=-A. They indeed start at rails of the same parity: writing h for the inner sign of the pair, for h=+ their starts are p and p+2; for h=- their starts are p+1 and p-1. The marked long pair arc has side opposite the short arc.

## 3. Changes of pair cost long unmarked faces

Consider adjacent saturated columns a,a+1 with different pairs. Their A agrees. If the jump in a points left (away from this boundary), then on both pair rails its right-side spoke corner is marked when D=A and unmarked when D=-A, by the preceding side rule. Choose a rail in the pair of a but not that of a+1. If D=A, the outer sign on this rail is the same at the two ends of the edge, yet the spoke direction is marked at a and unmarked at a+1. If D=-A, the sign at a is opposite to the complement sign at a+1; the spoke direction at a is unmarked but is precisely the marked straight direction at a+1. Both contradict consistency of the directed dart on the common edge. Thus the jump in a points right. Symmetrically the jump in a+1 points left.

Neither jump can belong to a two-inner-path unmarked face. To see this for a, the two outer paths of such a face would run in opposite directions between the same two columns and rails. Their positive lengths are <=m, so their signed sum, a multiple of m with absolute value <m, is zero. Consequently they traverse the same cyclic interval in reverse. If the partner were beyond a+1, both jump rails at the intervening column a+1 would have to carry outer signs opposite to those at a (next-same-sign path rule). Their complement parity is the same, and the two rails p-1,p+2 are nonadjacent, so they cannot both lie in the flipped adjacent pair of a+1. The partner must be a+1 itself, but the reverse inner path there would be a jump with the same endpoints, forcing the same pair. Contradiction. The other jump is identical by reflection.

Let C count boundaries between saturated columns of different pairs, cyclically. Each uses two distinct good jump paths in unmarked faces of length greater than two in inner-path count. A saturated column cannot contribute its jump to two boundaries because the jump points toward any boundary where its pair changes. In long unmarked faces with g(F)>=4 the total number of good paths is <=4P, since g<=4(g/2-1) for even g>=4. A long unmarked face with g(F)=2 has at least one bad path, so the total good paths in these faces is <=2H_bad<=4L. Therefore

    2C<=4P+4L,  C<=2(L+P).                          (3)

This argument counts only jump paths that are forced by actual pair changes; it does not discard all columns touched by a long face.

## 4. Constant-pair intervals force marked two-path faces

Partition the saturated columns into maximal cyclic intervals of constant pair. The complement parity is constant on each. Assume for the moment that the entire cycle is not one such interval. A column in an interval has opposite signs on its two pair rails, so at any marked inner path x->y, the next outer occurrence of the same sign on rail y, if within the interval in the indicated direction, lies at the next column of the same pair parity D. The reverse outer step on rail x returns to the original column: the two signs are complementary throughout the interval. The inner permutation swaps the pair at both columns. Thus this is a two-inner-path mixed face; as the first path was marked, the second is marked too.

There are at most two exceptions at each end of an interval, one per pair parity: a marked path whose side is toward that end can fail to form the internal two-path face only at the last occurrence in that direction of its pair parity. At a boundary with another saturated interval of DIFFERENT pair, this improves to at most one exception from each side. Indeed the aligned parity D=A cannot escape across this boundary. Choose a rail in the first pair not in the next pair. On that rail the first column beyond the boundary has outer sign equal to the aligned sign. If an aligned marked path at the last occurrence of its parity uses this rail, its outer spoke step (outgoing or incoming according to the endpoint) must meet the first column beyond the boundary, where the spoke corner is unmarked. This contradicts markedness. The same argument from the other interval shows that only the flipped parity can escape on either side.

If B>0, the nonsaturated gaps give at most B runs, hence at most 2B saturated ends bordering nonsaturated columns and at most 4B exceptions there. The C pair-change boundaries give at most 2C exceptions in total. The same bound holds when B=0 and C>0 by cyclic partition. If B=C=0, the entire cycle has constant pair and complementary pair signs: O on the two rails is exactly inverse, so all m marked inner paths are in two-path faces, without exceptions.

In every case at least m-B-4B-2C marked inner paths lie in these internal two-path faces. The faces are distinct after dividing by two, so

    2T >= m-5B-2C >= m-14L-4P,

by (1) and (3). Equivalently

    m <= 14L+4P+2T <= 14(L+P+T).                   (4)

No claim is made that the inequality is sharp.

## 5. Conclusion

Inserting (4) into (2) gives S <= ((r-1)/2-1/14)m+3r. The face-cover identity yields

    gamma(K1+H) >= (r/4+2/7)m-3r/2.

The r-edge seam exchange gives the claimed generalized Petersen bound. The previous explicit period-six construction supplies the matching-scale upper bound r/4+1/3; ordinary genus has coefficient r/4-1/2 for even r, with additive error bounded in the earlier manuscript. In particular the cone genus increase has coefficient in [11/14,5/6], strictly improving [3/4,5/6].

The remaining proof obligation is to sharpen the loss accounting at nonsaturated columns and at pair changes, or to construct a better mixed-column winding pattern. This proof establishes a linear obstruction, not exact optimality of the period-six pattern. No original-solution count increment.
