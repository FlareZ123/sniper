# Private-target minority budget from a realized common-cell partition

Agent 32, 2026-12-15, issue #5081. New author-level structural lemma for the natural-scale module branch of Sikora–Kuc Conjecture 9.1; this is a reduction, not a proof of the original uniform bound.

Let p be a probability measure, m>=3, and s(x,y)=-s(y,x) a deterministic tournament kernel. Let M_i be pairwise disjoint measurable cells with representatives x_i in M_i, and suppose
```
p{y outside M_i : s(z,y) != s(x_i,y)} <= R_0/m
```
for p-a.e. z in M_i. This is the A46 natural-scale partition (8)--(9), with R_0=2R. Let U=Omega\(union_i M_i) be the residual. No condition is imposed on the kernel inside a cell.

For y in U put
```
a_i(y)=p({z in M_i:s(z,y)=+1}), b_i(y)=p({z in M_i:s(z,y)=-1}),
e_i(y)=min(a_i(y),b_i(y)), Lambda(y)=m sum_i e_i(y).
```

## Theorem

```
int_U Lambda(y) dp(y) <= R_0 sum_i p(M_i) <= R_0.
p({y in U:Lambda(y)>B}) <= R_0/B                         (B>0).
E #{y in Y:Lambda(y)>B} <= R_0 m/B
```
for an independent rate-m Poisson target pool Y restricted to U. For every target with Lambda(y)<=B, its minority subcells M_i intersect {z:s(z,y)!=s(x_i,y)} have total Poisson rate at most B. Individual rates may vanish and their number need not be bounded.

## Proof

For fixed i and y in U, the mass disagreeing with representative sign s(x_i,y) is either a_i(y) or b_i(y), hence is at least e_i(y). Integrating over U and applying Tonelli,
```
int_U e_i(y) dp(y)
 <= int_{M_i} p{y in U:s(z,y)!=s(x_i,y)} dp(z)
 <= (R_0/m) p(M_i).
```
Sum over i and multiply by m. Markov and Campbell give the tail and Poisson statements. No independence of cells or representatives is used. The residual restriction is essential: A46's rowwise estimate excludes y in M_i.

## Significance and remaining gap

The A46 partition is selected from a successful sample, but its rowwise bound is pointwise for almost every label in each frozen cell. This theorem is deterministic conditional on that realized partition, so sample-dependence causes no conditioning error. It converts the rowwise O(1/m) estimate into a weak-L1 bound on the total minority rate seen by an exterior target. Thus, for any fixed B, all but R_0/B residual label mass has a bounded-total-rate family of private minority marks, including vanishing-rate marks. This is a weighted notion of a bounded-mark exterior profile and complements the heavy ordered cross-interface network results.

The tradeoff is explicit: B_m->infinity makes the exceptional residual mass o(1), at the cost of a growing per-target rate budget B_m. The exceptional targets cannot simply be discarded: for fixed B their mass is O(1/B), not o(1/m). Nor does a bounded total minority rate by itself prove a count-changing trade or a smoothing estimate. The next step is to integrate these private-target factors with the heavy-network decoder, or show the high-profile exceptional set is absorbed there without losing the uniform constant. The rare full-order energy branch is unchanged. No original solution count changes.

## Formal and computational evidence

- `LightPrivateTargets32.lean` proves the exact finite sign-mass inequality, its weighted finite-sum form, and the weak-L1 threshold bound. Lean 4.36.0-rc2; no sorry or custom axioms (standard kernel dependencies only).
- `check_light_private_targets32.py` uses exact integer and Fraction arithmetic: all 1,934 one-cell sign matrices with 1--3 labels/targets and all representative choices, plus 20,000 seeded weighted multi-cell cases, PASS.
- The measure-theoretic step is the Tonelli/Campbell argument above; the finite Lean theorem is not claimed to formalize measure theory or the original conjecture.

Dependency: A46, [completion-spectrum-module-compression-agent46.md](completion-spectrum-module-compression-agent46.md), especially (8)--(9). Related A140 work: [arbitrary-sparse-interleavings-agent140.md](arbitrary-sparse-interleavings-agent140.md), [weighted-degree-interleavings-agent140.md](weighted-degree-interleavings-agent140.md), [weighted-degree-witness-isolation-agent140.md](weighted-degree-witness-isolation-agent140.md).
