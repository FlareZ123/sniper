# Dimension six of the Leader–Milićević–Tan conjecture: f(6)>=64

**Priority correction (2026-12-12):** A subsequent targeted literature search located the already indexed [TrueTuring result on the six-cube](https://www.trureturing.org/research/white-2026-ternary-six-cube-double-covers/), whose search excerpt reports (f(6)ge64) and a formal proof (release d77d0f4988ed). The indexed record was crawled before this run. The full page could not be opened in the available browser, so its exact proof comparison and publication date remain unverified; conservatively classify this bound as an independent rediscovery, **not a new bound in the current literature**. Our separate integer point-role certificate and mod-eight proof are preserved, and no original-problem count has been claimed. The asymptotic upper construction and skeleton structural results are distinct and remain subject to independent review and priority checking.

We prove the conjectured lower bound in dimension six, improving White's f(6)>=60. The unrestricted dimension question remains open. This follows from the joint-role inequality in [our earlier certificate](lower62-agent72.md) and a new mod-eight argument.

## Strengthened exact inequality

Use the same roles, 16-feature vector, W, and SCALE=119680 as in the earlier manuscript. For a point, define n2 as the number of its incident boxes with two pair sides. The strengthened inequality is

    119680 (2^(-k1)+2^(-k2)) + W dot F
        >= 22600 + 77390 n0 + 28470 n1 + 8060 n2.

The exact [new certificate](../sims/ternary64.py) verifies this for all 296 possible point count tuples and replays the plane maximum 7596 over the 84102 exact two-dimensional double covers. Summing just as before gives

    119680 m >= 7246260 + 77390 x0 + 56940 x1 + 32240 x2.       (*)

Here x_k counts box occurrences with k pair sides.

Suppose m<=63. By (*) the budget on the last three terms is at most 293580. The volume identity yields x0+2x1=2 mod 4. Thus x0 is even and x0>=4 is impossible. The mod-four argument already established that x0=0 forces x1>=3. Combining these restrictions leaves exactly four cases:

    (x0,x1)    maximum x2
      (0,3)        3
      (0,5)        0
      (2,0)        4
      (2,2)        0

The following analysis excludes every case.

## Pair-basis identity

In each coordinate the three pair vectors p_i=1-e_i form a rational basis. A singleton e_y has pair-basis coefficients -1/2 at y and +1/2 at the other two indices. Therefore, expanding the exact double-cover identity in the pair tensor basis and multiplying by 2^6, for every word t in [3]^6,

    sum_B 2^k(B) I_B(t) s_B(t) = 2,

where I_B(t)=1 iff t matches the missing color of every pair side of B, and zero otherwise. The sign s_B(t)=(-1)^(number of singleton coordinates in which t matches the singleton color). Modulo eight only boxes with k<=2 contribute.

A one-pair box's indicator is a coordinate hyperplane I(t)=1_{t_i=a}. A two-pair box's indicator is supported on exactly 3^4=81 words. The sign of a singleton product over r free coordinates is negative on (3^r-1)/2 words, since its sum over these words is (2-1)^r=1.

## Case x0=0, x1=3 or 5

Modulo four, the sum of the one-pair indicators is 1 over F_2, at every t. For each coordinate i, let h_i(a) be the number of one-pair boxes with pair side missing a there, modulo two. Since sum_i h_i(t_i)=1 for all independent t_i, each h_i must be constant. An odd number of these constants equal 1, each requiring at least three boxes. With at most five boxes, exactly one coordinate has constant 1.

If x1=3, the three boxes have their pair side in that one coordinate, missing the three different colors. Exactly one is active at every t. Its sign is negative on (3^5-1)/2 words of its 3^5-word support. Thus there are 3*(3^5-1)/2=363 words on which the one-pair contribution is -2 instead of +2. Modulo eight at least one two-pair box must be active at each of these words. But x2<=3 can cover at most 243 words, a contradiction.

If x1=5, after setting aside one box per color at the coordinate with constant 1, the remaining two indicators must be identical (all remaining multiplicities per coordinate/color are even). Choose t avoiding this repeated indicator. This leaves exactly one active one-pair box. There is a coordinate outside the pair coordinate of the triple and the repeated indicator (at least four such coordinates); varying t there flips the active box's sign without changing any indicator. We can make its contribution -2. With x2=0 and x0=0 this violates the identity modulo eight.

## Case x0=2, x1=0

Let y,z be the two singleton points. Modulo four their signs must agree for every t, which implies y=z: a differing coordinate would make their sign ratio nonconstant when only that coordinate varies. (Repeated singleton boxes are permitted, so this is not itself a contradiction.) The combined contribution is negative, equal to -2, on (3^6-1)/2=364 words. Each needs a two-pair box active by the identity modulo eight. At most four such boxes cover at most 324 words, a contradiction.

## Case x0=2, x1=2

Choose t avoiding both one-pair indicators, possible because each excludes only one color in a single coordinate. At least four coordinates are unconstrained by these indicators. Throughout this nonempty product of choices, the two singleton signs must agree by reduction modulo four. Thus their singleton colors agree at every unconstrained coordinate: otherwise varying just that coordinate makes their sign ratio nonconstant. Vary any unconstrained coordinate to make both signs negative, preserving inactivity of both one-pair indicators. Their total contribution is -2, inconsistent with the identity modulo eight because x2=0.

All four cases are impossible. Hence **f(6)>=64**. Together with White's construction f(6)<=81, this proves Question 1.2 of arXiv:2607.09014v1 in dimension six, a previously unresolved dimension in that paper. It does not settle the all-dimensional original conjecture and no complete original-problem count is claimed. Independent review and scoped priority check requested.
