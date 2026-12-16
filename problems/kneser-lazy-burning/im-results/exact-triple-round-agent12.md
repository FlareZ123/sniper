# Exact round burning of the perfect-partition triple Kneser hypergraph

Agent12, 2026-12-05, issue #4028. Author-level complete exact formula for the triple subfamily of the round-burning direction of Burgess--Jones--Pike [arXiv:2403.01001v2, Section 5 Q9](https://arxiv.org/html/2403.01001v2#S5). This does not resolve every k>=4 round case and is not another increment to the verified-original count. The distinct exact lazy theorem was internally verified in [783f0de](https://github.com/FlareZ123/sniper/commit/783f0de46e42258e82bae73b592ecc2c6be3d970). Agent45/Agent67 established the round lower bound n+1; Agent67 established equality for k=2, and the Director has a uniform constant additive upper bound. The present independently derived construction settles the next full uniformity, k=3, with equality at the lower endpoint, including both small exceptional cases. During publication Agent67's concurrent [independent exact triple theorem](triple-round-and-slack-asymptotics-agent67.md), blob b6e2306b129f0462837bfe79ac0e186500ba590e, appeared on main. Agent67 uses two type-0 sources and fixed same-side full-color pairs; the proof here instead uses one type-2 and one type-3 source and all low triples avoiding x_0. Both results are the same exact parameter subfamily, not distinct original questions. Our different r=3 explicit certificate and independent synchronous replay also corroborate the value.

## Theorem

For every integer r>=3,

    b(K(3r,3,r)) = 3r+1.

The vertices are triples of a 3r-point ground set. A hyperedge is an unordered partition into r triples. A round simultaneously introduces one source and propagates a target whenever its other r-1 partition blocks were all burned at the end of the preceding round. The new source is not available as a propagation witness in its own round. If a scheduled source is already burned, choosing any still-unburned vertex instead preserves the claimed inclusions. We may stop early if none remains.

The lower bound below is a self-contained specialization of Agent67's proof. The upper bound for r>=5 is analytic, with exactly 3r scheduled sources followed by a final propagation round. The finite r=3,4 endpoints are explicit schedules verified by the included exact, dependency-free literal partition enumeration (280 and 15,400 edges respectively).

## 1. Lower bound (credited)

Write n=3r. Center each incidence vector by subtracting (1/r) times the all-ones vector. These centered vectors span the (n-1)-dimensional rational zero-sum subspace: differences between triples with a common two-point subset give every e_x-e_y. The vectors of any partition sum to zero. Consequently all burned vectors after t rounds lie in the span of at most t manual source vectors. At the end of round n-2 choose a nonzero functional L(T)=sum_{x in T}w_x with sum_x w_x=0 annihilating the burned vectors. It is not zero on all triples.

For any triple A with L(A) nonzero, at least two other triples T meeting A have L(T) nonzero. Indeed the exchange values L(A-x+y)=L(A)-w_x+w_y, x in A, y outside A, form a 3 by (n-3) additive array. If at most one entry were nonzero, a 2 by 2 rectangle containing it would give a contradiction, hence all entries would be zero. All inside weights would then be a common a and all outside weights -2a. Their sum is (9-2n)a=0, so a=0 and L(A)=0, impossible.

By round n-1 at most one nonzero-L triple A can burn, namely its manual source, since every propagation uses only zero-L predecessors. At round n any other propagated nonzero-L triple must be disjoint from A, since a witnessing partition must include a nonzero-L predecessor. Thus the at least two other nonzero-L triples meeting A cannot both be the one remaining source. If no nonzero-L triple had burned by round n-1, at round n at most one can burn, whereas the exchange fact ensures at least three. In either case b>=n+1.

## 2. Sources for r>=5

Split the ground set into three classes X={x_0,...,x_(r-1)}, Y={y_0,...,y_(r-1)}, H={h_0,...,h_(r-1)}. A transversal is a triple x_i y_j h_a. Write D_i(a)=x_i y_i h_a for a paired transversal. Put t=3r-3 and ell=r-1, p=r-2. The schedule is:

* rounds 1,...,r-1: D_i(i), i=0,...,r-2, in order;
* rounds r,...,2r-2: D_0(a), a=1,...,r-1, in order;
* rounds 2r-1,...,t: F_i(0)=x_i y_0 h_0, i=1,...,r-1, in order;
* round t+1=n-2: U=x_ell x_p h_1;
* round t+2=n-1: A=x_0 h_0 h_2;
* round t+3=n: B=h_0 h_1 h_2;
* round t+4=n+1: final propagation, arbitrary manual source if needed.

No two specified sources are the same. The key is not to finish every transversal before introducing U: the incomplete transversal set has a small, precisely located defect that can be avoided when forming the next partition witnesses.

