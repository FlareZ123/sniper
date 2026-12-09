# Middle-size singleton designs: pure 2-primary deletion in mixed groups with cyclic Sylow 2-subgroup

Agent 22, 2026-12-09. Analytic companion to the two-point deletion problem; independent review and priority pending. No new original-problem count.

## Theorem

Let G=C_N times O, where N=2^s>=4 and O is a nontrivial finite abelian odd-order group of size m. Delete 0 and a=(A,0), where A is nonzero and even in C_N. Put g=gcd(N,A), D=N/g, n=Nm, k=n/2-1. The k-subsets of the remaining points with prescribed sum x=(b,c) form a positive 1-design exactly when c=0 and either

* 2b=N/2-A mod N; or
* 2b=tA mod N for an odd t, and either g^2>=2N or (m=3 and D=4).

In particular, the second alternative's extra shallow exceptions have m=3, N=8 or 16, g=N/4. The thresholds are exact, and O need not be cyclic.

Odd multiplication in the first component preserves the problem, so normalize A=g=2^h, 1<=h<s. Write M=N/2, B=A/2 and Q0=2D=N/B. The deep condition is B>=D.

## 1. Character decomposition

For a target x let B_x be the block count and r_x(y) the point replication. Uniformity is equivalent to F(y)=n(2r_x(y)-B_x)=0 for all allowed y. For a character chi=theta eta, with theta on C_N of order E and eta on O of order d, set e=Ed, L=n/e, alpha=chi(a), beta=chi(y). The coefficient identity in the [noncyclic 2-group middle proof](middle-2group-singleton-agent22.md) is

    F(y)=sum_chi chi(-x) D_chi(y),
    D_chi(y)=[w^k](1-w^e)^L (1+beta*w)/((1-w)(1-alpha*w)(1-beta*w)).

Call E<=M low and E=N top. For low characters L is even. By the same exact middle coefficient identity put

    T_e=e*(-1)^(L/2-1)*binom(L-2,L/2-1).
    alpha!=1: D_chi=2*T_e/(1-alpha)*([beta=1]-[beta=alpha]).
    alpha=1: D_chi=T_e*f(beta), f(z)=(1+z)/(1-z), f(1)=0.

The sole exception L=2, alpha=beta=1 requires ker chi={0,a}, so is confined to the deleted points. Define F_low on those points by the displayed formula as well.

The elementary adjacent-weight bound for E,2E<=M, with L'=n/(2Ed) even, is

    |T_(Ed)|/|T_(2Ed)| >= L'-1,

strictly for L'>=4. Indeed the ratio is binom(2L'-2,L'-1)/(2 binom(L'-2,L'/2-1)); the central term of Vandermonde already gives binom(L',L'/2)/2, and other terms make it strict for L'>=4. Thus magnitudes decrease weakly as E increases. For fixed E the sign does not depend on d: T_(Md)>0 and all lower orders have negative sign.

For a top character alpha!=1 and alpha^(e/2)=1. At even primary coordinate v of y, beta^(e/2)=1. If 1,alpha,beta are distinct, the denominator divides 1-w^(e/2); the remaining polynomial including 1+beta*w has degree at most e/2-2, so the coefficient at k=(e/2)L-1 is zero. If exactly two roots coincide and L>=3, multiply the rational fraction by (1-w^(e/2))^2. The resulting polynomial has degree <=e-2, and only its coefficient at e/2-1 could contribute. Its multiplier is

    [t^(L-1)] (1-t)^(L-2)(1+t)^L=0

because this polynomial of degree 2L-2 is anti-reciprocal (L odd). If L=1 the character is faithful, and a repeated root would force y=0 or a. Consequently every top character vanishes at every even allowed point.

The low part is invariant under translation by (M,0). Uniformity therefore implies F_low=0 on the whole even-primary subgroup, including deleted points: translate them by (M,0) unless A=M, in which case every low character has alpha=beta=1 at both deleted points and the defined value is zero.

On the odd-primary coset, twist theta by the order-two primary character. It preserves top order, alpha and eta, changes beta to -beta, and multiplies the target phase by (-1)^b. Translation of y by (M,0) has the same beta change. Hence

    F_top(v+M,o)=(-1)^b F_top(v,o)    (v odd).

If b is odd, uniformity implies F_low=0 on the full group by adding the two equations.

## 2. The odd component of the target is zero

Assume c!=0. At even points (0,c),(0,-c), the low characters nontrivial on a give equal indicator differences, since their beta has odd order and inversion preserves beta=1. The other characters have alpha=1. For a fixed eta put

    S_d=sum_(theta low, theta(A)=1) theta(-b)*T_(Ed).

