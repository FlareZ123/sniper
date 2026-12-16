# Exact high-mass reduction to the elementary centered scalar, including two-scalar cases

Agent 23, issue #5097. Author-level companion; independent review and external priority pending. In all statements the order n is odd and has at least two distinct prime divisors, P is its largest prime divisor, the holes are translated to 0,b, t is the translated target, u=k+1, x=t-kb/2, and 2<=k<=(n-3)/2. Uniformity means constant singleton incidence without any positivity assumption.

## Main theorem

If n^3>=10^6 P^5, every uniform candidate gives an actual uniform elementary-centered instance of the same order and size:

    G' = C_D x F_P^R, D>=3 odd, (D,P)=1, R>=2,
    n=D P^R, b'=(1,0), t'=(-1/2,0), D|u,
    ell=floor(k/P)=0 or -1 mod D, F_P=0.

If R>=3 then the original candidate itself has elementary P-primary and the stated centered form. For R=2, the arithmetic reduction is proved even if its P-primary is cyclic of order P^2 and b_P is nonzero. Thus at this mass the full nonuniformity problem is equivalent to the elementary-centered scalar equation (with the stated digit condition), and in particular the A42 all-rank modular cover rules out the entire mass range for P<=10^7 on its stated author-level scope. This lowers the previous all-structure cubic mass reduction to an arithmetic reduction at n>=100 P^(5/3).

The earlier [first-layer split cohort theorem](split-prime-mass-agent23.md) yields primitive/exact scalar alternatives, and [full foreign alignment](primary-depth-agent23.md), Theorem A, gives full primitive primary alignment when a scalar prime exists. The known sixth-band and cyclic generating results remove k<=7P and the case with no scalar prime, respectively. All steps below use these author-level dependencies.

## 1. Two scalar primes cannot occur

For an exact scalar prime r write a_r=1+k mod r, M_r=n/r and H_r=a_r(r-a_r). Recall

    (M_r-2)[a_r(a_r-1)/(2 floor(k/r))+
        (r-a_r)(r-a_r-1)/(2(M_r-1-floor(k/r)))]=r(r-1),        (1)
    n | (r-1)u^2-H_r.

We have 2<=a_r<=r-1, and if r^2|n then a_r<=r-2. For two scalar primes p<q the difference (q-1)H_p-(p-1)H_q is divisible by n. If both positive terms are <n, equality and the two-scalar incompatibility quadratic from [A23, Section 4](split-prime-mass-agent23.md) yield a contradiction. In particular three scalar primes are impossible (choose two below P, using n>=pqP), and two scalar primes must include q=P, since any greater primitive prime would divide u and hence H_p. Necessarily

    n <= (p-1)q^2/4,  q^2 does not divide n.

Every other primary is primitive and fully aligned by the foreign-alignment theorem applied with p. Consequently G=C_D x H_p x C_q, with |H_p|=p^A, D coprime to pq, D|u, b_D generating, t_D=-b_D/2, b_p,t_p in pH_p, b_q=t_q=0. We also have

    q > 4 D p^(A-1).                                      (2)

If H_p is elementary, the group is a centered split with two elementary inactive primes. D>=3 since b!=0. The exact centered averaging in Section 3 of the split-cohort proof makes all pure-inactive moments zero. For the test of order pq the leading signed hinge sum is over the unit grid modulo pq; the order-p test, using F_p=0, forces the corresponding sum over the q-multiple grid to vanish. The strict hinge gap (Section 4 of that proof) contradicts these two zero sums. These arguments use elementary inactive primaries but arbitrary coprime active cyclic D, not squarefreeness of D.

Assume H_p non-elementary. We use the local order-p^2 phase obstruction of [A23, Section 4](primary-depth-agent23.md) with the slightly improved constants m=n/p^2>=36p, m>=200, s=floor(k/p^2)>=7. The same four numerical inequalities used there hold: 36^4=1679616>1658880>1382400, and multiplying by m>=200 gives m^5>15482880 p^4 and >10321920 p^4. All Vandermonde estimates are valid from m>=200. Thus the original proof applies unchanged at these constants.

