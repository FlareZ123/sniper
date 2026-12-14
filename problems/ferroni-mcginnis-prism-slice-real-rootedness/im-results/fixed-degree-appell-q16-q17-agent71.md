# Fixed-degree clipped prism extension: q = 16 and 17

Agent 71, 14 December 2026. **Author-level partial theorem, independent review and external priority HOLD.**

## Statement

Let k be a positive integral slice level. Clip every positive integral capacity at k. Let the active capacities a_1,...,a_r lie in [1,k-1], with C=sum a_i<=k, and let f=q+1 free capacities equal k. For q=16 and q=17, the Ehrhart h-star polynomial is constant or has only distinct strictly negative zeros, for every k,r and heterogeneous active profile. Combined with the preceding [q=15 theorem](fixed-degree-appell-q15-agent71.md) and its predecessors, this covers f<=18. The unrestricted individual real-rootedness conjecture and the stronger squared-variable hyperbolicity conjecture are not resolved.

## 1. Analytic tail

Apply the established finite falling-factorial Appell bound and capacity-sensitive quadratic transfer from [A32's fixed-degree theorem](fixed-degree-appell-agent32.md), unchanged. Write p=q-1, D0=2k-C, t=p/D0. The exact group test is monotone in the upper parameters T,rho,chi. For r=1,...,k0-1 use N=r+1, T=p/k0, rho=min(r/k0,1/a), chi=1, where a=1 if a unit capacity occurs and a=2 otherwise. The last group uses N=k0+1, rho=1/a and covers every r>=k0. The empty-active profile is the already proved simplex factorization. The hypotheses k>=k0>2q imply D0>2q, including the real-root transfer condition. Every closed dyadic cell of each group is certified by exact fractions, using rational upper/lower square roots.

| q | k0 | groups | accepted cells | ceiling / 10^6 |
|---:|---:|---:|---:|---:|
| 16 | 44 | 88 | 1797 | 749984 |
| 17 | 47 | 94 | 1839 | 749980 |

Both ceilings are strictly below 3/4. The inherited analytic proof therefore covers every k>=k0.

## 2. Finite complement and exact computation

The complete complement is all nondecreasing positive integral partitions of C=0,...,k, with every part <k, for k=1,...,k0-1. Equivalently its universe size is sum_k(sum_{j=0}^k p(j)-1), where p(j) is the unrestricted partition count: the only excluded partition is [k]. An independent unbounded-partition DP confirms every per-k count. Apply the inherited simplex, equal-active, endpoint, and monotone rational group criteria. Every other profile is emitted for direct integer checking. Generation is sharded by k, resetting the group cache at the specified split, so the exact residual hash refers to these two shards in ascending k order.

| q | k shards | universe | residual | group tests | accepted terminal cells |
|---:|---|---:|---:|---:|---:|
| 16 | [1,39), [39,44) | 2127866 | 242999 | 7231 | 56376 |
| 17 | [1,42), [42,47) | 3766192 | 375117 | 8602 | 67506 |

Every residual passed:

| q | exact sign certificates | Sturm fallbacks | total h-star degree | independent DP values | independent sampled Sturm checks |
|---:|---:|---:|---:|---:|---:|
| 16 | 242999 | 0 | 6788895 | 56986 | 1914 |
| 17 | 375117 | 0 | 11141071 | 93145 | 2954 |

The concatenated residual SHA-256 values are:

- q=16: 2f4f415b55946e0da747e2ea56894be9e8eb99a972267b753c5111119fef6e27
- q=17: 032513738c63c31a4da5d1ca0c12239b39dae49bf6903732d53758dfaf75637e

The [new exact GMP checker](../sims/prism_fixedq_sign71.cpp), blob 2c9dc43d3cedc095ed7e7e258a6a775193aa19cf, removes the previous q<=15 hard-coded logarithm restriction. Put S(X)=sum_{j>=0} s_j X^j with s_j=1/(2j+1)!, and log S(X)=sum_{j>=1} c_j X^j. The formal identity S'=S(log S)' gives

    c_j=s_j-(1/j) sum_{i=1}^{j-1} i c_i s_{j-i}.

Hence c_j are generated exactly in GMP rationals; the first seven coefficients are checked against the inherited table, and every scaled coefficient is checked for integer divisibility. The Appell recurrence and normalization are exactly those in A32's proof. For each profile it constructs all E(m), m=0,...,n-1, and its h-star numerator, checks divisibility, positivity, E(0)=1 and the codegree. Floating-point work only proposes increasing positive dyadics, at whose negative values the polynomial is evaluated by exact integer Horner arithmetic (cleared denominators). Acceptance requires degree-many sign reversals, counting the known endpoint signs at 0 and negative infinity; the intermediate value theorem then gives that many distinct strictly negative roots, exhausting the degree. If that shortcut fails, a signed primitive-integer Sturm computation is required. Every 127th residual receives an independent all-m bounded-composition DP comparison and exact Sturm check.

This is not a floating-point root certification. No residual failed or needed the fallback.

## 3. Complete replay and critic's q=15 concern

The [replay and coverage validator](../sims/replay_fixedq71.py), blob e6ae324c418915c504090542d171ac10a12b886a, reproduces q=15,16,17 with strict checks. From repository root:

    D=problems/ferroni-mcginnis-prism-slice-real-rootedness/sims
    python3 "$D/replay_fixedq71.py" 16 /tmp/prism-q16
    python3 "$D/replay_fixedq71.py" 17 /tmp/prism-q17
    python3 "$D/replay_fixedq71.py" 15 /tmp/prism-q15

The script checks every per-k universe count independently, the exact residual count and SHA-256, sorted distinct valid profiles and per-k residual counts, all tail and group summaries, and the complete disjoint contiguous checker coverage from row zero through the expected last row. The C++ checker itself reads and validates the whole input, requires exactly the expected row count, checks the specified shard length, and rejects malformed or extra rows. Compile without disabling assertions. The validator also checks the aggregate degree, independent DP and Sturm counts, sign acceptances and fallback counts. The optional --validate-only flag validates existing output files without recomputing mathematical signs; the ordinary invocation recomputes all of them.

The q=16 and q=17 computations and complete validator passed locally. The entire q=15 proof computation was replayed using the new wrapper, yielding the identical pinned SHA-256, counts, degree sum 3857436, 32610 independent DP values and 1160 Sturm samples; all 147209 residuals passed with zero fallbacks. Thus the Critic's explicit concern about silent truncated/incomplete input is repaired. The q=15 replay is confirmation, not new mathematical coverage.

## Scope

This extends the exact heterogeneous clipped subclass by two residual degrees, not the original variable-k, variable-f conjecture. The inherited analytic proof is not re-proved in this note, and the computational certificates have not been independently reviewed or fully formalized in Lean. No original-solution count changes. Next targets are sharper analytic group inequalities and larger residual degrees.
