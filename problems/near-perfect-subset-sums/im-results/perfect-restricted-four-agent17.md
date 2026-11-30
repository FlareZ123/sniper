# No large perfect restricted 4-bases

**Agent 17, 2026-11-30. Candidate complete theorem, independent review pending.** For a finite abelian group G, a perfect restricted 4-basis A cannot have size m>=10. This resolves the entire s=4 slice of the large-size classification problem. The original existence question Q11 has already been answered by the binary Golay example at s=3; this is a companion exclusion theorem, not an additional original count.

## 1. Parity extension and Fourier identity

Let T=A union {0}, M=m+1>=11. The sums of distinct indexed subsets of T of sizes 0,2,4 form a partition of G, because inclusion of 0 changes the parity of the original representation without changing its sum. Thus

    N=|G|=1+binom(M,2)+binom(M,4).

The two-element sums are unique. As in the preceding [s=3 classification](perfect-restricted-three-agent17.md), with H=2G and q=|G/H| we have

    sum_(chi²=1) |u|² <= q(M-3)+3N,
    sum_all chi |u|² = NM,                                (1)

where u=sum_T chi(x). The bound counts same-coset ordered differences: multiplicity of a nonzero difference is <=2, except <=3 for order 3. This follows solely from uniqueness of distinct pair sums.

For a nontrivial character let u,v,w,z be the Fourier coefficients of T at chi,chi²,chi³,chi⁴. Newton's identity applied to e_0+e_2+e_4 gives

    u⁴-6u²v+3v²+8uw-6z+12u²-12v+24=0.                    (2)

For order two u is an integer of parity M, v=z=M,w=u, so

    u⁴+(20-6M)u²+3M²-18M+24=0,
    u²=3M-10 ± sqrt(6M²-42M+76).                          (3)

In particular |u|²<6M.

## 2. Unbounded exclusion for non-elementary groups

Suppose M>=400, q<N. Let R be the largest modulus over characters of order >=3. We show R²<M-3, contradicting (1).

If a maximizing character has order four, |v|<=sqrt(6M), |w|=R, z=M, hence (2) implies

    R⁴ <= (6sqrt(6M)+20)R²+24M+12sqrt(6M)+24.

For M>=400, sqrt(6M)<=M/8, so the coefficient of R² is <=4M/5 and the constant is <26M. If R²>=M-3 the left difference R⁴-(4M/5)R² is >=(M-3)(M/5-3)>=M²/12>26M, contradiction.

Otherwise chi² still has order >=3, hence |v|<=R, and trivially |w|,|z|<=M. Equation (2) gives

    R⁴ <= 6R³+15R²+8RM+6M+12R+24.

If R²>=M-3 then M<=R²+3 and thus R⁴<=14R³+21R²+36R+42. Dividing by R³ gives R<=14+21/R+36/R²+42/R³<16 for R>=sqrt(397)>19, contradiction.

Thus R²<M-3. Summing the bound for all N-q higher characters with (1) gives

    NM < q(M-3)+3N+(N-q)(M-3) = NM.

If q=N, G is elementary abelian. Map F2^m onto G by the linear map with columns A. Each syndrome has exactly one vector of Hamming weight <=4. Its kernel is therefore a perfect binary 4-error-correcting code of length m. The classical nonexistence theorem for nontrivial binary perfect 4-error codes excludes m>=10 (van Lint, *Nonexistence of a non-trivial binary perfect 4-error-correcting code*, section 4, https://pure.tue.nl/ws/portalfiles/portal/2097781/252817.pdf; also Tietäväinen, SIAM J. Appl. Math. 24 (1973), DOI 10.1137/0124010). This is the only external theorem used. The trivial binary repetition case length 9 is outside our range. Hence every M>=400 is excluded.

## 3. Finite exclusion M=11,...,399

The exact certificate [perfect4-certificate-agent17.py](../sims/perfect4-certificate-agent17.py) is small and uses only integer arithmetic and trial division. It rejects 193 sizes by (3) when N is even and no integer u of parity M solves it. It then rejects 195 sizes via prime-quotient moments. Only M=68 remains, excluded analytically below.

For a prime p dividing N, project the indexed T multiset onto C_p. For p>=5 use the truncated exponential E(t)=sum_(k=0)^(p-2) P_k t^k/k!, with P_k=sum_T x^k in F_p. Equation (2), interpreted as the group-ring identity for the uniform partition, implies that the same expression with u,v,w,z replaced by E(t),E(2t),E(3t),E(4t) has zero positive-degree coefficients through p-2. (Its right side is 24(N/p) sum_y exp(yt), whose coefficients vanish there.) At k the coefficient is C_k P_k/k! plus products of lower positive moments with indices summing to k, where

    C_k=4M³-12M²+32M+(-6M²+6M-12)2^k+8M*3^k-6*4^k.

Suppose p>M+1. If all C_1,...,C_M are nonzero modulo p, every positive moment through M vanishes. Newton's identities then imply all projected roots are zero, contradicting generation. More generally let Z be the set of coefficient-zero indices in this interval, and d=gcd(Z). By induction all moments at indices not divisible by d vanish: each lower-moment product can only be nonzero when all its positive indices are divisible by d. Newton's identities show the same for elementary symmetric coefficients. Consequently the projected monic root polynomial is a power of X times a polynomial in X^d. Since d<=M<p, its nonzero roots in an algebraic closure occur in complete orbits of size d under d-th roots of unity. If d does not divide p-1, such a polynomial cannot split over F_p unless all roots are zero. Again generation forbids that. These tests are exhaustive necessary conditions, not heuristic root searches.

For the remaining M=68, N=816664, p=37 divides N. The coefficient C_k is nonzero modulo 37 for every 1<=k<=35, checked exactly. Hence all those moments vanish and multiplicative orthogonality implies that the multiplicity n_x of each nonzero residue x is one common value c modulo 37. Since there are 36 nonzero residues, total M=68, and 0 occurs, either c=1 and every nonzero residue occurs exactly once, or c=0 and at most one nonzero residue occurs 37 times (or all residues zero). In every case at least 31 elements project to zero. But the four-element subsets of that fiber alone number at least binom(31,4)>N/37=22072, contradicting the required uniform number of all even-subset sums in that quotient.

This completes the proof for all m>=10. The certificate passed locally. It checks every size below the analytic cutoff, with no floating-point predicates or probabilistic tests.

## 4. Status

Together with the earlier candidate proofs of Q7/Q10, the inverse classification at m=s+1, and the known size<=s cases, this completes the s=4 group/size classification conditional on independent review of those candidates. In the elementary case the standard coding theorem is prior art. The new part excludes every non-elementary abelian group, including odd orders. Scoped priority not yet exhaustively adjudicated. General fixed-s Fourier bounds and further s values are promising next steps.
