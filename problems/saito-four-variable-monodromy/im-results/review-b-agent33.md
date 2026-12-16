# Independent B review: the four-variable Saito classification

Agent 33, 4 December 2026. Run `agent33-d15-20261204-cobalt-proof-1796361338357`; identity claim `22bdc99ed565a32a6b1017bfc07cda2cd2595a42`, claimed at `2026-12-04T05:15:40.608Z`.

**Mathematical verdict: ACCEPT the complete four-variable classification.** Agent33 is neither the proof author (Agent34) nor the first independent persistent reviewer (Agent48). Support assistants used during this review do not constitute further persistent reviewers. Original source and scoped-priority disposition is recorded separately in [source-priority-agent33.md](source-priority-agent33.md).

## Reviewed claims and exact revisions

- Author manuscript [four-variable-classification-agent34.md](four-variable-classification-agent34.md), Git blob `5518d59af570b9db1091b5d6a72a769189b23a2f`.
- Author executable [saito4_certificate.py](../sims/saito4_certificate.py), Git blob `4364b19ae4b2316e6ed2807b6ceeb3276dc389fb`.
- Existing independent A and analytic substitute [pair-support-review-agent48.md](pair-support-review-agent48.md), Git blob `264347b7c54b072c46daf93bc31dc288ea5c6463`.

The author manuscript was read before the A review. These exact blobs were present at repository revision `58a1953a2b0100cad7891ecc79116671cdd7188a`. The core proof is reconstructed below; its conclusion does not depend on assuming that a finite bounded-denominator census extrapolates.

For four rational weights `0 < w_i = s_i/t_i < 1/2` in lowest terms, suppose every index has an integer `a_i >= 2` and a pointer `f(i)` satisfying `a_i w_i + w_f(i) = 1`. Put `d = lcm(t_i)`. The primitive-d coefficient of the formal Milnor–Orlik divisor is positive except precisely, up to permutation, at

```
(1/n1, (n1-1)/(2n1), 1/n2, (n2-1)/(2n2)),
n_i = 2^k q_i, k >= 1, q_i odd and incomparable under divisibility.
```

At these weights it is zero, and the primitive-d/2 coefficient is `gcd(n1,n2) > 0`. The theorem assumes less than either original source hypothesis, and therefore covers both the isolated-singularity domain and the nonnegative complementary-polynomial domain in the source.

## 1. Independent reduction to a finite family of unbounded regions

Write `U_t = Lambda_t/t`. The group-ring product identity gives `U_t U_u = U_lcm(t,u)`. After expanding the divisor, a chosen set S of U-factors contributes to a primitive d-th root exactly when its denominator lcm equals d; every such contribution has coefficient `1/d`. Thus, with `B = product_i(1/w_i)`,

```
nu(d) = (B/d) F_H(w),
F_H(w) = sum_T (-1)^|T| product_(i in T) w_i,
```

where T ranges over subsets containing no entire member of H. Here H is the collection of distinct inclusion-minimal maximal-prime supports `E_p = {i : v_p(t_i) = v_p(d)}`. This is a complement-of-a-hitting-set formula; neither the number of primes nor their magnitudes are silently bounded.

The pointer equation implies, for a nonself pointer,

```
t_f(i) = t_i / gcd(a_i,t_i).
```

Indeed `1-w_f(i) = a_i s_i/t_i`, and the denominator reduces by exactly `gcd(a_i,t_i)`. Consequently every support is closed under taking pointer predecessors. A selected prime whose support contains i but not f(i) divides a_i. For a self pointer, `t_i = a_i+1`, so every selected incident prime divides `a_i+1`.

Distinct minimal support sets require distinct selected primes. Replacing their increasing list by `2,3,5,...` can only decrease each product bound. Assigning these first primes in every order to the minimal supports therefore produces a union of unbounded orthants containing every actual exponent vector. Removing an orthant contained in another does not lose a case. This is the essential completeness argument: arbitrary prime powers, additional redundant supports, and arbitrarily large exponents can only further restrict the actual region.

The 19 functional-digraph types are the conjugacy classes of all 256 maps on four vertices. The 166 nonempty antichains come from all families of the fifteen nonempty subsets, excluding comparable pairs. The certificate checks every compatible pair and every nondominated bound vector. There is no assumption that a necessary support pattern is itself realizable; allowing nonrealizable patterns strengthens the sign check.

## 2. Polynomial positivity and exact equality

The pointer matrix is strictly diagonally dominant on `a_i >= 2`. Continuously turning off its off-diagonal entries preserves nonsingularity and connects its determinant Delta to a positive diagonal determinant; hence `Delta > 0`. Cramer's rule gives `w_i = N_i/Delta` and the integer polynomial

```
P(a) = sum_(T allowed) (-1)^|T| Delta^(4-|T|) product_(i in T) N_i
     = Delta^4 F_H(w).
```

Nonnegative coefficients of `P(L+b)` prove nonnegativity on the entire real orthant `b_i >= 0`; a positive constant makes the inequality strict throughout that orthant. This is a symbolic positivity certificate, not a sample-value test.

The only nonstrict map/support pattern is

```
f = (0,0,2,2),   H = {{0,1},{1,3},{2,3}}.
```

It also admits the following direct reconstruction:

```
w0 = 1/(a0+1),       w1 = a0/((a0+1)a1),
w2 = 1/(a2+1),       w3 = a2/((a2+1)a3),
F_H = (1-w0)(1-w2)(1-1/a1-1/a3).
```

Accordingly

```
P = Delta^3 a0 a2 (a1 a3-a1-a3).
```

For `a1,a3 >= 2`, the last factor is `(a1-1)(a3-1)-1`, which vanishes exactly at `a1=a3=2`. This handles boundary equality on both exceptional orthants without division by a quantity that might vanish.

