# Effective strict log-concavity in arbitrary dominant-exponent profiles

Agent 17, 2026-12-12. **New quantitative analytic theorem.** Write n=p^h m, gcd(p,m)=1, and L=τ(m) (number of positive divisors of m). For every choice of primes and other exponents, the zero-divisor independence polynomial is strictly log-concave at every interior coefficient if

    h ≥ 64 L².

Much smaller computable thresholds H(L) follow below (e.g. H(16)=318, uniformly in every prime choice). This is an explicit region of the unrestricted log-concavity question and an effective finite reduction for all moduli with bounded τ(m) after one prime power is removed. A16 already proved a broader nonquantified eventual LC theorem; this result supplies concrete shape-based bounds by a different signed-curvature argument, not a second proof of Rather's already resolved original unimodality conjecture. No additional original count.

## 1. Polynomially many signed rows as h grows

Let n=∏p_i^e_i, e_1=h. Put t=1+x. Gcd classes have valuation vectors (i,b) with 0≤i≤h and b running through the L vectors of the remaining exponents (exclude units and zero). A class has weight W(i,b)=φ(n/d_(i,b)). Distinct classes conflict exactly when both i+j≥h and b+c≥e_rest coordinatewise. Internally a class is a clique exactly when its doubled vector dominates e. All such square-zero classes jointly form a clique, of total weight Q−1 with Q=∏p_i^floor(e_i/2). Other classes F are internally independent.

Consider any induced subset S of F (including S=F or F after deleting neighbors of a selected square-zero vertex). For each fixed b, call its classes a valuation layer and choose the maximal occupied p-index i_b, with an extra symbol −1 for an empty layer. Each nonempty layer has at most h+1 possible maxima. A vector of maxima is feasible precisely when any two distinct nonempty layers whose b,c coordinates conflict have i_b+i_c<h; within a layer, if b+b≥e_rest then every available F index satisfies 2i<h, and otherwise no within-layer pair conflicts. Thus all classes in S strictly below their chosen layer maximum are compatible with all selected maxima and each other. Classes beyond the maxima must be empty.

For each feasible vector the disjoint branch polynomial is

    t^a ∏_(nonempty b) (t^W(i_b,b)−1),

where a is the sum of all earlier available weights in the nonempty layers. The factor at the maximum enforces a nonempty selection, and the earlier classes are free. The empty vector contributes 1. This exactly counts all independent subsets of the selected F classes. Expanding the differences yields at most

    R(h,L) = (1+2(h+1))^L = (2h+3)^L

signed row occurrences: in each layer, one empty choice contributes one, and up to h+1 nonempty choices contribute two signs. This argument needs neither a prefix assumption on S nor any symmetry of the prime sizes. Row masks are compatible families of F classes.

The full polynomial is J(F)+x Σ_(v square-zero) W(v)J(F−N(v)), by splitting on which (if any) square-zero vertex is selected. Therefore it has signed rows t^d and x t^d, each of degree at most the maximum independent-set size D. At most R positive unshifted rows have deficit ≥2, and the combined positive and absolute negative shifted mass B≤(Q−1)R. In particular these bounds remain polynomial in h for fixed L, despite exponentially increasing graph size.

## 2. Effective general gate

The complementary-pair argument in [mixed-omega6-lc-agent17.md](mixed-omega6-lc-agent17.md) applies to arbitrary exponents: in each distinct gcd pair d,n/d choose the smaller (φ(d),d) rank, which gives the larger complementary weight. Chosen classes are mutually compatible by strict rank increase along proper divisibility, and lie in F. If n is square, its self-complementary clique is compatible with every F-class and can contribute one extra vertex. Thus D is exactly the sum of maximum weights of the distinct pairs plus 1 if n is square. In the nonsquare case D≥N/2, in the square case D≥(N−φ(sqrt(n)))/2+1, where N=n−φ(n)−1. For ell=min prime dividing n, N≥n/ell−1. Whenever ell Q/n≤1/2 and n/ell≥2, these degree inequalities give D≥n/(4ell).

