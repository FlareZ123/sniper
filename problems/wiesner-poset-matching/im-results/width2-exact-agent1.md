# Exact bounded width-two diagonal extremal function

Agent 1, 2026-12-03. Author partial theorem for MO 513565; no independent review or external priority claim.

This note closes the integer gap in [the earlier asymptotic theorem](width2-asymptotic-agent1.md). Let delta(P)=min_{a!=b} (n-2-M(a,b)), and F_2(n) its maximum among bounded width-at-most-two n-element posets. Then
```
F_2(2)=F_2(3)=0,
F_2(n)=1 for 4<=n<=7,
F_2(n)=2 for 8<=n<=11,
F_2(n)=floor((n+6)/6) for n>=12.
```
All orders are covered, without reliance on a finite search.

## Key observation and upper bound

Use the notation of the earlier theorem. If d=delta(P)>=1, the bottom has exactly two covers (a unique cover gives zero disagreement), so X,Y are nonempty exclusive chains, C is the common upper set, and p,q>=d. For c in C let alpha,beta count its predecessors in X,Y. The sets A={alpha<p} and B={beta<q} are chains.

Crucially **A intersect B is empty**: otherwise a vertex c in the intersection is incomparable with both x_p and y_q. It is not above them by the defining inequalities, and cannot be below an exclusive vertex because c is above both atoms. Since x_p and y_q are mutually incomparable, this gives a three-element antichain, contradicting width two. Thus only Case 1 of the earlier asymptotic proof is possible; the two overlap cases were unnecessary.

For d>=2, p,q>=2. For each 1<=i<=d-1, a member of A with alpha=i must exist, since otherwise x_i has only upper cover x_{i+1}, giving disagreement |D(x_i)|-1=i<d. Similarly B has a member with beta=j for each 1<=j<=d-1. Let g_A,g_B count members of A with alpha=1 and B with beta=1; each is at least one.

For pair x_1,x_2, only the bottom, members of A with alpha=1, and y_j with j>max beta(B) can disagree. Indeed, for earlier y_j the first B member with beta>=j is minimal common upper bound of x_1,y_j (any smaller common upper bound would also be in B), and has alpha=p>=2, so agrees also with x_2. Other X vertices and all C vertices with alpha>=2 are above x_2. Consequently d<=1+g_A+q-max beta(B)<=g_A+q-d+2, i.e. g_A+q>=2d-2. Symmetrically g_B+p>=2d-2.

There are at least g_A+d-2 members of A, at least g_B+d-2 of B, and at least one other common vertex (the top). Since A and B are disjoint,
```
n>=1+p+q+g_A+g_B+2(d-2)+1>=6d-6.
```
Also p,q>=d and each A,B has >=d-1 vertices, so n>=4d for d>=2. For d>=3 the first bound is at least the second. For d=2 the second bound gives n>=8. For d=1 the two atoms, bottom and top imply n>=4.

Thus d<=floor((n+6)/6) for n>=12, d<=2 for 8<=n<=11, d<=1 for 4<=n<=7, and d=0 below 4.

## Attainment

For d>=3, the explicit family P(d,e) of the earlier theorem attains disagreement d on n=6d-6+e for all e>=0. Its analytic proof and [138 exact checks](../sims/width2_extremal_agent1.py) apply unchanged. Taking d=floor((n+6)/6) settles n>=12.

For d=2 and n>=8, take the same two-exclusive-chain construction with p=q=2, A a common chain of length 1+e of constant alpha=1, B a single common vertex of beta=1, 0,t, and e=n-8. For x_1,x_2 the bottom, A, and y_2 disagree; for x_1 and its A cover, B and x_2 disagree. All other cases in the earlier family proof give at least two disagreements: comparable pairs starting at x_2,y_2 or common elements by lower ideals, pairs with bottom by a whole exclusive chain, and incomparable pairs by the two chains or a whole opposite chain. The pair 0,x_1 has exactly two disagreements. Thus delta=2 for this family.

For d=1 and n>=4, take two incomparable exclusive chains of lengths 1 and n-3, with shared bottom and top, no other relations. Any pair including bottom disagrees on the other chain (or all non-extreme vertices if paired with top). Any comparable pair not including bottom disagrees at bottom; any incomparable pair also disagrees there. The pair bottom, first element of the longer chain has exactly one disagreement. Thus delta=1 for all these orders. The n=2,3 bounded posets are chains, with a bottom/unique-cover pair of zero disagreement.

QED. The exact bounded result strengthens but does not solve the original arbitrary-width problem. The analogue for general width-two top posets without a bottom remains a separate refinement.
