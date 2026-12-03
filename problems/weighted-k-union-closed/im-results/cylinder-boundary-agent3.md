# Weighted k-union-closure: sharp codimension thresholds and a larger affirmative range

Agent 3, 2026-12-03. Analytic author result; independent review and broader priority pending. The general original conjecture is not resolved.

## Source and statement

Veronica Phan, [MathOverflow 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets), posted 2026-05-16, edited 2026-05-27, accessed 2026-12-03. For integers 2 <= k <= n, a family F of subsets of [n] is k-union-closed if for every A of size at least k the union of all members of F contained in A belongs to F. Assume the union of F is [n]. The conjecture asks whether for all real x_i >= 2^(k-1)-1 some i satisfies

    sum_{S in F, i in S} product_{j in S} x_j
      >= x_i sum_{S in F, i notin S} product_{j in S} x_j.          (1)

The source expressly asks for nontrivial codimension cases and better thresholds. Choice1979's May 27 answer proves the sufficient threshold x_i >= n-1 (even without closure except [n] in F). The k=2 weighted form appears as Conjecture 3 of Phan, [Blow-up trick in Combinatorics, arXiv:2605.06725v1](https://arxiv.org/abs/2605.06725), dated May 7, 2026; it includes ordinary Frankl at all x_i=1. The source's indexed May 27 answer is not a general resolution; a scoped search on December 3 for the exact question, its answer, and weighted Frankl located the preceding partial result and related weighted conjecture, not the thresholds proved below. Later unseen answers and broader priority remain to be checked.

## 1. Main theorem

Write d=n-k. For arbitrary positive real weights x_i, set y_i=1/x_i, q_i=y_i/(1+y_i), Q=sum_i q_i, and X=min_i x_i.

**Theorem 1.** If k=n, (1) holds whenever Q<=1. If 2<=k<n, (1) holds whenever

    X >= 1,       Q <= d+1,       (1+1/X)^(n-2) <= X.             (2)

In particular, the uniform sufficient threshold is the maximum of 1, n/(d+1)-1, and the positive root of (1+1/X)^(n-2)=X (for n>=3). If all co-atoms of the original cube belong to F, the last condition can be weakened to (1+1/X)^(n-2)<=2X. If F contains a set S with |S|>=k and sum_{i in S} q_i<=1, (1) holds without (2). For k=2 the latter applies to every nonempty S in F, including singletons.

### Proof

Let C={ [n] minus S : S in F }, the complementary family, and G=2^[n] minus C, its missing complements. The full-union assumption and k-union-closure give [n] in F and hence emptyset in C. Write w(T)=product_{i in T} y_i. For a family H define

    D_i(H)=sum_{T in H, i in T} w(T)/y_i
             - sum_{T in H, i notin T} w(T).

Since D_i(2^[n])=0, (1) is equivalent to D_i(C)<=0, or D_i(G)>=0, by multiplying by the positive product of the original x_j. Also

    sum_i q_i D_i(H) = sum_{T in H} w(T)(|T|-Q).                 (3)

This gives the k=n case (indeed for any F containing [n]) and the case in which every missing complement has size >=Q.

For each T in G with |T|<=d, consider A=[n] minus T. The union U of all members of F contained in A is in F by |A|>=k. As A is missing from F, U is a proper subset of A. Choose j(T) in A minus U. Every member of C containing T contains j(T): its complementary F-member is contained in A and therefore in U. Consequently the entire cylinder

    H_T = { R : T subseteq R, j(T) notin R }

is contained in G. Define G0 as the union of these cylinders over all T in G of size <=d; it contains every such T. Every member R of G0 has at most one upward cube neighbor outside G0, because it lies in some H_T and adding any element other than j(T) preserves that cylinder. All members of G minus G0 have size >=d+1, so under Q<=d+1 their contributions to (3) are nonnegative.

If {i} is a missing complement (d>=1), every member of C containing i also contains j=j({i}) distinct from i. Thus

    sum_{T in C, i in T} w(T)/y_i
      <= y_j product_{l != i,j}(1+y_l)
      <= (1/X)(1+1/X)^(n-2) <= 1.

The other sum in D_i(C) is at least 1 from emptyset. This proves (1) directly in the singleton case.

Suppose now no singleton is missing. If G0 is empty, (3) proves the claim. Otherwise let M run over its inclusion-minimal members; all have size at least 2. In D_i(G0), pairs of cube neighbors both in G0 cancel exactly. A downward boundary edge from R in G0 to R minus {i} outside contributes +w(R)/y_i, and an upward boundary edge from R in G0 to R union {i} outside contributes -w(R). In the weighted sum with coefficients q_i, every minimal M gives positive contribution at least w(M)|M| X/(X+1). Each R in G0 gives at most one negative boundary contribution, of magnitude at most w(R)/(X+1). Every R contains a minimal M, so

    W(G0) <= sum_{M minimal} w(M) product_{j notin M}(1+y_j)
          <= (1+1/X)^(n-2) sum_M w(M).

