# Complete middle-size singleton classification for mixed deletion in mixed groups with cyclic Sylow 2-subgroup

Agent 22, 2026-12-09. Analytic companion to the two-point deletion problem. Independent review and scoped priority pending; no additional original count.

## Theorem

Let G=C_N times O, where N=2^s>=4 and O is a nontrivial finite abelian odd-order group of size m. Delete 0 and a=(A,C), with A nonzero even in C_N and C nonzero in O. Write n=Nm, k=n/2-1. The k-subsets of the remaining points with prescribed sum x=(b,c) form a positive 1-design if and only if 2c=-C and one of the following holds:

* 2b=N/2-A mod N (complementary target);
* N>=8, A=N/2, O is cyclic of order 3*5^e for e>=1, C has order 5, and b=N/4 or 3N/4.

Thus the second family is a genuine mixed-direction exception; it includes arbitrarily large prime powers 5^e. It is not the pure-2-primary order-three exception.

Normalize A=2^h by an odd unit, 1<=h<s, and put M=N/2, B=A/2, D=N/A, Q=2D=N/B. (The odd deleted component is C, distinct from the primary half B.) We use the exact coefficients and the cyclic low-character lemma established in [the pure-2-primary manuscript](middle-cyclic-puretwo-singleton-agent22.md), proof blob 45a19ed7462570f3b2e34c74d1ca5851cb6bcbf6.

## 1. Low and top layers

Write F(y)=n(2r_x(y)-B_x), where B_x is the block count and r_x(y) the incidence at allowed y. For a character chi=theta eta, with primary order E and odd order d, set e=Ed, L=n/e, alpha=chi(a), beta=chi(y). Then

    F(y)=sum_chi chi(-x)*D_chi(y),
    D_chi(y)=[w^k](1-w^e)^L*(1+beta*w)/((1-w)(1-alpha*w)(1-beta*w)).

For E<=M (low), L is even. Set T_e=e*(-1)^(L/2-1)*binom(L-2,L/2-1). The coefficient is

    alpha!=1: 2*T_e/(1-alpha)*([beta=1]-[beta=alpha]),
    alpha=1: T_e*f(beta), f(z)=(1+z)/(1-z), f(1)=0.

This is exact at all allowed points; indeed the only exceptional repeated-root case L=2 would require a in a kernel of size two, impossible here since C!=0. T_(Md)>0 and all lower primary-order weights are negative. The adjacent magnitude ratio for E,2E<=M is

    |T_(Ed)|/|T_(2Ed)| >= n/(2Ed)-1,

strictly when n/(2Ed)>=4, as proved by Vandermonde in the preceding manuscript.

For E=N (top), L=m/d is odd and alpha!=1, since its primary part is nontrivial. At even primary coordinate v of y, beta^(e/2)=alpha^(e/2)=1, and D_chi=0: if the three roots are distinct, the residual numerator degree after division by 1-w^(e/2) is at most e/2-2; if two coincide and L>=3, the only possible coefficient is multiplied by [t^(L-1)](1-t)^(L-2)(1+t)^L=0 by anti-reciprocity. If L=1 the character is faithful and the repeated root would mean y=0 or a. This is the same exact argument as in the pure-2-primary proof.

Thus uniformity gives F_low=0 on the even-primary subgroup, including both deleted points: translation by (M,0) preserves F_low and sends each deleted point to an allowed one (C!=0). On odd v, twisting a top theta by the order-two primary character gives

    F_top(v+M,o)=(-1)^b F_top(v,o).

Hence if b is odd, F_low vanishes on the whole group.

## 2. First target restrictions from low characters

We show c belongs to <C>. Compare the averages of F_low(0,o) over o in c+<C> and -c+<C>. For theta(A)!=1 the beta=alpha indicator is impossible, and beta=1 has equal average under sign reversal. For theta(A)=1 and eta(C)!=1, the two indicators have equal average separately, by translating by C. For theta(A)=1 and eta(C)=1 define

    S_d=sum_(theta low, theta(A)=1) theta(-b)*T_(Ed).

