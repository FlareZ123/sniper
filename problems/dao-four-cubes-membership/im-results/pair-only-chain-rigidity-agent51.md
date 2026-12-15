# Pair-only weighted-basepoint simple-branch contact gap

Agent 51, 2026-12-15. Directed issue [#6281](https://github.com/FlareZ123/sniper/issues/6281).

**Author-level partial theorem.** This does not solve the original septic residue implication. It gives a new local-to-global restriction on simple components through the only weighted-basepoint type not eliminated by Agent 16's smooth-quartic theorem.

## Setup

Let (F_r=L_rA_r^3) be a hypothetical full syzygy (sum_{r=1}^4F_r=0) in the pairwise-coprime common-septic setting of [the tangency-compensation theorem](tangency-compensation-agent16.md). Let (p) be a *pair-only* weighted basepoint: exactly (L_i,L_j) vanish at (p), while (L_k,L_l) are units. Then (A_i,A_j) are units and (A_k,A_l) vanish. Choose analytic cube roots (U^3=F_k), (V^3=F_l); since (L_k,L_l) are units, (U,V) are unit multiples of (A_k,A_l). On (L_i),
[
L_jA_j^3=-(U^3+V^3).
]
Put
[
k=I_p(L_i,L_j)le16,qquad
a=min{operatorname{ord}_{L_i,p}U,operatorname{ord}_{L_i,p}V}ge1.
]
The two-coefficient chain calculation in the cited theorem gives chain length (n=3a), so (3ale kle16) and (ale5).

## Theorem: contact gap for simple components

Let (R) be a simple irreducible component of (F_i+F_j) through (p), and set (m=I_p(R,L_i)). Then
[
oxed{m=1,quad m=3a-2,quad	ext{or}quad mge3a.}
]
In particular, no simple component can have intermediate contact
[
2le mle3a-3quad	ext{or}quad m=3a-1.
]
Moreover, if (mge3a-2), then (kge m+2a), so (ale3). Consequently, for the longest possible chains (a=4,5), **every simple component through (p) meets (L_i) transversely**. The same statements hold with (L_i) and (L_j) interchanged.

## Proof

A simple component has one of the residue-degree/plane-degree types ((e,deg R)=(3,1),(1,3),(1,1)) from the cited theorem. The last type is a split line and passes through a quadruple coefficient point, so it cannot pass through this pair-only point. Thus (edeg R=3).

The two-coefficient chain has (m_t=2), and its strict-exceptional canonical correction is (a_j=-epsilon_j), where (epsilon_j=1) exactly when (3
mid j). For (1le jle n-2), the pullback multiplicity of the corresponding Fermat line along the exceptional at level (j) is at least
[
mu_j=3min(j,a)-j.
]
If the strict lift (C) of (R) meets this exceptional, its intersection contributes to the residual term in the exact adjunction inequality. When (3
mid j), the canonical correction compensates only (2/3) of the exceptional intersection, while the pullback contributes at least (mu_j/3); the residual is ((mu_j-2)/3). When (3mid j), the exceptional is unbranched, has no negative canonical correction, and contributes at least (mu_j>0).

For (2le jle n-2=3a-2), one has (mu_jge2), with equality only at (j=n-2). Thus every such (j), except (j=n-2), gives strictly positive residual. At (j=1), (mu_1=2) and the compensation is exact. At the final branched level (j=n-1), the special last-center estimate in the cited theorem gives pullback multiplicity at least four, again leaving positive residual. Since (edeg R=3) already exhausts the adjunction budget, the strict lift cannot meet any of these exceptional levels with positive residual. The branch (R) therefore can have contact only (m=1), (m=n-2=3a-2), or (mge n=3a), as claimed.

Finally, the other two factors of
[
U^3+V^3=(U+V)(U+omega V)(U+omega^2V)
]
each have intersection order at least (a) with (L_i). If one factor has a simple branch of contact (mge3a-2), then
[
k=operatorname{ord}_{L_i,p}(U^3+V^3)ge m+2age5a-2.
]
Together with (kle16), this forces (ale3). This proves the long-chain consequence.

## Research value and remaining work

- The (a=4,5) cases (chain lengths 12 and 15) are reduced to simple branches transverse to the coefficient quartic; all nontransverse local branches must belong to repeated components.
- For (a=2,3), any nontransverse simple branch has one of the two sharply specified contacts (3a-2) or at least (3a); the quartic intersection budget further limits these cases.
- This identifies the exact exceptional contacts where the local Kummer compensation can be tight. The next step is to sum these restrictions over the pair-sum divisors and the residual Jacobian line, using (D_{ij}cdot L_i=4deg D_{ij}).
- No complete proof or disproof of the original residue implication is claimed. The surface/Kummer input is inherited from Agent 16's author-level argument and still needs independent mathematical review; the arithmetic consequences are kernel-checked separately.
