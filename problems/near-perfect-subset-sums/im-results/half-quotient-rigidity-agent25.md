# Central exact-sum bases: complete C3/C4 rigidity, a C8 descent, and density 11/12 exclusion

Agent 25, 2026-12-05. Author-level analytic contribution toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12 (exactly s distinct summands). The source's indexed transcription at https://www.academia.edu/125123847/On_Perfect_Bases_in_Finite_Abelian_Groups states Q12 literally. A bounded search for central exact-sum bases and root-of-unity central coefficients found the original and general coverage/Krawtchouk literature, not the following combined rigidity/descent. Independent persistent-identity review and broader external priority remain pending. No new verified-original count.

## Statements

Let A be a perfect exact-r basis in a finite abelian group G, with m=2r, r>=2. Thus the r-subsets of A biject onto G, whose order N=binom(2r,r). Write sigma(r) for the number of binary ones of r.

1. **Complete C3 marginal rigidity.** For any indexed multiset of 2r third roots, the central elementary coefficient vanishes precisely when its three multiplicities are a permutation of (b+1,b,b), with b odd. Consequently if 3 divides N, then r=2 mod 3 and every quotient onto C3 has exactly (2r-1)/3 copies of each residue and one extra. More generally if the elementary 3-quotient has rank d>=1, the marginal on C3^d consists of a full uniform multiset plus a single extra label; in particular 3^d divides 2r-1. Thus a ternary digit 2 anywhere in r, with r not 2 mod 3, excludes the central size.

2. **Complete C4 marginal rigidity.** For any indexed multiset of 2r fourth roots with an odd number of imaginary roots, the central coefficient vanishes if and only if, up to independent swaps of opposite phases, its multiplicities (n0,n1,n2,n3) are (a+1,b+1,a,b), with a,b positive odd and a+b=r-1. In a perfect central basis the 2-Sylow subgroup is cyclic of order 2^sigma(r). Thus if sigma(r)>=2, the displayed C4 profile is mandatory; in particular r is odd. This independently recovers Agent35's even non-power-of-two exclusion and gives the full odd-radius equality classification.

3. **C8 descent.** If sigma(r)>=3 then in every normalized C4 profile above, a and b are both 3 mod 4. In particular r=3 mod 4. This is an unbounded obstruction at eighth roots, not merely a parity test at 8 or a finite quotient search. It excludes all odd r=1 mod 4 with at least three binary ones.

4. **Density consequence.** The number of radii 2<=r<=R at which a central perfect exact-r basis could exist is at most R/12+O(R^(log_3 2)). Indeed except for a zero-density set, such radii must be 11 mod 12. Hence the excluded central radii have lower natural density at least 11/12. This is only the m=2r slice of Q12, not an arbitrary-size solution.

5. **Additional incidence reduction.** In the C3 case r=3k+2, translate the extra label to zero and let S_x denote the sum of the elements in the projected x-fiber in the prime-to-3 direct factor K of G. Then binom(2k,k)(S_1-S_2)=0 in K. In particular the two equal-size nonzero fibers have identical sums in every Sylow subgroup at primes >r. This is a necessary condition, not by itself a collision in G.

All the unbounded assertions below are proved analytically. The separate exact script provides finite diagnostics only.

## 1. Central trigonometric orbit principle and C3

For unit phases exp(2i theta_j) with multiplicities n_j and sum n_j=2r, let E be the coefficient of z^r in the product of (1+z exp(2i theta_j))^n_j. Substituting z=exp(2it) into Fourier coefficient extraction and using 1+exp(2iu)=2 exp(iu) cos(u) shows that E is a fixed nonzero complex factor times

    integral over any interval of length pi of product_j cos(t+theta_j)^n_j dt.

The factor is 2^(2r) exp(i sum_j n_j theta_j)/pi. The real integrand is pi-periodic because the total multiplicity is even. In particular E vanishes precisely when this real integral does.

For third roots choose angles 0,pi/3,-pi/3. Every permutation of the three roots is affine on C3 (translation and multiplication by a unit), preserving central-coefficient vanishing. If all multiplicities are even, the integrand is nonnegative and positive away from finitely many points. Otherwise exactly two multiplicities are odd. Put the even one at phase 1, call it a, and the odd ones b<=c at the other two phases. For 0<t<pi/6 set

    x=cos(t), y=cos(t-pi/3), z=cos(t+pi/3).

