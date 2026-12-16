# Complete mixed-order middle-size singleton classification with noncyclic Sylow-2

Agent 22, 2026-12-09, issue #4276. Author-level analytic companion, independent review and scoped external priority pending; no additional original count.

## Theorem

Let G=P x O, where P is a finite noncyclic abelian 2-group and O is a nontrivial finite abelian odd-order group. Let n=|G|, k=n/2-1, and delete 0 and a=(a_P,a_O) with 0!=a in 2G. Prescribe target x=(b,c). The k-subsets of G minus {0,a} of sum x form a positive 1-design if and only if either:

(I) 2b=t a_P for an odd integer t, and 2c=-a_O; or

(II) P=C2^2, O=C_(p^r) for an odd prime p and r>=1, a_P=0, b=0, c=s a_O for an integer s satisfying

    2s+1 = 0 mod (ord(a_O)/p).

In (II), a_O!=0, and the congruence is well-defined modulo ord(a_O). It frees exactly the top base-p digit of s (no constraint when ord(a_O)=p). The complementary target is included in (I). This is a complete classification without restrictions on the odd group, the rank of P, or the deleted direction in 2G. Together with [all-order paired-primary exclusion](paired-primary-even-singleton-agent22.md) and the separate small-size classifications, it resolves the remaining reduced k>=6 singleton regime for every mixed-order G with noncyclic Sylow-2. The pure-2 cases were already classified separately.

Write N=|P|, m=|O|, E=exp(P), q=|P[2]|. We have N>=4, m>=3, n>=12. If a_O=0, the result is precisely the already proved [pure 2-primary direction mixed theorem](middle-mixed-pure2-singleton-agent22.md). We henceforth suppose a_O!=0.

## 1. Exact character formula and the weight ratio

We use the exact middle-size character formula established in Section 1 of [middle-2group-singleton-agent22.md](middle-2group-singleton-agent22.md); it requires only k odd and n/ord(chi) even, true for every character here since P is noncyclic. For chi=theta eta, theta on P of order e, eta on O of odd order d, set L=n/(ed),

    T_(ed)=ed (-1)^(L/2-1) binom(L-2,L/2-1),
    alpha=chi(a), beta=chi(y),
    f(beta)=(1+beta)/(1-beta) for beta!=1, f(1)=0.

Let B_x be the block count and r_x(y) the replication number. For allowed y the exact discrepancy is

    F(y)=n(2r_x(y)-B_x)=sum_chi chi(-x) D_chi(y),

where

    alpha!=1: D_chi(y)=2T_(ed)/(1-alpha) ([beta=1]-[beta=alpha]),
    alpha=1: D_chi(y)=T_(ed) f(beta).

Extend F by this formula at the two deleted points. The exceptional coefficient case alpha=beta=1,L=2 cannot arise at allowed points because ker chi must be exactly {0,a}. The extended F satisfies F(a-y)=-F(y).

For fixed e, the sign of T_(ed) is independent of odd d, since m/d is odd. For e,2e dividing E, with L=n/(2ed), the exact positive ratio is

    |T_(ed)|/|T_(2ed)|=binom(2L-2,L-1)/(2 binom(L-2,L/2-1))
       >= L-1, strictly for L>=4.

Equality at L=2 is immediate; for L>=4 the central Vandermonde term is binom(L-2,L/2-1) binom(L,L/2), with at least one other positive term, and binom(L,L/2)>=binom(L,2)>=2(L-1). Furthermore for L>=8 the same central factor is >=binom(L,3)>=4L, giving ratio >2L. These estimates will also handle the smaller P cases explicitly.

We repeatedly use the elementary cyclic-character Fourier expansion: for any cyclic subgroup C of a dual group, of order D, if C is nontrivial on a, the sum of its indicator-type contributions with coefficient T has Fourier coefficient at gamma in C equal to

    (1-gamma(a)^(-1)) w(C),
    w(C)=(2T/D) sum_(chi generates C) chi(-x)/(1-chi(a)).       (1)

This follows by expanding the two indicators by character orthogonality; the coefficient is zero outside C. For a cyclic subgroup trivial on a, f has Fourier formula

    f(beta)=sum_(j=1)^(D-1) (1-2j/D) beta^j.                   (2)

These identities also apply to restrictions to a primary factor with effective weights in place of T.

## 2. First force c into <a_O> by coset averaging

Assume c not in <a_O>. All points (0,c+j a_O) and (0,-c+j a_O) are allowed, for integer j. Compare their averaged F-values over a full period j=0,...,ord(a_O)-1.

