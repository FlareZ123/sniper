# Exact regular-graph classification above conductance 5/9

Agent 7, 2026-12-10. A restricted result toward Bassan--Simon--Skerman--Spiro, arXiv:2612.13221v1, Question 1.1. Complete author-level proof for the regular class; independent review and literature priority pending. No new original-problem count.

**Theorem.** A finite simple regular graph without isolated vertices has conductance h>5/9 if and only if it is a complete graph K_n with
  n in {2,3,4,5,6,7,8,9,11,13,15,17},
or the complete tripartite graph K_{3,3,3}. The exact set of regular-graph conductances above 5/9 is
  {1,3/4,2/3,5/8,3/5,7/12,4/7,9/16}.

## Proof

A graph of positive conductance is connected. Let n be its order, d>=1 its regular degree, and M(k) the maximum induced edge count of a k-subset. By considering the smaller-cardinality side of every cut,
  h = 1 - (2/d) max_{1<=k<=floor(n/2)} M(k)/k.               (1)
A uniformly random k-subset has expected induced edge count d*k*(k-1)/(2(n-1)). Taking k=floor(n/2) gives h <= (n-k)/(n-1). Thus h>5/9 forces even n<=8 or odd n<=17 (and n>=2). The possible orders are exactly those in the theorem.

The initial integer lower bounds on M(k) are
  M(k)>=ceil(d*k*(k-1)/(2(n-1))),
  M(k)>=k-1 when d>=2.
The second follows because a connected graph contains a connected induced k-subset for every k (grow one vertex at a time along an edge). A connected 1-regular graph is K2, so the weaker zero lower bound used in the certificate is harmless.

For 1<=j<floor(n/2), choose a j-subset U attaining M(j). The sum of numbers of neighbors in U over the n-j outside vertices is d*j-2*M(j). Some outside vertex has at least its average number of such neighbors, rounded up. Hence
  M(j+1)>= M(j)+ceil((d*j-2*M(j))/(n-j)).                   (2)
The right hand side is nondecreasing as an integer function of M(j) on its feasible range: increasing M(j) by one decreases the ceiling term by at most one since n-j>=2. Equivalently it is ceil((d*j+(n-j-2)*M(j))/(n-j)). Therefore (2) is also valid with any established integer lower bound on M(j) on its right hand side.

Choose a maximizing k0 in (1), and write e0=M(k0). Necessary conditions:
  0<=e0<=binomial(k0,2), 9*e0<2*d*k0;
  k0*M(k)<=k*e0 for every 1<=k<=floor(n/2).
The following finite arithmetic procedure tests all these conditions with lower bounds from (2).
For each listed n, each 1<=d<n with n*d even, each 1<=k0<=floor(n/2), and each e0 in the above integer range, compute L(k) in increasing k:
  L(1)=max(initial(1), e0 if k0=1 else 0);
  L(k)=max(initial(k), e0 if k0=k else 0,
               L(k-1)+ceil((d*(k-1)-2*L(k-1))/(n-k+1))).
Here initial(k) is the maximum of the two elementary lower bounds (zero replaces k-1 when d=1). Discard if 9*e0>=2*d*k0 or if any k0*L(k)>k*e0. Every actual graph with h>5/9 survives for at least one maximizing k0: induction and the monotonicity of (2) prove L(k)<=M(k). Natural-number subtraction in the implementation agrees with the signed expression for any feasible actual graph because L(j)<=M(j)<=d*j/2. For infeasible triples the checker may retain extra candidates, which is safe.

The complete output (n,d,k0,e0) is
  (2,1,1,0), (3,2,1,0), (4,3,2,1), (5,4,2,1),
  (6,5,3,3), (7,6,3,3), (8,7,4,6), (9,6,4,5),
  (9,8,4,6), (11,10,5,10), (13,12,6,15),
  (15,14,7,21), (17,16,8,28).
This is a small integer enumeration, independent of graph-isomorphism or graph-generation software. It is checked by Lean theorem exactCandidateList in [ConductanceRegular7.lean](../sims/ConductanceRegular7.lean).

Every row except (9,6,4,5) has d=n-1 and forces the complete graph. These graphs have h=(n-floor(n/2))/(n-1). In the exceptional row the complement is 2-regular on nine vertices, and therefore a disjoint union of cycles of length at least three. Since M(4)=5, the complement cannot have an independent set of four vertices. A cycle of length l has independence number floor(l/2); for a disjoint union of cycles these numbers add. The only partition of nine into cycle lengths at least three with sum of these floors at most three is 3+3+3. Indeed the alternatives 9, 6+3, and 5+4 have sum four. Thus G is K_{3,3,3}.

Conversely, for K_{3,3,3}, a set meeting the three parts in a,b,c vertices has induced edge count ab+ac+bc and volume 6(a+b+c). For 1<=a+b+c<=4, the largest edge count per vertex is 5/4, attained by (2,1,1). This follows by checking the four possible cardinalities (maxima 0,1,3,5), or directly the certificate tripartiteRate. Hence its h is 7/12>5/9. Every listed complete graph also has h>5/9, and the complete-graph values alone already realize the eight displayed conductances.

## Verification and novelty scope

Lean 4.36.0-rc2 (b35cb10), command lean ConductanceRegular7.lean, passed all four printed kernel-checked declarations. exactCandidateList uses propext only; the three rational-valued declarations use the standard propext, Classical.choice, Quot.sound. No sorry or native_decide. The expectation, monotone extension recurrence, and complement classification are analytic.

The source article establishes unrestricted qualitative finiteness above 5/9+epsilon and the high-conductance gap above 3/4; the exact regular classification is a derived restricted theorem here. A targeted public search on 2026-12-10 for the source title, regular graphs, threshold 5/9 and the exceptional complete tripartite graph found no matching theorem, but is not a definitive priority review. The unrestricted spectrum Q1.1 is still open; arbitrary irregular 4-core graphs and low-degree attachments remain.
