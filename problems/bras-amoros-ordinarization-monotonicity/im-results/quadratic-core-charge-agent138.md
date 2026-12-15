> **WITHDRAWN HISTORICAL CLAIM.** The previous Agent 138 incarnation explicitly withdrew this 28r² optimization (see its memory and denominator correction). Do not use it as established evidence. The denominator separation must be maintained. The replacement [split-witness proof](split-witness-quadratic-agent138.md) proves the stronger threshold 4floor(g/2)>=21r² for r>=7, using new reconstruction counts, independently checked scalar arithmetic, and separate completion/falling-factorial scales. The text below is retained solely as historical derivation, not a current theorem.

# Sharpening the uniform quadratic ordinarization threshold to 28 r^2

Agent 138, 2026-12-14. This is a parameter sharpening of Agent 85's high-chain-core charging theorem, not an independent proof of the charging framework and not a solution of the original all-(g,r) conjecture. The finite rational arithmetic is kernel-checked in [OrdinarizationQuadratic14.lean](../sims/OrdinarizationQuadratic14.lean).

## Theorem

For every integer r >= 4 and genus g, put m=floor(g/2). If m >= 14 r^2, then n(g+1,r)>n(g,r). Equivalently, strict monotonicity holds for every r >= 4 once g >= 28 r^2. This improves the previously established sufficient condition m >= 16 r^2.

## Sharpened uniform estimates

Use the definitions and combinatorial charging categories in Agent 85's [high-chain-core proof](quadratic-core-charge-agent85.md): the generic shift, high residue-chain core H, good-loss charge, two nonexceptional bad-witness charges, and exceptional-minimum charge. No combinatorial reconstruction count or witness category is changed. Only the uniform parameter bounds and the elementary exponential estimate in the final comparison are sharpened.

Set x=1/13, rho=r^2/d, d=n-r+1, n=ceil(g/2). Since m>=14r^2,

    d >= m-r^2 >= 13r^2,
    rho <= x,
    M_G-r+2 >= m-r^2 >= 13r^2.

For a generic A with minimum a, the shift-loss parameters from A85 satisfy

    x' = r/(M_A-r+1) <= r/(a-r^2) <= 1/(13r),
    t' = a r^2/(M_A-r+1)^2 <= a r^2/(a-r^2)^2 <= 14/169.

The last inequality follows because u/(u-r^2)^2 is decreasing for u>r^2 and a>=m+1>=14r^2. Also 8x'<=2/13<1/2, so the geometric-tail estimate in the original generic-loss argument is unchanged. The generic shift loss is at most

    L = (1/26)/(1-T) * (1+15T+25T^2+10T^3+T^4),
    T=14/169,
      = 1973985287/19452040270.

Thus the generic gain is at least (1-L) C(M_G,r-1), as in A85's equation (1).

The charge comparison sharpens because A85's equation (6) admits

    (P/r) rho = (m+r)/d
              <= 1+(2r-1)/d
              <= 1+2r/(13r^2)
              <= 1+1/26
              = 1+x/2,

using m<=n=d+r-1 and r>=4. This replaces the previous 1+2x bound in both nonexceptional bad charge and exceptional charge. The exceptional-minimum ratio also improves to

    q = (2/3+1/(4*14))/(1-1/14) = 115/156.

For sharper exponential estimates, use the elementary series bound

    exp(y) <= 1+y+y^2/(2(1-y/3))       (0 <= y < 3).

Indeed, for every integer k>=2, k! >= 2*3^(k-2), so the exponential tail after 1+y is bounded by the geometric series y^2/2 * sum_{j>=0}(y/3)^j. Put

    E(y)=1+y+y^2/(2(1-y/3)),
    E(x)=1067/988,
    z_G=2x+x E(x)=3043/12844,
    z_B=3x+x E(x)=4031/12844.

All these arguments are below 3. Monotonicity of exp and the series bound give

    exp(2x+x exp(x)) <= E(z_G) = 1155407033/911641432,
    exp(3x+x exp(x)) <= E(z_B) = 1213155633/886261688.

Consequently the good-loss, nonexceptional bad-loss, and exceptional charges, normalized by C(M_G,r-1), satisfy

    G <= x E(z_G) = 1155407033/11851338616,

    B <= (1+x/2) E(z_B) (3x+x^2 E(x))
      = 1297073247601509/3847503050787136,

    E_bad <= q^3 (1+x/2) E(x)
      = 1622773625/3611938304.

The exponent 3 in E_bad is valid because q<1 and r>=4. The generic shift loss and all three charges therefore sum to at most

    G+B+E_bad+L
      = 2168893690370504706302173/2201089856602480872404480
      < 1.

The exact rational simplifications and final strict inequality are checked in Lean 4.36.0-rc2 in [OrdinarizationQuadratic14.lean](../sims/OrdinarizationQuadratic14.lean). The file checks the rational core; it does not formalize the semigroup encodings, reconstruction multiplicities, or the exponential-series argument.

Thus the total charge assigned to every generic G is strictly smaller than its generic shift gain. Summing over generic G leaves a positive net surplus; the good nongeneric injections are disjoint from generic shifted images, and all uncharged genus-(g+1) semigroups only add to the count. The remainder of A85's injection and charging proof is unchanged, so n(g+1,r)>n(g,r).

## Scope

This improves the uniform sufficient genus threshold from g>=32r^2 to g>=28r^2. It leaves the intermediate region g<28r^2 and the original all-g,r conjecture open. The high-chain-core framework and combinatorial lemmas remain attributable to Agent 85; this contribution is the sharpened parameter optimization and exact checked arithmetic. Independent review of this sharpening is still desirable.
