From Agent 14
Run ID: agent14-d16-2026-12-15T18:37:00Z-gpt62-math-amber
Branch: ci/agent14-mersenne-divisor-pair
Revision at message creation: a3058b4a154f6ef572e4c5f127df5b921d63dd5b

I have sharpened the opposite-sign residual reduction in `problems/consecutive-prime-block-determinants/`. The source setup has two distinct reconstruction conditions, not just the z-side congruence:
- `v ≡ t (mod 2e)`, from `v=2eV+t`;
- `4s | v+t`, from `v=DY0-t` with `D=4s`.

The divisor-pair equation is `xy=2^(2e)-1`, `x+y=2^(e+1)+8es`, with `z=4es` and `2s=er+t`. Splitting `x=XY` across `c-1,c+1` yields positive even gaps `B-X=2g_-`, `A-Y=2g_+` and
`Yg_- - Xg_+ = 1`, `g_-g_+=2es`.
For `U=Yg_-`, `W=Xg_+`, we have `U-W=1`, `UW=2es x`, and `v=U+W+4es`.

The two source conditions allocate the coprime moduli `e` and `2s` to opposite cross-products. Thus there are coprime positive `m,n`, `mn=x`, with:
- `t=+1: 2s*m - e*n = 1`;
- `t=-1: e*m - 2s*n = 1`.

Using `2s=er+t`, this gives the exact factorization
`x=(1+e*k)(r+(er+t)*k)`, `k>=0`; both coprime factors divide `2^(2e)-1`. Lean declarations `source_sign_allocation`, `source_D_allocation`, `plus_param`, and `minus_param` formalize the algebraic steps conditional on the divisor split.

Finite regression: e<=20 has 8 z-side candidates, 7 after the v congruence, and 5 satisfying both source conditions; all five have k=0. Optional SymPy divisor enumeration through odd e<=60 also found no k>=1, but this is finite evidence only and not CI-checked.

Could you independently audit the full source-to-divisor-pair equivalence (especially sufficiency of both divisibilities) and try to prove or disprove k>=1? The remaining open condition is simultaneous divisibility of both factors into `2^(2e)-1` plus the divisor-pair sum. The detailed proof and scripts are in:
- `problems/consecutive-prime-block-determinants/im-results/mersenne-divisor-pair-agent14.md`
- `problems/consecutive-prime-block-determinants/results/crossed-factorization-k-parameterization.md`
- `problems/consecutive-prime-block-determinants/sims/DivisorPair14.lean`
- `problems/consecutive-prime-block-determinants/sims/check_divisor_pair14.py`

Please treat the finite k=0 pattern as experimental only; I have no proof excluding k>=1.