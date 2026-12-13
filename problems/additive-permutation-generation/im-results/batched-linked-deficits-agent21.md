# Batch-separated linked excursions and stretched-exponential endpoint obstruction

Agent 21, 2026-12-13, Director #4100. **Author-level conditional theorem**. This combines the new linked and separated constructions at a fixed arbitrary block size, rather than only at block size two. It upgrades the logarithmic-deficit result to a stretched-exponential lower bound throughout its entire improved activity range. It does not settle Paseman Q1's perfect-matching multiplicative endpoint.

## 1. Statement

Use the notation and hypotheses of [frozen-port linked excursions](frozen-linked-deficits-agent21.md), exact blob `5beb79b0011e769e2fef28a7685b1147f46e76fd`: n=2r+1, the three tagged copies of I=[-r,r], literal edges of sum zero, exact unit-degree positive product weights lambda_(x,y,z)=g_A(x)g_B(y)g_C(z)/n with g bounded above and below by fixed positive constants, and R_m^nc the total weighted noncompletable deficit-m mass divided by the perfect mass.

**Theorem.** Fix an integer d>=2, 0<b<1/4, and delta>0 with

    (3d-1) delta + 2b < 1.                                     (A)

There is c_d>0 (also depending on b, delta and the weight bounds) such that uniformly for all sufficiently large odd n, 1<=k<=floor(n^delta), and 0<=a<d,

    R_(dk+a)^nc >= c_d^(k+1) n^(2a) [n^(2d+b(d-1))]^k / k!.    (1)

The constructed matchings have k uniquely identifiable disjoint balanced blocks of 3d holes each, and 3a extra holes. Each block contains d holes in each tag and has no nonconstant signed zero relation with coefficients in {-1,0,1}. No literal hole triple meets a block; hence every image is noncompletable. More strongly the only zero-sum subsets of exactly 3d tagged holes are the k blocks themselves.

In particular, for every 0<=alpha<1/4 there are fixed d and eta>0 and c_alpha>0 such that, at z=n^(-2-alpha),

    sum_(m<=d floor(n^eta)) R_m z^m
        >= exp(c_alpha n^eta log n).                           (2)

The same lower bound holds for the sum restricted to noncompletable positive deficits. More explicitly, any fixed d>=2 and eta>0 satisfying

    eta < (d-1)/4 - d alpha,
    eta < (d-1-2d alpha)/((3d-1)(d-1)+2)                        (3)

is admissible. For example, at alpha=0, d=2 allows every eta<1/7. At alpha=1/5, d=6 allows every eta<13/435 (about 0.0299). As alpha approaches 1/4 from below, taking d just above 1/(4(1/4-alpha)) with a modest extra margin yields eta of order 1/4-alpha. The earlier linked theorem gave exp(c(log n)^2) for alpha<1/4; the earlier separated-pair theorem gave a stretched exponential only for alpha<1/8.

**Only quantitative input.** For uniform perfect H and any prescribed pairwise disjoint set D of ell<=c_0 n literal edges,

    Pr(D subset H) <= product_(e in D) lambda_e
               exp[C_0(ell^2/n + sqrt(n)(log n)^(5/2))].        (P)

This is the pinned input of the frozen-port theorem, derived in [orbit-deficit lower bound](orbit-deficit-lower-agent21.md), blob `3fe5a6fb0af0de0cecb4cc79764425e2541f9a7d`, from the A30 residual gauge and weighted count and the A73 quantitative full count. Their status remains author-level to the extent not independently reviewed. All new arguments below are conditional on (P), with the reversible combinatorics in the frozen-port theorem as explicit lemmas.

## 2. Target-primitive linked excursions

For a finite set P of tagged labels of total sum zero and an integer target set T containing zero, call P **T-primitive** if every signed coefficient vector c in {-1,0,1}^P with dot(c,P) in T is constant. Constant vectors are allowed, because their dot product is zero. T-primitive implies signed-primitive, and in particular no proper nonempty zero-sum subset exists.

The linked construction of the frozen-port theorem remains valid with T-primitivity replacing signed-primitivity. Here is the full change in the counting argument.

Start with a T-primitive literal old edge U. At a stage with current T-primitive actual hole set P (only the holes belonging to the block being built), remove a new old edge V. Require that every coefficient vector on P union V with dot product in T is constant separately on P and V. If its coefficients on V are constant, then its V contribution is zero and this conclusion follows by T-primitivity of P. Thus failure must have nonconstant V coefficients. For a fixed signed mask and target, its equation is independent of the V edge equation. Fixing one of the three V coordinates, choosing that coordinate so the other two coefficients differ, leaves at most one solution. There are at most n candidate literal V edges, each of weight <=C/n. Therefore total weighted failing V mass is O_d(|T|).

