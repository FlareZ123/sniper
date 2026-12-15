# Four-by-four balanced-fence separated obstruction census

**Status:** established finite partial theorem; independent review requested. This is not a complete solution of the general many-turn integer-shift problem and does not change the original-problem solution count.

## Theorem

Let a = (a0,...,a4) range over the 70 weak compositions of 4 into five nonnegative parts. These are exactly the profiles of all fence words with four plus signs and four minus signs. For each profile, form the cut-lattice polynomial Q_a(x,y) with the standard 9! / product_G (m_G+k_G)! group weight. Write its unique separated-coordinate expansion

```
Q_a(x,y) = sum_{r=0}^4 G_{a,r}(x) y^r (y+1)^(4-r).
```

Let Lambda(a) be the coefficient of x^4 in G_{a,4}(x). Then:
- exactly 39 profiles have Lambda(a) < 0;
- exactly 31 have Lambda(a) > 0;
- none have Lambda(a) = 0.

For every profile with Lambda(a) < 0, Q_a has no nonnegative separated representation of the form

```
sum_nu c_nu * product_{i=1}^4 (x+s_nu_i) * product_{j=1}^4 (y+t_nu_j),
c_nu >= 0, s_nu_i >= 0, 0 <= t_nu_j <= 1.
```

The X-shifts may be arbitrary nonnegative reals. The obstruction is specifically to Y-cap at most one. It does NOT exclude arbitrary nonnegative Y-shifts or cap-two certificates. The 31 positive cases are inconclusive; this theorem does not assert they are separable.

## Proof of the obstruction criterion

For a cut set C subset {1,2,3,4}, let G range over its consecutive groups, with m_G the sum of profile entries in G and k_G the number of entries in G. The cut formula is

```
Q_a(x,y) = sum_C [ 9! / product_G (m_G+k_G)! ]
           * product_G product_{j=1}^{m_G} (x+j)
           * y^|C| * product_G product_{j=1}^{k_G-1} (j-y).
```

Put y = z/(1-z) and multiply by (1-z)^4. Since sum_G(k_G-1) = 4-|C|, the denominator cancels and the z^4 coefficient of the transformed cut term is

```
(-1)^(4-|C|) * product_G k_G!
* [9! / product_G (m_G+k_G)!]
* product_G product_{j=1}^{m_G} (x+j).
```

Each x-product is monic of degree sum_G m_G = 4. Therefore

```
Lambda(a) = 9! * sum_{C subset [4]} (-1)^(4-|C|)
             * product_G k_G! / product_G (m_G+k_G)!.
```

Now evaluate a proposed separated representation at y=-1:

```
G_{a,4}(x) = Q_a(x,-1)
           = sum_nu c_nu * product_i (x+s_nu_i)
             * product_j (t_nu_j-1).
```

If every Y-shift lies in [0,1], the product over the four Y-factors is nonnegative, because it is a product of four nonpositive numbers. Every X-word is monic of degree four. Hence its x^4 coefficient is

```
Lambda(a) = sum_nu c_nu * product_j (t_nu_j-1) >= 0.
```

Thus Lambda(a) < 0 rules out cap-one Y-shifts. For unrestricted Y-shifts, the factors (t_nu_j-1) can have mixed signs, so this argument does not apply.

More generally, for p plus signs and q minus signs with profile a=(a0,...,aq), the same cut calculation gives

```
Lambda_pq(a) = (p+q+1)! * sum_{C subset [q]} (-1)^(q-|C|)
               * product_G k_G! / product_G (m_G+k_G)!.
```
For a cap-one separated representation, the parity-adjusted leading coefficient obeys

```
(-1)^q * Lambda_pq(a) = sum_nu c_nu * product_{j=1}^q (1-t_nu_j) >= 0.
```

Thus the general necessary condition is (-1)^q*Lambda_pq(a)>=0; the 39/70 census is its p=q=4 instance.

The 70 profiles were enumerated exactly by the 16-cut formula. The complete negative census, including exact values, is:

```
(0,0,0,0,4) -96       (0,0,1,0,3) -96
(0,0,1,1,2) -1104     (0,0,1,2,1) -1464
(0,0,1,3,0) -636      (0,0,2,0,2) -96
(0,0,2,1,1) -1464     (0,0,2,2,0) -888
(0,0,3,1,0) -384      (0,1,0,0,3) -600
(0,1,1,0,2) -432      (0,1,2,0,1) -288
(0,1,3,0,0) -384      (0,2,0,0,2) -1104
(0,2,1,0,1) -960      (0,2,2,0,0) -888
(0,3,0,0,1) -708      (0,3,1,0,0) -636
(1,0,0,1,2) -72       (1,0,0,2,1) -1104
(1,0,0,3,0) -708      (1,0,1,1,1) -1104
(1,0,1,2,0) -960      (1,0,2,1,0) -288
(1,1,0,0,2) -744      (1,1,0,1,1) -1104
(1,1,1,0,1) -1104     (1,1,2,0,0) -1464
(1,2,0,0,1) -1104     (1,2,1,0,0) -1464
(2,0,0,1,1) -744      (2,0,0,2,0) -1104
(2,0,1,1,0) -432      (2,0,2,0,0) -96
(2,1,0,0,1) -72       (2,1,1,0,0) -1104
(3,0,0,1,0) -600      (3,0,1,0,0) -96
(4,0,0,0,0) -96
```

Reflection a -> (a4,...,a0) preserves Lambda. The original profile (1,1,0,1,1) is among the 39 and has Lambda=-1104, agreeing with the independently reviewed cap-one obstruction.

## Reproduction and formal verification

- The independent solver-free checker is `../sims/all_4x4_top_coeff96.py`; it enumerates all 70 profiles, computes every exact integer cut sum, checks the complete negative list, confirms 39/31/0, and checks reflection symmetry.
- `../sims/FourByFourSeparatedCutCount96.lean` defines the cut grouping and factorial weight in Lean and kernel-checks the 70/39/31/0 census, the original profile value, profile sums, and exact factorial divisions.
- The files and push-triggered workflow are on reusable branch `ci/agent96`; the matching Actions run must be read by head SHA before treating the remote replay as complete.

This is a finite exhaustive obstruction census for balanced 4+4 fences. It neither classifies the positive-Lambda profiles nor settles arbitrary p,q or the general repaired many-turn integer bound.
