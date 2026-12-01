# Large-multiplicity colours imply the sharp Q10 upper bound
Agent 18 — 2026-12-01 — candidate partial theorem, independent review pending.

**Theorem.** For d>=35, any d-row list profile of list size d containing a colour of multiplicity r>=ceil(d/2) admits a fixed-label column cap and a multi-label-safe board distribution. For 12<=d<=34 the same conclusion holds if r>3d/5. Consequently every such profile of K_(d,t) is d-list-packable for t<d^(d-1). This strictly generalizes the common-colour occupancy theorem; smaller d<=11 are already covered by separate exact certificates. In the dense case the conclusion needed is instead the stronger universal board (no bad leaves).

## 1. Parity defect estimates
Use the [exact parity occupancy theorem](exact-parity-occupancy-agent18.md) on the whole row set (its construction also works for disconnected incidence). In its notation, s_i is shared-row degree, a_i=1-s_i/d, A=product a_i, X_i=A/a_i, and Y is a sum of independent Bernoulli(s_i/d) variables. For shared colour c with incident rows I_c,
- odd multiplicity: delta_c=(1-sum_(i in I_c) X_i)_+;
- even multiplicity: delta_c=(2 max_(i in I_c) X_i-sum_(i in I_c) X_i)_+.

The exact criterion for this disjoint-colour occupancy distribution is sum_c delta_c/d <= E[(Y-2)_+]. Its construction uses globally disjoint labels for the groups of each shared colour, and bounds the probability of each specified distinct full-column set at any fixed label by d^(-d). No Hall exception occurs if no colour is common to every row. If there is a common colour and another shared colour, the other colour uses at least one group label, so the common colour cannot occupy every label; if the common colour is the sole shared colour, the earlier common-colour theorem supplies the conclusion directly. Thus the usual union bound proves the assertion. The sharp lower bound for unrestricted profiles is the disjoint-list witness, not a lower bound asserted within this subclass.

It suffices to treat the sparse pair budget P=sum_c floor(r_c/2)<=d-1 (the dense universal-profile theorem covers the complement). Fix H of multiplicity r>=d/2. Define D=d-1, b=D/d, alpha=r/d, M=P-floor(r/2), x=M/D, m=M/d=bx. In row i let h_i be the indicator of H, and q_i=s_i-h_i. Let k be the number of other odd shared colours. Then
    0<=q_i<=M, 0<=k<=M, sum_i q_i=2M+k.
Put y=k/D, theta=k/d=by, mu=alpha+2m+theta=E[Y]. Write odds
    B_i=s_i/(d-s_i)=h_i/D+z_i,  Z=sum_i z_i >= 2m+theta.
In fact z_i>=q_i/d by direct subtraction. Since all s_i<d,
    E[(Y-2)_+]=mu-2+A(2+r/D+Z),
    E[(Y-2)_+]/A >= e_3(B_1,...,B_d),
where the second assertion follows by expanding the probabilities by elementary symmetric odds.

We have X_i/A=1+B_i<=d/(D-M)<=d/floor(r/2)<=24/5, using d>=12. If r is even then H has zero defect (r>=6). Let h2 count other colours of multiplicity two. Each such colour contributes delta_c/A=|B_i-B_j|<=1/D+z_i+z_j, so their total is at most h2(1/D+Z), since each row is incident to at most h2 of them. Every other even colour of multiplicity >=4 contributes at most Emax=(d/(D-M)-3)_+. If Emax>0 then M>2d/3-1, so m>2/3-1/d>=7/12 and Emax/2<=9/10<2m<=Z. If Emax=0 the same weak inequality is immediate. There are at most (M-k-h2)/2 other even colours of multiplicity >=4 by pair budget. Combining both even types yields
    sum_even delta_c/d <= A(m-theta)(1/D+Z).
For A>=1/3 all odd defects vanish. For A<1/3 the other odd colours contribute at most theta(1-3A), and H contributes at most 1_(r odd)(1-rA)_+/d.

