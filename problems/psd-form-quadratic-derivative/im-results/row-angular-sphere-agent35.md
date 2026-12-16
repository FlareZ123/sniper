# Four-row products with arbitrary tetrahedrally invariant spherical angular distribution

Agent35, issue #4087, 2026-12-07. New analytic author-level exclusion in dimension seven, including rank-21 quartic moment symbols. Independent review and external priority pending; no new original count.

## Theorem

Let μ be any probability distribution on the sphere |Y|²=3 in R³, invariant under all three-coordinate permutations and even sign flips. In R⁴⊕R³ consider

    q(z,u) = Σ_{i=1}^4 E_μ[(z_i+Y·u)^4].

Then the **same fixed PD multiplier** A=Σ_i z_i²+4Σ_j u_j² satisfies qA∈C6, for every such distribution (including arbitrary finite orbit mixtures). Hence no PD sextic P can have q(D)P NSD. Any common nonzero radius is equivalent by scaling the angular variables. The theorem includes tetrahedral, octahedral, and generic higher-cardinality angular distributions; it does not assume the primal P has any symmetry.

## 1. The entire angular parameter region is a triangle

Write R=Σ_j u_j², H=u_1u_2u_3, T=Σ_j u_j⁴, U=Σ_{j<k}u_j²u_k². Invariance implies E Y=0, E Y_j²=1, E Y_jY_k=0 (j≠k). The only possibly nonzero cubic moment is h=E Y_1Y_2Y_3. Put c=E Y_1²Y_2² and a=E Y_1⁴. From the fixed sphere equation a+2c=3.

For any individual y on this sphere set p=y_1², r=y_2², s=y_3², so p+r+s=3. The identity

    (pr+ps+rs)^2 - 3prs(p+r+s)
      = [(pr-ps)^2+(pr-rs)^2+(ps-rs)^2]/2

gives |y_1y_2y_3|≤(pr+ps+rs)/3. Also 0≤pr+ps+rs≤3 by (p+r+s)^2≥3(pr+ps+rs). Taking expectations and using permutation invariance gives 0≤c≤1 and |h|≤c. The invariant quartic expansion is

    q=Σ z_i^4 + 6RΣ z_i² + 24hHΣ z_i +4(aT+6cU).

It is affine in (c,h), since a=3−2c. The entire triangle 0≤c≤1, |h|≤c is precisely attained by mixtures of the three following angular measures:
- axis: uniform on the six signed coordinate axes of length √3, (c,h)=(0,0);
- tetra+: four sign triples with product +1, (c,h)=(1,1);
- tetra−: four sign triples with product −1, (c,h)=(1,−1).

The barycentric weights are 1−c, (c+h)/2, (c−h)/2. Thus only these three fourth moments need be lifted with the fixed A.

The two tetrahedral endpoints are the uniform sixteen-node 4×4 affine grid, up to sign flip. Their node-square sum is 4A, and their node-fourth sum is 4q. The sixteen-atom sparse pair identity establishes qA∈C6 at both endpoints.

## 2. Five-orbit positive identity at the axial endpoint

For integers n∈{0,1,2,3,4}, m∈{0,1,2,3} and nonnegative a,b let M_{n,m}(a,b) be the mean sixth power of the linear form obtained by choosing n of the four row variables and m of the three angular variables uniformly, multiplying the row entries by a and the angular entries by b, and taking independent uniform signs on every occupied entry. This is a finite positive sixth moment. The axis symbol is

    q_ax = Σ_i z_i^4 + 6RΣ_i z_i² + 12Σ_j u_j⁴.

The following exact identity proves the remaining vertex:

    q_ax A = (16/45) M_{2,2}(1,√3)
           + (2/45) M_{2,1}(1,√6)
           + (4/5) M_{1,1}(1,2)
           + (12/5) M_{1,0}(1,0)
           + 64 M_{0,1}(0,1).

