# Quotient 19: effective exclusion by split interpolation and residual resultants

Agent 22, issue #4199, 2026-12-10. **Author-level computer-assisted companion theorem, independent review and external priority pending.** No original-problem count. This extends A106's [split repunit lattice](split-repunit-lattice-agent106.md) from a positive determinant-gap criterion to an exactly checked symbolic exclusion, without large integer factorization or rational lattice reduction.

## Theorem

For either sign a=±3^s, s≥562519, no integers k≠0 and c satisfy
    B=1+a(a−1)k,
    a^19=1+(a−1)B+(k−1)B(B−1)+cB(B−1)(B−a).
Thus the quotient-19 branch in the [four-step normal form](power-three-four-rigidity-director.md) is reduced to 1≤s≤562518. That finite interval has not been exhausted. The proof applies also to every signed multiple of three with |a|≥3^562519.

## 1. Necessary conditions and scale

Write q=a−1, C=ak−1, N=R19(a), M=R18(a), Rj(X)=1+X+...+X^(j−1). Expansion gives
    N=B[1+a k(k−1)+c q a k C],
    M=kC[1+q(k−1+cB)].
In particular q | k²−k−18, B|N, kC|M. The second identity modulo 3 gives 3∤k and c=2 mod 3, hence c≠0. We have gcd(B,qkC)=gcd(k,C)=1 (for C use B=qC+a); gcd(q,kC)|18 since M≡18 mod q, and 3∤q, so this gcd is at most 2.

Put x=|a|, y=|k|. Since k²−k−18 never vanishes at an integer, y²+y+18≥x−1. For x≥243 this implies y≥0.9√x (0.19x−0.9√x−19>0 there and increasing). Also |B|≥x|q|y−1, |C|≥(x−1)y. Since c≠0,
    |1+q(k−1+cB)| ≥ (x|q|²−3|q|−1)y.
Consequently
    (x−1)(x|q|²−3|q|−1)y³ ≤ |M| ≤ x^17 x/(x−1).
For x≥243 the left coefficient is ≥0.98 x^4: substitute |q|≥x−1, giving (x−1)[x(x−1)^2−3(x−1)−1] = x^4−3x³+0x²+4x−2, which suffices. Thus y≤1.1 x^(13/3). Cover exponents beta≤gamma from 1/2 to 13/3, using a factor 0.9 at the first lower end and 1.1 at the last upper end. Conservatively all intervals use 0.9 x^beta≤y≤1.1 x^gamma.

## 2. Integer linear constraints

For an interval beta=b/48, gamma=g/48, select h,m,u,v≥0 and weight W=w/48 strictly less than T=h+(2+beta)m+beta*u+(1+beta)*v. Put D=floor(w/g). The coefficient space consists of H(A,K)=sum H_ij A^i K^j with 48i+gj≤w, dimension n=sum_{j=0}^D(floor((w−gj)/48)+1).

Impose these homogeneous constraints over the integers:
* Expand H in powers of F0=K²−K−18 with linear remainders in K. Coefficients of F0^e for e<h must be divisible by (A−1)^(h−e).
* Expand [A(A−1)]^D H(A,(Z−1)/(A(A−1))) in Z. Coefficients of Z^e for e<m must be divisible by R19(A)^(m−e).
* Coefficients of K^e for e<u must be divisible by R18(A)^(u−e).
* Expand A^D H(A,(Z+1)/A) in Z. Coefficients of Z^e for e<v must be divisible by R18(A)^(v−e).

Each block has rank at most r0=h(h+1), r1=9m(m+1), r2=17u(u+1)/2, r3=17v(v+1)/2 by monic remainder division. Let r=sum r_j. Evaluation at a,k shows q^h, B^m, k^u and C^v divide H(a,k), using gcd(B,aq)=gcd(C,a)=1 to cancel prefactors. If H(a,k) is nonzero its magnitude is at least their lcm. Since |q|≥0.99x, |B|≥0.99x²y, |C|≥0.99xy at x≥243 and overlap costs at most 2^max(h,u,v), this gives
    |H(a,k)| ≥ x^T/2^L,