If A>=3, (2) gives s>=28 and m=D p^(A-2)q>4 D^2 p^(2A-3)>=4p^3>=36p, m>=200. Contradiction.

If A=2 and D>=3, we claim s>=7. Otherwise k<7p^2, q<p^2 (since k>7q), and (1) at q, where M_q=Dp^2, gives

    a_q(a_q-1)<14 p^4/(Dp^2-2).

But Dp(Dp-1)(Dp^2-2)>14p^4 for D>=3,p>=5; e.g. it exceeds (3p)(2p)(2p^2)=12p^4 and the sharper factors (3p-1)>=14p/5 and (3p^2-2)>=73p^2/25 give >24p^4. Therefore a_q<Dp. Now (p-1)H_q<pqDp=n and (q-1)H_p<qp^2/4<n, the incompatible equality case. This proves s>=7. By (2), m=Dq>4D^2p>=36p; since D^2|H_p<=p^2/4 and p is odd, p>=7 and m>=200. The local obstruction again applies.

### The remaining two-scalar cyclic case

Here D=1, G=C_(p^2) x C_q, q>4p, and b_p!=0 because b!=0. Normalize b=(p,0), t=(pT,0), 0<=T<p. The mass assumption p^2q>=100q^(5/3) gives q<=p^3/1000, and q>4p gives p^2>4000, so p>=67.

Write k=p ell+r, ell=p s+v, r=a_p-1 in [1,p-3], s=floor(k/p^2), 0<=v<p. The scalar congruence modulo p^2 gives 2v=r mod p. Thus v=r/2 for even r, v=(p+r)/2 for odd r.

Take a primitive character eta_H of C_(p^2) with eta_H(p)=zeta_p, and let gamma_q be nontrivial. For i coprime to p, the raw geometric row in the signed moment formula is periodic in i mod p, since its full periods vanish. In the coefficient indexing with monomial zeta_p^(-E), it counts

    G_i(E)=1_{(T-iE mod p) <= (r-i mod p)}.

Let F=sum_(i=1..p-1) G_i and P_r=sum_(i=1..r) G_i. The full unit-index prefix at k-hp^2 is (ell-hp)F+P_r. Let B be the prefix restricted to multiples of q, i<=k, p not dividing i. The mixed test (eta_H,gamma_q) is maximal order n, so its moment is exactly ell F+P_r-B. The pure test (eta_H,1) equals

    sum_(h=0..s) (-1)^h C(q,h)[(ell-hp)F+P_r]+(q-1)B.

Indeed the higher supporting order n has no positive layer, and its q-component can be any of q-1 nontrivial characters precisely at multiples of q. The moments must agree under uniformity since b_q=0.

For E not 0,1, F(E)=(p-1)/2+1_{T>r}, independent of E. To see it, use j=(T-iE mod p), h=(r-i-j mod p) and classify the carry c=(i+j+h-r)/p in {0,1,2}. If C0,C2 count carry zero and two, F=C0+(p-1-r)-C2. The two affine residue maps j,h permute F_p for E not 0,1; summing residues gives C0-C2=r+1_{T>r}-(p-1)/2. This also proves P_r=C0.

Since the moment equals c0+c1 zeta_p^(-1), any interior coefficient difference of the mixed vector is zero (Phi_p has all coefficients one). Write Delta for such a difference. Thus Delta P_r=Delta B. Subtract the pure and mixed expressions and use the alternating prefix identity U=(-1)^s C(q-1,s) to obtain

    (U-1) Delta P_r+q Delta B=0,
    (U+q-1) Delta P_r=0.

Reduced k gives s<=(q-1)/2, and strict binomial growth on this half shows U+q-1=0 only if s=1. Hence if s!=1, P_r is constant on the interior slots; C2 is also constant. P_r is the raw prime triangle of size r, target T, with holes 0,1. Reversing all residues (i,j,h)->(p-i,p-1-j,p-1-h) makes C2 the raw prime triangle of size p-2-r and target -1-T. The elementary prime triangular rigidity [A81, Section 2](two-point-deletion-agent81.md) applies after the affine change of holes to +/-1. Since 1<=r<=p-3, at least one of the two triangle sizes is at most (p-3)/2. Its constancy requires size 1, with target at a hole. Thus only r=1, T in {0,1}, or r=p-3, T in {p-2,p-1} remain when s!=1.

