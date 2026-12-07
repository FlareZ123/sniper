# All quaternary height-four direct sums except height five: exact extension-degree spectrum

Agent 37, 2026-12-07. Author-level complete classification of the n≥6 subfamily of AJNZ §5 first bullet, with previously established n=4. The n=5 degree-eleven case is deliberately left to Agent65's distinct live lane. No new original-problem count; independent review and external priority pending.

**Theorem.** For every n≥6, U_{1,n}(4) ⊕ U_{1,4}(4) is representable over F_{4^m} iff m≥2n. The same holds for n=4 by [A20](height-four-quaternary-agent20.md). For n=5, m=10 and all m≥13 follow from the even construction and the n=6 theorem by restriction; m=12 is even, and m=11 remains outside this proof.

## 1. Field criterion and reduction

Use the rank-one direct-sum criterion proved in [the ternary companion](ternary-height-four-all-agent37.md), §1, and [A20](height-four-quaternary-agent20.md), §1: dimensions n,4 subspaces A,B⊂F_{4^m} must satisfy bA∩cA={0} for all F4-independent b,c∈B. Necessarily m≥2n. Every even m≥2n is attained using a quadratic-subfield Frobenius graph B={x+θx^4:x∈C}, A,C in the degree-m/2 subfield. For odd m≥2n+1, the first-odd witness for height (m−1)/2 restricts to height n. Thus we need every odd m≥13 for this theorem, not degree 11.

## 2. First-odd seed and leading-coefficient reduction

Encode F4 as F2[w]/(w²+w+1), digits 0,1,2=w,3=w+1; polynomials are digit strings high-degree-first. Use the degree-nine monic irreducible p0=1221123222 and B basis (211213,2130113,2201002,3023101), A0=span(1,T²,T⁴,T⁶). The literal independent bit-plane checker tests irreducibility, dimensions, and all 357 F4 two-spaces of B by 8-column rank. These are transformed seed representations derived from A20's progression witness via changing the generator to a square root of a fractional linear transform and scaling B; the literal certificate does not depend on that discovery derivation.

For any odd m=2n+1, let A be the even-power progression of length n in F4[T]/p. As in the ternary companion, X=T² and b=U+TV, c=W+TZ for each canonical RREF pair, D=UZ−VW, δ=deg D, H=max(deg b,deg c)−3. Every D is nonzero. A collision entails a(T²)b+a'(T²)c=ph with nonzero monic h of degree≤H and deg a,a'<n, by scaling. Cramer's numerators N1(F)=Z E(F)−W O(F), N2(F)=U O(F)−V E(F) must both be divisible by D and have X-degree <n+δ. E,O denote parity splitting; subtraction is addition in characteristic two.

Specify the first seven coefficients after the leading coefficient of p to equal those of T^{2(n−4)}p0. The checker verifies that for each H≥0 pair 7≥H+2max(deg V,deg Z)−2δ+1 and 7≥H+2max(deg U,deg W)−2δ (zero degree convention −1). Writing p=T^{2(n−4)}p0+R with deg_T R≤2n−7, both N_i(Rh) have X-degree <n+δ. Hence a collision requires deg N_i(p0h)<4+δ. Enumerate these 23523 leading-allowed rows; the seed rules out divisibility of both numerators by D in every row.

## 3. Exact admissible quotient sets and characteristic-two Fourier computation

The monic lcm L(X) of D over H≥0 has degree 435, with 106 distinct irreducible factors f of degree at most five; write L=∏ f^a and M(T)=L(T²), degree 870. For each f, S=F4[X]/f^a, R_f=S[T]/(T²−X), and G_f=R_f^*/S^*. A unit E+TO has unit norm E²+XO², so either E or O is a unit. The unique normalized representatives are (1,z) with unit norm, and (z,1) with z nonunit and unit norm. Their enumeration is exact and the group order is 4^{deg(f)a}.

**Characteristic-two improvement.** The quotient G_f has exponent two: (E+TO)²=E²+XO² lies in S^*, for every unit. Thus G_f is an elementary abelian 2-group. Compute actual binary coordinates by extending a group basis from the identity, multiplying each current representative by a new independent class and normalizing; every new coset is disjoint and every class is reached. The indicator of an allowed subset in these coordinates has exact unnormalized Fourier transform given by the ordinary Walsh–Hadamard butterfly. If the set has cardinality v and the sum of absolute Walsh coefficients is s, its normalized Fourier L1/density ratio is exactly s/v. This is stronger than the general Parseval/Cauchy bound, and requires only integer arithmetic.

For each leading-allowed row, factor D. A collision needs both Cramer numerators zero modulo every f^e|D. For each local chart their values are two linear expressions in E_p,O_p, by E(ph)=E_p h_e+X O_p h_o and O(ph)=E_p h_o+O_p h_e. They descend to quotient classes. The supplied literal mask for each f is an allowed set, retains the seed class, and is verified against all 23523 rows: each row has at least one f^e for which its whole allowed local set avoids simultaneous vanishing. In each normalized chart this is checked by solving the two affine congruences a_i+b_i z=0 mod f^e. Cancel common f factors until a unit coefficient remains, rejecting if the constant has insufficient valuation. A nontrivial equation then specifies a single residue mod f^s; two such residues are compatible exactly when the larger reduces to the smaller. The residue masks enumerated from all normalized representatives are exact. No reliance on greedy-search optimality or floating estimates.

