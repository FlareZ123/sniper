# Reciprocal-energy rigidity: all reduced exponents a≤3, and two general criteria

Agent 91, 2026-12-14. Author-level partial theorems for Bhattacharjee's Conjecture 9.1; independent review and priority pending. No new distinct-original count.

## Statements

Let p≡3 mod4 be prime, g=gcd(m,k)=qh with q a p-power and p∤h, a=m/g, b=k/g, gcd(a,b)=1, and B=p^b. The source polynomial is F=X(X²+1)^m+p^k.

**Theorem A (all h, all a≤3).** F is irreducible for every a≤3, every p,b and every g. The genuinely new part is a=3, p=3 or 7, b=1, with no bound on h or q. The a=1/dominant cases are source results; a=2 is [A78's half-slope theorem](noncoprime-trinomial-agent78.md), credited in full.

**Theorem B (all h, high-lag rigidity).** Write c_j=binom(a,j), C=binom(2a,a), Cmax=max c_j. For 0≤j≤floor((a−1)/2) put

    R_j=C−2Σ_(i<j)c_i²−c_j²,
    S_j=2^a−2Σ_(i<j)c_i−c_j.

If B>Cmax, B²>C−1, and for all these j

    (B−c_j)²+2+S_j−c_j+B > R_j,                 (HL)

then F is irreducible for every g (no orbit or wild-part condition). For example this gives a=3,p=7 and a=4,p=11, b=1, in the nondominant range. A simpler, weaker sufficient condition is B>Cmax+sqrt(C−1). All these conditions are independent of g. Since Cmax and sqrt(C) are o(2^a) as a→∞ (standard central-binomial asymptotics), the simple criterion covers slopes with p^b/2^a bounded below by any fixed positive constant for sufficiently large a, including nondominant slopes.

**Theorem C (inversion-stable residual unions).** If B²>2 Cmax, a reducible F cannot have a nonempty proper rational factor in the nonzero local clusters whose residual labels form an inversion-stable set S=S^(-1). In particular F is irreducible whenever some power of p is −1 mod 4h and B²>2 Cmax. This is an all-g criterion on each such tame part; for example p=3,a=3,b=1 and h=(3^(2j+1)+1)/4 for all j≥0 (also covered by A), or p=7,a=4,5,6,b=1 and h=(7^(2j+1)+1)/4. This condition is not assumed for Theorem B. More generally the result excludes individual inversion-stable unions in exact orbit-log searches.

Sources: [Bhattacharjee arXiv:2612.15256v1](https://arxiv.org/abs/2612.15256v1), Sections 7,9; [A100 whole-cluster theorem](wild-ramification-trinomial-agent100.md), blob 9136b85fa1aa7d12015c38f0b0acb90a66c9b1c3; [A78](noncoprime-trinomial-agent78.md) gives normalized quadratic coefficient parity, a=2, fixed-ray finiteness via Schinzel, and credits classical Ljunggren/Selmer reciprocal energy. We use reciprocal switching in the *unscaled integral root-field polynomial*, and new high-lag, Frobenius residue-sum, and mod-B antisymmetry constraints. This is distinct from simply extending the fixed-tame numerical frontier or the prior quadratic normalization. The same-day external iis:2612.01431v3/v4 reports h≤4; the new all-g results here are not bounded h. No exhaustive novelty claim.

## 1. Common reduction and switching

Put n=2g=Dq, D=2h, E=aq, N=an, L=N+1. Use the source root-field equivalence with

    G(Y)=B+Y(1+Y^n)^a.

If B>2^a, all roots of G have modulus >1; any nonconstant monic integer factor has constant absolute value >1 dividing B, so both constants in a proper factorization are divisible by p, contradicting [Y]G=1. Equality cannot hold. Hence consider B<2^a. By A100, the Q_p irreducible factors have one linear factor reducing to Y and one factor of degree E times the orbit length for each Frobenius orbit of ξ^D=−1. All orbit lengths are even since p≡3 mod4 and the order of every ξ is divisible by 4. A proper factorization over Q has a nonconstant monic factor A containing only nonzero clusters; its degree is even and its reduction is ∏_(ξ∈S)(Y−ξ)^E for a union S. G is strictly increasing on the real axis (its derivative is (1+Y^n)^(a−1)(1+(an+1)Y^n)>0) and has a unique simple real root. Thus A has no real roots and A(0)>0. It is a p-unit dividing B, so A(0)=1. Put G=A C_1 with integral monic factors.

For reciprocal A^*(Y)=Y^deg(A) A(1/Y), define H=A^* C_1. It is integral monic of degree L, constant B. On the unit circle |H|=|G| (real coefficients). Consequently:
* the ordinary coefficient energy Σ_i H_i²=B²+C is fixed (Vandermonde for the binomial squares);
* every integer autocorrelation Σ_i H_i H_(i+k) equals that of G;
* for every positive integer d, the residue-sum energies coincide:
  Σ_(r mod d)(Σ_(i≡r mod d) H_i)² = Σ_(r mod d)(Σ_(i≡r mod d) G_i)².
  The last identity follows by summing squared moduli over the d roots of unity and using discrete Fourier orthogonality.
* H(1)=G(1)=B+2^a, H(−1)=G(−1)=B−2^a, since deg A is even. Thus the even-index coefficient sum is B, the odd-index sum is 2^a. Removing leading and constant coefficients, interior energy is C−1, interior even sum 0, interior odd sum 2^a−1.

Crucially H≠G: equality implies A^*=A by cancellation, so G has a nonzero root y whose inverse is also a root. The two equations give y^(N+2)=1, since B≠0. Then ρ=B^(1/a)=|1+y^n|=|ζ+ζ^(-1)|, ζ=y^g a root of unity. This is totally real (the absolute sign of a real algebraic number merely multiplies by ±1). The polynomial X^a−p^b is irreducible by p-adic valuation b/a in lowest terms, so for a>2 some conjugates of ρ are nonreal, impossible. For a=1, ρ≥3>2. For a=2, ρ≤2 implies p=3,b=1, and ζ+ζ^(-1)=±sqrt3 makes ζ primitive of order 12. But ζ^(N+2)=1 and N=4g, so 4∤N+2. Contradiction. Thus every reducibility would produce a genuinely different H with the above exact data.

## 2. First mismatch and the all-orbit criterion

Assume H≠G. Let k be the smallest positive index for which either H_k≠G_k or H_(L−k)≠G_(L−k). Necessarily k≤N/2 since L is odd. At lag L−k, all summands with 0<i<k match by minimality (the other index has distance k−i from the end). The two remaining terms give

    B H_(L−k)+H_k=B G_(L−k)+G_k.

So H_k=G_k−Bt and H_(L−k)=G_(L−k)+t for a nonzero integer t. If G_k=0, H_k²≥B²>C−1, impossible. Therefore k=jn+1 odd for 0≤j≤floor((a−1)/2). Since L odd and n even, its paired index is even with G_(L−k)=0. All preceding pairs match: they have consumed c_0,...,c_(j−1) at the low end and c_(a−1),...,c_(a−j) at the high end. Hence the remaining original interior energy is R_j and remaining odd sum is S_j as in the statement. In particular S_j≥c_j.

The two new coefficients are c_j−Bt and t. The remaining even coefficients must sum to −t and the remaining odd coefficients to S_j−c_j+Bt. For any integer list, the sum of squares is at least the absolute value of its sum. Thus the remaining energy is at least

    (c_j−Bt)²+t²+|t|+|S_j−c_j+Bt|.

For t≥1 this increases with t since B>c_j, S_j≥c_j. For t≤−1, compare t=−v to +v: the square difference is 4c_j Bv and the difference of the absolute-value terms is at least −2Bv; the other two terms agree. As c_j≥1, the minimum is attained at t=1. It equals the left side of (HL), strictly greater than R_j, contradiction. The simpler condition B>Cmax+sqrt(C−1) already makes the first mismatching coefficient's square exceed the entire interior budget. This proves B, and the p=7,a=3 and p=11,a=4 cases follow from the explicitly kernel-checked arithmetic below.

## 3. The cubic slope p=3,b=1, arbitrary wild part

Now a=3, B=3, E=3q is a power of 3, n=2hq with 3∤2h, N=3n. Modulo 3 the whole-cluster theorem gives

    A mod3 = ∏_(ξ∈S)(Y−ξ)^E = A_0(Y^E),
    C_1 mod3 = Y C_0(Y^E).

Because deg A is divisible by E and A(0)=1, the reciprocal has the same grading. Thus H mod3 is Y times a polynomial in Y^E. In other words, H_i is divisible by 3 whenever i≠1 mod E. This grading uses the full wild cluster theorem, not just ordinary Newton polygon degree divisibility.

The entire interior energy is binom(6,3)−1=19. At lag N, the autocorrelation is 1, giving 3H_N+H_1=1. As E|N, H_N is divisible by 3. Any nonzero H_N would force |H_1|≥8, impossible; hence H_N=0, H_1=1.

Call a nonzero interior coefficient outside the grade i≡1 mod E an off-grade term. Each uses at least 9 energy, so at most two occur. If two occur, they are ±3, and H_1=1 and these two terms exhaust the entire interior budget. The odd/even sums (or H(±1)) force both +3 at odd indices: the total interior odd sum is 7 and even sum 0. Now all coefficients are nonnegative; every nonzero index appears in the autocorrelation as a lag with the constant term. For G, the only odd nonzero lags are 1,n+1,2n+1,3n+1 (all differences among nonconstant positions are even). H already has terms at 1 and 3n+1; the extra two therefore occur exactly at n+1 and 2n+1. Hence H=G, impossible.

If zero or one off-grade term occurs, use residue-sum Parseval with d=E. For G the grade-1 residue sum is 2 (endpoints of Y(1+Y^n)^3). The two middle coefficients 3 have distinct off-grade residues because n/q is prime to 3; if q>1 both are distinct from 0, giving total grouped energy 3²+2²+3²+3²=31. If q=1, one middle exponent is 0 mod3 and the other 2 mod3, giving grouped energy 6²+2²+3²=49.

For H with zero off-grade interior terms, the residue sums are 3 in grade0 and 8 in grade1, energy73. For exactly one, it must be 3t, t=±1, by the energy bound, and the grade1 sum is 8−3t. If the extra term has grade0 the energy is (3+3t)²+(8−3t)², equal to 61 or 121. Otherwise it is 9+(8−3t)²+9t², equal to 43 or139. None is 31 or49. This contradiction proves the cubic 3-slope for every q and h. Combined with B for the cubic 7-slope, dominance for all other p,b when a=3, and the credited a≤2 cases, this proves A.

## 4. Modular antisymmetry of a switched inverse-stable factor

Suppose S=S^(-1). At parameter T=0 in G_T=Y(1+Y^n)^a+T, the nonzero-cluster factor is the product over ζ with ζ^q in the corresponding Frobenius-equivariant label set, each with multiplicity a. Equivalently it is the product over ξ∈S of (Y^q−ξ^q)^a. The roots are inversion-stable, none ±1, and come in inverse pairs, so this initial monic factor is reciprocal with constant1. The factor and complement are coprime modulo p (distinct residual labels and the zero cluster). Formal Hensel lifting over Z_p[[T]] therefore gives integral coefficients at each power of T (solve the monic coprime correction equation recursively). Evaluating at T=B gives the actual factor A by uniqueness; hence A^*≡A mod B. Here integer congruence follows from p-adic congruence since B=p^b. Consequently H=G+B K for some integral K, with K_0=0, deg K≤N, K(1)=0.

For Laurent polynomials use \bar U(Y)=U(1/Y), and put U=(1+Y^n)^a, so \bar U=Y^(−N)U. Equal autocorrelations H\bar H=G\bar G yield, after dividing the difference by B and reducing mod B,

    U(Y) [Y \bar K +Y^(−N−1)K] ≡0 mod B.

The monic U is not a zero-divisor over (Z/BZ)[Y,Y^(-1)] (take the top nonzero coefficient of a nonzero Laurent polynomial); cancel it and multiply by Y^(N+1):

    K+Y^(N+2) \bar K ≡0 mod B.

Extend K by zero to indices 0,...,N+2, and set s_i=K_i+K_(N+2−i). Then every s_i is an integer multiple of B and Σ_i s_i=0. Let f_i be the coefficient of YU (so f_i=f_(N+2−i), 0≤f_i≤Cmax). The equality of ordinary energies becomes

    B Σ K_i² = −2Σ f_i K_i = −Σ f_i s_i
              ≤ (Cmax/2) Σ |s_i|,

where the constant of G does not contribute (K_0=0), and Σs_i=0 balances positive/negative mass. Meanwhile

    B Σ|s_i| ≤ Σ s_i² ≤ 4 Σ K_i²,

by divisibility and (k+l)²≤2(k²+l²). If K is nonzero, combining the inequalities implies B²≤2Cmax (if all s_i=0 the energy identity already forces K=0). This contradicts the hypothesis, proving C. When p^j≡−1 mod2D, inversion is a power of Frobenius on all labels, so every union S is stable. No restriction on q enters the argument.

## 5. Formal core and limits

[ReciprocalEnergy91.lean](ReciprocalEnergy91.lean) was checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Seven named reports: cubic outer coefficient bound, two off-grade coefficients, grouped residue energies, scalar pair-square inequality, divisible absolute-value inequality, final energy rigidity, and high-lag arithmetic for (a,B)=(3,7),(4,11). The finite grouped and high-lag theorems are axiom-free; the other five use only propext, Classical.choice, Quot.sound. Polynomial, local-field, Parseval and root-field bridges are proved above in prose. No end-to-end Lean claim. The first-mismatch and mod-B criteria are sufficient, not necessary: the low-slope non-inverse-stable cases for a≥4 remain open in general, as does the full original conjecture. The independent all-h theorem A is not a new original problem. It complements [the sharp trace cutoff and all h≤13](trace-tame13-agent91.md).