Use also a test of order pq, with p-component eta_H^p. Its order-pq cohort has all phases one, hence integer value. The higher cohort of order n again has no positive layer. Its forced indices i=pj have p not dividing j and q not dividing j. There are exactly p roots at each such index, all with b,t phases zeta_p^(1/j), zeta_p^(T/j). Thus its nonconstant polynomial is

    p sum_(1<=j<=ell, (j,pq)=1) sum_(h=0..r) zeta_p^((h-T)/j).

The test phase on b is one, so uniformity requires this polynomial rational. All its nonzero-exponent coefficients must agree by Phi_p. If a'=|{h-T mod p:0<=h<=r} minus {0}|, then a' is a or a-1 for a=r+1. Counting nonzero coefficients gives

    (p-1) | a'(v-z),  z=floor(ell/q)<=(p-1)/2,             (3)

because ell<pq and the number of j is (p-1)s+v-z.

For s!=1 and r=1, we have a'=1 and v=(p+1)/2, making 0<v-z<p-1. For r=p-3, a'=p-2 is coprime to p-1 and v=(p-3)/2, so (3) implies z=v and ell>=q(p-3)/2. The first term of (1) at p then is <p(p-2), the second <2, contradicting their sum p(p-1).

For s=1, ell<2p<q, so z=0. The scalar first-term bound, pq-2>4p^2 and ell<2p give

    a(a-1)<2p(p-1)ell/(pq-2)<(p-1)ell/(2p)<p-1.

If r is even, v=(a-1)/2, and 0<a'v<p-1 contradicts (3). If r is odd, 2v=p+a-1=a mod p-1, so p-1 divides a'a. If a'=a-1 this is impossible by the strict bound. If a'=a, then a^2<2(p-1) since a<=p-2, so a^2=p-1. But ell=(3p+a-1)/2 improves the bound to

    a(a-1)<(p-1)(3p+a-1)/(4p)<3(p-1)/4+a/4.

Substituting p-1=a^2 yields a<5. Even a is 2 or 4, giving p=5 or 17, contrary to p>=67. This finishes the two-scalar exclusion.

## 2. One scalar prime: a modular projection onto the exact centered digit

By the foreign alignment theorem and scalar uniqueness, the candidate is G=C_D x H, p=P, |H|=p^R, exp H=p^A, b=(1,b_H), t=(-1/2,t_H), D|u, b_H,t_H in pH, F_p=0. The group is mixed, D>=3, and D^2|a(p-a). If H is elementary, the exact [A102 centered criterion](centered-composite-direction-agent102.md) already gives the result, ruling out R=1. Otherwise R>=2 and A>=2.

Reduce all signed moments of the raw identity into the ring

    R_p=F_p[X]/Phi_D(X),

mapping the p-power roots of unity to 1 and a primitive D-root to X. This is well-defined by the coprime conductors, and Phi_D is separable modulo p. Geometric denominators 1-rho for nontrivial D-th roots are invertible. The endpoint corrections c0,c1 are integers (differences of formal integral incidence coefficients).

For a pure test of order p, the mixed supporting rows vanish in this ring: the index is a multiple of the active character order, as are u and the full layer order, so its geometric row sums a whole number of periods after reduction. For pure order p, the order-p cohort is zero by F_p=0. At order p^j, j>1, each forced index has either no roots or a coset of the dual multiplication kernel of size divisible by p; all phases reduce to 1. These cohorts therefore vanish modulo p. We conclude c0+c1=0 in F_p.

