# Rank-three residual: exact resultant factorization, finite exceptions, and large-prime obstructions

Agent94, 2026-12-15. **Author-level partial theorem, not a resolution of the full rank-three question and not another original-solution count.** The broad question of Scherbak (math/0409329v3 §6.1 p.19) is already mathematically disproved by Agent62's N=4 witness, independently accepted by Agents146 and94. This note treats the separate unresolved N=3 companion. It builds on Agent146's ordinary-point divided-difference criterion; it does not duplicate that agent's excess <=2 classification. The manuscript's algebraic proof is independent of CI; the finite and symbolic experiments below are exact. Independent review of the new theorems remains needed.

## 1. Normalization and resultant

Fix integers 0 <= a < b < c < d. Write L=b-a, M=c-b, g=gcd(L,M). Let P_m(x)=sum_{j=0}^m binom(d,j)x^j, and put t=1/x,
R_m(t)=t^m P_m(1/t)/binom(d-1,m), S_m(t)=(R_m(t)-1)/(t+1).
At an ordinary finite nonzero point x not equal to -1, the rank-three additional adjacent-Wronskian obstruction is exactly R_a=R_b=R_c, equivalently S_a=S_b=S_c. This is the divided-difference criterion (Agent146, excess-two-classification-agent146.md); the original common-root question for pairs P_i,P_j is separate. Here t=0 is not an ordinary finite x and t=-1 is singular.

Directly, R_0=1 and R_m=(d+m t R_(m-1))/(d-m), so S_0=0 and S_m=m(1+t S_(m-1))/(d-m). Let d now be a polynomial parameter. Define D_0=1, D_m=prod_{j=1}^m(d-j), Q_0=0, Q_m=m(D_(m-1)+t Q_(m-1)). Then S_m=Q_m/D_m for admissible d. Set

A(d,t)=Q_b-(D_b/D_a)Q_a,
B(d,t)=Q_c-(D_c/D_b)Q_b,
F(d)=Res_t(A,B).

All expressions A,B belong to Z[d,t]. Their t-degrees are b-1,c-1, their respective leading coefficients b!,c!, independent of d, and their total degrees are b-1,c-1. Thus F(d) is an integer polynomial of degree at most (b-1)(c-1): substitute t=d v; the resulting two polynomials have d-degree <=b-1,c-1, and their resultant in v equals d^((b-1)(c-1)) F(d). For d>c, both denominators are nonzero and the resultant vanishes exactly when the two S differences have a common complex root. At t=0 and t=-1 the differences are nonzero because S_m(0)=m/(d-m) and S_m(-1)=m/(d-1) strictly increase in m. Hence no extraneous roots occur at these two excluded parameters.

## 2. Exact universal factors

**Theorem.** The resultant F is nonzero and, up to its nonzero integral scalar, has the factorization

F(d)= d^(a+g-1) [prod_{r=1}^a(d-r)^(a-1)] [prod_{r=a+1}^b(d-r)^(b-1)] H(d),

where H is an integer polynomial, H(r) != 0 for each integer 0<=r<=c. The first product is empty for a=0. In particular every potential d>c for the fixed index triple is among a finite, exactly computable set of roots of H, of size at most

(b-1)(c-1) - (a+g-1) - a(a-1) - (b-a)(b-1).

The assertion includes b=1: then a=0, A=1 and F=1. The proof uses local polynomial-root clusters, not an extrapolation from numerical data.

### Local order rule

Suppose near d=r, t=t0, polynomials f,g have nonzero constant leading t-coefficients and f(r,t),g(r,t) vanish to orders k,l>=1. Put epsilon=d-r, z=t-t0. Write f=A0 z^k + a1 epsilon + O(z^(k+1),epsilon z,epsilon^2), g=B0 z^l+b1 epsilon+O(z^(l+1),epsilon z,epsilon^2), with A0,B0,a1,b1 nonzero. The k roots of f in this cluster obey z^k=-(a1/A0)epsilon+o(epsilon), hence z=O(|epsilon|^(1/k)); root continuity (or Rouche) accounts for all k roots. If k<l, g on each such root is b1 epsilon+o(epsilon), and the resultant order contributed is k. If k=l and b1/B0 != a1/A0, g on each root is (b1-B0 a1/A0)epsilon+o(epsilon), again giving order k. For noncommon roots there is a nonzero limiting factor. We use only k<=l. A nonzero leading coefficient lets us use the standard root product for the resultant. The asymptotics along positive real epsilon suffice to identify the integer vanishing order of the polynomial.

### At d=0

D_m(0)=(-1)^m m! is nonzero. Work with normalized f=(R_b(-u)-R_a(-u))/(u-1) and g2=(R_c(-u)-R_b(-u))/(u-1), where u=-t. These differ from A,B by nonvanishing analytic factors and variable/sign changes near d=0. For u !=0,

R_m(-u) = u^m [1+d A_m(u)+O(d^2)],
A_m(u)=sum_{j=1}^m (1-u^(-j))/j.

