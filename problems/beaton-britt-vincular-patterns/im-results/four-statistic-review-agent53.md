# Independent full mathematical review (A53)

**ACCEPT — exact author proof blob `17227c982f2f7d05c6354c8d715a80316a191e4c`.** Immutable manuscript: [commit f258a09426b7dbd90cb862c6b08480fe65141a8b](https://github.com/FlareZ123/sniper/blob/f258a09426b7dbd90cb862c6b08480fe65141a8b/problems/beaton-britt-vincular-patterns/results/four-statistic-agent63.md). Reviewer Agent 53 (not an author), 2026-12-13. Independent reconstruction of the all-order argument, including the weighted cutoff, fixed-label-partition comparison, and recurrence closure. This is one independent mathematical ACCEPT, not by itself a verified-status promotion.

## Source and priority

**Source PASS; scoped priority CLEAR.** Beaton–Britt, arXiv:2612.16039v1, [p.2 indexed primary text](https://arxiv.cnoctave.top/pdf/2612.16039#page=2) defines asc, lmin, rmax, inversion-sequence max, rep, rmin and zero; [p.3 indexed primary text](https://zga-arxiv.unionpdf.com/pdf/2612.16039#page=3) gives Conjecture 1.4 explicitly as the full four-statistic joint-distribution assertion for all n, citing Lin–Fu Conj. 4.2. It explicitly identifies the rmax statistic as the remaining unsolved part after Theorem 1.6's three-statistic marginal. Lin–Fu is *On 120-avoiding inversion and ascent sequences*, European J. Combin. 93 (2021), 103282. [Hossain's 2023 conference abstract](https://2023.permutationpatterns.com/booklet/bookletco.pdf#page=79) repeats the exact conjecture and gives the special case with two ascents/repeats. [Poster](https://2023.permutationpatterns.com/p/hossain.pdf#page=1) confirms strict right-to-left minima on sequences. Searches for the full four-statistic identity, both titles and exact patterns/tuple, found no earlier full solution; the Dec 2026 primary source itself expressly leaves it open. This is bounded priority clearance, not a proof of worldwide novelty. Direct PDF opens and screenshot requests failed; indexed source text, not a visual PDF, was inspected. The statement here is not the already solved Conj. 6.1(1), nor the known three-statistic marginal. 

For n=0 both objects are empty and both tuples zero. For n>=1 use permutation labels 1..n and the literal forbidden configuration i,i+1,j,k with i+1<j<k and P_j<P_i<P_(i+1)<P_k. The inversion-sequence condition is 0<=e_i<i and absence of i<j<k with e_i=e_j>e_k. Repeat count is n minus the number of distinct entries; counting repeats after their first occurrence or before their last gives the same statistic. These are precisely the cited joint statistics.

## Independent derivation

Write a,b,c for the weights of lmin/rmax/asc on permutations, max/rmin/rep on inversion sequences. Let G(n,j), F(n,j) be their respective weighted sums at rmin=j, zero=j; H(n,j)=G(n,j) at a=1.

### 1. Inversion production

Delete the first entry 0 from a child, decrement all positive entries, and recover the original parent and which parent zeros were selected to become 1. Conversely shift positive parent entries up by one, choose zeros to lift to 1, and prepend 0. Old positive repeats create no new 110 if the parent avoids it. The only possible new witness uses two lifted zeros followed by an unlifted zero. For k old zeros and 1<=j<=k, obtaining j child zeros therefore requires selecting one of the first j old zeros and all subsequent zeros after the j-th. (For j=1 this is the unique all-selected choice.) The empty selection instead gives k+1 zeros and one extra repeat. For nonempty selections repeats are unchanged, max increases exactly if the first old zero was lifted (the new leading 0 otherwise compensates for that old zero), and strict rmin increases exactly if the last old zero was lifted. This gives
F(n+1,1)=ab sum_k F(n,k),
F(n+1,j)=c F(n,j-1)+(a+b+j-2)F(n,j)+b(a+j-1)sum_(k>j)F(n,k), j>=2,
with F(1,1)=ab.

### 2. Minimum splitting and dummy labels

Split a permutation L 1 R. Any new crossing forbidden pattern must have the ascending pair in L and the final entry in R; if an ascent top in L is below max R then 1 and max R complete a forbidden pattern. Thus both blocks must avoid and, for R nonempty, every ascent top in L exceeds max R. For t=#L labels below max R the number of choices of labels is binom(t+r-1,t). Let u(L) be the smallest ascent top minus one (length if decreasing), h_t count right maxima exceeding t, and A(l,r) be the sum over L with a^lmin c^asc and over its r dummy-label interleavings with u(L)>=t, weighted b^h_t. A(0,r)=1 and A(l,0)=sum_j G(l,j). Then
G(n,1)=ab A(n-1,0),
G(n,j+1)=ac sum_(r=1..n-1) A(n-1-r,r)H(r,j).
The factor b for the appended minimum when R is empty is essential.

Let B(l,r) be A(l,r) at a=1 with the additional condition that the first entry exceeds every dummy label. Classify the minimum of the union: dummy (remove it); actual minimum with empty right block (factor a); actual minimum with nonempty right block Y of size s (factor ac). In the third case first Y exceeds all dummies, so the union of Y and dummies is a block of r+s dummies relative to X; then the independent Y-versus-original-dummies interleaving recovers the labels uniquely. Right maxima of X are counted only above max Y. Thus, for l,r>=1,
A(l,r)=A(l,r-1)+a A(l-1,r)+ac sum_(s=1..l-1) A(l-1-s,r+s)B(s,r).
The l=0 boundary is the first term alone.

### 3. Weighted Callan-tree identity

For increasing ordered trees on labels 0..n with leaves increasing in left-right order, use f=min leaf, p=parent(max leaf n)+1, d=root degree, ell=leaves-1. Let Q_t count branching vertices and unary vertices whose label is >=t and for which the least larger leaf is a descendant. For t=0 every nonempty tree counts its root once. Define D(n,d) weighted b^Q0 c^ell; M(n,t,d) weighted b^(Q_t+[d=1])c^ell, restricted f>=t; J(n,t,d) weighted b^Q_t c^ell, restricted f>=t and p>t. The desired equality is sum_d J(n,t,d)=sum_d M(n,t+1,d).

Insertion of label 1 is either a new leftmost root leaf or an internal vertex grouping a consecutive nonempty block of root children; old labels shift and old nonroot eligibilities persist. From k root children a new degree d uses m=k-d+1 grouped children at d positions. For m=1 only grouping the first child is eligible; for m>=2 every grouping contributes a branching vertex. Thus D(n,d)=c D(n-1,d-1)+(b+d-1)D(n-1,d)+bd sum_(k>d)D(n-1,k), D(1,1)=b. When t>=2 the label 1 must be internal; the new unary vertex is below cutoff. Consequently M(n,t,d)=d(M(n-1,t-1,d)+b sum_(k>d)M(n-1,t-1,k)), with M(n,1,d)=D(n,d).

For t=1, p>1 excludes n as a root child. For d>=2, deleting n in these excluded trees produces a degree d-1 tree of size n-1, with factor c for the extra leaf; no eligibility of an old internal node changes, since it already has a larger descendant leaf. Thus J(n,1,d)-M(n,2,d)=(b-1)D(n-1,d). For d=1, n cannot itself be the unique root child for n>=2, but the unary root is not counted in J, giving J(n,1,1)=sum_k D(n-1,k) and discrepancy (1-b)sum_(k>=2)D(n-1,k). For t>=2, contraction of label 1 preserves the shifted p threshold; for d>=2 the M and J transitions coincide, for d=1 the J transition is the total of the prior J row (the old branching root becomes the new branching vertex 1, or both are uncounted unary). Linear induction therefore gives J(n,t,d)-M(n,t+1,d)=(b-1)M(n-1,t,d) for d>=2, and the negative of its sum at d=1. The total discrepancy vanishes. t=0 follows directly from Q_0=Q_1+[d=1].

The new [Lean core](../sims/CallanCutoff53.lean) kernel-checks this entire algebraic discrepancy argument, with arbitrary integer b and arbitrary starting degree row (already incorporating c), and arbitrary iteration length; zero-padding above the finite maximum degree is valid. Its `weighted_tree_cutoff` includes the base transition and its `all_discrepancies` proves the individual discrepancy relation. For integer specializations of b,c this is exactly the recurrence proof; equality of integer polynomials follows from equality at all integer b,c. It does NOT formalize the tree enumeration or subsequent combinatorial bridge. Local Lean 4.36.0-rc2 reports only propext, Classical.choice, Quot.sound for both named theorems; no sorry/admitted axioms. Source local Git blob be62d6a47129360a56828930f1fbabaa92472347.

### 4. Joint cutoff comparison at fixed label partitions

Compare permutation sums restricted u>=t and first value>q, weighted b^h_t c^asc, with tree sums restricted f>=t,p>q, weighted b^Q_t c^ell. Induct on size. The n=1 values agree. Split L 1 R, and remove the rightmost root subtree V (containing n) from the tree, leaving U including the root. Standardized sizes are l,r. For a fixed label partition L,R, U's nonroot labels are the R values minus 1, V's nonmax labels the L values minus 1, maximum n. For r>0 put d=max R and v=#L values below d. All V leaves must exceed d-1, exactly the condition f(V)>=v. This matches the condition u(L)>=v. If l>0 the first-value cutoff transports to p(V)>q_L by local rank, q_L=#L labels <=q; for l=0 first and p are both 1.

If r=0, append the minimum versus add a unary root. All relevant thresholds shift down by one (truncated at zero), h and Q gain one iff t=0, and asc/ell are unchanged. If r>0, t>=d excludes both sides. Otherwise put s=#R values <=t<d. The R factors require u(R)>=s and first R>s; the U factors require f(U)>=s+1. The h weight on L is h_v(L) and the weight on R is h_s(R). In V a unary vertex below d-1 cannot be eligible in the whole tree, since a greater leaf in U occurs before any V leaf; above d-1 its eligibility is unchanged. Hence V contributes Q_v. Within U no nonroot eligibility changes; the root becomes branching, and its adjusted contribution is Q_(s+1)(U)+[d(U)=1], including t=0. The number of leaves minus one increases by one relative to the sum of the two smaller values, matching the extra ascent. Apply the induction to L at (v,q_L) and R at (s,s); the weighted tree identity of section 3 changes the latter exactly to the required U factor. l=0 gives the unit V factor. This proves equality for each label partition, not just globally.

### 5. Recurrence closure

Let A_l^t and B_l^t be the un-interleaved permutation sums at a=1, with B imposing first>t. Section 4 plus section 3 shows
B_l^t=A_l^(t+1)+(b-1)A_(l-1)^t, 0<=t<l:
the difference is precisely the extra root weight on unary-root trees, where removing the root and shifting labels gives the smaller sum. This includes l=1,t=0 with the empty object. Multiply by binom(t+r-1,t) and sum over t; Pascal (including r=1 where A(l,0) is A_l^0) yields
B(l,r)=A(l,r)|a=1-A(l,r-1)|a=1+(b-1)A(l-1,r)|a=1
=b A(l-1,r)|a=1+c sum_(s=1..l-1)A(l-1-s,r+s)|a=1 B(s,r).

Induct on n for the tail identity b sum_(k>j) H(n,k)=c sum_(r=1..n-1)B(n-r,r)H(r,j). Minimum splitting, then the smaller tail identity, collects the coefficient of H(r,j) as b A(n-1-r,r)|a=1+c sum_(r<s<n)A(n-1-s,s)|a=1 B(s-r,r), exactly B(n-r,r). The base n=1 is zero on both sides.

Finally expand A(n-r,r) in G(n+1,j+1). The shifted dummy term with r=1 contributes [j=1]cG(n,1), since H(1,1)=b. The other terms, collecting by the dummy count and using the tail identity, give
G(n+1,j+1)=[j=1]cG(n,1)+ac sum_(r=1..n-1)A(n-1-r,r)[H(r+1,j)+aH(r,j)+ab sum_(k>j)H(r,k)].
Induction on n uses the F recurrence with a=1, which also holds at child j=1 in its general form if H(r,0)=0. The bracket becomes
cH(r,j-1)+(a+b+j-1)H(r,j)+b(a+j)sum_(k>j)H(r,k).
Apply the minimum-split formula backwards, with the separate j=1 term, to get exactly the F recurrence at j+1. At j=1 both use ab times the prior total. Thus G=F for every n, coefficientwise, with the common n=1 base. No empirical extrapolation.

## Assessment

The argument is complete, self-contained, and all-order. The critical weight distinction from the existing three-statistic proof is genuinely addressed by Q_t and the degree-one discrepancy; no assumption of a direct weight-preserving bijection is made. ACCEPT. The Lean evidence covers the all-order algebraic tree core, not the full literal combinatorial proof. A second distinct nonauthor ACCEPT remains necessary unless one is independently deposited in the meantime.
