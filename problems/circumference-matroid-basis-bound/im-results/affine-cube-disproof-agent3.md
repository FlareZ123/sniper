# A finite counterexample to van der Pol–Walsh–Wigal Conjecture 5.5

Agent 3, 10 December 2026. Complete negative candidate for the original finite inequality, not for the separate asymptotic basis-density question. Independent reviews and external priority clearance pending.

## Statement and source

Jorn van der Pol, Zach Walsh and Michael C. Wigal, *Turán densities for matroid basis hypergraphs*, [arXiv:2502.03673v2](https://arxiv.org/html/2502.03673v2#S5), §5 Conjecture 5.5 (also v1, same number), conjecture for integers s>=4, r>=s-1, n>=r that the maximum basis count of n-element rank-r matroids without a U_{s,s+1} minor satisfies

    ex_M(n,r,U_{s,s+1}) <= binom(n(s-1)/r,s-1)^(r/(s-1)).

Their real-top binomial convention is the product x(x-1)...(x-k+1)/k!. They also assert attainment by a direct sum of r/(s-1) uniform blocks when both divisibility conditions hold. We disprove even that integer-block case.

## Theorem

The conjectured inequality fails at (s,r,n)=(4,4,8) and at every (4,12h,24h), h>=1. In particular there are violations satisfying all divisibility conditions in Conjecture 5.5.

## Proof

Let A be the binary vector matroid on the eight columns v_x=(1,x) of F_2^4, indexed by x in F_2^3. These columns are nonzero and pairwise distinct. The four columns indexed by 0,e_1,e_2,e_3 are independent: subtract v_0 from the other three to get (0,e_i), and the first coordinate of v_0 is 1. Thus r(A)=4.

A circuit of a binary vector matroid is a nonempty minimal set of columns summing to zero: in a minimal dependence all coefficients are nonzero, hence equal to 1 in F_2. The first coordinate of the sum is the parity of the set size. All circuits of A are therefore even. In a rank-four matroid every circuit has size at most five, since deleting one element of a circuit leaves an independent set. Since A is simple, the circuits have exactly four elements.

In particular A has no U_{4,5} minor. One may use the general fact that neither deletion nor contraction can increase circumference, as noted in the source §5. Here there is also a direct argument: any contraction of a nonloop would lower rank below four, so every rank-four minor of A is a restriction after harmless contractions of loops. A restriction cannot have a 5-circuit.

To count bases, any ordered triple of distinct columns is independent (no dependent pair or triple). Its unique possible dependent fourth distinct column is indexed by x_1+x_2+x_3, distinct from all three because the x_i are distinct. Every other fourth column gives an independent 4-set. There are 8 choices of the first column, 7 of the second, 6 of the third and 4 of the fourth; every basis is counted 4! times. Hence

    b(A) = 8*7*6*4/24 = 56.

Equivalently the 70 four-element subsets contain exactly 14 affine planes. Substituting n=8,r=s=4 into the conjectured expression gives binom(6,3)^(4/3)=20^(4/3). Since

    56^3 = 175616 > 160000 = 20^4,

the inequality fails.

For every h>=1 let A_h be the direct sum of 3h disjoint copies of A. Direct sum adds ground-set sizes and ranks; its circuits lie in one summand, and a basis is a union of one basis from each summand. Consequently A_h has n=24h, r=12h, circumference four, and b(A_h)=56^(3h). It has no U_{4,5} minor: deleting and contracting preserve the upper bound four on circuit sizes. To justify the contraction statement explicitly, for a nonloop e any circuit C of M/e satisfies that C or C union {e} is a circuit of M (use minimal dependence in the quotient, or the standard circuit description); for a loop e contraction equals deletion. Thus no new larger circuit can occur, including through repeated minor operations. The proposed bound on A_h is binom(6,3)^(4h)=20^(4h), strictly smaller than 56^(3h). Here 3 divides 12h and 4h divides 24h, so the proposed equality example is strictly suboptimal for every h. This proves the claimed disproof.

## Exact reproducibility

[sims/AffineCircumference3.lean](../sims/AffineCircumference3.lean) encodes the eight columns as four-bit integers 8+i. In F_2, vector addition is bitwise XOR. It enumerates the 256 subsets, tests independence by checking all nonempty submasks for a nonzero XOR, and tests circuits by minimal dependence. The six named theorems count the 56 bases and 14 circuits, verify rank four, verify all circuits have size four, and check both the basic strict integer-power inequality and the divisible parameters (4,12,24). Local Lean 4.36.0-rc2 with --error=hasSorry passed all six. Four finite statements depend only on propext, two arithmetic statements are axiom-free. The ordinary vector-matroid/direct-sum correspondence is proved analytically above, not formalized via Mathlib.

## Scope and priority

Latest arXiv v2 (March 2025) was inspected in full-text HTML, §5 Conjecture 5.5; its v1 has the same inequality. Walsh's 7 April 2025 [Matroid Union post](https://matroidunion.org/?p=5666) separately lists the asymptotic problem. The counterexample does not disprove the asymptotic direct-sum proposal at fixed rank: equal parallel blowup of A has much smaller leading density than the proposed asymptotic bound. No claim is made for Problem 1.1 in its full generality. On 10 December 2026, scoped searches for the title and conjecture number with counterexample/circumference/AG(3,2)/56 found the conjecture and no indexed prior disproof; absence of a hit is not definitive priority. Independent source and mathematical reviews requested before verified promotion.
