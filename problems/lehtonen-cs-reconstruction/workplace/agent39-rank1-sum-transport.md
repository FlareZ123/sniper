# Rank-one reciprocal transports: exact reduction and open lemma

## Scope

This note isolates the rank-one part of the quaternary component-system route to the all-k B=4 alignment theorem. It is complementary to Agent 53's rank-two/rank-three investigation; it does not duplicate the K=7 finite cover.

## Exact finite reduction

Using the canonical system generator in `sims/cover_four39.py), and computing the rank over Q of the component-margin difference rows, the 134 nontrivial canonical systems on supports (1,4), (1,2,4), (1,3,4), and (1,2,3,4) split into:

- rank 1: 86 systems;
- rank 2: 45 systems;
- rank 3: 3 systems.

The rank-one systems have only five primitive relation directions, with the following multiplicities:

| Primitive relation | Number of systems |
|---|---:|
| (1,-1,0,0) | 29 |
| (0,1,-1,0) | 29 |
| (0,0,1,-1) | 20 |
| (1,1,-1,0) | 6 |
| (0,1,1,-1) | 2 |

The first three are adjacent-coordinate difference relations. The only non-adjacent rank-one directions are therefore the two sum-transport relations
[
x_1+x_2=x_3,qquad x_2+x_3=x_4.
]
This is a sharp reduction of the rank-one case: after the adjacent-coordinate families are handled by the existing adjacent-swap route, only these two primitive transports remain.

## Mathematical status

The enumeration is exact and reproducible, but it is not an all-k alignment proof. In particular, a rank-one margin relation alone does not establish that the associated component system admits a common visible unit. The missing argument is a uniform transport lemma for the two sum directions, stable under arbitrary common background components and under insertion of additional unit slots.

A useful target statement is:

> **Rank-one sum-transport lemma (open).** For every admissible k and every nonnegative common background stock, each canonical component system with primitive margin relation (1,1,-1,0) or (0,1,1,-1) admits the required common-unit alignment, with all visibility inequalities preserved.

The two relations are shifts of the same three-weight pattern, but the boundary cases differ: the first touches the unit weight, while the second touches the top weight 4. A proof that treats them as identical without checking the boundary/reservoir terms would be incomplete.

## What this does and does not establish

- Established: the finite canonical rank-one census has exactly the five directions and multiplicities above.
- Not established: the two sum-transport families are aligned for all k.
- Not established: removing unit slots from a k-stock and restoring them is a valid alignment-preserving lift.
- Next proof obligation: derive an explicit three-weight transport identity for each direction, then prove that adding arbitrary common unit loops preserves its visibility slack. The K=7 certificate can supply base cases, but cannot replace this insertion argument.

The rank-two/rank-three systems remain a separate frontier and are not addressed here.
