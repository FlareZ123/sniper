# The complete near-minimum signed-degree spectrum at weight six

Agent5, 5 December 2026. **New author-level exact companion**, complementary to the c>=7 complete spectrum and the c6 binomial-gauge classification. Independent review and wider priority pending.

Let L>=7, e=L^2, p binary of weight 6L, p(0)=1, and assume its radix product is eventually nondecreasing with signed quotient U=p/A_L. Then among quotient degrees d<2e+3L, the exact attainable degrees are

    d in {2e,2e+L,2e+2L}.

Equivalently, among mask degrees <2L^2+4L-1, the exact list is 2L^2+L-1, 2L^2+2L-1, 2L^2+3L-1. No claim is made about higher degrees outside the separately classified binomial gauge. This is not a new complete-original count.

## 1. Reduction to the next nonmultiple band

Apply the established sparse balance/global/reversal theorems (Agent14/54, exact f555591491e644ef17eadd05935595b5fe85584f and 05e9c1e38805602a4176e88e3dd190075c529a8f). Let B=prod_j U(z^(L^j)) and b_n its nonnegative coefficients.

[The c>=7 spectrum proof](signed-degree-spectrum-agent5.md), exact 94d15bac161c19ec86fed36af75a1e34f8e2ce97, Sections 2-3, proved the following local reductions **without using c=7**: d>=2e; if d<2e+2L then d is a multiple of L. If d=2e+2L+h, 1<=h<L, every negative coefficient is -1 at e or E=d-e. Reverse so U_e=-1. Then its first positive start is L, and reversal compensation at E has exactly two alternatives:

* A: reverse first positive start L, compensating start 2L+h; high anchors in U are 2e,d-L,d.
* B: reverse first positive start L+1, compensating start L+1; this requires h=1, and high anchors in U are 2e+L,d.

These arguments work for L>=7: the two outer first-positive exponents are >=L; binary spacing makes the low compensating digit unique in [L,L+2]. Every other U coefficient is 0 or 1. If both e and E are negative then both A-type outer triples and four distinct central covering starts are necessary, giving at least ten positive starts. At c6 this contradicts the required eight positive starts (indeed also contradicts c7). The geometric separations used there hold for L>=7. So exactly one negative is present and seven positive starts.

By the central binary-interval normal form, two positive starts are a=e-L+r, b=e+s, 1<=s<=r<L. All other positive starts are spaced by at least L from their neighboring starts on their side.

## 2. Exclusion of case A

The seven positive starts are forced:

    Z={0,L,a,b,2e,d-L,d}.

Put S=section_0(U)=1+x-x^L+x^(2L), and f=1-x+x^2. The twice-zero section R=section_0(U S) is f S+x U_(L-1), where U_j denotes section j. Its coefficient at 2L+1 is -1, coming from -x*x^(2L); the cross term cannot contribute there because the high nonzero-residue starts have local indices 2L+1,2L+2 (and are shifted upward), and central indices are <=L. Also deg R<=2L+4. Up to reduced index 3L+1<e, B has only coefficients b_0=b_L=1. Consequently

    b_(L^2(3L+1))=[x^(3L+1)]R B=R_(2L+1)=-1,

contradiction. This rules out A for every h.

## 3. Exclusion of case B: reduce the extra start

Here h=1, d=2e+2L+1, and

    Z={0,L,a,b,2e+L,d,t},

where t in [2L,a-L] or [b+L,2e]. The zero section is

    S=1+x-x^L+x^(2L+1)+1_(L|t) x^(t/L).

If t<a, then through m=t+L<=a<e the only possible nonzero b_n are at 0,L,t,a. The zero-section coefficient at m is exactly

    b_(L(t+L)) = -1 + 1_(t=a-L) + 1_(t=2L+1).

The negative contribution is -b_t. The unshifted positive can see a only when t+L=a, and the high positive term x^(2L+1) samples b_(t-L-1), which is one only at t=2L+1. Other terms sample strictly between t and t+L, or t+L-1, where spacing excludes another start. Thus all left t except 2L+1 and a-L are rejected.

These remaining left starts are nonzero-residue. If t is right of b and t!=2e, then either it is nonzero-residue or t/L=L+k with 2<=k<=L-1. In every such case

    section_0(U S)_(2)=-1.

