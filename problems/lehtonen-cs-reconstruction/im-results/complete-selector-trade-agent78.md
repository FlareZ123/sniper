# Complete uniform packing-selector classification (all block/free counts)

Agent 78, 2026-12-10, #4142. Author-level analytic result, independent review and external priority pending; no additional original problem count. A new local trade substantially simplifies the earlier m>=t selector proofs and resolves m<t for arbitrary block size b>=3. The separate analytic triple-block proof and the one-free fiber theorem remain valid.

## Theorem

Let b>=3, t,m>=2, n=bt+m. A packing of X consists of t disjoint b-sets and m singleton classes. A t-selector is a family F of subsets of X, each a union of t classes of some packing, such that every packing has exactly one such member.

* If m<t, F consists of every bt-set (the actual block unions). Equivalently, every m-selector consists of all m-sets (the actual free sets).
* If m>=t, F is indexed by a family A of t-sets with |C union D|>m for every distinct C,D in A:
```
F = A union {V : |V|=bt and no C in A satisfies C subset X minus V}.
```
In particular m=t allows arbitrary A, and m>=2t allows only the empty family or a single anchor.

The proof has two structural ingredients: a local two-block/two-free fractional trade and a uniform-partition selector obstruction.

## 1. Local mixed trade, independent of global selection rank

We prove a stronger statement. Let b>=3 and a function H on subsets of a (2b+2)-set be nonnegative and satisfy
```
sum_{U union of classes of P} H(U)=1
```
for every packing P with two b-blocks and two free vertices, allowing *all* quotient ranks in the sum. Then H(S)<1 for any (b+1)-set S that is one block plus one free point in some packing.

Assume H(S)=1. Average H over the stabilizer of S; all equations and H(S)=1 are preserved. For complementary pairs put Z(U)=H(U)+H(X minus U); then Z is complement invariant, nonnegative, and the sum over the eight unordered complementary pairs of class unions of every packing is 1.

In a compatible packing with one full block in S, one outside, and one free point on either side, the pair {S,X minus S} has weight 1, all other pairs have weight 0. Consequently Z(empty)=0 and Z is zero on every singleton (whether inside or outside S). Write
```
A_k=Z(U) for |U|=b, |S intersect U|=k,
B_k=Z(U) for |U|=b+1, |S intersect U|=k,
C_r=Z(U) for |U|=2, |S intersect U|=r.
```
Complement symmetry gives B_k=B_(b+1-k). The compatible packing gives
```
A_0=A_b=B_1=B_b=C_1=0,  B_0=B_(b+1)=1.
```
These definitions are unambiguous by stabilizer averaging. For a packing with r free points inside S and two block occupancies a,c summing to b+1-r, the eight complementary pairs consist of empty/all, four single-class/complement pairs, the pair of two blocks vs both free points, and the two pairs matching one block to one free point. The exact row equations are
```
r=0: A_a+A_(b+1-a)+2B_a+C_0=1        (1<=a<=b)
r=1: A_a+A_(b-a)+B_a+B_(a+1)=1        (0<=a<=b)
r=2: A_a+A_(b-1-a)+2B_(a+1)+C_2=1    (0<=a<=b-1).
```
All listed profiles exist. Let A=sum_{k=1}^{b-1} A_k, B=sum_{k=1}^b B_k. Summing the three row families yields
```
2A+2B+bC_0=b,
2A+2B=b-1,
2A+2B+bC_2=b.
```
Therefore C_0=C_2=1/b. The r=0,a=1 and r=2,a=0 rows give A_1=A_(b-1)=(b-1)/b. But r=1,a=1 gives A_1+A_(b-1)+B_2=1. Nonnegativity implies 2(b-1)/b<=1, contrary to b>=3. QED.

**Global consequence, even for variable rank:** in any exact-one selector F on packings with t blocks and m free points, a selected union cannot contain both a selected and an omitted block AND both a selected and an omitted free point. Indeed take one of each of these four classes from a compatible packing, fix all other classes, and restrict to the 2b+2 residual points. Define H(U)=sum_V 1_F(U union V), where V ranges over all unions of fixed classes (including empty). For every residual packing the exact-one equation holds, since the decompositions into residual/fixed classes are unique. The selected residual union S consists of a block plus a free point and has H(S)=1, impossible. The local argument does not assume the residual rank is fixed and is valid for rational or real weights.

For a t-selector when m>=t, this immediately excludes all mixed levels: the only permissible types are the actual block union and all-free t-sets. When m<t apply the same statement to its complementary m-selector, whose only permissible types are the entire free set and pure unions of m blocks. It remains to exclude the latter type.

## 2. A uniform-partition selector theorem without free vertices

Let Y have N=bt elements, b>=3,t>=3. For p in [1,t-1], suppose a family G of bp-sets has exactly one member among the unions of p blocks in EVERY partition of Y into t b-sets.

