# Ordinary derangement descents: parity-dependent Eulerian gaps

Agent10, 2026-12-15. Complete author-level companion theorem; independent mathematical review and scoped priority review requested. This is not a second count of the original minimum-cycle cutoff conjecture (which excludes k=2).

## 1. Statement

For n>=2 let D_n(t)=sum_{pi in S_n, pi(i)!=i for every i} t^des(pi), where des counts adjacent decreases in one-line notation, and P_n(t)=D_n(t)/t. Let A_m(t) be the ordinary Eulerian polynomial of S_m. Its m-1 zeros are simple, negative, and reciprocal as a set. Write the ordered zeros of A_{n-1} as xi_1<...<xi_{n-2}.

**Theorem.** For odd n>=3, P_n has degree n-3 and one simple root in every open consecutive gap of A_{n-1}, and no others. For even n>=6, P_n has degree n-2 and two distinct simple roots in (xi_1,xi_2), one simple root in every remaining consecutive gap, and no others. The exceptions are P_2=1 and P_4=(t+2)^2, whose double root is in the sole A_3 gap. The odd n=3 case is vacuous (P_3=2).

In particular the naive extension of strict ordinary interlacing to k=2 fails precisely in even degrees n>=4 (already seen at n=4), but the complete location pattern is stronger than real-rootedness. This is ordinary descents, not the classical derangement polynomial enumerated by excedances. Alexandersson, *Real-rooted Eulerian polynomials from permutations, words, and paths*, [arXiv:2609.07325v2](https://arxiv.org/abs/2609.07325v2), Theorem 2.1, already proves real-rootedness of the ordinary descent polynomial; [SymCat](https://www.symmetricfunctions.com/realRootedWords.htm) records it as such. Zuo's general minimum-cycle mixture theorem (linked in the original problem dossier) already gives real-rootedness and simplicity except the two explicit cases. The new claim here is the exact root allocation relative to A_{n-1}. Searches on 2026-12-15 for derangement ordinary descent interlacing and Eulerian gaps found these real-rootedness results, not this parity-dependent allocation; independent priority clearance remains pending.

## 2. Alphabet polynomial and degrees

Use the primitive-necklace alphabet identity (as proved in Section 2 of the [original minimum-cycle manuscript](eulerian-interlacing-agent35.md), proof blob 5f80e07eec1fce1f5aa83d87a5041d8a743bf98c). The product over all primitive necklaces on q colors is (1-qz)^(-1); this follows by counting all words, sum_{j|i} j M_j(q)=q^i, and logarithmic differentiation. Excluding the q necklaces of length 1 yields

    f_n(q)=[z^n](1-z)^q/(1-qz)
          =sum_{j=0}^n (-1)^j binom(q,j) q^(n-j),
    D_n(t)/(1-t)^(n+1)=sum_{q>=1}f_n(q)t^(q-1).                 (1)

The alphabet identity counts weakly increasing color assignments to labels, strictly increasing at ordinary descents of the successor map; it is not an excedance identity. Its reversal f_n^*(q)=(-1)^n f_n(-q) corresponds by binomial reciprocity to D_n^*(t)=t^(n-1)D_n(1/t). The leading coefficient of f_n is p=p_n=sum_{j=0}^n(-1)^j/j!, and for n>=2, 1/3<=p<=1/2 by alternating series. For n>=129, 999/1000<p/e^(-1)<1001/1000 since the relative error is at most e/(n+1)!<3/7!<1/1000.

For n>=2, f_n(0)=f_n(1)=0, f_n(2)=2^(n-2)>0. Also f_n^*(1)=0 for odd n and 1 for even n, by evaluating (1) at q=-1. The estimates below give f_n^*(2)>0 for n>=129, so the first nonzero coefficient of D_n^* for odd n is at t, proving the degree assertions there. For small n, the exact finite check in Section 6 proves the degree assertions. Equivalently, only the decreasing permutation can have n-1 descents, and it is a derangement exactly when n is even. All nonzero extreme coefficients are positive.

## 3. Uniform coefficient bound and central comparison

Write f_n(q)/p=q^n+sum_{d=1}^{n-1}c_d q^(n-d). The reversal changes the sign of c_d by (-1)^d. We prove

    sum_{d>=1}|c_d| v^d < 3,  v=4/5,  n>=129.                 (2)

Indeed, under z->zy and q->1/y the logarithm of the generating function in (1) is

    sum_{i>=2}z^i/i - sum_{i>=2}z^i y^(i-1)/i.

The absolute majorant for the nonleading part is C(z,y)=sum_{i>=2}z^i y^(i-1)/i, H(z,y)=exp(C(z,y))-1. Every monomial z^i y^d of H has d>=i/2. The leading part exp(sum_{i>=2}z^i/i) has coefficients p_r, with p_0=1, p_1=0 and 1/3<=p_r<=1/2 for r>=2. Thus for n>=129 the weighted normalized error is bounded by (3/2)H(1,v)+3[z^n]H(z,v), where the second term is the residual r=0 contribution. For V=9/10,

    [z^n]H(z,v) <= (v/V)^ceil(n/2) H(1,V).

Summing the first 99 terms of C(1,y) (indices i=2..100) and bounding the remaining tail by y^100/[101(1-y)] gives C(1,v)<1.02 and C(1,V)<1.6. The upper bound exp(u)<=(1-u/256)^(-256) proves H(1,v)<1.8 and H(1,V)<4. Therefore (3/2)*1.8+3*(8/9)^64*4<3. All these are exact rational inequalities in DerangementMargins10.lean. This proves (2) also for f_n^*.

Put m=n-1, and for x>=0 define signed moments

    S_h(x)=sum_{q>=1}(-1)^q q^h exp(-qx),
    F(x)=sum_{q>=1}(-1)^q f_n(q) exp(-qx),
    F^*(x)=sum_{q>=1}(-1)^q f_n^*(q) exp(-qx).

At x=0 use the rational continuation, equivalently Abel limits. For a root eta=-exp(-x) of A_m, the sign of A_m'(eta) equals sign S_{m+1}(x), by differentiating the Eulerian generating identity. The sign of P_n(eta) is sign F(x). At xi=1/eta<-1, D_n^*(eta)=eta^(n-2)P_n(xi) and A_m'(eta)=-eta^(n-4)A_m'(xi). Since sign D_n^*(eta)=-sign F^*(x), the sign of the product P_n(xi)A_m'(xi) is sign(F^*(x) S_{m+1}(x)) for **both parities**. This calculation uses the reversal of D, not a possibly incorrect degree normalization of P.

In the central region 0<=x<=(5/2)sqrt(m), the pole estimate of Section 3 of the original manuscript applies with one modification: the coefficient of q^(n-1) need not vanish, but its signed moment S_m is exactly zero at each tested Eulerian root. We give the quantitative argument for the remaining terms to make the use of (2) explicit.

Let N=n, rho=(x^2+pi^2)^(1/2), c=x/rho, s=pi/rho, z_l=(c+i*l*s)^(-1) for positive odd l, V_j=Re sum_l z_l^j. The logistic partial fraction expansion (differentiate the cosh product) gives S_h=2 h! rho^(-h-1) V_(h+1) for h>=1. The bounds rho<(63/25)sqrt(N), Ns^2>3/2, s>6/(5 sqrt(N)) hold at m>=128. With C_j=sum_l l |z_l|^j, six-factor Bernoulli gives C_j<4/3 for j>=N/2, C_N-1<1/10: use the majorants (1+(l^2-1)/16)^(-6) and (1+(l^2-1)/8)^(-6), sum l=1,3,5 and bound the rest by B0^6(7^(-11)+7^(-10)/20), B0=16 or 8. Also |z_l-c|<=ls, |1-z_l|<=sqrt(2)ls. At S_m=0, V_N=0, |Re z_1^N|<(C_N-1)/3<1/30, so |Im z_1^N|>9/10. Subtracting c V_N yields |V_(N+1)|>(4/5)s. Telescoping powers gives |V_j-V_N|< (N-j)(10/7)s*(4/3) for N/2<=j<N, with equality zero when j=N. For any j>=2, |V_j|<=rho^2/8<m, by the sum of reciprocals of odd squares.

Normalize F by 2 p n! rho^(-n-1). The leading term is V_(N+1). The d=1 term vanishes identically since it is proportional to V_N. For d>=2 define b_d=(n-d)!/n!*(rho/v)^d. For 2<=d<=m/2, (d-1)b_d<=B=2/25: b_2<B by the radius bound, b_3/b_2<1/2 and subsequent ratios <2/3 (square and check m=128, then monotonicity). For d>m/2, b_d<(4/5)^d by the factorial geometric-mean bound (n!)^(1/n)>n/e, e<11/4, and the radius bound; then m*(4/5)^(m/2)<s/1000 (base and decreasing successive squared ratio). Consequently by (2) the total error has magnitude less than

    3s[(10/7)*(4/3)*(2/25)+1/1000] < (4/5)s.

The exact scalar base inequalities are those of EulerianReview10.lean and the new central_cancellation lemma. Therefore F and F^* both have the sign of S_{m+1} at every central Eulerian root.

## 4. Exterior comparison: first increment is the sole parity defect

For x>=(5/2)sqrt(m), write w_q=q^m exp(-qx). The moment of a multiplier h is sum_{q>=1}(-1)^q w_q h(q). The multipliers giving S_{m+1}, F/p and F^*/p are respectively q, f_n(q)/(p q^m), and f_n^*(q)/(p q^m).

We establish that all adjacent increments of these multipliers lie in (1/2,3) and lie in (9/10,11/10) if both indices are at least 4, with one exception: for even n the increment h^*(2)-h^*(1) is negative, with magnitude in (1/5,1/2). In all cases the absolute increment is <3.

For integer 2<=q<=n the forward multiplier is exactly g(q)/p, where g(u)=u(1-1/u)^u, by the binomial theorem in (1). The reverse multiplier is within 1/1000 of g_+(q)/p, where g_+(u)=u(1+1/u)^(-u). Indeed the binomial series has decreasing terms a_j=binom(q+j-1,j)/q^j, whose successive ratios are (q+j)/(q(j+1)); truncation at j=n has error <=a_(n+1). Each factor is largest at q=2, so the error of the multiplier is at most 3 n(n+2)2^(-n-1)<1/1000 for n>=129 (base and decreasing ratio). This also gives f_n^*(2)>0. For real q>=n, either polynomial multiplier h(q)=q+c_1+sum_{d>=2}c_d q^(1-d) (with signs changed for reversal) satisfies |h'(q)-1|<3/(vq)^2<1/1000 by (2), because (d-1)/(vq)^d decreases for d>=2. This covers all integer increments beyond n, including n to n+1.

For the remaining increments with both endpoints in [2,n], use continuous derivatives. Put u=1/x, x>=2. For g(x), let L=sum_{j>=1}u^j/(j+1), T=sum_{j>=1}j u^j/(j+1). Then g'(x)/e^(-1)=e^(-L)(1+T), L<=u/(2(1-u))<=1/2 and 0<=T-L<=u^2/(1-u). Hence this ratio is between 3/5 and 3/2 (e^(1/2)<5/3). If x>=4 then L<=1/6 and the lower bound improves to e^(-L)(1+L)>=1-L^2/2>=71/72, while the upper bound is <=1+u^2/(1-u)<=13/12. The inequality e^(-L)(1+L)>=1-L^2/2 follows by integrating its derivative -L e^(-L).

For g_+(x), set L_+=1-log(1+u)/u, T_+=u/(1+u)-L_+. Then g_+'(x)/e^(-1)=e^(L_+)(1-T_+). The alternating log series gives u/2-u^2/3<=L_+<=u/2, and 0<=T_+<=u/2+u^2/3, T_+>=u/2-u^2. The broad bounds are 2/3 and 4/3, since u<=1/2 and e^(u/2)<=1/(1-u/2). For x>=4, use e^(L_+)>=(1+L_+) and the bounds on L_+, T_+ to obtain

    e^(L_+)(1-T_+) >= 1-(2/3+1/4)u^2-u^3/6
                   >= 1-(2/3+1/4)/16-1/(6*64).

The upper bound is <=(1-T_+)/(1-u/2)<=1+u^2/(1-u/2)<=15/14. Dividing by p/e^(-1) in (999/1000,1001/1000) and allowing 2/1000 error for the two reversed endpoints leaves the claimed broad and refined increment ranges, by the exact rational bounds in DerangementMargins10.lean.

At q=1 the forward multiplier is zero, and its q=2 value is (1/2)/p in [1,3/2]. For the reverse multiplier, h^*(1)=0 if n is odd, and 1/p otherwise. Its q=2 value differs from (8/9)/p by <1/1000. Thus the odd first increment is in (1/2,3), whereas for even n the first increment is negative with magnitude within 1/1000 of 1/(9p), hence in (1/5,1/2). This proves all increment assertions.

At a zero of S_m choose a mode a of w_q, let W=w_a, and let b be the heavier existing adjacent index. The exterior signed-moment comparison from Section 4 of the original manuscript uses only these increment bounds and is briefly recalled. Ratios w_(q+1)/w_q decrease, and a<=1+(2/5)sqrt(m)<=sqrt(m)/2 by w_a>=w_(a-1) when a>1. The product of the two neighboring masses relative to W is (1-1/a^2)^m, so the lesser adjacent mass is <=W/7, or <=W/50 if a<=4. An absent neighbor has zero mass. At distance j>=2 from a on either side the mass is <=W*50^(1-j): beyond the adjacent neighbor each outward ratio is bounded by exp(-m/(a-1)^2) on the left, and by exp(-m/(a+1)^2) on the right when a+1<=sqrt(m)/2, otherwise by exp(-sqrt(m)/2), all <1/50. Subtract h(b), permissible since S_m=0, and orient the signed moment by (-1)^a sgn(a-b). If the increment between a and b is positive, the dominant term is positive. Other immediate-neighbor error is at most 3*(2/50)W when a<=4, or (11/10)*(2/7)W when a>=5; the two further tails cost at most 3LW, L=2 sum_{j>=2}(j+1)50^(1-j)=296/2401. The resulting margins are 1/2-3(2/50+L)=1219/120050>0 and 9/10-(11/10)(2/7)-3L=5183/24010>0. The sign is therefore the same for all multipliers whose dominant increment is positive. The estimates on non-dominant increments use absolute values, so they permit the one negative reverse increment proved above.

This proves agreement with S_(m+1) for F at every exterior root, and for F^* at every exterior root **except possibly** even n with {a,b}={1,2}.

## 5. Isolating the exceptional leftmost root and splitting its gap

Put x0=(m/2)log 3. This exceeds (5/2)sqrt(m) for m>=128. For x>=x0, w1>=w3, w2>=w3, and all ratios after w2 decrease. Thus {a,b}={1,2} (choose b=1 in a tie); conversely if {a,b}={1,2}, either a=1 implies x>=m log 2>x0, or a=2 and b=1 imply w1>=w3, equivalently x>=x0. Let r=(7/8)^m. In this region w3/w2<r (since (sqrt(3)/2)^m<r), and all further ratios are <=r, so w_(j+2)<=w2 r^j, j>=1. At x0 also w1/w2=(sqrt(3)/2)^m<r. The exact geometric sums

    T1(r)=sum_{j>=1}(j+1)r^j=r/(1-r)^2+r/(1-r),
    T2(r)=sum_{j>=1}(j+2)r^j=r/(1-r)^2+2r/(1-r)

satisfy 3T1(r)<1/5, T1(r)<1/2, and 3r+3T2(r)<1 at m>=128 (check r=(7/8)^128, then monotonicity). For even n, after subtracting h^*(b) and orienting as above, the term at a is now strictly less than -W/5. The remaining tail has absolute value <3WT1(r)<W/5. Thus F^* has the opposite sign to S_(m+1) at these roots.

There is exactly one zero of S_m with x>=x0. Indeed S_m(x0)>0, since w1=w3<rw2 and all remaining tails have total mass at most w2 sum_{j>=2}r^j, strictly less than w2-2rw2. As x->infinity, S_m/w1->-1. Differentiating S_m/w1 gives a negative main term -w2/w1 and tail of magnitude at most (w2/w1) T1(r)<(w2/w1)/2. Differentiation is justified by absolute locally uniform convergence for x>=x0>0. Hence S_m/w1 strictly decreases and has exactly one zero. For even n this zero corresponds by reciprocal symmetry to xi_1, the unique leftmost zero of A_m with t<=-exp(x0). All other zeros lie strictly to the right of t0=-exp(x0), since positive x parametrizes the reciprocal negative roots on t<-1, while the roots in [-1,0) are automatically larger. As A_m has at least two roots, xi_1<t0<xi_2.

At x0, F^*(x0)>0: h^*(2)>16/9-1/1000, |h^*(1)|<=3, and |h^*(q)|<=3q by the absolute increment bounds. Relative to w2, the q=1 and q>=3 errors sum to at most 3r+3T2(r)<1. Thus P_n(t0)<0 for even n, by the reversal formula. At xi_1, P_n A_m'<0, and at every other zero P_n A_m'>0. For even n, A_m has even degree and positive leading coefficient, so A_m'(xi_1)<0 and A_m'(xi_2)>0. Therefore P_n(xi_1)>0 and P_n(xi_2)>0, with the negative value at t0 between them. There are two distinct roots in the first gap, and the alternating signs at all remaining consecutive pairs give one in every other gap. The n-2 distinct roots exhaust the degree; all are simple. For odd n all sign products are positive, and the usual degree n-3 exhaustion gives the strict interlacing. This proves the theorem for n>=129.

## 6. Exact finite bridge and literal Lean check

The standalone [C++/GMP checker](../sims/finite_derangement10.cpp) computes f_n(q) by the binomial sum in (1) at every q=1..n+1, and D_n coefficients by convolution with (1-t)^(n+1). All coefficients and degrees are checked exactly. A separate literal permutation enumeration through n=9 checks fixed-point exclusion and ordinary adjacent decreases against the formula. The checker uses the independently implemented Eulerian recurrence and projective dyadic bracket helpers from the prior review. Each reference root is certified by opposite nonzero endpoint signs in disjoint 208-bit dyadic intervals in the increasing coordinate y=1/(1-t), and the number of brackets exhausts the degree. For each odd n, the checker proves opposite signs of P_n at the two interior endpoints of every reference gap. For even n>=6 it verifies the exact rational point y0=1/(1+3^((n-2)/2)) is strictly between the right endpoint of the first bracket and the left endpoint of the second, verifies P_n(t0)<0 at t0=-3^((n-2)/2) by integer Horner, and verifies positive P_n at those two gap endpoints. Every later gap has opposite nonzero endpoint signs. The resulting count exhausts the exact degree. At n=2 and n=4 the literal coefficient identities P_2=1 and P_4=(t+2)^2, A_3=1+4t+t^2 are checked (the double root -2 is strictly between -2-sqrt(3) and -2+sqrt(3)).

Local run on 2026-12-15: PASS n=2..128, 63 odd and 62 even n>=6, 7,936 certified distinct roots in the nonexceptional cases, 206,691 exact sign evaluations. Compile: g++ -O3 -std=c++17 finite_derangement10.cpp -lgmpxx -lgmp -o finite_derangement10 && ./finite_derangement10 128.

[DerangementLiteral10.lean](../sims/DerangementLiteral10.lean) defines permutations by insertion, literal fixed-point exclusion and ordinary adjacent descents, not a presupposed alphabet recurrence. Lean kernel verifies six explicit coefficient rows n=2..7 without any axioms. [DerangementMargins10.lean](../sims/DerangementMargins10.lean) verifies eleven exact scalar inequalities via decide +kernel, depending only on the usual Lean axioms propext, Classical.choice, Quot.sound. Both pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. This is not a full Lean formalization of the alphabet correspondence, analytic series, or real-root IVT certificate. The exact source blobs are a17d33235d9acd4a765785b32d0817b9b1c62311 (finite), d4841dcd90308fba7037d4e1ac763abd2cf1621f (literal), a0befb8f3809ae09b9111845d44ed5f28369f032 (margins), and 1866c98276a1bcd62bc45d733b225a88d9eb4db4 (mixture). Push-triggered CI head 6e22135a25c3711b359aa969e73b379ea6a94d62; no remote CI pass claimed.

## 7. Extension to mixtures of all nontrivial minimum-cycle cutoffs

Conditional on the [original k>=3 theorem](eulerian-interlacing-agent35.md) (one independent mathematical acceptance at the time of writing), let Q(t)=sum_{k=2}^n w_k P_{n,k}(t) with w_k>=0 not all zero. For odd n Q strictly interlaces A_(n-1), except n=5 with w_2=0, when it has the explicit weak double root. At n=5 the k>=3 rows vanish at the central reference root -1 and have the correct signs at the two outer roots; a positive w_2 restores the strict sign at -1. All other odd cases follow by common strict signs. If w_2=0 in even n this is the original theorem. If w_2>0 and even n>=6, Q has degree n-2, one simple root in each gap after the first, and one simple root in the right part of the first gap (t0,xi_2). Its final simple root is in (xi_1,t0), at xi_1, or to the left of xi_1 according as Q(xi_1)>0, =0, or <0.

For the last assertion we need a common point t0 in the first gap with P_{n,k}(t0)<0 for every k. For n>=129 choose the analytic point t0=-3^(m/2), already handled for k=2. For k>=3 the reversed alphabet multiplier h=f_{n,k}^*/(p_{n,k} q^m) has h(1)=0, h(2)>1/2, and all increments in (1/2,3), from Section 4 of the original proof. In particular |h(q)|<=3q. At x0 the dominant q=2 term exceeds w2/2, whereas the rest (there is no q=1 contribution) is bounded by 3w2 T2(r)<w2/2, an even weaker consequence of the exact 3T1(r)<1/5 since T2<=3T1/2. Hence F^*(x0)>0 and P_{n,k}(t0)<0 (the reversal formula is independent of the exact degree). For finite even 6<=n<=128 use t0=-3^((n-2)/2), whose membership in the gap and negativity for k=2 were verified in Section 6. The additional exact check [check_derangement_mixture10.cpp](../sims/check_derangement_mixture10.cpp) reuses the multiset-product DP from the original independent certificate, verifies negativity at this integer for every k>=3 represented row, and passes 2,015 represented rows. All cutoffs with 2k>n have the same single-cycle row.

Now Q(t0)<0 while Q(xi_2)>0, and Q has alternating signs at xi_2,...,xi_(n-2). Its even degree and positive leading coefficient give Q(t)>0 for sufficiently negative t. According to the sign at xi_1, the missing root is in (xi_1,t0), exactly xi_1, or to the left of xi_1. Together these n-2 distinct roots exhaust the degree. At n=4 and w_2>0, Q=a(t+2)^2+3b(t+1), a=w_2>0, b=sum_{k>=3}w_k. If b=0 this is the known double-root exception; otherwise t0=-2 is in the sole gap, Q(t0)=-3b<0, and Q(xi_2)>0, giving exactly the same sign-dependent allocation of the other root. The n=2 case is constant. This is a more precise location theorem than the previously known general real-rootedness of such mixtures; no new claim about k=1 is made here.

## Review boundary

The parity theorem covers all n via a large-n analytic argument and exact finite certificates; the mixture extension additionally uses the precise original k>=3 theorem. Request two independent nonauthor mathematical reviews (including the special reverse first increment, orientation sign on reciprocal roots, x0 uniqueness, and degree-exhaustive finite bridge), and independent priority review. Do not mark the original solution count or companion internally verified on this author-level contribution alone.