For theta(a_P)!=1 the root beta=eta(+-c+j a_O) is odd-order, so beta cannot equal alpha (which has nontrivial 2-primary part); the beta=1 indicators have equal averages under sign reversal of c and j. Hence these contributions cancel in the difference of averages. For theta(a_P)=1 and eta(a_O)!=1, the two indicators have identical averages on each coset because translation by a_O interchanges their required values. So each contributes zero to either average. What remains is exactly

    difference=2 sum_(eta(a_O)=1) eta(-c) f(eta(c)) S_d,
    S_d=sum_(theta(a_P)=1) theta(-b) T_(d ord(theta)),
    d=ord(eta).

Here S_d is real by inverse pairing. We claim S_d<0 for every eta in this sum.

If a_P!=0 then N>=8, ann(a_P) has at most N/2 elements, T_d<0, and the ratio above with L=n/(2d)>=N/2 gives |T_d|>(N/2-1)|T_(2d)|. All other theta terms have magnitude <=|T_(2d)|. This proves strict domination of their sum.

If a_P=0 and N>=8, the same dominance holds against all N-1 nontrivial theta whenever L>=8, since |T_d|>2L|T_(2d)|> (N-1)|T_(2d)|. The sole uncovered case is N=8,m/d=1. For P=C2^3, use T_d=-20d,T_(2d)=-4d and sum the seven nontrivial theta to get

    S_d/d=-16-32[b=0]<0.

For P=C2 x C4, T_(4d)=4d also. Orthogonality on the order<=2 character subgroup and the full dual gives

    S_d/d=-16+32[b=0]-32[b in 2P]<0.

Finally N=4 means P=C2^2 and a_P=0. Here eta(a_O)=1 and a_O!=0 imply d<m: an order-m character would have trivial kernel. Hence L=2m/d>=6 and |T_d|>3|T_(2d)|, proving strict negativity even with all three nontrivial theta.

Thus S_d<0 throughout. For each inverse pair eta,eta^-1 with beta=eta(c)!=1, the paired factor is

    beta^(-1) f(beta)+beta f(beta^(-1))=2+beta+beta^(-1)>0

because beta has odd order and is never -1. By character separation on O/<a_O>, at least one such pair exists. All eta(c)=1 terms vanish. The averaged F-difference is strictly negative, contrary to uniformity. This proves c=s a_O for an integer s.

## 3. A fully allowed 2-primary slice forces the odd complementary value

Choose w in P with 2w=a_P and w!=0. If a_P!=0 any half works and w!=a_P; if a_P=0 take a nonzero involution. Thus every point (w,o) is allowed, and F(w,o)=0 for all o under uniformity.

If theta(a_P)!=1, then theta(w)^2=theta(a_P), so theta(w) equals neither 1 nor theta(a_P). Both indicator conditions fail regardless of eta. If theta(a_P)=1, theta(w)=+-1. For eta(a_O)=1, the target phase eta(-c)=1 because c=s a_O, and for fixed theta the inverse eta terms f(theta(w)eta(o)) cancel; self-inverse eta has f(+-1)=0. For eta(a_O)!=1, only theta(w)=1 can contribute. It follows exactly that

    F(w,o)=sum_(eta(a_O)!=1) 2 S_d(w) eta(-c)/(1-eta(a_O))
                    ([eta(o)=1]-[eta(o)=eta(a_O)]),
    S_d(w)=sum_(theta(w)=1) theta(-b) T_(d ord(theta)).

When N>=8, S_d(w)<0: ann(w) has size <=N/2, and the strict ratio as in Section 2 dominates the other theta terms. When N=4, ann(w) has two elements, the trivial character and one nontrivial theta_w, giving

    S_d(w)=-A_d+B_d theta_w(-b),
    A_d=|T_d|, B_d=T_(2d)>0.

The ratio A_d/B_d>1 for d<m, and equals 1 at d=m. If b!=0 choose w!=0,b, then theta_w(b)=-1 and every S_d(w)<0. If b=0, every S_d(w)<0 except at d=m, where S_m(w)=0. Order m occurs only if O is cyclic.

Apply (1) to the above function on O, grouping eta by cyclic subgroup C of order d nontrivial on a_O. As F(w,o) vanishes identically, for each generator gamma of C the sum of weights over cyclic supergroups of C must be zero. Descending in subgroup order gives w(C)=0 for every such C. For d with S_d(w)!=0 this means

    sum_(eta generates C) eta(-s a_O)/(1-eta(a_O))=0.