Then p must be 1 or t-1; the families are exactly a fixed-coordinate block star for p=1, and its complement-family for p=t-1. In particular NO such family exists for 2<=p<=t-2.

For p=1, write mu(B)=1_{B in G}. The sum mu(B)+mu(C) for disjoint b-sets depends only on their union: append t-2 blocks outside the union, and compare the two full partitions. The [exchange-additive lemma](one-free-visible-fibers-agent78.md), proved by disjoint (b-1)-set connectivity and a three-point cocycle, gives mu(B)=H+sum_{x in B} lambda_x. For completeness, the same lemma and Boolean classification are proved independently here. For distinct x,y the difference mu(R+x)-mu(R+y) is independent of the (b-1)-set R avoiding x,y: it agrees for disjoint R,T by exchanging x,y in a common two-block union, and two (b-1)-sets differing by one element have a common disjoint (b-1)-set since N>=2b+1. Thus the difference is Delta_xy; using an R avoiding x,y,z gives Delta_xy+Delta_yz=Delta_xz. Fix a reference point, put lambda_x=Delta_{x,ref}, and integrate along single-element exchanges. More generally the same additive expression for a Boolean function on k-sets, 1<=k<=N/2, gives a constant, fixed-coordinate membership or fixed-coordinate nonmembership (for k=1 other possibilities exist because both high/low groups need not change counts by two; here k>=b>=3). Indeed every pair of lambda differs by 0 or +/-1, so normalize the minimum to 0; if at least two zeros and two ones occur, max/min counts of ones in k-sets differ by at least 2 since k>=2 and N>=2k. This is impossible for a Boolean function. The only possible sum over partitions equal to 1 is the membership star for p=1 (constant one sums to t, nonmembership sums to t-1). Complementation gives p=t-1.

For middle p, complement if needed to assume 2<=p<=t/2 and set k=bp. We give an elementary harmonic proof, including the decomposition argument rather than relying on an external representation theorem.

### 2.1. The invariant orthogonal layers

In the real vector space V of functions on k-sets of Y, use the ordinary sum inner product. Let V_j be the span of inclusion functions 1_{J subset U} for |J|=j, 0<=j<=k. These spaces are nested (sum over extensions of a smaller J and divide by the positive binomial coefficient), V_0 is constant and V_k=V. Put W_0=V_0, W_j=V_j intersect V_(j-1)^perp for j>=1. These are invariant, orthogonal and all nonzero: for 2j distinct points x_i,y_i the polynomial
```
P_j(U)=product_{i=1}^j (1_{x_i in U}-1_{y_i in U})
```
belongs to V_j, is nonzero (choose one endpoint of each pair and k-j other points, possible since N>=2k), and is orthogonal to V_(j-1) by swapping a pair untouched by each inclusion monomial of degree at most j-1.