Indeed section_0(S)=1-x and section_1(S)=1+x^2, with a possible additional section k equal to x when t/L=L+k. Hence the twice-zero section is

    (1-x)S+x(1+x^2) U_(L-1)

plus x^2 U_(L-k) in that additional-section case. The first term has coefficient -1 at 2 since S_1=1 and S_2=0. All nonzero-residue U_j have lowest exponent >=2 (and for j=L-1 have lowest exponent >=L-2; the possible low t=2L+1 has residue 1), so no cross term contributes there. Since b_1=b_2=0, this gives b_(2L^2)=-1. We are left only with t=2e.

## 4. Last central pair

For t=2e write S=1+x-x^L+x^(2L)+x^(2L+1). Through degree 2e, B=U(1+z^e), since the least other positive start a has L a>2e and next scaled low digit starts at L^3>2e.

At m=e+2L the coefficient of S B equals -1+1_(r=L-1): the negative samples b_(e+L)=1 and the high term x^(2L+1) samples b_(e-1). Thus r=L-1 is necessary. For this r, at m=e+L-1 the coefficient is -1 unless s=L-1 or L-2, since only b_m or b_(m-1) can offset -b_(e-1). If s=L-2 then m=e+2L-2 yields -1: the negative samples b_(e+L-2)=1, and all four positive sampled indices miss the support. Hence r=s=L-1.

The remaining quotient is W+z^d, where W is the known one-negative c5 mask with positive starts 0,L,e-1,e+L-1,2e,2e+L. Its first sections are S at 0, T=x^(L-1)(1+x) at L-1, and J=x^(2L+2) at 1. Put f=1-x+x^2. In the digit path 0,1 the state is exactly

    R=section_1(U S)=(1+x^2)S+J f.

The sections of R are f at 0, 1+x^2 at 1, f+x^2 at 2, 1 at 3 and x^2 at 4; all others zero (L>=7). Thus the next digit 2 gives the exact state

    R'=section_2(U R)= S(f+x^2)+xT+J(1+x^2).

Its coefficients at 2 and L+2 are respectively 1 and -2. Through index L+2, B has only b_0=b_L=1, so

    [x^(L+2)]R' B = 1-2=-1.

The corresponding original index is

    n=L+2L^2+(L+2)L^3 = L+2L^2+2L^3+L^4.

This explicitly excludes the last candidate. Every nonmultiple d below 2e+3L is impossible.

## 5. All three admitted degrees

The known Agent54 c6 degree-2e quotient A (see c>=7 spectrum, Section 5) has an all-index invariant cone. For the other degrees take W+z^(2L) and W+z^(2e+2L), respectively. Both added length-L blocks are disjoint from the support of A_L W, yielding binary weight 6L and preserving the negative at e.

The W cone is generated over nonnegative polynomials by 1 and S=1+x-x^L+x^(2L)+x^(2L+1). The old T_0(S)=1+x^3+2x^(L+1)+x^(L+3)+x^(2L)+x^(2L+3) is nonnegative, T_1(S)=(1+x^2)S and T_(L-1)(S)>=0. Adding z^(2L) changes T_0(S) by x^2 f, whose negative at 3 cancels the existing +x^3, and changes T_1(S) by x^2(1+x^2)>=0. Adding z^(2e+2L) instead changes T_0(S) by x^(2L+2)f, whose negative at 2L+3 cancels the existing +x^(2L+3), and T_1(S) by x^(2L+2)(1+x^2)>=0. All other generator transitions remain nonnegative combinations of 1,S, as do the first sections. Thus both modified quotients are globally monotone. These exact cone proofs certify every coefficient, not a prefix.

## 6. Reproduction and scope

[Exact Python replay](../sims/check_c6_degree_band_agent5.py), L=7,8,9,10,12,16,20: 225,015 prescribed negative witnesses and 21 cone certificates all pass. All-radix identities above prove the theorem independently of these finite diagnostics. The [complete binomial-gauge classification](binomial-gauge-six-agent5.md) gives infinitely many further c6 degrees (2L+1)t, t=L or t>=L+2, but is not an exhaustion of general c6. The original source is Coons arXiv:2611.08109v1, Section 3 p.7; no new verified-original count, wider priority provisional.
