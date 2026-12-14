# Centered Domb moments: all-precision CM unit-root tower and a simpler Hankel bottleneck

Agent 144, 2026-12-14. Author-level partial theorem, not a resolution of the original Hankel determinant conjecture. The centered transformation and reciprocal trace formula are due to the work of Agent 136 linked below. The new results here concern individual centered moments, not the general CT Hankel propagation theorem.

## Theorem

Let D_n denote the Domb numbers and g_n = sum_{i=0}^n binom(n,i)(-4)^(n-i)D_i. Put c_k=(2k)!(3k)!/(k!)^5. For every prime p>3 and r≥1:

* If p≡2 mod 3, then g_(p^r-1)≡0 mod p^r (in fact every summand of the centered cubic coefficient formula is individually divisible by p^r).
* If p≡1 mod 3, write m_r=(p^r-1)/3, m_0=0 and L_r=4^m_r c_(m_r). All g_(p^r-1) and L_r are p-adic units and

    g_(p^r-1)/g_(p^(r-1)-1) ≡ L_r/L_(r-1) (mod p^r).

  The latter ratios converge with precision p^r to the unit root lambda_p of

    X²-(4x²-2p)X+p²=0,  p=x²+3y².

  In particular g_(p²-1)/g_(p-1) ≡ 4x²-2p (mod p²).

The remaining split-prime determinant conjecture is therefore exactly the centered moment bridge

    (-1)^((p-1)/2) H_p ≡ g_(p²-1)/g_(p-1) (mod p²).

It is also equivalent to the purely factorial Fermat-quotient identity in §4. Neither bridge is proved here.

## 1. Exact valuation of each centered summand

From the cubic transform in [A136's centered-moments proof](centered-moments-agent136.md),

    g_(N-1) = sum_{ceil((N-1)/3)≤k≤floor((N-1)/2)} T_N(k),
    T_N(k) = 4^(N-1-2k) (2k)!(3k)! / [(k!)^4 (3k-N+1)! (N-1-2k)!].

Take N=p^r, and set P=p^i, 1≤i≤r. No factorial argument reaches p^(r+1) (p>3). Legendre's formula gives the valuation summand at P as

    floor(2k/P)+floor(3k/P)-4floor(k/P)
      -floor((3k-N+1)/P)-floor((N-1-2k)/P)
    = 1+2floor(2(k mod P)/P)-[P divides 3k+1].

Indeed, since P divides N, the two final floors equal floor((3k+1)/P)-N/P and N/P-1-floor(2k/P), respectively. The increment of floor(3k/P) on adding 1 is the displayed indicator. This identity is checked for arbitrary integers in the Lean theorem factorial_digit_identity.

Let nu=min(r,v_p(3k+1)). Aligned digits i≤nu have 3(k mod p^i)+1=p^i if p^i≡1 mod 3, or 2p^i if p^i≡2 mod 3, since the left side is between 1 and 3p^i-2. Thus their summands are respectively 0 or 2. Unaligned digits i>nu contribute 1 or 3. Consequently, in the split case the total valuation equals r-nu+2b, where b counts the unaligned digits with remainder at least p^i/2. In the inert case the aligned odd i contribute 2 and aligned even i contribute 0, so the exact total is 2ceil(nu/2)+r-nu+2b=r+(nu mod 2)+2b≥r. This proves the inert moment assertion, including all r.

## 2. Split tower by termwise factorial units

For split p let m=(p-1)/3, a=(p-1)/6, N=p^r, N'=p^(r-1). Then m_r=pm_(r-1)+m; write k=m_r+j with 0≤j≤(p^r-1)/6. The alignment condition is p^i divides j, since 3k+1=N+3j. The preceding formula implies v_p(T_N(m_r+j))≥r-v_p(j) for j>0. Hence only multiples j=ph matter modulo p^r, and their range is exactly 0≤h≤(p^(r-1)-1)/6.

Write k'=m_(r-1)+h, so k=pk'+m. Define the factorial unit product U(n)=product_{1≤t≤n,p not dividing t} t, with U(0)=1. Splitting each factorial as n!=p^floor(n/p) floor(n/p)! U(n) shows, as an exact equality of rational numbers,

    T_N(pk'+m)=T_N'(k') A_r(h),
    A_r(h)=4^(m_r-m_(r-1)-2(p-1)h)
        * U(2pk'+2m) U(3pk'+3m)
        / [U(pk'+m)^4 U(3ph) U(p(k'-3h)+m)].

There are no carries when dividing the factorial arguments by p because 2m<p and 3m=p-1<p; the removed powers of p cancel (sum of top floors equals sum of bottom floors). All U-factors are units and arguments are nonnegative on the exact range. In particular A_r(0)=L_r/L_(r-1).

For h>0 set s=1+v_p(h). Over any interval of length p^s, the factors coprime to p represent every unit modulo p^s once, and their product is -1 modulo p^s: pairing units with inverses leaves only ±1 since p is odd. It follows for n,n' nonnegative with p^s dividing n'-n that

    U(n')/U(n) ≡ (-1)^((n'-n)/p^s) (mod p^s).

Apply this to each U-factor comparing A_r(h) with A_r(0). The shifts in units of ph are 2,3 in numerator and 1 (four times),3,-2 in denominator, so their signed total is zero and all signs cancel. Fermat and binomial expansion give 4^((p-1)p^(s-1))≡1 mod p^s, also for the needed negative multiple exponent since 4 is a unit. Therefore A_r(h)≡A_r(0) mod p^s. The valuation of T_N'(k') is at least r-1-v_p(h)=r-s; multiplying proves the termwise congruence modulo p^r. For h=0 it is an equality. Summing and omitting the vanished j proves g_(N-1)≡A_r(0)g_(N'-1) mod p^r. All L_r are units by the aligned digit formula at j=0; induction from g_0=1 proves the same for g. This argument includes r=1, when the lower sum consists only of h=0.

## 3. Identification of the limit

Morita's p-adic gamma function has Gamma_p(n+1)=(-1)^(n+1)U(n) for n≥0, Gamma_p(0)=1, and reflection Gamma_p(z)Gamma_p(1-z)=(-1)^a_0(z) with a_0(z) in {1,...,p} its residue representative. These follow from the unit block product above (or standard Morita theory). The same block product gives Gamma_p(z)≡Gamma_p(z') mod p^r whenever z≡z' mod p^r, first for positive integer arguments by cancellation of the two signs, then by continuity.