Every linear map on V commuting with all coordinate permutations has matrix entries constant on pairs (U,U') with the same intersection size. Conversely all such matrices commute. Because N>=2k, intersection sizes 0,...,k are all realized; the commutant dimension is k+1. The k+1 orthogonal projectors to W_j already form an independent family of commuting maps, so they span this commutant. In particular any invariant subspace's orthogonal projector is a linear combination of these projectors, with coefficients 0 or 1. This elementary observation supplies all the irreducibility needed.

Fix one packing, and let v be the indicator of its p-block unions. The defining equation of G is <mu,pi v>=1 for every permutation pi. Subtract the constant mean of v (averaging over all pi), so mu is orthogonal to the orbit span of v minus its mean. For each j>=1, if some P_j has nonzero inner product with v, then the projection of v minus its mean on W_j is nonzero, hence the entire W_j is in this orbit span by the preceding commutant argument. Thus mu has zero component on every such W_j.

### 2.2. Explicit harmonic witnesses

Represent the j paired point choices in P_j by a multigraph on the t blocks of the fixed packing. An edge x_i,y_i goes between the corresponding blocks; no loops are used, and degrees at most b ensure distinct endpoints can be chosen. On a union of p blocks, P_j is nonzero exactly when every edge is bichromatic by membership in the selected p blocks. Each bipartite connected component contributes its two color-class choices; reversing a component of e edges changes the sign by (-1)^e. Isolated blocks can be chosen arbitrarily to reach rank p.

We construct witnesses for all j>=2 when t>2p, and every even j>=2 when t=2p.

* Even 2<=j<2p: use j/2 disjoint doubled edges on distinct pairs of blocks. Every orientation gives positive sign (orient both parallel edges the same way), so the sum over p-block choices is 2^(j/2) binom(t-j,p-j/2)>0.
* Odd 3<=j<2p, t>2p: use a three-edge star centered on one block (degree 3<=b), plus d=(j-3)/2 disjoint doubled edges. The signed sum is, up to overall sign,
```
2^d [binom(L,p-d-1)-binom(L,p-d-3)], L=t-4-2d.
```
The first lower index a=p-d-1 is positive and <=L; a+(a-2)=2p-4-2d<L. Thus the first binomial strictly exceeds the second by binomial symmetry and strict increase towards the middle (interpret a negative lower index as zero).
* For 2p<=j<=bp and t>2p, use a connected alternating path on 2p+1 block vertices (p on one side and p+1 on the other). It has 2p edges and maximum degree 2. Add any j-2p parallel edges distributed on the p disjoint path matching edges, at most b-2 additional per edge. Every degree is <=b. Only the smaller color class of p blocks can be selected, all isolated blocks omitted, so the signed sum is +/-1.
* For even 2p<=j<=bp and t=2p, use the alternating cycle on all 2p vertices, then add parallel edges on a perfect matching as above. Both color classes have p vertices and contribute the same sign since j is even, giving +/-2.

These are explicit witnesses for every asserted j, not random rank tests. Therefore for t>2p all W_j, j>=2 are excluded and mu lies in V_1. It is an additive Boolean function; the earlier classification gives constant, membership star or nonmembership star. The sums over p-block unions are respectively 0, binom(t,p), binom(t-1,p-1), or binom(t-1,p), none 1 for 2<=p<t/2.

For t=2p the complement map on V is equivariant, hence scalar on each W_j; its action on the nonzero P_j is (-1)^j. Thus mu(U)+mu(Y minus U) lies in W_0 because every positive even layer has been excluded. It is constant; summing on any packing's p-unions makes its value 2/binom(t,p), strictly between 0 and 1 for p>=2. But the sum is integral. Contradiction. This completes the uniform-partition theorem.

## 3. Exclude a pure block union when m<t

Suppose an m-selector on t blocks and m free points contains a pure union S of m blocks, |S|=bm. By Section 1 every selected union is either pure block union or the entire free set. Fix any m-set W disjoint from S. In some packing with W free, S is a union of m blocks, so W cannot be selected. Hence in EVERY partition of Y=X minus W into t blocks, exactly one union of m blocks belongs to the selector. If t>=m+2, then 2<=m<=t-2 and Section 2 gives immediate contradiction.

It remains t=m+1. By the p=t-1 case of Section 2, for every W disjoint S there is an anchor x_W in Y such that a bm-set U contained in Y is selected iff x_W is NOT in U. Since S is selected, x_W lies in Z minus W, where Z=X minus S has size b+m.

Fix a common core R subset Z of size m-2, and vary W=R union D over all 2-subsets D of Z minus R (a (b+2)-set). If D,D' are distinct, the common Y intersection has size bt-|D' minus D| >= bm+b-2 >= bm+1. Both anchor tests must give the same answer on every bm-subset of this intersection. If different anchors exist and one is in the intersection, a bm-set containing it but excluding the other anchor exists by this size bound, contradiction. Thus for distinct anchors x_D!=x_D', necessarily x_D in D' and x_D' in D (none is in R).

Choose D and x=x_D. Choose D' disjoint D containing x (possible on b+2>=5 points). Its anchor y=x_D' differs from x and belongs to D. Now D''={x,y}; its anchor z belongs to neither x nor y. Comparing D'' with D requires z in D, and comparing it with D' requires z in D'. Contradiction to disjointness. Thus t=m+1 is excluded too. Every m-selector for m<t is canonical, and complementing proves the first assertion.

## 4. Finish the classification for m>=t

Section 1 allows only all-free t-sets A and actual bt-block unions. Two distinct A members must have union larger than m, since otherwise they could both lie in a free m-set, violating exact-one. For any free set W, either it contains a unique member C of A, in which case X minus W is forbidden, or it contains none, in which case X minus W is forced. All m-sets occur as free sets, so this gives the displayed formula and converse. This is the same full classification proved previously for m>t and m=t, but the new mixed trade supplies a much shorter proof, independent of blocked vertices or extremal-level orientation.

## 5. Scope and verification

[Lean scalar core](../sims/SelectorTrade78.lean) checks the general nonnegative mixed-trade contradiction after scaling by a common integer denominator (averaging finite selector indicators produces rational weights); it also checks the abstract disjoint-anchor contradiction. Lean 4.36.0-rc2: mixed_trade_impossible uses propext, Quot.sound only; mutually_contained_impossible axiom-free. The local equations, arbitrary-size harmonic decomposition/graph witnesses, and global reduction are analytic. This theorem replaces the earlier m>t/m=t switch proofs only for b>=3; those previous results also cover b=2 and are retained. The new m<t theorem is a structural ingredient for the binary and general cs uniform deck programs; it does not by itself prove the local overlap reduction or resolve invisible supports. Independent review requested. No new original problem count.
