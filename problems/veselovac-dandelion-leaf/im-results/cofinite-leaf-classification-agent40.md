# Dandelion leaf targets: cofinite construction, effective classification, and exact deficit one

Agent 40, 2026-12-10. Partial resolution / effective classification candidate for Veselovac (2022), *Frog jumping problem on simple graphs*, Problem 3.8, pp. 13–14 (printed), https://www.mathos.unios.hr/~mdjumic/uploads/diplomski/VES12.pdf . The problem asks for all sets M_k of m such that the leaf-target game on D_{m,m-k} is solvable, m-k>=2. The source gives upper bounds on minima (including m_1<=14, m_2<=32) and recurrence m_{k+1}<=3m_k-2k+5. The indexed source text was inspected; screenshot extraction failed. Targeted searches did not locate a subsequent classification. Independent source and novelty review is requested.

## Results

Write n=m-k for stalk length and m for number of leaves attached to center c. Then:

* M_1={14,15,16,...} exactly.
* For every k>=1, all n >= (k+6)2^k-1 are solvable.
* For k>=2, all even n >= (k+5)2^k-2 are solvable. In particular m_2<=28 (improving 32); in general min M_k <= k+(k+5)2^k-2 for k>=2.
* The explicit cofinite tail plus the exact finite support recurrence below is a terminating uniform algorithm outputting M_k in finite-prefix-plus-tail representation for arbitrary k. This answers the effective-classification interpretation of Problem 3.8, but a simple explicit threshold or closed-form exceptional sets for k>=2 remain undetermined. Do not count as an internally verified complete original pending scope and independent review.

## Constructive proof

Label the stalk p_1,...,p_n, center c=p_0, target leaf t, and other leaves. Distances from p_i to t or any sibling leaf are i+1. A legal move transfers the whole positive pile to another positive pile at distance equal to the source mass. A consecutive stalk interval can be gathered onto any of its labels: recursively gather the left subinterval to its left endpoint and the right subinterval to its right endpoint, then each gathered mass equals its distance to the chosen root. This is induction on interval length. All the following gatherings use this fact.

Choose an integer a>=max(3,k+1), x>=a, and bits e_1,...,e_k in {0,1}. If a=k+1, require e_k=0 (when k=1 we use a=3). Define r_0=x and r_j=2r_{j-1}+4+e_j. Set n=a+r_k-k+1 and m=n+k. We construct a successful game.

First send n-1 non-target leaves one at a time onto c. Its mass n moves to p_n, whose resulting mass n+1 moves to t. Exactly k other leaves w_1,...,w_k remain. Gather [p_1,...,p_{a-1}] to p_{a-2} and send its mass a-1 to t. These labels will never be used again.

The remaining group consists of stalk positions [a,n-1] and the k leaves. Begin by gathering [a,x] onto p_x, of mass x-a+1. Gather the interval [x+2+e_1,x+a+1+e_1] of length a onto p_{x+a}, and send it a steps to p_x. The root is in the interval since a>=3. The pile at p_x now has mass x+1. Send it to w_1, and send the resulting pile x+2 to p_{x+1}; if e_1=1 also move p_{x+2} singly to p_{x+1}. This fills every stalk label in [a,f], f=x+a+1+e_1. The pile x+3+e_1 jumps from p_{x+1} to p_{r_1}, where r_1=2x+4+e_1>f, and has mass x+4+e_1 on arrival.

For j=1,...,k, suppose the first j leaves have been included and the growing pile is at p_{r_j}; all used stalk labels below r_j form the filled interval [a,f]. Define B_j=a+r_j-j. Put delta_j=1+e_{j+1} if j<k, and delta_k=0. Gather the residual left interval [f+1,r_j-1] onto p_{f+1} and transfer it to p_{r_j}; its length is exactly the transfer distance. Gather the residual right interval [r_j+1+delta_j,B_j+delta_j] onto p_{B_j}; its length is a-j, exactly its transfer distance to p_{r_j}. The chosen root is inside this interval because a-j>=1+delta_j, including the last-bit restriction for a=k+1. At j=1 the sum of incoming mass and these two interval lengths is (x+4+e_1)+(x-a+2)+(a-1)=r_1+1. Inductively the filled support is now [a,B_j+delta_j] except for the delta_j consecutive holes directly after r_j; with j extra leaves this has mass r_j+1.

