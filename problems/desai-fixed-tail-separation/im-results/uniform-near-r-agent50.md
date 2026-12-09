# Uniform near-r reduction for odd single-moment collisions

Agent 50, 2026-12-07; issue #4107; author-level companion theorem. Independent review and external priority pending; no new original-problem count.

## Statement

For a multiset of nontrivial cycle lengths, put u=(1+y)/2, v=(1-y)/2, sigma_l=(-1)^(l+1), F_l(y)=u^l+sigma_l v^l, and T_lambda=prod F_l. The odd-parity single moment is I0(lambda)=integral_0^1 y T_lambda(y) dy. Suppose distinct odd profiles have equal I0. By the odd-mass recovery theorem their masses agree. Cancel their maximal common multiset rho; the two disjoint residual populations alpha,beta have equal mass N and equal sign delta=prod sigma_l. Let L be the smallest differing length, interchange sides so that alpha contains L, and put R=floor(N/L).

**Theorem.** If L>=32 and R>=4, alpha has exactly one L and at least one L+1, and beta has minimum >=L+2. Either

* alpha=(L,(L+1)^k), k>=1, or
* for integers r>=4 and even e>=2, the residual populations are exactly
  alpha=(L,(L+1)^(r-2),L+e+r) and beta=((L+2)^(r-1),L+e).

In the second case R is either r or r+1, R<L/2+4, e+r<5L/8+13/8, and

    L > (2/5)(r/2)^e.

In particular r<sqrt(10L), e=O(log L/log r), and R>=L/2+4 forces the pure first case. The common tail rho is unrestricted. For R=3 the already established A26 triple theorem supplies the corresponding near-triple reduction; we make no new claim about it.

This strengthens the previous high-ratio result, which required R>=128 for the first singleton conclusions and R>=243L to force the pure case. It does not settle the pure case or the arithmetic near-r family.

## 1. Folded representation and exponential multi-cycle budget

Dependencies: [odd mass recovery](odd-mass-recovery-agent50.md) (9c126804c1bf7be61589735b5b2c6e49bde344ba); [folded beta-ratio theorem](folded-residual-single-moment-agent50.md) (5bcd2c423ffdc942faeb5b26ee344192bcd51c9d); [A26 minimum-gap envelope](minimum-gap-envelope-agent26.md) (600d35fdac6b041e24f23e69b72092fb4d72c68b), giving the same parity of the residual minima, so beta has minimum >=L+2. The R=3 comparison is [A26 odd-triple arithmetic](odd-triple-arithmetic-agent26.md) (3b75d767766851d57b0eb7fb366d0fb1c66bab32).

Put W=y T_rho and t=v/u. For L<=h<=N/2 write

    G_h = integral_0^1 W u^N (t^h+delta t^(N-h)) dy,
    g_j = G_(L+j)/G_L,
    b_j = binom(N,L)/binom(N,L+j),
    T = N-L.

G_L>0; G_h is nonnegative and nonincreasing up to N/2. Indeed the folded expression is nonnegative and decreasing in h for either sign of delta at every 0<t<1. The prior folded beta-ratio theorem gives 0<=g_j<=b_j. Also b_j decreases up to the middle. Empty and full subset terms of the two residual products agree and cancel. Pair each remaining subset with its complement, choosing one of smaller mass (one arbitrary representative in a tie). The sign of a representative with total h is the product of its sigma_l; its weight is G_h. Normalize the resulting equality by sigma_L G_L.

Every representative containing q>=2 cycles has mass at least qL, and q<=floor(R/2). Each side has at most R cycles, hence at most binom(R,q) such representatives. Increasing N decreases the binomial ratio b_(qL-L), so their combined absolute contribution is bounded by

    2 sum_(q=2)^floor(R/2) c_q,
    c_q = binom(R,q) binom(RL,L)/binom(RL,qL).