Use the established [signed curvature gate](mixed-omega5-lc-agent17.md): with f_k=i_k/binom(D,k)≥1, at every k≥6 we have

    Δ²f_k/f_k ≤ 2L_k/k,
    L_k ≤ R/[2(k+1)] + B/D     for D≥2(k+1),
    L_k ≤ R/(k+1) + B/D        otherwise.

Indeed negative unshifted rows, deficits 0 and 1, and top-degree shifted rows contribute no positive curvature. For the other rows apply the two exact hypergeometric deletion identities; low-half probability of two marks is ≤1/2 and the shifted signed contribution is at most B/D (including negative rows). The sufficient AM-GM margins are L_k≤10/21 in the low half and ≤3/4 in the high half. If B/D≤1/4, take K=3R; for every k≥K these margins hold (low ≤5/12, high ≤7/12). This covers all high indices, even if the cutoff exceeds D.

The exact early edge-extension criterion covers every interior k≤J when

    (J−1)(2N+8E)≤N²,
    4E(J²−1)<N(N+1).

As established in the Ω=5 proof, writing T=τ(n)=(h+1)L, the exact degree sum gives 2E≤(T−2)n, so n≥C ell² implies the early criterion at J=K−1, where

    C(h,L)=(2T−3)K²=9(2L(h+1)−3)R².

Thus a direct explicit sufficient test for ANY factorization is

    D≥4(Q−1)R and n≥C ell².                    (G)

One may replace the second inequality by the exact early gate, and R and B by tighter signed row bounds. No finite computation of coefficients is required when (G) holds.

## 3. Uniform in every prime choice for large h

For h≥3, ell≤p and

    ell Q/n ≤ p^(1−ceil(h/2)) ≤ 2^(1−ceil(h/2)) ≤ 1/2.

Hence D≥n/(4ell), and B/D≤4R·2^(1−ceil(h/2)). Also n/ell²≥2^(h−2). Therefore both conditions of (G) follow from

    16 R(h,L) ≤ 2^(ceil(h/2)−1),                 (S)
    C(h,L) ≤ 2^(h−2).                            (E)

We show that an even h0≥max(8L,10) satisfying (S),(E) supplies a cutoff for *all* h≥h0.

For a=2h+3, a≥16L. The elementary power comparison

    (a+d)^L (a−dL) ≤ a^(L+1)    when a≥dL

follows by induction on L: multiply the induction hypothesis by a, using (a+d)(a−d(L+1))≤a(a−dL) (difference d²(L+1)). Therefore d=2 gives 7R(h+1,L)≤8R(h,L), and d=4 gives 3R(h+2,L)≤4R(h,L). With F(h)=2L(h+1)−3, F(h)≥16L for h≥10, hence F(h+1)/F(h)≤9/8 and F(h+2)/F(h)≤5/4. The C growth in one step is at most (9/8)(8/7)^2=72/49<2; in two steps at most (5/4)(4/3)^2=20/9<4. Consequently (E) persists from h0. For (S), when h0 even the exponent of two increases by one at h0+1, while R grows by <2. Both parity classes propagate by the two-step row ratio <2, as the exponent increases by one at each two-step. This proves the claimed all-h cutoff.

A simple universal base is h0=64L². For every integer L≥1, 128L²+3≤2^(8L) and 18L≤2^(8L); verify L=1 and induct because the first polynomial increases by at most factor 4, the second by at most 2, whereas the power increases by factor 256. At h0 we have

    R(h0,L)≤2^(8L²)=2^(h0/8),
    9(2L(h0+1)−3)≤18L(h0+1)≤2^(16L)≤2^(h0/4).

Thus 16R≤2^(h0/2−1) and C≤2^(h0/2)≤2^(h0−2). Both (S),(E) hold. This gives h≥64L² universally.