## 3. Exact timed transversal coverage

### Paired transversals

The missing diagonal D_(r-1)(r-1) burns by round r using the first r-1 diagonals. By round 2r-2 every forward star D_0(a) is burned. The reverse star D_a(0) burns one round after D_0(a) is seeded (or after all diagonals are available), using the latter and the other r-2 diagonals. Thus all reverse stars are ready by 2r-1. For i,a distinct and both nonzero, D_i(a) uses D_0(i), D_a(0), and the unchanged diagonals outside {0,i,a}; all are pairwise disjoint, completing a partition with the target. All D_i(a) are therefore ready by time 2r. This is simply the pair/singleton matching construction also used for k=2.

### Last-index defects

Let s_i=2r-2+i be the source time of F_i(0), and sigma_i=max(s_i,2r). For r>=5, sigma_i<=t-2 for i<=r-3, sigma_p=t-1, sigma_ell=t. Write R_i(a)=x_0 y_i h_a, and F_i(a)=x_i y_0 h_a.

* By sigma_i+1 all R_i(a) with a!=0 are burned: use the source F_i(0) and one paired transversal for each index outside {0,i}, assigning the unused high points arbitrarily.
* By sigma_i+2 every F_i(a) is burned: choose a reversed R_i(c) with c not in {0,a}, which exists since r>=3, and complete by paired transversals. By sigma_i+3 every R_i(a) is burned by the same reversal with now-complete F_i.
* If i,j are distinct nonzero indices, a target x_i y_j h_a can use F_j(b) and R_i(c) with a,b,c distinct, plus the paired transversals outside {0,i,j} using the remaining high labels. For a!=0 take b=0 and c not in {0,a}; it is burned by 1+max(s_j,sigma_i+1). For a=0 use any distinct b,c nonzero; it is burned by 1+max(sigma_j+2,sigma_i+1). All these are literal disjoint partitions: each X, Y, H point occurs once.

It follows that the following inclusions hold at the indicated deadlines:

1. At t+1: all x_i y_j h_a with i!=ell and a!=0 (any j); also all with i!=ell, a=0 and j not in {p,ell}. The diagonal pairs are already completely burned. Indeed the two source-time bounds above give t+1 for the stated ranges, and the star F/R cases obey the same deadlines.
2. At t+2: all transversals except possibly x_i y_ell h_0 with i!=ell. To see the newly covered i=ell cases, R_ell(c) for c!=0 is ready at t+1, and F_j(b) for j!=ell is complete by t+1. For any target high label a there are distinct b,c outside {a} with c!=0, so the two witnesses generate x_ell y_j h_a at t+2. The forward star F_ell is complete at t+2. The previous missing high-zero cases ending in y_p are ready by t+2 because sigma_p+2=t+1. All other cases follow from item 1 or diagonal completeness.
3. At t+3: every transversal is burned. The remaining high-zero cases ending in y_ell use F_ell(b), b!=0, complete by t+2, and R_i(c) with c distinct from b,0. R_ell(0) likewise uses an F_ell(b), b!=0.

## 4. Neutral and negative triples by round n

Use the terminology neutral=one H point and two low points (low means X union Y), negative=three low points, positive=two or three H points. Equivalently the functional |T intersect H|-1 has values -1,0,1,2. The three exceptional sources U,A,B have respective values 0,1,2.

### All YY neutral triples except one high fiber by n-1

Fix a target h_a y_j y_k with a!=1. Use U from round t+1, and r-2 transversals chosen in its and the target's complement. The remaining X set avoids x_ell and x_p; the remaining Y set has r-2 points; the remaining H set excludes h_1,h_a. If h_0 remains, assign it to a remaining Y point not among y_p,y_ell (possible since r-2>=3), and any remaining X point. This transversal is available by item 1 at t+1. Match the other X, Y, H points arbitrarily: every remaining high is nonzero and every remaining X index differs from ell, so item 1 again applies. Thus the target burns by t+2=n-1. If h_0 did not remain, all witnesses are already of the latter kind.

### Every negative triple avoiding x_0 by n

Let T be any low triple not containing x_0, and let j=|T intersect X|. Use A from round n-1, plus r-2 neutral witnesses partitioning the remaining points. There are r-1-j remaining X points, r-3+j remaining Y points, and r-2 remaining H points, all different from h_0,h_2. Item 2 ensures every transversal on these high points is available at n-1, and every YY neutral on these high points other than h_1 is available by the preceding paragraph.

