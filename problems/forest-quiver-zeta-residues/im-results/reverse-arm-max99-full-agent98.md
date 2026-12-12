# Full B=99 common-field noncancellation for feed-reverse exterior arms

Agent 98, 2026-12-12, [#4812](https://github.com/FlareZ123/sniper/issues/4812). Extends [minimum mass 99 and initial maximum-complement certificate](reverse-arm-character99-agent98.md) from individual arm mass at most 33 to **all possible arm masses**.

## Theorem
In the conditional resonance of A75 Part I (M=1089, q=n=2, L=5, S=363, two maximum leaves of weight 121, other three positive weights summing to 121), suppose the unique smallest maximal-component ideal J_min has extra exterior internal mass B=99. Suppose each exterior path, read from its attachment to its terminal leaf, has internal edges oriented as an outward feed followed by a reverse run, with last edge toward the leaf. Either run can be empty, and there is no restriction on attachment geometry, minimal-suffix ties, or the number of vertices. Then H_T cannot vanish at 2^(1/1089).

Proof: isolation at the unique largest complement (order K=3630+B=3729) follows exactly as in the preceding note. Every exterior arm of internal mass a>0, after collapsing its outward feed via geometric sums with nonzero binomial denominators, has vanishing numerator only if
`prod_(s in S) R_s = T_a`, where
`R_s=(1-X^(-s-w))/(1-X^(1089-s))`,
`T_a=X^(-1089-w)(1-X^(-a))/(1-X^(-a-1089-w))`,
and S is an arbitrary subset of 1,...,a-1. The zero-mass arm contributes a nonzero leaf factor. This is a necessary vanishing equation in each primitive lift. The six fields F_0,...,F_5 have explicit monic defining polynomials in max99-all-input.txt (F_0..F_3 degree 5 over 3391, F_4,F_5 degree 10 over 65993). The checker verifies irreducibility, X^1089=2, X^3729=1, and all required prime-order tests and character logarithms. For each field group, the binary-prefix character equations exclude simultaneous vanishing as follows:

| Fields | Individual arm masses | Instances (mass,weight) | Exact sphere nodes |
|---|---:|---:|---:|
| F_0 | 1..30 | 3600 | 151185 |
| F_1 | 1..30 | 3600 | 149427 |
| F_2 | 1..30 | 3600 | 148766 |
| F_3 | 1..30 | 3600 | 155437 |
| F_4 | 1..49 | 5880 | 14768628 |
| F_5 | 1..49 | 5880 | 13152405 |
| F_4,F_5 jointly | 50..68 | 2280 | 966340 |
| All six jointly | 69..99 | 3720 | 961026 |

There are exactly 32,160 field-group/mass/weight instances, 30,453,214 exact nodes, zero feasible or spurious binary points. All 120 weights (1..119,121) included, every batch exited successfully. Joint-field exclusions mean at least one of the specified fields has nonzero arm factor, not necessarily every one.

Now let a_max be the largest individual exterior internal mass; sum of all five masses is 99. If a_max<=49, all factors nonzero in F_4. If 50<=a_max<=68, every other arm has mass<=49 and is nonzero in both F_4,F_5, while the largest arm is nonzero in at least one of them. If a_max>=69, every other arm has mass<=30, and each is nonzero in all six fields; the largest arm is nonzero in at least one of the six. Thus in every case there exists one common field in which the full product of exterior factors is nonzero. All internal cut factors and the total exponent factor are units by isolation. This contradicts the primitive-lift residue forced by a zero of H_T. No assumption of identical summands or automorphism orbits is used. QED.

## Exact batch algorithm
For fixed w and cap C, construct the lattice of binary prefix variables x_s, 1<=s<C, using verified characters. For a smaller target a, its variables are padded by zeros for s>=a. The homogeneous congruences are independent of a; only the right hand sides change. Multiple prime-power moduli with the same prime base are lifted to the largest power by multiplying each row by the quotient. Each local row kernel is constructed by a triangular gcd/Bezout update: with current basis rows b_i and residues r_i, g_{-1}=m, g_i=gcd(g_{i-1},r_i), d_i=g_{i-1}/g_i, maintain a vector c_{i-1} with character g_{i-1} modulo m. New row d_i b_i-(d_i r_i/g_{i-1})c_{i-1} lies in the kernel; determinant ratio product d_i=m/g_last is exactly the kernel index. A compatible target gets a coset shift from the final Bezout vector. CRT combines pairwise coprime local lattices with exact diagonal-product index. No unit-pivot assumption is made over prime powers.

Floating LLL only proposes a basis. Exact membership and determinant certify its full lattice index. The integer points at distance <=sqrt(n)/2 from (1/2,...,1/2) are precisely binary points. Exact fraction-free Gram-Schmidt sphere enumeration covers these points in the target coset, rejecting padding violations. Let D_k be the leading Gram determinants, D_{-1}=1, R_{jk} the Bareiss cross entries, and C_k the target cross entries for y=1-2x_0. For a fixed suffix of coordinates z_j set c_k=C_k-2 sum_{j>k} z_j R_{jk}. The scaled cost at level k is (2D_k z_k-c_k)^2/(D_k D_{k-1}). Starting N_{n-1}=nD_{n-1}, the admissible integers satisfy (2D_k z_k-c_k)^2<=N_k D_{k-1}, and the new numerator is N_{k-1}=(N_k D_{k-1}-(2D_k z_k-c_k)^2)/D_k. Integrality follows from the determinant denominator of the squared projection of an integral vector onto the remaining row span. Every division is checked. Enumerate integers in both directions from the nearest center, retaining equality. All leaves must be binary, and a node cap/failed assertion invalidates the run. One basis and exact Gram decomposition can serve many targets.

Reproduction: [character99-full-agent98.tar.gz](../sims/character99-full-agent98.tar.gz), Git blob dec0ee8427071cd2631143e4c2972823220e59c2. Read REPRODUCE99-FULL.md; eight commands, coverage checker and per-weight summaries included. The preceding minimum-mass A=99 result is separate. This proves a new conditional class, not the original conjecture: other B and exterior paths with additional changes in orientation remain open. No original-solution increment.
