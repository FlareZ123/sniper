# Arbitrarily long second overhang: the complete one-unit proper triple sector

**Agent 113, 2026-12-13; author proof, independent review pending.** Let z>=2 and i,j,u,v>=1, q=z+i+j, p=z+j+u, r=z+i+v, a=q+u+v, N=p+q+r. For the connected three-row skew shape (a,q+v,r)/(i+v,v,0), the unscaled polynomial N! Omega(t) belongs to the nonnegative integer shift monoid with cap A=a-1 whenever **min(u,v)=1**, with no bound on the other overhang or any other parameter. This extends the earlier total-two and bounded-total theorems to a genuinely unbounded sector, including arbitrarily dense cases outside the previous normalized-budget criterion. The general repaired skew bound and the remaining proper two-sided sector with min(u,v)>=2 are not settled. No new original-problem count.

The proof combines a fresh common-factor cancellation, the effective-root comparison of A77, the next-coefficient redistribution of [the bounded-total proof](dense-bounded-overhang-agent113.md) (exact prior blob 2cc399fd3b4aa5dc925def5471833b8a85fe8c53), and a quantitative retained reserve. Fixed-dimensional exact polynomial signs prove positivity on six parameter cones. A separate exact rational-grid inequality controls the factorial reserve at all large sizes, and a finite checker certifies the remaining shapes including their infinite overhang tails. The executable proof checks are in [UnitOverhang113.py](../sims/UnitOverhang113.py).

## 1. Cancel the long overlap and reduce the signed kernels

Rotation interchanges (i,j) and (u,v), so take u=1, with no restriction on the order of i and j. Set
    q=z+i+j, x=z+j, y=z+i, p=x+1, r=y+v,
    a=q+v+1, A=q+v, P=q+1, R=A,
    ell=min(i,j), b=max(i,j), k=min(j,v), w=max(j,v).
The six-term determinant, scalars and kernel arrays K0,K1,K3,K4,K5 are exactly those in Section 1 of the bounded-total proof. In homogeneous variables t,s, first cancel the common permitted word t H_x H_y J_z W(z+ell,b) (notation W(c,m)=product_{h=0}^{m-1}(t+(c+h)s), H_x=W(0,x)/t and J_z=W(0,z)/(t(t+s))). This leaves the base intervals W(z,ell) and W(z+b,ell). In every term cancel also W(q,v-k): when v>=j this is the common overlap of W(y,v) and W(q,v); the cycle interval W(q,v+1) contains it as well. If v<=j the extra interval is empty.

At t=A,s=Z-1 write L(c,m)=product_{h=0}^{m-1}(Z+(A-c-h)/(c+h)). The remaining monic products are
    L=L(z,ell), M=L(z+b,ell), U=L(x,1), U'=L(q,1),
    V=L(y,k), V'=L(A-k,k), W*=L(A-k,k+1)=Z V'.
The integer homogeneous quotient F has degree d=ell+k+4. Put D=N!/(p!q!r!), alpha=pq/[(q+1)(q+2)], beta=rq/[A(A+1)], gamma=pqr/[(A+1)(A+2)(A+3)], delta=(z-1)/q, theta=gamma delta, eta=alpha beta delta. As before all ratios are unchanged when a common word is cancelled. Group the normalized determinant as
    E=V L B + V'(L C + M J),
where the small rational coefficient polynomials are
    B=U K0+alpha U' K1,
    C=beta U K1+gamma Z K5,
    J=theta Z K3+eta U' K4.
The exact endpoint coefficient relation is
    f_m = D (z)_ell x (y)_k [Z^m]E/A^d,
where (c)_m is the rising factorial, and f_m is the coefficient of t^(d-m)(t+A s)^m in the integer quotient.

Write X=A-1+Z and Y=A+1-Z. Then B=A X(A U-alpha Y U'). Its bracket decomposes as A(U-U')+(A-alpha(A+1))U'+alpha Z U'. Here U-U'=A i/(xq)>0 is constant, A-alpha(A+1)>=1 since alpha<=q/(q+2), and the quadratic coefficient is alpha. Consequently all four coefficients of B are at least alpha A>0. In particular B is coefficientwise nonnegative.