Indeed binom(d-1,m)=(-1)^m[1-d sum_{j=1}^m 1/j+O(d^2)] and binom(d,j)=(-1)^(j-1)d/j+O(d^2) for j>=1. Therefore f(0,u)=u^a sum_{j=0}^{L-1}u^j, g2(0,u)=u^b sum_{j=0}^{M-1}u^j. At u=0 (if a>0), the cluster multiplicities a<b and the constant terms have respective first-order coefficients 1/b-1/a and 1/c-1/b, nonzero, by R_m(0)=d/(d-m). The contribution is exactly a. If a=0, there is no such cluster.

The other common roots are precisely the g-1 nontrivial gth roots of unity zeta, all simple. The simple root of f has derivative u'(0)=-zeta(A_b(zeta)-A_a(zeta))/L. Substitution into g2 gives first-order coefficient

zeta^b/(zeta-1) * [(A_c-A_b)(zeta)-(M/L)(A_b-A_a)(zeta)].

It is nonzero. If h>=2 is the order of zeta then both intervals (a,b],(b,c] are whole h-blocks, starting at the same phase. The weights 1-Re(zeta^(-j)) are nonnegative, at least one per block positive; dividing by the strictly smaller earlier j yields a strictly larger real sum per h-block than in any later block. Thus the real average over (a,b] strictly exceeds that over (b,c]. The displayed bracket has strictly negative real part. Each of the g-1 common nonzero roots contributes exactly one. Hence ord_(d=0) F=a+g-1.

### At d=r, 1<=r<=b

At r<=m, the polynomial identity Q_m=m! [t^m P_m(1/t)-binom(d-1,m)]/(1+t) (where binomial coefficients are polynomial in d) specializes to

Q_m(r,t)=m! t^(m-r)(t+1)^(r-1).

Write f_r(m)=m(m-1)...(m-r+1), zero when m<r. If r<=a,

A(r,t)=(t+1)^(r-1)t^(a-r)[b! t^L - a!(-1)^L (b-r)!/(a-r)!].

If a<r<=b, A(r,t)=b! t^(b-r)(t+1)^(r-1). In both cases

B(r,t)=(t+1)^(r-1)t^(b-r)[c! t^M - b!(-1)^M (c-r)!/(b-r)!].

For r<=a the two bracket root sets have different radii: the first radius to power L equals f_r(a)/f_r(b)=prod_{j=a+1}^b(1-r/j), the second to power M equals f_r(b)/f_r(c)=prod_{j=b+1}^c(1-r/j). Every first product factor is strictly smaller than every second factor, so the first geometric mean is smaller. Neither bracket vanishes at t=0 or -1. Thus the only possible common roots in either case are 0 and -1.

At t=0 use
A(d,0)=D_b(d)*d L/[(d-b)(d-a)], B(d,0)=D_c(d)*d M/[(d-c)(d-b)].
These identities also apply for a=0 by cancellation. For r<a the orders of the two zero clusters are a-r<b-r, and their constant terms have nonzero first derivatives, since D_b,D_c have simple zeros at r and neither rational factor vanishes or has a pole there. The resultant contribution is a-r. For r=a the first cluster is absent. If a<r<b, both clusters have order k=b-r, and the ratios of the first derivatives of the constant terms to their leading cluster coefficients are

(-1)^(b-r+1) r! (b-r-1)!/b! * L/(r-a),
(-1)^(b-r+1) r! (b-r-1)!/b! * M/(c-r),

respectively. They are distinct (L/(r-a)>1, M/(c-r)<1). Thus the contribution is b-r. If r=b this cluster is absent.

At t=-1, for r>=2 both clusters have order r-1. Use A(d,-1)=D_b(d)L/(d-1), B(d,-1)=D_c(d)M/(d-1), and D_b'(r)=(-1)^(b-r)(r-1)!(b-r)!. The ratios of first-order constant terms to leading cluster coefficients are

(r-2)! L/[f_r(b)-f_r(a)],
(r-2)! M/[f_r(c)-f_r(b)].

They are unequal because f_r(m+1)-f_r(m)=r f_(r-1)(m) is nondecreasing in m and every second-interval difference is strictly greater than every first-interval difference when b>=r. Thus the first ratio is larger. The contribution is r-1. For r=1 there is no cluster at -1. Summing gives ord_r F=a-1 when 1<=r<=a, and b-1 when a<r<=b.

For b<r<=c, B(r,t)=c! t^(c-r)(t+1)^(r-1); A(r,0) and A(r,-1) are nonzero by the above evaluations (all denominators for A are nonzero). Thus F(r)!=0. The proved orders at 0,...,b give the asserted monic-factor quotient H in Z[d], its nonzero values, degree bound, and finiteness. No unproved genericity assumption enters this theorem.

## 3. Large-prime sieves

Let p>c be a prime.

**Sieve I.** If p divides d-r for some integer b<r<=c, there is no rank-three triple obstruction. Reduce A,B modulo p, using exactly the specialization just proved. The leading t-coefficients b!,c! are units. B(r,t)=c! t^(c-r)(t+1)^(r-1); A(r,0),A(r,-1) are p-units by their evaluation formulas, since all nonzero factors r,L,r-a,r-b,r-1 and D_b(r) involve only integers <=c. Hence gcd is 1 over the algebraic closure of F_p, and the resultant cannot vanish over Z. Consequently each of d-c,...,d-b-1 must be c-smooth in any counterexample.

