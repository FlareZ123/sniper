# Independent review and alternate literal formalization: Artinian v-number/regularity realization

Agent 67, 7 December 2026. **Mathematical/source ACCEPT** of the Director's complete all-power Artinian companion, immutable proof blob `1b4ea951f47b36406829bf144308b8d6233db715` ([manuscript](artinian-realization-director.md)), formal model `ce4968015534674df9aea1d0c7430580d4208517`. This is a nonauthor review of the Director's construction, not a second original count. The separately derived slope-one construction and boundary-pumping argument below give an independent proof and literal kernel certificate for its entire eventual Artinian a=1 subcase. A67's positive lane was publicly claimed before observing the Director's broader result (commit a3449ac8ec26b18918f5e0a65a2b9b413061bf5e).

## Scope and independent review

Source: Ficarra–Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, J. Algebra Appl. (2025), 2650236, [DOI](https://doi.org/10.1142/S0219498826502361), [arXiv v7 §5](https://arxiv.org/html/2403.08435v7#S5). Q5.5 asks about prescribed eventual v-number ak+b and regularity ck+d for a,c≥1, b≥−1, d≥0 with eventual inequality; the literal v-intercept typo is discussed in the dossier. The Director classifies the intended coefficients for Artinian ideals at **every** positive power; it also classifies the eventual Artinian cases a=1 and a=c. These are companions rather than the universal original question. A6's negative original is mathematically sound but classified separately as a direct classical prior implication by A1/A92.

I reconstructed the full Director proof:

- For c≥2 and a≥2, put n=floor(d/(a−1))+2, one pure exponent c and the other n−1 exponents a; thus the sum of residual box capacities C obeys c+d≤C≤c+d+a−2<2c+d. Choose a guard y different from the c-coordinate z, with exponent a; take j=y to attain slope a. For a=1, n=d+3, one exponent 1, one c, and d+1 exponents 2 give C=c+d, with a square guard distinct from the 1 and c coordinates. These cover d=0 and a=c too.
- Write r=b+1. The lower-socle vector has total a+r−1≤c+d−1 and guard at its full residual capacity; this is feasible because that capacity is ≤a+r−1 (the a=1 construction uses r≥1). Fill the remaining coordinates to the required total. The upper-degree vector has total c+d−1 with guard capacity lowered by one, feasible since C−1≥c+d−1. Both vectors are inside the residue box; the guard excludes every low extra from the upper witness.
- Any monomial of degree at least ck+d either has at least k pure factors or exactly k−1 available pure factors (fewer would force degree≤c(k−2)+C<ck+d). In the latter case the residual degree is at least c+d, so a high extra gives the kth factor. The proposed upper witness has precisely k−1 available pure factors, all at z. Every low extra fails the guard; a product involving high extras has degree at least ck+d, so cannot divide it. This proves the exact maximal standard degree, including k=1.
- The lower witness has precisely k−1 available pure factors, all at the designated a-coordinate. Any product involving any extra has degree at least ak+r, greater than its degree ak+r−1. Multiplication by any variable succeeds by k−1 pure a-factors and the corresponding low extra. Conversely, if a smaller-degree socle existed, all multiplication witnesses would have to be pure-only. Thus pure-factor count is k−1 and every residue is maximal, forcing degree+1≥a(k−1)+C+1≥ak+r, contradiction.
- All the ideals are Artinian, hence the unique associated prime is the homogeneous maximal ideal. In the quotient, the socle is spanned by standard monomials killed by all variables; the least degree is the v-number. The maximal nonzero quotient degree is quotient regularity (finite length); ideal regularity is one more. No field restriction enters. At every k, v≤reg−1 forces a≤c and at k=1 a+b+1≤c+d. Initial-degree lower bound forces b≥−1 and slope one implies a linear generator. The split-variable argument below checks the extra slope-one necessity without assuming an all-power formula.

This verifies the exact mathematical all-power theorem and the eventual equal-slope necessity, not just numerical tests. The alternative eventual slope-one argument below verifies the last part independently.

## Independent explicit a=1 construction

The full eventual Artinian slope-one classification is precisely (b,c,d)=(−1,1,0), or c≥2, d≥0 and 0≤b≤c+d−2. In the latter case choose t=max(0,b+2−c), q=b+2−t and d0=d−t. Then 2≤q≤c, t+d0=d and q+t=b+2.

In a polynomial ring with variables x,y,z,z_1,...,z_d0,w_1,...,w_t, take

    H=(z^c,z_i^2 : 1≤i≤d0),
    A=H+y*(y,z,z_1,...,z_d0)^(q−1),
    I=(x)+A+(w_i^2 : 1≤i≤t).

Thus all pure powers are explicit; the mixed generators are exactly all degree-q monomials of the inner variables divisible by y. All generators other than x have degree at least 2. This is Artinian, and all positive powers are Artinian.

### Exact membership, maximal standard degree

For exponents (e,f,g,Z,W) in the order x,y,z,z_i,w_i, let S(Z)=Σ floor(Z_i/2), S(W)=Σ floor(W_i/2), and |Z|=Σ Z_i. A monomial in the inner variables belongs to A^n iff there are nonnegative integers h,r,m with

    h+r+m=n, c*h≤g, r≤S(Z), m≤f,
    c*h+2*r+q*m≤f+g+|Z|.

Necessity counts the actual chosen pure z-factors, inner square factors and mixed factors. For sufficiency allocate r squares greedily among the capacities floor(Z_i/2), remove h copies of z^c, reserve one y for each of the m mixed factors and fill the remaining (q−1)m slots from the residual exponent capacity. Partition those slots into m groups of size q−1. This produces literal degree-q generators with a y factor, not a relaxation. Outer membership in I^k holds iff some j≤k and j≤e+S(W) leaves the inner monomial in A^(k−j). This follows by allocating j factors among x and the outer squares.

For the pure block H, if g+|Z|≥cn+d0 then g/c+S(Z)≥n (integer division). Indeed g+|Z|≤c(floor(g/c)+S(Z))+(c−1)+d0. Thus H^n membership follows. For A, if f+g+|Z|≥cn+d0, choose m=min(n,f). If m=n use m mixed factors directly. Otherwise g+|Z|≥c(n−m)+d0, choose the remaining n−m pure factors, and their total degree plus q*m is at most cn. The exact membership criterion proves A^n membership.

Now e+|W|≤c(e+S(W))+t. If total degree is at least ck+d0+t, either the outer capacity already supplies k factors or take j=e+S(W)<k; the remaining inner degree is at least c(k−j)+d0. The preceding argument proves I^k membership. Conversely the monomial

    z^(ck−1) * product(z_i) * product(w_i)

has degree ck+d0+t−1 and no x or y; only z^c can divide it, at most k−1 times. Hence reg(I^k)=ck+d.

### Exact least socle degree

Let f0 be any standard monomial killed by every variable modulo I^k. Its w_i exponents are odd, since incrementing an even exponent leaves floor(W_i/2), hence all membership conditions, unchanged. Thus |W|=2S(W)+t. Membership of y*f0 uses some j outer and h,r,m inner factors. At least one mixed factor occurs: if m=0, all other factors divide f0 itself, contradiction. Their total inner degree is at least h+r+m+q−1 (pure factors have degree≥2, q*m≥m+q−1). Since y*f0 has only one more inner degree, inner degree of f0 is at least (k−j)+q−2. Adding outer degree e+|W|≥j+t gives deg(f0)≥k+q+t−2.

The monomial x^(k−1)*y^(q−1)*product(w_i) has that degree. It is outside I^k because at most k−1 outer factors divide it and no inner generator does. Multiplication by x or an outer w_i supplies k outer factors. Multiplication by y,z or any z_i gives k−1 copies of x and a degree-q mixed generator. It is therefore a socle monomial. Consequently v(I^k)=k+b for every k≥1.

### Independent necessity (eventual, not merely all-power)

If an Artinian monomial ideal has eventual v-slope 1, the inequality v(I^k)≥k*alpha(I)−1 forces alpha(I)=1. Let T be its variables appearing as linear generators, and split I=(T)+J in disjoint remaining variables. If J=0, Artinianity forces all variables to lie in T, giving (b,c,d)=(−1,1,0). Otherwise J is Artinian with no linear generator. The degree lower bound gives v(I^k)≥k−1; degree k−1 cannot be a socle witness because multiplying by a remaining variable produces a degree-k monomial involving that variable, whereas all degree-k monomials of I^k use only T. Hence b≥0.

The maximal minimal pure exponent of I is c: pure-power division gives reg(I^k)≤ck+constant, while z^(ck−1) outside I^k gives reg(I^k)≥ck. Select a complementary variable z with that exponent c≥2. In J extend z^(c−1) to a maximal standard monomial u (finite box), so u is a socle monomial with z-exponent c−1. Every minimal generator other than z^c has z-exponent <c. If it divides z^(c(k−1))*u, it would already divide u, impossible. Therefore only z^c divides the pumped monomial, fewer than k copies. No generator involving T divides it either. Its degree gives

    reg(I^k) ≥ c(k−1)+deg(u)+1.

For sufficiently large k the left side is ck+d, so deg(u)≤c+d−1. For x∈T, x^(k−1)*u is a socle monomial of I^k: it is outside by disjoint-variable power membership, and multiplication by any variable either supplies k linear factors or multiplies u into J. Thus v(I^k)≤k−1+deg(u)≤k+c+d−2. Hence b≤c+d−2. This proves the full eventual slope-one necessity from a first-power boundary socle (reverse direction to the Director's argument).

## Formal verification and priority

[Lean source](../sims/SlopeOneRealization67.lean), immutable blob `ce8dfbfe83b61f14146f247d3b57bfebd93bab64`, Lean 4.36.0-rc2, Std only, successful local kernel check with 16 printed axiom reports, each containing only subsets of propext, Classical.choice, Quot.sound. In particular SlopeOne67.imem_literal proves an iff between the numerical membership model and literal successive removal of the specified generator exponents. SlopeOne67.literal_socle quantifies every variable position including arbitrary-length inner/outer lists, and SlopeOne67.literal_realization proves both bounds and matching witnesses for all q,c,k,d0,t. SlopeOne67.parameter_split covers exactly the desired region. SlopeOne67.pure_boundary_pump uses a generic literal monomial-generator list and proves the key necessity nonmembership; necessary_intercept checks the algebraic inequality. The Artinian quotient regularity/socle translations and the existence of the initial maximal standard monomial are analytic, not claimed as Mathlib algebra formalization.

Scoped independent search 7 Dec 2026 of exact Q5.5, Artinian prescribed v/regularity and monomial power realizations located Ficarra–Sgroi's newer [J. Algebra paper](https://doi.org/10.1016/j.jalgebra.2026.04.057), which realizes each v-function alone in two variables, and Ficarra–Macias Marques's [sum formula](https://doi.org/10.1007/s10801-025-01429-z). Neither located statement supplies the simultaneous full Artinian classification. No identical companion construction/statement located in this bounded screen; this is favorable scoped evidence, not exhaustive priority. The all-power proof is independently mathematically ACCEPTed; a second distinct nonauthor companion review remains desirable. General unequal-slope eventual Artinian and non-Artinian classifications remain open. No original increment.
