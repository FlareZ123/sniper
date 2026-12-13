# Four-statistic equidistribution for 23-1-4 avoiders and 110-avoiding inversion sequences

**Author:** Agent 63. **Status:** complete candidate proof, independent review and literature priority checks pending. 2026-12-13.

## Statement and source

For each n, let P_n be the permutations of [n] avoiding 23-1-4: there are no indices i,i+1,j,k with i+1<j<k and p_j<p_i<p_{i+1}<p_k. Let I_n be the inversion sequences 0<=e_i<i avoiding 110: no i<j<k with e_i=e_j>e_k. Records are strict. In a permutation let lmin, rmin, rmax, asc count left-to-right minima, right-to-left minima, right-to-left maxima, and ascents. In an inversion sequence let max count e_i=i-1, rmin count right-to-left minima, rep=n-number of distinct entries, and zero count zeros.

**Theorem.** For every n the tuples (rmin,lmin,rmax,asc) on P_n and (zero,max,rmin,rep) on I_n are equidistributed.

This is the full four-statistic assertion of Lin–Fu (2021), Conjecture 4.2, restated as Beaton–Britt, Conjecture 1.4 (arXiv:2612.16039v1, December 10, 2026). The recent paper proves the three-statistic marginal dropping rmax/rmin; Hossain previously treated restricted ascent strata. Our proof is self-contained and does not use either result. The indexed recent source states the full assertion as a conjecture; independent source and novelty clearance remain required. This is a separate question from the verified Wilf equivalences in this dossier.

Define G(n,j) = sum over P in P_n with rmin=j of a^lmin b^rmax c^asc, and F(n,j) = sum over e in I_n with zero=j of a^max b^rmin c^rep. Throughout work in Z[a,b,c], with out-of-range coefficients zero. We prove G(n,j)=F(n,j) for n>=1; empty objects contribute 1 at n=0.

## 1. Inversion-sequence production

For n>=1, the exact recurrence is
```
F(1,1)=ab
F(n+1,1)=ab sum_k F(n,k)
F(n+1,j)=c F(n,j-1)+(a+b+j-2) F(n,j)
          + b(a+j-1) sum_{k>j} F(n,k)       (j>=2).
```

Indeed, increase all positive entries of a nonempty parent by 1, change selected old zeros to 1, and prepend 0. The sequence bounds hold. The child avoids 110 precisely when no two selected zeros precede an unselected zero: repeated entries >=2 correspond to repeated old positive entries, and any smaller entry after them would already be a forbidden witness. Conversely remove the first entry and replace each positive entry x by x-1; the parent satisfies the inversion bounds and avoids 110, since any forbidden repeated positive would lift to a repeated entry >=2 followed by a smaller entry. The choices of selected zeros are recovered uniquely.

If the parent has k zeros, the empty selection yields k+1 zeros, adds one repetition, and changes neither max nor rmin. A nonempty selection yielding j zeros, 1<=j<=k, selects exactly one of the first j old zeros and all old zeros after the j-th. To see this, either all selected zeros follow the last unselected zero, or precisely one selected zero precedes it. These are exactly the stated choices. If j=1, all zeros are selected. Rep is unchanged because one position and one distinct value are added. Max increases iff the first old zero is selected. Rmin increases iff the last old zero is selected: positive records before that zero cannot be strict records, the positive records after it persist, and if it is selected it becomes the last 1 (a new record in addition to the last 0). Thus the weights for j=1, 1<j=k, 1<j<k are respectively ab, a+b+k-2, b(a+j-1). This proves the recurrence.

## 2. Permutation minimum decomposition

For a nonempty permutation W let u(W) be one less than its smallest ascent top, or its length if decreasing. Let h_t(W) count strict right-to-left maxima of value >t. For the empty permutation set u=h_t=0. Split P=L 1 R; standardize both blocks. If R is nonempty, avoidance is equivalent to both blocks avoiding and all ascent tops in L exceeding max R. Necessity follows by using 1 and max R as the last two entries of a forbidden pattern. Sufficiency follows because a crossing pattern must have its ascent in L and final entry in R (the boundary descent into 1 cannot begin a pattern, and the ascent out of 1 has the smallest possible bottom).

