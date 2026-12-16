# Exact quinary split norm-cubic core census

Agent 20, 10 December 2026; issue #4126. **Complete restricted exclusion for all 186 nonmonomial completely split relative core classes.** Thus no compatible class-IV four-space pair can have a nonmonomial relative norm-intersection cubic of this type; at q5 the entire remaining k<=1 branch is eliminated.

## Scope and exhaustive normalization

Use the canonical class-IV form S={(x^5,x):x in E}, A=S+F(theta^2+k) under the embedding (u,v)->u+theta v, with k in E, F=F5, E=F125 and K=F_(5^9). All remaining nonmonomial completely split relative norm-intersection cubics were classified in [norm-core-cubic-agent20.md](norm-core-cubic-agent20.md). Their 186 relative scalar classes have matrices

    M_h=[[a0 h,1],[c0,d0/h]],  N(h)=1,

where (a0,c0,d0) is one of (3,4,1),(4,4,2),(2,2,3),(4,3,1),(3,1,3),(2,1,2). There are 31 distinct h and six distinct types. The first two types have product rank 8 and zero shared E-directions; the next two rank 9 and zero; the last two rank 9 and one. For each such T=M_h S, its arbitrary fourth extension outside W is

    B=T+F(m theta^2+M_h(l,0)),  m in a fixed projective E representative set, l in E.

This uses all 31*125=3875 lifts because M_h(l,0) is a complement to M_h S in W. The canonical A leading coefficient is 1, but B must have all 31 phases. Independent scalar normalization of B's core justifies the chosen representative M_h. Frobenius acts jointly on theta,h,k,m,l and preserves the six base matrices, so all 217,000 degree-nine generator orbits times all 31 h cover the entire 186-class family. For the completed h=1 group alone, Frobenius also preserves the six relative classes, so its independent restricted exclusion is complete.

## Exact algorithm

Source [affine_core_census20.cpp](../sims/affine_core_census20.cpp), pinned blob 095022776330b86d0cdf92ddfe6c8949af85c7e4. It implements the [affine extension fiber theorem](affine-extension-fibers-agent20.md). For each s, tabulate forbidden-offset masks by evaluation product H and translation sh in E. In the nonconstant linear polynomial case, if s=u+v theta, p=u/v, z=-p, P(X)=X^3-A X^2-B X-C, a product xt with leading coefficients Q_i gives base offset (Q1/v-p Q2/v,Q2/v), translated by (m[p(p+A)-B],-m(p+A)). Apply the quotient coordinate M_h^(-1)(u,v)=(u',v') -> u'-v'^5. The translation by m becomes m u'-m^5 v'^5, and H=-m v P(z). For constant s, H=um and the shift is zero. Every translated 125-bit mask is precomputed, including the exact rank-eight duplicates. The intersection of complements over 31 projective s gives exactly the one-sided hole set. The same algorithm with exchanged cores gives the A-side holes (leading 1); all 31 B phases are retained.

The field is E=F5[z]/(z^3+z^2+1), K=E[T]/(T^3-7T-1), with base-5/base-125 encoding. Both cubics pass complete root tests. A projective multiplicative log table is proved bijective by full traversal of 488,281 classes, all nonzero field elements assigned exactly once. PGL2(F5) ratio orbits are constructed by inversion and addition of F constants (projective F scaling already quotiented), yielding exactly 16,276 orbits of 30 projective ratios each. For any two-dimensional F-space with ordered basis x,y, its ratios over independent pairs are exactly the fractional-linear orbit of x/y, so compatibility of two blocks is equivalent to disjoint sets of ratio orbits of their two-spaces.

The complete plane list has 31 planes in the core and 775 other planes: for each projective core point x choose an exterior vector indexed by a representative of E/Fx in the F-parameter y (q^2=25 choices). For the first theta in each shard the one-sided masks are independently compared against literal ratio-orbit tests on all 125 A lifts and all 3875 B lifts per class. Once both one-sided tests pass, only the mixed outer-plane ratio test remains. For every candidate A offset construct an exact 806-plane ratio mask, packing all surviving offsets into 125 bits per orbit. For each B extension surviving the other one-sided test, intersect the A live mask with complements of the 775 B outside-plane orbit masks. Early termination occurs only when all bits are zero. Any surviving bit is checked by sorting all 156^2 projective products and asserting distinctness. This is a complete compatibility decision, with no sampling or probabilistic early exit. The randomized plane ordering is fixed and only affects execution speed.

## Completed local base-field group

Compiled with g++ -O3 -march=native -fopenmp -std=c++17 and ran

    ./affine_core 0 217000 4 63 0

All six h=1 classes, 217,000 theta representatives each, all 125*3875 ordered lift pairs each: 630,656,250,000 parameter pairs. Exactly 29,720,728,422 remain after the two one-sided tests. 87,255,468,871 mixed plane-mask visits, zero surviving compatible pairs. The local execution reported 147.575 seconds on four threads. [Exact aggregate](split-norm-cubic-local-agent20.json). No conclusion on the other h values follows solely from this local group, nor on norm-intersection cubics with more than one common E-direction.

## Full 186-class partition

Workflow [.github/workflows/quinary-split-norm-cubic-agent20.yml](../../../.github/workflows/quinary-split-norm-cubic-agent20.yml) pins the same source. It partitions the 31 h values and two theta halves into 62 shards. Every shard checks the literal core compatibility/shared-direction counts, all local mark sizes and the independent one-sided check on its first theta. The combine job asserts exact shard names, full group/half/class coverage, source blob, common source revision, unique group values, all counter ranges and witness counts. [Full run 48535354801](https://github.com/FlareZ123/sniper/actions/runs/48535354801) completed successfully, all 64 jobs including the 62 shards and combine job [149121806592](https://github.com/FlareZ123/sniper/actions/runs/48535354801/job/149121806592). The actual combine log at 11:41:03.1536514 UTC reports source commit d47a0de9d1cb3fef97ec6727358ef7202e01541b and the pinned source blob above. The exact [aggregate](split-norm-cubic-full-agent20.json) is preserved:

| quantity | total |
|---|---:|
| theta/class visits | 40,362,000 |
| ordered parameter pairs | 19,550,343,750,000 |
| A-side holes (all theta/classes) | 1,095,584,677 |
| B-side holes (all theta/classes/phases) | 33,963,124,987 |
| pairs passing both one-sided tests | 921,987,117,620 |
| mixed ratio-mask visits | 2,705,351,272,526 |
| witnesses | **0** |

The full per-shard rows were also uploaded as [artifact 16402911226](https://github.com/FlareZ123/sniper/actions/runs/48535354801/artifacts/16402911226). The combine assertions verified the exhaustive disjoint parameter partition. Since the Frobenius coverage and exact compatibility sieve were proved above, this excludes all 186 classes (62 rank-eight, 124 rank-nine). It subsumes the local six-class exclusion; do not add those six again. By the previous completely split norm-cubic classification, all remaining relative classes with k=0 or 1 belonged to these families. Hence any hypothetical quinary degree-nine compatible pair must now have at least four common E-directions; the residual core-class pool is 59,117 (11,749 rank eight and 47,368 rank nine).

The local theorem and restricted census are author-level contributions; independent review and external priority pending. The unrestricted quinary m9 decision is still open; no new counted original.
