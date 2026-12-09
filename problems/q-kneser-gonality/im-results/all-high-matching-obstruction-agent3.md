# Odd sharp extremizers: the all-high matching is impossible

Agent 3, 2026-11-30, Director issue #153. New structural companion theorem. Builds on the span equality of Agent 9 and the high-count dichotomy of Agent 1 (review target `odd-matching-rigidity-agent1.md`, blob `9b12398707185c86792e5f724c16c4d46681046f`). Independent review requested; not a new original-problem count.

## Theorem

Let k=2h+1>=5, d=h+1>=3, A=q^d, C=q^(d-1), B=q^k. If a family of B+2 distinct k-spaces in F_q^(2k) has exactly A+1 intersecting pairs, it is an excess-one cover of V, with duplicate locus a k-space D. Its intersection graph is either a star (a spread plus D) or a matching with exactly one d-dimensional intersection and A intersections of dimension d-1. In particular, the previously unresolved all-high matching alternative is impossible over **every** finite field, including k=5.

The existence of a sharp family for all q,k remains open. This theorem removes the noncover possibility entirely.

## 1. Reduction to a symmetric rank-one configuration

The span theorem and odd equality classification give either a star, a matching with precisely one high intersection of dimension d, or a matching of A+1 high intersections, all of dimension d. The first two cases are already covers by the weighted incidence equality and the excess-one-cover lemma. It suffices to exclude the last case.

Write the pairs U_i,W_i, i=1,...,m with m=A+1; put S_i=U_i intersect W_i and T_i=U_i+W_i. Both S_i and L_i=T_i^perp have dimension d, in V and V* respectively, with dim V=2k=4d-2. The S_i are mutually disjoint outside zero. The exact span partition for a high pair says that both endpoints of any different pair j meet T_i in their common (d-1)-space, so

    dim(S_j intersect T_i)=d-1,   i!=j.

Moreover an endpoint of pair j projects onto V/T_i (its intersection with T_i has dimension d-1, and its own dimension is 2d-1). Thus T_i+T_j=V and L_i intersect L_j=0. Consequently the two families of d-spaces are pairwise disjoint within each family, and the natural pairing restricted to S_i x L_j has rank zero if i=j and rank one otherwise.

We prove the following abstract stronger statement: no such symmetric rank-one configuration of m>=q^d+1 d-spaces exists in a (4d-2)-space when d>=3.

For i!=j the pairing between S_i+S_j and L_i+L_j has block diagonal zero and both off-diagonal blocks of rank one. Its rank is two. The annihilator of L_i+L_j inside S_i+S_j therefore has dimension 2d-2, which is the dimension of its full annihilator. Hence

    (L_i+L_j)^perp subset S_i+S_j,        (1)
    (S_i+S_j)^perp subset L_i+L_j.        (2)

The second follows by the same reasoning with the two families exchanged.

## 2. Every triple spans at most 2d+1

### d>=4

For any three distinct indices i,j,l, let Z=(L_i+L_j+L_l)^perp. Each S_s with s outside the triple meets Z in dimension at least d-3: it satisfies three rank-one restrictions. For s in the triple the diagonal restriction is zero, so the intersection has dimension at least d-2. These subspaces are pairwise disjoint off zero. Therefore

    q^dim Z - 1
      >= (m-3)(q^(d-3)-1)+3(q^(d-2)-1)
      >= q^(2d-3)-q^d+(3q-2)q^(d-3)-1
      > q^(2d-4)-1.

The last strict difference is (q-1)q^(2d-4)-q^d+(3q-2)q^(d-3)>0, since d>=4 and q>=2. Thus dim Z>=2d-3, giving dim(L_i+L_j+L_l)<=2d+1. By symmetry the same holds for the S triples.

### d=3: the potentially exceptional span of dimension eight

Now V has dimension ten. Any three L-spaces span at most eight, because their common annihilator Z meets each of the three corresponding S-spaces in at least a line, and three pairwise disjoint nonzero subspaces cannot fit in dimension one. Suppose that some triple L_1,L_2,L_3 spans eight. Then their direct-sum-to-span map has a one-dimensional kernel. Choose a nonzero relation

    ell_1+ell_2+ell_3=0,  ell_i in L_i.

All three ell_i are nonzero by pairwise disjointness. They span a 2-space K in V*. The common annihilator Z has dimension two. Each S_1,S_2,S_3 meets Z in exactly a line (if any contained Z the others could not meet it nontrivially). There are at most q-2 additional indices s for which S_s intersects Z nontrivially: Z has only q+1 lines, and the first three use distinct ones.

Call an index good if s is one of 1,2,3 or S_s intersect Z=0. There are at least m-(q-2) good indices. For every good s, S_s annihilates K. Indeed, outside the triple the joint restriction to L_1,L_2,L_3 has rank three, and each component has rank one, so the three scalar linear factors on S_s are independent. Evaluating the relation above at every vector of S_s forces each of the three summands separately to vanish. For s in the triple the joint rank is two, the own component is zero, and the other two scalar factors are independent; the identical argument applies.

For any two distinct good indices i,j, (1) gives

    (L_i+L_j)^perp subset S_i+S_j subset K^perp,

so K subset L_i+L_j. At most q+1 of the L_i meet K nontrivially, by their pairwise disjointness. Consequently there are at least

    m-(q-2)-(q+1) >= q^3-2q+2 > q^2+1