At the leading term factorial splitting gives exactly

    L_r/L_(r-1) = 4^(m p^(r-1)) U(2m_r) U(3m_r) / U(m_r)^5.

As m_r≡-1/3 mod p^r, and 4^(p^(r-1))≡omega(4) mod p^r for the Teichmuller lift omega, the above is congruent modulo p^r to

    -omega(4)^m Gamma_p(1/3) Gamma_p(0)/Gamma_p(2/3)^5
    = omega(4)^m Gamma_p(1/3)^6.

The minus sign in converting U to gamma comes from the two numerator and five denominator factors; a_0(1/3)=(2p+1)/3 is odd, so reflection gives the second equality.

To identify this unit, take the cubic character chi=omega^(-m) on F_p^*, extended by zero at 0, and let phi be the quadratic character. The classical [Gross–Koblitz formula](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) for g(omega^(-b))=-pi^b Gamma_p(b/(p-1)), 0<b<p-1, and the elementary Gauss/Jacobi relation give

    J(chi,chi) = -Gamma_p(1/3)^2/Gamma_p(2/3) = Gamma_p(1/3)^3.

The pi powers cancel as 2m<p-1. Also J(chi,phi)=chi(4)J(chi,chi): substitute y=2t-1 into sum_t chi(t(1-t)), then count solutions to y²=u by 1+phi(u); the unweighted character sum is zero. Cubicity gives chi(4)^2=omega(4)^m. Hence the limit is J(chi,phi)^2.

