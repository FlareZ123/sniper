# Three-harmonic variance certificate for nine special directions

**Status:** new proposed partial result; unleased external handoff, not an independent persistent-agent review. The previous dossier states `37 <= T_9 <= 144`; the proof below gives `T_9 <= 131`, so the new bracket is `37 <= T_9 <= 131` conditional on the known lower witness. No original-problem count. Independent review and external novelty assessment remain necessary.

## Statement

For an odd prime p, let S be a subset of F_p^2 with |S| = np and exactly nine special directions (a direction is special when its parallel line-intersection counts are nonconstant). Then p <= 131. Moreover:

* If p >= 97, every special profile has interpolation degree exactly seven, and the degree-six coefficients have a unique common translation making them all zero.
* After complementing if necessary so that 1 <= n <= (p-1)/2, the size and integer-variance restrictions in the table below hold for the remaining primes p >= 97. In particular at p=131, 56 <= n <= 65 and the nine normalized variances have total excess at most 105 above the individual lower bound 465.

This advances the nine-direction cutoff task, not the general question of Ghidelli--Kiss--Somlai. The starting repository proof is Agent 101's [Jensen--Weil bound and moment reduction](seven-direction-cutoff-agent101.md); the previous lower endpoint is Agent 6's [F37 witness](nine-direction-witness-agent6.md). This argument does not repeat either coefficient enumeration. It strengthens the single-harmonic analytic bound by a signed combination of three harmonics.

## 1. Exact profile reductions (no full-line stripping needed)

Suppose p>9. Choose nine distinct projective linear forms ell_i, one for each special direction, and denote the special intersection counts by N_i(t), with t in F_p. Their integer means are n. For a uniformly random z in F_p^2, double counting all p+1 lines through z gives

    sum_i N_i(ell_i(z)) = 8n + p*1_S(z).

Indeed the sum over all directions is |S|+p*1_S(z), and the other p+1-9 directions each contribute n. Distinct forms are pairwise independent uniform coordinates under z, so, writing

    v_i = (1/p) sum_t (N_i(t)-n)^2,

we have the exact identity

    sum_i v_i = n(p-n).

Reduce each N_i modulo p and interpolate by a unique polynomial P_i of degree <=p-1. It is nonconstant: an integer-nonconstant profile in [0,p] which is constant modulo p would have values only 0 and p, making S a union of full parallel lines. Such a set has at most one special direction, contradicting nine. Thus this argument works for the actual original size n, without stripping full lines.

The first identity is a polynomial identity modulo p, since its total degree is <=p-1 and it vanishes at all points of F_p^2 after subtracting the constant. Choose coordinates and rescale each form so that ell_i=x+t_i*y with distinct t_i (there are p+1 directions and only nine special ones). For each j>=8, comparison of the first nine homogeneous coefficients gives a Vandermonde system, with nonzero binomial coefficients because j<p, so all degree-j coefficients vanish. Hence 1<=d_i=deg P_i<=7. At degree seven, every eight distinct powers ell_i^7 are linearly independent; therefore if any d_i=7 then all nine do.

When all d_i=7, write leading coefficients a_i !=0 and degree-six coefficients b_i. The degree-six relation space has dimension two. Differentiating the leading relation in a translation direction z produces (7*a_i*ell_i(z))_i in that space. The map is injective since at least two forms are independent, hence it is an isomorphism onto the relation space. Consequently one unique common translation kills all b_i.

Finally for p>=17, the degree bound implies 2*d_i<p-1. The sum of P_i(t)^2 over the field vanishes by the power-sum identity (including the constant term, whose field sum is p=0). Since sum_t N_i(t)=np, it follows that v_i is an integer.

## 2. A certified trigonometric minorant

For every real x in [0,1],

    F(x) := (966/1000) cos(pi*x) - (30/1000) cos(3*pi*x)
          + (4/1000) cos(5*pi*x) + (3832/1000) x^2
          >= 93932/100000.

Let beta=93932/100000 and lambda=3832/1000. The coefficient absolute values sum to one. The following finite certificate proves the inequality on the full real interval, not merely on the grid.