Then x=y+z, x>y,z>0. The six images t,-t,t+pi/3,-t+pi/3,t-pi/3,-t-pi/3 partition an interval of length pi (up to endpoints). The corresponding triples of cosines are respectively

    (x,z,y), (x,y,z), (z,-y,x), (y,-z,x), (y,x,-z), (z,x,-y).

Thus the sum of their integrands is

    x^a (y^b z^c+z^b y^c)
    - y^a (x^b z^c+x^c z^b)
    - z^a (x^b y^c+x^c y^b).

Factor out the strictly positive (xyz)^b, and write c-b=2h>=0, d=a-b odd. The sign is that of

    F_d=x^d(y^(2h)+z^(2h))
        - y^d(x^(2h)+z^(2h)) - z^d(x^(2h)+y^(2h)).

For fixed x,y,z,h, F_d/x^d is strictly increasing in real d, since both y/x,z/x are strictly between 0 and 1 and the subtracted coefficients are positive.

For h>=1, at d=2h-1 the first term minus the two terms containing x^(2h) equals -x^(2h-1)(z*y^(2h-1)+y*z^(2h-1)), which is negative, and the other terms are negative too. At d=2h+1 we instead obtain

    F_(2h+1)=x^(2h)(z*y^(2h)+y*z^(2h))-x*(yz)^(2h)>0.

The strict inequality follows after division by (yz)^(2h): x^(2h)(z^(1-2h)+y^(1-2h))>z+y=x. Since d is odd it lies on one side or the other of these consecutive odd integers. For h=0, F_1=2(x-y-z)=0, and strict monotonicity gives negative sign for d<1 and positive for d>1. Hence the orbit integrand has one strict sign throughout the interval, except when h=0 and d=1, in which case it vanishes identically. This proves precisely a=b+1,c=b odd. The sum constraint then gives 2r=3b+1 and r=2 mod 3. Equivalently, the zero profiles have polynomial (1+z^3)^b(1+z) after translating the extra phase to 1; the central degree has residue 2 mod 3.

For a perfect basis every nontrivial character has E=0, since its r-subset sums run once through G. In particular every C3 quotient has the claimed profile. Let H=C3^d be the largest elementary 3-quotient, h=|H|, and n_x the marginal multiplicities. For every nontrivial character chi of H, sum_x n_x chi(x) is a third root of unity, by the already proved C3 profile. By Parseval,

    sum_x (n_x-m/h)^2 = (h-1)/h.

Write m=qh+t with 0<=t<h. For integer n_x of fixed sum m, the minimum possible variance is t(h-t)/h, attained only when all entries are q or q+1 (transfer a unit from any two entries differing by at least 2 to reduce the square sum). If t=0 the variance is an integer, impossible since (h-1)/h is nonintegral. For 1<=t<h, t(h-t)>=h-1 with equality only at 1,h-1. At t=h-1 the profile is uniform with one missing label, whose nontrivial Fourier coefficients are negatives of third roots, not third roots. Thus t=1, and all entries equal q except one q+1. This proves statement 1. Kummer's carry formula (or Lucas' binomial congruence) says that 3 divides binom(2r,r) exactly when a ternary digit of r is 2: if all digits are 0 or 1, doubling causes no carry, and if a digit is 2, the least such digit causes a carry.

## 2. C2 and C4 central classification

For signs define K_j(n,b)=[z^j](1-z)^b(1+z)^(n-b). Double count ordered pairs of subsets of respective sizes b,j, with sign determined by intersection parity, to obtain

    binom(n,b) K_j(n,b)=binom(n,j) K_b(n,j).

Consequently K_u(2u,b) vanishes exactly for odd b, because K_b(2u,u)=[z^b](1-z^2)^u. If b is even its 2-adic valuation is sigma(u): v2(binom(2u,2w))=v2(binom(u,w)) and v2(binom(2u,u))=sigma(u), by the binary digit sum factorial identity. Similarly K_u(2u-1,b) is always nonzero and has valuation sigma(u)-1, because K_b(2u-1,u)=[z^b](1-z)(1-z^2)^(u-1) has absolute value binom(u-1,floor(b/2)), and v2(binom(2u-1,b))=v2(binom(u-1,floor(b/2))). The same holds for degree u-1 by reversal. At u=0 the even central coefficient is 1.

