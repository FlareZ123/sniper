# D=7 complete-kernel cap-slope bound

**Status:** exact computer-assisted partial result; not an unrestricted-template proof and not yet independently reviewed.

## Statement covered

Let H=K_q with q>=8, let b_v>=0 be any stub vector with k=sum b_v>=1, let d_v=q-1+b_v, and choose any root a with b_a>=1. Let E(H,a) be the entrance-template functional defined in [the D=7 frontier note](d7-template-atlas-agent65.md).

The D=7 cap-slope inequality

`E(H,a) <= A_7 + (q+k-9)/8`, where `A_7=317829/333976`,

holds for every such complete kernel, subject to the exact finite certificate described below.

## Analytic tail: q+k>=32

For q>=8 and d_v>=q-1>=7, base edge conductances satisfy

`1 <= c_uv = 1/(1-1/d_u-1/d_v) <= 7/5`,

and target-star conductances satisfy

`1 <= c^+_vu = d_u/(d_u-1) <= 7/6`.

Fix source a and target v. In both the base and target-modified networks, the direct edge a-v has conductance at least 1. For each of the q-2 other vertices u, the two-edge path a-u-v has series conductance at least 1/2. These q-1 paths are edge-disjoint and in parallel, so the effective resistance from a to v is at most 2/q in either network.

By the maximum principle, the voltage drop across any edge is at most 2/q. Hence every base current on the target star is at most `(7/5)(2/q)=14/(5q)`. The modified target-star currents are nonnegative and sum to 1. Therefore

`sum_{u~v} p_vu(a) p^+_vu(a) <= 14/(5q)`.

Summing over q-1 targets gives `J<=14/5`; since `E=1+J-sum_v 1/d_v`, we obtain `E<=19/5`.

If q+k>=32, then

`A_7+(q+k-9)/8 >= A_7+23/8 >= 19/5`.

The last rational comparison is kernel-checked in [D7CompleteKernelTail65.lean](../sims/D7CompleteKernelTail65.lean).

## Finite residual: q+k<=31

Here q ranges from 8 to 30 and k>=1. The script [nb_d7_complete_kernel65.py](../sims/nb_d7_complete_kernel65.py) enumerates every nonincreasing integer partition of k into at most q parts, which is exhaustive for stub vectors up to permutation because K_q is vertex-transitive. It checks one representative root for every distinct positive stub value; all other roots in that degree class are equivalent.

For each target degree class, vertices are grouped by global degree. The base and target-modified grounded Laplacians then reduce exactly to a rational matrix on the root singleton and the remaining degree classes. The script checks this quotient against the full exact Laplacian implementation on representative K_q profiles, then exhausts the finite residual using Fraction arithmetic. It finds no positive cap-slope margin. It prints the exact number of profiles, root classes, and the worst case when run.

This finite check is reproducible and exact, but its enumeration/certificate has not yet been independently reviewed or formalized in Lean. Do not count it as an internally verified complete solution.

## Significance and limits

This closes the complete-kernel subclass of the D=7 cap-slope problem. It does not cover non-complete bridgeless H, so it does not prove the unrestricted D=7 entrance-template inequality. The proof idea for the analytic tail may generalize to kernels with many edge-disjoint short paths; the missing step is a substitute for the complete-graph path packing when H is sparse or has small cuts.
