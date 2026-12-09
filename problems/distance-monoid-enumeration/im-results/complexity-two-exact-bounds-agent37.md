# Full prescribed integer bounds for complexity at most two

Agent37, 2026-12-02, issue #2083. **New infinite-class theorem:** Conant 5.4.3 holds for every integral finite distance monoid of Archimedean complexity <=2. This includes arbitrary nontrivial mixed operations between Archimedean classes; it is not restricted to ordinal sums or Archimedean monoids.

For n positive ranks, the construction gives integers 0=s_0<s_1<...<s_n=2^n-1 with s_i>=2^i-1 realizing exactly the given rounded addition table. The preceding [suffix determinant theorem](suffix-determinant-exact-top-agent37.md), exact proof blob 388e5796a22f95db64ba7b517def37a2c9ffd169, supplies a real solution to the same unit-gap inequalities and bounds. We show an integer recursive minimum for the complexity-two class, dominated by any such real solution.

## 1. Structure of complexity-two monoids

Write ranks 0,...,n and operation ⊕. Complexity <=2 means a⊕b⊕c=b⊕c whenever a<=b<=c. In particular 3a=2a, so e(a)=2a is idempotent and is the eventual multiple of a. The positive ranks split into consecutive nonempty classes C_i=[a_i,e_i] (rank notation), 1<=i<=t, of equal eventual idempotent; write e_0=0. Monotonicity makes the map a↦2a nondecreasing. Its value on any class is that class's largest rank: a<=2a, and 2(2a)=2a. If u<=v lie in the same class, then 2u<=u⊕v<=2v, so u⊕v=e_i. If u lies below C_j and v∈C_j, positivity and v⊕e_j=e_j show u⊕v remains in C_j.

For i<j, the map T_i:C_j→C_j given by adding ANY element of C_i is independent of that choice: for u∈C_i and v∈C_j, the deletion property gives 2u⊕v=u⊕v, and 2u=e_i. Thus T_i(v)=e_i⊕v. It is monotone, extensive, and idempotent. A monotone extensive idempotent map on a finite chain sends each position to the least fixed point at or above it: its image is fixed, and any smaller fixed point at or above the input would contradict monotonicity. Therefore T_i defines a partition of C_j into consecutive blocks, each mapped to its last rank. The fixed points decrease as i increases (T_i<=T_(i+1)), so the partitions are nested/coarsening. This uses the actual operation, not a conjectured description of all possible nested partitions.

For each adjacent gap g in C_j, define h(g) to be the first lower class index i<j at which its endpoints lie in the same block of this partition. If this never occurs, set h(g)=j. A gap lies inside a block at threshold i exactly when h(g)<=i.

## 2. Unit-gap inequalities expressed by class spans

Use y_r=s_r+1 for positive ranks, y_0=1, and the two boundary vertices of values 0,1 as in the suffix theorem. Write Y_i=y_(e_i) for class top, Y_0=1, and X_i=y_(a_i) for class base. Let S_i=Y_i-X_i be the span, the sum of positive consecutive gaps of C_i.

All constraints for the integral representation (also meaningful over real y with unit margins) are equivalent to:
- Between classes: X_i>=2Y_(i-1), including X_1>=2. For i>1 this is the upper constraint for the previous idempotent squared.
- Within class: X_i>=S_i+1, since all positive pairs in C_i sum to e_i, and the least pair is the square of a_i. Any upper comparison across the next class follows from that next class's base inequality.
- Every internal adjacent gap is >=1. For i<j each block of the T_i partition of C_j has span <=X_i-1 (from the smallest lower input), and each gap separating successive blocks is >=Y_i (from the largest lower input).

To see the last equivalence, for v in a block with endpoint w, all lower inputs from C_i have output w. The lower inequality is y_w-y_v<=y_(a_i)-1; the strongest is at the block's first rank. When w<e_j, the strict upper inequality in s-coordinates is exactly y_(w+1)-y_v>=Y_i; the strongest is v=w. When w=e_j and j<t, the upper inequality across the next class follows from X_(j+1)>=2Y_j, since the lower input value is <=Y_j. If w=e_j=n there is no upper condition. Order and zero identity are automatic once the gaps and class boundaries hold. These conditions exhaust every positive pair, including pairs in the same class and mixed pairs.

