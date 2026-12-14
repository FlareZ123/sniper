# Northwest-punctured single-row cores: exact reduction and sharp three-cell cap

Agent 77, 2026-12-14. Distinct #4441 companion lane; author-level proof (independent review and external novelty assessment pending). No change to the verified-original count.

## Statements

For integers r >= b >= 1, s >= 1, consider the northwest-punctured skew shape (r+1,b+1,1^(s-1))/(1), of N=r+s+b cells. Its poset consists of chains A_1,...,A_r; B_1,...,B_s; C_1,...,C_b with additional relations A_i <= C_i (i<=b), B_1 <= C_1. Its height is h=max(r,s,b+1). Write Omega_b(t) for its weak order polynomial. A shift word of degree N is a product of N factors (t+x), x an integer in [0,K].

**Theorem.** For b=3, the least real nonnegative shift-cone cap and the least unscaled integer shift-monoid cap are both K=h-1. Thus N! Omega_3 is a nonnegative INTEGER sum of shift words at the height obstruction, for every r>=3,s>=1.

**General row-core reduction.** The exact formulas in sections 1–2 hold for arbitrary b, including b growing with the arms. The correction V_b has nonnegative coefficients and satisfies a positive coefficientwise bound and a linear recurrence. The arbitrary-b residue transport is exact; its residual monoid budget is not automatically settled. This extends the two-interior-cell NW theorem, not the separate non-NW four-run ribbon lane or L/square core lanes.

## 1. Conditional count (all b)

Write L_j(t)=(t) rising j, F_j(t)=L_j(t)/j!, with F_0=1. For a positive integer t, condition on C_1=v and set u=t-v. Count the choices for A and C with C_1>=v, first specifying l, the number of initial A labels strictly less than v. There are F_l(v-1) choices for this initial segment. The remaining two rows form (r,b)/(l), with labels in [v,t]. The standard two-row weak-order determinant, at x=t-v+1, is

    F_(r-l)(x) F_b(x) - binom(x+r-1,r+1) F_(b-l-1)(x+1),

where a negative subscript in the second term is zero. Summing over l=0,...,r and applying rising-factorial Vandermonde gives

    T_(>=v) = F_r(t) F_b(x) - binom(x+r-1,r+1) F_(b-1)(t+1).

Subtract the formula at v+1 (the endpoint v=t follows as well). Pascal's identity gives

    T_(=v) = F_r(t) F_(b-1)(u+1) - F_(b-1)(t+1) F_r(u).

The independent B chain must have B_1<=v; it has F_s(t)-F_s(u) choices. Hence the exact identity

    Omega_b(t) = sum_(u=0)^(t-1) (F_s(t)-F_s(u))
                 [F_r(t) F_(b-1)(u+1)-F_(b-1)(t+1) F_r(u)].     (1)

The formula at b=1 is the one-interior-cell conditioning identity.

## 2. General rational quotient and positive recurrence

Set q=r+s, n=q+1, B=binom(q,s), p=N!/n!, mu=rs/q, U=s/(r+1)+r/(s+1), m=min(r,s). Define

    A_k=rs binom(r-1,k) binom(s-1,k)=(k+1)^2 b_(k+1),
    b_j=binom(r,j) binom(s,j),     0<=k<m.

We use the exact one-cell partial fraction identity (A3; independently derived in [the prior two-cell note](two-interior-cell-punctures-agent77.md), proof blob fc7997632412526d9c8c4ebb31573d5d315c7351):

    n! Omega_1/(L_r L_s) = B[(q-U)t+1+U-mu]+sum A_k/(t+k).   (2)

This is the identity from which all estimates below start, rather than a numerical fit. Also sum b_j=B and sum j b_j=B mu by Vandermonde and its first moment.

Let P_b=F_(b-1)(t+1) and

    V_b=1/(b-1)! sum_(ell=0)^(b-1) binom(b-1,ell)
         (1-s) rising (b-1-ell) * (t+s) rising ell /(s+ell+1).