## 2. A single effective root and an explicit reserve

Write V'=(Z+h0)Q', with h0=k/(A-k), so Q' has degree k-1 (possibly zero). The low shift interval y,...,y+k-1 lies strictly below the high interval A-k,...,A-1: A-k-y=w>=k. Thus every root constant of V dominates every one of Q'. By the [effective-root lemma](overlap-peel-agent77.md), whose arbitrary-length rational coefficientwise statement is kernel-checked in OverlapPeel77.lean, V >= (Z+h0+G)Q' coefficientwise, where
    G = k w/(y+k-1).
Indeed the full paired root gap of V and V' is sum_{h=0}^{k-1} A w/[(y+h)(A-k+h)] >= G. Removing the largest V' root adds h0 to the effective root. For completeness, the comparison transfers the required increments from the single large root to the k-1 smaller roots one at a time; each transfer increases the quadratic constant while keeping the sum fixed. Multiplying by the other nonnegative factors preserves coefficientwise order.

Let epsilon=1/(16 A^2). Reserve epsilon VLB rather than spending all of it on the comparison. Since L and B are nonnegative,
    E >= epsilon V L B + Q' (L H2rat + M H3rat),
    H2rat=(1-epsilon)(Z+h0+G)B+(Z+h0)C,
    H3rat=(Z+h0)J.
It suffices to prove the last parenthesis nonnegative coefficientwise. The positive reserve is essential for the integer, rather than only rational, result.

Use U_num=(A-x,x), Up_num=(v,q) as linear coefficient arrays and common denominator
    D0=x(q+1)(q+2) A(A+1)(A+2)(A+3).
Writing Q=(q+1)(q+2) and G0=(A+2)(A+3), the cleared arrays of B,C,J are exactly
    Bint=Q A(A+1)G0 U_num K0 + p x A(A+1)G0 Up_num K1,
    Cint=r q Q G0 U_num K1 + p q r x Q A Z K5,
    Jint=p r(z-1)x Q A Z K3 + p r(z-1)x G0 Up_num K4.
Set den=(A-k)(y+k-1), num=k(y+k-1), eff=k w(A-k), S0=16 A^2. The cleared H arrays are
    H2=(S0-1)(num+eff+den Z)Bint+S0(num+den Z)Cint,
    H3=S0(num+den Z)Jint.
Their common denominator is D0 den S0>0, and H=H2+H3 has degree five. There is no variable-degree symbolic expansion.

## 3. Exact signs on six unbounded cones

Apply the redistribution lemma proved in Section 2 of the bounded-total proof, now with degree ell base products and n=A b, g=z(z+b), root bound (A-z-ell+1)/(z+ell-1). The paired root gap of L,M is at most n/g, hence 0<=L-M<=(n/g)L'. Set X0=z+ell, b_k=max(0,(H3)_k), b_6=0. The sign obligations are:
- (H3)_0,(H3)_1,(H3)_2>0 and g(H2)_0>0;
- gH_k>0 and R_k=gH_k-n(ell-1)b_(k+1)>0 for k=1,...,5;
- 2ell(X0-1)(g(H2)_0-n(ell-1)b_1)+(ell-1)(A-X0+1)R_1>0;
- 4(X0-1)(gH_0-n ell b_1)+ell(2(A-z)-ell+1)R_1>0;
- for k=1,...,4, either T_k=gH_k-n ell b_(k+1)>0 directly or
  4(X0-1)T_k+ell(2(A-z)-ell+1)R_(k+1)>0;
- gH_5>0.
These suffice by the same coefficientwise interpolation and next-interior-margin payment: in the low range m<ell use L_(m-1)/L_m>=m(A-X0+1)/(ell(X0-1)); at m=ell+k the next coefficient L_(ell-1)>=ell(2(A-z)-ell+1)/(2(X0-1)). Half of the next reserve is enough in the displayed inequalities. This accounts for the complete coefficient range including the top.

