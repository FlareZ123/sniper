# Uniform quotient-15 cutoff by zero-specialized resultants (A109)

**Author-level theorem (2026-12-12):** For integers a,k,c with |a|≥2, k≠0, put q=a−1, B=1+aqk, C=ak−1, and R_j(a)=1+a+⋯+a^(j−1). Every solution of the normalized quotient-15 equation

    a^15 = 1+qB+(k−1)B(B−1)+cB(B−1)(B−a)

has |a|<2^160. The separate c=0 branch is excluded by [A58's all-signed-base quadratic theorem](quadratic-adic-agent58.md). The new proof handles all signed integer bases, not just ±3^s or prime powers. The remaining finite range is not claimed complete here. This is a Q3 arithmetic companion, not a resolution of the original closed-form question.

## 1. Exact bridge and heights

The terminal equation at arbitrary t=n+1, for a≠0,1, is equivalent to

    R_n(a) = kC [1+q(k−1+cB)].

Indeed subtract the terminal right-hand side from a^(n+1), use a^(n+1)=1+q(1+aR_n), and factor the difference as aq times the difference in the displayed adjacent identity. The same identity gives R_(n+1)=B[1+ak(k−1)+caqd] with d=kC. In particular q divides k²−k−n, kC divides R_n, and B divides R_(n+1). Every common divisor of q and kC divides n, because R_n≡n modulo q. The facts gcd(a,k)=1 and gcd(B,aq)=gcd(B,k)=gcd(B,C)=gcd(k,C)=1 follow from R_n≡1 modulo a, B=1+aqk, C=ak−1 and B=qC+a. These assertions are valid for signed a; gcd denotes nonnegative gcd.

At n=14, k²−k−14 cannot vanish, since (2k−1)²=57 is impossible modulo 5. Thus for x=|a|, y=|k|, we have x−1≤|q|≤y²+y+14. For c≠0 the adjacent identity gives

    |1+q(k−1+cB)| ≥ |q||B|−|q|(y+1)−1
    ≥ (x|q|²−|q|)y−2|q|−1 ≥ Jy,
    J=x|q|²−3|q|−1.

Also |kC|≥(x−1)y². Hence when J>0, y³≤|R_14(a)|/[(x−1)J]. In every case B|R_15 and |B|≥x|q|y−1, so y≤(|R_15|+1)/(x|q|). For x≥243 the first and third inequalities imply

    0.9√x ≤ y ≤ 1.1 x³,
    |q|≥0.99x, |B|≥0.99x²y, |C|≥0.99xy.

For the lower bound, y<0.9√x would give x−1<0.81x+0.9√x+14, false at 243 and thereafter by monotonicity of 0.19x−0.9√x−15. For the upper bound use |R_14|≤x^14/(x−1), (x−1)^2J≥0.97x^5 for x≥243 (substitute |q|≥x−1 into the increasing quadratic J), and 1/0.97<1.1³. The three divisor estimates follow directly from the definitions.

[Quotient15Bridge109.lean](../sims/Quotient15Bridge109.lean), blob 36165fc236b95ea9c6c0a9ab9ea90dd90c86a9ff, checks the exact general terminal iff, repunit congruences, adjacent divisors, quadratic congruence, overlap and gcd(a,k) unit assertion, and t=15 discriminant contradiction (nine declarations, strict Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). The height and determinant bridges below are analytic/exact arithmetic, not asserted as fully kernel-checked.

## 2. Four separate ideal families and exact verification

The separate-factor determinant improvement of [A106](split-repunit-lattice-agent106.md) motivates independent exponents h,m,u,v on q,B,k,C. For a polynomial H(A,K)=Σ c_j(A) K^j in Z[A,K], D=deg_K H, the following are sufficient membership conditions, checked by ordinary exact monic polynomial remainder in Z[A]:

* Repeated division by K²−K−14 produces remainders of degree <2, with coefficients divisible by (A−1)^(h-r) at stage r<h.
* For 0≤e<m, R_15(A)^(m−e) divides Σ_{j≥e} (−1)^(j−e) binom(j,e)c_j(A)[A(A−1)]^(D−j).
* For 0≤e<u, R_14(A)^(u−e) divides c_e(A).
* For 0≤e<v, R_14(A)^(v−e) divides Σ_{j≥e} binom(j,e)c_j(A)A^(D−j).

The first condition gives q^h|H(a,k). The second is the expansion of [A(A−1)]^D H(A,(T−1)/[A(A−1)]) in T, then T=B, so B^m divides the cleared value; B is coprime to A(A−1) at a. The third gives k^u|H(a,k). The last is A^D H(A,(T+1)/A), then T=C; C is coprime to a. All divisions are exact integer-coefficient identities, not numerical evaluations.

Since gcd(q,kC)|14 and the other factors are disjoint, the product q^h B^m k^u C^v divides LH(a,k), where L=14^max(h,u,v) if h>0 and u+v>0, otherwise 1. At a shared prime, the loss exponent is the minimum of the two weighted valuations, bounded by max(h,u,v) times the unweighted common valuation. Thus the loss covers every signed composite a.

## 3. Forced-zero height bounds

For each contiguous scale interval [α,β]⊂[1/2,3], put T=h+2m+v, s=m+u+v. Use endpoints x^α,x^β, multiplied by 0.9 at α=1/2 and 1.1 at β=3. If all monomial gaps T−i+γ(s−j) are nonnegative for γ=α,β, the ratio |LH(a,k)/(q^h B^m k^u C^v)| is bounded by the maximum over the two y endpoints, both signs of a and k, and positive/negative groups of monomial terms. The group sum is convex in log y, because it is a sum of positive exponentials. Its endpoint terms have upper bounds

    L(100/99)^(h+m+v) |c_ij| multiplier^(j−s) /
      floor(2^(b [T−i+γ(s−j)]))

for x≥2^b. All floor roots are checked by exact integer power comparisons. The final replay uses upward fixed-point rounding of every summand to a multiple of 2^−40 and strict comparison with 1 (an early return ≥1 is only a rejection of a row). Therefore every accepted polynomial has H(a,k)=0, by the integer divisibility just established. No floating-point determinant inequality is used to accept a row.

## 4. New zero-specialization obstruction

The forced-zero property permits a more efficient elimination than a bivariate resultant in A. Divide H by its common A power (a≠0); take the A=0 coefficient polynomial f(K), which is nonzero by construction. Since H(a,k)=0, a divides f(k). Remove the common power of K, legitimate because gcd(a,k)=1. **Do not remove integer content** from f.

For any pair f,g, not both constant, a divides the integer Sylvester resultant Res_K(f,g): apply the Sylvester matrix to the vector of powers of k including 1 modulo a, then its adjugate. This works over Z/aZ and with degree drops modulo primes, including composite a. Constant specialized polynomials directly give divisibility by their value. Thus |a| divides the positive gcd G of all such nonzero resultant/constant obstructions (zero values give no restriction). If 0<G<2^b, every candidate on this interval is excluded.

## 5. Reproducible certificate

The compact [source and recipe archive](../sims/q15_symbolic109.tar.gz), git blob c2a0bb29bb507fea1932a41ce1f312fdc151e427, SHA256 e34fa5d4fabc3f17574c24baf43358c738f1f58732db70b433187dab5c00e651, is self-contained with Python 3, SymPy, NumPy, GMP and a C++17 compiler:

    tar xzf q15_symbolic109.tar.gz
    g++ -O3 -std=c++17 rectlll.cpp -lgmpxx -lgmp -o rectlll
    python replay15.py recipe15_160_32.json

The recipe fixes all 31 adjacent intervals from 16/32 to 96/32 and the nullspace weighting parameters. The modular rational-reconstruction generator verifies every reconstructed row in the original integer constraint matrix; the LLL generator is untrusted. Independently of either, replay checks each explicit four-family membership and rigorous height bound, all specialized resultant gcds, and continuous interval coverage. The complete clean replay on 2026-12-12 returned 31 intervals, 129 verified forced-zero rows, all expected gcds identical, max G=6568408355712890625 (<2^63), no missing interval. Recipe SHA256 69997609d7adc0186b5f837478bd057742ba7f2e6e380504679c0a7abd0bb5b8; replayed explicit row JSON SHA256 0d3e474e6d30b93d12a59e97115fb08e7698a79aa1b4baebe43105638845df2d. The exact certificates therefore exclude all x≥2^160. The original signed-three-power branch now has the finite remainder 1≤s≤100 (3^101>2^160), not an all-exponent classification yet.

A second nonauthor review and external novelty/source clearance remain necessary. In particular this manuscript is not claiming an internally verified solution of Q3 or a new counted original.