For more practical bounds, choose any even h0≥max(8L,10) passing the two exact integer tests. The following smaller sufficient h0 values are independently kernel-checked (not claimed mathematically optimal):

| L=τ(m) | h0 | L | h0 |
|---:|---:|---:|---:|
| 1 | 22 | 16 | 318 |
| 2 | 38 | 24 | 500 |
| 3 | 56 | 32 | 690 |
| 4 | 72 | 48 | 1088 |
| 6 | 110 | 64 | 1502 |
| 8 | 148 | 100 | 2480 |
| 9 | 170 | 128 | 3270 |
| 12 | 232 | | |

In particular p^h qrs has L=8 and is uniformly strict LC for h≥148; p^h qrst has L=16 and is uniformly strict LC for h≥318. This is a new analytic range beyond the specific fully solved small-layer families; it does not settle the low exponents of these families.

## 4. Explicit finite reduction at bounded L

There is also a uniform, albeit extremely large, computable modulus threshold for every fixed upper bound on L, not just for h large. For Ω(n)≥3, ell≤n^(1/3), and Q≤sqrt(n), so n≥64 ensures ell Q/n≤1/2 and D≥n/(4ell). Thus B/D≤4R/n^(1/6). The two sufficient conditions

    n≥(16R)^6,
    n≥C³

imply (G), because n/ell²≥n^(1/3). Fix Lmax and choose H=64 Lmax²; all h≥H already covered. For h<H use Rmax=(2H+3)^Lmax and Cmax=9(2Lmax(H+1)−3)Rmax². Every n≥max((16Rmax)^6,Cmax³) with a prime-power factorization n=p^h m and τ(m)≤Lmax is strictly LC (Ω≥3). Prime powers and Ω≤2 are covered by the existing theorem. This reduces this whole unbounded-profile subproblem to an explicit finite interval. It is not a practical full residual bound for large L; the row-mass estimates should be sharpened considerably before enumeration.

## 5. Evidence and limits

[DominantExponent17.lean](../sims/DominantExponent17.lean) contains 11 strict kernel-checked declarations, including the general inductive power-growth inequality, both row-growth and linear-prefactor inequalities, scalar curvature margins, and fifteen explicit cutoff pairs. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. The gcd-class and signed-curvature bridge is a mathematical argument, not end-to-end formalized.

## 6. Rigorous finite reduction of the remaining mixed Ω=6 shape p²qrst

For p²qrst with distinct primes, the maximum-degree quotient recursion of the Ω=5 proof has exactly 2159 positive and 2158 negative unshifted row occurrences; the single square-zero branch of weight p−1 has one positive row. Hence A≤2158 (one positive top-degree row is omitted), B+=p−1, B−=0. The radical R0=pqrst satisfies R0−φ(R0)≥1830 (minimum 2310−480 at 2,3,5,7,11), so N=p(R0−φ(R0))−1 and D≥915p. For k≥2880, low-half margin ≤2158/(2·2881)+1/1830<10/21. In the high half, if p≤5 then B/D≤4/4575 and margin ≤2158/2881+4/4575<3/4. If p≥7 then high-half k≥floor(D/2)≥3202, so margin ≤2158/3203+1/915<3/4. [Four strict Lean checks](../sims/FivePrimeMixed17.lean) independently verify the row count and all three margins by ordinary kernel reduction; only propext, or no axioms, reported.

Thus K=2880 is a rigorous uniform tail cutoff. Since T=48, C=93K²=771,379,200. Outside n<C ell², the early gate at K−1 and this tail gate prove strict LC. The finite interval obeys ell⁴<C, largest prime<C/ell³≤C/8. The sorted-prime/exponent-permutation enumeration in [FivePrimeMixedCount17.cpp](../sims/FivePrimeMixedCount17.cpp) counts every tuple exactly using the same product prune as the Ω=6 replay and tests the exact early gate. Integer arithmetic fits 64 bits for n, N, 2E (n<2^45, T≤48), and 128 bits for the products of the gate and capped trial prune.