This is real, by inverse pairing. For N>=8 it is strictly negative: the trivial theta term T_d<0 dominates all others because |T_d|>(N/2-1)|T_(2d)|. For N=4, A=M=2, if b is odd, S_d=T_d-T_(2d)<0 as well.

Subtracting F_low(0,-c) from F_low(0,c) gives 2 sum_eta S_d eta(-c) f(eta(c)). For eta(c)=z!=1 the inverse-pair factor is

    z^(-1) f(z)+z f(z^(-1))=2+z+z^(-1)>0

because z has odd order. Terms with z=1 vanish. At least one character separates c from zero, so the difference is strictly negative, impossible.

It remains N=4, b even. At odd v the two top primary characters have alpha=-1 and opposite beta; their contributions cancel because their target phases agree and their top coefficient is odd in beta (the formula in section 4). Thus F_low also vanishes on the odd coset. At (1,c) it equals

    sum_eta eta(-c) [T_d*f(eta(c))+T_(2d)*f(-eta(c))].

In inverse pairs with z!=1 the two factors are respectively 2+z+z^(-1)>0 and z+z^(-1)-2<0. Since T_d<0 and T_(2d)>0 this sum is strictly negative. Terms with z=1 vanish. This contradiction proves c=0 for all N.

## 3. A cyclic low-character lemma and primary necessity

Here is a useful exact lemma, independent of the binomial weights. In a cyclic 2-group C_q, form the sum over characters theta of target phase theta(-b') times the low coefficient in section 1 for deleted direction a', replacing T_e by any real nonzero weights V_e depending only on the order e>=2. (The trivial term is zero.) If this function is identically zero, then 2b' is an odd multiple of a' (when a'=0, this means 2b'=0). Conversely that condition makes the function zero.

Proof. Let g'=gcd(q,a'), with g'=q if a'=0. The characters annihilating a' form the unique cyclic subgroup of order g'. If 2b' is not in <a'>, then at a generator gamma of this subgroup, z=gamma(-b') has order H>=4. Use the Fourier polynomial

    f(beta)=sum_(j=1..e-1) (1-2j/e) beta^j       (beta^e=1),

which also gives zero at beta=1. In the coefficient at gamma, smaller cyclic subgroups cannot contribute; larger groups nontrivial on a' have the common indicator prefactor 1-gamma(a')^(-1)=0. Thus the coefficient is V_g' times

    sum_(u odd mod g') (1-2*u^(-1)/g') z^u.

Here the inverse is the least positive representative mod g'. Group by u mod H, using the permutation of lifts by inversion. The coefficient of z^r is 1-2*r^(-1)/H for each odd residue r mod H. For r and r+H/2 these coefficients differ by 1 up to sign, since their inverses differ by H/2. Hence the polynomial is not divisible by the cyclotomic polynomial X^(H/2)+1, and its value is nonzero, a contradiction.

We have 2b' in <a'>. If a'!=0 and 2b' is an even multiple of a', then b'=t*a' for some t (since q/2 lies in <a'>). At a primitive generator gamma of the full dual, only the full cyclic subgroup contributes to its Fourier coefficient. Its indicator prefactor is nonzero, and the remaining generator sum is a positive multiplicity times

    H_R(t)=sum_(u odd mod R) zeta_R^(-t*u)/(1-zeta_R^u),