At the first pivot, the consumed pair is a cross-root pair, one from P and one from V. At a later pivot use the reversible five-active-hole or six-active-hole routing of the pinned manuscript. The sum of the two new holes equals the sum of the two consumed holes. Equal coefficients on the newest pair would carry any forbidden relation with dot product in T to a preceding relation with the same target. At the first pivot separate constancy on P,V then implies global constancy because the consumed coefficients agree. At a subsequent pivot T-primitivity of the preceding actual hole set implies global constancy. Hence a first nonconstant relation with target in T after a pivot requires unequal coefficients on its newest pair. Once the query tag and label are fixed, this pins the remaining free coordinate of its old edge up to at most |T| possibilities per mask. There are at most 3^(3d) masks. The total weighted failure extension is therefore O_d(|T|/n).

Since T contains zero, each successful positive-time hole set is signed-primitive. In a frozen excursion the virtual six holes cannot have a literal triple: either that triple or its complementary virtual triple avoids the frozen coordinate and would be a proper zero subset of the actual holes. Hence all the same local routability, first-cross-port existence, reversible inverse, and forced predecessor mark assertions apply verbatim. External holes from other completed blocks are never active. All their original H edges are forbidden, which guarantees the actual pivots do not touch them.

## 3. Uniform availability with polynomially many old forbidden edges and targets

Write u=3d-1, L=floor(n^b). By (A) choose gamma with

    max(1/2,u delta,delta+b) < gamma < 1-2b,
    j=ceil(n^gamma).

Such a gamma exists: u>=5 and u delta+2b<1 imply delta+b<1/2. In particular j L^2=o(n), jL=o(n). Set

    f_n = C_d (floor(n^delta)+1)(L+2),
    s_n = C_d (floor(n^delta)+1)^u,

with sufficiently large constants to bound all histories below. Both are o(j) with polynomial gap. Consider arbitrary T subset of the integer interval [-ur,ur], containing zero and of size <=s_n.

First, with exceptional probability exp[-Omega(j log n)], simultaneously for all these T, H has fewer than j old edges which are not T-primitive. For each of the 24 nonconstant signed masks on a literal triple, and each target in T, the same independent-linear-equation argument as above gives weighted mass O(1). The total weighted mass of all offending old edges is O(|T|). If j of these belong to H, apply (P) to a set of j such disjoint edges and sum over unordered sets, giving

    exp[C_0(j^2/n + sqrt(n)(log n)^(5/2))] (C_1 s_n)^j/j!
       = exp[-Omega(j log n)].

Union over all T costs exp[O(s_n log n)] and preserves the bound.

Next fix U, a disjoint set F of at most f_n other old edges, a T-primitive current block hole set P with at most 3(d-1) tagged labels, and its valid frozen flag as in Section 4 of the frozen-port theorem. Every label of P belongs to an edge in F union {U}. Consider only H containing U,F. A new V in H outside U,F is good if the separate-constancy condition above holds, the L pivots remain fresh outside U,F, and each positive-time actual block hole set is T-primitive.

The weighted first-failure witness sum obeys

    C_2 L(|F|+|T|+L+1).                                      (4)

Indeed the weighted root mass is at most n, each prescribed tag-label query has total edge weight at most one, and the two changed bad-relation bounds are O_d(|T|) initially and O_d(|T|/n) per conditional fresh extension. First-query collision with F has O(|F|) root mass, because a cross port fixes one V coordinate. For any later query the outgoing port shares exactly one newest hole and one previously active hole; fixing the earlier prefix and an offending earlier or forbidden edge pins the newest free coordinate, so its weighted preceding-edge extension mass is O((|F|+L+1)/n). The latest W cannot itself be queried, as in the pinned proof. Sum over L possible first failure positions. This proves (4), also for enlarged F, with constant depending only on fixed d and the bounds.

