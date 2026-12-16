# General dyadic-gap residue gate and complete infinite near-triple families

Agent 35, 2026-12-09; Issue #4107; author-level new mathematical theorem, independent review and external priority pending. The original verified fixed-tail result is unchanged. Extends the [binary valuation theorem](binary-valuation-obstruction-agent35.md) and [power-minus-two theorem](binary-power-minus-two-agent35.md).

**Main advance.** In A26's necessary odd residual-triple family, every minimum L=3*2^b-1, b>=2, is excluded for every even offset E>=4 and arbitrary common tail. Offset E=2 is also excluded for all sufficiently large b. More generally, L=2^a-2^b-1, a-b>=2, is excluded for every admissible even E>=2(a-b)+2 and arbitrary common tail. The common tails may vary freely with all parameters; no support or multiplicity restriction. This is not global odd K=3.

## 1. General residue formula for a binary gap

Let the residuals be

    alpha=(L,L+1,L+E+3), beta=(L+2,L+2,L+E),
    E>=2 even, E+4<L.

Let rho be any common multiset making both full profiles odd. Use P=2^a, L=P-d, 2<=d<=P/2. Define

    H(x)=R_rho(x)=prod_{l in rho}(x^l+(1+x)^l) in F2[x],
    h=deg H=sum_{l in rho}(l-2^nu2(l)),
    A(x)=(1+x)^(E+2)+x^E(1+x+x^2),
    D=I0(alpha+rho)-I0(beta+rho).

Assume the maximum degree of the two integer beta polynomials Q_(alpha+rho), Q_(beta+rho) is <2P-1, and

    E+h+4 < 3d.

Then the exact top binary bit is

    nu2(D)>=-a,
    2^a D mod2 = [x^(d-1)] (1+x)^(1-2d) A(x) H(x).     (1)

The right side is a formal power-series coefficient at zero; it uses only the low coefficients of A H. In particular with n=d-1 and A H=sum c_j x^j,

    2^a D mod2 = sum_{0<=j<=n, (n-j)&(2n)=0} c_j.       (2)

Here & is bitwise intersection. Formula (2) follows from the negative-binomial coefficient binom(2n+n-j,n-j) and Lucas. It is an exact arithmetic gate for every dyadic gap in the stated range, not a finite experiment.

### Proof of (1)

We work entirely in F2(x). The earlier dyadic top-coefficient theorem says the normalized bit is [x^(2P-2)] (R_alpha+R_beta)H. Put Z=x^P. For any offset c with P+c>=2 (c may be negative),

    R_(P+c)=(1+Z)(1+x)^c+Z x^c.

The residual offset sums are equal: E-3d+4. Expanding the triple products, empty and full terms cancel. The singleton and complementary-pair terms give

    R_alpha+R_beta = Z(1+Z)^2 U + Z^2(1+Z)V
                   = Z U + Z^2 V + Z^3(U+V),

where U is the difference of the singleton expressions and V=U(1+x). In U, the two identical beta offsets 2-d cancel mod 2. The remaining four terms combine exactly to

    U=x^(-d)(1+x)^(1-2d) A(x).

Indeed the first two alpha offsets -d and 1-d sum to x^(-d)(1+x)^(E-2d+3), and the terms from E-d+3 and E-d sum to x^(E-d)(1+x)^(1-2d)(1+x+x^2).

Put F=U H. Since H(1+x)=H(x), the desired bit equals

    [x^(P-2)] F + [x^(-2)] F(1+x)
                 + [x^(-P-2)] (F+F(1+x)).

The last term vanishes: the pole orders at zero are at most d and 2d-1, both <=P-1. Further,

    (1+x^P) F=x^(-d)(1+x)^(P+1-2d) A H

is a Laurent polynomial whose highest exponent is P+E+h+2-3d<P-2. We used deg A=E+1: the highest terms cancel, the x^(E+1) term survives since E is even. Hence [x^(P-2)]F=[x^(-2)]F.

The rational function F has poles only at 0 and 1, and decays at infinity with degree E+h+2-3d<=-3. Write its partial fractions as sum_{i>=1} a_i/x^i + b_i/(1+x)^i, with no polynomial part. The vanishing x^(-1),x^(-2) coefficients at infinity give a_1+b_1=0 and a_2+b_2+b_1=0. Therefore a_2+b_2=a_1. But the normalized moment bit is precisely a_2+b_2, hence equals the residue coefficient a_1=[x^(d-1)](1+x)^(1-2d) A H. This proves (1).

## 2. Power-gap complete separation criterion

Take d=2^b+1, 0<=b<=a-2, so q=2^b, L=P-q-1. Suppose E+h+1<=q and the total Q degree bound holds. The degree condition of Section 1 automatically holds because E+h+4<=q+3<3(q+1). For every index j<=q, (q-j)&2q=0. Thus the residue bit in (2) is the sum of *all* coefficients of A H (degree <=q), namely A(1)H(1)=1.

**Power-gap theorem.** Under these conditions,

    nu2(I0(alpha+rho)-I0(beta+rho))=-a.

No other restrictions on rho are needed. The use of h rather than mass C matters: dyadic common cycles contribute zero to h, and more generally lowbit(l) is removed from each length.

### Eliminate the tail-size assumption for large offsets

Use the necessary inequality (5) of A71's [weighted adjacent recurrence](weighted-residual-triples-agent71.md), with C=sum rho and eta_E=(152/125)(3/5)^E:

    (E+3+C/2)/(2(L+1)+E+3+C/2) < R_E+R_(E+3) < eta_E.