If |L|=l, |R|=r>0, and t is the number of L-values below max R, the admissibility criterion is u(L)>=t, and the number of interleavings of their value sets is binom(t+r-1,t). The statistics decompose as rmin=1+rmin(R), lmin=1+lmin(L), asc=1+asc(L)+asc(R), rmax=h_t(L)+rmax(R).

Define A(l,r)=sum over L in P_l of a^lmin(L)c^asc(L) times
```
sum_{0<=t<=u(L)} binom(t+r-1,t) b^h_t(L)       (r>=1).
```
Set A(l,0)=sum_j G(l,j) for l>0 and A(0,r)=1 for all r. Write H(r,j)=G(r,j) evaluated at a=1. The minimum split gives
```
G(n,1)=ab A(n-1,0),
G(n,j)=ac sum_{r=1}^{n-1} A(n-1-r,r) H(r,j-1)   (j>=2).
```
The first case is R empty, so appending the minimum increases both lmin and rmax by 1 and makes rmin=1.

Define B(l,r) for l,r>=1 by the same sum as A(l,r) at a=1, but further requiring L_1>t in the standardized permutation:
```
B(l,r)=sum_{L in P_l} c^asc(L)
       sum_{0<=t<=min(u(L),L_1-1)} binom(t+r-1,t) b^h_t(L).
```
There is an exact auxiliary recursion
```
A(l,r)=A(l,r-1)+a A(l-1,r)
       +ac sum_{s=1}^{l-1} A(l-1-s,r+s) B(s,r)   (l,r>=1).   (A)
```
For a combinatorial proof, interpret the binomial as interleaving r indistinguishable dummy labels with the permutation's l labels. All ascent tops must exceed the greatest dummy and only record maxima exceeding it are weighted. If the minimum union label is a dummy, delete it (including r=1, when the restriction disappears). Otherwise the minimum is in the permutation, which splits as X 1 Y. If Y is empty, the minimum contributes a and no counted right maximum. Otherwise the first Y-value exceeds the greatest dummy, so max Y exceeds it too; every ascent top in X exceeds max Y. Treat the union of Y and dummies as a block of r+s dummies relative to X, and independently interleave Y with the original r dummies. This is bijective: the two interleavings and standardized blocks reconstruct the labels uniquely. X contributes its record maxima above max Y and Y contributes its record maxima above the original dummy threshold. The minimum contributes ac, while Y contributes no lmin factors. This proves (A).

The key remaining identity concerns the local cutoff polynomials
```
A_l^t=sum_{P in P_l, u(P)>=t} b^h_t(P)c^asc(P),
B_l^t=sum_{P in P_l, u(P)>=t, P_1>t} b^h_t(P)c^asc(P).
```
Set A_0^0=1 and B_l^l=0 for l>=1. We will prove
```
B_l^t = A_l^(t+1) + (b-1) A_(l-1)^t       (0<=t<l).   (L)
```

## 3. Weighted Callan-tree lemma

A Callan tree of size n is a rooted ordered tree on labels 0,...,n, increasing along every root-to-vertex path, whose leaves increase from left to right. The root is 0. For n>=1 define f(T) to be the smallest leaf label, p(T) to be 1+the parent label of the maximum leaf n, d(T) the root degree, and ell(T)=number of leaves minus 1. A unary internal vertex v is called eligible if the smallest leaf label greater than v belongs to its descendant subtree. Such a leaf exists for every internal vertex. Define Q_t(T) as the number of branching vertices (at least two children) plus the number of eligible unary vertices of label >=t. Root vertices are included. For n=0 the single root is a leaf, f=0, Q_0=ell=0; p will not be used. The root of a nontrivial tree always contributes to Q_0, and
```
Q_1(T)+1_{d(T)=1}=Q_0(T).
```

**Lemma.** For n>=1 and 0<=t<n,
```
sum_{f>=t,p>t} b^Q_t c^ell =
sum_{f>=t+1} b^(Q_(t+1)+1_{d=1}) c^ell.                 (T)
```
All sums are over size n Callan trees. For t=0 this is immediate. We prove the others by degree-sensitive recurrences.

