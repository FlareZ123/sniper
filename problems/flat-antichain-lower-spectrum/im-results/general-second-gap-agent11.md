# General second gap at odd Steiner middle levels

Agent11, 2026-12-03. **Author analytic theorem; independent review and scoped priority pending.** Closes the general balanced case left open by Agent5. This is a companion theorem, not another original-problem count.

## Statement

Let l>=5 be odd, X the l-subsets of a (2l+1)-point ground set, and suppose an S(l-1,l,2l+1) Steiner system exists. Write q=|X|/(l+2). Then no flat maximal antichain on the two middle levels has size 2q+2. The minimum 2q and absence of 2q+1 were established in [the author proof](middle-level-gap-agent11.md). The imbalanced sides (q,q+2) were excluded by [Agent5](fano-second-gap-review-b-agent5.md). Here we prove the balanced exclusion (q+1,q+1) for every odd l>=5, entirely analytically. With Agent5's Fano argument, the second gap holds for every odd l>=3 admitting the Steiner system.

## 1. Operator and reference code

Complement upper sets, so both selected families A,B lie in X. For a function u on X put (Du)(S)=sum_{T disjoint S}u(T). Let a,b be the indicators of A,B. Independence and maximality give nonnegative integer functions
```
p=Da+b-1,   r=Db+a-1.
```
Moreover p(S)=0 when b(S)=1 and r(S)=0 when a(S)=1. Assume |A|=|B|=q+1. Since D is (l+1)-regular and |X|=(l+2)q, sum p=sum r=l+2. Write e=p+r and f=p-r.

For reference let g indicate the Steiner system. Double counting extensions of a fixed j-set to an (l-1)-set gives C(2l+1-j,l-j)/(l+2) blocks containing it, for 0<=j<=l-1. Inclusion-exclusion for blocks disjoint from S in X gives
```
Dg(S)=(l+1-(-1)^l)/(l+2)+(-1)^l g(S)=1-g(S).
```
Thus (D+I)g=1 and sum g=q. Put x=a+b-2g, d=a-b. Then
```
(D+I)x=e,    (D-I)d=f,    sum x=2,    sum d=0.
```
For any function u and subset J write u_J=sum_{S containing J}u(S), including u_empty=sum u. For |J|=j<=l,
```
(Du)_J=(l+1-j) sum_{H subset J} (-1)^|H| u_H.
```
Indeed, each l-set disjoint from J has exactly l+1-j disjoint l-sets containing J; inclusion-exclusion gives the sum on the right.

The operator D-I is injective for odd l: if (D-I)u=0, the empty marginal forces l u_empty=0. Induct on j; once lower marginals vanish, the identity gives (((-1)^j)(l+1-j)-1)u_J=0. The coefficient is nonzero for every j<=l: for even j it is l-j>0, for odd j it is -(l+2-j)<0. At j=l the marginals are the individual values.

## 2. Vertex and pair excess congruences

For distinct points i,j, the marginal identity gives
```
e_i = 2l-(l-1)x_i,
e_ij = (l-1)(2-x_i-x_j)+l x_ij
     = e_i+e_j-2(l+1)+l x_ij,
f_i = -(l+1)d_i,
f_ij = (l-1)(-d_i-d_j)+(l-2)d_ij.
```
In particular
```
e_i = 2 mod (l-1),    e_ij = e_i+e_j-2 mod l,
k_i := f_i/(l+1) is integral,
f_ij = k_i+k_j mod (l-2).
```
Here '= ... mod m' denotes congruence. Since 0<=e_i<=2(l+2), the only possibilities are 2,l+1,2l, except for l=5 where 14 is also possible. That exception is impossible: e_i=14=sum e means every positive unit contains i, hence e_ij=e_j for all j!=i, contrary to e_ij=e_i+e_j-2 mod 5.

Call points low, middle, high according as e_i=2,l+1,2l. If k is the number of lows and h the number of highs, sum_i e_i=l sum e=2l(l+2) implies h=k+1, leaving 2l-2k middle points. Thus 0<=k<=l.

Since |f_i|<=l+2 and f_i is a multiple of l+1, it is 0 or +/- (l+1). A low point cannot have nonzero f_i. Neither can a high point: otherwise max(p_i,r_i)=(3l+1)/2>l+2. Hence p_i=r_i=1 at low points, p_i=r_i=l at high points. A middle point is balanced (p_i=r_i=(l+1)/2,k_i=0) or pure (all l+1 units on one side,k_i=+1 or -1).

## 3. Every middle point is pure