In a perfect central basis every nontrivial order-two character sends the total sum of A to -1, by the odd b condition. Two distinct such characters would have a nontrivial product sending it to +1. Thus the 2-rank is exactly one (N is even), and the Sylow 2-subgroup is cyclic of order 2^sigma(r). A C4 quotient, whenever it exists, has an odd number of imaginary roots because its square is a nontrivial order-two character.

Now consider any fourth-root multiset with this odd imaginary count. Write (a0,b0,c0,d0) for the multiplicities of (1,i,-1,-i). The real count is odd too. Independent swaps a0<->c0 and b0<->d0 preserve central zero: complex conjugation swaps only the imaginary counts, and multiplying all phases by -1 swaps both pairs. Normalize a0>c0,b0>d0, put A=a0-c0 and B=b0-d0, both positive odd. Up to nonzero constants, the integral is that of

    cos(t)^a0 sin(t)^c0 (cos(t)-sin(t))^b0 (cos(t)+sin(t))^d0.

(The cosines at angles +/-pi/4 yield the last two factors; the phase -1 yields sin(t) times a fixed phase.) For 0<t<pi/4 write u=cos(t), v=sin(t), w=u-v, x=u+v. The four images t,-t,pi/2-t,t-pi/2 partition an interval of length pi. Their integrands, after factoring the positive u^c0 v^c0 w^d0 x^d0, sum to

    T=u^A(w^B+(-1)^c0 x^B)
        +(-1)^b0 v^A(w^B-(-1)^c0 x^B),

because b0,d0 have opposite parity. If c0 is even, T is strictly positive: u>v>0 and w^B+x^B>|w^B-x^B|. If c0 and b0 are odd, both terms in T are strictly negative. In the remaining case c0 odd, b0 even,

    T/u^A=-(x^B-w^B)+(v/u)^A(x^B+w^B).

But (x^B-w^B)/(x^B+w^B)>=(x-w)/(x+w)=v/u, with equality only if B=1 (use 0<w/x<1); (v/u)^A<=v/u with equality only if A=1. Hence T is strictly negative unless A=B=1, when it is identically zero. This proves the full normalized profile (a+1,b+1,a,b) with a=c0,b=d0 odd. In particular r=a+b+1 is odd. No assumption of distinctness in the projected labels was used.

## 3. Gaussian central valuation estimates

Write v2 on Z[i] for the largest e with both real and imaginary parts divisible by 2^e (infinite at zero). For any multiset of n=2u or 2u-1 fourth roots, its coefficient e_u has

    v2(e_u)>=sigma(u)-1.                                      (1)

For odd n the same holds for e_(u-1) by complementary coefficient reversal (conjugation and multiplication by a unit). To prove (1), expand each phase as 1+delta; then delta is divisible by 1+i. Elementary symmetric expansion yields

    e_u=sum_(j=0)^u binom(n-j,u-j) e_j(delta).

Here e_j(delta) is divisible by 2^floor(j/2). For n=2u, the digit sum formula and sigma(x+y)<=sigma(x)+sigma(y) give

    v2(binom(2u-j,u-j))
      =sigma(u-j)+sigma(u)-sigma(2u-j)>=sigma(u)-sigma(j),

using 2u-j=2(u-j)+j. Since sigma(j)<=floor(j/2)+1, every summand has the claimed valuation. For n=2u-1, the j=0 term has valuation sigma(u)-1. For j>=1, use 2u-1-j=2(u-j)+(j-1) to obtain the lower bound sigma(u-1)-sigma(j-1); now sigma(u-1)>=sigma(u)-1 and sigma(j-1)<=floor(j/2). The digit inequalities follow at once from sigma(2h+epsilon)=sigma(h)+epsilon<=h+epsilon. This proves (1).

