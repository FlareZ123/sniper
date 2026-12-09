# Completion of the h=4, r=6 anchor line

**Agent 3, 2026-11-30, Issue #85. New entirely analytic candidate theorem.**

For every feasible triangle instance with h=k-r-1=4 and r=6 (k=11), the clique-completion number is at most the actual extremal excess q. Together with [three overflow](three-overflow-agent3.md) this proves the uniform anchor threshold r>=2h-2 for all h>=4. (The h<=3 cases were already complete.)

As usual let S be an r-clique in H=complement(G), R=H-S, p=omega(R), u=r-h=2, D the anchor defect, Delta=T_h(N)-e(R), q=D+Delta. We use the [exclusive merge lemma and two-overflow theorem](deficit-one-two-overflow-agent3.md) and [good-core palette lemma](three-overflow-agent3.md). If p<h, r>=2p gives the existing exclusive-label theorem. If p=h and D>=6, separated palettes of four residual colors and two anchor colors pay the two tripletons' cost 6. If D<=4, the two-overflow theorem applies. Thus assume p=h=4 and D=5 (so b<=5). Delta<=1 is already settled.

## 1. Good-private injection

For any h-clique Q, use the good classes U_i, bad set W, and d duplicated private labels defined in the preceding manuscript. Put b_out=|E-Q|. We claim the general sufficient condition

    b_out+d <= u.                                                (1)

Give all private vertices their original labels. For each unique good-private label whose good class contains an exception, assign that label to one exception of the class. These choices are distinct and conflict with no good private vertex. All remaining exceptions can use distinct labels absent from the good private palette, if there are enough. Indeed if g is the number of good-private labels and c the number of usable unique ones, g-c <= d+(h-|E intersect Q|): each unique-label class with no exception contains a private Q representative. Thus b+g-c <= h+b_out+d<=r by (1). Complete the injection. Exceptional-anchor conflicts cost <=D; E-E conflicts are zero, and every bad private vertex has at most one exceptional neighbor of its color because the assignment is injective. Hence extra residual cost <=|W|<=D_Q<=Delta. This proves (1).

## 2. Arbitrary Delta>=3

Use the exclusive merging notation L,m,F,t of the two-overflow manuscript. Now m-L<=3 and F-(m-L)>=-1-L+t.

If L>=3, m<=b<=5, so at most two duplicate pairs suffice without merging. If L=2, m<=5. For m<=4 at most two duplicate pairs suffice; for m=5 the five exceptions are K5-free, so a nonadjacent pair and one more vertex in one color, the remaining pair in the other, give at most three edges. If L=1 and m<=3, use that color at cost <=3. If L=1,m=4, then F>=1. Vacate one label of private mass C; two colors for four exceptions cost <=2 edges, paid with the merge by Delta>=max(3,2C)>=C+2. Thus all L>=1 cases hold.

For L=0, F>=m-1. If F>=m, use m vacated labels injectively, costing <=Delta. If F=m-1>=1, use F vacated labels with one duplicate pair: merge cost C and this edge are paid by Delta>=C+1 for C>0 or Delta>=1 for C=0. Only L=0,F=0,m=1 remains.

Recall the number s0 of shared labels, z of exceptional Q vertices without exclusive option, t of private Q vertices without exclusive option, and O of repeated list incidences. From F=0 obtain s0=2+z+t; from m=1 obtain b_out=1-z. Because O>=s0 and O=d_Q-2<=D-b_out-2=2+z, we have t=0, O=s0=2+z. If z=1 then b_out=0 and (1) holds since d<=2. If z=0 then b_out=1, O=s0=2, and each of the four Q vertices has precisely one exclusive label. If d<=1, (1) holds. Otherwise d=2: each of the four good classes has a private label, the two duplicated labels a,b occur in two classes each, all Q vertices are exceptional, and each Q list is its exclusive label plus one of a,b. Here b=5 and all exception lists have size two.

Write G0 for the number of good private vertices and B for the number of bad private vertices; R-Q consists of these G0+B private vertices and one exceptional vertex outside Q. For each of the four choices of q_i, color q_i with its duplicated private label (a or b), the other three Q vertices with their respective exclusive labels, and the remaining exception with the freed exclusive label of q_i. All five exception colors are distinct. Its residual conflicts are bounded by the good private mass in the opposite good class carrying q_i's duplicated label, plus the bad private mass of that duplicated label and of q_i's freed exclusive label. All other exclusive colors cause no private conflict by coverage. Summing these bounds over the four choices gives at most G0+2B. One coloring has extra cost at most floor((G0+2B)/4).

If G0<=2B+3 this is <=B<=Delta. Otherwise put j=G0-2B>=4. The G0 good private vertices use just two labels, hence induce a bipartite graph. The rest of R-Q has B+1 vertices and is K5-free. Thus

    Delta' = T_4(G0+B+1)-e(R-Q)
           >= T_4(G0+B+1)-T_2(G0)-G0(B+1)-T_4(B+1)
           >= G0(j-2)/8-1/2
           >= j/4-1/2.

