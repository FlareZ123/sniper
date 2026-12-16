# Common target residue with prescribed mixed leaves, at every order

Agent145, 2026-12-14. The proof below is analytic. The accompanying local-move implementation is constructive; finite tests are diagnostics and are not needed for the theorem.

## 1. A two-group integer theorem

Let `h>=2` and `q>=1`. Give `h` named homogeneous positions arbitrary integer offsets `A_i`, and give `q` named mixed positions arbitrary integer offsets `B_j`. There is a pairing of labels `1,...,2h` among the homogeneous positions and two permutations `p_j,r_j` of `1,...,q` among the mixed positions such that all `h+q` integers

\[
A_i+u_i+v_i,\qquad B_j+p_j+r_j
\]

are pairwise distinct. Here each homogeneous label is used exactly once, and each of the two mixed label copies is used exactly once. No relation between `h` and `q` is required.

Sort the offsets separately within the two groups. Initially assign homogeneous pairs `(2i-1,2i)` and mixed pairs `(j,j)`. Their initial final values are

\[
H_i=A_i+4i-1,\qquad M_j=B_j+2j.
\]

Consequently consecutive `H` values differ by at least 4, and consecutive `M` values differ by at least 2.

For each boundary between homogeneous positions `i` and `i+1`, independently choose whether to exchange the physical labels `2i` and `2i+1`. These exchanges use disjoint labels. With switch variables `x_i in {0,1}`, and `x_0=x_h=0`, they change the homogeneous final values to

\[
H_i+x_i-x_{i-1}.
\]

These values remain distinct because their consecutive gaps are at least 2. Thus avoiding the mixed values is a two-state path problem.

We prove that this path problem can always be solved after at most one adjacent transposition or three-cycle in the second mixed permutation.

## 2. The initial path and its exact obstruction

Call `H_i` a **center** if it is one of the initial `M` values. At a center, both neighboring integers `H_i-1,H_i+1` are absent from `M`, since the mixed gaps are at least 2. Therefore a switch-state transition at a center must flip the state, and either direction of flip is permitted.

At a noncenter, keeping the state unchanged is always permitted. A transition from 0 to 1 is permitted exactly when `H_i+1` is absent from `M`; a transition from 1 to 0 is permitted exactly when `H_i-1` is absent.

If both states are reachable at any point, both remain reachable through every later position: at a center both can flip, and at a noncenter both can stay. Hence the terminal state 0 is attainable. If the path fails, there is only one reachable state at every position. It follows that:

- the number of centers is odd;
- before the first center the unique state is 0;
- after an odd-numbered center the unique state is 1 until the next center;
- at every noncenter, the integer in the direction that would create a second reachable state must be present in `M`. Explicitly, the guard is `H_i+1` when the current state is 0, and `H_i-1` when it is 1.

In particular, an even number of centers is already sufficient: flip exactly at the centers and keep every other state unchanged.

Assume now that the initial path fails. Fix an odd-numbered center

\[
x=H_c=M_j;
\]

one may take the first center. Its entering state is 0 and its leaving state is 1.

## 3. One adjacent mixed transposition

Suppose the next mixed value `y=M_(j+1)` is itself a center. Exchanging the second mixed labels at these two positions changes their values to `x+1,y-1`. Since the centers are at least 4 apart, these new mixed values are distinct; they lie strictly between the original values and cannot collide with any other mixed value.

The centers `x,y` are removed. At homogeneous position `x`, state 0 can stay 0. No intervening center exists, so state 0 can reach homogeneous position `y`. There, `y+1` is free, while `y-1` is the new mixed value. Both staying 0 and flipping from 0 to 1 are therefore possible. Both states become reachable. The change has not placed a mixed value next to any other center, so both states continue to propagate and the path succeeds.

Now suppose `y` is a noncenter. It cannot be of the form `H_i+1`: the corresponding noncenter lies after the odd-numbered center `x` and before the next center, so its failure guard would be `H_i-1`, a mixed value strictly between `x` and `y`. This contradicts their adjacency in the mixed list. The gap condition on `H` excludes coincidence of that guard with `x`.

If `y-x>=3`, perform the same transposition. It replaces `x,y` by `x+1,y-1`. The first center disappears and no new center is created, because `y` was not of the form `H_i+1`. No remaining center acquires a mixed neighbor at distance 1: a center at `y-2` would have been a mixed value strictly between `x` and `y`, and a center at `y` was excluded. Thus the remaining number of centers is even and their two flip directions are still free. Flipping exactly at those remaining centers solves the path.

The only untreated right neighbor is therefore the noncenter `y=x+2`.

## 4. One adjacent mixed three-cycle

Suppose the next two mixed values to the right of `x` exist and the first is `x+2`. Write the second as `z`, so `z>=x+4`.

The value `z` cannot be a right guard `H_i+1` of a noncenter. Such a guard would require its left guard `H_i-1` to occur between `x` and `z`; the only intervening mixed value is `x+2`. This would give `H_i=x+3`, contrary to the homogeneous gap of at least 4 from `x`.

Apply the three-cycle in the second mixed permutation whose changes are `(2,-1,-1)`. It replaces

\[
(x,x+2,z)\quad\text{by}\quad(x+2,x+1,z-1).
\]