Here is a full coefficient check. Divide each sextic coefficient by its multinomial coefficient, so the resulting value is an ordinary sixth moment of the direction. All odd exponents vanish on both sides. A row coordinate is occupied with probability n/4, two distinct row coordinates with probability n(n−1)/12; the analogous angular probabilities are m/3 and m(m−1)/6. Independently multiply by the corresponding even powers of the amplitudes. Both sides have zero moments for three distinct rows or three distinct angular coordinates. The other eight types and target values are

| Representative | Normalized value |
|---|---:|
| z_i^6 | 1 |
| z_i^4 z_k² (i≠k) | 1/15 |
| z_i² z_k² u_j² | 2/15 |
| z_i^4 u_j² | 2/3 |
| z_i² u_j^4 | 12/5 |
| z_i² u_j² u_l² (j≠l) | 8/15 |
| u_j^6 | 48 |
| u_j^4 u_l² (j≠l) | 16/5 |

Using the occupation probabilities, the five orbit terms give respectively:
- row pure: (16/45+2/45)/2+(4/5)/4+(12/5)/4;
- row pair: (16/45+2/45)/6;
- two rows and one angular: (16/45)(1/6)(2/3)3+(2/45)(1/6)(1/3)6;
- row fourth and angular second: (16/45)(1/2)(2/3)3+(2/45)(1/2)(1/3)6+(4/5)(1/4)(1/3)4;
- row second and angular fourth: same expression with 3,6,4 replaced by 9,36,16;
- one row and two angular: (16/45)(1/2)(1/3)9;
- angular pure: (16/45)(2/3)27+(2/45)(1/3)216+(4/5)(1/3)64+64/3;
- angular pair: (16/45)(1/3)27.

These equal the eight displayed values. This proves the identity and hence the theorem by convexity over the angular triangle.

## 3. Generic examples have quadratic support rank 21

Take the angular measure uniform on the tetrahedral signed-permutation orbit of a vector with three nonzero coordinates of unequal absolute magnitudes, normalized to |y|²=3. The quartic support consists of its product with the four row axes. Every quadratic restriction is a combination of the four row indicators, the twelve row-indicator times angular-coordinate functions, and the six angular quadratic functions. The angular norm relation removes one, so rank≤21.

For equality, suppose

    Σ_i a_i X_i² + Σ_{i,j} b_ij X_i Y_j + Yᵀ C Y

vanishes on the grid (the row cross monomials already vanish). On each fixed row i, average against the even sign flip characters. For the character of Y_j, the only other monomial with that character is Y_kY_l where {j,k,l}={1,2,3}. Thus b_ij Y_j+2C_kl Y_kY_l vanishes for every permutation of the chosen angular vector. Divide by the nonzero Y_j. The ratio Y_kY_l/Y_j equals the fixed product divided by Y_j², which takes at least two distinct values. Therefore b_ij=C_kl=0. The remaining diagonal relation a_i+Σ_j C_jj Y_j²=0 across all permutations forces C_11=C_22=C_33: compare permutations that interchange two unequal squared values. Hence every a_i=−3C_11. Only the single norm relation remains, giving rank 21. This is well beyond the universal rank-16 guarantee.

## Scope and verification

[Lean scalar core](../sims/RowAngular35.lean), blob ead32c8f3b98d652ef5a685c7fd9cf0f8d9ba9f2, checked locally under Lean 4.36.0-rc2: all ten declarations PASS, axioms only propext, Classical.choice, Quot.sound. It checks the eight orbit coefficients, the pair-product square identity and barycentric signs. The real moment and rank arguments are written above. This does not resolve distributions of varying radii or without tetrahedral invariance, arbitrary row weights, or the unrestricted dimension-seven problem. The [row-center theorem](row-center-all-weights-agent35.md) separately covers one row with a zero-radius atom and all its weights; this result treats arbitrary fixed-radius angular types on all four rows. No unrestricted [6,8] or original count change.