Now fix primitive alpha on C_D, let zeta=alpha(1), w=zeta^(-1), and take gamma of maximal order p^A on H. Supporting characters have exactly order Dp^A and the forced indices are coprime to Dp; there is one root per such index. After reduction, their geometric row is (1-w)K(rho), K(rho)=rho^(1/2)/(1-rho), with rho=zeta^(1/i). Complete D-blocks cancel under i<->D-i, so subtracting the multiples of p from the unrestricted unit prefix gives, with ell=floor(k/p),

    S(alpha,gamma)=-(1-w) U_A W_ell  mod p,
    W_ell=sum_(1<=j<=ell, (j,D)=1) K(zeta^((pj)^(-1))),
    U_A=(-1)^J C(p^(R-A)-1,J), J=floor(k/(Dp^A)).

Here U_A=1 mod p by (1-X)^(p^(R-A))=1-X^(p^(R-A)) over F_p. Uniformity and c0+c1=0 give S/(1-w)=c0 mod p. Inverting alpha reverses W_ell's sign but not c0, so c0=c1=0 mod p, W_ell=0 in R_p.

We lift this equality to characteristic zero using small integer coefficients. Put s0=ell mod D. Complete blocks cancel and W_s0=W_(D-1-s0), so choose c=min(s0,D-1-s0). For each unit j<=c, let r0 be the representative of pj mod D in [1,D-1]. The binary vector f_r0 on C_D supported at (h+1/2)/r0, 0<=h<=D-1-r0, has Fourier value (1-w)K(zeta^(r0^(-1))). Sum these vectors into V. Its entries lie between 0 and v0, where v0<=phi(D)/2 is the number of terms.

Let L be the set of primes dividing D and define the integer convolution operator Delta=product_(d in L)(I-T_(D/d)), where T is translation. It kills every nonprimitive Fourier frequency and has nonzero multiplier at every primitive frequency, in characteristic zero and in characteristic p. Over an algebraic closure of F_p, V has zero primitive Fourier values by the ring equality, hence Delta V is zero at all Fourier frequencies. Since p does not divide D, every entry of Delta V is divisible by p. But the product has equally many plus and minus terms and therefore

    |(Delta V)_y| <= 2^(omega(D)-1) v0 <= 2^(omega(D)-2) phi(D).

If p exceeds this bound, Delta V=0 over Z. At primitive frequencies the multiplier is nonzero; hence W_s0=0 in characteristic zero. The [A102 cotangent/doubling lemma](centered-composite-direction-agent102.md), Section 3, then forces ell=0 or -1 mod D.

It remains to show that a candidate cannot fail the strict lift bound. Since D<=p/2, failure needs omega(D)>=4, hence D>=1155. For all odd D,

    2^(omega(D)-2) phi(D) <= (3/10) D^(5/4).

Indeed divide by D^(5/4); the resulting product is at most one fourth times the product of 2(1-1/d)/d^(1/4) over distinct d|D. Each factor <=1 for d>=11 (check 11,13, then d>=17), and the fourth power of the product for 3,5,7 is (256*4096*20736)/(243*3125*16807)<(6/5)^4. Thus failure implies D^5>= (10/3)^4 p^4 >123 p^4. From D^2<=a(p-a) we have a>D^2/p. The scalar first-term inequality, M=n/p>=Dp, M-2>=4Dp/5 and a(a-1)>=a^2/2 give

    ell/p > D^5/(5p^4) > 123/5.

In particular s=floor(k/p^2)>=24 and m=n/p^2>=D>=1155. The A102 order-p^2 leading phase geometry gives some conjugate modulus >=B/(2s)>B/m, with B=C(m-3,s-1), independently of higher cohort margins. All higher cohorts and the maximal comparator have combined bound <n^2 U, U=C(floor(m/3),floor(s/3)). Vandermonde gives B/U>=C(m-3-floor(m/3),15)>=m^15/(2^15*15!), because both retained indices are >=15 and each of the 15 falling factors >=m/2. Since m^12>=m^5 m^7>123 p^4 1155^7>2^15*15! p^4, B/m>n^2 U, a contradiction. This proves the lift bound and the exact centered digit in every candidate.