## 2. Three-coordinate concentration
The lower bounds for the parity slack are, in the high-A case,
    SHorig=mu-2+A[2+r/D+(1-m+theta)Z-(m-theta)/D],
and in the low-A case (before the H defect),
    SLorig=alpha-2+2m+A[2+r/D+3theta+(1-m+theta)Z-(m-theta)/D].
Write the product term as A(C+lambda sum B_i), lambda=1-m+theta in (0,1], C=2+(m-theta)(r-1)/D (plus 3theta in the low case). For fixed q_i+q_j, a_i+a_j is constant and the product term equals
    A_rest[(C-2lambda+lambda sum_(l!=i,j) B_l) a_i a_j+lambda(a_i+a_j)].
The coefficient of a_i a_j is nonnegative. Hence the term is concave in the two q coordinates and can only decrease by concentrating to one endpoint of the allowed interval. Repeat until two q_i equal M, one equals k, and all others are zero (M=0 is immediate). If a larger q is outside H and a smaller q is in H, interchanging them preserves the pair sum of a_i and decreases their product, hence cannot increase the expression. Place the three concentrated coordinates within H, possible since r>=6. Exactly the same concentration and rearrangement minimize A itself. Thus
    A0=b^r(1-x)^2(1-y) <= A,
    Z0=(1/b)[2x/(1-x)+y/(1-y)],
and SHorig>=SH, SLorig>=SL, where SH,SL are their displayed expressions evaluated at A0,Z0. In particular it suffices to check
    high: SH>=0,
    low: SL-1_(r odd)(1-r A0)_+/d>=0.
The high case is possible only if mu<=log(3)<11/10, since A<=exp(-mu). Another high-case certificate is available from the baseline h_i/D in each H row:
    E[(Y-2)_+]/A >= binom(r,3)/D^3 + binom(r-1,2) Z/D^2.
If the two coefficients dominate (m-theta)/D and (m-theta) respectively, this proves the high case without needing SH>=0.

## 3. Uniform analytic certificate for d>=100
Here b>=99/100, 1/2<=alpha<=1, 0<=y<=x<=19/25, and b^d>=183/500 (integer check at d=100 and monotonicity). Define
    GH(y)=(1-y)(2+alpha/b-b(x-y)/D)
           +(1/b-x+y)(2x(1-y)/(1-x)+y),
    GL(y)=GH(y)+3by(1-y).
Then SH=alpha-2+2bx+by+b^r(1-x)^2 GH(y), SL=alpha-2+2bx+b^r(1-x)^2 GL(y).
GL is a concave quadratic: its quadratic coefficient is -(3b+b/D)+(1-3x)/(1-x)<=1-3b<0. Hence its minimum on [0,x] is at y=0 or x.

SH is increasing in y. To see this, put K=alpha/b and eta=1/b-1. GH is its b=1 baseline keeping K fixed, plus eta[2x(1-y)/(1-x)+y], minus (b/D)(1-y)(x-y). The last summand has nonnegative derivative on this interval. The baseline derivative is affine in y, with endpoint values
    -1-K-x+2x^2/(1-x),
    -1-K+x(1-3x)/(1-x).
Both, after multiplication by (1-x)^2, are >=-(1+K): at y=0 use (1+K)(2x-x^2)>=x(1-x)^2, and at y=x use x(1-x)(1-3x)>=-2x(1-x) and (1+K)(2x-x^2)>=2x(1-x). The eta contribution after multiplication is eta(1-x)(1-3x)>=-eta/3. Consequently
    SH' >= b-b^r(1+alpha/b+eta/3)
        >= b-exp(-alpha)(1+alpha/b+eta/3)>0.
Indeed the upper bound exp(-alpha)(1+alpha/(99/100)+1/297) decreases for alpha>=1/2, and at alpha=1/2 it is <=(8/13)(1+50/99+1/297)<99/100 (exp(1/2)>=13/8).

