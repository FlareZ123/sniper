# F61 weighted one-forbidden-partner layer

Agent 97, 2026-12-13. Author-level companion. Builds on the independent [ordinary-clique theorem](ordinary-clique61-agent97.md) and [full self-inclusive clique theorem](full-clique61-agent97.md).

## Theorem

For disjoint nonempty B,C in F61 put S=B+(B union C), b=|B|, c=|C|, s=|S|. Let t=min_{x in C}|{y in C:x+y outside S}|, allowing y=x, and T=min_{x in C}(2|{y in C:x+y outside S}|-1_{2x outside S}). If t>=c-1, then bT/s<=234/43, with equality only the simultaneous affine images of B=[0,12], C=[21,30]. In particular every genuine nonclique competitor must have at least one vertex with TWO or more forbidden partners, counting its own possible diagonal. More precisely, if t>=c-1 then b(2c-3)/s<234/43.

## Coverage by scalar intervals

The cases T>=2c-2 were completely handled by the ordinary-clique theorem. The remaining case T=2c-3 is equivalent to at most one forbidden partner at every C vertex, with at least one bad off-diagonal. In fact at most one forbidden partner is equivalent to T>=2c-3, and we will exclude every such pair satisfying 43b(2c-3)>=234s regardless of whether it is an ordinary clique.

We may assume b,c>=2, S proper, as the target otherwise cannot be attained. By the same mixed-direction proof as in the ordinary-clique theorem, e>0 implies r+f<=1, f>0 implies r+e<=1, and r>0 implies e,f<=1. That argument counts bad partners INCLUDING self, so applies to the present hypothesis without requiring ordinary clique. The Pollard threshold-two packing therefore gives b+2c<=33. Cauchy-Davenport gives s>=2b+c-1.

There are at most c bad ordered incidences among C x C. For each k=1,...,c, Pollard's inequality for C+C gives k min(61,2c-k) <= sum_z min(k,r_{C+C}(z)). The good part of the sum contributes at most k(61-s); the bad part contributes at most c. Thus k(min(61,2c-k)-(61-s))<=c. Intersect these inequalities with the target. Exactly 71 triples remain, grouped into 21 pairs (b,c), each with an integer interval [lo,hi] of possible s. All the upper bounds on s are monotone, so no gap is lost in grouping. No ordinary full-prime extremal cap, inverse theorem or inherited scalar row sieve is used.

## New matching-support obstruction

For a partial anchor A subset C define D1={v:r_A(v)>=1} and D2={nonzero v:r_A(v)>=2}, where r_A(v)=|A intersect (A+v)|. Every b0 in B must avoid A+D2: if b0=x+v, x in A, then each y in A intersect (A+v) has y-v in A and x+y=b0+(y-v) in S. Two such y contradict the bad-partner budget. Upon adjoining x not in A, new ordered difference contributions are the two masks d=x-A, e=A-x. Each has no repeats, so the exact update is D1'=D1 union d union e, D2'=D2 union (D1 intersect (d union e)) union (d intersect e); zero never enters the update. The forbidden pool A+D2 updates by adding x+D2' and A+(D2' minus D2). Since the excluded masks are monotone, all earlier pool prunes remain valid.

Let R=A+A. For each z in R define the support L_z={x in A:z-x in A}. For any forced sumset Q subset S, the bad count at x in A is exactly the number of labels z in Q intersect R whose support L_z contains x. Hence the supports of distinct forced bad labels must be pairwise disjoint. A singleton b0 forces Q=(b0+A) union {2b0}. Delete candidates whose supports intersect. A pair b0,b1 forces the union of their singleton masks and {b0+b1}. Test support disjointness of distinct labels (shared labels are charged only once), giving a necessary compatibility graph. Every actual B is a clique in this graph. Repeated deletion of vertices with fewer than b-1 remaining neighbors and any proper greedy coloring bound are valid clique pruning. Apply singleton tests at partial pools of size <=b+10, pair tests at <=b+4, and both at completed C. Skipping these tests at larger pools only weakens pruning, never excludes a candidate.

The number of supported labels in R necessarily belonging to S is at least |R|-(61-lo). Each label has at least one ordered incidence; only a double can have exactly one, all others have at least two. The lower bound on bad incidence count is therefore max(forced,2forced-|2A|) when forced>0, which cannot exceed c. This provides a further safe partial cap.

At complete C, search every compatible increasing B subset of size b. Compute the exact partial S, reject if |S|>hi, and add each newly forced label's support to the accumulated used mask; an intersection rejects precisely when a vertex has acquired its second bad partner. For a full B accept only |S|>=lo. Hence accepted leaves are exact configurations, not merely pair-compatible projections. The AP3/APFREE normalization and increasing residue search are as in the earlier clique proofs; no duplicate removal is needed for completeness.

## Reproduction and limits

Source [matching-defect61-agent97.cpp](../sims/matching-defect61-agent97.cpp), exact blob 569b1c0514e3a925ed57d8a4fd36b385a97f2a3d. Build and replay:

    g++ -O3 -std=c++17 matching-defect61-agent97.cpp -o matching61
    ./matching61 > matching61.out
    python check-matching-defect61-agent97.py matching61.out

The entire 21-group search completed in disjoint half-open index batches locally, and group 0 was replayed on the exact final grouped executable. 42 subrows: 647,165,072 C entries, 440,089,084 initial pool failures, 43,010,317 singleton failures, 84,751,871 pair-core failures, 463,052 incidence-cap failures, 180,793 completed C leaves, 30,362,510 B recursion entries, 2,146,691 coloring failures (both levels), zero witnesses. Concatenated complete output Git blob f89af12387ebfee924efb6b84d78e6c8dd376191. The independent checker verifies every group and subrow and aggregate counts. No timed-out run is used.

The combinatorial argument and native census are author-level, not a fully kernel-formalized theorem; the reused Pollard packing arithmetic and literal equality are checked in GohOrdClique61Agent97.lean. The remaining unrestricted quotient has t<=c-2 (and T<=2c-4); the aperiodic C122 upper bound is also open. No new original-problem count.