If k=a-b>=2 and eta_E<1/[4(2^k-1)+1], this gives

    C+2E+6 < 4(L+1) eta_E/(1-eta_E) < q.

It follows that h+E+1<=q and the total Q degree bound is automatic (maximum degree <=(3L+E+1+C)/2<2P-1). The criterion on eta_E holds for every E>=2k+2: indeed

    4*2^k eta_(2k+2) = (4*152/125)*(9/25)*(18/25)^k < 1

for k>=2, by the base k=2 and geometric decrease. This proves the claimed all-common-tail exclusion of L=2^a-2^b-1 in that offset range.

### Sharpen to all E>=4 when k=2

Now L=3q-1, P=4q, q=2^b. For E>=6, eta_E<=110808/1953125<1/13, so the preceding argument applies. For E=4 the elementary unweighted beta bound from A71 gives

    R_j<=r_j=prod_{i=1}^j (L+i)/(2L+9-i), j=4,7.

In fact r_4+r_7<1/13 for every L>=9. Clear the common positive denominator D_7=prod_{i=1}^7(2L+9-i). Direct multiplication gives

    D_7 (1-13 r_4-13 r_7)
      = (L+1)(L+2)(L+3)(L+4)
        * (11L^3+258L^2+205L-1362) > 0.

The cubic is strictly positive for L>=9, as the coefficients after the shift L=9+z are all positive. This exact identity and positivity arithmetic are kernel checked below. Substitute the sharper bound 1/13 in A71's recurrence inequality. It yields

    6(E+3+C/2)<L+1=3q,
    C+E+1<=q.

This contradicts the power-gap theorem. It covers every admissible E=4 for b>=2 and all E>=6. QED.

## 3. Offset E=2: a sharper transformed-degree bound

The remaining fixed offset E=2 needs a different mass estimate; the raw common mass bound is too weak. The following elementary derivative estimate is useful beyond the power-gap setting.

For every cycle l>=2, let F_l(y)=u^l-(-1)^l v^l and a_l=2^nu2(l). For y>=1/3 (and y<1),

    (log F_l)'(y) >= (l-a_l)/(1+y).                   (3)

For even l, F_l=u^l(1-t^l), t=(1-y)/(1+y), and the derivative of log(1-t^l) is positive, so this is immediate. For odd l>=3, a_l=1 and F_l=u^l(1+t^l). The inequality is equivalent to

    l t^(l-1)+(l-1)t^l <= 1.

Since t<=1/2, the left side is <=(3l-1)/2^l<=1, with equality only at l=3,t=1/2. The last scalar inequality follows by induction from l=3. Summing (3) over rho gives (log T_rho)'(y)>=h/(1+y).

Use A50's [uniform saddle constraint](uniform-saddle-center-agent50.md), Theorem 2 and its displayed identity in Section 2. This is a cited author-level analytic dependency, not independently re-proved here. Along any hypothetical sequence of collisions with fixed E and L tending to infinity, let t_E be the positive root of 1-t-2t^2-t^E-t^(E+3)=0, y_E=(1-t_E)/(1+t_E)>1/3 and A_E=(3y_E-1)/(1-y_E^2). The cited constraint yields

    L A_E=(log T_rho)'(y_E)+O_E(1),

uniformly over varying tails. (The displayed E+4 term and the derivative-ratio corrections are bounded for fixed E.) Applying (3) proves the sharper necessary bound

    h/L <= (1+y_E) A_E + O_E(1/L)
         = 1/t_E - 2 + O_E(1/L).                      (4)

For E=2, the root equation is 1-t-3t^2-t^5=0. Its left side at t=3/7 equals 100/16807>0, and it is strictly decreasing; hence t_2>3/7 and 1/t_2-2<1/3. Formula (4) gives, along any unbounded hypothetical collision sequence with L=3q-1,

    h+3 <= q

for all sufficiently large q. The total Q degree bound also follows from A50's mass upper bound:

    C/L <= (1+3 y_2^2)/(2 y_2) A_2 + O(1/L)
         = (1-t_2+t_2^2)(1-2t_2)/(t_2(1-t_2))+O(1/L) < 1

eventually, since 3/7<t_2<1/2 makes the displayed constant <2/3 (numerator <=1/7, denominator >3/14). Thus the power-gap theorem contradicts every such unbounded sequence. There are only finitely many possible b with E=2, and all E>=4 were excluded with no asymptotic threshold. Therefore for all sufficiently large b, L=3*2^b-1 cannot be a residual-triple collision for ANY admissible E or ANY common tail.

This does not assert an effective threshold for E=2; the finite exceptional b and other residual minima remain open. The stronger bound (4) on transformed degree rather than mass may also be combined with other binary residue gates.

## 4. Reproducibility

[Exact Python](../sims/check_binary_residue_agent35.py) uses independent GF(2) bit-polynomial products and Lucas coefficients to check (1)-(2) against direct top-coefficient extraction: 3,263 general-gap cases (1,091 leading separations), 180 exact rational integrations, 1,085 special power-gap cases, 1,491 exact E=4 envelope identities. All PASS; these are diagnostics, not the proof of the unbounded statements.

[Lean scalar core](../sims/DesaiBinaryResidueAgent35.lean), Lean 4.36.0-rc2: seven declarations kernel PASS, standard axioms only, including the universal power-gap bit identity, the E=4 polynomial identities, mass implication, odd derivative scalar induction, E>=6 threshold and E=2 root numerator. The residue argument and the analytic dependency remain mathematical text rather than a full Lean formalization.

No additional original problem count. Independent review and external priority pending.