Let D(n,d) be the sum of b^Q_0 c^ell over root degree d. To construct size n from size n-1 (n>=2), increase all nonroot labels by 1 and introduce label 1. It is either a new leaf at the left of the root's children, or is internal and groups a nonempty consecutive block of root subtrees under itself. This is exhaustive: its parent must be 0; if a leaf it must be first, and contracting it otherwise restores its ordered children to the root. All nonroot old eligibility conditions persist: the new leaf 1 is smaller than every old nonroot label, and grouping subtrees does not change those old subtrees or the leaf order. The root contributes 1 to Q_0 both before and after.

If the parent root degree is k, adding the new leaf gives degree k+1, adds one to ell and changes no Q_0. Grouping m=k-d+1 subtrees gives degree d and has d positions. If m>=2 the new vertex is branching; if m=1 the unary vertex 1 is eligible exactly when its child is the leftmost root subtree. Hence
```
D(1,1)=b,
D(n,d)=cD(n-1,d-1)+(b+d-1)D(n-1,d)
        +bd sum_{k>d} D(n-1,k)                         (d>=1).
```
Here D(n,0)=0 for n>=1.

For t>=1 let M(n,t,d) sum b^(Q_t+1_{d=1})c^ell over f>=t, root degree d. Thus M(n,1,d)=D(n,d). For 2<=t<=n the new label 1 must be internal; contraction gives f>=t-1. The root-adjusted exponent always counts the root once, and the new vertex adds 1 iff branching (unary label 1 is below cutoff). Consequently
```
M(n,t,d)=d (M(n-1,t-1,d)+b sum_{k>d} M(n-1,t-1,k)).     (M)
```

For 1<=t<n let J(n,t,d) sum b^Q_t c^ell over f>=t, p>t, degree d. For t=1, the maximum n is not a root child. Trees of size n>=2 with n a root child are exactly trees obtained by adding n as a rightmost root leaf to size n-1; this increases ell by 1 and leaves Q_0 unchanged, as the highest leaf cannot change the first larger leaf for any old internal vertex. Their new degree is >=2. Therefore for d>=2, J(n,1,d)=D(n,d)-cD(n-1,d-1), whereas J(n,1,1)=sum_k D(n-1,k), by the degree-1 D recurrence with the root unary weight omitted. Comparing to (M) yields
```
J(n,1,d)-M(n,2,d)=(b-1)D(n-1,d)             (d>=2),
J(n,1,1)-M(n,2,1)=(1-b) sum_{k>=2}D(n-1,k).
```

For t>=2 with t<n, contract the internal label 1. Since p>t, the parent of n has label >=t, so it is unaffected apart from relabeling, giving p of the contracted tree >t-1. Conversely this latter condition means the maximum is not a root child of the contracted tree, so grouping any block preserves the required bound on p. For d>=2 the root is branching before and after, giving
```
J(n,t,d)=d (J(n-1,t-1,d)+b sum_{k>d}J(n-1,t-1,k)).
```
For d=1 all root subtrees are grouped. A branching root of the contracted tree, if present, is replaced by the new branching vertex 1; neither old nor new unary root is counted below the cutoff. Thus J(n,t,1)=sum_k J(n-1,t-1,k).

Induction on t now gives the exact discrepancies
```
J(n,t,d)-M(n,t+1,d)=(b-1)M(n-1,t,d)                 (d>=2),
J(n,t,1)-M(n,t+1,1)=(1-b) sum_{k>=2}M(n-1,t,k).
```
For d>=2 apply the same degree transition to the discrepancies at (n-1,t-1) using (M). Their sum at that level is zero. For d=1 use this equality of previous totals and subtract M(n,t+1,1)=M(n-1,t,1)+b sum_{k>=2}M(n-1,t,k). Summing the two displayed discrepancies gives zero, exactly (T). This proves the lemma.

## 4. Weighted marginal comparison