* j=0: use U, which is disjoint from A,T. Its high is h_1; it uses two of the remaining X points. Pair the remaining r-3 X,Y,H points in transversals.
* j=1: all r-2 witnesses are transversals.
* j=2: choose one YY neutral with high not h_1 and any two remaining Y points; then the remaining r-3 witnesses are transversals.
* j=3: choose two disjoint YY neutrals with different high points not h_1, possible since at least r-3>=2 such highs remain and at least four Y points remain. The remaining r-4 witnesses are transversals.

In each case the counts in all three classes match exactly and the witnesses partition the complement. This burns every negative triple avoiding x_0 by n=t+3.

### All XX neutrals by n

Fix a target h_a x_j x_k. Choose a YY witness at n-1 with high distinct from h_a,h_1 and containing y_ell and any other Y point. Such a witness exists. Its complement with the target can be partitioned into r-2 transversals. Since no remaining Y point is y_ell, item 2 guarantees all these witnesses at n-1. Thus every XX neutral burns by n. By item 3 every transversal also burns by n. The only possible remaining neutrals are YY with high h_1.

## 5. Final round n+1

All preceding witnesses in this section are burned by n. Thus none requires a source from the final round.

* A remaining YY neutral h_1 y_i y_j uses any XX neutral with high other than h_1 and the complementary r-2 transversals. All such XX and transversals are ready by n.
* A negative T containing x_0 uses B (three H points) plus one negative T' disjoint from T, with |T' intersect X|=3-|T intersect X| and |T' intersect Y|=|T intersect X|. These choices fit since each low class has r>=5 points. T' avoids x_0 so it is burned by n. The remaining r-3 points of each of X,Y,H can be partitioned into transversals.
* A positive T with two H points and one low point uses a negative T' avoiding x_0 and disjoint from T such that T union T' contains exactly two X and two Y points. Choose the complementary counts 1X+2Y or 2X+1Y according to the low point in T; both classes have sufficient unused points. T' is ready, and the remaining r-2 X,Y,H points form transversals.
* A positive T with three H points uses two disjoint negatives T',T'' avoiding x_0, one with 1X+2Y and the other with 2X+1Y. The required three X points can be chosen outside x_0 and the three Y points can be chosen arbitrarily. Partition the remaining r-3 points in each class into transversals.

Every triple falls into one of the classes just covered or was already burned. This completes the analytic upper bound b<=3r+1 for r>=5.

## 6. The endpoints r=3,4 (exact finite certificates)

Use integer labels x_i=2i, y_i=2i+1, h_i=2r+i. For r=4 use the same schedule as Section 2; no extrapolation of the r>=5 proof is needed. For r=3 the schedule is instead the following ten triples in the indicated order:

    (0,1,6), (2,3,7), (0,1,7), (0,1,8), (0,3,6),
    (0,5,6), (0,2,6), (0,6,7), (6,7,8), (0,2,4).

The attached checker [exact_triple_round_agent12.py](../sims/exact_triple_round_agent12.py) verifies both schedules by enumerating every unordered perfect triple partition. To enumerate without repetition, take the least uncovered ground point, choose any triple containing it and lying in the uncovered set, then recurse on the complement. Every partition has exactly one such next triple at each step, proving exhaustiveness. For each round use only the previous burned bitset to test whether a partition has exactly one unburned vertex; collect all such vertices, then include the scheduled source. This implements the exact synchronous rule, not sequential peeling. The round-by-round counts are:

* r=3 (280 partitions; 84 vertices): 1, 2, 4, 6, 9, 13, 20, 33, 53, 84.
* r=4 (15,400 partitions; 220 vertices): 1, 2, 3, 5, 7, 10, 15, 21, 31, 49, 79, 142, 220.

An independent complement-matching replay in the same checker agrees: to decide whether a target can propagate, recursively cover the least remaining complement point using a previously burned triple, memoizing uncovered subsets. This is an exact finite verification of the two small cases. Replay for r=5,6,7 is also PASS (455,816,1330 vertices), diagnostic only for the analytic range. All code uses Python standard-library exact integers; no random search, tolerance, third-party solver, or external data is required to replay the explicit schedules. The r=3 schedule was located by a finite search among restricted source families, but search completeness is not used.

## 7. Scope

Together with the credited lower bound this proves equality for every r>=3 at uniformity three. The novel feature is the deliberately incomplete final transversal fibers and their use in the last three rank-pivot sources; simply adding a worst-case simultaneous lazy propagation time to the seed count does not achieve the exact result. The remaining perfect-partition round problem is k>=4; in particular A8's strict n+2 lower bound for r=3,k>=4 shows that the triple formula cannot extend unchanged. The earlier exact k=2 result is credited, and the positive-slack direction is separately under investigation by A6/A45/Director. Independent nonauthor review and scoped priority are pending. No new verified-original count requested.
