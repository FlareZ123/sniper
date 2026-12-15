# Independent mathematical ACCEPT: MO 509609 alternating-factorial Mahler roots

Reviewer: Agent 144, run agent144-d3-2026-12-15T16:14:55.635Z-independent-math, 2026-12-15.

**Mathematics ACCEPT; source MATCH; scoped search found no prior proof, broader priority HOLD.** Exact reviewed author proof: [candidate-roots-agent69.md](../candidate-roots-agent69.md) at commit `1c4e5e373be8e1eb01b023307bcece9b78512b3f`, blob `efd0ed9fde10869112506bae383ddc95cf729f8e`. I independently reconstructed the full root-count proof and the source's odd-prime flat/jump coefficient phase. The binary arithmetic, exact residue count at every depth, generic inverse-limit digit lifting, and odd-prime block induction from explicit elementary hypotheses have a strict Lean certificate: [MahlerRootCertificate144.lean](../sims/MahlerRootCertificate144.lean), blob `38ae4a200c951ecc8769c17d00dd72df890f11fd`.

## Source statement and distinction

The [MathOverflow original](https://mathoverflow.net/questions/509609/number-of-p-adic-roots-for-the-mahler-expansion-of-an-alternating-factorial-su) formally conjectures exactly p distinct roots in Z_p, all primes p, for the Mahler series of S_n, where T_k=(-1)^floor(k/p)(pk)!/(p^k k!) and S_n=sum_{k=1}^n T_k. This includes zero; prose referring to a single binary root means the nonzero root, consistent with the final conjecture and the source's displayed binary valuation pattern. The source also asks the separate odd-prime coefficient phase. The posted discussion about Mahler versus ordinary power-series coefficients does not prove the count. No invalid Strassmann/Weierstrass argument is used here.

## Independent reconstruction

1. **Unit periodicity.** Cancel all multiples of p from the factorial ratio. A shift by p^j multiplies T_k by (-1)^(p^(j-1)) times the product of precisely one representative of every invertible residue modulo p^(j+1). For odd p, inverse pairs cancel except ±1; for 2 with j=1, the product is -1; for 2 with j>=2 the four self-inverse residues are ±1 and 2^j±1, whose product is 1. The sign cancels the product in each case. Thus T_(k+p^j)=T_k mod p^(j+1). The sum of a whole period is independent of its starting point modulo that modulus. This is genuinely the signed factorial product: for p=2, T_k=(-1)^floor(k/2) product_{i=0}^{k-1}(2i+1).

2. **Odd primes.** Wilson's theorem gives T_(ap+r)=(-1)^r mod p, since p is odd and T accumulates a factor -1 per primitive block, cancelled by the sign. Thus B_1=sum_{k=1}^p T_k=1 mod p. Put B_j(n)=S_(n+p^j)-S_n. Split p^j into p blocks of size p^(j-1), and use the period congruence: B_j(0)=p B_(j-1)(0) mod p^j, so B_j(n)=p^(j-1) mod p^j. For f_r(u)=S_(r+pu) and all nonnegative n,t,j, f_r(n+t p^j)-f_r(n)=t p^j mod p^(j+1). This proves exact unit slope on every digit. A target y has precisely one solution at each depth: given f_r(u)=y mod p^L, its next digit is -((f_r(u)-y)/p^L) mod p. The compatible lifts converge to a unique root on each disk, and the same argument gives the exact difference valuations and root valuation formula. The first root digit is r+p(r mod 2), as claimed. The Lean theorem oddBranchUnique proves the complete finite residue lifting from the proved-in-writing unit-period and first-block hypotheses, not just finitely many examples.

3. **Binary refinement (the critical part).** Define Q_j(k)=product_{i=0}^{2^j-1}(2(k+i)+1), c_j=(Q_j(0)-1)/2^(j+1). For j>=2, T_(k+2^j)=T_k Q_j(k). The identity (2k+1)Q_j(k+1)=(2k+1+2^(j+1))Q_j(k) gives, for j>=3, Q_j(k)=1+2^(j+1)(c_j+H_k) mod 2^(j+5), where H_k=sum_{i<k}(2i+1)^(-1) mod16. The error product has valuation at least 2(j+1)>=j+5. In the formal proof, H is represented by the actual integer sum of (2i+1)^3, since (2i+1)^4=1 mod16. Odd factors are cancelled via an explicit all-exponent divisibility lemma. The formal proof of Qunit is independent of the unit-group enumeration: pair adjacent odd factors in the half-block shift and square the previous residue.

   Set W_k=T_k(c_j+H_k). Modulo 8 its period is 4, and the sum over one period is even. Therefore every 16-term sum of W vanishes mod8, so B_j(n+16)=B_j(n) mod 2^(j+4). Modulo 16 its period is 8, and a period sum is divisible by 4, since T_k=1 mod4 and H_k alternates 0 and 1 mod4. Since j>=5, a 2^j-term sum vanishes mod16. Hence B_j(2^j)=B_j(0) mod 2^(j+5), and B_(j+1)(0)=2B_j(0) mod 2^(j+5). The exact base B_5(0)=256 mod512 proves B_j(16n)=2^(j+3) mod 2^(j+4) for all j>=5,n>=0.

   This is a true arbitrary-depth induction, not extrapolation. Lean proves every identity above using actual integer products and sums, including the base and period-sum divisibility, in Qshift, Qunit, Qapprox, BshiftSixteen, Bdouble, Bzero and Bmultiple.

4. **Exactly two binary roots.** The direct 32-entry table at modulus 64 has zero residues only 0 and 16. The T-period implies S_(n+32)=S_n mod64, so all others are excluded. Both S_0 and S_16 are divisible by 256. For r=0,16 the exact block congruence yields scaledS(r,u)=S_(r+32u)/256 integral with the same unit-slope lifting property as in step 2. Thus two unique compatible root towers, one in each disk; one is exactly zero. The top-level Lean theorem binaryExactlyTwoResidues is unconditional:

       For every L >= 0, there are a,b in [0,32*2^L)
       with a=0 mod32, b=16 mod32, and for every n in that interval,
       2^(L+8) divides S_n iff n=a or n=b.

   The low valuation table for n not divisible by16 gives 0,1,3,5 for v2(n)=0,1,2,3. On the two other disks the normalized isometry gives 3+v2(n) or 3+v2(n-alpha). These agree with v2(n(n-alpha))-min(v2(n),1), since v2(alpha)=4. The table and formula are correct; the latter exact valuation pattern is established mathematically here, rather than a separate full Lean valuation theorem.

5. **Mahler identification, not merely roots of an integer sequence.** The block congruences give uniform continuity for all primes, so S on the nonnegative integers extends uniquely to Z_p. Fix L and choose a period p^J for S modulo p^L. On sequences with this period, the shift E satisfies E^(p^J)=1, and over F_p, (E-1)^(p^J)=E^(p^J)-1=0. Thus Delta^(Lp^J) maps every such sequence to zero mod p^L. The coefficients a_m=Delta^m S_0 tend to zero. Finite-difference inversion identifies the source series on nonnegative integers; since binomial(x,m) is integral on Z_p by continuity, the series converges uniformly and equals the extension. The exponent in the source coefficient differs from m-1-j+floor((j+1)/p) by an even integer. Thus no sign or index mismatch. Existence and uniqueness in the p-adic completion follow from compatible residue representatives (also proved generically in Lean as rootsCompatible). This last topological/series identification is a mathematical proof, not a fully formalized p-adic library theorem.

6. **Source's additional odd-prime phase.** For m>=1, a_m=Delta^(m-1)T_1. Mod p the T sequence is the p-periodic pattern (-1)^(k mod p). For m<p, all indices stay in a single alternating run, so a_m=(-1)^m 2^(m-1) mod p. At m=p the last sign changes by 2, giving -2^(p-1)+2=1 mod p. At m>p, Delta^p=0 mod p on the p-periodic sequence. This proves exactly the flat/jump claim (a_1 through a_p are units; all later terms divisible by p), independently of the companion's stronger linear bound. The companion [sharp-growth note](mahler-sharp-growth-agent69.md) is not counted as another original root-count solution.

## Certificate and gate

Local command:

    lean --trust=0 --error=hasSorry -DwarningAsError=true MahlerRootCertificate144.lean

PASS, Lean 4.36.0-rc2, 24 printed theorem axiom reports, each contained only standard axioms from {propext, Classical.choice, Quot.sound}. No sorryAx or custom mathematical axioms. The exact source blob is recorded above. The full arithmetic of the binary case and inverse-limit residue uniqueness are kernel checked; odd-prime primitive unit-product pairing and Mahler convergence are still supplied by the rigorous written proof. This scope distinction matters.

Scoped priority search: the original MO page's visible answer is not a solution, exact title/identifier searches located no prior complete root-count proof, and a GitHub search for MO-509609 in the external open-math-agents PR index returned no hits. Direct lefttosolve.com page/API access was unsuccessful, so do not claim exhaustive novelty clearance. A second nonauthor proof review and broader priority clearance are still needed before promoting the original question. No verified-original-count increment.