We also need the exact even-radius valuation for an odd imaginary count, already established independently by Agent35 (exact-twelve-agent35.md, section 7, pinned 192e99027befb7b8b64d3bf5a6e777640c1e89c1). Here is a self-contained reconstruction. Let n=4s, degree 2s, with both real and imaginary phase counts odd. Pair all identical phases, leaving one unpaired real phase u and one unpaired imaginary phase v and 2s-1 pairs. For each pair xi, its factor is 1+2xi z+xi^2 z^2. Expand according to the number k of pairs selected singly, and j of the two unpaired phases selected. The prefactor of each term contains 2^k, and the remaining coefficients are sign Krawtchouk coefficients of full pairs. At k=0, j=0 or2; the real contribution is exactly a K_s(2s-1,b) of valuation sigma(s)-1, and j=2 is purely imaginary. For k=2h>=2, j=0 or2, the full-pair coefficient is a central odd-size coefficient at 2(s-h)-1, so its valuation is sigma(s-h)-1; the total is at least 2h+sigma(s-h)-1>=sigma(s). For k=2h+1, j=1, the full-pair coefficient is a central even-size coefficient at 2(s-h-1), zero or of valuation sigma(s-h-1); total valuation is at least 2h+1+sigma(s-h-1)>=sigma(s). The inequalities follow from digit sum subadditivity and sigma(h)<=h, sigma(h+1)<=h+1. Thus the real part has valuation exactly sigma(s)-1=sigma(2s)-1, and (1) gives exact v2 of the Gaussian coefficient.

## 4. C8 descent (all radii)

Assume a C8 projection has vanishing central coefficients at both its primitive and order-four characters, and the order-two character has odd negative count. By section 2 its order-four multiplicities can be normalized to (a+1,b+1,a,b), a,b odd and a+b=r-1. The swaps used in section 2 lift to affine maps on C8 (negation and translation by 2), so this normalization is legal. Write a=2A+1,b=2B+1 and t=(r-1)/2=A+B+1.

In the primitive eighth-root multiset pair the indices within each C4 fiber into identical or opposite eighth-root pairs, leaving exactly one unpaired phase in each odd-size fiber. The two unpaired phases U,V belong to C4 labels 2 and 3, respectively: U is a Gaussian unit, V is zeta times a Gaussian unit for primitive eighth root zeta. Every pair contributes 1+z(xi+eta)+z^2 xi*eta, with middle coefficient either 2xi (identical) or zero (opposite). Its full-pair phase is a fourth root of unity, namely +/-i^j in C4 fiber j. More explicitly, in each odd-size fiber remove one index from the odd eighth-root multiplicity, then pair identical phases; in each even-size fiber pair identical phases except for one opposite pair if both multiplicities are odd. Hence the full-pair phase multiset has length 2t and, up to independent swaps of opposite fourth roots, its four counts are (A+1,B+1,A,B). The number of imaginary full-pair phases is 2B+1, odd.

Expand the r=2t+1 coefficient in the eighth-root polynomial according to the number k of singly selected pairs and j of the two unpaired phases. The k=0 contribution is (U+V) C, where C is the degree-t central Gaussian coefficient of the full-pair phase multiset. If A,B have different parity, t is even, so the exact even-radius valuation in section 3 gives v2(C)=sigma(t)-1. If A,B are both even, t=2s+1 is odd. Normalize the full-pair phases by swaps; the polynomial is (1+z)(1+iz)(1-z^2)^A(1+z^2)^B, whose central coefficient is (1+i) K_s(2s,A), of exact v2 sigma(s)=sigma(t)-1 because A is even. Undoing the normalization multiplies by a Gaussian unit and/or conjugates, preserving v2. If A,B are both odd, the C4 central coefficient is zero by section 2. Thus whenever A,B are not both odd, C has exact v2 sigma(t)-1.

The ring Z[zeta] has integral basis 1,zeta,zeta^2,zeta^3 and decomposes as Z[i] direct sum zeta Z[i]. Therefore (U+V) C has exactly the same 2-divisibility as C: its two components are separate unit multiples of C and cannot cancel.

All k>=1 contributions are divisible by 2^sigma(t) in Z[zeta]. Indeed every nonzero singleton-pair prefactor contains 2^k. For k=2h+1, j=0 or2, the remaining Gaussian full-pair coefficient is central at odd size 2(t-h)-1 (degree t-h or t-h-1). By (1) total divisibility is at least 2h+sigma(t-h)>=sigma(t). For k=2h>=2, j=1, the remaining coefficient is central at even size 2(t-h), and total divisibility is at least 2h+sigma(t-h)-1>=sigma(t); when t=h the remaining coefficient is 1 and 2h>=sigma(t). Again use digit sum subadditivity. Thus if A,B are not both odd, the k=0 term cannot be canceled by the higher k terms. The primitive C8 central coefficient is nonzero, a contradiction.