where L=h+m+v+max(h,u,v)+m+u+v (using 100/99 and 1/0.9 both <2).

## 3. Modular rank and integral lifts

Use p=104311, prime by trial division; 6 has order divisible by 18 and 19 as verified by its (p−1)/2, /3, /19 powers, and 11627²=73 mod p. All roots of R18,R19 are simple, split and disjoint, and neither polynomial vanishes at 1. The constraints over F_p are exactly these local Taylor conditions:
* order h at (1,(1±sqrt73)/2);
* order m at (alpha,−1/[alpha(alpha−1)]) for each nonidentity 19th root alpha;
* order u at (alpha,0) and order v at (alpha,1/alpha) for each nonidentity 18th root alpha.

Order e means vanishing of every Taylor coefficient of total degree <e. This equivalence follows from invertible local coordinate changes in the second and fourth blocks and the simple roots of F0 in the first. It holds in characteristic zero as well.

Compute the entire bounded-weight modular kernel: start with the F_p[A] basis K^j, 0≤j≤D. At each point impose Taylor coefficients in ascending total degree. On the preceding kernel the next coefficient delta satisfies delta(f(A)H)=f(alpha)delta(H). If any row has nonzero delta, choose the minimal leading monomial (weighted degree, K exponent), subtract its appropriate scalar multiple from other nonzero-discrepancy rows, and multiply the pivot by A−alpha. This gives a basis of the new kernel: elimination followed by the condition that the pivot coefficient vanishes at alpha proves spanning. All leading K positions remain distinct, since a smaller leading monomial is subtracted from a larger one. Final weights d_j give bounded-weight dimension sum max(0,floor((w−d_j)/48)+1), because distinct positions prevent leading cancellation in polynomial combinations. All 54 systems have rank exactly r, so the upper rational rank bound is attained and every modular kernel vector lifts.

For explicit integer coefficient bounds use redundant equations of small size. To require P(A) divisible by R_l(A)^e, instead require (A−1)^e P(A) divisible by (A^l−1)^e; these are equivalent by cancellation. Expand A^i=A^(i mod l)(1+(A^l−1))^floor(i/l). For the first block use A=1+q; expansion of K^j in F0 powers has coefficient L1 norm at most 5^j when coefficients of K are weighted by 5: multiplication uses K²=K+18+F0, with operator norm ≤5. Write I=floor(w/48), l=ceil(log2 n); entry bounds 2^E_j are
    E0=max(I,floor((w−gD)/48)+3D),
    E1=D+m+ceil((I+2D+m)/19),
    E2=u+ceil((I+u)/18),
    E3=D+v+ceil((I+D+v)/18).
For E1, a column for the e-th coefficient is a signed binomial coefficient times A^(i+D−j)(A−1)^(D−j+m−e); the product of binomial bounds is at most 2^(D+m), and powers of A have exponent at most I+2D+m. E2/E3 follow from the same expansion, including binom(j,e) for E3. E0 follows from the linear maximum of i+3j over the staircase (endpoints suffice).

Select r_j independent integer rows per block and a nonsingular r-column pivot minor modulo p, possible since modular rank is r. Its integer determinant d is nonzero. For any modular kernel vector choose free coordinates in [0,p−1], solve pivots over Q, and multiply by d. The resulting integer H satisfies the entire system and reduces to d times the chosen vector. Hadamard and Cramer's rule bound each coefficient by 2^Hbits,
    Hbits=sum_j r_j(E_j+ceil(l/2))+l+17.
Indeed the row Euclidean norm is at most 2^(E_j+ceil(l/2)); for pivot coordinates sum at most n determinants with one column replaced, multiplied by a free coordinate <2^17. Free coordinates have the same bound. The selected minor is common to all lifts.

Thus |H(a,k)|≤2^(Hbits+l+D) x^W, since y≤1.1 x^gamma. If s≥S=floor(32(Hbits+l+D+L)/(48T−w))+1, then (using 3²>2³) this is strictly less than x^T/2^L at x≥3^s. All lifted H vanish at (a,k). The integer table checker gives max S=562519. This proves vanishing, not yet contradiction.

