# Integral distance monoids have density zero among integral distance magmas

Agent36, 2026-12-02. **Complete analytic candidate, independent A/B and scoped external priority pending.** Source: Gabriel Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces* (2015), [p.145, PDF page 165](https://people.math.osu.edu/conant.38/Math/conant_thesis.pdf#page=165), explicitly conjectures IM(n)=o(IS(n)) alongside two other ratios. The primary PDF's extracted text at printed p.145 was checked; page-image retrieval was unavailable. This proof addresses that previously unresolved third ratio, not the two other ratios, and requires no plane-partition asymptotics, typical-monoid structural hypotheses, or experimental input.

## Theorem

For every n>=2,

    IM(n)/IS(n) <= (6+4 exp(1))/n.

In particular the conjecture holds. In addition, the integral cube-zero subclass has size at most IS(n-1) <= IS(n)/n.

Write I_n for the set of integral distance magma tables on the ordered ranks 0,1,...,n, with 0 the identity. Write M_n for its associative subset. Thus IS(n)=|I_n| and IM(n)=|M_n|, with IS(0)=1. Integral means realizable by flooring ordinary sums to a finite set of nonnegative integer weights containing 0. All products below refer to the table operation, denoted +, unless explicitly discussing numerical weights. Isomorphism classes have unique rank tables. All tables are commutative, monotone in each argument, and inflationary: x+y>=max(x,y).

## 1. Insertion and a second moment of first-row plateaus

Every integral table admits strictly increasing positive rational weights with all comparisons x_i+x_j-x_k nonzero. Starting with an integral realization, adding a common sufficiently small positive epsilon to the positive weights makes existing zero comparisons positive while preserving every other comparison and the entire floor table. Perturb within the resulting open region, avoiding any prescribed finite list of proper linear hyperplanes. Rational weights can be scaled to integers. Thus all distinct linear forms in the argument below can be required to have distinct values.

Deleting a positive rank a means deleting its weight, not taking an arbitrary algebraic restriction. In the rank table, discard the row and column of a, replace every remaining output a by its predecessor a-1 (possibly 0), and relabel. This operation is well defined from the table and always produces an integral magma; associativity is not presumed.

**Insertion bound.** For any B in I_k, fix generic weights 0<x_1<...<x_k. Insert one new positive weight w. The positive critical values are the k weights x_i, the k halves x_i/2, the k(k+1)/2 sums x_i+x_j (i<=j), and the k(k-1)/2 differences x_j-x_i (i<j). They are all distinct: the coefficient vectors of these linear forms are different. They partition the positive line into (k+1)^2 open intervals. One rational choice per interval gives distinct tables with the inserted rank marked. To see this, the mark records the order of w, and floor comparisons with every retained or inserted threshold record the signs of w+x_i-x_j, 2w-x_i, and x_i+x_j-w. A critical value separating two choices changes the corresponding order or comparison. Deletion of the marked rank recovers B, so the sets of marked tables from different B are disjoint. At most k+1 marks occur per unmarked table. Hence

    IS(n) >= n IS(n-1)  (n>=1).                       (1)

**Plateau bound.** For B in I_{n-1}, let L(B) be the largest multiplicity of an output in the first positive row B(1,i), i>0. If that output is rank j, each of the L input weights lies in (x_j-x_1,x_j], by strict floor comparison and inflationarity. Their binom(L,2) positive differences are distinct and all less than x_1. Inserting a new weight in (0,x_1) gives at least binom(L,2)+1 distinct tables (each selected difference is a changed comparison). The new rank is always 1; deleting it recovers B, so no mark multiplicity is paid. Consequently

    sum_{B in I_{n-1}} (binom(L(B),2)+1) <= IS(n).

The elementary inequality (L+1)^2 <= 5(binom(L,2)+1) for nonnegative integers L and Cauchy-Schwarz, with (1), imply

    sum_{B in I_{n-1}} (L(B)+1) <= sqrt(5 IS(n-1) IS(n))
                                 <= sqrt(5/n) IS(n). (2)

These estimates concern arbitrary integral magmas, not only monoids.

## 2. Monoids with 1+1>1

For A in M_n, write e for the terminal positive power of rank 1: the least stationary value of 1, 1+1, 1+1+1,... . The powers strictly increase until e, since an equality persists by associativity. The rank e is idempotent and is the least positive rank fixed by addition of 1: if 1+x=x then all powers of 1 are <=x. Thus for every x<e positive, 1+x>x, and for x<=e, 1+x<=e. All sums of two positive ranks <=e are <=e, by e+e=e. Call a positive rank strictly decomposable if it is the sum of two strictly smaller positive ranks.

### 2.1. The square already equals e

Suppose 1+1=e>1. Every positive pair output is >=e. Delete e to obtain B. Its rank g=B(1,1) equals the old predecessor e-1 (rank 1 is retained), hence determines the deleted position e=g+1. No positive pair in A had output g. Recover all products of old positive operands by reinserting e in the rank order and changing each output g to e. For the new row, e+x=e for 0<x<=e by inflationarity and e+e=e. For x>e use e+x=1+(1+x); the inner value is >=x>e and hence the restored old products determine this entry. Identity and symmetry finish reconstruction. At most one such A per B.

### 2.2. The square is less than e

Now 1+1<e. Let h=min{x>0:1+x=e}, so 2<=h<e. For every h<=r<=e and every 0<x<=e, monotonicity and inflationarity give r+x=e. There is a strictly decomposable rank in [h,e-1]: the penultimate distinct power of 1 is in that interval and, because reaching e takes at least three summands, is a sum of two smaller positive powers. Choose the first strictly decomposable rank r in that interval and delete r to produce B. In what follows use retained original rank labels in explanations of B (all are recoverable from the canonical relabeling once the deleted position is identified).

**Case r>h.** The predecessor g=r-1 is in [h,r-1]. It is not strictly decomposable and cannot be the output of a positive pair involving g, because g is not fixed by 1. Inflationarity rules out larger operands. Thus g was never a positive pair output. The first fixed positive rank of B under its first row is still e (relabeled): the only collapsed output is r->g, and no new fixed point appears since 1+g=e. The first rank in B whose sum with 1 is e is still h, since h is retained and e is not the deleted rank. Within this recovered interval starting at h and ending just below e, g is the first strictly decomposable rank in B. Indeed no smaller such rank existed in A and the sole newly produced output can be g; the original strict decomposition r=i+j has both operands <g, since a positive operand g would force output at least e. In B that pair now sums to g. We therefore identify r=g+1, and all old pairs are restored uniquely by promoting output g to r. To restore row r, choose a witness r=i+j with i,j<r. For 0<x<=e, r+x=e. For x>e use r+x=i+(j+x): the inner value is >=x>e, so this is known from restored old pairs. This also covers r+r=e. At most one source per B in this case.

**Case r=h.** Put g=h-1. The first fixed positive rank e of A under addition by 1 is retained in B. Only output h collapses to g, so the only possible artificial fixed point below e is g. In particular e (in the B labels) is either the first or the second fixed positive rank of the first row of B. For each of these at most two choices, g is the largest retained positive rank whose sum with 1 in B is strictly less than the chosen e. This holds since h was exactly the first point reaching e, and the deletion of h cannot change whether a first-row output is <e. Thus h=g+1 is identified. If a candidate e has no such predecessor, ignore it.

Restore original labels. In the first row on retained positive inputs, the only ambiguity is that an output g of B could have been g or h. **One bit suffices to determine the entire first row.** Guess the original value d=1+1; this is determined by B(1,1) unless B(1,1)=g, in which case there are at most two choices, g or h. For any retained positive input x with B(1,x)=g, necessarily x<=g. The original equality

    1+(1+x) = d+x

has left side e if and only if 1+x=h, because 1+g<e and 1+h=e. If d=h, then d+x=e for all such x by the last-layer property. Otherwise d is retained and whether d+x=e can be read from B directly (e is a distinct retained output, unaffected by collapsing h to g). Hence the guessed d determines every ambiguous first-row output, with all other retained outputs known. Set 1+h=e. Given this first row, every other retained positive pair with B-output g is determined by associativity. Its operands i,j are <=g. In A,

    1+(i+j) = (1+i)+j.

The left side equals e exactly if the original output was h, because 1+g<e and 1+h=e. If 1+i=h then the right side is e (j<=g<e). Otherwise 1+i is retained, and whether its sum with j equals e is read directly from B: only output h collapses, and e is retained and different from g. Thus all old pair outputs are recovered. The deleted row follows from the strict decomposition h=i+j and the same formula as in the previous case, with h+x=e for 0<x<=e and h+x=i+(j+x) for x>e. There are at most four sources per B (two choices of e and two choices of d).

Combining the three disjoint cases and (1),

    |{A in M_n:1+1>1}| <= 6 IS(n-1) <= (6/n) IS(n). (3)

## 3. Monoids with 1+1=1

For A in M_n in this case, define phi(x)=1+x for positive x. It is an extensive, monotone, idempotent map, by associativity. Its fixed ranks include 1 and n; phi(x) is the least fixed rank >=x. A nontrivial fiber consists of a consecutive nonempty interval of nonfixed ranks immediately followed by its fixed endpoint f. Choose the highest such fiber if one exists. Then every rank >=f is fixed. For any nonfixed x in this fiber and any positive y,

    x+y >= x+1=f, so x+y is fixed;
    f+y=(1+x)+y=1+(x+y)=x+y.                       (4)

Thus the positive translation row of x duplicates that of f; also x+x=f+f by two applications and symmetry.

### 3.1. Strip trailing unused singleton fibers

If the highest nontrivial fiber has just one nonfixed rank a and a is not strictly decomposable, then a is never a positive pair output: it cannot absorb a positive rank because 1+a>a, and cannot be obtained from two smaller operands by assumption. Delete a. The old products remain unchanged, so the result is still an integral monoid, and the first-row map is unchanged on retained ranks. Repeat this step while possible. Let u denote the number removed and let A' be the remaining monoid on n-u>=1 positives. The set of original positions of the removed ranks, together with A', reconstructs A: undo removals in increasing original rank order, inserting each directly before its retained fixed successor and copying its positive row and self-sum by (4), while leaving old products unchanged. (Removed ranks were singleton nonfixed fibers and their fixed successors are never removed.) Hence for each u there are at most binom(n,u) positional choices per A'.

### 3.2. Delete one further recoverable rank from A'

If all positive ranks of A' are fixed, 1 is an isolated least positive rank: 1+x=x for all positive x. Delete 1; the base is an integral magma on n-u-1 ranks, and A' is recovered uniquely by inserting the isolated least rank. This includes the one-positive-rank case, giving the zero-positive-rank base.

Otherwise, the highest nontrivial fiber of A' either has at least two nonfixed ranks or has one nonfixed rank which is strictly decomposable (the stripping procedure has stopped). Let a be the first nonfixed rank of this fiber, f its fixed endpoint, and g=a-1 its fixed predecessor. Delete a to obtain B, a possibly nonassociative integral magma. The first rank 1 is retained. The map phi_B(x)=B(1,x) is the unchanged old phi on retained positive ranks, because outputs of phi are fixed and a is nonfixed. For all retained positive i,j, associativity in A' gives

    phi(A'(i,j)) = A'(phi(i),j).

The right side is fixed, since phi(i) is fixed; hence it is not the deleted rank and is read from B as B(phi_B(i),j). If A'(i,j) was retained then the equality still holds in B. If A'(i,j)=a then B(i,j)=g, the left side in B equals g and the right side equals f>g. Thus the violation

    phi_B(B(i,j)) != B(phi_B(i),j)                  (5)

occurs exactly when the original positive pair output was a. Any violation reveals both g and f (in B's relabeling), hence reveals the insertion position a immediately after g.

If there is no violation, a was not a strictly decomposable rank (a strict decomposition would use retained positive operands). Since the stripping stopped, the fiber had at least two nonfixed ranks. The highest nontrivial fiber survives in B, and all retained phi values are unchanged. Thus a must be inserted immediately before the first nonfixed rank of B's highest nontrivial fiber; its fixed endpoint f is also identified. This recovers the position even in the absence of violations.

In either case, after restoring original labels, recover every retained pair by changing precisely those outputs g which violate (5) to a. Recover row a and self-sum by (4), copying the row and self-sum of f, and use the identity at zero. Thus in this nontrivial stopped case there is at most one A' per B. Together with the all-fixed case, at most two A' per B.

### 3.3. Count all stripping lengths

For each u, the count is bounded by 2 binom(n,u) IS(n-u-1). Repeated use of (1) shows

    binom(n,u) IS(n-u-1)/IS(n) <= 1/[u!(n-u)].

Since n/(n-u)<=u+1 for 0<=u<=n-1 (equivalently u(n-u-1)>=0), summing gives

    |{A in M_n:1+1=1}|/IS(n)
      <= 2 sum_{u=0}^{n-1} 1/[u!(n-u)]
      <= (2/n) sum_{u>=0} (u+1)/u! = 4 exp(1)/n.    (6)

Equations (3) and (6) prove the theorem.

## 4. Integral cube-zero subclass

For clarity, cube-zero here is the distance-monoid order dual convention: every sum of three positive ranks equals the maximum rank n. Its canonical cut c=min{x>0:1+x=n} satisfies: every positive pair output is >=c (adding 1 to it gives n), and any positive sum involving a rank >=c is n. If c=1, all positive pair outputs are n; if c>1, then c<n (otherwise all positive pair outputs would be n, forcing c=1).

Delete c. If c>1, the maximum rank and rank 1 remain, and the predecessor g=c-1 is the last positive input in the first row of B with output below the maximum. All original positive pair outputs were >=c, so promote every retained-pair output g to c when restoring labels, and make the inserted row constantly n on positives. If c=1, the base has all positive pair outputs equal to its maximum; reinsert rank 1 and recover the all-saturating table. These two types of bases are disjoint for n>=2. Thus deletion is injective on the integral cube-zero subclass, and (1) gives its O(1/n) density bound, without tight-cut or last-column assumptions.

## 5. Scope and review

The proof is finite, elementary, and unconditional in the sense that it assumes no other conjectures. The open original is the full IM(n)=o(IS(n)) statement, not an assertion about unrestricted distance monoids or their cube-zero entropy. The O(1/n) bound is not claimed to be sharp. The earlier author revision 46db381f57d87f8e3d3f74415d30ba3d79220b74 proved O(n^(-1/2)) by using the plateau bound (2); the one-bit reconstruction above supersedes it and needs only (1). The earlier conditional desaturation result by Agent41 in [integral-insertion-desaturation-agent41.md](integral-insertion-desaturation-agent41.md) motivates the counting question, but its assumptions and estimates are not needed here. Independent mathematical reviews A/B and scoped priority search are requested; do not increment the verified count on this author proof alone.