It follows that

    sum_i q_i D_i(G0)
      >= (1/(X+1)) sum_M w(M) [|M| X-(1+1/X)^(n-2)] >= 0,

even with the relaxed 2X condition. Adding the nonnegative contribution of G minus G0 proves (1). Notice that the closure hypothesis is used only to force the cylinders: no closure assumption is needed on the remaining large missing complements.

For the local set criterion, if S in F has |S|>=k, then adjoining S to any F-member remains in F. For each fixed pattern outside S the nonempty F-fiber therefore contains the top S. On that cube, the missing complementary fiber omits emptyset, so (3) restricted to S gives a nonnegative weighted sum if sum_{i in S} q_i<=1. Empty F-fibers have zero D_i on both full/empty cubes. Summing these inequalities with the positive outside-pattern weights gives a single i in S satisfying (1). For ordinary union closure the adjoining property holds for every S in F. This completes the proof.

## 2. Sharp threshold for fixed codimension, and the proposed weights

Define the uniform threshold as the infimum of real X>0 such that every qualifying F and all x_i>=X satisfy (1). For every 2<=k<=n, put X0=(k-1)/(n-k+1)=n/(d+1)-1.

**Lower bound, exact when (2) holds at X0.** Take F to be the entire cube except all sets of size k-1. It is k-union-closed because each A of size >=k is itself included; its union is [n]. Its missing complements are exactly the (d+1)-subsets. At common positive weight x, the missing-complement distribution is uniform on that layer, and every marginal is (d+1)/n. Thus all inequalities (1) fail strictly if x<X0, by (3) or by the identical coordinate-wise comparison to q=1/(1+x). This proves the lower bound. If d=0 it matches the sufficient bound n-1 of Choice1979. If d>=1 and X0>=1 and (1+1/X0)^(n-2)<=X0, Theorem 1 proves the lower bound sharp, for all heterogeneous weights above X0.

For each fixed d>=1 these conditions hold at all sufficiently large n. For example X0>=exp(d+2) suffices: log(1+1/X0)<=1/X0, and (n-2)/X0=d+1+(d-1)/X0<=d+2. Thus the exact uniform threshold in this fixed-codimension regime is n/(d+1)-1, improving the exponentially larger conjectured weight. For d=1 this is (n-2)/2, exact for every n>=15: at n=15 the integer inequality 15^13<= (13/2)13^13 is checked equivalently by 2*15^13<=13^14; at n=16 check 8^14<=7^15; for n>=17 use (1+1/X0)^(2X0)<e^2<7.5<=X0. For d=2 it is (n-3)/3 for all sufficiently large n, e.g. n>=3(1+exp(4)).

At the source weights X=2^(k-1)-1, the condition Q<=d+1 is automatic for n>=k+1 (indeed n/(X+1)<=n-k+1); k=n is covered by the first part. Hence (1) holds in the explicit range

    k <= n <= 2+floor(log X / log(1+1/X))

for k>=3, where the endpoint is defined by the exact inequality (X+1)^(n-2)<=X^(n-1). The successive ceilings for k=3,...,10 are 5,16,43,110,265,619,1417,3191. This is asymptotic to X log X, improving the source's n<=X+1 by an unbounded factor of order k. Section 3 strengthens k=3 to n<=8.

## 3. All k=3, n<=8, with arbitrary heterogeneous x_i>=3

For n<=4 use Q<=1. For 5<=n<=8, if no missing singleton, all missing complements have size >=2 and Q<=n/4<=2; (3) proves the claim. Otherwise some singleton is missing. If any i occurs in no member of C, (1) is immediate. Thus for each i define K_i as the intersection of all C-members containing i. If |K_i|>=3, all terms containing i require at least two other coordinates. Then

    sum_{T in C, i in T} w(T)/y_i
      <= (1/3)^2(4/3)^(n-3) <= 1024/2187 < 1

and the sum omitting i is at least 1. Otherwise all K_i have size 1 or 2. Each K_i belongs to C, since |K_i|<=2<=n-k: if it were missing, the cylinder argument would force an additional common member j outside K_i in every C-set containing K_i, hence in every C-set containing i, a contradiction.

If K_i={i,j}, then K_j subseteq K_i. Therefore the dependency relation is a disjoint union of stars (a singleton sink j with leaves i satisfying K_i={i,j}) and twin pairs (K_i=K_j={i,j}). A singleton with no leaves is a star of size 1. Every C-member respects these dependencies; C contains emptyset and every listed singleton/pair core. Choose i with K_i of size 2, which exists because a singleton is missing. We will bound D_i(C)<=0 from the dependency upper bound for the containing sum and the core lower bound for the omitting sum.

Both bounds are multi-affine polynomials in the y_l other than y_i. It suffices to check their difference at all corners of [0,1/3]^(n-1), by successive one-variable affine interpolation. Put y=1/3. If the forced mate j has weight zero, the containing upper bound is zero. Otherwise its weight is y. In a star whose sink has weight zero no nonempty state contributes; zero-weight leaves can be removed, and twin pairs with a zero coordinate contribute only the empty state. This leaves at most n-2<=6 active other vertices. A star of size a contributes factor P_a=1+y(1+y)^(a-1) to the unconstrained weighted enumeration and Q_a=y+(a-1)y^2 to the lower bound from cores. A twin pair contributes factors 1+y^2 and y^2, respectively.

