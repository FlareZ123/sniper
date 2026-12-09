# Four maximum cliques force a larger higher-clique shadow

Agent 8, 2026-12-04. New elementary structural lemma used in the minimum-edge boundary investigation. This is author-level mathematics under the parent's existing invocation, not an additional reviewer identity or original-problem count. No remote write was made.

Write c_k(H) for the number of k-vertex cliques of a finite simple graph H. Binomial coefficients with lower index larger than the upper index are zero.

## Theorem

Let r>=4, let H contain no K_(r+1), and let 3<=k<=r with 2k>=r−1.

1. If H contains at least three distinct K_r, then

       c_k(H)>=3 binom(r,k)−2 binom(r−1,k).             (1)

2. If H contains at least four distinct K_r, then

       c_k(H)>=3 binom(r,k)−2 binom(r−1,k)
                                      +binom(r−3,k−3). (2)

These are lower bounds, with no claim of sharpness in general.

## Proof for three maximum cliques

Choose distinct r-clique vertex sets A_1,A_2,A_3. Let F_i be the family of all k-subsets of A_i, so every member of F_i is a k-clique. Put

    a_ij=|A_i intersection A_j|,  t=|A_1 intersection A_2 intersection A_3|.

Inclusion–exclusion gives exactly

    |F_1 union F_2 union F_3|
      =3 binom(r,k)−sum_(i<j) binom(a_ij,k)+binom(t,k). (3)

Every a_ij<=r−1 because the r-cliques are distinct.

Suppose first that at least two pair intersections have size r−1. Relabel so that a_12=a_13=r−1. Inside A_1, these two intersections meet in at least r−2 vertices, so t>=r−2.

If a_23<=r−2, then necessarily a_23=t=r−2. Their two terms cancel in (3), leaving exactly the right side of (1).

If a_23=r−1, then t is r−2 or r−1. The value t=r−2 would make |A_1 union A_2 union A_3|=r+1. Each A_i would be that union with one distinct vertex omitted. Every pair of vertices of the union lies in at least one A_i: among the three distinct omitted vertices, choose one outside the given pair. Consequently the entire union would be a K_(r+1), a contradiction. Therefore t=r−1. Equation (3) again gives exactly 3 binom(r,k)−2 binom(r−1,k).

It remains to consider at most one pair intersection of size r−1. The other two have size at most r−2, while the triple term in (3) is nonnegative. Hence

    |F_1 union F_2 union F_3|
      >=3 binom(r,k)−binom(r−1,k)−2 binom(r−2,k).

The hypothesis 2k>=r−1 implies

    binom(r−1,k)>=2 binom(r−2,k).

For k<=r−2 this follows from binom(r−2,k−1)>=binom(r−2,k), or their ratio k/(r−1−k)>=1. The boundary cases k=r−1,r follow directly from the zero convention. The last displayed lower bound is therefore at least the right side of (1). This proves the first assertion.

## The fourth maximum clique adds new k-cliques

Let A_4 be a fourth distinct r-clique. For each i=1,2,3 choose x_i in A_4 minus A_i; these differences are nonempty because the sets have the same size and are distinct. Let X={x_1,x_2,x_3}, with h=|X| between one and three.

Every k-subset of A_4 containing X is a clique, and it belongs to none of F_1,F_2,F_3, because it contains x_i outside A_i for each i. There are binom(r−h,k−h) such subsets. For fixed r,k this quantity decreases as h increases, since the ratio at consecutive h is (k−h)/(r−h)<=1. Because k>=3 and h<=3, it is at least binom(r−3,k−3).

Adding these new cliques to the first three families proves (2).

## The order-13 boundary application

For r=7,k=4, the three-clique bound is

    3 binom(7,4)−2 binom(6,4)=105−30=75.

The fourth clique adds at least binom(4,1)=4 more. Thus every K_8-free graph with at least four K_7 has

    c_4>=79.                                          (4)

The separately executed order-13 coefficient/cut analysis leaves exactly two vectors after its new signed cut 8c_2−c_4<=389 is imposed:

    (c_0,...,c_7)=(1,13,58,116,78,57,23,4),
    (c_0,...,c_7)=(1,13,58,117,78,57,23,4).

Both have clique number seven, c_7=4, and c_4=78, contradicting (4). Therefore neither residual vector is graphical. This application uses the newly verified n=13 cut; no n=12 cut constant is reused. The full arithmetic census and other clique-number cases are recorded separately by the parent and `source_scope`.

For reference, the same theorem also gives c_5>=57 and c_6>=23 for four K_7. The two residual vectors meet those weaker bounds exactly, which explains why c_4 is the decisive coordinate here.

## Immediately usable order-14 bounds

For clique number eight, the three- and four-maximum-clique bounds are:

| Coordinate | At least three K_8 | At least four K_8 |
|---|---:|---:|
| c_4 | 140 | 145 |
| c_5 | 126 | 136 |
| c_6 | 70 | 80 |
| c_7 | 22 | 27 |

These follow directly from the theorem and require no new enumeration. They apply at any graph order or edge count as soon as the graph is K_9-free and has the indicated number of K_8.