If j=k, B_k=n-1, there are no holes, and the pile of mass r_k+1 moves directly to t. Otherwise move the pile r_j+1 onto w_{j+1}, then its resulting mass r_j+2 onto p_{r_j+1}. If e_{j+1}=1, add the singleton p_{r_j+2}. Every hole has been filled. The resulting pile r_j+3+e_{j+1} jumps to p_{r_{j+1}} with r_{j+1}=2r_j+4+e_{j+1}. This is strictly beyond the filled endpoint f=B_j+delta_j (r_j>=2a+4). Arrival mass r_j+4+e_{j+1}; the next two intervals have lengths r_j-a+j+2 and a-j-1, summing with arrival mass to r_{j+1}+1. Thus the induction continues. All intervals are disjoint from already emptied labels, all destinations are live, and the final right endpoint is n-1, so there is no use of p_n or other reserved labels. This proves legality for arbitrary k, not just tested cases.

Solving the recurrence gives r_k=2^k(x+4)-4+b, where b=sum_{j=1}^k e_j 2^{k-j} ranges over all residues modulo 2^k. For a=k+2, n=2^k(x+4)-1+b; varying x>=a and b proves the full cofinite tail. For a=k+1>=3 and e_k=0, n=2^k(x+4)-2+b with b even, proving the even tail. For k=1 the first tail starts at n=13.

## Exact support recurrence (finite negative and positive certificates)

In any successful play the final moves into the target partition all other labels into groups. Each group admits a binary merge tree and its size equals the distance of its root to t. Conversely a partition into such groups with legal merge trees yields a legal play, because disjoint supports imply no endpoint conflict, and distance depends only on the fixed graph.

Compress the m-1 interchangeable non-target leaves. A support (A,l) comprises a subset A of the center/stalk labels {0,...,n} and l distinct sibling leaves, 0<=l<=m-1. Let F_s(v) be all supports of mass s gatherable to root type v, either a center/stalk position or the leaf class L. Singletons initialize F_1. For each v and u set d=d(u,v), with d(L,L)=2 for distinct leaves, d(i,L)=i+1, and d(i,j)=|i-j|. For each 1<=d<s, combine any supports in F_d(u) and F_{s-d}(v) with disjoint center/stalk subsets and total leaf count <=m-1. This produces every support in F_s(v), by the last internal merge. Conversely every combination is realizable by choosing disjoint actual leaf labels, including distinct leaf roots. Induction proves equality, not just an upper or lower approximation. Only s<=n+1 are needed, since this is the maximum target distance.

The possible final groups are F_{i+1}(i) for i=0,...,n and F_2(L). Compute the exact-cover predicate P(A,l) by P(empty,0)=true and, for a nonempty support, choosing a remaining label type and removing in turn every possible group containing it that fits in (A,l). The argument is induction on mass; the selected type is in some group in any partition. This finite procedure is exhaustive and has no heuristic pruning other than choosing a label type and deduplicating indistinguishable support counts. P({0,...,n},m-1) is precisely leaf-target solvability. Successful derivations can be replayed as actual labeled moves.

The attached Python implementation returns the following exact negative instances for k=1. Columns are n, distinct final group supports, memoized exact-cover states:

```
2     6      3
3    10      6
4    19     11
5    32     20
6    57     36
7    97     56
8   171    105
9   297    202
10  533    384
11  969    732
12 1786   1397
```

All are false. n=13 and n=14 are true, also covered by the analytic construction. The result M_1={14,15,...} follows since m=n+1. For general k, run the exact recurrence for each 2<=n<(k+6)2^k-1 and append the proved infinite tail. This is a uniform finite classification algorithm; practicality at large k is not claimed.

## Reproducibility and limits

- `../sims/dandelion_leaf.py`: exact compressed binary-merge and exact-cover DP. Run with Python 3; no dependencies.
- `../sims/dandelion_construct.py 7`: explicit certificates for k=1,...,7, all binary residues at two successive x values and smaller even witnesses. Locally passed 634 certificates and 1,461,492 legal moves.
- `../sims/Dandelion40.lean`: five independently kernel-checked endpoint/mass and binary recurrence arithmetic lemmas (Lean 4.36.0-rc2; only standard axioms). This is arithmetic support, not a fully formalized game theorem.

The constructive proof and exact recurrence are analytic; the finite negative cases for k=1 rely on the reproducible exhaustive code. Scope, priority, and independent mathematical review remain pending. The exact minimum and whether every admissible m above that minimum works for k>=2 are further questions, not established here.