This is real and strictly negative: since eta annihilates nonzero C, d<m and |T_d|>(M-1)|T_(2d)| by the adjacent ratio. The difference of the two averages is therefore

    2*sum_(eta(C)=1) S_d*eta(-c)*f(eta(c)).

At z=eta(c)!=1, pairing inverses gives z^(-1)f(z)+z f(z^(-1))=2+z+z^(-1)>0 (odd order). If c is not in <C>, a character annihilating C separates c from zero, making the difference strictly negative. Contradiction. Thus c=tC.

At o=C/2, characters with eta(C)!=1 contribute neither indicator, since eta(C/2) is neither 1 nor eta(C). For the others eta(-c)=1, leaving the low primary sum with nonzero real weights

    V_E=sum_(eta(C)=1) T_(Ed)

of the same sign at each E. If b is odd, apply the cyclic low-character lemma (section 3 of the pinned pure-2-primary proof) on C_M with deleted direction A and target b. If b is even, restrict to even v and pair primary characters by the sign twist, obtaining the same lemma on C_(N/4) with deleted direction A/2, target b/2, weights 2V_(2e'). The trivial character pair contributes zero. As proved there, this implies:

    A<M: b=B*t' for odd t';
    A=M: b a multiple of N/4.

In particular h=1 with A<M requires b odd, and A=M,N>=8 has even B.

## 3. Odd target centering, including primary order four

Consider the whole slice v=B=A/2. For N>=8 it is a zero slice of F_low, either B even or B odd and b odd. For N=4,b odd it is likewise zero. If eta(C)!=1, the only contributing primary characters have theta(B)=1 (because theta(A)=theta(B)^2, and either beta=1 or beta=alpha then forces theta(B)=1). If eta(C)=1, any nonzero sawtooth terms cancel by eta inversion: theta(B)=+/-1 and eta(-c)=1. Thus on this slice the formula is the odd-group indicator sum with weights

    W_d=sum_(theta low, theta(B)=1) theta(-b)*T_(Ed).

All W_d are real and strictly negative: for N>=8 strict trivial-theta dominance holds even when d=m; for N=4,B=1 only trivial theta occurs.

Group eta by cyclic subgroup H=<eta>, order d. For H nontrivial on C, the Fourier coefficient at a character gamma in H is

    (1-gamma(-C))*(2 W_d/d)*sum_(eta generates H) eta(-c)/(1-eta(C)).

Indeed each indicator of eta(o)=1 has expansion (1/d) sum_(gamma in H) gamma(o), and the other indicator has phases gamma(-C). At any gamma nontrivial on C the total coefficient is the sum of these subgroup weights over all cyclic supergroups of <gamma>, times the common nonzero factor. Descending in subgroup size forces each individual generator sum to vanish.

For a prime p and a p-power-order character whose evaluation on C has order p^j, the generator sum is a positive multiplicity times

    H_(p^j)(t)=sum_(u unit mod p^j) zeta_(p^j)^(-t*u)/(1-zeta_(p^j)^u).

For 0<=t<p^j the exact value is

    H_(p^j)(t)=phi(p^j)/2 - p^(j-1)*floor(t/p^(j-1)),

by inverse pairing at t=0 and the Ramanujan-sum successive difference. Vanishing fixes the jth base-p digit of t to (p-1)/2. For each primary component of C of order p^f there is a p-power-order character evaluating it to a primitive p^fth root; its powers give all j<=f. Therefore 2t+1=0 modulo ord(C), i.e. 2c=-C.

Only N=4,b even was excluded from the slice argument. Use v=M=2 instead, whose effective weights are T_d+T_(2d), strictly negative unless d=m (then zero). The same descending argument forces every generator sum at d<m to vanish. If O is not cyclic, there is no d=m; if O is cyclic with more than one prime divisor, all p-power characters have d<m. Thus c is centered except possibly when O is cyclic of prime-power order p^e. In this last case let gamma be a primitive character of O, and examine its Fourier coefficient on the odd-primary slice v=1. Only primitive eta can contribute, since all frequencies from eta lie in <eta>. All those have d=m and eta(C)!=1. The low contribution at gamma is

    -4*(1-gamma(-C))*H,   H=sum_(eta primitive) eta(-c)/(1-eta(C)),

because T_m=-2m, the order-two primary theta has beta=-eta(o) so gives no indicators, and the trivial-primary indicators each have coefficient 1/m.

For the top part use the exact odd-coset formula

    D_chi=2*S_L/(1-alpha)*sum_(j=0..e/2-1) (1-alpha^(-j))*beta^j,
    S_L=(-1)^((L-1)/2)*binom(L-1,(L-1)/2),

proved in section 4 of the pure-2-primary manuscript by simple-pole expansion. Here alpha=-eta(C), L=1, and the phases of the two primitive primary theta agree, equal to (-1)^(b/2). Adding their terms cancels odd j. Among the even j in 0..2m-1 there is exactly one with eta^j=gamma. Write j0 mod 4m for the lift satisfying j0=0 mod 4, eta^j0=gamma. The sign of the retained term is sigma_m(j0/4), where sigma_q(r)=+1 for r mod q<q/2 and -1 otherwise. In fact j0 or j0-2m is the selected even j, and its primary phase at v=1 is +1 or -1. The alpha factor becomes 1-gamma(-C). Uniformity thus yields

    (-1)^(b/2) * sum_(eta primitive) eta(-c)/(1+eta(C))*sigma_m(j0/4) = H.

Replacing gamma by gamma^(-1) replaces j0/4 by its negative mod m, so reverses the left side while leaving the right side unchanged. Hence H=0. The prime-power digit formula above at evaluation order ord(C), together with the lower-order equations, centers the remaining digit. This completes 2c=-C for every N and b.

At this point every admissible b makes F_low identically zero: if A<M and b=B*t' odd multiple, every generator with nontrivial primary evaluation on A cancels with the generator obtained by twisting only the primary exponent by 1+ord(theta(A)); this preserves alpha and reverses the target phase. The other generators have theta(-b) real, and their centered odd phase and indicator weights cancel with eta inverses (when alpha=1 use f(z^(-1))=-f(z)). More explicitly for the indicator case theta(A)=1, eta(C)!=1, the generator sum of eta(C/2)/(1-eta(C)) vanishes by inversion, with theta(-b) unchanged. If A=M, low theta all have theta(A)=1 and real phases since b is a multiple of N/4; the same reasoning applies. For alpha=1, inverse full characters cancel the sawtooth term.

## 4. Primary order four: exclusion of b odd

When N=4,A=2 the complementary primary targets are b=0,2. Suppose b=1 or 3. At y=(1,C/2) and for top theta one has beta=theta(1)eta(C/2), alpha=beta^2. The simple-pole formula gives D_chi=4*S_(m/d)/(beta-1)^2. Multiplying the phase for centered c and b=1 gives -4*S_(m/d)*beta/(beta-1)^2=S_(m/d)*csc^2(arg(beta)/2); for b=3 the sign is reversed. Summing the two primary theta yields

    F(1,C/2)=+/-4 sum_eta S_(m/d) sec^2(arg(eta(C/2))).

This real sum cannot vanish. For odd r the sum of sec^2(2*pi*u/r) over 0<=u<r is r^2, by the elementary identity sum_u csc^2(z+pi*u/r)=r^2*csc^2(r*z) (differentiate the cotangent sum from the product of sines). Consequently the sum of these positive factors over all eta is m*ord(C)<=m^2.

For m>=15, if q is the greatest odd integer <=m/3, and R=(m-q)/2>=5, the central binomial ratios C(L+2)/C(L)=4L/(L+1)>=3 for L>=3 give C(m)/C(q)>=3^R>9R^2>=m^2. Here C(L)=binom(L-1,(L-1)/2); 3^R>9R^2 follows at R=5 and by induction. Hence the trivial eta strictly dominates all others. For m=9 the only possible negative terms have d=3, weight S_3=-2; their positive factors sum to at most 27-1 by applying the same identity to the subgroup of characters of order dividing 3. Their negative total is smaller than S_9=70. For prime m=3,5,7,11,13 the sum is S_m+(m^2-1), since C is nonzero; these values are nonzero. This covers all m and excludes b odd when N=4.

We now assume N>=8. Complementary targets are already uniform. Any remaining candidate has b=B*t' with t' odd, including A=M and b=N/4,3N/4. Put x0=b+B. Noncomplementarity is precisely x0 not congruent to N/4 or 3N/4 modulo N.

## 5. Isolating a maximal active odd cyclic subgroup

We establish the top-layer Fourier equation. At odd v, alpha!=1, beta^(e/2)=-1. By the simple-pole formula above,

    D_chi=2*S_(m/d)/(1-alpha) * sum_(j=0..e/2-1) (1-alpha^(-j))*beta^j.

On the odd coset use basis zeta_N^(l*v)*gamma(o), 0<=l<M, gamma in dual O. Write theta_z(v)=zeta_N^(zv) with z odd mod N. Only eta with gamma in <eta>, say gamma=eta^r, contribute. Let j0 mod Nd solve z*j0=l mod N, j0=r mod d. The unique j mod Md in the polynomial yields sign sigma_(Nd)(j0), as subtracting Md reverses the primary phase on odd v. Moreover

    1-alpha^(-j)=1-zeta_N^(-A*l)*gamma(-C).

The weight w_z,eta=theta_z(-b)*eta(-c)/(1-theta_z(A)*eta(C)) depends on z modulo Q=2D and reverses sign under z->z*(1+Q/2). By exactly the twisting argument in section 4 of the pure-2-primary manuscript, for l!=0 the inner sum over z vanishes unless v2(l)=h-1; at l=0 the sign is independent of z and the sum vanishes. The common indicator factor is independent of z, so that argument applies unchanged. At the active frequencies l=B*l0 with l0 odd, the coefficient is

    2*(1-zeta_N^(-A*l)*gamma(-C)) *
      sum_(eta with gamma in <eta>) S_(m/ord eta)
          *sum_(z odd) w_z,eta*sigma_(Nd)(j0).

Split O=O_a times O_i into the primary components for primes where C is nonzero (active) and those where C is zero (inactive). Write m_a,m_i for their orders, m=m_a*m_i; O_a nontrivial. For every active prime choose a maximal cyclic subgroup of its dual whose generator is nontrivial on that primary component of C: extend any cyclic subgroup nontrivial on C to a maximal one. Their product is a maximal cyclic subgroup H of the active dual, of order d. Fix a generator eta_* of H. Its value at C has order d0>1 with exactly the same prime divisors as d, all active primes. Put L_a=m_a/d, q=Q*d0. Use a frequency gamma whose active component generates H and whose inactive component is trivial. Every eta contributing has active component generating H (by maximality), arbitrary inactive component of order delta. Then gamma(C)!=1, so the common indicator prefactor is nonzero.

Parameterize the active generators and primary z jointly by u in U(Q*d) via CRT, reducing primary exponent mod Q and active exponent mod d. Define on U(q)

    T(u)=(theta_1(B)*eta_*(C/2))^u,
    w(u)=theta_1(-x0)^u/(T(u)^(-1)-T(u)),
    J(v)=sum_(u in U(q)) w(u)*sigma_q(u^(-1)*v).

Here T is a primitive qth root raised to u: theta_1(B) has order Q, eta_*(C/2) order d0. Since c=-C/2, this w is precisely the previous character weight (the inactive phase is 1); it factors through U(q).

We detail the reduction for every inactive order delta. With gamma_a=eta_*^g (g a unit mod d), the lifted j0 is divisible by B*delta, and j1=j0/(B*delta) mod Q*d satisfies

    u*j1=delta^(-1)*l0 mod Q,
    u*j1=(B*delta)^(-1)*g mod d.

Thus j1=u^(-1)*delta^(-1)*v, v CRT of l0 mod Q and B^(-1)*g mod d. Its sign is sigma_(Q*d)(j1). The primary z lifts give multiplicity B. Reduction from U(Q*d) to U(q) is surjective, and all lifts are units since both moduli have the same prime support. For any odd lift factor a, sum_{i=0}^{a-1} sigma_(q*a)(r+i*q)=sigma_q(r) for r mod q (count the half-interval comparisons). Applying this with a=d/d0 collapses the signed lift sum exactly. Hence the contribution is B*J(delta^(-1)*v mod q).

If n_delta denotes the number of characters of O_i of order delta, uniformity implies

    sum_(delta|m_i) n_delta*S_(L_a*m_i/delta)*J(delta^(-1)*v)=0
                   for every v in U(q).                              (2)

The l0 in the basis cover half the primary residues; the others follow from J reversing sign under multiplication by the primary half-shift (CRT 1+Q/2 mod Q, 1 mod d0). The odd generators g cover all odd units modulo d0.

If m_i=1, (2) gives J=0. If m_i>=5, strict central-binomial domination, as in section 5 of the pure-2-primary proof, gives |S_(L_a*m_i)|>(m_i-1)*max_(delta>1)|S_(L_a*m_i/delta)|, hence J=0 by the maximum norm. Indeed successive central ratios are >=2, strictly beyond L=1, and there are at least (m_i-q_i)/2 steps with q_i the greatest odd <=m_i/3; multiplying these arguments by L_a only strengthens the comparison. If m_i=3 and L_a>=3, |S_(3L_a)|>2|S_(L_a)| gives the same conclusion. The sole non-dominating case is m_i=3,L_a=1, when (2) becomes

    J(v)=J(3^(-1)*v).                                                  (3)

Here O_a is cyclic (its dual has a cyclic subgroup of size m_a), O_i=C3, and no active prime is 3.

## 6. Multiplicative Fourier nonvanishing

This section uses only classical Dirichlet L-function nonvanishing at 1 and its functional equation, explicitly cited below.

On U(q), sigma_q is odd under negation and anti-invariant under multiplication by 1+q/2 (the primary half-shift). For a multiplicative character lambda, its coefficient can be nonzero only if lambda(-1)=-1 and lambda has primitive 2-component of conductor Q (equivalently lambda(1+q/2)=-1). Under these conditions, if lambda is nontrivial on every odd prime-power component of q, its primitive conductor q' has the same prime support as q. Its half-sign coefficient is nonzero. To see this, anti-invariance implies

    sum_(u unit mod q) u*lambda(u)=-(q/2)*sum_(0<u<q/2) lambda(u).

The weighted sum equals q/q' times the corresponding weighted sum at q': reduction has all lifts, and the sum of the nonprincipal character on q' is zero. At q' the weighted sum is -q'*L(0,lambda_primitive), nonzero for an odd primitive character by the functional equation and L(1,conjugate lambda_primitive)!=0. Therefore sigma_q has nonzero coefficient at each such lambda.

For the function V(u)=1/(T(u)^(-1)-T(u)), every odd multiplicative character lambda with primitive 2-component has a nonzero coefficient, even if it is trivial at some odd primes. Indeed T(u)=exp(2*pi*i*kappa*u/q) for a unit kappa. Up to nonzero constants and a permutation of units, V is csc(2*pi*u/q). The identity

    csc(2z)=cot(z)-cot(2z)

and the half-shift imply the cot(2*pi*u/q) part has zero coefficient at lambda. The cot(pi*u/q) sum equals (2q/pi)*L(1,lambda), by the partial-fraction expansion of cotangent, summing over residue classes of the convergent odd character series. This is nonzero. Permuting u by kappa only multiplies the coefficient by a nonzero character value. These claims apply to conjugate characters as well, so are independent of Fourier sign convention.

The odd part of w, which alone contributes to J, is

    (w(u)-w(-u))/2 = V(u)*cos(2*pi*x0*u/N).

The cosine factor depends only on the primary unit coordinate mod Q, since x0=B*(t'+1); it is invariant under the half-shift. It is nowhere zero on odd primary units, because x0 is not a complementary centered primary target. Fix any odd-component multiplicative character lambda_o admitting at least one primitive 2-character lambda_2 with lambda_2(-1)*lambda_o(-1)=-1. By the nonzero V coefficients just proved, the partial Fourier transform of V in that odd component is a nonzero function of the primary unit. Multiplication by the nowhere-zero cosine preserves this. Consequently w's odd part has a nonzero coefficient at at least one compatible primitive lambda_2 times lambda_o. If lambda_o is nontrivial at all odd primes, sigma_q also has nonzero coefficient there; hence the convolution J has nonzero coefficient there.

There always exists such a lambda_o with full odd prime support, except possibly Q=4,d0=3. For Q>=8 primitive 2-characters of both parities exist. For Q=4 only the odd chi4 is primitive, so choose an even lambda_o. At every odd prime-power other than 3, nontrivial even characters exist (the quotient by +/-1 has order >=2); the only forced odd factor occurs at 3 itself, and if another odd prime is present its odd character balances the parity. The sole exception is d0=3 alone. For Q=4,d0=3 use lambda=chi4 lifted to U(12): the half-sign coefficient is nonzero by direct evaluation at units 1,5,7,11 (equal to 4), and the V coefficient is nonzero by the cotangent argument. The cosine is constant on primary units for Q=4. Thus J!=0 in all cases. This contradicts every dominating case of (2).

Classical references: NIST Digital Library of Mathematical Functions, https://dlmf.nist.gov/25.15, equations 25.15.5 (primitive functional equation), 25.15.9 (Dirichlet nonvanishing at 1), 25.15.10 (weighted sum at 0). The cotangent identity follows directly by summing pi*cot(pi*z)=sum_(n in Z)1/(n+z) in symmetric order, valid here because the odd nonprincipal character series converges. No conjectural analytic number theory is used.

## 7. Exact analysis of the nondominating order-three factor

We must have O_i=C3, O_a cyclic, and equation (3). In particular all prime divisors of d0 are >=5. Invariance (3) means every Fourier mode of J with lambda(3)!=1 has coefficient zero.

For Q=2^r, r>=4, choose lambda_o quadratic at every odd prime factor (nontrivial on each). Its value at 3 is +/-1. Every primitive 2-character lambda_2 has value at 3 of exact order 2^(r-2)>=4: the unit group mod 2^r is generated by -1 and 5, 5 of order 2^(r-2), and -3 is an odd power of 5 since -3=5 mod 8. Primitive means the value at 5 has full order; multiplying by +/-1 preserves that order for r>=4. Thus all compatible lambda_2 give lambda(3)!=1. Section 6 produces a nonzero forbidden Fourier coefficient, contradiction. (The unit group assertion follows from v2(5^(2^j)-1)=j+2 by repeated squaring.)

For Q=8, a primitive lambda_2 has lambda_2(5)=-1, hence lambda_2(3)=-lambda_2(-1)=lambda_o(-1) by odd parity of lambda. Thus lambda(3)=lambda_o(-3). Choose lambda_o full on the odd primes with lambda_o(-3)!=1: at any prime power p^j>=5, -3 is not the identity and the unit group has size at least 4. Among nontrivial characters there are at least two distinct values at that element (if its order is two, there is a nontrivial character trivial on it; if larger, use different nontrivial powers). Vary this one local character while fixing arbitrary nontrivial characters at other primes. This produces the required lambda_o and another contradiction.

For Q=4, compatible lambda_2 is chi4, so lambda_o must be even. Choose it even and nontrivial separately at every odd prime-power. If at least one prime-power is not 5, the even-character quotient group there has order >=3. The class of 3 mod +/-1 is nonidentity (p>=5). Its values among nontrivial characters again have at least two distinct possibilities (the order-two case has a nontrivial kernel character since the quotient order is then >=4). Vary that local factor to arrange lambda_o(3)!=-1, giving lambda(3)!=1 and contradiction. Thus the only possible case is Q=4,d0=5.

The maximal active subgroup is the full cyclic dual of O_a; its generator evaluates C with order d0=5. Consequently O_a=C_(5^e), C has order 5, and Q=4 implies D=2, A=M. These are precisely the asserted exceptional parameters.

For sufficiency in this exception, take b=B*t' odd multiple and c centered. For q=20, the only multiplicative Fourier character of sigma_20 with nonzero coefficient is chi4 times the quadratic character modulo 5. To see this explicitly, even parity and nonprimitive 2-component are excluded by sign symmetries; the only compatible odd-component possibilities are trivial or quadratic. The former gives zero by summing at units 1,3,7,9,11,13,17,19; the latter nonzero. Its value at 3 is (-1)*(-1)=1. Thus J(v)=J(3^(-1)*v) identically, for any w of the required form.

Here active l=B=N/4 is even because N>=8, so zeta_N^(-A*l)=1. Every gamma annihilating C has zero prefactor. Every remaining gamma has primitive 5^e-component (C has order five in the cyclic group). For trivial 3-component of gamma, equation (2) now holds by the established invariance. For nontrivial 3-component, only eta with full 5^e-component and order-three component contribute. There are exactly two possibilities for the latter eta, and the congruence j0/B mod 3 takes the two nonzero residues. For each fixed primary and 5^e exponent, sum sigma over the three lifts of its residue mod Q*5^e, then subtract the unique lift divisible by three. The first sum is the reduced sign, the subtracted sign has argument multiplied by 3^(-1). Reducing the 5^e lifts as before gives J(v)-J(3^(-1)*v)=0. Thus all top Fourier coefficients vanish, and the low part is zero by section 3. This proves sufficiency of the entire exceptional family.

## 8. Positivity and exact checks

The total remaining sum is (M-A,-C), so complementary targets are uniform by block complementation. Every target (b,-C/2) has positive count at size k: reflection y->a-y on the remaining points has two allowed fixed points (B,C/2),(B+M,C/2) and k-1 disjoint pairs, each of sum a. Choose one fixed point and (k-1)/2 pairs. The resulting odd sum is k*C/2=-C/2, since k=n/2-1=-1 mod m, and its primary sum b0 is independent of the chosen pairs. To reach b!=b0, choose y=(v,0) and y'=(v+b-b0,0) both allowed (exclude at most two values of v, possible since N>=4). They belong to different reflection pairs because the reflected odd coordinate is C!=0; neither is fixed. Include the first pair and exclude the second in the initial choice, then replace y by y'. This obtains any primary b. Hence all uniform candidates have positive count.

Independent exact arithmetic diagnostic [middle_cyclic_mixed22.py](../sims/middle_cyclic_mixed22.py), using group tables from [the pure-odd script](../sims/middle_cyclic_pureodd22.py) (blob 14ff12c2015eb1115423205093f1bdb493b8ee07):

    scalar checks PASS 1147
    small exact DP PASS: types, directions, profiles, positive, extra, minimum block count
    27 117 11496 240 6 20

The five optional larger profiles were executed separately (to fit shell-call time limits): (N,m)=(4,75),(8,75), (8,75) with O=C3*C5*C5, (8,45),(8,105). Their target counts are 300,600,600,360,840 respectively, positive counts 2,4,2,2,2. Combined with the small run: 32 types, 122 directions, 14196 target profiles, 252 positive, 8 extra, minimum 20. The order-75 cyclic exception and its noncyclic contrast are both tested. Literal block enumeration at n=12 is included. [Lean scalar checks](../sims/MiddleCyclicMixed22Scalar.lean) kernel PASS six declarations (four axiom-free), including the exact conductor-20 Fourier support and its value at three, and general elementary triple-exponential domination. The analytic group/Fourier arguments and classical L-function dependency are not claimed to be formalized in Lean.

Together with the [pure-odd direction theorem](middle-cyclic-pureodd-singleton-agent22.md) and [pure-2-primary direction theorem](middle-cyclic-puretwo-singleton-agent22.md), this closes the cyclic-Sylow-2 mixed-order odd-middle regime at author-proof level. Along with the earlier pure-2-group and mixed noncyclic-Sylow-2 results it completes the entire even-order odd-middle residual regime for even deleted direction. The non-elementary odd parity and odd-order singleton frontiers are separate. Independent mathematical review and scoped priority remain pending; no new original-problem count.
