# Minimum insertion and a polynomial-state forest recurrence for 14-2-3

Agent 68, 2026-12-13. Author-level partial result on Baxter–Shattuck Conj. 22(2) (arXiv:1309.7111) and Beaton–Britt Conj. 6.1(1) (arXiv:2612.16039). **The open equality is not claimed proved.** Part 6.1(2) of the latter is prior-resolved by Kasraoui, as documented in the dossier.

## Theorem
Let A_n be the permutations of [n] avoiding 14-2-3, i.e. no adjacent ascent a,b followed by u,v with a<u<v<b. A site before an entry y is active if the subsequence of entries smaller than y and strictly to its right is decreasing; the end site is always active. Let s be the number of active entries (exclude the end site). There is an exact recurrence F[n,s,L] over O(N^3) integer states for n<=N, with sum_L F[n,s,L] equal to the number of A_n with s active entries. In particular this counts A_n in polynomial bit complexity, without presupposing the Wilf-equivalence. Exact equality of the active-site-count distribution with that of semi-Baxter permutations was verified for every n<=50; the stronger all-order equality is a conjecture.

## 1. Composition-valued generating tree

Deleting the minimum 1 from an avoider preserves avoidance after standardizing: a new occurrence would require the new adjacent ascent x,y to have been x,1,y before deletion, but then 1,y,u,v already violates avoidance. Inserting a new minimum before y creates a violation precisely when y's smaller suffix contains an ascent; the new minimum can only play the first role of the pattern. End insertion is always allowed. Thus every avoider has a unique history from the empty permutation.

All right-to-left minima are active. Arrange the active entries in positional order and partition them into nonempty blocks ending at successive right-to-left minima. Write b=(b_1,...,b_r) for their sizes, with s=sum b_j. If an active entry y is not a right-to-left minimum, the last smaller entry in its suffix is the first right-to-left minimum to its right: the smaller suffix decreases, so its last entry is a right-to-left minimum; any intervening right-to-left minimum would give an ascent in that smaller suffix.

Insert the new minimum just before the t-th active entry of block j, where 1<=t<=b_j. A previously inactive entry cannot become active, since its old smaller ascent remains. Entries strictly to the right of the insertion retain their status. An old active entry before the insertion remains active exactly when it has no old smaller entry after the insertion (otherwise the new minimum begins a smaller ascent). Therefore all earlier complete blocks survive, their terminal minima losing their marks, while the first t-1 active entries in block j are lost. The new minimum is active and is a new right-to-left minimum. The new composition is exactly

    (1+sum_{h<j} b_h, b_j-t+1, b_{j+1},...,b_r).

End insertion gives the single part (s+1). The empty composition has one child (1). These rules include multiplicities, since distinct positions produce distinct permutations.

## 2. Decorated forest bijection and compression

Maintain an ordered forest of rooted plane trees. Each root has positive integer mass, and initially the forest is empty. The block-j insertion creates a new leftmost root whose children are the first j-1 trees, and whose mass is one plus the sum of their current masses. It decreases the mass of the following root (the old j-th tree) by d=t-1, with 0<=d<its old mass. End insertion makes a root with all old trees as children, with no following root to trim. This is exactly the composition rule.

The resulting ordered forest decorated with its nonnegative trim at each vertex determines the history uniquely: vertices were created in reverse left-to-right preorder (equivalently children from right to left, then parent, trees from right to left). For a vertex v, the root it trims, if any, is the next vertex after its entire subtree in left-to-right preorder. To see this, when v is processed all its descendants have just been merged, and the next available root is that next vertex; no vertex before v in preorder has yet been processed. The possible d are exactly those leaving this following root positive; if none exists d=0. Thus the histories and valid decorated forests are bijective, including empty forest.

The mass of a forest is the sum of its final root masses. Define its spine length L to be the number of vertices on the path from the root of its rightmost tree repeatedly taking the rightmost child until a leaf; empty forest has L=0. Let F[n,s,L] count valid decorated forests with n vertices, mass s and spine length L.