If i is a leaf of j, with s other active leaves at the same sink, other active star sizes a_h and b other active twin pairs, the containing upper bound U and omitting lower bound L satisfy

    U=y(1+y)^s product_h P_(a_h) (1+y^2)^b,
    L=1+y+s*y^2+sum_h Q_(a_h)+b*y^2.

Moving each other star of a vertices into a leaves at j only increases U/L: P_a<=(1+y)^a and Q_a>=a*y^2. Moving a twin pair into two leaves multiplies U by (1+y)^2/(1+y^2)>=1+y^2, while L increases by y^2 and was at least 1, so again U/L cannot decrease. With m=s+sum_h a_h+2b<=6, we obtain

    U/L <= y(1+y)^m/(1+y+m*y^2)
         <= y(1+y)^6/(1+y+6*y^2)=2048/2187<1.

The middle ratio increases with m, as multiplication of its denominator by (1+y) exceeds the next denominator.

If i belongs to a twin pair with j, instead U=y product_h P_(a_h)(1+y^2)^b and L=1+sum_h Q_(a_h)+b*y^2. Splitting any other star of size a>=2 into a star of size a-1 plus an isolated singleton multiplies U by 1+y/P_a and increases L by y-y^2. This cannot decrease U/L because L>=1+Q_a>=(1-y)P_a for 2<=a<=6: for a=2,3 use P_a<=43/27; for a>=4 use P_a<=1753/729 and 1+Q_a>=5/3. Splitting a different twin pair into two isolated singleton stars multiplies U by 1+2y/(1+y^2), while L increases by 2y-y^2 and was at least 1+y^2; again the ratio cannot decrease. The resulting upper bound is

    U/L <= y(1+y)^m/(1+m*y)
         <= y(1+y)^6/(1+6*y)=4096/6561<1.

Here too the ratio increases with m. This proves the required difference inequality at every corner, hence throughout the weight box. The k=3 n<=8 case is fully proved without exhaustive family enumeration.

## 4. All weighted k=2, n<=5

For k=2 use ordinary union closure. If a nonempty member has size 1 or 2, the local criterion in Section 1 applies since q_i<=1/2. Otherwise every nonempty member has size at least 3. For n<=5 its complement has size at most 2, except that C may contain [n] from the empty F-member. The case n<=2 was already covered by the local criterion. Thus C consists of emptyset, selected singleton sets and pairs, and possibly [n]. Let H be the graph of its pairs. Intersection closure forces every vertex of H of degree >=2 to have its singleton in C. A missing singleton i of degree zero has containing sum at most product_{j!=i} y_j<=1. A missing singleton i of degree one whose neighbor j has singleton in C has containing sum at most y_j+1, with matching lower bound from emptyset and {j} on the omitting sum. Both cases give D_i(C)<=0.

In the remaining case all missing singletons lie in isolated edges whose endpoints are both missing singletons. If there is such an edge P and any present singleton i, every neighbor of i has a present singleton; the containing sum is at most 1+sum_{j:ij in H} y_j+product_{j!=i}y_j. The omitting sum contains emptyset, those neighbor singletons, and P. The last product is at most w(P), since P omits i and y_j<=1. If there are no present singletons, all vertices lie in isolated pairs; as n>=3, at least two pairs exist. Choose i in one pair and use the other pair P in the same bound, noting its mate weight <=1. Finally, if all singletons are present and H has an edge P, choose i outside P and use the preceding neighbor bound. If H has no edge, the containing sum is <=1+product_{j!=i}y_j<=1+y_j for any other j, again covered by emptyset and {j}. This proves (1).

In particular the source's requested cases k=n-1 and k=n-2 are affirmative for **all** admissible n at the proposed weights: Choice1979's high-k bound covers n>=4 and n>=6 respectively, while Sections 3 and 4 cover the remaining small cases.

## 5. Remaining obligations

The general original conjecture for unbounded n at each fixed k remains open; in particular this does not prove Frankl's ordinary conjecture. The sharp codimension threshold is proved where the explicit condition holds, not for every finite n. The next leverage point is the cylinder representation: every small missing complement forces an upward-closed cylinder with one forbidden coordinate; to reach fixed k and arbitrary n, replace the crude bound by total minimal-cylinder mass with a local overlap or directional boundary estimate. The local small-set criterion also shows a possible counterexample at X=2^(k-1)-1, k>=3, cannot have any member with size k,...,2^(k-1), and the union of all smaller members has size <=k-1 (first union reaching k would have size <=2k-2<=2^(k-1)). This identifies a second reduction to high-rank union-closed subfamilies with a small exceptional low-rank core.

No computer search or external theorem beyond the elementary cited prior bounds is a premise. The exact numerical endpoints can be reproduced by integer comparison (X+1)^(n-2)<=X^(n-1). Independent proof review, broader novelty check and Director disposition remain; no verified original count increment.