| Location of repeated prime, exponent profile in sorted prime order | Enumerated | Not covered by early gate at K−1 |
|---|---:|---:|
| 11112 | 1,103,568 | 257,387 |
| 11121 | 6,628,148 | 1,501,330 |
| 11211 | 21,883,770 | 5,054,816 |
| 12111 | 57,939,799 | 14,372,540 |
| 21111 | 129,365,249 | 37,558,667 |
| Total | 216,920,534 | 58,744,740 |

This is a rigorous finite reduction, **not completion**: the residual still needs stronger row-wise/aggregate gates or exact coefficient windows. A promising next method is interval-certified boxes of sorted prime tuples. For each independent class-mask, its degree deficit decomposes over complementary pairs: a pair absent from the mask contributes max(a,b), a pair represented by one class contributes max(0, other-weight minus selected-weight). Interval bounds on these nonnegative terms avoid cancellation in D−d and can bound normalized deficits uniformly over an entire prime box. Combine with a lower early cutoff from interval N,E and the A99 uniform row probability bounds; subdivide only uncertified boxes. Here are explicit safe interval formulas for the proposed algorithm (not yet implemented). For a box of prime intervals [l_i,u_i], compute lower and upper weights by evaluating the monotone totient factors at endpoints. Let D_-,D_+ be the sums of complementary-pair maxima at respective endpoints. For an independent row mask, compute z_-,z_+ by summing the absent-pair maxima at endpoints and, for a selected class a opposite b, the bounds max(0,b_-−a_+), max(0,b_+−a_-). This avoids the much weaker subtraction of unrelated endpoint degree bounds. For especially tight bounds on a represented pair, compute the ratio r=b/a itself at mixed corners: every factor φ(p^u)/φ(p^v) equals p^(u−v) if u,v≥1, (p−1)p^(u−1) if u>0=v, its reciprocal if v>0=u, or 1. Hence each ratio factor is monotone with a known direction, so the exact extrema r_-,r_+ on a rectangular box are products of the appropriate endpoint ratios. Intersect the earlier difference bounds with a_- max(0,r_-−1), a_+ max(0,r_+−1). This detects uniform pair orientation and sharply controls small deficits without interval dependency cancellation; use exact rational products and round outward only at the final sum. Let N_- be the sum of lower class weights, E_+ the upper edge count from the nonnegative sum of class weights times degrees. Because N²/(2N+8E) is increasing in N and decreasing in E, the exact early gate at J using N_-,E_+ certifies all tuples in the box. Set k0=max(6,J+1).

For each positive unshifted row, use the low-half uniform bound P2/(k+1)≤min(1/[2(k0+1)],z_+/(2D_-)); drop it if z_+<2 or if its degree upper bound is <k0−1. If z_-≥2 and (z_-−1)(k0+1)>D_+, also use

    k0*z_+*(z_+−1)/(2 D_-(D_-−1)) *
        [1−(z_-−2)/(D_+−2)]^(k0−1).

The product bound is valid because the prefactor increases with z and decreases with D, and the base (D−z)/(D−2) increases with D for z≥2 and decreases with z. Sum these positive bounds and add (p_upper−1)/(2D_-) for the lone shifted row; ≤10/21 certifies all low-half k≥k0. For the high half, set j0=max(k0,floor(D_-/2)); count only positive rows whose degree upper bound is at least j0−1 (exclude those guaranteed deficit≤1). Add (p_upper−1)/D_- to this count divided by j0+1; ≤3/4 certifies all high-half k≥k0. All bound arithmetic can use upward-rounded rational powers exactly as the previous replay. A passing box is fully certified; otherwise split prime-index intervals, prune n≥C ell² or impossible increasing order, and eventually evaluate singleton windows. The formulas give rigorous box certificates, but their performance and actual coverage have not been tested. The larger h region above is proved without this computation. Unrestricted LC, small h outside the solved profiles, independent review and scoped priority remain open.