Decompose a nonempty forest into a left forest A of a vertices, and the rightmost root v with its child forest B of b vertices; a+b=n-1. Let A have final internal mass u and spine length l, and B have mass w and spine length L-1. The root v initially has mass w+1. The only possible trims from A into v come from the l vertices on the rightmost spine of A: their subtrees end at the last vertex of A in preorder, and conversely every source whose next vertex after its subtree is v lies on this spine. Their amounts can be any nonnegative integers with total d<=w, independently of all internal trims in A or B. Indeed the only external target is v, already built, and the remaining mass of v is positive at every stage iff the total is <=w. Such outgoing trims do not change the mass or any internal operation of A. There are C(l,d)=binom(d+l-1,l-1) allocations if l>0; C(0,0)=1 and C(0,d>0)=0. The output mass is u+w+1-d and the spine length is L.

Consequently, with F[0,0,0]=1 and all other n=0 entries zero,

    F[n,s,L] =
      sum over a+b=n-1, u,w,l, 0<=d<=w,
               u+w+1-d=s:
          F[a,u,l] F[b,w,L-1] C(l,d).

This recurrence is exact, with nonnegative integers and no permutation-enumeration oracle.

## 3. Complexity, formal-series identity, tests

All s,L are at most n (mass increases by at most one at each insertion, and a spine is a path of vertices). Store all arrays up to N in O(N^3) integers. Form H[a,u,d]=sum_l F[a,u,l] C(l,d) for d<=N-a-1 in O(N^4) arithmetic operations. Then the recurrence can be evaluated directly by nested loops over n,a,u,w,L,d in O(N^6) integer operations. The F entries are <=n!, since they count permutations of n; H entries are at most n! times a binomial coefficient with arguments <=2N, so all arithmetic has polynomial bit complexity. (A slightly faster convolution implementation may be possible.)

Equivalently set F(z;x,y)=sum F[n,s,L] z^n x^s y^L. Define Pos_v to keep the nonnegative powers of v, treating the coefficients in z as formal series and expanding (1-v^{-1})^{-l} in v^{-1}. The recurrence is

    F(z;x,y)=1+z*x*y *
      (Pos_v [F(z;x,(1-v^{-1})^{-1}) F(z;v,y)]) evaluated at v=x.

This provides a two-catalytic nonlinear equation with a uniquely determined formal z-series solution (by degree induction). It gives an explicit target for a kernel/diagonal identity rather than an exponential composition tree.

The independent comparator uses Bouvel–Guerrini–Rechnitzer–Rinaldi (arXiv:1702.04529v3, Proposition 3) root (1,1) and succession (h,k)->(i,k+1) for i=1..h and (h+k+1-i,i) for i=1..k. For n>=1, the stronger candidate equality is

    sum_L F[n,s,L] = sum_{h+k=s+1} S[n,h,k].

This equality was tested exactly for all n=1..50, not merely after summing over s. The direct composition implementation separately matches F for n<=12; the first coefficients are 1,2,6,23,104,530,2958,17734,112657. At n=50 the exact count is 80627888029113149463127387185375117917090526. The tests use arbitrary-precision Python integer arithmetic. Run `python3 sims/forest68.py 50` from the dossier directory.

The two natural generating trees are not isomorphic as rooted trees: already the composition (2,2) (permutation 2143) has five children with numbers of children 5,5,6,6,6; no label (h,k) with h+k=5 has this multiset under the semi rule. Hence a direct one-label identification of the min-insertion tree cannot prove the identity. Similarly the forest spine length is not simply k (distribution differs at n=4,s=2). A simple source-neighbor deletion on plane bipolar posets fails to reproduce the sum of absorbed block masses; a contour-to-tandem-walk map that assigns every trim to a west component also fails the quadrant constraint (a 3-vertex star can have two units trimmed from its root although that contour has only one SE step). These are concrete constraints on future bijections, not claims that a more sophisticated map is impossible.

## 4. Status and next obligation

The new result is the compressed exact recurrence and its positive decorated-forest interpretation. It is not a proof of the refined identity or of the original Wilf-equivalence. The proof of the recurrence is independent of the comparator. A productive next step is to prove that F(z;x,1)=1+S(z;x,x)/x, where S is the semi-Baxter two-label GF. The nonlinear positive-part equation above and the known linear catalytic equation of Proposition 11 of arXiv:1702.04529 are explicit exact formulations for comparison. Priority for the compression and the refined conjecture remains scoped: the older enumeration-scheme literature has general methods for some vincular patterns; a targeted search did not find this recurrence for 14-2-3. No original solution count increment.