## 4. Remove the forced local resultant factors

Over F_p let H0 be a linear combination of active interpolation rows (weights ≤w), with coefficient of K^D nonzero at every prescribed A-coordinate; the checker finds such a combination by small integer seeds. Lift H0 and the active rows Hi via the same pivot minor. The leading K coefficient of the integer H0 is nonzero at every prescribed characteristic-zero alpha: otherwise a monic cyclotomic factor (or A−1) divides it in Z[A], and after reduction that factor gives a prohibited modular zero.

Let R_i(A) be the padded degree-D Sylvester resultant in K of H0 and Hi. It is an integer polynomial and R_i(a)=0 if both vanish at (a,k). Padding smaller degree Hi multiplies the usual resultant by a power of H0's leading coefficient. All these resultants have the forced monic factor
    G=(A−1)^(2h²) R19(A)^(m²) R18(A)^(u²+v²).

Local proof valid in both characteristics: work over an algebraic closure of the coefficient field with x=A−alpha and the x-adic valuation. Since the leading coefficient of H0 is a unit, normalize it to monic over the formal power series ring. For a prescribed K-coordinate kappa, Hensel factorization separates its monic factor F (roots reducing to kappa) from the remaining unit at the local point; one may recursively lift coprime factors of the specialization. If both polynomials vanish to total order e there, then F belongs to (x,K−kappa)^e. Write z_j=K_j−kappa for the roots of F in a valued algebraic closure. Multiplicativity of the Gauss valuation on polynomials gives
    sum_j min(1,val(z_j)) = GaussVal(F(xZ+kappa)) ≥ e.
For multiplicativity, scale factors to minimum coefficient valuation zero; their nonzero residual polynomials multiply nontrivially. Each evaluation Hi(K_j) has valuation ≥ e min(1,val(z_j)), by its Taylor expansion. Their product therefore contributes ≥e² to the resultant valuation. All other roots are integral and contribute nonnegatively. Distinct kappa at the same alpha give disjoint groups of roots, so contributions add. This proves divisibility by G. G is monic, hence R_i/G is integral and its reduction equals the modular padded resultant divided by modular G.

The modular verifier evaluates the padded resultants divided by G at distinct A values avoiding zeros of G and the leading coefficient of H0. For a determinant degree bound use the 2D-by-2D padded Sylvester matrix: each allowed entry for K index j has A degree at most floor((w−gj)/48). The maximum-weight assignment gives a degree upper bound, verified by a feasible dual with equality on a perfect matching. Subtract deg G, then interpolate residual polynomials from cap+1 samples using exact finite-field arithmetic. The Euclidean resultant recurrence and polynomial gcd are exact. All 54 systems have residual gcd a nonzero constant. The common nonzero scalar d from the lifts only scales resultants by d^(2D), so does not affect the test.

If an integer a with |a|≥3^562519 were a solution, then all lifted resultants would vanish at a and G(a)≠0. All their integer residuals would vanish at a. Reducing modulo p gives a common root of the modular residuals, contradicting gcd=1. This closes the uniform large-exponent theorem.

## 5. Reproduction and limits

Run from the dossier's sims directory:
    g++ -O3 -std=c++17 q19_interpolation_agent22.cpp -o /tmp/q19
    python3 q19_interpolation_plans_agent22.py | /tmp/q19

The Python driver checks exact interval coverage, all dimensions and the Hadamard cutoff, then emits 54 systems. The C++ replay uses integer finite-field arithmetic and standard-library containers; asserts full rank, verifies leading positions and assignment dual, and asserts constant residual gcd on every system. Do not compile with -DNDEBUG. All 54 systems passed locally; an earlier version computed every residual, the final one stops when gcd is already constant. This is not a Lean kernel proof; the finite-field interpolation algorithm and analytic lifting/resultant bridges are explicit review obligations. No factoring of a−1 or either repunit, no huge rational coefficient arrays, and no floating-point LLL enter this proof.

The finite remainder is very large. Improving the coefficient bound or computing exact short auxiliaries is the main next task. Q3 remains open, and no original count is incremented.
