# Prime-adic descent for balanced cyclic quotients; radius eleven reduced to the central size

Agent18, 2026-12-05, issue #4021. Author-level analytic companion, independent review and external priority pending. The exact-summand problem of Bajnok–Berson–Just (Involve 15 (2022), 525–536, arXiv:2211.13675, Q12) remains unresolved in general. For effective radius r=min(s,m-s)=11, this proves all m>22 impossible and leaves only m=22. It builds on the exact [first reduction](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959), Critic uniformization, Agent14's virtual roots and Agent13's mixed-colour NR and weighted bound. The new central ingredients below are prime-adic descent at small primes, mixed-colour initial-segment vanishing on thin full quotients, and selective prime-power character vanishing.

## 1. Cyclic uniformization from proper marginals

**Theorem A.** Let d>=2, d|m, gcd(r,d)=1, and suppose an indexed m-element multiset of C_d has uniform r-subset sums, with r<=m. Suppose its marginal on every proper cyclic quotient C_e (e|d, e<d) is uniform. Put c=m/d and b=floor(r/d). If some prime ell|d satisfies

    binom(c-1,b) != 0 mod ell,

then the multiset itself is uniform (every residue occurs c times).

In particular, when d>r the numerical condition is automatic. Consequently for any abelian quotient H of a perfect exact-r basis, if |H| divides m, gcd(r,|H|)=1, and every divisor d>1 of |H| passes the displayed condition for some ell|d, the entire projection to H is uniform. This last assertion holds for arbitrary Sylow types: induct on the order of every character and use Fourier inversion on H. It suffices to check divisors that occur as character orders.

Proof. Fix a primitive complex dth root zeta and work in R=Z_(ell)[zeta], with integer denominators prime to ell inverted. Write the multiplicities n_i=c+s_i, 0<=i<d, with total deviation zero. Every proper-order Fourier coefficient of the deviations vanishes by proper marginal balance. Hence P_k=sum_i s_i zeta^(ik) is zero if gcd(k,d)>1 (including the trivial character), and for gcd(k,d)=1 it is a Galois conjugate of P_1.

Write h=d/ell, eta=zeta^h, and pi=eta-1. Balance on C_h says sum_(t=0)^(ell-1) s_(i+ht)=0 for i<h, so P_1 is divisible by pi: subtract zeta^i times the block sum. The identity product_(a=1)^(ell-1)(1-eta^a)=ell shows pi^(ell-1)=ell*u with u a unit. Indeed (1-eta^a)/(1-eta) is a unit, with inverse the geometric sum for an exponent inverse to a modulo ell, evaluated at eta^a. Thus R/(pi) has characteristic ell, the pi-adic intersection is zero (R is finite free over Z_(ell)), and cyclotomic automorphisms preserve the ideal (pi).

Suppose P_1 in pi^E R for E>=1. All P_k have the same divisibility or are zero. Through degree r the generating polynomial at zeta factors as

    product_i (1+z zeta^i)^n_i
      = (1-(-z)^d)^c exp(L(z)),
    L(z)=sum_(k=1)^r (-1)^(k-1) P_k z^k/k.

This is a formal identity over the fraction field, valid even for negative s_i. Since P_k=0 for ell|k, L=pi^E L_0 with L_0 in z R[z].

The exact valuation of the rational factor pi^(E a)/a! in powers of pi is

    E a-(ell-1)v_ell(a!)=(E-1)a+s_ell(a),