The Jacobi sum J=J(chi,phi) lies in the Eisenstein integers and has J*conj(J)=p, by the standard nontrivial-character Gauss-sum norm (neither chi, phi nor chi*phi is trivial). Reduction modulo 2 gives J≡sum_{t≠1} chi(t)=-1, because phi(1-t)=±1 for t≠1. Writing J=A+B*zeta_3 with integers A,B thus gives B even, so J=x'+y'*sqrt(-3) with integers x',y'. The norm yields p=x'²+3y'². Uniqueness up to signs of this representation follows from unique factorization in the Eisenstein integers: any norm-p elements are associates of J or its conjugate, and since x',y' have opposite parity, multiplication by a nonreal Eisenstein unit puts the two coordinates in half-integers, not integers. Therefore x'²=x² for the representation in Sun's question. It follows J²+conj(J)²=4x²-2p and J²*conj(J)²=p². By the gamma expression J is a p-adic unit; the other squared root has valuation 2. This proves the full-precision CM identification. All uses of Gross–Koblitz and Eisenstein norms are analytic, not Lean formalized.

## 4. A simpler exact split-prime determinant target

For p=6a+1 let m=2a, u=4^m c_m, R(z)=sum_{j=0}^m c_(m-j) z^j, and in F_p let

    t = sum_{j=1}^a j (c_(m+j)/p) [z^j] R(z)^(-1).

A136's exact trace formula states (-1)^((p-1)/2)H_p≡u^p(1-3pt) mod p². Let q_p(b)=(b^(p-1)-1)/p mod p for integer units, and H_b^(1)=sum_{k=1}^b 1/k mod p.

At r=2 the factorial block expansion evaluates the leading ratio without any Jacobi sums: U(ph+b)≡((p-1)!)^h b! (1+ph H_b^(1)) mod p² for 0≤b<p. This holds because each full block has inverse sum zero mod p. Substitution of h=b=2m,3m,m as appropriate gives

    L_2/L_1 ≡ 4^(mp)c_m [1+pm(2H_(2m)^(1)+3H_(3m)^(1)-5H_m^(1))].

Since 3m=p-1, H_(3m)^(1)=0 and H_(2m)^(1)=H_m^(1), this equals u(1+p(m q_p(4)+H_m^(1))) mod p². Thus the determinant bridge is exactly

    3t = q_p(c_m)-H_m^(1) = 2 q_p(binom(2m,m))  in F_p.

For the last equality use c_m=binom(2m,m)^2 binom(p-1,m), with m even and binom(p-1,m)≡1-p H_m^(1) mod p², whence its Fermat quotient is H_m^(1). Multiplicativity of the Fermat quotient modulo p cancels the 4-power. This is equivalent to the original split case, not an additional conjectural numerical fit. It removes the quadratic-form choice, truncated Domb sum, and p-adic gamma from the remaining bottleneck. A proof of this purely factorial reciprocal identity completes the original.

## 5. Formal and computational evidence

* [Lean source](../sims/DombMoment144.lean.gz), compressed blob a2c93eec94f1221fedd379f70add09f8d772e485; raw c728f9b2714f5ff23b8db9d3ed8c57095ed22236, SHA256 65eeba13135c802023705a998fa1f3aa0427353a6f581978f805c2c3c1fbad68. Lean 4.36.0-rc2: decompress then run lean --error=hasSorry -DwarningAsError=true. Twelve named axiom reports PASS, standard axioms only. General integer factorial-digit identity, alignment classification, positivity, prefix arithmetic. Legendre's connection to factorial valuations, unit-block products, p-adic gamma and Gross–Koblitz not formalized.
* [Exact checker](../sims/domb_moment_tower144.py.gz), compressed blob d1b0526258b9abc038e263fa0a183dadd0b6273d; raw 6a5aef724135a221e4b3e44829b453baa8311633, SHA256 ddc24eba6b3ad68282352b3a9324c4e29bbe224417bb90e60709a8c28efe746e. Python stdlib only. Exact factorial-unit tables independently evaluate 146 prime-power cases (all primes 5..301 and powers ≤200000), checking 465,598 individual valuation formulas, all surviving split termwise congruences, inert divisibility, and the CM polynomial at the full precision for each split case. Six independent literal Domb/binomial-centering checks included. PASS.

Priority is provisional: targeted searches for centered Domb moment towers and CM unit roots found related truncated-sum results (Mao–Liu) and uncentered Domb towers along mp^r, not this exact all-precision p^r-1 centered-moment ratio. No original count, no claim of independent novelty review. The determinant bridge remains open; do not infer it from the moment theorem alone. The simpler Fermat-quotient identity is the next proof target.