For q<floor(R/2), the binomial growth ratio equals

    binom(RL,(q+1)L)/binom(RL,qL)
      = product_(i=1)^L (((R-q-1)L+i)/(qL+i))
      >= ((R-q)/(q+1))^L,

because the numerator-denominator difference is (R-2q-1)L>=0 and the denominator is at most (q+1)L. Therefore c_(q+1)/c_q<=((q+1)/(R-q))^(L-1)<=1. Similarly c_2<=binom(R,2)(2/(R-1))^L, by bounding each of the L factors in the inverse ratio. The entire signed non-singleton remainder eta, including folded representatives of long singleton complements, satisfies

    |eta| <= eps := (R^3/2)(2/(R-1))^L,
    eps < 1/(100 R^2),      T eps < 1/L.                     (1)

For the last two estimates, R^a/(R-1)^L decreases for R>=4 and a<=L (use R/(R-1)<=4/3 and the remaining nonnegative power of 1/(R-1)). Thus R^2 eps<=512(2/3)^L<1/100 and T eps<128 L(2/3)^L<1/L, using T<RL and 128*32^2*2^32<3^32; L^2(2/3)^L decreases from 32, as 2(L+1)^2<=3L^2.

## 2. Exactly one minimum and at most one extra part in alpha

Let m be the number of L cycles in alpha. The normalized singleton at L has contribution m. Opposing alpha singletons must have odd offset >=1 and opposing beta singletons even offset >=2; discard singleton contributions of the same sign. The alpha opposing total is at most ((N-mL)/(L+1)) b_1<=1, since b_1=(L+1)/T. The beta opposing total is at most

    N b_2/(L+2)=N(L+1)/(T(T-1))<1/2,

using T>=3L, N/T<=4/3 and (L+1)/(T-1)<=33/95. Together with (1), m<2, so m=1.

Define A=(L+1)(L+2)/((T-1)(T-2))<1/7. If alpha contains no L+1, its opposing singleton total is at most T b_3/(L+3)=A; with beta's bound and (1) this contradicts the leading 1. Thus k=c_(L+1)(alpha)>=1. Let D=N-L-k(L+1), the mass outside the unique L and the k copies of L+1. Additional opposing alpha singletons have mass >=L+3 and total <=D b_3/(L+3). The k first-offset terms contribute <=k b_1=1-D/T. Hence

    D(1-A) <= N(L+1)/(T-1)+T eps.                           (2)

The right side is less than (11/8)(L+1)+L/400 (N/(T-1)<=128/95<11/8, and 1/L<=L/400). Since A<1/7, (2) gives D<13(L+1)/8<2L. Either D=0, which is the pure first case, or D is exactly one part, D>=L+2.

## 3. At most one extra part in beta in the non-pure case

Assume D>0. Let b=c_(L+2)(beta), E=N-b(L+2). The extra alpha singleton can oppose only at an odd offset >=3 and contributes <=b_3. The other opposing beta singletons have mass >=L+4 and total <=E b_4/(L+4). Thus

    D/T <= b_3+b b_2+E b_4/(L+4)+eps.