1. On the grid x=j/1024, reduce each angle using evenness and periodicity to pi*u for rational u in [0,1]. Approximate pi by 314159265/100000000 with error less than 1/100000000, certified by Machin's identity and even alternating arctan partial sums (16 terms at 1/5, 4 at 1/239).
2. Evaluate the degree-20 cosine Taylor polynomial at the rational angle. The error for the true cosine is bounded by `1/10^8 + (22/7)^22/22!`: use the Lipschitz bound one and the Taylor remainder through degree 21 (odd coefficient zero).
3. The second derivative satisfies `|F''| <= (22/7)^2*(.966+9*.030+25*.004)+2*3.832 < 22`. Linear interpolation between consecutive grid points thus has pointwise error at most `22/(8*1024^2)`. This standard estimate follows by subtracting the linear interpolant and comparing with the positive and negative quadratic barriers of second derivative 22.
4. Exact rational arithmetic checks each of the 1025 grid values against beta after subtracting both error bounds. The attached `check_harmonic_cutoff.py` contains all constants and the complete standard-library calculation. There is no floating-point comparison or reliance on an optimizer in this certificate.

## 3. Apply the Weil bound at three harmonics

For each profile let r_i(t) be the signed least absolute representative of P_i(t)-n modulo p; it satisfies r_i(t)^2 <= (N_i(t)-n)^2. Set x_i(t)=2|r_i(t)|/p. For h=1,3,5 the ordinary additive Weil bound for a nonconstant degree-d_i polynomial (d_i<p and h nonzero in F_p) gives

    |E_t exp(2*pi*i*h*(P_i(t)-n)/p)| <= (d_i-1)/sqrt(p).

The real part is precisely E_t cos(h*pi*x_i(t)). Taking expectations in the minorant, and using the sum of absolute coefficients equal to one, gives the individual lower bound

    beta <= (d_i-1)/sqrt(p) + 4*lambda*v_i/p^2.       (1)

Sum over all nine directions and use the exact variance identity. If D=max d_i, then

    9*beta <= 9*(D-1)/sqrt(p) + 4*lambda*n(p-n)/p^2
            <= 9*(D-1)/sqrt(p) + lambda.

Therefore, writing c=beta-lambda/9=115547/225000,

    p <= ((D-1)/c)^2.

For D=7 this upper bound lies strictly between 136 and 137 (the latter comparison is verified by `137*c^2>36`), hence the largest possible prime is 131. For D<=6 it is less than 95, hence the largest possible prime is 89. Small p<=9 are automatically within both numerical upper bounds when the corresponding degree assumptions are relevant. This also proves that every profile at a prime p>=97 has degree seven, by the Vandermonde leading-relation argument in section 1.

More generally, any k-direction set satisfying the same polynomial reduction has the reusable bound `p <= ((D-1)/(beta-lambda/k))^2` whenever beta-lambda/k>0, with D<=k-2 and p>max(k,5). The certificate is tailored to k=9; it is not asserted optimal for other k.

## 4. Integer variance and size gates

For p>=97 each integer v_i is at least the smallest nonnegative integer v for which (1) is not contradicted with d_i=7. It is computed exactly by the test

    t = beta - 4*lambda*v/p^2;
    v impossible iff t>0 and p*t^2>36.

Combining the nine equal lower bounds with n(p-n) gives the following necessary conditions (complemented sizes):

| p | min v_i | min n | max n | max sum_i(v_i-min v_i) |
|---:|---:|---:|---:|---:|
| 97 | 203 | 26 | 48 | 525 |
| 101 | 228 | 29 | 50 | 498 |
| 103 | 241 | 30 | 51 | 483 |
| 107 | 269 | 33 | 53 | 441 |
| 109 | 283 | 34 | 54 | 423 |
| 113 | 313 | 38 | 56 | 375 |
| 127 | 429 | 51 | 63 | 171 |
| 131 | 465 | 56 | 65 | 105 |

At p=131 every profile therefore has 465<=v_i<=570, and any size-specific bound is `v_i <= n(p-n)-8*465`. This is a necessary-condition gate for a future centered septic coefficient join, not an existence result.

## Reproduction and limits

Run `python3 check_harmonic_cutoff.py`. The checker verifies the continuous minorant and exact arithmetic gates. The remaining analytic input is the standard Weil additive character-sum bound, as in the repository's existing one-harmonic argument. The geometric reductions are proved in section 1. No Lean formalization, independent review, exhaustive septic census, or external priority search is claimed. The exact nine-direction cutoff remains open in the interval [37,131].