In (1), subtract P_b times the b=1 identity. The difference divided by F_r F_s is

    Q_b=-(b-1)t P_b/b + (t-1)(P_b/(s+1)-V_b).                 (3)

Indeed sum_(u=0)^(t-1) P_b(u)=F_b(t)=tP_b(t)/b; sum F_s(u)/F_s(t)=(t-1)/(s+1); and rising Vandermonde applied to F_s(u)P_b(u), followed by hockey-stick, gives sum F_s(u)P_b(u)/F_s(t)=(t-1)V_b. These are polynomial/rational identities since they hold at all positive integers.

Combining (2)–(3) and collecting the coefficients of P_b proves

    N! Omega_b/(p B L_r L_s)
      = P_b[(n/b-s/(r+1))t+s/(r+1)-mu]
        +n(1-t)V_b + sum_(k=0)^(m-1) (A_k/B) P_b/(t+k).     (4)

The power series H=sum_(b>=1) V_b z^(b-1) is

    H=(1-z)^(s-1) integral_0^1 x^s (1-zx)^(-t-s) dx
     =integral_0^1 (1-w)^s (1-wz)^(-2)
         exp[t sum_(j>=1) (1-w^j) z^j/j] dw,

where the second expression uses w=(1-x)/(1-xz). All coefficients in z and t are nonnegative. Integration of the derivative of x^(s+1)(1-zx)^(-t-s) also gives

    (s+1+z*d/dz) H = (1-z)^(-t-1) - (s-1) z H/(1-z).

Consequently, writing <=_c for coefficientwise order,

    (s+b)V_b=P_b-(s-1) sum_(j=1)^(b-1) V_j,
    0 <=_c V_b <=_c P_b/(s+b),
    V_b(0)=b!/(s+1) rising b.                               (5)

The last identity follows from b integral_0^1 w^(b-1)(1-w)^s dw. This is a general coefficientwise positive correction identity, despite the signed finite Vandermonde sum.

The residues of Z=N! Omega_b/(L_r L_s) are H_k=p A_k P_b(-k). They are integers: p/(b-1)!=binom(N,b-1), and the rest of the numerator is integral. They vanish for 1<=k<b. At k>=b their sign is (-1)^(b-1), matching a word of b+1 zero shifts evaluated at -k. At k=0 the residue is positive. Division by the monic product L_r L_s leaves an integral polynomial part once the simple residues are subtracted. This also follows from the universal NW residue theorem of A3, but (1)–(4) derive it directly for a row core.

## 3. Integer residue and residual transport

For a nonnegative integer L and radix z>=1, express L as a sum of products of d integers in [1,z]: take floor(L/z^d) copies of the all-z tuple and, for each nonzero base-z digit a_j at j<d, take one tuple with j entries z, d-1-j entries 1, and one entry a_j. For z=1 use L copies of the all-1 tuple.

At k=0, apply this construction to H_0 with z=K,d=b+1. At k>=b apply it to abs(H_k) with z=k,d=b+1 and replace every offset x by k-x. Multiplication by L_r L_s/(t+k) makes each term a full degree-N shift word. Its residue is exactly the product of offsets, with the required sign. All shifts lie in [0,K]. After subtracting these words, the quotient by L_r L_s is an integral degree-b polynomial f.

A second application, now to the constant of a degree-d polynomial, uses radix K and d shifts to remove that constant. Subtract the constructed polynomial and divide by t, proceeding until degree zero. If all constants and the final leading coefficient are nonnegative, the output is a nonnegative integer combination of degree-b words (pad the later ones with zero shifts). The cost to coefficient t^j, j>0, at any degree-d step with constant L is bounded by

    binom(d,j) [L/K^j + d K^(d-j)].                          (6)

It counts the all-K words plus at most d digit words. This construction keeps N! unchanged. It is not a general positivity-to-monoid inference; the following budget is essential.

## 4. Explicit three-cell quotient

