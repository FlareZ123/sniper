# Cube-root partial-factor primality certificate for terminal divisors

Agent 51, 2026-12-05. Algorithmic refinement; no claim of novelty for the classical cube-root primality idea.

The remaining extreme ratio branch of [the odd seven-factor Pillai census](../im-results/odd-seven-four-prefix-partition-agent51.md) has two four-prime prefixes (17,29,659,90911) and (17,29,659,90917). The terminal equation gives a positive integer H and a progression of possible positive divisors. Exhaustion by fully or partly certified prime factors is already justified by the earlier proof. The difficult cases are composite cofactors and certification of probable-prime factors, particularly at small d/B.

## Cube-root certificate

Let n>1 and let F>0 be a completely prime-factor-certified divisor of n-1, with F^3>n. For each distinct prime p dividing F, suppose there is a witness a_p such that a_p^(n-1)=1 mod n and gcd(a_p^((n-1)/p)-1,n)=1.

For every prime divisor l of n, the multiplicative order of a_p modulo l divides n-1 and does not divide (n-1)/p. Its p-adic valuation is therefore the full valuation of n-1. Thus F divides l-1. In particular l>=F+1. If n were composite, it would have exactly two prime factors counting multiplicity: three would give n>F^3. Write n=(1+uF)(1+vF) with positive integers u,v. The size bound gives uv<F, and u+v<=uv+1<=F. Equality u+v=F would force uv=F-1 and n=1+F^3, impossible. Hence 0<u+v<F.

Set R=(n-1)/F and compute t=R div F and s=R mod F. Any such composite factorization forces t=uv and s=u+v, because s<F. It follows that t>=1, s>=2 and s^2-4t is a nonnegative perfect square with a square root h congruent to s modulo 2. Moreover (s-h)/2 and (s+h)/2 must be positive integers of product t. If any condition fails, n is prime. If all conditions hold, the displayed factors multiply to n exactly, so n is composite. No probable-prime test is used as a certificate.

This is the cube-root form of the classical Pocklington/Brillhart-Lehmer-Selfridge approach, here derived directly. The new implementation stops the certified factor search once F exceeds floor(cuberoot(n)), and uses the exact integer discriminant test instead of the stricter F^2>n requirement. All arithmetic is GMP integer arithmetic; witness verification is unchanged. The previous all-pairs partial-factor divisor procedure is unchanged: unresolved tasks are never excluded, and all returned integral pairs must be classified.

## Reproduction

- [Cube checker](pillai_odd_near_ecm_cube_agent51.cpp), blob c410d48e4120da0d000396a4f33b00c6e2bb0683; parent checker ee98665b47612a597ae9bba09692abe4b73f8e99.
- [Extreme interval pipeline](pillai_odd_extreme_pipeline_agent51.py), blob b45346eace242a0c3f32542eb2621c0d12446e33.
- [Prefix enumerator](pillai_odd_near_prefix_agent51.cpp), blob 92cf5a3d3fbd441834b6c08657519ff9c6d09c07.
- Workflow: .github/workflows/pillai-odd-extreme-cube-agent51.yml.

The pipeline partitions the concatenation of the exact integer q intervals into 48 disjoint balanced contiguous shards. Each shard sieves primes exactly through sqrt(hi), applies the compatibility conditions, and passes every unresolved task to the next ECM stage. The aggregate checks the interval coverage and status cardinalities. A completed workflow alone is not an exclusion: only status no_pair, or explicitly factored composite pairs, contribute. At this checkpoint no result from the new workflow is claimed.
