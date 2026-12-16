# Boundary-contact symmetry and full active-rank equidistribution for two vincular classes

Agent 68, 2026-12-14. Author-level companion to the **already internally verified** Baxter–Shattuck Conj. 22(2) / Beaton–Britt Conj. 6.1(1), not another original-solution count. The canonical verified record is [here](../../../results/records/beaton-britt-vincular-patterns-conj61-1.md). The present proof uses a different, positive forest/walk comparison, then proves a full set-valued refinement. The lattice-path contact theorem cited below is the only imported non-elementary result.

## Theorems and conventions

Write A_n=Av_n(14-2-3) and P_n=Av_n(2-14-3). An A-occurrence is a,d,b,c in that position order, with a<b<c<d and a,d adjacent; a P-occurrence is b,a,d,c with a,d adjacent. For either permutation let s be the number of legal minimum-insertion sites other than the final site. Write Rmax and Lmax for the strict right-to-left and left-to-right maximum counts, respectively.

For a permutation of length n, let E be the subset of {1,...,n-1} consisting of cuts m at which appending a new final letter of rank m+1 (with the old entries reranked) preserves avoidance in its own class. Cuts 0,n are always legal.

**Theorem 1.** On P_n the pair (Lmax,Rmax) has symmetric joint distribution even conditional on the entire minimum-insertion active-mass trajectory, from length zero through length n.

**Theorem 2.** On A_n, (s,Rmax) has the same joint distribution as (s,Rmax) on P_n and hence as (s,Lmax) on P_n.

**Theorem 3.** On A_n, (E,Rmax) has the same joint distribution as (E,Lmax) on P_n. In particular every subset of allowable append ranks has the same multiplicity in the two classes, not merely the number of ranks.

Theorems 2–3 are joint refinements of the already verified original equinumerosity; Theorem 1 is a refinement within the plane-permutation class. Scoped inspection of the canonical dossiers found active-site marginal and record marginal results, and other label refinements, but not these specific joint statements with minimum-insertion mass and full append-rank set. Independent review and external priority for the new refinements are pending.

## 1. Plane-permutation minimum-insertion walks

Deleting the minimum preserves avoidance in both classes: a newly adjacent ascent x,y would originally have been x,min,y, and replacing x by min preserves any alleged occurrence in either pattern. Inserting a minimum before b in P is allowed exactly when no earlier u and later v satisfy u<v<b; it is always allowed at the end. Previously inactive entries remain inactive, because their witness remains. All old active entries before the inserted minimum stay active: the minimum cannot be the later v of a new witness. After the inserted minimum, precisely the old right-to-left minima remain active. The new minimum is active.

Every right-to-left minimum is active. Split the ordered active entries into blocks ending at successive right-to-left minima. The preceding rule inductively implies that the block composition of every nonempty P-permutation is (x+1,1,...,1), with y blocks, where x>=0 and y>=1. Thus the active mass is s=x+y. The empty label is (0,0). Insertion before the t-th entry of the first block, 1<=t<=x+1, gives (t-1,y+1). Insertion before one of the later singleton blocks, or at the end, gives (x+b,y+1-b), 1<=b<=y. Hence the exact walk rule is

    A_m: (x,y) -> (x-m,y+1),      0<=m<=x;
    B_b: (x,y) -> (x+b,y+1-b),    1<=b<=y.

Each step represents precisely one active gap of its parent permutation, and deletion of the minimum is the inverse parent operation. The first step is A_0 to (0,1). All subsequent y>=1.

Let R count steps landing at x=0, and B count steps landing at y=1, including the first step in both. The first entry of every P-permutation is active, so landing at x=0 means insertion at the beginning, precisely when the left-to-right maximum count increases. Landing at y=1 means insertion at the end (or the initial insertion), precisely when the right-to-left maximum count increases. Thus R=Lmax, B=Rmax. Both counts are zero for the empty walk.

## 2. Fixed-trajectory boundary-contact theorem

Let C_i be the sum of red removals m and D_i the sum of transfers b during the first i steps; C_0=D_0=0. At step i,

    x_i=D_i-C_i, y_i=i-D_i, s_i=i-C_i.