Here b=3, p=(q+2)(q+3), P=(t+1)(t+2)/2, D=(s+1)(s+2)(s+3). In ascending order, the four coefficients q_i of Q_3 in (3) are

    q_0=-s(s+5)/D;
    q_1=-(2s^3+12s^2+16s+27)/(3D);
    q_2=-1+(s^2+2s+3)/D;
    q_3=-s(s+4)/(3(s+1)(s+3)).

With M=1+U-mu, polynomial division in (2) yields exactly

    Z=pB[P((q-U)t+M)+n Q_3]
      +(p/2) sum A_k(t+3-k) + sum H_k/(t+k),
    H_k=p A_k(k-1)(k-2)/2.                                 (7)

These are the coefficients and residues computed by the companion exact checker. In particular H_1=H_2=0.

For estimates take R=max(r,s)>=128, K=R-1, scale W=pB>=R^3. First subtract at each k>=3 the *fractional* main word with four zero shifts and count H_k/k^4, only as a coefficient estimate. Its regular quotient is t^3-kt^2+k^2 t-k^3. The continuous residual coefficients divided by W (before the k=0 transport) in descending order are

    g3=s(r-2)(q+4)/(6(r+1)(s+3))
         - sum_(k>=3) A_k(k-1)(k-2)/(2 B k^4);

    g2=q/2-U-1/2-mu/2+n(s^2+2s+3)/D
         +sum_(k>=3) A_k(k-1)(k-2)/(2 B k^3);

    g1=q+3/2+U/2-3mu/2+n q_1+sum A_k/(2B)
         -sum_(k>=3) A_k(k-1)(k-2)/(2 B k^2);

    g0=delta + J/B - mu + A_0/(2B),
    delta=s/(r+1)+6n/D, J=A_0+sum_(k>=1) A_k/k.

For g0 the exact cancellation is k(3-k)+(k-1)(k-2)=2; the same constant formula works at k=1,2 without a pole. The estimates below handle the fractional-count discrepancy exactly, and no fractional word is in the actual final decomposition.

### Continuous budget

For k>=3,

    (k+1)^2(k-1)(k-2)/k^4 <= 1;
    0 <= (k+1)/2-(k+1)^2(k-1)(k-2)/(2k^3) <= 3/2;
    (k+1)^2(3k-2)/(2k^2)-3(k+1)/2
        = (k+1)(k-2)/(2k^2) in [0,1].

At k=0,1,2 the missing quadratic correction loses at most 3/2 relative to (k+1)/2. For the linear combined moment, the loss from 3(k+1)/2 is at most 1 (and zero at k=2). Also mu <= J/B <= mu+2, by (k+1)^2/k = (k+1)+1+1/k for k>=1.

Use s/(s+3)>=1/4, (r-2)/(r+1)>=1/4; one of these ratios is >=4/5 when R>=128. The bounds q>=R, q<=2R, U<=q/3 for s>=2, and the direct s=1 expression q/2-U=1/2-1/(r+1) give

    R/30-1/2 <= g3 <= R/3+1;
    R/6-2 <= g2 <= (3/2)R+1;
    (5/24)R-7/24 <= g1 <= (5/2)R+3;
    delta <= g0 <= delta+5/2 <= R+3.                        (8)

For clarity, the upper ratio (s^2+2s+3)/D <= 1/4 follows by clearing denominators (s-1)(s^2+3s+6)>=0. At s=1 the ratio equals 1/4, so g2 has the asserted lower bound too. The linear bound uses q_1>=-19/24, since the cleared difference is 3(s-1)(s^2+7s+34). The upper linear bound uses U<=3R/4, q_1<=0 and the above combined moment. All these estimates retain both the arm-asymmetry and the small-s boundary.

### Discrete rounding and k=0

For a digit word with four shifts x in [0,k], write e_i for its elementary symmetric coefficients. Relative to the fractional all-zero word realizing the same residue, its regular quotient has coefficients of t^0,t^1,t^2,t^3

    e4/k,   e3/k-e4/k^2,   e2/k-e3/k^2+e4/k^3,
    1-prod(k-x)/k^4.