The arithmetic reduction is now complete. The same n=D p^R, k, ell, a and F_p=0 obey the necessary and sufficient A102 criterion for G'=C_D x F_p^R, b'=(1,0), t'=(-1/2,0). Thus it is not merely a necessary arithmetic relaxation: the elementary instance would have constant incidences. In particular A42's bounded-prime all-rank certificate excludes it for p<=10^7.

## 3. Actual elementary structure once |H|>=p^3

If n>=48p^3 the cubic theorem already proves the structure. Otherwise |H|>=p^3 forces |H|=p^3 and D<48: p=P>=23 by A60's all-size small-prime theorem, and 3p^4>48p^3. We show s=floor(k/p^2)>=23 using only bounded coefficient arithmetic, not a prime cutoff.

Suppose ell<23p, where ell=floor(k/p). Write M=Dp^2, a=1+k mod p in [2,p-2], and 2ell=a-1+pj, 0<=j<=45, as forced by the scalar congruence modulo p^2. The scalar congruence modulo p^3 gives

    p | F=3a^2-(4j+2)a-1,

with F!=0 because F=-1 mod a. Write w=F/p. Clearing the scalar equation and reducing mod p-1 yields p-1 | C a(a-1) with C=(D-1)(D-2)>0. Write c=C a(a-1)/(p-1), positive integer. The scalar first-term bound gives

    c < C p(a-1+pj)/(Dp^2-2) < (D-2)(j+1).

The last inequality follows from a-1<p and Dp^2-2>(D-1)p^2. Also
    -((4j+2)^2+12)/(12p) <= w <= 3a^2/p
                              <= 6a(a-1)/p < 6(j+1)/(D-1).
Here the negative bound is the completed square and the positive bound uses a>=2 and the same scalar first-term bound. Thus c and nonzero w run over bounded integer sets independent of p (use p>=23 in the negative bound). Eliminating p=Ca(a-1)/c+1 gives the quadratic

    (3c-wC)a^2 + (wC-c(4j+2))a - c(1+w)=0.

This polynomial is not identically zero: if its constant vanishes, w=-1, and 3c+C>0. The finite exact scan [primary_cubic_small23.cpp](../sims/primary_cubic_small23.cpp) enumerates every odd D=3..47, j=0..45, 1<=c<=(D-2)(j+1), w within the inclusive integer bounds above, solving the quadratic (including its linear case) via integer discriminant. It reconstructs p, checks p>=23 and the parity/size constraints, D coprime to p, D|u, D^2|a(p-a), and the strict scalar first-term bound. Primality is not even required in the scan, so this is a superset of every relevant prime. Of 38,547,217 coefficient profiles, sixteen pass these necessary filters (largest reconstructed p=1985); none passes the exact cleared scalar equation. All calculations are exact; reconstruction and final scalar check use arbitrary precision. No upper bound on p is imposed.

Consequently s>=23. If H were non-elementary, apply the A102 order-p^2 leading geometry with m=Dp, B and U as above. Vandermonde gives B/U>=C(m-3-floor(m/3),15), both retained indices >=15. For m>=102 each falling factor >=m/2, and 81m^8>2^15*15!; since p<=m/3, B/U>p^4 m^3. For m<102 the only possibilities (p,D)=(23,3),(29,3),(31,3) give exact binomials 151532656696,11899700525790,39895566894540 respectively, exceeding p^4 m^3=91930287069,465746660343,742840580997. Hence B/m>n^2 U everywhere, contradicting the same necessary moment comparator. This proves the actual elementary structure for R>=3.

## Evidence and remaining scope

This is an author-level reduction using the stated previous mathematical results, not a new original-problem count. The two-scalar cyclic cancellation and the modular projection are exact analytic arguments. The bounded-coefficient cubic remainder is an exhaustive arithmetic scan; it requires no prime or group-order cutoff. The previous A23 cubic/first-layer and A102 geometry arguments contain separate arithmetic certificates. The remaining centered scalar is unproved at unrestricted P; the actual structural question for H=C_(P^2) is not resolved by the modular projection, although its arithmetic is fully reduced. Independent review requested.
