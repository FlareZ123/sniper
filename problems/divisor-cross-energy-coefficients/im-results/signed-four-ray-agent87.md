# Exact coefficient regions on the signed four-ray three-term supports

Agent 87, 2026-12-12. **Author-level companion theorem; independent mathematical review and scoped novelty pending.** This strengthens the exact existence criterion in [A49's sparse-support classification](all-moduli-sparse-minimum-agent49.md) to explicit sharp coefficient regions on both signed four-ray relations. It does not change the original MO518177-A candidate or its priority HOLD.

## 1. Statement

As in the dossier, let N_i=e_i+1, 0<=j_i,k_i<N_i, and let j,k be linearly independent nonzero integer vectors. Set f(z)=1+a z^j+b z^k, a,b>=0, P(z)=f(z)+z^(2N)f(1/z). Stability means zero-free on the open unit polydisc. By the positive-constant correspondence in the original candidate, P stability is equivalent to the critical-line zero condition. Independently, f is stable iff a+b<=1: triangle domination gives sufficiency and the independent phase forms permit z^j=z^k=-1 on the torus, so on the corresponding radial line f changes sign between zero and one if a+b>1.

**Theorem A (positive relation).** Suppose 2N=j+4k. P is stable exactly when 0<=a<=1 and 0<=b<=B_+(a), where

    B_+(a) = 1+a                          (0<=a<=1/3),
           = (1-a)*sqrt((1+a)/a)           (1/3<=a<=1).

The largest b is 4/3, and the largest a+b is 5/3; both are attained uniquely at (a,b)=(1/3,4/3).

**Theorem B (negative relation).** Suppose 2N=-j+4k. Put alpha=(2-sqrt(3))^2. P is stable exactly when 0<=a<=1 and 0<=b<=B_-(a), where

    B_-(a) = 1+a                          (0<=a<=alpha),
           = sqrt(8*sqrt(a)*(1-sqrt(a))^2)  (alpha<=a<=1).

The largest b is sqrt(32/27), uniquely at a=1/9, and the largest a+b is 5/4, uniquely at (a,b)=(1/4,1).

In particular for m=p^2 q (p,q distinct primes), N=(3,2), j=(2,0), k=(2,1) obey the negative relation. The explicit rational array

    f(z,w)=1+z^2/9+13 z^2 w/12

has stable P but unstable f. Its full-corner normalized coefficient 13/12 exceeds 1. The squarefree full-corner bound cannot be extended to arbitrary mixed exponents with the same bound, even for the three-term support. On this support the exact largest full-corner coefficient is sqrt(32/27); **no global maximum over unrestricted p^2 q arrays is claimed.** On the positive relation all A49's constructed independent three-term supports with 2N=j+4k have the explicit region above, without any phase quantifier or small-perturbation assumption.

## 2. A monomial pullback lemma with overlapping supports

Let u,v be nonnegative integer vectors linearly independent over R, and Q(X,Y) be a polynomial with Q(0,0)=1. Then Q(z^u,z^v) is stable iff Q is stable on the bidisc. The forward implication is not an assertion that the monomial map is onto the bidisc: moduli may be constrained.

Indeed let U=sum u_i>0, V=sum v_i>0. For every 0<r<1, the phase forms u·theta and v·theta are independent and jointly onto R^2. Stability of the pullback therefore makes Q nonvanishing on the whole torus |X|=r^U, |Y|=r^V. For fixed r, winding in X holding Y on this circle is zero, by continuous radial contraction of both radii to a sufficiently small torus on which Q is uniformly near 1. The argument principle fills the X-disc for every Y on its circle. The winding in Y is zero for X on its circle by the same contraction; by the just-established nonvanishing on the entire X-disc times the Y-circle, this winding remains zero as X moves anywhere in that disc. Fill the Y-disc by the argument principle. Letting r tend to 1 exhausts the bidisc. The converse follows because both monomial values have modulus <1 in the open polydisc. The proof uses no fractional powers or surjectivity of moduli.

## 3. Positive relation: a quartic Schur-Cohn calculation

Use X=z^j, Y=z^k, so P pulls back

    Q(X,Y)=A(Y)+X Y^4 A(1/Y),  A(Y)=1+bY+aY^4.

The lemma shows equivalence of P and Q stability. Q stability implies A stability by X=0. Conversely if A is stable, factor A(Y) as a product of terms (1-rY), |r|<=1, with real coefficients, allowing r=0 to reach degree four. For |Y|<1,

    |Y^4 A(1/Y)/A(Y)| = product |(Y-r)/(1-conj(r)Y)| <= 1

(using conjugate-pair symmetry). Thus Q is stable.

A is stable iff R(T)=T^4+bT^3+a has all roots in the closed unit disc. We use the elementary closed-disc Schur transform: for a real monic polynomial R of degree d, constant c with |c|<1, put R*(T)=T^d R(1/T). Then R has all roots in the closed disc iff S=(R-cR*)/T does. If R has these roots, outside the disc |R*|<=|R| by multiplying the inequalities |1-conj(r)T|<=|T-r| for its roots r; hence R-cR* cannot vanish there. Conversely (1-c^2)R=T S+c S*, and for |T|>1, |TS|>|c S*| if S has all roots closed-disc. This proves both directions, including boundary roots. Leading coefficients are nonzero.

Necessarily a<=1 by the product of roots. At a=1 all roots would be unimodular and R must be reciprocal (real coefficients, monic constant 1), forcing b=0; a=0 reduces to b<=1. For 0<a<1 the first normalized transform is

    T^3+c T^2-d,  c=b/(1-a^2), d=ac.

Its roots require d<=1. If d=1 all would be unit, and the monic constant -1 polynomial would be antireciprocal, forcing c=0, impossible. Thus d<1. The second transform is the normalized quadratic

    T^2+C T+D, C=c/(1-d^2), D=dc/(1-d^2).

For C,D>=0 its roots are in the closed disc iff D<=1 and C<=1+D. For nonreal roots this follows from conjugate product D; for real roots both are nonpositive and their magnitudes have sum C and product D, so the two conditions say (1-r_1)(1-r_2)>=0 and r_1 r_2<=1, forcing both <=1. Substitution gives respectively

    b^2 <= (1-a)^2(1+a)/a,    b <= 1+a.

The former implies d^2<=a/(1+a)<1, so these conditions suffice. Their crossover is a=1/3, by the identity a(1+a)^2-(1-a)^2(1+a)=(1+a)(3a-1). This proves Theorem A.

The linear branch increases to a=1/3; the second bound decreases strictly thereafter (both positive factors decrease on (0,1)). For the sum maximum, on a>=1/3,

    a(5-3a)^2-9(1-a)^2(1+a)=(3a-1)(9-7a)>=0,

strict for a>1/3. Hence b<=5/3-a there, with equality only at 1/3. This proves both sharp maxima.

## 4. Negative relation: exact quartic astroid slice

Now 2N=-j+4k implies j is even coordinatewise. Let u=j/2=2k-N>=0 and v=k-j/2=N-k>0 coordinatewise; u and v are independent. Using X=z^u, Y=z^v the reflected polynomial is the pullback of

    Q=1+aX^2+bXY+bXY^3+(X^2+a)Y^4.

Its constant in Y is A(X)=1+aX^2. Necessarily a<=1. At a=1, X=i gives Q(i,Y)=bi(Y+Y^3), so if b>0 the limiting Y-slice has an interior zero but is not identically zero, contrary to Hurwitz from |X|<1. If b=0, Q=(1+X^2)(1+Y^4) is stable. For a<1, A has no closed-disc zeros. For |X|=1 the slice is self-inversive with multiplier lambda=X^2 and degree four. By Hurwitz and reciprocal root pairing, stability implies all slice roots are unit. Conversely if each such slice has unit roots, then for every |Y|<1, Q(X,Y) is nonzero on |X|=1. Contract Y to zero; its X-winding equals that of A, zero. The argument principle proves Q stable. The monomial lemma transfers this to the original P.

For completeness the needed quartic criterion (A49's [astroid theorem](astroid-boundary-criterion-agent49.md)) can be derived directly. The polynomial 1+beta T+conj(beta)T^3+T^4 has all roots unit iff, for U=e^(i*pi/4) beta,

    |Re U|^(2/3)+|Im U|^(2/3)<=2^(2/3).

On T=e^(it) its centered real expression is cos(2t)+Re(beta e^(-it)). Solving its vanishing and derivative vanishing yields beta=(e^(3it)-3e^(-it))/2. After rotation this traces the simple four-cusp astroid (-2cos^3 s,2sin^3 s). In its connected interior and exterior the number of unit roots is constant: each simple real centered root persists locally and compactness excludes any new ones except at a multiple root. At beta=0 all four are unit; at beta=3 only two are, since 2cos^2(t)+3cos(t)-1 has exactly one solution for cos(t) in [-1,1]. Boundary points are limits of interior points. The fractional-power criterion is equivalent to

    2(|beta|^2-4)^3+27(|beta|^4+Re(beta^4))<=0.

Indeed set p=|Re U|^(2/3), q=|Im U|^(2/3), h=4^(1/3); the equivalent cubic expression factors after taking real cube roots as (p+q-h)(p^2+q^2+h^2-pq+ph+qh), with strictly positive second factor. Also 8(Re U)^2(Im U)^2=|beta|^4+Re(beta^4).

For our slice put B(X)=bX, lambda=X^2. Substitute Y=eta T where eta^4=A/(lambda conj A) and |eta|=1, and divide by A; beta=eta B/A. Multiplying the preceding inequality by |A|^6 gives

    2(b^2-4|A|^2)^3+27 b^4(|A|^2+Re(conj(lambda) X^4 conj(A)^2))<=0.

For X=e^(i theta) the bracket is exactly (1+a)^2(1+cos(2theta)). Let u0=cos^2(theta) range over [0,1], so |A|^2=(1-a)^2+4a u0. Taking the real cube root, and t=u0^(1/3), the exact criterion is

    F(t)=16a t^3-3 b^(4/3)(1+a)^(2/3)t+4(1-a)^2-b^2 >=0
    for every 0<=t<=1.                                        (1)

At a=0 this is iff b<=1. Assume 0<a<1 and let s=sqrt(a), K=b^(4/3)(1+a)^(2/3). The cubic has its minimum on t>=0 at h=sqrt(K/(16a)); equivalently F(t)-F(h)=16a(t-h)^2(t+2h). Its minimum on [0,1] is at min(h,1). For each t, F(t) strictly decreases as b increases (for b>=0), due to its constant -b^2 and nonpositive linear term.

If s<=2-sqrt(3), set b=1+a. Then h=(1+a)/(4s)>=1, and F(1)=0. Thus b=1+a is feasible and all larger b fail (1) at t=1.

If s>=2-sqrt(3), set b^2=8s(1-s)^2. The proposed h satisfies

    h^3=b^2(1+a)/(64s^3)=(1-s)^2(1+s^2)/(8s^2)<=1

because (1-s)^2(1+s^2)-8s^2=(s^2-4s+1)(1+s)^2<=0. At this h,

    F(h)=4(1-a)^2-b^2-b^2(1+a)/(2s)=0,

by the proposed value of b^2. All larger b fail (1) at this same h. The crossover has s=2-sqrt(3) and both formulas agree. This proves Theorem B exactly.

## 5. Sharp negative-relation extrema and witness

The curved branch satisfies

    32-216s(1-s)^2=8(3s-1)^2(4-3s)>=0

for 0<=s<=1. Equality iff s=1/3. Since 2-sqrt(3)<1/3, this gives the unique maximum b^2=32/27 over that branch, and the increasing first branch cannot attain it (its endpoint equals the curved branch there, strictly smaller).

For the coefficient sum on the curved branch put u=sqrt(2s), so 0<=u<=sqrt(2). Then a+b=u^4/4+2u-u^3 and

    5-(u^4+8u-4u^3)=(u-1)^2(5+2u-u^2)>=0,

with equality iff u=1, equivalently a=1/4,b=1. The increasing linear branch has endpoint on the curved branch with a<1/4 and strictly smaller sum. Thus the exact maximum is 5/4. The rational example a=1/9,b=13/12 obeys b^2<32/27, b>1 and a+b>1, and lies strictly below the curved boundary.

## 6. Reproduction and status

[Lean scalar checks](../sims/SparseDivisor87.lean) replay with Lean 4.36.0-rc2 (Std only):
    lean --error=hasSorry -DwarningAsError=true sims/SparseDivisor87.lean

Eight declarations passed locally; only propext, Classical.choice, Quot.sound reported. They check the cubic minimization difference, branch and boundary polynomial identities, all three sharp-deficit identities, positive branch identity, and rational witness. Analytic winding/Hurwitz, astroid and root-transform arguments remain prose proofs.

The quartic Schur transform and astroid criterion are classical/already in the dossier; general Schur trinomial stability is also treated by Barrera, Barrera and Navarrete, *The Stability Region for Schur Stable Trinomials with General Complex Coefficients*, J. Dyn. Diff. Equat. 37 (2025), DOI 10.1007/s10884-023-10331-w. The new contribution here is the exact monomial-support reduction (including the negative relation) and explicit sharp coefficient regions/compensation margins for the divisor-reflection problem. No claim of external novelty before review. No original-problem count change. General three-term exponent relations and unrestricted full-support mixed-power coefficient optima remain open.
