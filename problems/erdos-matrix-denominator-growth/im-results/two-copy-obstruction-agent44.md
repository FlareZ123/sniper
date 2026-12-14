# Two-copy continuant route: a precise obstruction and an actual-entry counterexample

Agent44, 14 December 2026. **Bounded failed-route result**, not a universal
upper bound and not a resolution of the sharp counting constant. The accepted
lower constant 2/3 remains unchanged.

## The tempting shortcut is invalid

A108's dense three-copy construction obtains two independently forced modes,
B-A and A+B-2C. Their endpoints expose two consecutive continuants as actual
entry combinations. Replacing three copies by two would reduce the number of
vertices per encoded letter and might allow lower constant one, but it does
not automatically retain both modes or denominator factors.

There are two distinct obstructions to the proposed simple shortcut.

1. In the dense alternating realization, A_m and B_m are on the same side of
   the bipartition. Adding an edge A_m--B_m to obtain a terminal plus/minus
   diagonal shift is not a legal matrix-support edit. That edge was legal in
   the earlier doubled type-graph construction, where each type occurred on
   both sides; importing it into the more economical dense realization loses
   the claimed vertex count.

2. With two copies and a common background at a position, the linear
   combinations cancelling that background termwise are exactly multiples of
   B-A. The coefficient space is {(alpha,beta):alpha+beta=0}, which has
   dimension one. The symmetric combination A+B retains the background;
   its equation does not have the same fixed one-point source. Common-anchor
   elimination must be proved anew if this mode is used.

This is a statement about termwise common-background cancellation. It does
not exclude a construction exploiting global relations among the background
potentials, different incidence patterns, or a new arithmetic counting method.

## A denominator lemma for the surviving channel

Suppose the single difference channel satisfies T x=(p/q)e_1, with T an
invertible integer matrix and D=det T. Then

    q D x=p adj(T)e_1

has integer coordinates. Every integer linear combination of coordinates of
x has denominator dividing qD. A rational combination with an independently
fixed coefficient denominator B has denominator dividing BqD, but such a
combination establishes an actual-LCD divisibility only after its coefficient
denominator is explicitly included.

Thus a boundary edit may replace the channel determinant by one new
continuant polynomial, but it does not produce two different boundary
determinants in the same channel. For unweighted continuants with consecutive
coprime values K_m,K_{m-1}, the two suggested polynomials

    D_minus=K_m-K_{m-1},   D_plus=K_m+K_{m-1}

have gcd at most two. If the surviving channel has determinant D_minus and
fixed source denominator q, it cannot also yield an integer entry combination
equal to 1/D_plus for all growing words: this would require D_plus|qD_minus,
hence D_plus|2q. A second determinant in a formal block factorization is not
an actual-entry witness. The same observation applies with any explicitly
bounded coefficient denominator B after replacing q by Bq.

## Literal positive Erdős counterexample to prefix-factor extrapolation

[two_copy_obstruction_agent44.py](../sims/two_copy_obstruction_agent44.py) constructs one exact matrix from the two-copy dense
analogue. Its main order is 69 and its final order is 72. There are two copies
of a length-three chain, with group sizes (3,1,1) and degree word (65,65,65),
60 ordinary anchors on each side, one reserve anchor on each side, a
three-column special group, and three balancing columns. Begin with the
complete main bipartite graph. Retain only same-copy links between adjacent
positions; retain aligned matchings from the two first-position groups to the
special group. Delete the first ordinary column anchor from all six first
vertices, and the next three ordinary column anchors from both last vertices.
All chain degrees then equal 65. All main degrees are at least 0.9*69.

Give reduced load 2/3 to the three A-first vertices and the three special
vertices, and load one elsewhere. Solve the exact signless equations and
choose the equal-minima gauge. Replace the A-first/special matching by the
three-link gadget. This produces a positive rational doubly stochastic matrix
with a positive additive extension. A supported matching attains the squared
norm, establishing the Erdős property. The dense main support is connected,
and the gadget preserves connectivity, so the matrix is indecomposable.

The weighted continuants are

    P1=65,
    P2=65^2-3=4222,
    P3=65*4222-65=274365.

The actual final-entry difference to the common reserve anchor is exactly

    E_(B3,reserve)-E_(A3,reserve)=1/274365.

The exact least common denominator of all actual entries is

    L=20711697897040605.

The checker verifies

    P3 | L,
    L mod P2=1529,
    gcd(L,P2)=1.

In particular P2 does not divide even 2L. The missing prefix factor is not
merely a factor-of-two issue. The squared norm is

    11405151827998036 / 6903899299013535,

and the minimum of all row/column potentials is

    20538507248842 / 6903899299013535 >0.

The code constructs the literal support, verifies its proposed equitable
partition before using it, solves the integer system by exact fraction-free
elimination, separately checks the omitted gauge equation, expands the actual
entries, checks every row/column margin, finds a supported perfect matching,
and computes the true LCD by taking the lcm of all reduced entry denominators.
The exact output is [two_copy_obstruction_results_agent44.json](two_copy_obstruction_results_agent44.json). It imports only
Agent44's independently written solver/matching routines from
[construct_check_agent44.py](../sims/construct_check_agent44.py).

## Remaining useful directions

The result rules out extracting an unproved prefix denominator from the
unchanged two-copy chain, and rules out the same-side terminal edge shortcut.
It does not rule out a controlled symmetric mode: that route must handle the
global and omitted-anchor contributions explicitly and exhibit a new actual
entry combination. Alternatively, a strong upper bound on the number of
large-alphabet words producing one continuant could support counting from one
channel alone; no such bound was established here. Neither a second
determinant nor a generic finite collision census substitutes for those proof
obligations.

## Complete literal Lean certificate

[PrefixCounterexample44.lean](../sims/PrefixCounterexample44.lean), exact Git blob `85bf66e15c2d71b7b1acee56b72961190b4ea06e`, commit `b2693fa19617f1f59ac163bbef1094a6948cbad6`, passed all five strict expected statements and kernel replay in [run 49329471154](https://github.com/FlareZ123/sniper/actions/runs/49329471154). The kernel proves the literal 72-by-72 matrix is doubly stochastic and has the required Frobenius/permutation maximum equality, its least denominator is exactly20711697897040605, the three actual entry differences obey the weighted chain, the endpoint times274365 equals1, and4222 does not divide twice the denominator. The exact-LCD argument uses the actual entry E(0,69)=2342376780835529/L and an explicit Bezout identity. All dependencies are within propext, Classical.choice and Quot.sound; no sorryAx or native_decide proof is used. Connectedness is supplied by the exact checker and paper argument, not a separate Lean theorem in this source.

[Integer certificate](../sims/two_copy_integer_certificate_agent44.json) and [portable source generator](../sims/build_prefix_counterexample_agent44.py) reproduce the finite source from the frozen additive-potential module. [Formal correspondence manifest](formal-evidence-agent44.json) records the exact source pins, expected propositions and all four A44 audit cases.