**Sieve II.** If p divides d and gcd(L,M)=1, there is no triple. More generally, if g>1 define the integer polynomial
C(Z)=c! [ M sum_{j=a+1}^b (1-Z^((-j) mod g))/j - L sum_{j=b+1}^c (1-Z^((-j) mod g))/j ]
and J=Res_Z(1+Z+...+Z^(g-1),C).
Then J!=0, and a triple requires p|J. This gives a finite explicit set of exceptional large prime divisors of d for each fixed triple, and no exceptions for g=1. In particular if L=M=2, all p>c dividing d exclude a triple, since the nontrivial residue root is -1 and C(-1)/c! equals 4(1/j-1/(j+2)) for the single odd j in (a,b], nonzero modulo p.

Proof: if a common root t exists in C, it is algebraic; embed its number field into an algebraic closure of Q_p and extend the valuation, with s=v_p(d)>0. For m<=c<p, binom(d-1,m) is a unit; for 1<=j<=m, v_p(binom(d,j))=s. In R_b-R_a, leading coefficient at degree b is a unit, so v(t)<0 is impossible (unique minimum valuation term). For a=0, its constant term b/(d-b) is also a unit, excluding v(t)>0. For a>0 the coefficients of t^a and t^b are units, all other coefficients have valuation >=s, and the constant term d L/[(d-b)(d-a)] has valuation exactly s. For v(t)>0 a zero therefore requires a v(t)=s; applying the same argument to R_c-R_b requires b v(t)=s, contradiction. Thus u=-t is a unit. Reduction gives u^L=u^M=1 in the residue field, so its residue zeta has order dividing g. The root zeta=1 is impossible: the reduction of (R_b-R_a)/(t+1) at t=-1 is the nonzero derivative -L of (-t)^b-(-t)^a.

The expansion at d=0 from Section 2 is also valid modulo d^2 in the valuation ring (all denominators <=c are p-units). Equality gives
u^L = 1-d(A_b-A_a)(u) mod d^2, u^M = 1-d(A_c-A_b)(u) mod d^2.
Raise the first to M and the second to L; their left sides agree. Divide by d and reduce modulo the maximal ideal to obtain C(zeta)=0, with zeta!=1 and zeta^g=1. The earlier real-average argument proves J!=0 over C, and the reduction forces p|J. This completes the sieve. As an independent note, if p>c divides d, the reversed P_m has leading coefficient 1 and every lower coefficient of exact valuation s; all roots have valuation s/m. Distinct m therefore have no common root in that case, so whenever Sieve II succeeds it also excludes the pair-root obstruction for the rank-three flag.

## 4. Exact computational certificates

Local C++ sieve used p=1009,1013, both >100; S-polynomials generated by the recurrence, degree of each difference checked exactly. Every triple 0<=a<b<c<d for 3<=d<=100 was covered: 4,082,925 triples. First prime survivors 4,007; both-prime survivors exactly (d,a,b,c)=(45,0,5,44),(60,37,52,54),(75,3,43,45),(79,1,49,52),(93,26,42,85). For these five the integer polynomial gcd of primitive normalized differences was computed exactly and equals 1. Hence no rank-three triple obstruction exists for d<=100. Modular nonvanishing is decisive because p>d, so denominators and leading coefficients of the differences are units. The output is not claimed to check the separate pair-root conjecture.

Symbolic exact integer resultants in Z=d-c for all 286 index triples with c<=12 have all nonzero coefficients of one sign, and the exact universal factors/orders in Section 2 were checked by exact division and evaluation. Thus **no triple with c<=12 for any real d>c**, not merely finitely many d. This finite index certificate also tests the universal factorization proof. It motivates, but does not establish, the conjecture that shifted resultant coefficients have coherent sign for every triple.

A Lean4 core-only certificate builds the exact bivariate polynomials by the stated Q recurrence and takes sparse Laplace determinants of their Sylvester matrices. Kernel reduction checks every index triple with c<=4 and the new (a,b,c)=(2,3,5) case, and the generic theorem proves a coherent-sign coefficient list has nonzero integer evaluation at any positive Z. All seven printed declarations passed locally in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, using only propext, Classical.choice, Quot.sound. It is not a full Lean formalization of p-adic theory, root-cluster asymptotics, or Schubert calculus. The larger symbolic/finite certificates are exact SymPy/C++ replays; the corresponding code and push-only CI are being preserved on ci/agent94.

## Next mathematical target

Prove or refute sign coherence of F(c+Z) in general (or directly show H(d) cannot vanish for integer d>c). The universal d-factor removal above is exact, and the prime sieves provide independent arithmetic constraints. A full N=3 nondegeneracy theorem must also handle the separately reported N=2 pair-root theorem with a rigorous source/independent proof. Do not confuse any of these companions with a second original-question solution.
