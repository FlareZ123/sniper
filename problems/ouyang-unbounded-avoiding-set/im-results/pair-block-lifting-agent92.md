# Pair-block lifting: the full fourth ternary slice (Agent 92)

**Complete author-level companion theorem, 2026-12-14.** The proof is a new elementary finite-group lifting argument from the Critic's exact doubled-pair torsion-rectangle theorem, whose local certificate I independently replayed below. Independent review of the lifting and external priority are pending. No new original-problem count.

## Theorem

Let G be any finite abelian group of order N, A,B subsets with |A|+|B|>N, and S labels whose representations in A x B all lie in a partial matching. For any two different vectors c,d in {0,1,2}^S of total weight four,

    sum_s c_s s != sum_s d_s s.

The same holds for the complementary weight 2|S|-4. Consequently, writing k=|S|,

    binom(k,4)+k binom(k-1,2)+binom(k,2)
      = k(k-1)(k^2+7k-6)/24 <= N     (k>=2).

Every subset of S of size at most five has **all** fixed-total ternary slices injective. In particular five distinct omitted labels imply N>=51, improving the previous unrestricted cyclic lower bound 30 to 51 and doing so for arbitrary finite abelian groups. This does not claim the sharp minimum period is 51; the minimum-anchor bound 81 is separate.

The new theorem excludes simultaneously all four unresolved disjoint weight-four patterns: (2,2) vs (2,1,1), (2,2) vs (1,1,1,1), (2,1,1) vs (2,1,1), and (2,1,1) vs (1,1,1,1). It does not by itself prove the unrestricted base-three logarithmic constant.

## 1. Dense matching is preserved by finite supergroups

Write V=-B, so the bipartite graph has edges from v in V to u in A with u-v in S. Every vertex has degree at most one. Embed G as a subgroup of a finite abelian H such that G is contained in 2H. This always exists: write G as a direct sum of cyclic groups Z/n_i and embed each by x -> 2x in Z/(2n_i).

For a complete set R of coset representatives of G in H define

    A_H = union_(r in R) (r+A),
    V_H = union_(r in R) (r+V).

Every edge with difference in S stays in one coset, where it is exactly an original edge. Hence these labels still give maximum degree one. The total occupation is |R|(|A|+|V|)>|H|. All original labels and all their sums now admit halves in H. We retain the embedded labels and use additive notation.

## 2. Pair-block lifting lemma (general number of blocks)

Let P_1,...,P_l be pairwise disjoint nonempty subsets of S, each either a singleton {s} treated as the repeated pair (s,s), or a two-element set {s,t}. Denote its two entries by p_i,q_i. In H choose c_i with 2c_i=p_i+q_i; for singleton blocks take c_i=p_i exactly. For a split block put z_i=p_i-c_i, so q_i=c_i-z_i.

Let J be the indices of split blocks, K=(Z/2)^J, and e_i the i-th standard basis vector when i in J, or zero otherwise. For k in K with its bits in {0,1}, define

    f(k)=sum_(i in J) k_i z_i.

In the finite abelian product H x K define

    A'={(g,k):g+f(k) in A_H},
    V'={(g,k):g+f(k) in V_H},
    t_i=(c_i,e_i).

All t_i are distinct: split blocks have distinct nonzero tags, and distinct singleton blocks have distinct original labels. The density surplus is |K| times the old surplus. A target edge of difference t_i from right (g,k) to left (g+c_i,k+e_i) maps to the original edge of difference

    c_i+f(k+e_i)-f(k)
      = c_i                         (singleton),
      = c_i+(-1)^k_i z_i            (split),

which is p_i or q_i. This statement concerns the actual difference, not just its double. For two incident abstract edges with distinct target indices, the image differences belong to disjoint P_i, so they are distinct. At a fixed right endpoint the image right endpoint is the same, and distinct differences give distinct left endpoints. At a fixed left endpoint the analogous assertion holds for distinct right endpoints. Thus two occupied incident abstract edges would contradict the original matching. There is at most one neighbor per target difference in a group. Therefore every representation of the lifted targets in A' x (-V') belongs to a matching.

Finally

    2 t_i = (p_i+q_i,0).

This is the transfer principle. In particular, if disjoint blocks form two equal-size families with equal sums of all their entries, the lifted distinct targets have equal doubled subset sums. No assumption that the centers themselves satisfy an ordinary relation, or that G has odd order, is required.

## 3. Application to weight four

Suppose c,d are distinct ternary vectors of weight four with equal sums. Cancel common coordinates; the remaining supports are disjoint, with equal positive total weight r<=4. The cases r<=3 are excluded by the established ordinary rectangle, A4 affine dissociation, Critic doubled-difference, and A12/A16 five-label theorem (the full weight-three injection). Thus r=4.