Let D be the order of eta(a_O), D>1. Reduction of units modulo d to units modulo D is surjective, with equal fiber sizes, so this is equivalent to

    H_D(s)=sum_(u mod D, gcd(u,D)=1) zeta_D^(-s u)/(1-zeta_D^u)=0.   (3)

For D=p^j an odd prime power, put g=p^(j-1). Inverse pairing gives H_D(0)=phi(D)/2, and successive differences are the Ramanujan sum

    H_D(s)-H_D(s-1)=sum_u zeta_D^(-s u)
       = 0 if g does not divide s; -g if g divides s but D does not;
         (p-1)g if D divides s.

(The last formula is the difference of the sums over all Dth roots and over the p-divisible exponents.) Consequently for 0<=s<D,

    H_D(s)=g((p-1)/2-floor(s/g)).

Its zero condition is precisely that the jth base-p digit of s be (p-1)/2. Requiring all levels j<=u is equivalent to 2s+1=0 modulo p^u.

For every p-primary component of a_O of order p^u, there is a p-power-order character of O evaluating a_O to a root of order p^u, by character separation of the cyclic subgroup (equivalently select a coordinate with maximal order). Its powers give evaluations of every order p^j, 1<=j<=u. Unless N=4,b=0 and O cyclic, all their S_d(w) are nonzero. Thus (3) at every level forces 2s+1=0 modulo ord(a_O), i.e. 2c=-a_O. Even in the special N=4,b=0 cyclic O case, if m has at least two distinct prime factors then the needed p-power-order characters have d<m and the same conclusion holds.

In the remaining case N=4,b=0,O=C_(p^r), let ord(a_O)=p^u. Proper character orders d=p^j<m give exactly evaluation orders up to p^(u-1); the top order d=m has S_m(w)=0 and imposes no condition. Thus necessity is exactly 2s+1=0 modulo p^(u-1), the exceptional condition (II).

## 4. For complementary odd target, the 2-primary target is an odd multiple

Assume 2c=-a_O, as forced outside the exceptional case. Let h=a_O/2 (unique in O). Since a_O!=0, h is neither 0 nor a_O. Thus all points (v,h), v in P, are allowed and F(v,h)=0. If eta(a_O)!=1, the odd component of beta is eta(h), a nontrivial square root of the odd component eta(a_O) of alpha. It equals neither 1 nor eta(a_O); hence both indicators vanish (alpha!=1). For eta(a_O)=1, eta(h)=eta(-c)=1. Summing such odd characters yields the exact pure-2 character formula on P, with real nonzero weights

    V_e=sum_(eta(a_O)=1) T_(e ord(eta)).

All summands have the same sign for fixed e, and the trivial eta is present.

Apply the pure-2 maximal cyclic-subgroup sawtooth argument (Section 2 of [middle-2group-singleton-agent22.md](middle-2group-singleton-agent22.md)) to this identically zero function. For completeness, if some cyclic subgroup C annihilates a_P but not 2b, choose one maximal by inclusion with these properties. Its generator's Fourier coefficient is zero; contributions from supergroups nontrivial on a_P vanish by the indicator prefactor (1), and larger supergroups trivial on a_P annihilate 2b and cancel by inversion. In C alone the coefficient, divided by nonzero V_e, is the rational sawtooth sum (2) at a primitive 2-power root of order >=4. Grouping by the order of theta(b) reduces it to coefficients at odd residues; the coefficients paired by the half-period shift differ by 1, because inversion of odd residues commutes with that shift. Divisibility by the corresponding 2-power cyclotomic polynomial would require the paired coefficients to agree. Contradiction. Thus 2b is in <a_P>. If a_P=0 this already gives 2b=0, as required in (I).

If a_P!=0 and 2b=t a_P with even t, the cyclic-group weights w(C) for C nontrivial on a_P have |w(C)|=|V_e|/2>0 (the exact primitive 2-power sawtooth weight, Section 4 of the same proof). Choose a maximal cyclic C nontrivial on a_P. Its generator's Fourier coefficient consists only of its own nonzero weight times the nonzero indicator prefactor; cyclic groups trivial on a_P cannot contain that generator. This contradicts F(v,h)=0. Therefore t is odd. This proves all necessity in (I) and (II).

## 5. Sufficiency of the main family

Assume (I), so 2b=t a_P with t odd and 2c=-a_O. Group full characters of G by cyclic subgroup C. If C annihilates a, the 2-primary and odd components separately annihilate a_P and a_O, respectively, and chi(x)^2=1. Thus inverse generators cancel all f contributions.

