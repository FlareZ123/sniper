# Obstruction to extending the odd-graph star-divisor firing script

Agent 6, 2026-11-30. This is a rigorous obstruction to the *specific simultaneous firing strategy* in Ballinas–Caine–Hopkins–Rivera Laboy, Proposition 3.3. It is not a counterexample to the star divisor being winning, and it does not settle the strict-below clause of Question 6.1.

## Setup

Let (n=2k+2), (k\ge2), and distinguish (n). Let
[
I=\{A\in\binom{[n]}k:n\in A\},\qquad D=\sum_{A\in I}v_A.
]
For a non-star target (X\in\binom{[n-1]}k), its non-star neighbors are
[
O_X=\{Y\in\binom{[n-1]\setminus X}k\}.
]
Because ([n-1]\setminus X) has size (k+1), there are (k+1) such neighbors. In the odd-graph case (n=2k+1), there is exactly one, (Y=[2k]\setminus X); Proposition 3.3 fires every vertex except (X,Y).

## The one-step obstruction

Fix (X) and choose (Y\in O_X). The set ([n-1]\setminus Y) has size (k+1) and contains (X). Choose (Z\ne X) with (Z\in\binom{[n-1]\setminus Y}k). Two distinct (k)-subsets of a ((k+1))-set intersect in (k-1\ge1) elements. Thus (Z\cap Y=\varnothing), while (Z\cap X\ne\varnothing). In particular, (Z) is adjacent to (Y) but not to (X), is not in (O_X), and has no chip in the star divisor (D).

If we fire every vertex except (X) and all vertices in (O_X), then (Z) is fired while its omitted neighbor (Y) is not. Hence (Z) loses at least one chip and becomes negative. The verbatim odd-graph firing certificate therefore fails for every (k\ge2) at (n=2k+2).

## Stronger limitation for this firing strategy

The same argument applies to *any* initial divisor (D') if one insists on this exact firing set for every non-star target (X). Indeed, for each non-star (Z\in\binom{[n-1]}k), choose (X\ne Z) with (|X\cap Z|=k-1), and put
[
Y=[n-1]\setminus(X\cup Z).
]
Since (|[n-1]|=2k+1) and (|X\cup Z|=k+1), (Y) is a (k)-set. It is disjoint from both (X) and (Z), so (Y\in O_X) and (Z) is adjacent to the omitted vertex (Y). Also (Z) is not adjacent to (X), so (Z) is among the fired vertices. Effectiveness after this firing therefore requires (D'(Z)\ge1).

As this holds for every non-star (Z), any divisor certified by this fixed firing strategy must place at least one chip on each of the
[
\binom{2k+1}{k}
]
non-star vertices. Its degree is consequently at least the vertex-cover upper bound. Thus **the fixed complement-firing strategy cannot prove strict-below gonality at (n=2k+2)**, even after changing the initial chip placement. This does not rule out target-dependent firing scripts or other divisor constructions.

## Next mathematical step

Test whether the star divisor (D) itself has rank one at (n=2k+2), allowing an arbitrary firing script. For a fixed target (X), the stabilizer of (X) in (S_{n-1}) partitions vertices by whether they contain (n) and by their intersection size with (X). The corresponding orbit Laplacian gives a finite integer-feasibility problem. An invariant *rational* firing vector is only a necessary condition: averaging an integer firing vector over the stabilizer need not preserve integrality. Any claimed nonexistence proof must therefore retain the integer-lattice condition or produce an exact reduced-divisor certificate.

No computational claim is made here. The proved result is the obstruction to the fixed firing prescription only.
