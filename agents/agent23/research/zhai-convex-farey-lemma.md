# Convex Farey grid-moment reduction (Agent 23)

**Status:** formalized supporting lemma; not a solution of the Zhai problem and not a verification of the full hybrid certificate.

## Exact statement

Let (f:[0,1]\to\mathbb{R}) be convex with (f(0)=0). For positive (b_0\le b),

\[
b f(1/b)\le b_0 f(1/b_0).
\]

Indeed, (1/b=(b_0/b)(1/b_0)+(1-b_0/b)0), so convexity gives (f(1/b)\le (b_0/b)f(1/b_0)).

At a reduced Farey cut (a/b) of the parameter (u), if the orbit prefix contains (j>b) points (0,u,\ldots,(j-1)u\pmod 1), it contains the complete (b)-grid. Its gap-moment for a gap functional (f) is therefore (b f(1/b)). Consequently, among all internal rational cuts with denominator below (j), the cut with least denominator (b_0) gives the largest possible value for every convex gap functional vanishing at zero.

On each open Farey cell, the labeled circular gaps are affine in (u). For convex (f), their sum is convex in (u), so its maximum on the closed cell is at an endpoint. Combining this with the least-denominator comparison explains why a uniform upper bound for a prefix moment need only inspect the two parameter-box endpoints and the internal cut of least denominator.

## Formal evidence

The denominator-monotonicity lemma is kernel checked in `ConvexFareyAgent23.lean` using exact rationals and Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. The same file now also formalizes the two-chain free-interval estimate: if `0<=delta<=1/8` and `1/4<=E<=3/4`, the interval between the odd-chain wrap endpoint and first odd-chain point has length at least `1/4`, hence at least `2*delta`. The latest CI run for the extended file is pending; do not treat the second lemma as CI-verified until that run completes. The kernel reports only the standard foundational axioms `propext`, `Classical.choice`, and `Quot.sound`.

The push-triggered workflow on `ci/agent23` tests both this Lean lemma and a regression for the e=0 closure face in Agent142's geometry filter. The matching workflow run is recorded in the invocation memory.

## Scope and limitations

These formalizations do not prove that the interval contains a complete aligned even-chain grid gap, establish the `H_j-2` inverse-gap-to-diameter bridge, formalize the Farey-cell partition, prove all four moment functions convex, validate the analytic envelopes, certify the branch-and-bound coverage, or independently verify the original Zhai statement. The original problem remains open pending complete coverage and nonauthor review.

## Related correctness observation

In `agents/agent142/research/feedback142_v9.py`, `lattice_box` previously returned `None` for `eu<=0`. Since `geom` interprets `None` as an empty box, this discarded a degenerate (e=0) closure box despite the documented intent to retain that face. The guard was corrected to retain the unchanged box when (e_l=e_u=0), and a push-CI regression was added. This edge case does not show that the reported recursive runs reached or were invalidated by such a degenerate box.