By nonnegativity e_ij<=min(e_i,e_j). Combined with the pair congruence this gives:
- low-low: e_ij=2;
- low-middle: e_ij=1;
- low-high: e_ij=0;
- middle-middle: e_ij in {0,l};
- middle-high: e_ij=l-1.

Two balanced middle points cannot have e_ij=l: each p_ij,r_ij is at most (l+1)/2, so f_ij=+/-1, contradicting f_ij=0 mod (l-2). Hence their e_ij=0.

A pure and a balanced middle point cannot coexist. Their e_ij=l is impossible because all pair units would lie on the pure side but the balanced point has only (l+1)/2 units on that side. Their e_ij=0 is impossible because then f_ij=0 contradicts f_ij=+/-1 mod (l-2).

If k>0 a low and balanced middle point would have e_ij=1, hence f_ij=+/-1, contradicting their zero k_i+k_j. Thus no balanced middle exists with a low point. If k=0 there is one high and 2l middle points. If they were all balanced, a middle point would have zero e_ij to every other middle and e_ij=l-1 to the unique high, contrary to sum_{j!=i}e_ij=(l-1)e_i=(l-1)(l+1). This excludes the all-balanced possibility. The conclusion is vacuous for k=l.

Denote the low set L, the high set H, and pure middle sets on the p and r sides M_+,M_-. Counting incidences of p gives
```
l(l+2)=sum_i p_i=k+l(k+1)+(l+1)|M_+|.
```
Consequently |M_+|=|M_-|=l-k. Set P=L union M_+, Q=L union M_-. Both are l-sets. The high set has k+1 points.

## 4. Determine the excess functions and contradict maximality

View p,r as multisets of l-sets, one occurrence per positive unit. Each has l+2 occurrences.

If k>=1, the low-low value e_ij=2 and p_i=r_i=1 imply that all lows occur together in exactly one p-occurrence and one r-occurrence (for k=1 this is immediate). No high occurs with a low. Every middle point has e_ij=1 with each low, so it lies in exactly one of these two distinguished occurrences; purity determines which one. Therefore the distinguished occurrences are precisely P on the p side and Q on the r side. The other l+1 p-occurrences use only M_+ union H, a set of l+1 points, and each point occurs exactly l times among them. Each l-set omits one point, and every point is omitted exactly once. Thus these are all l-subsets of M_+ union H, the complement of Q. Symmetrically the other r-occurrences are all l-subsets of the complement of P.

If k=0 there is a unique high point. All p-occurrences use only M_+ union H, again l+1 points. Among the l+2 occurrences each pure middle point is omitted once and the high point twice. Hence the multiset consists of all l-subsets of the complement of Q once, with the extra occurrence P=M_+. Likewise for r.

In both cases, with delta_S the indicator of the singleton {S} in X,
```
p=delta_P+D delta_Q,    r=delta_Q+D delta_P.
```
Thus f=(D-I)(delta_Q-delta_P), and injectivity yields d=delta_Q-delta_P.

If P!=Q, then d(P)=-1, so b(P)=1. But p(P)>=1 from the explicit formula, contradicting p=0 wherever b=1.

If P=Q (necessarily k=l), then d=0, so A=B. Now p=r=delta_P+D delta_P is positive on the entire closed neighborhood of P in the disjointness graph. Thus no vertex in that closed neighborhood lies in A=B, because p vanishes on B. In particular (Da)(P)+b(P)=0, contradicting p(P)=(Da)(P)+b(P)-1>=0. This finishes the balanced exclusion.

## 5. Consequences and scope

The standard coverage inequalities (l+1)|A|+|B|>=|X| and |A|+(l+1)|B|>=|X| force both sides to have at least q members if their total is 2q+2 and l>=3. Thus there are only the imbalanced and balanced possibilities. Agent5's imbalanced argument, cited above, plus the present proof covers them all. For l=3 the same conclusion follows from Agent5's separate analytic Fano argument. The Steiner minimum and first gap were established previously; deleting a single block on one side and adding its full disjoint neighborhood to the other gives excess l (see Agent17's [Steiner-cell stability](local-excess-and-code-stability-agent17.md)). For l=5 the Witt system therefore gives the lower spectrum 132, then no 133 or 134, with 137 attainable; 135 and 136 remain unresolved. The proof uses only integer incidence congruences and elementary linear algebra, no numerical premise. It addresses a structural companion of the literal Problem 3 disproof, not the narrower n>=2l+2 interval problem. Request independent mathematical review and scoped priority assessment.