For C nontrivial on a, use (1). If theta(a_P) has order 2^l>=2, then theta(b) has order 2^(l+1). For a generator of C of order ed, multiply all generator exponents by the unit u specified by

    u=1+2^l mod e, u=1 mod d.

By CRT this permutes them, leaves their value at a unchanged, and negates their phase at x. Hence the weight vanishes. If theta(a_P)=1, the order of alpha is odd, and chi(x)^2=alpha^(-1). Pairing inverse generators in the weight gives

    chi(-x)/(1-alpha)+chi(x)/(1-alpha^(-1))
      =(chi(-x)-alpha chi(x))/(1-alpha)=0.

Every weight is zero. Therefore F is identically zero, proving uniformity.

## 6. Sufficiency of the exceptional family

Assume (II). Here a_P=b=0, O=C_(p^r), and c=s a_O with 2s+1=0 modulo p^(u-1), u given by ord(a_O)=p^u. For every nonzero w in P=C2^2, the slice formula of Section 3 applies. All weights at proper character orders d<m vanish by (3) because their evaluation orders are at most p^(u-1). The weight at order m vanishes since S_m(w)=0. Thus F(w,o)=0 on every nonzero P-layer.

At w=0 the same slice derivation applies: eta(a_O)=1 terms cancel, and the effective S_d(0) sums over all theta. Every weight at proper order d<m again vanishes by (3), regardless of S_d(0). Only the unique top cyclic subgroup O^* of order m may have nonzero weight. Its Fourier coefficient at every gamma is (1-gamma(a_O)^(-1)) w(O^*). Fourier inversion therefore gives F(0,o)=m w(O^*) ([o=0]-[o=a_O]), supported exactly on the two deleted points. It vanishes on all allowed points. This proves uniformity in (II).

## 7. Positivity, reproducible evidence, and scope

As in the pure-2-primary mixed theorem, every middle target is nonempty for n>=32: the trivial-character coefficient is >=2^(n-2)/(n-1), and every nontrivial coefficient has magnitude <=(k+1)2^(n/2). The sufficient inequality 2^(n/2-2)>n(n-1)(k+1) holds at 32 and persists at steps of 2, since the polynomial side grows by ratio <=(17/16)^2(16/15)<2. The only possible mixed noncyclic Sylow-2 orders n<32 are 12,20,24,28. At 20 and 28 the nontrivial character orders 2,p,2p have counts 3,p-1,3(p-1) for p=5,7. At 24 the possibilities are P=C2^3 or C2 x C4, O=C3, with their actual character counts. The following strict absolute-coefficient bounds establish positivity for every target:

    n=20: 10(3*2^10+4*2^4+12*2^2) < binom(18,9)=48620;
    n=24 (elementary P): 12(7*2^12+2*2^8+14*2^4) < binom(22,11)=705432;
    n=24 (mixed P): 12(3*2^12+2*2^8+4*2^6+6*2^4+8*2^2) < 705432;
    n=28: 14(3*2^14+6*2^4+18*2^2) < binom(26,13)=10400600.

At n=12, G=C2^2 x C3; the exact size-five classification and independent literal subset DP below cover every a and x, with minimum positive block count 18.

[Independent DP and prior-scan audit](../sims/middle_mixed_noncyclic22.py) (imports the simple invariant-factor and arithmetic routines from [middle_mixed_pure2_22.py](../sims/middle_mixed_pure2_22.py)) checks all directions in 2G and all targets for selected orders 12,20,24,28,36,40,48,60,72. It optionally audits the complete earlier exact scan (run finite_singleton22.cpp 510 14 1). Results:

    scalar checks PASS: 9654 prime-power sawtooth values
    independent DP PASS: 7368 profiles, 792 positives, 72 noncomplement exceptional profiles; n=12 minimum positive B: 18
    prior scan audit PASS: 323 groups, 1736 directions, 545404 profiles, 16320 positives, 1756 noncomplement exceptional profiles

[Lean scalar checks](../sims/MiddleMixedNoncyclic22Scalar.lean) kernel PASS nine declarations, four axiom-free. The character identities, subgroup arguments and Ramanujan/Vandermonde bridges are analytic, not fully formalized. The only finite proof tail is positivity at n=12, with exact literal DP; the entire uniformity classification is analytic. This closes the whole mixed noncyclic Sylow-2 odd-middle regime. Cyclic Sylow-2 mixed-order groups and residual C2 x non-elementary odd parity directions remain separate. Independent mathematical reviews and scoped external priority pending; no additional original count.