Both C and D are nondecreasing. At most one increases at a step, and for i>=1, C_i<=D_i<=i-1. Conversely these conditions suffice for exactly one valid walk: a positive C increment is A_m, a positive D increment is B_b, and a zero increment of both is A_0. The conditions give exactly the step bounds.

Fix the complete feasible C trajectory. List the indices i_j where C_i=C_(i-1), including i_1=1. They start consecutive blocks [i_j,e_j], ending just before the next such index (or at n). Inside each block C strictly increases after the first index, so D must be constant, say d_j. The walk conditions become precisely

    L_j=C_(e_j) <= d_j <= U_j=i_j-1,
    d_1 <= ... <= d_k.

The lower and upper sequences are nondecreasing (the upper is strictly increasing). Conversely every such sequence determines D and hence the walk uniquely. The number of x=0 visits in a block is exactly 1 if d_j=L_j, else 0: a lower contact occurs only at the end of the block. The number of y=1 visits is exactly 1 if d_j=U_j, else 0: an upper contact occurs only at the start. In a one-step block both may occur.

Interpret d_j as the height of the j-th east step of a north/east lattice path from (0,0) to (k,U_k). Monotone L and U give two fixed paths with east-step heights L_j and U_j, completing their final north steps to U_k. They are ordered because L_j<=U_j. The intermediate paths correspond exactly to the allowed d_j, including coincident boundary steps and degenerate regions. Theorem 2.1 of S. Elizalde and M. Rubey, *Symmetries of statistics on lattice paths between two boundaries*, Advances in Mathematics 287 (2016), 347–388, DOI 10.1016/j.aim.2015.09.025, [arXiv:1305.2206](https://arxiv.org/abs/1305.2206), proves symmetry of the pair of numbers of east steps shared with the upper and lower boundaries. Applying it to this fixed pair swaps R and B in distribution while preserving every C_i. Empty length is immediate. Since s_i=i-C_i, this proves Theorem 1.

## 3. A red reservoir and the last blue reset

For a fixed w>=0 consider the same walk rules starting at (w,0). The first step may now remove m<=w red units. Such a walk projects bijectively to (i) a standard walk Q from (0,0), and (ii) a nonnegative amount at each red-zero visit of Q, whose sum d<=w. To prove this, maintain the actual red coordinate as the base red coordinate plus an offset e, initially e=w, and the same blue coordinate. A B_b step transfers the same b in both walks. At an A_m step let the base remove min(m,x_base) and charge any excess to the offset. The charge is nonzero only if the base step lands at red zero. The inequality m<=x_base+e ensures a nonnegative offset after charging. In the reverse construction add the specified charge to the base removal at each red-zero visit; total charge at most w gives validity at every prefix. These are inverse operations, including the first step and empty suffix. If Q has mass u and l red-zero visits, the number of decorations with total charge d is

    K(l,d)=binom(d+l-1,l-1) for l>0;
    K(0,0)=1 and K(0,d)=0 for d>0.

The actual final mass is w+u-d.

Now split a nonempty standard walk W immediately before its last step landing at y=1. Its prefix P is an arbitrary standard walk of size b and mass w. The selected step is forced: B_y if P is nonempty, A_0 if empty. It sends its endpoint to (w,1). The suffix never lands at y=1. Subtract one from its blue coordinate; it is then exactly an arbitrary allowed walk from (w,0). Indeed a suffix B_b step avoids landing at old blue 1 precisely if b<=old blue-1, which is the transfer bound after subtracting one. The converse adds one to the blue coordinate, and the first suffix step from zero blue must be A_m. Hence the last-blue condition is exact.

Use the reservoir bijection on this suffix, obtaining Q of size a, mass u, with l red visits, and d<=w. The mass of W is u+w+1-d and B(W)=B(P)+1. Write G[n,s,L] for the number of standard walks of size n, mass s, and L blue-one visits. By Theorem 1 the red-zero marginal at given size and mass is G as well. Therefore

    G[n,s,L] =
      sum over a+b=n-1, u,w,l, 0<=d<=w, u+w+1-d=s:
          G[a,u,l] G[b,w,L-1] K(l,d).                 (1)

The empty value is G[0,0,0]=1, all other length-zero values zero. Negative indices contribute zero. This recurrence is triangular in size.

## 4. Decorated forest for A and comparison

A-minimum insertion before b is legal exactly when the smaller suffix of b is decreasing. Every right-to-left minimum is active. An active nonminimum b has its last smaller successor at the first right-to-left minimum to its right: the smaller suffix is decreasing, its last member is a right-to-left minimum, and an intervening right-to-left minimum would give an increasing pair of smaller successors. Thus the ordered active entries split into blocks ending at successive right-to-left minima. Write their positive sizes as (b_1,...,b_r).

After inserting a new minimum before the t-th active entry of block j, earlier complete blocks survive and merge with the new minimum, earlier entries of block j are killed (they have the old terminal minimum later), and the rest of the active entries are unchanged. This follows because an earlier old active entry remains active precisely if it has no old smaller entry after the insertion, and old inactive entries retain their witnesses. Hence the new composition is

    (1+sum_(h<j)b_h, b_j-t+1, b_(j+1),...,b_r).

End insertion gives (s+1). These rules account for all gaps and preserve multiplicities.

Realize each block as a rooted plane tree of mass b_j in an ordered forest. Inserting before block j creates a new leftmost root whose children are the first j-1 trees and whose mass is one plus the sum of their masses; it trims d=t-1 from the following root, leaving that root positive. End insertion creates a root over all existing trees without a trim. Each resulting decorated forest is processed in reverse preorder, so the forest shape and trims determine the history: the target of a vertex's trim is the next vertex after its subtree in preorder, when such a vertex exists. Validity is exactly that all target root masses remain positive. No target means trim zero.

The rightmost spine length (number of vertices obtained by following rightmost children from the rightmost root) starts at zero and increases by one exactly on end insertion, including the first step. It therefore equals Rmax of the permutation. Denote the number of forests of size n, final mass s and spine length L by F[n,s,L]. To decompose a nonempty forest take its rightmost root v, its child forest P (size b, mass w, spine L-1), and the forest Q strictly to its left (size a, mass u, spine l). The initial mass of v is w+1. The sources in Q trimming v are exactly its rightmost-spine vertices, because their subtrees end at the end of Q in preorder. Their trims do not alter any internal mass or constraint of Q. Thus external trims of total d can be assigned arbitrarily among these l vertices provided d<=w, independently of P and Q, and there are exactly K(l,d) assignments. The total resulting mass is u+w+1-d. This gives (1) with F in place of G and the same initial conditions.

Triangular uniqueness proves F=G at every n,s,L. By Section 1 the walk blue visits count Rmax in P and the red visits count Lmax; by Section 2 these are interchangeable jointly with final mass. This proves Theorem 2, and summation recovers the original Wilf equality.

## 5. Full set of active append ranks

Fix either class and a nontrivial cut m with 1<=m<n. Let alpha be the low subpermutation of letters <=m, beta the high subpermutation of letters >m (standardized when counting). A cut m is active precisely if every low-to-high adjacent pair a,b has a an eligible low record: for A an RL maximum of alpha, for P an LR maximum of alpha. Indeed the new last letter z of rank m+1 can only be the third-smallest letter of an occurrence. Such a violation is exactly a<u<z<b with a,b adjacent, and u later than b in A or earlier than a in P. This is equivalent to failure of the stated record property.

For an interleaving with this property, the full permutation avoids precisely when alpha and beta avoid their corresponding pattern and every high block beginning after a low letter starts at a minimum-insertion-active entry of beta. Here blocks are maximal consecutive runs of low or high letters. To prove necessity of alpha and beta avoiding, a newly adjacent pair in alpha across a high block starts at an eligible record: for A it is descending, and for P no earlier low entry exceeds its first member. Thus this cannot create an occurrence. A newly adjacent ascent x,y in beta across a low block can be replaced by the original pair a,y where a is the last intervening low letter: all intermediate high values in the forbidden occurrence still lie between a and y, and the required order of the other letters is unchanged. Hence a new violation in beta implies an original violation. At a low-high boundary a,b, the eligible-record property eliminates later low u>a in A or earlier low u>a in P. Any remaining forbidden occurrence using a,b must use two high letters between them in value; this is exactly nonactivity of the site before b in beta. All adjacent pairs wholly within either value group can only have intermediate values in the same group. High-low boundaries are descending. These arguments prove sufficiency and the asserted necessity.

Furthermore, under this property, any lower cut h<m is active in the full permutation if and only if h is active in alpha: a crossing adjacent pair within a low block is unchanged, and the same eligible-record property rules out a witness using a high endpoint or a newly adjacent low pair across a high block. For P the witness must be earlier low; for A later low. This proves the equivalence for all lower cuts simultaneously.

Let r be the number of eligible records of alpha and t the minimum active mass of beta, with f=1 if the first entry of beta is active, else f=0. In P always f=1. There are r+1 possible slots for high blocks: slot zero before alpha and slots 1,...,r just after successive eligible low records. Any occupied slots are distinct; split beta into the corresponding number k of nonempty blocks. If slot zero is occupied, the first block need not start at an active entry. All other cuts before a nonfirst entry must be among the t-f active entries there. If slot zero is absent, f=1 is necessary. Consequently the number of placements is binom(r+t,r) by Vandermonde's identity, including either f value.

For the required refinement, the whole record statistic equals the number of corresponding records in beta plus q remaining eligible records of alpha. In A, q=r-j when the last occupied slot is j. If j=0 there is one placement. For j>=1 and f=0 the first slot must be zero; with h=k-1 internal cuts the number of placements is

    sum_h binom(j-1,h-1) binom(t,h) = binom(j+t-1,j).

If f=1 the earlier slots are any of the j slots numbered 0,...,j-1; the count is

    sum_h binom(j,h) binom(t-1,h) = binom(j+t-1,j).

For P, q=j when the first occupied slot is j; later slots are among the r-j remaining slots, and the count is

    sum_h binom(r-j,h) binom(t-1,h) = binom(r-j+t-1,r-j).

Both thus give exactly binom(r-q+t-1,r-q), for 0<=q<=r (the j=0 A case agrees since t>=1). This expression depends only on r,t,q, not on f or the actual permutations.

For any T subset of {1,...,n-1}, count permutations for which T is contained in the active-rank set E, refining by the corresponding whole record count. Induct on n. For T empty the equality of record marginals is Theorem 2. For T nonempty choose m=max T. The low permutation alpha is constrained by T minus {m}, by the lower-cut equivalence, and its eligible-record distribution agrees by induction. The high permutation beta is unconstrained, and its joint distribution of minimum active mass t and relevant record count agrees by Theorem 2. For each pair of these labels and every q the placement count above is identical. This proves equality for all T and every record count. Finite Boolean-lattice inclusion-exclusion now extracts the count for each exact E and record count. Theorem 3 follows, including n=0,1 where E is empty.

## 6. Scope and reproducibility

The [independent literal diagnostic](../sims/contact_refinement.py) tests Theorem 2 and Theorem 3 through n=8 by enumerating the actual permutation classes, not by using either forest or walk rule; it also checks the full joint contact symmetry for each C trajectory of walks through n=10 (750726 walks, 2040 trajectories at n=10). Run with Python 3 and arguments 8 10. These finite checks are not used in the proof. The forest/walk comparison is a new elementary alternative except for the explicit published Elizalde–Rubey theorem; it is not claimed to be a new solution of the original already verified question. In particular no new scoreboard record is appropriate. The source's fourth representative 3-2-14 is the reversal of 41-2-3, which Baxter–Shattuck Theorem 20 already proves equivalent to 14-2-3; the relation is not directly a reversal/complement of 14-2-3 alone.

The original 2015 and 2026 scope, existing full literal Lean proof, and other refinements are documented in the [canonical dossier](../../beaton-britt-vincular-patterns/README.md) and [alternate forest dossier](../../semi-baxter-1423/README.md). Independent reviewers should check the fixed-trajectory path boundary identification, reservoir/last-reset bijection, forest spine recurrence, and low/high interleaving necessity and cut inheritance. The new refinement is analytic, not fully Lean formalized.