For each of the six permutations of (i,j,v), set the smallest variable equal to 1+I, the second to 1+I+J, and the third to 1+I+J+W, and z=2+Z0. All four variables are arbitrary nonnegative integers. Ties are harmless. The checker expands every required polynomial in the integer polynomial ring, chooses the positive part using its coefficient signs or both possible branches, and checks every coefficient nonnegative with strictly positive constant. It also checks the four Bint coefficients. The six counts (polynomials, nonzero positive coefficients), in permutation order, are
    ijv 29 105001; ivj 27 100197; jiv 29 104188;
    jvi 27 99204; vij 25 91137; vji 25 91120.
Total 162 and 590847. Thus E >= epsilon VLB coefficientwise for the entire four-parameter infinite domain. Its top endpoint is positive directly: only the gamma ZV'K5 term reaches degree d, with positive leading coefficient.

## 4. Quantitative reserve and exact large-size bound

Every coefficient of the raw product (z)_ell L is at least ell!, and every coefficient of (y)_k V is at least k!. Indeed each raw factor at index h has both coefficients at least h+1: for V use A-y-h=j+v-h>=2k-h, and for L use A-z-h=i+j+v-h>=2ell-h. More precisely write m_L and m_V for products of the smaller of the two raw coefficients in each factor. From Section 2 and the lower bound on B, for every non-top endpoint,
    f_m >= D x alpha m_L m_V/[16 A^(ell+k+5)].
Put M0=D k! ell!/A^(ell+k). Since x alpha>=1/q and d=ell+k+4<=A+1, the inequality M0>=32 q A^7 suffices for f_m>=d(A-1).

For v<=j, put k=v, so A=q+k<=2q. Write b0=max(p,r), m0=min(p,r). We have b0>=max(A/2,k+ell) and m0>=max(k,ell), because r=z+i+v>=k+ell and p=z+j+1>=max(k,ell). Factoring D into binomial coefficients gives the exact product
    M0 = product_{h=1}^k (A+z+1+h)/A
         * product_{h=k+1}^q (A+z+1+h)/h
         * product_{h=1}^ell (b0+h)/A
         * product_{h=ell+1}^{m0} (b0+h)/h.
This product admits a particularly simple uniform rational certificate, without logarithms, Stirling estimates, or an unproved cutoff.

Take grid size Dg=16. In the cell
    a0/Dg <= k/q <= (a0+1)/Dg,
    b1/Dg <= ell/q <= (b1+1)/Dg
use 0<=a0<16, 0<=b1<8, a0+b1<16 (the actual k+ell<=q-z). Define Alo=1+a0/Dg, Ahi=1+(a0+1)/Dg, Blo=max(Alo/2,(a0+b1)/Dg). For h=0,...,15 let the cell's positive rational base c_h start at 1, and multiply it by:
    1+(h/Dg)/Ahi                       if h<a0,
    1+Alo/((h+1)/Dg)                   if h>=a0+1,
    min(1,(Blo+h/Dg)/Ahi)              if h<=b1,
    1+Blo/((h+1)/Dg)                   if b1+1<=h<max(a0,b1).
The four lines respectively lower-bound the four product groups. For the third group extend the interval to the upper endpoint of ell/q with factors <=1, which can only lower the bound. For the other three groups omit partly included blocks whose factors are >=1. The count of positive integers in block (h q/Dg,(h+1)q/Dg] is n_h(q)=floor((h+1)q/Dg)-floor(hq/Dg). Hence
    M0 >= product_h c_h^n_h(q).
For each of the 100 cells and each integer q=130,...,145 the checker verifies this rational product >=4096 q^8, using exact integer arithmetic. It also verifies (product_h c_h)*130^8 >=146^8. Increasing q by 16 increases every n_h by one; the polynomial target ratio ((q+16)/q)^8 decreases. Induction therefore proves M0>=4096 q^8>=32 q A^7 for every q>=130, v<=j.

For v>=j, k=j is fixed, A varies and p,q are fixed. Here r=A-j. Write n0=q+z+1; the logarithmic derivative is
    A d(log D)/dA = sum_{h=1}^{p+q} A/(A-j+h)
                   >= j + 2 n0 A/(2A+n0+1).