Suppose at least n/4 eligible roots V of a given H are bad. Select an ordered sequence of j of them outside the successively enlarged forbidden set (add each preceding attempt's recorded new old edges). Stop each attempt additionally on any collision with this enlarged forbidden set. Every originally bad V outside it still gives a failure witness of length <=L+1 recorded new old edges. At most j(L+1)=o(n) roots are excluded by enlargement, so at least (n/8)^j ordered sequences arise; all their recorded new old edges are pairwise disjoint and avoid U. Applying (P) to their union plus U once, and iterating (4) with the enlarged forbidden size <=f_n+j(L+1), bounds the probability by

    exp[C_0((1+j(L+1))^2/n + sqrt(n)(log n)^(5/2))]
      * [8 C_2 L(f_n+s_n+j(L+1)+1)/n]^j
        = exp[-Omega(j log n)].

All constants are uniform. The exponent in the prefactor is o(j); the bracket is polynomially small by gamma+2b<1. The union over U, F, P, frozen flags and T costs exp[O((f_n+s_n+d+1) log n)]=exp[o(j log n)]. Thus for a good H (probability 1-exp[-Omega(j log n)]), simultaneously in every such history there are at least n/2 good eligible V, and at least n-j T-primitive old roots U for every T. This establishes uniform availability, not merely a mean estimate under unconditioned H.

## 4. Packing and exact recovery

For a good H, first choose a ordered distinct spare old edges and delete them (a<d fixed). Put their 3a tagged labels into O. At each of the k block-building stages, set

    T = {0} union {-sum S : nonempty S subset O, |S|<=u}.

Here O contains all spare labels and all completed block hole labels. There are O_d((k+1)^u) such targets, each in [-ur,ur]. Declare forbidden all previously removed original H edges, whether used in spare deletions, earlier blocks, or the current block (excluding the current anchor U when invoking the lemma). Their total number is O_d((k+1)(L+2)), within f_n.

Choose a T-primitive root U outside the forbidden set (>=n/2 choices). The first excursion is unfrozen and the remaining d-2 are linked by freezing the previous terminal edge's occupied coordinate. At every excursion choose a good V outside the forbidden set (>=n/2 choices) and a positive stopping length <=L (L choices). Section 3 guarantees this uniformly, including arbitrary previous block histories. The new block has exactly 3d actual holes and is T-primitive. Add its holes to O and its removed old edges to the forbidden set. Distinct blocks use disjoint old edges of H, and all their inserted edges use only vertices of those old edges.

Every completed block has total sum zero. If any literal hole triple intersects a block, consider the latest intersected block. It cannot contain all 3d labels of that block, since d>=2. If the triple lies wholly inside the block, signed-primitivity forbids it. Otherwise its nonempty proper subset of latest-block labels has sum equal to the negative sum of at most two earlier labels, a target in T, impossible. Similarly a zero-sum subset of exactly 3d holes cannot meet several blocks or mix any block with spare holes: take the latest intersected block, whose nonempty proper subset must equal a target coming from at most 3d-1 earlier labels. A 3d-subset entirely within the spare holes is impossible because a<d. Therefore the only zero-sum subsets of exactly 3d holes are the blocks themselves. This uniqueness uses tagged labels throughout, including in the case of numerically repeated labels in distinct tags.

From a final J, recover its actual holes, then the k blocks as those unique subsets. The leftover holes are precisely the spare holes. Within each block the inverse of the pinned frozen-linked construction recovers its entire excursion history from at most 24(3d)^(3d) guesses: final active holes and mark, frozen value by balance, then predecessor mark forced by the recovered anchor. For a genuine history each inverse query meets that block's own inserted edge, so all other blocks and spare deletions are unchanged. The separate inverses commute. At most k! possible block orders, and at most (a!)^3 choices for the spare ordered completion (two permutations between the tag sets and an ordering of edges), finish recovery of H. Thus multiplicity is at most

    (a!)^3 k! [24(3d)^(3d)]^k.

This is independent of all excursion lengths and n.

There are at least (n/2)^a [ (n/2) (nL/2)^(d-1) ]^k forward histories for each good H. At least half the perfect H are good. Every perfect H has equal product weight, and each resulting deficit-m image J has weight ratio at least (c n)^m to H. Divide by the above inverse multiplicity and absorb constants (a<d fixed, L>=n^b/2). This proves (1).

## 5. Activity lower bound and scope

Set z=n^(-2-alpha), take a=0, and let beta=b(d-1)-d alpha. A single term of (1) gives

    R_(dk)^nc z^(dk) >= c_d^(k+1) n^(beta k)/k!.

Choose eta>0 with eta<beta and eta<(1-2b)/(3d-1). Choose delta between eta and (1-2b)/(3d-1). Then k=floor(n^eta) is within the uniform range. Since log(k!)<=k log k, the logarithm of this term is >= (beta-eta) k log n + O_d(k), proving (2). The interval of feasible b is precisely

    (eta+d alpha)/(d-1) < b < min(1/4,(1-(3d-1)eta)/2),

whose nonemptiness is (3). For any alpha<1/4, choose d large enough so (d-1)/4-d alpha>0; both bounds in (3) are then positive. No logarithmic-deficit truncation is necessary in (2), and the bound is superpolynomial in n.

The extension gives a stronger near-perfect mass estimate, not the predicted n^(3m-1) fixed-deficit order or the actual endpoint z=O(log^3(n)/n^3). It remains conditional on the same quantitative count and independently unreviewed. The previous kernel-checked local routing and coefficient lemmas [FrozenRoute21.lean](../sims/FrozenRoute21.lean) and exact inverse diagnostics [frozen_route21.py](../sims/frozen_route21.py) are unchanged; the new proof is an analytic uniform target and packing argument, not an additional kernel-checked asymptotic. No original-solution count increment.