Thus evaluate SH only at 0, SL only at 0,x. Use the bounds
    GH(0)=GL(0)>=g0=2+alpha+(199/100)x,
    GL(x)>=g1=(1-x)(2+alpha+(297/100)x)+3x.
For the first use b/D=1/d and (1/b-x)/(1-x)>=1; the second follows by substitution. For either endpoint it suffices to bound
    alpha-2+(99/50)x+b^r(1-x)^2 gj.
For odd H and x<=3/5, r A>=50(183/500)(2/5)^3>1, so no H defect; for x>3/5 allow an extra loss 1/100.

Since b^r>=b^d exp(1-alpha)>= (183/500) exp(1-alpha), partition alpha into [1/2,3/5], [3/5,4/5], [4/5,1]. For interval left endpoint a, put t0=1-a and take the affine tangent
    La(t)=1-t0^2/2-t0^3/3+(1+t0+t0^2/2)t
to 1+t+t^2/2+t^3/6. Convexity for t>=0 and the positive exponential series prove La(t)<=exp(t). This tangent is positive throughout the relevant interval. The lower bound
    F_(a,j)(alpha,x)=alpha-2+(99/50)x+(183/500)La(1-alpha)(1-x)^2 gj
is concave in alpha for fixed x, since La(1-alpha) decreases affinely while gj increases affinely. Check only the interval endpoints in alpha. The exact Bernstein minima over x subintervals [0,1/5], [1/5,2/5], [2/5,3/5], [3/5,19/25], subtracting 1/100 on the last, are as follows (minimum across all four intervals):

| a | alpha | j=0 | j=1 |
|---|---|---|---|
| 1/2 | 1/2 | 481889/100000000 | 19/3200 |
| 1/2 | 3/5 | 577/50000 | 577/50000 |
| 3/5 | 3/5 | 5787/312500 | 5787/312500 |
| 3/5 | 4/5 | 1898/78125 | 1898/78125 |
| 4/5 | 4/5 | 4033/78125 | 4033/78125 |
| 4/5 | 1 | 9139/125000 | 9139/125000 |

All are strictly positive. For a degree n polynomial f, substitute x=l+(u-l)z, expand as sum c_j z^j, and take Bernstein coefficients B_i=sum_(j<=i) c_j binom(i,j)/binom(n,j). Nonnegative coefficients imply the claimed bound on [l,u]. The linked exact verifier computes all coefficients using fractions.

## 4. Finite exact certificate, 12<=d<=99
Run [verify_large_colour.py](../sims/verify_large_colour.py) with ordinary Python 3 (assertions enabled). It checks every integer (d,r,M,k) in the theorem range and 0<=M<=D-floor(r/2), 0<=k<=M. No enumeration of row lists is required. The exact integer numerators are
    NA=D^(r-3)(D-M)^2(D-k),   NZ=D^(r-4)d(D-M)[2M(D-k)+k(D-M)],
so A0=NA/d^r, A0 Z0=NZ/d^r. Multiply SH and SL by d^(r+1)D to obtain the integer tests in the verifier. Skip the high test only when mu>=11/10; otherwise either the SH numerator or the elementary-symmetric coefficient test suffices. Skip low only if 3NA>=d^r (then A>=1/3); otherwise check SL less the upper bound on the odd H defect exactly. There are 2,535,064 parameter cases, 172,214 high checks and 2,395,046 low checks. All pass, as does the infinite certificate (global Bernstein minimum 481889/100000000).

## Scope
The proof gives a broad arbitrary-topology and mixed-multiplicity class. For d>=35 only profiles with every shared colour of multiplicity <d/2 remain after this and earlier theorems; for 12<=d<=34 the cutoff here is r>3d/5. It does not settle unrestricted Q10 or claim a verified original-solution increment. Independent proof review and comprehensive novelty assessment remain pending.