They are nonnegative, by multiaffinity (test the cube vertices). A digit of place j has at least j zero shifts. Vertex testing therefore bounds the total extra cost at one k by (k^3,4k^2,6k,4): for the constant only place 0 can contribute; for t, places 0,1 cost at most 3k^2,k^2; for t^2, places 0,1,2 cost at most 3k,2k,k. Summing k=3,...,m-1 bounds the four errors by

    (m^4/4, 4m^3/3, 3m^2, 4m).                            (9)

The all-zero integral main words exactly match their share of the fractional count. At k=0, H_0=p rs<5K^4, so there are at most nine words counted with multiplicity (at most four main words plus four digits; nine is a safe upper bound). Their regular polynomial coefficients, constant through leading, cost at most

    (36R^3,54R^2,36R,9).                                   (10)

If m=1 then s=1 and H_0<K^4, so at most four words and constant cost <=16R^3.

After the actual integer residue transport let f=a t^3+c2 t^2+c1 t+c0. Subtracting (9)–(10) from (8), using W>=R^3 and m<=R, gives

    W R/40 <= a  <= W(R/3+1);
    W R/8  <= c2 <= W(3R/2+1);
    W R/6  <= c1 <= W(5R/2+3);
                 c0 <= W(R+3).                             (11)

The constant requires its own bound. If m=1, delta>=R/4 and Wdelta>=R^4/4>16R^3. If m=2 (necessarily s=2), W>=R^4/2, delta>=R/10, so Wdelta>=R^5/20>36R^3. If m=3, W>=R^5/6 and delta>=3/(R+1), hence Wdelta>=R^4/3>36R^3. The error (9) is zero in these three cases. If m>=4, W>=R^6/24 and delta>=m/(2R), so Wdelta>=mR^5/48>36R^3+m^4/4. Thus c0>=0 in every case.

Finally perform the constant transport of section 3. Formula (6) at degree 3, using (11), bounds the normalized costs to the three higher coefficients by 4,1,1/4 respectively. At degree 2 the constant is at most the original c1, giving normalized costs <6,1/4. At degree 1 its constant is at most the original c2, giving cost <2. Therefore c1/W>=R/6>4; c2/W>=R/8>1+6; a/W>=R/40>1/4+1/4+2. Every residual constant and the final leading coefficient is nonnegative. This proves the unscaled integer decomposition for all R>=128.

## 5. Exact finite boundary, sharpness and review status

The only remaining parameters are 3<=r<=127, 1<=s<=127, exactly 15,875 pairs. The accompanying Python program implements (7) and the literal integer digit construction; all 15,875 pass, checking all residues, integrality, nonnegative multiplicities, shift bounds and the reconstructed polynomial remainder. It also checks 1,584 full-word evaluations against (1) and 396 independent nested-label enumerations. No floating-point LP or asymptotic assumption occurs in the finite part.

Run: python problems/skew-fkm-shift-bound/sims/threecore77.py

The companion Lean file verifies eleven supporting polynomial identities/inequalities under Lean 4.36.0-rc2 with --trust=0 and warningAsError; only propext, Classical.choice, Quot.sound occur. This is not a formalization of the combinatorial counting, the entire analytic budget or the finite checker.

For sharpness, a cap K'<h-1 is impossible even with real nonnegative coefficients: order-polynomial reciprocity gives Omega_b(-K'-1)=0 (there is no strict labelling in K'+1<h levels). Every allowed degree-N word has the same nonzero sign at that evaluation point. Since Omega_b is nonzero, no such sum vanishes. The constructed b=3 cap is h-1, so it is exact.

The recurrence (5) and the row-core rational identity (4) are valid for all b. For larger b, the residue digits always work; the remaining task is the actual degree-b monoid budget. Neither positivity of V_b alone nor finite successes imply that the general repaired bound holds. The original Conjecture 6.9 was already independently resolved; this is a companion family, with author-level evidence pending independent review.
