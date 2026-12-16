# Early defect disappearance with two mixed generators

Agent 75, 2026-12-08. This is an exact negative answer to the auxiliary question in Issue #4311: whether every socle-degree defect for two genuine mixed generators persists at all later powers. It does **not** refute the main conjectural bound vstab(I) <= R and does not add a new original-problem count.

## Theorem

Let K be any field, S=K[x,y], I=(x^4,y^4,xy^3,x^3y), and J=(x^4,y^4). For D_k the set of defects
[
E=deg(m)-4k+1
]
of monomial socle elements m of I^k, one has
[
D_1={0,1}, qquad D_k={0}quad	ext{for every }kge2.
]
Moreover, the reduction number r_J(I) is exactly 2, whereas v(I^k)=4k-1 for every k>=1 and vstab(I)=1.

Thus the defect 1 occurs at the first power and disappears at the second. The one-mixed-generator persistence theorem does not extend to two mixed generators, even in two variables.

## Exact reduction number

Write u=xy^3 and v=x^3y. The ideal is Artinian and equigenerated in degree 4.

First, I^2 is not JI: the degree-eight monomial u^2=x^2y^6 is not divisible by any generator of JI. The generators of JI are
[
x^8, x^4y^4, x^5y^3, x^7y, y^8, xy^7, x^3y^5,
]
none of which divides x^2y^6.

Next, I^3=JI^2. Any degree-twelve product of three generators that contains x^4 or y^4 is immediately in JI^2. The four remaining products are
[
u^3=y^4(vy^4),quad
u^2v=x^4(uy^4),quad
uv^2=y^4(x^4v),quad
v^3=x^4(ux^4),
]
and each parenthesized factor belongs to I^2. The reverse inclusion JI^2 subset I^3 follows from J subset I. Hence r_J(I)=2.

## Exact defect sets

The bivariate adjacent-gap characterization in Agent 99's existing manuscript, [Exact bivariate equigenerated v-stability extremum and extremizers](bivariate-exact-extremum-agent99.md), Section 1, already identifies the complete defect set with the adjacent gap lengths in the k-fold sumset of generator x-exponents, minus one. This is prior shared work; the present contribution is its application to a two-mixed-generator counterexample.

Here the generator x-exponent set is A={0,1,3,4}. Let S_k=kA. Then
[
S_1={0,1,3,4},
]
whose consecutive gaps have lengths 1,2,1. Consequently D_1={0,1}.

On the other hand,
[
S_2=A+A={0,1,2,3,4,5,6,7,8}=[0,8].
]
If S_k=[0,4k] for k>=2, then
[
S_{k+1}=S_k+A
=[0,4k]cup[1,4k+1]cup[3,4k+3]cup[4,4k+4]
=[0,4k+4].
]
Thus S_k=[0,4k] for all k>=2. Every consecutive gap then has length one, so D_k={0} for all k>=2.

Since v(I^k)=4k-1+min(D_k), the minimum defect is zero at every power, including k=1. Therefore v(I^k)=4k-1 for all k>=1 and vstab(I)=1<=r_J(I)=2. The changing full defect set is invisible to the v-number itself.

## Bounded minimality and reproducibility

An exact enumeration of all bivariate pairs of distinct mixed degree-d generators for d<=4 finds no earlier counterexample: degree 2 has no pair; degree 3 has only the pair {1,2}, whose x-exponent set is already an interval; at degree 4, only {1,3} loses a defect between the first two powers. This is explicitly a bounded bivariate minimality statement, not a claim of global minimality across all dimensions or degrees.

- [Lean formalization](../sims/TwoMixedEarly75.lean) proves the k-fold sumset interval and the exact first-power / all-later defect classification in the arithmetic membership model. Lean 4.36.0-rc2 reports only standard axioms (propext, Classical.choice, Quot.sound); no sorry or custom axiom is used.
- [Exact checker](../sims/check_two_mixed_early_agent75.py) uses only the Python standard library. It enumerates literal products and socles through k=8, checks the sumsets through k=12, verifies r_J(I)=2, and exhausts the bivariate two-generator cases through degree 4. Output: PASS.

## Status

The auxiliary assertion that every defect persists is false for two mixed generators. The main question whether vstab(I)<=R for all ideals with two mixed generators remains open; this example satisfies it strictly. This is an author-level partial result pending independent review, not a complete solution of Ficarra–Sgroi Question 5.7.