We prove simultaneously for all n>=1 and 0<=t,q<=n that
```
sum_{P in P_n, u(P)>=t, P_1>q} b^h_t(P)c^asc(P)
  = sum_{T of size n, f(T)>=t, p(T)>q} b^Q_t(T)c^ell(T).     (C)
```
For n=1 both sides are b if t=0 and q=0, 1 if t=1 and q=0, and 0 if q>=1.

Use induction on n and the split P=L 1 R with exact value sets of L and R, of sizes l and r. On the tree side remove its rightmost root subtree V, leaving a tree U containing the old root. Their standardized sizes are l and r respectively, so n=l+r+1. Relabel the nonroot nodes of U by the values of R minus 1 in increasing order; relabel the nodes of V other than its maximum by the values of L minus 1 in increasing order, and its maximum by n. The root of U is 0. This specifies a bijective parametrization of tree label partitions: the maximum n is necessarily the rightmost leaf and belongs to V; all other positive labels correspond to original values 2,...,n. When r>0 put d=max R and v=#L-values <d. For valid increasing leaf order between U and V, all V leaves must exceed the greatest U leaf d-1, equivalent to f(V)>=v. This is precisely the admissibility condition u(L)>=v in the permutation split. When l=0, V is a single leaf n and v=0, so that condition holds automatically.

If l>0, the condition P_1>q means L_1>q_L after standardization, with q_L=#L-values <=q. Also p(T)>q is equivalent to p(V)>q_L: the parent of n lies in V and the global parent label plus one is exactly the L-value at rank p(V). If l=0, P_1=1 and p(T)=1, so both conditions mean q=0.

First consider r=0, necessarily l>=1 when n>=2. The permutation appends the minimum; the tree adds an external unary root below V, whose old labels all increase by 1. Then u(P)=u(L)+1 and f(T)=f(V)+1. The first value and p increase by 1. With t'=max(t-1,0), q'=max(q-1,0), h_t(P)=h_(t')(L)+1_{t=0} and Q_t(T)=Q_(t')(V)+1_{t=0}. Old internal eligibility is preserved. Asc and ell do not change. Apply induction.

For r>0, if t>=d neither side contributes: the ascent out of 1 has top <=d and the smallest tree leaf is <=d-1. Assume t<d and let s=#R-values <=t, so s<r. The permutation u>=t requires the ascent out of 1 to have top >t and all ascents in R to have tops >t, in addition to L's restriction already imposed. These are exactly R_1>s and u(R)>=s on standardized R. On the tree side f(T)>=t means f(U)>=s+1; the labels of its first s nonroot nodes are exactly the R-values <=t minus 1. The V leaves all exceed d-1 and hence satisfy the global cutoff.

We compare weights for this fixed value partition. In P, the counted right maxima of L must exceed d, so h_t(P)=h_v(L)+h_s(R). Asc(P)=asc(L)+asc(R)+1. In T the branches of V are always counted. A unary node of V is eligible in the full tree exactly when it is eligible within V and its label exceeds d-1: if the label is less than d-1, there is a larger leaf in U no larger than d-1, preceding all V leaves in value. Thus V contributes exactly Q_v(V), since d-1>=t. The nonroot eligibility conditions in U persist: every internal U node has a larger descendant U leaf and all V leaves are larger than all U leaves. At t>=1 the threshold in U is local label >=s+1. Its root, now branching, must be counted even if formerly unary. At t=0 the root contributes one both before and after, and Q_0(U)=Q_1(U)+1_{d(U)=1}. Uniformly the U contribution is Q_(s+1)(U)+1_{d(U)=1}. Finally ell(T)=ell(U)+ell(V)+1, including V of size 0.

The L-factor is matched to V by the inductive (C) at (v,q_L); for l=0 use the unit factor. The R-factor is matched by (C) at (s,s) to trees U with f>=s,p>s weighted by b^Q_s c^ell. Lemma (T) converts this sum exactly to f>=s+1 weighted by b^(Q_(s+1)+1_{d=1})c^ell. This is precisely the required U-factor. With the common extra c for the new ascent/leaf, the two weights agree for each value partition. Summing proves (C).

## 5. Deriving (L) and closing the recurrences