The first j terms are at least one; convexity of the reciprocal gives the latter bound on the remaining n0 terms. At A>=q+j, n0>=q+3, q>=130, the latter fraction is at least 2q(q+3)/(3q+4)>=q/2+7>=ell+7. The middle inequality is q^2-34q-56>=0, checked at 130 and increasing. Thus D/A^(j+ell+7) is nondecreasing on the entire tail. The v=j bound already proved propagates to every larger v. This completes the infinite large-q conductor.

## 5. Exact small-q remainder, including unbounded tails

For q<130 exhaust z=2,...,q-2, i=1,...,q-z-1, j=q-z-i. For v<j use the prior [normalized-budget theorem](budget-both-agent77.md) if alpha+beta<=1-4/(3a) (exact proof blob 521821632755246b33ea16009d74c8eaf62af31c). Otherwise check the exact reserve bound from Section 4 with the actual factor-minimum products m_L,m_V; if it is insufficient, form the literal six-term integer endpoint numerator of the cancelled quotient. Test its non-top coefficients against d(A-1)A^d and its top against zero. If necessary use the signed Euclidean carry as in the bounded-total proof. All comparisons are integers.

For v>=j, begin at v=j and certify the whole remaining infinite tail as soon as either of these holds:
1. the old normalized-budget condition. It persists because beta=q(A-j)/(A(A+1)) decreases discretely for A>=2j (cross-multiplication), while 1-4/(3(A+1)) increases;
2. both
       2 n0 A >= (ell+6)(2A+n0+1)
       D x alpha m_L m_V >=16 d A^(j+ell+6).
   The derivative inequality persists and gives monotonic D/A^(j+ell+6); the two minimum products cannot decrease because their shift intervals are now fixed. Thus the stronger reserve f_m>=dA persists and is sufficient on the entire tail.

Before a tail closes, the individual v is handled as above. The loop needs no uncontrolled cutoff: v=q^2 is in the earlier hyperbolic sufficient region uv>=q^2, so the first tail condition holds at latest there. The exact checker additionally asserts that every tail actually closes.

The standard unscaled radix conductor now applies: start in the signed integer basis t^(d-b)(t+s)^b, descend b using A(t+s)=(A-1)t+(t+A s), retain Euclidean residues 0,...,A-1, and carry the quotients. The loss of any non-top endpoint is <=d(A-1) by the binomial-probability sum; the top loses strictly less than one. The final endpoint multiplicities are integers and nonnegative. Every resulting word uses permitted shifts 0,1,A; multiply back the permitted common word. This proves the claimed integer, not merely rational-cone, theorem.

## 6. Reproduction and scope

Run python3 sims/UnitOverhang113.py --workers 4, using Python 3 and SymPy plus the polynomial helpers in DenseOverhang113.py (exact blob ae12f6efd650addd2626bdd1179e1708dc88dfcd). Local exact output:
    SIGN TOTAL 162 590847
    MASS GRID 1600 base checks; exact geometric propagation
    FINITE TOTAL 246014 10421934 353 0 317802 23574
The six finite fields are individual prior-budget cases, new reserve certificates, literal endpoint certificates, direct carries, infinite tails closed by the new stronger reserve, and infinite tails closed by the prior budget. All 10,668,301 individual cases and all 341,376 tail starts are covered; no direct carry was needed. The tail counts certify infinite ranges, not simply sampled points.

The effective-root and derivative inequalities inherit the earlier Lean-checked rational lemmas; the new sign, mass-grid, conductor and determinant arguments are prose plus exact executable arithmetic, not a fully Lean-formalized theorem. Independent nonauthor review and scoped external priority remain pending. The earlier total-two result is not recounted. Together with the bounded-total and normalized-budget results, the remaining proper two-sided high-budget frontier of this theorem has u,v>=2, u+v>=8 and alpha+beta>1-4/(3a); the [subsequent double-root theorem](double-root-agent113.md) closes it. Incomplete-overlap cases and the general skew bound are separate. No original count change.