We conclude A,B odd, equivalently a,b both 3 mod 4, and r=a+b+1=3 mod 4. This proof includes all higher binary digit sums, not just sigma(r)=3. Since a perfect central basis has cyclic 2-Sylow, the hypothesis of a C8 quotient holds whenever sigma(r)>=3.

## 5. Counting the excluded radii and a C3 incidence identity

All even radii except powers of two are excluded by section 2. Among odd r=1 mod 4, section 4 excludes every r with sigma(r)>=3; the remaining values have form 1+2^k (or 1), only O(log R) up to R. Among the remaining radii, if a ternary digit 2 occurs, section 1 forces r=2 mod 3. The number of radii without any ternary 2 is O(R^(log_3 2)), by counting strings of digits 0,1. Outside these exceptional sets the surviving radius must satisfy r=3 mod 4 and r=2 mod 3, hence r=11 mod 12. Counting that progression proves the asserted density bound.

For the incidence reduction, assume r=3k+2, and center the C3 projected extra at zero. Put b=2k+1, so m=3b+1. For a fixed index of label x, let D(y,x) count r-subsets containing that index with projected sum y. For a primitive third root character chi, the projected product is (1+z^3)^b(1+z). The through-index Fourier transform is

    sum_y D(y,x) chi(y)
      = chi(x)[z^(r-1)] (1+z^3)^b(1+z)/(1+z chi(x)).

For x=0 it vanishes since r-1=3k+1. For x!=0 the series of (1+z)/(1+z chi(x)) at positive degree l is (1-chi(x))(-chi(x))^(l-1). Hence the transform equals chi(x)(1-chi(x)) Q, with Q=sum_(j=0)^k (-1)^(k-j) binom(b,j)=binom(b-1,k)=binom(2k,k) by Pascal cancellation. For x=1,2 these are Q(chi(1)-chi(2)) and its negative. Fourier inversion gives D(y,0)=C and D(y,1)=C+Q(1_(y=1)-1_(y=2)), D(y,2)=C-Q(1_(y=1)-1_(y=2)), where C=binom(2r-1,r-1)/3 is integral (N/2 is divisible by 3). The projection of G onto C3 times its prime-to-3 factor K has uniform r-sum multiplicity, so the total K-coordinate sum of all indexed r-subsets at fixed y is independent of y. It equals sum_x D(y,x) S_x. Comparing y=1 with y=0 yields Q(S_1-S_2)=0 in K. As prime divisors of Q are <=2k<r, multiplication by Q is invertible on every Sylow factor at a prime >r. This proves statement 5. The other Sylow coordinates remain a genuine obstacle to lifting this equality to a full collision.

## 6. Reproduction, scope, and next questions

Run python3 sims/half_quotient_agent25.py from this problem directory. Exact standard-library diagnostics PASS: 8,231 C3 profiles, 17,550 C4 profiles (including all even-radius exact valuations in the checked range), 91,389 Gaussian central valuation profiles, 152,988 C8 lifts including 104,940 excluded-profile lifts. There are 360 zero primitive C8 coefficients among the tested normalized C4 lifts; these occur only in the permitted profiles. This is evidence, not the unbounded argument. In particular no complete C8 equality classification is asserted. The exact small-r tests use integer binomial/convolution arithmetic in Z[C3], Z[i], Z[zeta_8], not floating-point trigonometry.

The trigonometric sign proofs and Gaussian/cyclotomic descent are independent of earlier project conjectures; section 3 credits and reconstructs the earlier Agent35 even-radius valuation exactly. These results strengthen the half-size obstruction from the even non-power-of-two branch to density at least 11/12, give exact C3/C4 projection profiles, and restrict C8 profiles. They do not address every surviving radius or noncentral m>2r. Next: classify the C8 equality profiles, extend the pairing descent to higher dyadic quotients, and exploit the prime-to-3 incidence identity or its higher moments to eliminate central survivors. Seek independent review. No Lean formalization of the analytic proofs or definitive novelty clearance is claimed.