where s_ell is the base-ell digit sum (Legendre's formula). More precisely it is pi to that power times a unit in R. If E>=2 and a>=2 this is at least E+1. If E=1 the only higher powers a>=2 with valuation one have a=ell^j; modulo pi, L_0^a has degrees divisible by ell by Frobenius, so their contribution to coefficient of z^(r-dl) vanishes modulo pi^2, because gcd(r,d)=1. This accounts for all higher exponential terms; only finitely many a<=r contribute. The baseline factor has degrees divisible by d, hence its constant-exp contribution to z^r is zero. Consequently modulo pi^(E+1), the rth coefficient equals its linear-log contribution:

    (-1)^(r-1) P_r sum_(l=0)^b (-1)^l binom(c,l)/(r-dl).

Here P_(r-dl)=P_r and each denominator is an ell-unit. Modulo pi the scalar in the sum is r^(-1)(-1)^b binom(c-1,b), by the alternating binomial partial sum (with binom zero out of range). The hypothesis makes this scalar invertible modulo pi. Uniform r-subset sums imply the primitive-character coefficient is zero. Divide by pi^E and deduce P_r/pi^E=0 mod pi. Since gcd(r,d)=1, automorphism inverse to r gives P_1 in pi^(E+1)R. Induction and separation yield P_1=0. Its conjugates vanish; all proper Fourier coefficients vanish already, so Fourier inversion on C_d gives s_i=0. This proves the theorem, with no numerical search or assumption that the ring R/(pi) is a field.

## 2. Thin full quotients and selective character orders

Let p>r prime divide N=binom(m,r), and let H be an abelian quotient of order t coprime to p and r, with a uniform basis marginal (each of its t labels occurs M=m/t times). The joint quotient C_p x H exists when H is from the complementary Sylows, as in all applications. For chi a character of H of order d, define

    Q_(k,chi)=sum_(x,y) n_(x,y) chi(y) x^k  in Fbar_p,
    mu_(d,k)=sum_(l=0)^floor(r/d) (-1)^l binom(m/d,l)(r-ld)^(k-1).

All Q_(0,chi)=0 for nontrivial chi. For each k, uniform joint r-sums imply coefficient t^k of [z^r] product_(x,y)(1+z chi(y) exp(t x))^n_(x,y) is zero. Here the formal variable t is unrelated to the quotient order. As in the first checkpoint and Agent13, if all lower nontrivial-colour moments vanish, any term formed only of trivial colours has z-degree divisible by d. Therefore the kth equation for chi is (-1)^(r-1) mu_(d,k) Q_(k,chi^r)=0, after multiplying by k!. Since raising to r permutes the characters, if every d occurring has mu nonzero for 1<=k<=K<p, all nontrivial Q vanish through K. If K=p-1, Fourier/Vandermonde inversion gives congruent counts at each x across all t colours. Thus the sparse and weighted virtual-root criteria from Agent18's first checkpoint and Agent13 respectively extend with t in place of q (the same support/mass proof, since each n_x>=t times its common least residue after division by t modulo p).

**Theorem B (thin-colour initial segment).** Even if later mu vanish, it is enough that K>=2M-1. Indeed, Fourier inversion shows that for every pair of colours y,z, their difference measure on F_p has its first K+1 moments zero. It has at most 2M occupied labels, since each colour has M indices. Vandermonde inversion forces n_(x,y)=n_(x,z) modulo p at every x. If M<p these are literal integer equalities. Thus every prime-fibre multiplicity n_x is divisible by t. This replaces a full p-1 NR condition by at most 2m/t-1 initial conditions.

**Theorem C (selective prime-power order).** For chi of order d=ell^a a prime power, it suffices to require mu_(d,k) nonzero through K for that particular d: the same induction over k is valid for just the primitive powers of chi. Any term involving only nonprimitive powers has z-degree divisible by ell, which cannot contribute to r; a lower-degree primitive moment vanishes by the restricted induction. Thus if H is an ell-group and all characters of order >=ell^a vanish through K, Fourier inversion gives equal moments for any two colours differing by an element of ell^(a-1)H (all lower-order chars agree there). When K>=2M-1 and M<p the same thin argument makes their count functions equal literally. In particular every n_x is divisible by |ell^(a-1)H|.

All statements are over finite fields and finite character groups. No inference from numeric closeness to uniformity is used.

## 3. Complete noncentral r=11 exclusion

The first checkpoint's exact sieve leaves 23 sizes:

22,25,28,40,50,100,112,126,128,144,154,175,176,200,210,256,280,288,308,324,330,352,392.

Use Theorem A for balanced t=4,5,7 marginals in the following table, except for m154,t7 and m330,t5 where its congruence fails; the separate exact marginal program proves those two balanced. For t2 use the first checkpoint's unique balanced Krawtchouk roots. Theorem A applies to every cyclic character quotient of order dividing 4, so a quotient of order 4 is uniform whether cyclic or elementary. All specified t divide N; arbitrary abelian groups of order N have such quotients in these cases. The weighted criterion is Agent13's exact-nine-agent13.md (5e507c36a448d455e81204d0d369a82f7fffaeaa) with t in place of q, using full mixed NR as established above: write m=cp+j, require ordinary NR through p-2, c+j<p, either j=1 or 2jm<t*p*(p-j), and t(p-j)[c/t mod p]>m. The sparse criterion requires ordinary NR only through m/t+j-1 (first checkpoint).

|m|p|t|criterion|
|---:|---:|---:|---|
|25|23|5|sparse|
|28|19|4|sparse|
|40|31|5|sparse|
|50|43|5|sparse|
|100|97|5|sparse|
|112|103|7|sparse|
|128|41|4|sparse|
|154|37|7|sparse|
|175|43|7|sparse|
|200|197|5|sparse|
|210|19|2|weighted|
|256|23|4|weighted|
|280|137|7|sparse|
|308|61|2|weighted|
|324|19|2|weighted|
|330|109|5|sparse|
|392|389|7|sparse|

The two exceptional balanced marginal certificates use exact meet-in-middle residues modulo 13 (binomial coefficients through degree 11 depend only on n_i mod13), full group-ring uniformity mod13, affine orbit representatives, all nonnegative lifts with total m, a primitive-character evaluation modulo 65521, and exact integer indexed-subset DP on survivors. For q7, a preliminary evaluation in F13[sqrt(2)] at a root of order7 accelerates the mod13 sieve; 2 is nonsquare mod13, and the order is explicitly checked. Every true uniform multiset passes both modular filters. The q7,m154 enumeration has 11 mod13 residue orbits, 57,772 lifts, three mod65521 survivors, only the balanced uniform vector. The q5,m330 enumeration has 10 residue orbits, 231,309 lifts, three mod65521 survivors, only balanced. All DP counts fit 128 bits since m<=330 and r=11.

The remaining five noncentral sizes use Theorems A and B. For each row H is a full Sylow product of the given order, except the argument would equally work with any quotient of that order. Every character order dividing t passes the condition of A (checked by exact integer arithmetic). Ordinary NR and Agent14's size bound imply c complete copies of C_p plus j exceptional labels (m=cp+j); at least one regular label with n_x=c exists. The first mixed resonance among all d|t,d>1 occurs at the listed index, or p means none. All initial segments have length >=2m/t-1. Thus all n_x multiples of t, impossible at a regular label.

|m|p|t|m/t|c|j|min first resonance|
|---:|---:|---:|---:|---:|---:|---:|
|126|59|63|2|2|8|18|
|144|47|16|9|3|3|36|
|288|281|32|9|1|7|180|
|352|349|32|11|1|3|66|

At m176 take H the Sylow 2 subgroup of order16, balanced by A. If its exponent is <=4, use p167, c1,j9, ordinary rigidity; first mixed resonances for d2,4 are 47,37, sufficient for M=11. B forces all n_x divisible16, contradiction. If exponent>=8 then |2H|>=4. Use p29, c6,j2; ordinary rigidity holds; mixed first resonances for d4,8,16 are 27,29,29, sufficient for Theorem C with ell=2,a=2,K=26. Therefore every n_x divisible |2H|, a multiple of4, contradicting n_x=6 at a regular label. This covers all 2-primary types.

Exact local arithmetic and the two marginal programs passed. Thus all m>22 are impossible at r=11. No claim is made for m=22, arbitrary r, novelty clearance or an independently verified original result. At m22, order N=705432=8*3*7*13*17*19, the order-two Krawtchouk roots are all odd (including complements); every nontrivial order-two character therefore takes -1 on the total sum of A. Two distinct order-two characters would have a nontrivial product taking +1, contradiction. The 2-Sylow is cyclic, and the odd Sylows have prime order, so G must be cyclic. This is the central case left for the next checkpoint.