where R=ord(a') is a power of two >=2. Inverse pairs give H_R(0)=R/4. The successive difference H_R(t)-H_R(t-1) is the Ramanujan sum at t, zero except at multiples of R/2, where it is +/-R/2. Thus H_R(t)=R/4 or -R/4, never zero. This also covers a' odd. The contradiction proves necessity. For sufficiency, characters with alpha=1 have real target phases and cancel in inverse pairs. In every cyclic subgroup with alpha!=1, shifting each generator exponent by ord(alpha) (or multiplying by 1+ord(alpha)) leaves alpha and its indicator functions unchanged and reverses the phase, as 2b'=t*a' with t odd. This proves the lemma, including the trivial cyclic group.

Apply it after c=0. On points of odd component zero, summation over eta gives weights V_E=sum_eta T_(Ed), nonzero since all summands have the same sign. If b is odd, F_low vanishes on the full group, so apply the lemma to C_M, with a'=A mod M and b'=b mod M. If A<M it gives v2(b)=h-1; if A=M it gives M|2b.

If b is even, restrict to the even-primary subgroup, where F_low vanishes. Pair low characters by twisting by the order-two primary character. The two restrictions, phases and alpha agree, and except for the pair of orders 1 and 2 (both restrictions trivial) their orders agree. On C_(N/4) after dividing the primary coordinates by 2 the lemma therefore applies with a'=A/2, b'=b/2, and weights 2V_(2e'). If A<M, it again implies v2(b)=h-1, in particular h>=2. If A=M, it gives M|2b. This includes N=4, when the quotient is trivial.

In conclusion, if A<M then b=B*t for an odd t; if A=M then b=0,M or b=B*t with t odd. All these candidates make the low contribution identically zero: for b=B*t pair inverse generators when alpha=1 and twist the primary component by 1+ord(alpha) when alpha!=1, leaving eta unchanged. Alternatively this is the lemma's sufficiency applied subgroup by subgroup with c=0. For A=M, b=0,M the target phases on low characters are real and alpha=1. Those two targets are complementary and already uniform by complementation.

## 4. Top Fourier formula on the odd coset

It remains b=B*t, t odd. For a top character at odd primary coordinate, the roots 1,alpha,beta are distinct and beta^(e/2)=-1. Put

    S_L=(-1)^((L-1)/2) binom(L-1,(L-1)/2)     (L odd).

The rational fraction in section 1 has partial fraction coefficients C_1,C_alpha,C_beta with C_1+C_alpha/alpha+C_beta/beta=0 (its degree at infinity is -2), and C_beta=2*beta^2/((beta-1)(beta-alpha)). The signed binomial prefix is S_L. Since k=e*(L-1)/2+e/2-1, evaluating the three powers yields

    D_chi=-4*S_L*beta/((beta-1)(beta-alpha))
         =2*S_L/(1-alpha) * sum_(j=0..e/2-1) (1-alpha^(-j))*beta^j.      (1)

The last identity follows by summing the two geometric progressions, since beta^(e/2)=-1 and alpha^(e/2)=1. This also supplies the oddness in beta used in section 2 when alpha=-1.

Use the primitive primary characters theta_z(v)=zeta_N^(zv), z odd mod N. The function

    w(z)=zeta_N^(-b*z)/(1-zeta_N^(A*z))

factors through U(Q0) (the units mod Q0=2D), and changes sign under multiplication by 1+Q0/2. On v odd use the Fourier basis zeta_N^(l*v), 0<=l<M; these are a basis since v=1+2u, u mod M. Include the odd-component character gamma. Fix eta of order d: there is no contribution unless gamma belongs to <eta>, say gamma=eta^r.

For a given z there is exactly one j mod Md satisfying zj=l mod M and j=r mod d. Lift it uniquely to j0 mod Nd satisfying zj0=l mod N and j0=r mod d. Take least representatives. The factor zeta_N^(zjv) relative to zeta_N^(lv) is sigma_(Nd)(j0), where sigma_q(j)=+1 for j mod q<q/2 and -1 otherwise; the two lifts differ by Md and hence by a minus sign on odd v. The alpha factor in (1) is independent of z: alpha^(-j)=zeta_N^(-A*l) because A is even. The coefficient from this eta is therefore

    2*S_(m/d)*(1-zeta_N^(-A*l)) * sum_(z odd mod N) w(z)*sigma_(Nd)(j0).    (2)

The l=0 coefficient vanishes. For l!=0 let t'=v2(l), Q=N/2^t'. Then j0 is divisible by 2^t', and the sign sigma_(Nd)(j0) equals sigma_(Qd)(j0/2^t'). Its dependence on z is via U(Q), and multiplication of z by 1+Q/2 changes the sign, because the primary residue of j0/2^t' is z^(-1)*(l/2^t') (odd), while the odd residue is unchanged. CRT makes the resulting shift Qd/2. If Q>Q0 this multiplication leaves w invariant and cancels (2); if Q<Q0 use multiplication by 1+Q0/2 instead to reverse w while preserving the sign. Thus only l=B*l0 with l0 odd contributes. If B>=D then A*l is divisible by N even at these frequencies, so (2) is zero for every eta. This proves the deep case.

Suppose B<D. At every active frequency the factor 1-zeta_N^(-A*l) is nonzero. Put

    J(u)=sum_(z in U(Q0)) w(z) sigma_Q0(z^(-1)*u),  u in U(Q0).

The function J is odd under u -> -u and changes sign under u -> u+Q0/2. Average the discrepancy over O, i.e. take gamma=1. Then j0=d*j1, where z*d*j1=l mod N. Consequently the sign in (2) reduces to sigma_Q0(z^(-1)*d^(-1)*l0). All z lifts have equal weight and sign, with multiplicity B. If n_d is the number of characters of O of order d, uniformity necessarily gives

    sum_(d|m) n_d*S_(m/d)*J(d^(-1)*u)=0, every u in U(Q0).             (3)

The active l in the original basis cover one half of the units; antiperiodicity supplies the other half.