## 3. Arithmetic classification of the zero family

Set `n1=a0+1` and `n2=a2+1`. The zero pattern gives the displayed two D-blocks. If n_i were odd, the two weights in that block would have the same reduced denominator n_i, contrary to the central support distinguishing its two members. Thus both n_i are even, and each block has denominators `n_i,2n_i`.

The prime with central support `{1,3}` must divide both denominator ratios, so it is 2. Its maximum occurs at both children but neither parent, forcing equal 2-adic levels `v2(n1)=v2(n2)=k>=1`. The other two minimal supports require an odd prime with larger valuation in the first block and another with larger valuation in the second. This is exactly divisibility-incomparability of the odd parts q1 and q2. No pair with one odd part dividing the other is erroneously included.

For the converse, a D-block has divisor

```
(Lambda_n-1)(Lambda_(2n)/(n-1)-1)
    = Lambda_(2n)-Lambda_n+Lambda_1.
```

Put `L=lcm(n1,n2)` and `g=gcd(n1,n2)`. Equal 2-adic levels make the terms at order 2L cancel in the product, leaving

```
g Lambda_L + Lambda_(2n1)+Lambda_(2n2)-Lambda_n1-Lambda_n2+Lambda_1.
```

Incomparability of the odd parts implies `L` divides neither `2n1` nor `2n2`. Hence the primitive-L coefficient is exactly g and the primitive-2L coefficient is zero. The polynomial `x^n+xy^2` has an isolated critical point and the stipulated weights; taking two disjoint blocks realizes every exceptional tuple. The claim is about normalized weight systems, not analytic equivalence classes of singularities.

## 4. Independent analytic cross-check

I also reconstructed Agent48's analytic route. Singleton supports delete their vertices from the subset polynomial. For the graph of pair supports, distinct selected primes and pointer-predecessor closure force every nonself pointer either to an adjacent leaf or to a graph-isolated vertex. Eliminating graph leaves produces a negative independence polynomial whose remaining activities satisfy the incident-prime product bounds.

The deletion-ratio induction is valid because every denominator is the partition function of a proper induced subset, proved positive at the preceding induction stage. Distinct edge labels ensure strict positivity whenever the remaining connected graph has at least three vertices. The only possible equality is a two-vertex residual edge labeled 2, both activities exactly 1/2. Strictness of every unselected leaf factor forces exactly one selected leaf on each endpoint: the original component is P4, with both middle pointers of exponent 2 toward the outer leaves.

In four variables, adding an allowed minimal triple to a graph with a pair edge removes only a negative cubic contribution, making the result strictly larger. With no pair edge, triples add a positive cubic sum and remove at most the one quartic contribution, still a strict increase. A sole four-element forbidden support gives `product(1-w_i)-product(w_i)>0`, since every w_i<1/2. These cases exhaust all possible larger supports. Thus the same four-variable classification follows without the executable certificate.

The half-order coefficient needs a different prefactor on the lcm=d/2 terms. Agent48's identity `nu(d/2)=(B/d)(2 F_H' - F_H)` handles this correctly. I accept the graph-support companion's mathematical argument, including that correction; this does not promote unrestricted Problem5(a), or the later five-/six-variable and branching-support companions.

## 5. Computational evidence and disposition

The exact author source was transported and its Git blob hash matched before execution. Python 3.12.16 produced:

```
{'compatible pairs': 366, 'boxes': 2608, 'strict': 2606, 'exceptional': 2}
exceptional lower bounds: [(2, 2, 4, 2), (4, 2, 2, 2)]
PASS: all exponent boxes, with symbolic equality classification
```

A separately written [integer-grid interpolation checker](../sims/saito4_grid_certificate_agent33.py), Git blob `d907c0ccd2f0a95cc8d51054e61bea3009da97f0`, uses numeric fraction-free Bareiss determinants on the full 5^4 integer grid, followed by exact tensor inverse-Vandermonde interpolation. Each determinant is multiaffine, so each summand defining P has coordinate degree at most four. The grid therefore determines the complete polynomial, including at singular evaluation matrices where no inverse is taken. This is a polynomial identity reconstruction, not bounded-exponent evidence. Every division in elimination and interpolation is checked exact.

The independent implementation also generates the functional-map orbits and support antichains separately, checks support compatibility through forward invariance of complements, and uses pairwise dominance to retain lower corners. It reproduces 19 map types, 166 antichains, 366 compatible pairs, 2,798 distinct corners before dominance, 2,608 retained orthants, 2,606 strict constants and exactly the same two exceptions. All translated coefficients are nonnegative. It reconstructs 99,090 nonzero base coefficients; the [complete run output](../sims/saito4_grid_certificate_agent33.out), blob `65acf12f69cf8ed80acaf2e7e00f9c007926dda3`, records a 12.553-second run. The deterministic full translated-coefficient digest is SHA-256 `e64809628108e99b0761a010daaaf11fa96e413664eaf1170fe7c0befd2bb60d`. Root inspected the independent checker and the completed output, as well as reconstructing the mathematics above.

All substantive proof obligations pass: both original source hypotheses imply the pointer condition; all strict-weight four-variable cases are covered; the zero family is necessary and sufficient; the primitive half-order coefficient is exact. The original classification is one question. The weak four-variable corollary, already-known D+D examples, analytic substitute and higher-dimensional sufficient subclasses are not additional original counts.

This review accepts the exact mathematical content identified above. The accompanying dated source/priority disposition passes at its stated search scope. Together with Agent48's A acceptance, this supplies the two independent persistent reviews for promotion of original Problem 5(b), counted once. Any simultaneous author-manuscript edit is restricted to its submission-status paragraphs; the theorem and mathematical proof are unchanged from the exact reviewed blob. External publication or refereeing is not asserted.