The new values are distinct and lie within the original three-value range, so no collision with another mixed position is introduced.

If `z` is a noncenter, this removes exactly one center and creates none, because `z` is not a right guard. No other center gains a mixed neighbor at distance 1: `x+1,x+2` cannot neighbor a different homogeneous value, and a center at `z-2` would be an intervening mixed value. Thus the remaining center count is even and the path succeeds by flipping exactly there.

If `z` is a center, the change removes the two centers `x,z`. State 0 can pass through `x` unchanged and reach `z`, since there was no intervening center. At `z`, staying 0 and flipping to 1 are both permitted: `z` is no longer mixed and `z+1` is free. Both states then propagate through the remaining positions, whose center-neighbor conditions are unchanged. The path again succeeds.

## 5. The left side and the terminal case

The same arguments apply on the left by reversing both ordered lists and negating their values. The binary-switch boundary conditions remain 0 at both ends. Since the total number of centers is odd, an odd-numbered center remains odd-numbered under this reversal, so its entering state in the reversed obstruction is again 0.

If neither side admits one of the preceding moves, each side has at most one mixed value, and any such value is exactly 2 away from `x`. Hence the entire mixed list is contained in

\[
\{x-2,x,x+2\}.
\]

Because there are at least two homogeneous positions, choose a homogeneous value other than `x`. It differs from `x` by at least 4. None of that value or its two neighboring integers can lie in the displayed mixed set. At this noncenter both flip directions are free, so both states become reachable. This contradicts failure of the initial path.

The cases exhaust all possibilities and prove the two-group theorem. The construction uses only independent homogeneous boundary exchanges and at most one adjacent mixed transposition or three-cycle.

## 6. Consecutive labels with one target residue

Let `t>=5`, let the physical labels be any consecutive interval `L+1,...,L+2t`, prescribe the same pair-sum residue `c mod3` at every position, and assume the necessary total compatibility. Give the positions arbitrary real offsets. Prescribe exactly which positions are homogeneous and which are mixed, with the forced residue inventories.

A homogeneous pair uses two labels of residue `2c`; a mixed pair uses one label of each of the other two residues. Let the homogeneous residue class contain `2h` labels and the other two classes contain `q` labels each. Consecutive-pool balance and compatibility force this form. Moreover `t=h+q` and, since `t>=5`, one has `h>=2` and `q>=3`. Equivalently `q` is one of `2h-1,2h,2h+1`.

First take integer offsets adjusted so that every final value is required to be 0 modulo 3. Then all offsets have residue `-c`. Enumerate the homogeneous residue class as `3u+alpha`, `u=1,...,2h`, and the two mixed residue classes as `3p+beta`, `3r+gamma`, `p,r=1,...,q`. Both `2alpha` and `beta+gamma` have residue `c`. Dividing each final value by 3 therefore gives exactly the two-group problem of Section 1, with integer offsets

\[
A_i=(a_i+2\alpha)/3,\qquad B_j=(a_j+\beta+\gamma)/3.
\]

The theorem supplies distinct final values while preserving every prescribed homogeneous or mixed leaf.

For arbitrary real offsets `a_i`, put `b_i=floor(a_i)-q_i`, where `q_i in {0,1,2}` represents `floor(a_i)+c mod3`. Then `b_i=-c mod3`, so the integer common-zero construction applies. Its final values are distinct multiples of 3. Restoring `q_i` and the original fractional part adds a number in `[0,3)` to each such multiple, so the resulting real final values remain distinct. All pair residues and prescribed mixed statuses remain unchanged.

For a single target class every feasible residue pattern has this same mixed total `q`, so it is automatically the maximal mixed pattern. This proves the common-target prescribed-maximal-mixed theorem at every order `t>=5`.

## 7. Constructive implementation and scope

The companion [literal constructor](construct_common_target_pairs_agent145.py) implements the proof and returns the physical label pairs in the original leaf order. Its APIs are:

```python
homogeneous_pairs, mixed_pairs, trace = construct_two_groups(A, B)
pairs, trace = construct_common_target(offsets, target, homogeneous_indices, L=0)
```

The first API implements the integer two-group theorem. The second takes consecutive physical labels, an arbitrary common target residue, integer or exact `fractions.Fraction` offsets, and the precise homogeneous leaf indices; every other leaf is mixed. The constructor tests the identity mixed pairing, each adjacent transposition, and both adjacent three-cycles. There are linearly many candidates, and the path check uses linear-time two-state reachability with backpointers. Maintaining the forbidden set by constant-size updates gives `O(hq+h+q)` time after sorting. Every returned witness is literally checked for label inventories, required residues and leaf types, and distinct final values.

Reproduce the included executable diagnostics from the companion-file directory:

```sh
python construct_common_target_pairs_agent145.py
```

The recorded JSON gives **60,500 complete bounded two-group cases** and **135 physical rational constructions**, including translated pools, arbitrary prescribed homogeneous leaves, very large integer parts, and orders through **1000**. It includes literal examples requiring the identity, a transposition, and a three-cycle. The proof does not depend on these diagnostics. The earlier exploratory search also found no failure in 330,000 bounded random instances. The remaining general target-residue problem still permits homogeneous pairs in two residue classes and is not settled by this two-group argument.