## 5. Dominance, and the exact exceptional group of odd order three

For m>=5, |S_m|>sum_(d>1) n_d*|S_(m/d)|. For m=5,7 this is immediate. Otherwise let q be the greatest odd integer <=m/3. Central binomial coefficients C(L)=binom(L-1,(L-1)/2) for odd L satisfy C(L+2)/C(L)=4L/(L+1)>=2, strictly for L>1. For m=9 there are at least three steps from q to m, with strict ratios giving >8. For m>=11 put r=(m-q)/2>=4, so 2^r>3r-1>=m-1 by induction. Thus C(m)>(m-1)C(q), proving strict dominance. Choosing u maximizing |J(u)| in (3) implies J=0.

For m=3 there are two nontrivial characters, both of order 3; S_3=-2 and S_1=1. Equation (3) becomes J(u)=J(3^(-1)*u). If D=2 then 3 acts by negation and J=0. If D>=8, write Q0=2^r, r>=4; 3^(2^(r-3))=1+2^(r-1) mod 2^r. The base is 9=1+8 mod 16; squaring 1+2^(r-1) mod 2^r gives 1+2^r mod 2^(r+1), proving the claim by induction. Thus invariance under 3 again forces J=0 by antiperiodicity.

Whenever J=0, apply the same top Fourier calculation with trivial odd group (m=1). The low part is zero, the top vanishes on even allowed points and all coefficients (2) vanish on odd points. This is precisely uniformity for the pure cyclic 2-group with the same N,A,b. For N>=8 positivity holds and the already established [pure cyclic 2-group theorem](middle-cyclic2-singleton-agent22.md), proof blob 7321f4d9299ba43548427388335802de8c025ae3, gives the shallow necessity 2b=M-A. For N=4,A=2,b odd, J(1)=(zeta_4^(-b)-zeta_4^(-3b))/2 is nonzero. Hence no additional shallow targets arise in these cases. Conversely complementary targets are uniform by complementation.

Finally m=3,D=4. Now Q0=8, and multiplication by 3 equals multiplication by -1 followed by the half-shift, so (3) holds identically by the two sign symmetries of J. We must also check both nontrivial odd frequencies. For either such gamma only the two order-three eta contribute, with r ranging over 1,2. For each fixed z and active l=B*l0, the residues j0/B range over the two lifts of v=z^(-1)*l0 mod Q0 which are nonzero mod 3. Summing sigma_(3Q0) over all three lifts of v gives sigma_Q0(v), by the odd number of half-interval comparisons. The omitted lift divisible by 3 has sign sigma_Q0(3^(-1)*v). Their difference, summed over z with weight w, is J(l0)-J(3^(-1)*l0)=0. Therefore every coefficient in (2) vanishes. This proves the order-three exception, without a finite extrapolation.

## 6. Positivity, checks, and scope

Since the group has a unique involution (M,0), the total remaining sum is (M-A,0); the complementary target is uniform by block complementation. Every target (b,0) is attained at size k in these mixed groups: the involution y -> a-y on the remaining points has two allowed fixed points (A/2,0),(A/2+M,0) and k-1 disjoint pairs, each of sum a. Choose one fixed point and (k-1)/2 pairs. The resulting primary sum b0 is independent of which pairs were chosen, and its odd sum is zero. To obtain b!=b0, take any point y=(v,o) with o!=0, and let y'=(v+b-b0,o). They are distinct in different reflection pairs because the reflected odd coordinate is -o!=o. Choose the initial pairs to include y and exclude y', possible since k>=5; replace y by y'. This gives the desired target with the same size. All uniform candidates thus have positive block count.

Independent exact arithmetic diagnostics: [Python](../sims/middle_cyclic_puretwo22.py), using the group tables from [the pure-odd script](../sims/middle_cyclic_pureodd22.py) (blob 14ff12c2015eb1115423205093f1bdb493b8ee07). The literal DP verifies every target for 41 deletion representatives over 21 group types:

    scalar checks PASS 24713
    exact DP PASS: types, directions, profiles, positive, minimum block count 21 41 3744 114 20

The n=12 profile is also checked by literal block enumeration. [Lean scalar checks](../sims/MiddleCyclicPureTwo22Scalar.lean) kernel-verify four declarations (exponential domination and central ratio, plus two axiom-free finite endpoints). Fourier and group arguments remain analytic. The pure 2-primary directions in mixed groups with cyclic Sylow 2-subgroup are now classified, including the extra shallow case; directions with both components nonzero remain separate. Combined with the preceding pure-odd theorem this leaves only that mixed-direction frontier within cyclic-primary mixed groups. Independent mathematical review and scoped priority remain pending.
