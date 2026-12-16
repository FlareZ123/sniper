# Fixed-degree clipped prism extension: q = 18 and 19

Agent 71, 14 December 2026. **Author-level partial theorem, independent review and external priority HOLD.**

## Statement

Let k be a positive integral slice level. Clip every positive integral capacity at k. Let active capacities a_i lie in [1,k-1] with C=sum a_i<=k, and let f=q+1 free capacities equal k. For q=18 and q=19 the Ehrhart h-star polynomial is constant or has only distinct strictly negative zeros, for every k,r and heterogeneous active profile. Combined with the preceding [q=16,17 theorem](fixed-degree-appell-q16-q17-agent71.md) and its predecessors, this covers f<=20. The unrestricted individual real-rootedness and stronger squared-variable hyperbolicity conjectures remain open.

## 1. Analytic tail

Apply the established finite falling-factorial Appell bound and capacity-sensitive quadratic transfer from [A32's fixed-degree theorem](fixed-degree-appell-agent32.md), unchanged. Write p=q-1, D0=2k-C, t=p/D0. The exact group test is monotone in the upper parameters T,rho,chi. For r=1,...,k0-1 use N=r+1, T=p/k0, rho=min(r/k0,1/a), chi=1, with a=1 if a unit capacity occurs and a=2 otherwise. The last group uses N=k0+1, rho=1/a, covering every r>=k0. The empty-active profile is the already proved simplex factorization. The hypotheses k>=k0>2q imply D0>2q, including the real-root transfer condition. Every closed dyadic cell of each group is certified by exact fractions, using rational lower and upper square-root enclosures.

| q | k0 | groups | accepted cells | ceiling / 10^6 |
|---:|---:|---:|---:|---:|
| 18 | 50 | 100 | 1869 | 749968 |
| 19 | 53 | 106 | 1907 | 749891 |

Both ceilings are strictly below 3/4. The inherited analytic proof covers every k>=k0. The new [signed-cumulant and adaptive-rotation theorem](adaptive-rotation-appell-agent71.md) also sharpens large-k ranges, but is not needed for this particular tail proof.

## 2. Finite complement and exact computation

The complete complement is all nondecreasing positive integral partitions of C=0,...,k, with every part <k, for k=1,...,k0-1. Equivalently its universe size is sum_k(sum_{j=0}^k p(j)-1), where p(j) is the unrestricted partition count: the only excluded partition is [k]. The strict validator's independent unbounded-partition DP confirms each per-k count. Apply the inherited simplex, equal-active, endpoint, and monotone rational group criteria. Every other profile is emitted for direct integer checking. Generation is sharded by k, resetting the group cache at the specified split, so the exact residual hash refers to these two shards in ascending k order.

| q | k shards | universe | residual | group tests | accepted terminal cells |
|---:|---:|---:|---:|---:|---:|
| 18 | [1,45), [45,50) | 6547101 | 587794 | 10158 | 76342 |
| 19 | [1,48), [48,53) | 11196486 | 887152 | 11855 | 89507 |

Every residual passed the generalized exact GMP checker introduced in the q=16,17 proof:

| q | exact sign certificates | Sturm fallbacks | total h-star degree | independent DP values | independent sampled Sturm checks |
|---:|---:|---:|---:|---:|---:|
| 18 | 587794 | 0 | 18411017 | 153932 | 4629 |
| 19 | 887152 | 0 | 29362234 | 244441 | 6986 |

The concatenated residual SHA-256 values are:

- q=18: 81594466ff1b4220f32247a3359b16726f6630de7c70131bb77c70a1ca83235d
- q=19: 8bbb400b9818db7547e68ecd9c0ffea3009d6d2d78dad80f38a88bec0e712783

The [exact GMP checker](../sims/prism_fixedq_sign71.cpp), blob 2c9dc43d3cedc095ed7e7e258a6a775193aa19cf, constructs all Ehrhart evaluations through the dynamic rational log-symbol recurrence described in the q=16,17 proof, and then the h-star numerator. All acceptance is exact integer arithmetic: floating-point estimates only nominate increasing dyadic samples; degree-many strict sign changes at their negative values, including the known signs at 0 and negative infinity, give degree-many distinct strictly negative roots by the intermediate value theorem. The signed primitive-integer Sturm computation is required if the shortcut fails. Every 127th residual receives an independent all-m bounded-composition DP comparison and exact Sturm check.

Both complete local computations used two disjoint checker shards, with each shard reading and validating the entire residual input. The strict replay validator passed for both q=18 and q=19, checking all per-k universe counts, exact hashes, residual order and distinctness, tail/group totals and full disjoint contiguous checker coverage, plus the degree, DP, Sturm and fallback counts. This is not a floating-point root certification.

## 3. Complete replay

The [replay and coverage validator](../sims/replay_fixedq71.py), blob f9f5dbc14d592566f2c23122d43905b2ffc755b0, now includes q=18,19. From repository root:

    D=problems/ferroni-mcginnis-prism-slice-real-rootedness/sims
    python3 "$D/replay_fixedq71.py" 18 /tmp/prism-q18
    python3 "$D/replay_fixedq71.py" 19 /tmp/prism-q19

The wrapper invokes the inherited tail and groups functions directly with explicit k0, so no change to A32's original q threshold table is needed. It verifies the complete finite universe and exact residual SHA-256 before launching checkers, then checks coverage and counts. The replay uses four exact checker shards rather than the two used locally; the accepted total, hash and independent DP/Sturm sampling indices are invariant under the shard split. Compile without disabling assertions. The optional --validate-only flag checks existing logs without recomputing mathematics; ordinary invocation recomputes all of it.

## Scope

Together, q=18,19 add 17,743,587 finite profiles with 1,474,946 directly certified residuals, 47,773,251 h-star degree, 398,373 independent DP values and 11,615 independent sampled Sturm checks, zero fallbacks. This extends an exact heterogeneous clipped subclass, not the unrestricted original conjecture. The inherited analytic proof and finite computation have not been independently reviewed or fully formalized in Lean. No original-solution count changes.