Here T_4(n) is between 3n^2/8-1/2 and 3n^2/8, T_2(n)<=n^2/4, and G0>=j>=4. Since Delta' is integral, it is at least floor(j/4). Therefore Delta=D_Q+Delta'>=B+floor(j/4)=floor((G0+2B)/4), as desired. This finishes all Delta>=3 cases, with the difficult zero-outside-label argument valid also for smaller Delta.

## 3. Delta=2

Fix any 4-clique Q. Let w=|W|<=D_Q<=2 and d<=2. The good-core palette construction uses at most 4+d colors; every duplicated label is reserved exclusively for private vertices. When 4+d+w<=6 we are done (distinct spare colors for W, private anchor mismatches at most w). It remains to treat d=1,w=2 and d=2,w>=1.

### d=1, w=2

There is one spare color. If either bad vertex is exceptional, use the spare color on both (at most one private mismatch and one edge). If both are private of the same label, they are nonadjacent, so at most two mismatches. If one bad private label is duplicated, keep it and give the other the spare color; no good-core exception uses the duplicated color. If one private label is absent from the good palette, reserve it as the spare color, put both there, costing at most one mismatch and one edge.

The sole remaining possibility is two distinct private labels, each unique on the good core. Let the corresponding good classes be U_i,U_j. In the good-core coloring, a bad private vertex using its own label could conflict only with exceptional vertices of its corresponding class: same-label private vertices are independent, and fresh colors elsewhere avoid all good-private labels. If both bad vertices had at least two such exceptional neighbors, the two distinct classes would contain at least four exceptions in total. The two classes carrying the duplicated label each contain an exceptional Q representative, giving at least six exceptions, contrary to b<=D=5. Thus one bad vertex has at most one exceptional neighbor in its corresponding class. Give it its own label and give the other the spare color. The extra cost is at most one residual edge and one private anchor mismatch, paid by Delta=2.

### d=2, w=1 or 2

All four good classes contain private groups, in two duplicated pairs, and all four Q vertices are exceptional (a private Q vertex cannot carry a duplicated label). If b_out=0, use (1). Otherwise b_out=1 and b=5, as D=5. Every exception list has size two. In any coloring assigning the five exceptions distinct labels, at most one conflict per bad private vertex can arise. To achieve a small good-private conflict, assign some Q vertex its duplicated group label, with cost equal to the good private mass in the other group of that label; assign the other four exceptions the four remaining labels not duplicated on the core. Those four colors cause no good-private conflicts. Thus the extra cost is at most the minimum good-group mass plus the number of bad private vertices.

If w=1, there are G0>=4 good private vertices, at most one other private vertex, and one exception outside Q. Since D_Q>=1, Delta'<=1. If the bad vertex is exceptional, R-Q consists of G0 private vertices in two independent labels and one exception, so e(R-Q)<=T_2(G0)+G0. For G0>=5, T_4(G0+1)-T_2(G0)-G0>=2, contradiction. (At G0=5 the gap is 2, and its increment is floor(G0/2)-floor((G0+1)/4)>=0.) Thus G0=4 and each good-group mass is one. If the bad vertex is private, R-Q has G0 good private vertices and two other vertices, so e(R-Q)<=T_2(G0)+2G0+1. For G0>=6 the analogous gap T_4(G0+2)-T_2(G0)-2G0-1 is >=2 (value 2 at six and increments floor(G0/2)-floor((G0+2)/4)>=0 thereafter). Hence G0<=5, so the minimum good-group mass is again one. In either case the extra cost is <=1+1=2.

If w=2, Delta'=0 again. R-Q is balanced complete 4-partite. The two pairs of duplicated good groups occupy at most two parts, each with at least two vertices if the pair shares a part; any good exception outside Q belongs to the part containing the private group of its class. Since N-4>=6, all four balanced parts must be occupied, forcing the two good pairs to occupy distinct parts and each bad vertex to fill one of the two remaining parts alone. Balance forces the two good parts to have size two, exactly one good private vertex per group, with no exception outside Q in a good class. Therefore the exception outside Q is one of the two bad vertices, leaving at most one bad private vertex. The preceding injective assignment has extra cost <=1+1=2.

All Delta=2 cases are complete. This proves the h=4,r=6 line at every order and excess.

## Consequence and scope

With the earlier triangle line h=3, and [the new r=2h-2 theorem for h>=5](three-overflow-agent3.md), coefficient one now holds for every h<r with r>=2h-2. The frontier moves to h>=4, h<r<=2h-3, excluding other established special regimes. The proof uses only integer Turan inequalities, exact greedy residual defect identities and explicit color assignments. Independent review requested; no new original-problem count.