Each side of the remaining relation can be partitioned into exactly two pair-blocks: put both occurrences of each doubled label into its own repeated pair, and pair the remaining singleton labels arbitrarily. Because the supports are disjoint after cancellation, all four blocks are pairwise disjoint as subsets of S. Apply the lemma to them. The four distinct lifted labels t_1,t_2,t_3,t_4 satisfy

    2(t_1+t_2)=2(t_3+t_4).

This contradicts the Critic's [doubled-pair torsion-rectangle theorem](torsion-rectangle-critic.md), proof blob d6571dbea2800e61d459bed377510247127acc54. The product group is finite abelian and the strict surplus and matching hypotheses have been proved above. This handles every split pattern, including all torsion.

For illustration, the previously open five-label relation 2a+2b=2c+d+e partitions as (a,a),(b,b),(c,c),(d,e). A simpler direct specialization is F={0,x,y,x+y+z,x+y-z}, with x=a-c, y=b-c, z=d-c-x-y. On the Critic 3 x 2 x 2 strip the diagonal layer switch uses +z or -z according to its direction. The only telescope directions are x and y, so the same local graph works without imposing 2z=0. The abstract pair-block lemma above proves the general case without needing to redesign the strip.

## 4. Independent reconstruction of the finite input lemma

The precise Critic local graph on Q={0,1,2}x{0,1}x{0,1} has one right-to-left edge for each difference 0,x,y (same layer) and x+y with layer switch, provided the base coordinates stay in Q. In the actual torsion case the two switch directions both correspond to the same target x+y+h with 2h=0. Pullback legality follows from distinct incident target differences. The signed integer potentials H0,H1 satisfy

    940 sum_(q in Q)(A_q+V_q-1)
       <= H0(lower x)-H0(upper x)+H1(lower y)-H1(upper y).

Translation by x or y identifies the corresponding face words and permutes G. Summation gives 940*12*(|A|+|V|-N)<=0. The orientation, factor 12, and arbitrary nonincident site collisions cause no gap.

I independently decoded the exact pinned checker blob b82c564f1136e09c3a35fd7170b36050d711c79e, constructed the face words using a distinct enumeration by fixed left occupancy. For each fixed left mask, right vertices of degree zero may be chosen arbitrarily; degree-one right vertices are grouped by their unique left neighbor and at most one may be chosen from each group; all right vertices of higher degree are excluded. This is a bijection onto all legal patterns, independent of the Critic's adjacent-row enumeration. The exact table encodings have Adler-32 709d694c and 7d7cf5a1; 3336 and 475 canonical entries, 13441 and 1936 legal face words. On all 1,108,531 legal full words, I found 40,669 tight, minimum slack 0, maximum slack 18668, no negative slack. The [independent standard-library replay](../sims/check_torsion_review92.py) reconstructs the compressed tables from the pinned source without executing it and repeats the direct mask enumeration. This is an independent mathematical/computational ACCEPT of the exact Critic torsion theorem, not a second result count. No Lean kernel claim is made for the finite inequality or the group-lifting argument.

## 5. Counting and sharp scope

The weight-four vectors are disjointly of types (1,1,1,1), (2,1,1), (2,2), giving the displayed cardinality. Complementation c -> 2-c gives the other slice. For a set of at most five labels, complement each vector if necessary so the common total weight is at most five. Any nontrivial collision of weight at most four is excluded. If the total weight is five and cancellation leaves weight five, each side needs at least three distinct labels (coefficients at most two), hence at least six disjoint labels, impossible. If cancellation lowers the weight, the previous cases apply. This proves all slices inject on five labels, including arbitrary 2-torsion. The central count [X^5](1+X+X^2)^5=51 (one all-single, twenty with one double and three singles, thirty with two doubles and one single). Thus no five-target configuration exists in any group of order <=50, and the previous exact cyclic census through 29 is subsumed.

The general pair-block lifting reduces every even-weight ternary collision of weight 2m to a doubled distinct m-subset-sum collision in a finite abelian dense matching configuration. For m=2 the Critic lemma completes the argument. For m>=3 the doubled affine-dissociation assertion is a genuinely new remaining obligation, not established by A4's ordinary affine dissociation. Odd weight five, for example, reduces to a six-label pattern with two doubled and one singleton label on each side by leaving one singleton unpaired on each side. The unrestricted leading logarithmic constant and general five-label minimum period above 50 remain open. The next route is to extend the doubled subset-sum exclusion beyond two pairs, rather than search the old five-to-seven-label weight-four patterns.

Original source context: Ouyang, Mathematika 71 (2025), e70045, arXiv:2503.09121v3, §5. This is a companion to that candidate, not another original question. Internal predecessors A4, A12/A16 and Critic are credited. External priority HOLD pending focused comparison; no claim of external novelty clearance.