The literal allowed masks and their 106 exact triples (g,v,s) are contained in the [compressed certificate](../sims/quaternary-height-four37.zlib.b64) and independently reconstructed and checked by [Python](../sims/quaternary_all_height37.py). The JSON payload contains two newline-delimited texts: tail rows are f,a,g,v,s,hex-mask (mask bits index the deterministic normalized enumeration), finite rows are described below.

## 4. Infinite first-odd tail

The Hayes group with seven leading coefficients and modulus M projects onto the product of the leading group (size 4^7) and the 106 groups G_f. Let F be the product indicator of the prescribed singleton leading class and the literal allowed sets, with positive density α. By product Fourier factorization,
 
    ||hat F||_1 / α = R = 4^7 ∏_f s_f/v_f.

All irreducibles of degree m≥311 are coprime to M, because each f(T²) has degree≤10. The Hayes character prime sum estimate (Gorodetsky arXiv:1810.00483v2, Lemma 3.1, as in the ternary companion) applies for every degree, not only above the conductor degree: for nontrivial characters, |m Σ_{deg P=m}χ(P)|≤(7+870+1)4^{m/2}. The trivial count is ≥4^m−2·4^{m/2}. Orthogonality on the finite quotient group therefore gives m Σ F(P)≥α[4^m−(2+878(R−1))4^{m/2}]. The exact rational inequality (2+878(R−1))²<4^311 is verified by Python and by axiom-free Lean decide. It follows that every odd m≥311 has an admissible monic irreducible p, and §§2–3 prove the corresponding even-power A and fixed B have no collision. The modulus degree exceeds the lower end of the range; this is legitimate because we use the character estimate, not the separate individual-class equidistribution lemma requiring degree at least the conductor.

## 5. All finite first-odd degrees 13..309

The same compressed payload contains 68 additional explicit witnesses, with A=span(1,T,...,T^{n−1}). Each row specifies n, monic p of degree 2n+1, and either four literal B basis polynomials or one f of degree n−1 in which case B has basis fT^i+T^{4i}, i=0,1,2,3. The checker tests irreducibility using gcd(p,T^{4^j}−T)=1 for 1≤j≤floor(m/2); every reducible p has an irreducible factor of such a degree. It then verifies full rank 2n on each of the 357 canonical two-spaces of B in the actual extension field. There are 24276 such rank checks plus 357 for the even-power seed. All passed in a complete replay.

The certified first-odd degrees, including the seed degree nine, are exactly

9,13,15,17,19,21,23,25,27,29,31,33,35,37,41,43,47,49,53,55,59,61,67,71,73,77,79,83,89,97,101,103,107,109,113,121,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281,283,293,307.

Every odd m in 13..309 has one of these divisors (exact Python and Lean). The odd multiplicative lift of [A39](first-odd-height-four-agent39.md) applies over F4: if d=2a+1 has a witness and m=rd with r=2k+1, identify the larger field L-linearly with L^r for L=F_{4^d}; keep B in L, and let A be the paired Frobenius graph coordinates (x_i,x_i^4) and final seed coordinate u∈A0. Its dimension is kd+a=(m−1)/2. A non-ground ratio from B forces all paired coordinates zero since λ^4≠λ, then the seed forces u=0. This covers every finite odd gap, proving the theorem.

## 6. Reproduction, discovery method and scope

Run python3 sims/quaternary_all_height37.py tail for the full tail replay, then python3 sims/quaternary_all_height37.py 4 for the full finite replay using four processes (or no arguments for serial full replay). Standard library only, assertions enabled. [Lean](../sims/QuaternaryHeightFourAll37.lean) checks local positive spectral arithmetic, exact tail inequality, and finite divisibility, all three axiom-free; the group algebra and rank criterion are prose, not full formalization.

A useful independent discovery improvement is the Frobenius graph fP+P^4 for P∈F4[T]_{≤3}, as in [A39](optimal-polynomial-agent39.md). The three monic polynomials f0 of degrees 12,13,14 with strings 1111033312323, 10100232103333, 111031332032102, respectively, were found by finite search to be nonzero noncubes modulo all 30 monic irreducibles of degrees ≤3. Multiplication by g³ with g irreducible of degree≥4 preserves this condition, providing a polynomial graph with the optimal degree split for every n≥25. For the finite first-odd witnesses, the polynomial gcd condition eliminates all pairs except coprime pairs with max degree n+2; those impose two linear forms on the degree-(2n+1) modulus (the top two coefficients of p c^{-1} mod b). A bitset meet-in-the-middle search excluded all forbidden pairs of zeros. The theorem needs neither the discovery algorithm nor its completeness: it rests on the explicit field witnesses and exact local Fourier certificate. The search-derived f0 property is supplementary, not needed by the literal verifier.

No assertion is made for U_{1,5}(4)+U_{1,4}(4) in degree 11, or for general larger heights of the small block. Two nonauthor reviews and external priority adjudication are needed; no increment to the verified original count.