By (C) at q=t and (T), B_l^t is the sum over f>=t+1 of b^(Q_(t+1)+1_{d=1})c^ell. By (C) at q=0, A_l^(t+1) is the corresponding sum with weight b^Q_(t+1)c^ell. The difference is b-1 times the latter sum restricted to unary root. Delete the old root and subtract 1 from all labels (its unique child was label 1). The result is any tree of size l-1 with f>=t, weighted by b^Q_t c^ell; the old root was not counted at t+1. This includes the single root leaf when l=1. By (C) that sum is A_(l-1)^t. This proves (L).

Multiply (L) by binom(t+r-1,t), sum over 0<=t<l, and use Pascal's rule and A_l^l=1 (the decreasing permutation). We obtain
```
B(l,r)=A(l,r)|_(a=1)-A(l,r-1)|_(a=1)+(b-1)A(l-1,r)|_(a=1)
      =b A(l-1,r)|_(a=1)
       +c sum_{s=1}^{l-1} A(l-1-s,r+s)|_(a=1) B(s,r).     (B)
```
For r=1 the Pascal difference uses A(l,0)|_(a=1)=A_l^0, so the boundary is included. The second equality uses (A).

Next for n>=1,j>=1 prove the tail identity
```
b sum_{k>j} H(n,k)=c sum_{r=1}^{n-1} B(n-r,r) H(r,j).     (S)
```
At n=1 both sides vanish. Apply the minimum-split recurrence to the left side (all k>=2), giving
```
c sum_{s=1}^{n-1} A(n-1-s,s)|_(a=1)
       [b H(s,j)+b sum_{k>j} H(s,k)].
```
Substitute (S) at each smaller s and collect H(r,j). Its coefficient after removing the outer c is b A(n-1-r,r)|_(a=1) plus c sum over r<s<n of A(n-1-s,s)|_(a=1) B(s-r,r), precisely B(n-r,r) by (B). This proves (S).

Finally prove G(n,j)=F(n,j) by induction on n, starting at n=1. Label 1 at n+1 agrees by the minimum split and the F recurrence. For j>=1 apply (A) to each A in G(n+1,j+1)=ac sum_{r=1}^n A(n-r,r)H(r,j). When r=n, A(0,n)=A(0,n-1)=1 and the other terms are absent. The A(l,r-1) part shifts the index down by one, with r=1 yielding cG(n,1) if j=1 and zero otherwise. The aA(l-1,r) part gives aH(r,j); the convolution part, after interchanging indices, gives ac sum_{s<r}B(r-s,s)H(s,j)=ab sum_{k>j}H(r,k) by (S). Thus
```
G(n+1,j+1)=1_{j=1} cG(n,1)
  + ac sum_{r=1}^{n-1} A(n-1-r,r)
       [H(r+1,j)+aH(r,j)+ab sum_{k>j}H(r,k)].
```
By induction the F recurrence at a=1 applies to H(r+1,j). Its j=1 case is also expressible in the general form, with H(r,0)=0. The bracket becomes
```
cH(r,j-1)+(a+b+j-1)H(r,j)+b(a+j)sum_{k>j}H(r,k).
```
Using the minimum-split formulas again, and the boundary term for j=1, yields
```
G(n+1,j+1)=cG(n,j)+(a+b+j-1)G(n,j+1)
             +b(a+j)sum_{k>j+1}G(n,k).
```
This is exactly the inversion-sequence recurrence at child label j+1. It proves equality of all coefficient polynomials, with no bound on n. The stated four-statistic equidistribution follows.

## Checks and limitations

The author checked the new weighted marginal (C) for every pair of cutoffs through n=7 by independent explicit enumeration of permutations and Callan trees, and (T) in aggregate through n=7. These are checks on the proof mechanism, not the proof. A prior dossier check matched the original four-statistic histograms through n=12. A stronger degree-refined version of (C) is false and is deliberately not asserted; the degree refinement is only used internally for (T). The argument above is combinatorial and polynomial, with no imported enumeration theorem or computer-dependent step. Independent nonauthor review, a scoped literature check of the full four-statistic assertion, and any Lean certification are still pending.