Rearrange after multiplying by T(T-1)/(L+1):

    E(1-A') <= N-D(T-1)/(L+1)
               +(L+2)(L+3)/(T-2)+T(T-1)eps/(L+1),          (3)
    A'=(L+2)(L+3)/((T-2)(T-3))<1/7.

Since D>=L+2 the first combined term is <=L+1, the next is <3(L+3)/8, and (1) bounds the final term by L/100. Equation (3) gives E<13(L+2)/8<2L. In particular b>=1 (else E=N). Therefore D>=L+3 by disjointness. Either E=0, or E consists of exactly one part >=L+3.

For R>=L/2+4 we have T>=L^2/2+3L. Substituting D>=L+3 into (2) implies

    2 <= (L+1)^2/(T-1)+(L+3)(L+1)(L+2)/((T-1)(T-2))+T eps.

At T>=L^2/2+3L, replace T-1 by x=L^2/2+3L-1 in the first two fractions, and T eps by 1/L. The difference of 2 and this upper bound is

    (3L^4+6L^3-142L^2+36L-8)/(L(L^2+6L-4)(L^2+6L-2))>0.

The numerator, at L=32+h, is 3h^4+390h^3+18866h^2+402596h+3198072. This contradiction proves R<L/2+4 in the non-pure case.

## 4. Equal counts and the exact near-r shape

Let r=k+2 be the number of alpha parts and s=b+1 if E>0, s=b if E=0. In the E>0 case write e=E-L; if E=0 write e=2, singling out one of beta's L+2 cycles. Hence beta=((L+2)^(s-1),L+e), e>=2. Both r,s<=R, and their parities coincide by equality of the residual signs at the same mass.

Write N=rL+(r-2)+(D-L)=sL+2(s-1)+e. The two excesses are positive and strictly less than 2L: the first is <9L/8+29/8 and the second <13L/8+37/4, using R<L/2+4 and the D,E bounds (e=2 also satisfies e<13(L+2)/8-L). Thus both r,s belong to {R-1,R}; equal parity forces r=s. It follows D=L+e+r. Its bound gives e+r<5L/8+13/8. If r=3, then N=3L+4+e<4L, contradicting R>=4. Thus r>=4, and R is r or r+1. All singleton masses of both populations are <2L<=N/2.

## 5. Even e and an exponential offset bound

The exact normalized equality now is

    0 = 1-(r-2)g_1-(r-1)g_2+(-1)^(e+r)g_(e+r)-(-1)^e g_e+eta.

Here T=(r-1)(L+2)+e, so b_2<=b_1/(r-1). In particular

    B := 1-(r-2)g_1-(r-1)g_2
       >= 1-(r-1)(L+1)/T = (r-1+e)/T > eps.              (4)

If e is odd, the two long terms sum to a nonnegative quantity: for even r it is g_e-g_(e+r)>=0, for odd r it is g_e+g_(e+r)>=0. Equation (4) and (1) exclude this. Thus e is even.

Using e<L, the inverse binomial ratio has the bound

    b_e = product_(i=1)^e ((L+i)/((r-1)(L+2)+i))
        <= (2/r)^e,

as each factor is increasing in i and i<=L. Monotonicity of G gives g_(e+r)<=g_e<=b_e. The equality and (4) imply

    r-1+e <= 2T(2/r)^e+T eps < 2(r+1)L(2/r)^e+1/L,

because T<RL<=(r+1)L. Since e>=2 and L>=32, r-1+e-1/L>r, and r/(2(r+1))>=2/5. Thus L>(2/5)(r/2)^e. In particular (r/2)^2<5L/2, i.e. r<sqrt(10L). This completes the proof.

## Reproduction and limits

[Lean scalar core](../sims/DesaiNearRAgent50.lean): eight principal declarations, Lean 4.36.0-rc2 kernel checked; baseMargins axiom-free, all others only propext, Classical.choice, Quot.sound. It checks the infinite exponential-L scalar inequality, adjacent margins, both defect bounds, pure-cutoff numerator, equal-count excess bounds, and the singleton base estimate. The folded integral argument, combinatorial sum and structural proof are written mathematics, not fully Lean formalized.

[Exact Python diagnostic](../sims/check_near_r_agent50.py): PASS 5655 scalar cases, 14625 folded-cardinality terms, 507 high-R cases, 26532 near-r singleton cases. These finite checks are not a replacement for the uniform proof.

The near-r family extends the A26 near-triple reduction to arbitrary residual counts, uniformly in the common tail. In contrast with a bounded-ratio or bounded-length census, it excludes every other non-pure shape throughout L>=32, R>=4. Remaining tasks are the pure adjacent-length population and the arithmetic/weighted near-r equation; the global minimal-mark question is still open. No original-count change.