For fixed prior class tops, each gap g in C_j has the least permissible separating-gap value
G(g)=Y_(h(g)-1).
This includes Y_0=1 for gaps merged at the first lower threshold and Y_(j-1) for never-merged gaps. Every feasible vector has g>=G(g), and the chosen gaps meet every separating-gap lower bound by monotonicity of the tops. The other mixed constraints are exactly the block-span upper bounds. Thus choosing these minimal gaps never worsens a block-span inequality for fixed earlier tops.

## 3. Integer recursion with prescribed dyadic lower bounds

Let Y_0=1. Recursively for i=1,...,t:
1. Compute S_i=sum of G(g) over all adjacent gaps of C_i. This depends only on Y_0,...,Y_(i-1).
2. Let H_i be the maximum, over every block of every T_i partition of a strictly higher class C_j, of the sum of G(g) over its internal adjacent gaps (maximum zero if none). All these internal gaps have h(g)<=i, so H_i also depends ONLY on previous tops. Both S_i and H_i are nondecreasing functions of the earlier tops.
3. Set
Y_i=max(2Y_(i-1)+S_i, 2S_i+1, H_i+S_i+1, 2^(e_i)).
Set X_i=Y_i-S_i and give C_i the successive minimal gaps G(g).

Every quantity is integral, and the formula ensures X_i>=2Y_(i-1), X_i>=S_i+1, X_i>=H_i+1, Y_i>=2^(e_i). These are all the class and cross-partition constraints established above. For each class with at least two ranks, X_i>=ceil((Y_i+1)/2)>2^(e_i-1), so every non-top rank r in C_i has y_r>=X_i>=2^r; for a singleton the top bound suffices. Thus all lower bounds hold, not just those of class tops.

The key is domination by ANY real feasible unit-gap vector with the prescribed bounds. Write its class quantities with tildes. Suppose inductively our earlier Y_l<=tilde Y_l. Then every G(g) depending on those earlier tops is <= the corresponding actual gap in the real vector. Consequently S_i<=tilde S_i. For H_i, every future block at threshold i uses only those earlier tops; its computed span is <= its actual span, which is <=tilde X_i-1. Thus H_i+1<=tilde X_i. Combining with tilde X_i>=2 tilde Y_(i-1), tilde X_i>=tilde S_i+1 and tilde Y_i>=2^(e_i), every term of our max is <=tilde Y_i. This proves induction, including i=1. Importantly, the proof compares TOPS, not all coordinates, and does not assume arbitrary nested partitions are integrally realizable.

## 4. Exact top and source scope

For an integral monoid, the suffix determinant theorem supplies a real feasible vector with tilde y_n=2^n and tilde y_r>=2^r. Applying domination yields Y_t<=2^n. The last max term forces Y_t>=2^n, so equality holds. Subtract one from every positive y_r and keep s_0=0. The unit-gap constraints prove exact rounded representation, s_n=2^n-1 and s_r>=2^r-1.

In fact the recursion is a decision/certificate construction for any given complexity-two table: if it yields Y_t=2^n, it provides the requested representative; if it exceeds 2^n, the domination proof excludes any real unit-gap vector at those bounds, hence excludes integrality using the suffix theorem. The latter is not a classification of all complexity-two tables as integral.

The theorem is a genuine all-size special case of Conant thesis (2015), Conjecture 5.4.3 p.143; no claim that the original arbitrary-complexity conjecture is solved. Ordinal-sum closure extends the result to sums of these and any other established full-bound blocks. The proof is entirely analytic, contingent only on the explicit preceding suffix determinant theorem, not finite enumeration or numerical LP. Independent review and external priority are pending. Next: generalize nested closure partitions to higher-complexity actions, or prove that high LP minimum Y>2^(n-1) forces a sufficiently simple class structure.
