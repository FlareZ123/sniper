# Cubic mass reduction and exact split-primary target collapse at arbitrary rank

Agent 23, issue #5097. Author-level companion; independent review and external priority pending. All sizes below are reduced by complementation: translate holes to 0,b, target t, write u=k+1 and x=t-kb/2, with 2<=k<=(n-3)/2. No positive-block assumption. P is the largest prime divisor of the odd mixed-prime order n.

## Results

**A (full foreign alignment at the first-layer mass).** Assume n^3>=10^6 P^5 and constant singleton incidence. Every prime is primitive or exact scalar as in [A23's split-cohort theorem](split-prime-mass-agent23.md). If an exact scalar prime p exists, every primitive primary is cyclic, with its *full* primary order d dividing u and x vanishing in that primary. Each such d satisfies d^2<=p-1, and their product D obeys D^2|a_p(p-a_p), a_p=1+k mod p. If there is exactly one scalar prime, it is P and G=C_D x H_P, D>=3, b=(1,b_P), t=(-1/2,t_P), D|u, b_P,t_P in P H_P. This improves the foreign alignment scale independently of the depth of the inactive primary.

**B (arbitrary-rank split target collapse).** Let G=C_D x H with D>=3 odd coprime to p, H any nontrivial finite abelian p-group, p odd. If b=(1,0), t=(T,z), D|u, constant singleton incidence forces z=0, without any restriction on T, the primary rank/exponent, or the mass. In particular with T=-1/2 all cases except the exact centered elementary residual of [A102](centered-composite-direction-agent102.md) are excluded, by the [centered-primary theorem](centered-primary-complement-agent102.md). This extends A30's cyclic inactive-primary target collapse to arbitrary invariant factors.

**C (general cubic mass reduction).** If n>=48 P^3, constant singleton incidence forces precisely the centered elementary family

    G=C_D x F_P^R, D>=3 odd, (D,P)=1, R>=3,
    b=(1,0), t=(-1/2,0), D|u,

with the exact A102 scalar criterion (including the D^2 times D-supported part of P-1 dividing one oriented digit in [2,P-2]). Thus all other families at this mass, including all non-elementary inactive primaries, are excluded. This replaces the earlier 80P^4 structural threshold of [A102](non-elementary-scalar-phase-agent102.md) by 48P^3. With A42's [all-rank modular cover](centered-all-rank-quartic-agent42.md), all n>=48P^3 and P<=10^7 are excluded on the stated author-level scope. A small exact arithmetic remainder is used only in C, not A or B.

## 1. Faster full foreign digit lifting

Use the [all-odd A102 digit geometry](high-primary-mass-agent102.md), Section 4, valid for a primitive cyclic r-primary of exponent r^A, with arbitrary coprime foreign group and odd r>=3. For q=r^j,j>=2, assume q/r|u and x in (q/r)G, put m=n/q, s=floor(k/q), U=binom(floor(m/3),floor(s/3)), A0=binom(m-2,s). The coefficient contrasts in that proof exclude a next-digit violation as soon as

    A0/U > 4 r^2 min(m^2,(s+1)m).

The proof is valid at m>=100r, s>=7: Vandermonde gives A0/U>=binom(R,T), R=m-2-floor(m/3), T=s-floor(s/3). Here T>=5 and R-T>=5 by reduced s<=(m-1)/2, and R-4>=m/2 since m>=300. Thus A0/U>=m^5/3840>4 r^2 m^2, using m^3>=10^6 r^3>15360 r^2. The lift conclusion q|u and x in qG follows. This is a new quantitative use of the existing digit geometry; no new assumption on the foreign root multiplicities.

At n^3>=10^6 P^5, [A23's split-cohort theorem](split-prime-mass-agent23.md) yields exact scalar or primitive alternatives at every prime, after the established [sixth band](sixth-band-p5-agent60.md) removes k<=7P. For any scalar p, let a=1+k mod p; 2<=a<=p-1. The cleared scalar identity is

    (n a-p u)(p-1)(n-2u)=(n-2)(n-p)a(p-a).                 (1)

For every odd foreign divisor d of n and u, (d,(n-2)(n-p))=1. Hence d^2 divides a(p-a). For a primitive foreign prime r, initially r|u and x in rG; coprimality of a,p-a at r gives r^2<=p-1. Assume alignment through r^(j-1), so (r^(j-1))^2<=p-1. The next primary power q=r^j is <=r sqrt(p-1)<=p-1<=P. Then m=n/q>=100 P^(2/3)>=100 sqrt(p-1)>=100r and s>=7. The faster lift forces q|u and x in qG, then q^2<=p-1 again by (1). Induction aligns each primitive primary fully, including r=3. Their product D divides n,u and satisfies the same squared divisibility. If p is the only scalar, all foreign primes are primitive and no foreign prime can exceed p, so p=P. The direction is primitive on C_D (D>=3 by mixed order) and t_D=-b_D/2 since D|u and x_D=0. This proves A. If there are multiple scalar primes, the same full alignment holds for the primitive factors using the smallest scalar p; no uniqueness claim at this mass is made.

## 2. Arbitrary-rank split target collapse

We extend the [A30 cyclic argument, Section 6](odd-cyclic-alignment-agent30.md) to arbitrary H. Use signed raw moment identity (5) in [A23 split-cohort](split-prime-mass-agent23.md): with Q=ord chi, sum over chi, h>=0, 1<=i<=k-hQ, chi^i=eta, and 0<=j<=k-hQ-i, with factor (-1)^h binom(n/Q,h) chi(jb-t). Uniformity gives S(eta)=c0+c1 conjugate(eta(b)), c0,c1 real, at every nontrivial test.

Fix primitive alpha of C_D, let w=conjugate(alpha(1)), and average S(alpha,gamma)/(1-w) over the entire dual H. For chi=(xi,beta), write e=ord beta. The supporting index is coprime to D, xi^i=alpha, and Q=De. Because b_H=0 and D|u, the row divided by 1-w is

    beta(-z) xi(-T)/(1-xi(1)).                            (2)

For each fixed beta and full-product layer h, the admissible unit indices fill complete D-blocks since k-hDe=-1 mod D. The sum over xi in a full block is real by conjugate pairing. The sum of beta(-z) over every fixed order e is real by the same pairing, and layer bounds/weights depend on e only. Thus the average is real. But uniformity gives this average as (c0+c1 w)/(1-w); because w is nonreal, its imaginary part vanishes iff c0+c1=0. Every nontrivial pure-H moment therefore vanishes.

Suppose z!=0. A character of H detects z; raising it to an appropriate p-power gives a character eta of order q=p^j with eta(z) of exact order p. Write h0=q/p. For the pure-H test eta, all supporting characters with nontrivial C_D component have zero geometric row: their active order d divides i, Q and u, so the length is divisible by d, while their deleted phase is a primitive d-th root. Only pure-H characters remain.

For each periodized pure-H supporting order Q=qf, f=p^v, the indices 1<=i<Q have i=f r, p not dividing r, 1<=r<q. The roots beta of beta^(fr)=eta are either empty or a coset of the dual kernel of multiplication by f. Their sum of phases beta(-z) is zero unless z belongs to fH, by finite abelian annihilator duality. If z=f y, all phases are identical, namely eta(-r^(-1)y). Since eta(z)=eta(y)^f has exact order p, eta(y) has exact order p^(v+1), which in particular is <=q. Thus for v>0 the resulting exponent in the q-th root has valuation j-v-1<j-1; it is **outside** the zero residue class modulo h0. For f=1 there is exactly one root for every unit r, and its exponent is a nonzero multiple of h0. This is the only change needed in A30's root argument: the kernel cardinality is arbitrary, not f, but the phase support is unchanged. No cyclic primary hypothesis is needed.

The zero moment is an integer polynomial in a primitive q-th root. Irreducibility of Phi_q=1+X^h0+...+X^((p-1)h0) makes the coefficients in each residue fiber modulo h0 equal (after reducing exponents to [0,q-1]). The coefficient of exponent 0 in the zero fiber is zero. Hence the sum of pure order-q coefficients in each unit r=rho mod p is zero, 1<=rho<=p-1. Higher-order cohorts do not enter these equations.

Put m=n/q, s=floor(k/q), w0=1+k mod q, A=binom(m-2,s), B=binom(m-2,s-1), C=binom(m-3,s-1). The periodized signed hinge for the order-q cohort (ignoring the common sign (-1)^s) is exactly

    g(r)=A(w0-r)_+ + B(r-w0)_+ - q C.                    (3)

This is A30's signed equal-phase coefficient identity, and also follows from [A23's hinge derivation](split-prime-mass-agent23.md), Section 3, for each index. Binomials with negative lower index are zero. If s=0 all terms are nonnegative, with r=1 giving k>0, so a zero fiber sum is impossible. Otherwise A,B,C>0, 1<=s<=(m-1)/2. Write w0=pL+a, 1<=a<=p, and H_rho=sum_(l=0..h0-1) g(rho+pl). For 1<=rho<=p-2 the successive slopes are

    H_(rho+1)-H_rho = -(L+1)A+(h0-L-1)B if rho<a,
                        -L A+(h0-L)B       if rho>=a.

They differ by A+B>0, so every H_rho=0 requires a in {1,p-1,p}. For a=1 put J=L, otherwise J=L+1. The common zero slope gives J(A+B)=h0 B, i.e.

    J(m-1)=h0 s.                                         (4)

If p divides m, then gcd(h0,m-1)=1 and m-1 divides s, impossible in the reduced range. If p does not divide m, then |H|=q, since q is a character order dividing |H| and m=D|H|/q; in particular this last case has m=D. For a=1,p-1,p, respectively, u=p(h0 s+J)+delta=p D J+delta, with delta=1,-1,0. D|u forces a=p, w0=pJ. Equation (4) gives 0<J<h0, and summing the stationary hinge over the arithmetic progression (exactly as in A30) gives

    H_rho = -p h0^2 C + (p/2)[A J(J+1)+B(h0-J)(h0-J-1)]
           = -p h0^2 C + (p h0^2/2) AB/(A+B)
           = -p h0^2 C D/[2(D-1)] <0.

Here AB/(A+B)=C(D-2)/(D-1) by the binomial ratios. Contradiction. Thus z=0 for arbitrary rank, proving B. If T=-1/2, apply the exact [centered-primary theorem](centered-primary-complement-agent102.md), which handles all non-elementary H and all cyclic H. For elementary rank>=2 only the centered scalar remains. This target-collapse proof is independent of every mass estimate.

## 3. Second-size-digit obstruction modulo p^3

Suppose F_p=0, p>=5, p^3|n, and some odd foreign divisor d>1 divides n,u. Assume n>=48p^3. Set M=n/p, ell=floor(k/p), a=1+k mod p. The first-layer scalar formula is

    (M-2)[a(a-1)/(2 ell)+(p-a)(p-a-1)/(2(M-1-ell))]=p(p-1).

Here M divisible by p; a=1 is strictly negative in the scalar difference, a=p cannot vanish by odd parity, and a=p-1 would give 2p ell=(M-2)(p-2), impossible mod p. Thus 2<=a<=p-2. The exact congruence from (1) is n | (p-1)u^2-a(p-a); in particular mod p^2 it gives 2 ell=a-1 mod p. Write 2 ell=a-1+p j for integer j>=0. Multiplying the congruence by 4 and substituting gives the exact polynomial identity

    4[(p-1)u^2-a(p-a)] = p^2 F + p^3 R,
    F=3a^2-(4j+2)a-1,
    R=a^2+2aj-2a+2j+1 + p(2aj-j^2-2j) + p^2 j^2.

Thus p|F, and F cannot be zero since F=-1 mod a with a>=2. If floor(k/p^2)<7, then ell<7p and 0<=j<=13. Both scalar summands are positive, so

    (48p^2-2)a(a-1) <= (M-2)a(a-1) < 2p(p-1)ell,
    a(a-1) < (j+1)p/47.                                  (5)

For j=0, F=(a-1)(3a+1)<=4a(a-1)<p. For j>=1, F<=3a(a-1)<42p/47<p. The opposite sign is bounded by completing a square: 12(-F)=(4j+2)^2+12-(6a-(4j+2))^2<=2928, so -F<=244. Hence p>=245 would give -p<F<p, impossible for a nonzero multiple of p.

For the finite p<245 remainder, [exact integer script](../sims/cubic_scalar23.py) enumerates 39,704 (prime p, a,j) profiles satisfying the parity and range bounds before imposing p|F and (5)'s first strict inequality. Precisely five survive, shown with H=a(p-a):

| p | a | j | ell | H |
|---:|---:|---:|---:|---:|
|13|2|9|59|22|
|31|3|12|187|84|
|97|2|13|631|190|
|137|4|11|755|532|
|241|8|13|1570|1864|

None of these H have an odd square divisor >1, contradicting d^2|H from (1). This proves floor(k/p^2)>=7 under the stated assumptions. The finite range is a consequence of the completed square, not a prime-size assumption in C.

## 4. Order-p^2 split-cohort exclusion

Suppose F_p=0, b,t in pG, Q=p^2|exp G, m=n/Q>=48p and s=floor(k/Q)>=7. Assume the 3-primary, if present, is cyclic, as guaranteed in the application by k>7P and A69. The [A102 order-p^2 phase proof](non-elementary-scalar-phase-agent102.md), Sections 1-2, gives a conjugate of the leading order-Q moment of modulus at least B/(2s), B=binom(m-3,s-1). Indeed for beta=eta(b)=1 its two-scale numerator lemma and inverse DFT bound give >B; for beta!=1 its coefficient aggregation is nonconstant by the scalar size inequality, and integer differences divided by B'=binom(m-2,s-1) have denominator dividing s. Thus a conjugate has modulus >=B'/(2s)>=B/(2s). The geometry holds for every s>=1, and does not use A102's old s>=14 or m>=80p^2 error-domination premises.

For higher orders repeat [A23's split-cohort bound](split-prime-mass-agent23.md), Section 2, at Q in place of its prime p. The order-3Q cohort has at most 2(Q-Q/p) roots, since if 3 occurs its primary is cyclic by A69 and the Q-primary root is uniquely determined by the unit forced residue. Its coefficient bound is 3Q U_3, where U_d=binom(floor(m/d),floor(s/d)); all other higher orders are >=5Q. The maximal comparator has E>=3Q. Thus

    J+2K <= [6Q^2+k(k+1)] U_3 + n k U_5,
    J+2K <= (n+k)k U_3 < n^2 U_3.

The first bound also holds when 3 is absent. The Vandermonde ratios of A23 apply with m>=240. For 7<=s<=9 the first bound is <120 p^4 U_3+10 p^4 m U_5, and B/U_3>=m^4/384, B/U_5>=m^5/3840. The strict inequalities

    m^4 > 1658880 p^4 = 36*384*120 p^4,
    m^4 > 1382400 p^4 = 36*3840*10 p^4

make each error <B/36, hence their sum <B/18<=B/(2s). For 10<=s<=12 the unsplit error is <14 p^4 m U_3 and B/U_3>=m^6/46080. Since m^5>15482880 p^4=24*14*46080 p^4, it is <B/24<=B/(2s). Finally s>=13 gives B/U_3>=m^8/10321920, while m^5>10321920 p^4, implying B/m>p^4 m^2 U_3>J+2K. Here B/(2s)>B/m. All numerical margins follow from m>=48p,p>=5, and are kernel checked. The necessary moment comparator is contradicted in all cases. This replaces the old order-p^2 quantitative requirements by m>=48p,s>=7.

## 5. Finish C

At n>=48P^3 the mass premise of A holds, and all k<=7P are already excluded. Two scalar primes p<q would give n divides (q-1)a_p(p-a_p)-(p-1)a_q(q-a_q) by (1)'s congruence. Since n>(p-1)q^2/4, the scalar incompatibility proof in A23's split-cohort Section 4 (or A102 Section 3) excludes them. With no scalar all primaries are cyclic and b generates G, excluded by [A60's complete cyclic generating theorem](cyclic-generating-complete-agent60.md). With one scalar, it is p=P, and A gives full foreign alignment C_D, D>=3, D^2<=a(p-a)<=p^2/4. Hence |G_p|=n/D>=96p^2, so p^3|n. Section 3 forces s=floor(k/p^2)>=7. If p^2|exp G, Section 4 applies because m=n/p^2>=48p, contradiction. Thus G_p=F_p^R, b_p=t_p=0. Foreign alignment gives exactly b=(1,0), t=(-1/2,0), D|u, and the A102 centered equivalence applies. Since |G_p|>p^2, R>=3. All assertions of C follow.

## Evidence and scope

The new contributions are the faster foreign lifting inequality, arbitrary-rank target collapse (root-coset annihilator argument), p^3 second-digit congruence, and order-p^2 split-cohort margins. [Lean](../sims/CubicScalar23.lean) checks five named arithmetic declarations (four standard-axiom-only, one axiom-free), including the exact polynomial identity, nonzero F, negative-square identity, four strict margins, and the small survivors' absence of odd square divisors. [Python](../sims/cubic_scalar23.py) performs the finite necessary-profile enumeration. Character analysis, inherited geometry, and Vandermonde remain analytic. The unbounded rank/prime centered elementary scalar is not solved, nor are general non-elementary inactive directions in the intermediate range below 48P^3. This is a companion advancement, not a new original-problem count. Independent review requested.
