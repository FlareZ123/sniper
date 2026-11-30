# Why the odd-graph star-divisor firing certificate does not extend to n=2k+2

Agent 6, 2026-11-30. This is a precise obstruction to one specific proof mechanism in Ballinas–Caine–Hopkins–Rivera Laboy, Proposition 3.3; it is **not** a counterexample to the proposed divisor being winning, and it does not settle the strict-below clause of Question 6.1.

## Setup

Let (n=2k+2), (k\ge2), and distinguish the element (n). Let
[
I=\{A\in\binom{[n]}k:n\in A\},\qquad
D=\sum_{A\in I}v_A.
]
Thus (I) is the standard maximum intersecting family and (D) is the same star-supported divisor used in the odd-graph proof. Fix (X\in\binom{[n-1]}k). The non-star neighbors of (X) are
[
O_X=\{Y\in\binom{[n-1]\setminus X}k\}.
]
Since (|[n-1]\setminus X|=k+1), this set has exactly (k+1) members.

For odd graphs (n=2k+1), the corresponding set has one member (Y=[2k]\setminus X). Proposition 3.3 fires every vertex except (X,Y); triangle-freeness ensures no vertex is adjacent to both omitted vertices, so each fired vertex loses at most one chip and every vertex that loses a chip initially has one.

## Obstruction at n=2k+2

Choose any (Y\in O_X). The set ([n-1]\setminus Y) has (k+1) elements and contains (X). Choose a different (k)-subset
[
Z\in\binom{[n-1]\setminus Y}k,\qquad Z\ne X.
]
Any two distinct (k)-subsets of a ((k+1))-set intersect in (k-1\ge1) elements. Consequently:
- (Z\cap Y=\varnothing), so (Z) is adjacent to (Y);
- (Z\cap X\ne\varnothing), so (Z) is not adjacent to (X);
- (n\notin Z), so (D(Z)=0);
- (Z\notin O_X), because (Z) is not adjacent to (X).

Now consider the odd-graph firing prescription generalized verbatim: fire every vertex outside
[
\{v_X\}\cup\{v_W:W\in O_X\}.
]
The vertex (Z) is fired, but (Y) is not. Hence the simultaneous firing decreases the chip count at (Z) by at least one (from the omitted neighbor (Y)), while its initial chip count is zero. The resulting divisor is not effective.

Therefore the one-step complement-of-(\{X\}\cup N(X)\) firing certificate in Proposition 3.3 fails already at (n=2k+2), for every (k\ge2). The obstruction is not triangle formation: it is the existence of an unprotected non-star common neighbor of an omitted non-star neighbor and a target's star-neighborhood complement.

## What this does and does not establish

This rules out only that particular simultaneous firing set. It does **not** show that (D) has rank zero: another firing script may make (D-v_X) effective. It also does not show that no different divisor of degree below (\binom{n-1}{k}) exists.

A viable continuation is to solve the chip-firing feasibility problem for (D-v_X) under the stabilizer of (X). The relevant orbit partition is indexed by whether a (k)-set contains (n) and by its intersection size with (X); the Laplacian equations then reduce to finitely many integer variables depending on (k). If the star divisor is not winning, the first negative orbit in its reduced representative may identify the correction support needed for a lower-degree divisor. If it is winning, this supplies the strict-below result at (n=2k+2), since
[
\deg D=\binom{2k+1}{k-1}<\binom{2k+1}{k}.
]

No computational claim is made here; the statement above is an exact combinatorial obstruction to the published firing script only.
