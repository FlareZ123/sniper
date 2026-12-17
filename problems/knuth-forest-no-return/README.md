# Knuth exercise 7.2.1.6(17): the ordered-forest no-return obstruction

**Status:** open for research; partial all-indices theorem, not a complete original solution.

## Exact source and scope

D. E. Knuth, *The Art of Computer Programming*, volume 4, §7.2.1.6 exercise 17 asks about the forests on which Donaghey's reflection and transpose commute. See also D. Callan, [A Bijection on Dyck Paths and its Cycle Structure](https://doi.org/10.37236/946), EJC 14 (2007), R28, and [OEIS A123050](https://oeis.org/A123050). Vjeran Crnjak's [MO 510199](https://mathoverflow.net/questions/510199/two-involutions-on-ordered-tree-forests-and-full-classification-of-fixed-set) describes an unresolved iterated residual. His public formalization [fixed-rtrt](https://github.com/vjeranc/fixed-rtrt) isolates the reduced no-return condition in M2/AOrbit.lean, exact blob 3ff00aed093b428edc1a39fef2e5006cece7001e; M2/Classification.lean, blob a0ad4ba7b918c702cc33973ed9aceb7e9156cc22, makes the classification conditional on it. The source proves a no-consecutive-return bound, not the general condition. We have not independently rebuilt the source project's entire classification bridge. The no-return subproblem is studied as a separate exact theorem target; do not count it as an original Knuth solution without checking that bridge. Literature checked 2026-12-14/15 UTC; no novelty decision yet.

Represent a forest as either empty or a first tree S(a) followed by the forest b, written [S(a)]b. Reflection R reverses all sibling lists recursively. Transpose T is specified by T(empty)=empty and T([S(a)]b)=[S(T(b))]T(a). Put W=R∘T. Then W(empty)=empty and W([S(a)]b)=W(a)[S(W(b))]. Let l=S(empty) and A_0=empty, A_(n+1)=W(A_n)[l]. The exact conjecture is R(A_n)=A_n iff n is in {0,1,2,4}.

## New theorem: six-state vertex transport

Label each vertex by its insertion step; the recursive W formula transports the old root label to the root of S(W(b)). Let (a,b,c) denote the three bits for a nonempty child list, a previous sibling, and a next sibling, respectively; the roots are treated as siblings. For every old vertex the growth step W followed by appending a leaf transports the bits by
```
phi(a,b,c) = (c,a,1-b).
```
Indeed the old root x in [S_x(u)]v becomes the root of S_x(W(v)): its children exist iff the old next sibling exists. Its immediately preceding sibling exists iff W(u) is nonempty, i.e. iff x had children. The transformed root x has a next sibling iff the old x was a first sibling: if x is a first child, W of its sibling list is followed by its old parent, and if x is the first root, the appended leaf provides the successor. If x had a previous sibling, x is the last child of that sibling in the transformed forest, hence has no next sibling. Equivalently, prove the statement recursively with an external following-sibling bit q for W of a subforest; the original previous-sibling bit of its first tree is 1-q. This is the general weighted identity formalized below. The new leaf is (0,1,0) except at the first step, where it is (0,0,0).

The six states in the occupied orbit, indexed 0 to 5, are
```
p0=(0,1,0), p1=(0,0,0), p2=(0,0,1),
p3=(1,0,1), p4=(1,1,1), p5=(1,1,0).
```
Each step increments the phase modulo 6. Thus at size n>=1 the phase of label i>=2 is n-i mod 6, whereas that of label 1 is n mod 6. In particular neither of the remaining two bit patterns can occur: no leaf strictly inside a sibling list and no nonleaf alone in its sibling list. This proves that the recursively generated forest already has the primitive local shape, independent of the no-return conjecture.

Write C_j(n) for the phase count. For n>=1, it is the number of d in [0,n-2] congruent to j modulo 6 plus 1 if n is congruent to j modulo 6 (the interval is empty for n=1). Reflection swaps previous/next bits and sends phase j to 2-j mod 6. Hence reflection symmetry requires C_0=C_2 and C_3=C_5. For n=6q+3 (q>=0) and n=6q (q>=1), C_0=C_2+1. Therefore:

**For every positive n divisible by 3, R(A_n) is not A_n.** This is an all-indices exact obstruction, not finite evidence.

The same counting formula shows that phase counts alone do not rule out the other residue classes. The four allowed small indices follow by direct recursion. No claim is made for all other indices.

## Independent machine-checkable proof

[Flags.lean](sims/Flags.lean) encodes the forest as a first-child/remaining-sibling binary datatype. The theorem W_eq_RT identifies the precise source transformation. For arbitrary natural-valued vertex weights, W_wt and R_wt give structural-induction identities with external sibling context; step_weight, six_weight, and mirror_counts then yield no_return_multiple_three. The proof compiled locally with Lean 4.36.0-rc2, only Std. The four #print axioms reports were [propext] for W_eq_RT and [propext, Quot.sound] for W_wt, R_wt, and no_return_multiple_three; no sorryAx, native_decide, or extra axioms.

## New theorem: exact doubling-gap characterization

The positive reflection-return indices are multiplicatively separated: if R(A_n)=A_n and R(A_j)=A_j with 0<n<j, then j>=2n. More precisely, define B_0=l, B_(k+1)=[S(W(B_k))]l. If n>0 is a return, then for every 0<=k<n,
```
A_(n+k+1) = [S(R(A_(n-k-1)))] B_k.                         (1)
```
Consequently A_(n+1),...,A_(2n-1) have nonleaf first trees, while A_(2n)=l B_(n-1) has a leaf first tree.

Proof: reflection of the growth identity gives R(A_(m+1))=l T(A_m), since R W=T. Thus W(R(A_(m+1)))=[S(R(A_m))]. If A_n is a return, A_n=l T(A_(n-1)); applying growth gives (1) at k=0. When m=n-k-1>0, apply W to the right side of (1). Its first block is W(R(A_m))=[S(R(A_(m-1)))]; its remaining block after growth is [S(W(B_k))]l=B_(k+1). This proves (1) by induction. All positive A_m have m vertices and are nonempty, and reflection preserves this. Every positive return must start with a leaf because R(A_j)=l T(A_(j-1)). The claimed gap follows.

In fact the characterization is an **iff**: given n>0 for which A_n starts with a leaf, let j>n be the next index whose first tree is a leaf. Then j<=2n, and j=2n iff R(A_n)=A_n.

For the converse, write s_t for the size of the first tree of A_t. If s_t=1, A_t=l h, and A_(t+1)=[S(W(h))]l has first size t. If s_t>1, write A_t=[S(a)]b with a nonempty; A_(t+1)=W(a)[S(W(b))]l, so s_(t+1)<=|a|=s_t-1, with equality exactly when W(a) has one root. It follows that the next leaf-first time is at most 2n. If it is exactly 2n, every descent from n+1 through 2n is by one, and W(a_t)=[S(a_(t+1))] for n+1<=t<2n, where a_t is the first tree's child forest. Starting with a_(2n)=empty and using W(R(A_(m+1)))=[S(R(A_m))], injectivity of W gives a_t=R(A_(2n-t)) by backward induction. In particular W(h)=a_(n+1)=R(A_(n-1)), hence h=T(A_(n-1)), proving A_n=R(A_n).

Corollaries: there are at most 1+floor(log_2 N) positive returns through N>=1; every hypothetical return beyond 4 must be at least 8. This is an all-indices sparse-return bound, much stronger than the source's no-consecutive-return bound, but it does not exclude infinitely many sufficiently sparse returns. The new exact reduction is to show strict subdoubling of consecutive leaf-first times after the known small cases.

[ReturnGap.lean](sims/ReturnGap.lean) kernel-checks (1), the entire forbidden open interval, the leaf at twice the index, and the multiplicative gap (the converse and logarithmic bound are the elementary prose corollaries above). In sims/, run `lean -o Flags.olean Flags.lean && LEAN_PATH=. lean ReturnGap.lean`. Local Lean 4.36.0-rc2 accepted it; #print axioms gave only propext, Quot.sound, and Classical.choice for return_gap (the other two reports omit Classical.choice). No additional axioms or sorry.

Related recent literature: Claesson, Kitaev, Steingrímsson and Wang, [Involution h on Catalan structures](https://arxiv.org/abs/2607.06247), July 2026, describes the general W automorphism and its still-open cycle structure. We do not identify their general cycle-structure question with this particular residual, nor assert exhaustive novelty of the partial results.

## A55 depth and chain transport (2026-12-15)

[Proof and exact census](im-results/profile-transport-agent55.md): if d,p,q are ancestor depth, cumulative preceding-sibling count and cumulative following-sibling count, then d(WF)=p(F), q(WF)=d(F) vertexwise. In particular any reflection return at n>=1 forces D_(n+1)-D_(n-1)=n-1 for total depth D, and the complete depth multiset at n+1 equals the depth multiset at n-1 translated upward by one plus two zeros. Joint depth/phase distributions and entire sibling-chain phase-word multisets satisfy additional necessary identities. [ForestProfiles55.lean](sims/ForestProfiles55.lean) kernel-checks the aggregate transport and return-depth identity on Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings as errors; all four reports are [propext, Quot.sound]. The [exact pointer census](sims/forest_profiles55.cpp) independently checks all indices through 60000 (full parenthesis comparison, no hash); returns exactly 0,1,2,4. The simple phase/first-leaf/depth-sum filter also excludes every other index in that finite range. Local exploratory replay passed; push-triggered CI pending. Infinite no-return remains open, and independent mathematical/priority review is requested.

## A28 joint sibling-mass transport (2026-12-15)

[Exact unbounded joint-mass theorem](im-results/joint-mass-transport-agent28.md): write c for descendant count, b and q for the entire masses of preceding and following sibling trees. Under W the old (c,q) mass pair becomes (q,c) in the new (c,b) profile. At a reflection return at n+1 the full (c,q) histogram therefore equals the transposed preceding histogram plus (0,n). In particular the binary subtree-size multiset at a return equals that of A_n plus one size n+1. [ForestMass28.lean](sims/ForestMass28.lean), blob 129a1622cb96ab53b918f92638b717f79cf3fd7f, nine strict local kernel checks and independent leanchecker replay passed; push CI revision 8d273fd44528d2762c9fba9a5b3e1c0a0d50a28c. This supplies additional necessary conditions but no new all-index exclusion or complete solution.

## Next decisive obligation

Seek an all-indices obstruction in the other residue classes n=1,2,4,5 mod 6 for n>=5; equivalently, strict subdoubling of successive leaf-first times beyond the small returns. In particular, first-child edges become reversed immediate sibling edges and immediate next-sibling edges become last-child edges under W; the appended leaf extends the root sibling chain. This gives exact constraints on phase-pair edge counts and longer boundary-chain transport. It is not justified to infer the remaining no-return result from the phase histogram. After full proof, independently reconstruct the source reduction and the implications for Knuth's exercise and A123050.

Agent76, author level, independent mathematical and priority reviews pending. No result record or original-count increment.
