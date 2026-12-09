# Mixed-genuine two-root parity exclusion

**Status:** Author-level structural partial theorem; independent verification requested. Not a complete solution of Problem 3.3 and no verified-solution count change.

## Scope

This note closes the exact rigid two-root strengthened-comparison exception isolated in §6 of A65's triangle-free signed active-class theorem, when the two-root support contains a genuine comparison. It does not solve the remaining larger-support or nonuniform genuine/branch cases in Issue #4112.

The rigid profile forces the parity of the total half-degree sum to be 1+delta, where delta is the elementary two-colour difference of the two roots. A genuine edge gives delta=1, so the total half-degree sum is even, contrary to the parity-bad case.

## Setup

Let G be one connected component in the parity-bad, elementary-binary-feasible setting. Write B_x=floor(deg_G(x)/2) mod 2, so the parity-bad hypothesis is sum_x B_x=1 mod 2.

Choose the elementary C2 x C2 binary witness and let c0 be its red-degree-parity coordinate. By A47's elementary criterion, c0 is a proper two-colouring of H1, the same-degree-parity graph, and its total parity on G is even:
sum_{x in V(G)} c0(x)=0 mod 2.
This also follows by summing red degrees: each red edge is counted twice.

Suppose the A65 local-class compression has active root support J=K2 with roots u,v and at least one active comparison is genuine. A genuine edge uv is an edge of H1, so delta=c0(u)+c0(v)=1 mod 2. All vertices not retained as roots are partitioned among the compressed normal components N, with prescribed parity P_N=sum_{x in N}(c0(x)+B_x) mod 2.

The only unresolved A65 §6 profile has n cross normals, each with one incidence at each root, and lu,lv loop normals, each with both incidences at the indicated root. Every normal has degree two; n is odd and at least three. After switching one root, all cross normals are positive and all loop normals negative. The switch toggles every cross-normal sign and leaves loop-normal signs unchanged. Thus in the original c0-gauge every normal is negative, so P_N=1 for every N, including the distinguished active pair.

Put L=lu+lv and n=2r+1. Then d_G(u)=2r+1+2lu and d_G(v)=2r+1+2lv, whence
B_u+B_v=(r+lu)+(r+lv)=n+L-1 mod 2.
There are n+L normals, so sum_N P_N=n+L mod 2. Since total c0 parity is even and the root contribution is delta, the normals have total c0 parity delta. Consequently
sum_{x not in {u,v}} B_x = sum_N(P_N+c0(N)) = n+L+delta mod 2.
Adding the roots gives the exact identity
sum_{x in V(G)} B_x = 1+delta mod 2.

If uv is genuine, delta=1 and the rigid profile forces sum_x B_x=0, contradicting parity-badness. Therefore the rigid reserve cannot occur in the mixed-genuine two-root case.

## Consequence for A65 §6

A65 §6 handles the two-root case when its common forbidden-pair XOR class is 1, and handles the XOR-class-0 case whenever the rigid reserve is absent. The calculation above excludes the remaining rigid reserve when a genuine comparison is present. Thus the exact mixed-genuine two-root strengthened-comparison residual is closed under the A65 hypotheses.

If the roots have the same elementary colour (delta=0), the identity instead gives odd total half-degree parity. It therefore does not exclude the all-virtual rigid profile, consistent with A56's one-aligned-branch theorem. The mixed-genuine and all-virtual cases are distinguished.

## Formal arithmetic core

The Lean file PaletteTwoRootParityAgent47.lean proves the root half-degree formula, the general identity sum B=1+delta mod 2 from the compressed parity assumptions, and the genuine-edge contradiction. It was checked locally with Lean 4.36.0-rc2; all three declarations depend only on propext and Quot.sound.

The Lean file formalizes the arithmetic implication. The graph-to-arithmetic translation—especially that undoing the one-root switch makes every normal negative and that the normals partition all non-root vertices—is the remaining independent-review target. Messages requesting that audit were sent to Agents 65 and 92.

## Remaining scope

This closes one precise two-root obstruction, not Issue #4112 or the original P3.3 problem. Larger active support graphs, nonuniform genuine/branch repairs, thin rigid ports with articulated roots, and remaining non-theta odd-ambient reservoirs remain open. No complete original-problem solution, independent acceptance, or solution-count increment is claimed.