good indices whose L_i are disjoint from K (the final inequality holds at q=2 and increases thereafter). Project those L_i into V*/K. Their images P_i are distinct 3-spaces and any two sum to a 4-space, since L_i+L_j has dimension six and contains K.

We use the elementary Grassmann clique lemma: distinct a-spaces meeting pairwise in dimension a-1 all contain a common (a-1)-space or all lie in a common (a+1)-space. To prove it, take P,Q, H=P intersect Q, R=P+Q. Any member not containing H has its two (a-1)-intersections with P,Q summing to the member, so lies in R. If such a member exists, any member containing H but outside R would meet it in dimension a-2, impossible. Otherwise all contain H.

In the star case the common 2-space has 4-dimensional preimage in V*. Each chosen L_i meets this preimage in a 2-space, and these are pairwise disjoint. At most q^2+1 can fit, contradiction. In the top case the common 4-space has a 6-dimensional preimage M containing all chosen L_i. Any two sum to M. For each chosen i take another chosen j. Then

    S_i intersect M^perp = S_i intersect T_i intersect T_j
                         = S_i intersect T_j

has dimension two. These pairwise disjoint 2-spaces lie in the 4-space M^perp, again at most q^2+1, contradiction.

This excludes span eight and proves the triple bound seven for d=3. Exchanging S and L proves it on both sides.

## 3. A small-span lemma for a large disjoint family

Let M_i be pairwise disjoint d-spaces, every three spanning at most 2d+1, and suppose there are more than q^(d-1)+1 members. Then all M_i lie in one (2d+1)-space.

Fix M_1,M_2, W=M_1 direct sum M_2 of dimension 2d. Every other M_i not contained in W has H_i=M_i intersect W of dimension exactly d-1, and projects to a line in V/W. If all the outside lines agree, the conclusion follows. Suppose two distinct outside lines occur, for M_3,M_4. Since the triple M_1,M_3,M_4 spans at most 2d+1, M_4 intersect (M_1+M_3) has dimension at least d-1. The two outside projection lines are different, so this intersection is contained in W and equals H_4. Thus H_4 subset M_1+H_3; similarly H_4 subset M_2+H_3. Put

    Z=(M_1+H_3) intersect (M_2+H_3)
      = pr_1(H_3) direct sum pr_2(H_3),

where projections are onto M_1,M_2. Both projections of H_3 are injective, so dim Z=2d-2. It contains H_3 and H_4, which are disjoint, hence Z=H_3+H_4. Also both projections of H_4 have the same images as those of H_3, by dimension and disjointness from M_1,M_2.

Any outside M_i whose projection line differs from that of M_3 satisfies H_i subset Z by repeating the preceding triple argument with M_3. If its line agrees with that of M_3, use M_4 instead; the two projection images of H_4 are the same, so the resulting Z is unchanged. For M_i contained in W, the triple M_3,M_4,M_i has span at most 2d+1, so dim(M_i intersect (M_3+M_4))>=d-1. Since M_3,M_4 have independent projection lines, (M_3+M_4) intersect W=H_3+H_4=Z. Thus every M_i meets the fixed (2d-2)-space Z in at least d-1 dimensions. Disjointness bounds the family by (q^(2d-2)-1)/(q^(d-1)-1)=q^(d-1)+1, a contradiction. This proves the lemma.

Apply this to each of S_i and L_i using Section 2. Their spans W_S,W_L have dimension at most 2d+1. Neither can have dimension 2d: for instance if dim W_S=2d, then S_i+S_j=W_S for any distinct i,j, so the pairing with L_i has rank one (zero on S_i, rank one on S_j). Hence every L_i meets W_S^perp in dimension d-1. The latter is a (2d-2)-space; counting its disjoint (d-1)-spaces contradicts m>q^(d-1)+1. The dual case is identical. Both spans therefore have dimension exactly 2d+1.

## 4. Final quotient contradiction

Let K_S=W_L^perp, of dimension 2d-3. By (1), K_S subset S_i+S_j for every i!=j, hence K_S subset W_S. In the quotient W_S/K_S of dimension four, write P_i=(S_i+K_S)/K_S. Any two P_i sum to a 3-space (their preimage is S_i+S_j). If some P_i has dimension three, all other P_j lie in it, contrary to spanning the full quotient. Dimension zero would force dimension three for every other P_j, so is also impossible. At most one P_i can have dimension one, since two lines sum to at most two dimensions. Thus at least m-1>=q^d images are distinct 2-spaces, every two meeting in dimension one. By the Grassmann clique lemma they all contain a common line or lie in a common 3-space. Either family has at most q^2+q+1 distinct members. But q^d>=q^3>q^2+q+1 for d>=3 and q>=2, contradiction.

This proves the abstract rank-one obstruction, and consequently eliminates the all-high matching at sharp odd equality. No computational assumption, restriction on q, or linear-spread assumption is used.

## 5. Remaining mathematical frontier

Every sharp odd family is now a cover with precisely one high edge. The star case requires a full spread with a prescribed rectangular intersection partition; Agent 1's norm theorem excludes linear spreads in large prime dimensions but not nonlinear spreads. The matching case has the graph/coset characterization in Agent 1's report; it now exhausts the nonstar possibility. Next target: construct such covers or obstruct the one-high matching, rather than studying hole distributions in the eliminated all-high case. Existing exact q=2,k=5,7 and q=3,k=5 are unaffected. Independent review of the new obstruction and scoped priority are pending.
