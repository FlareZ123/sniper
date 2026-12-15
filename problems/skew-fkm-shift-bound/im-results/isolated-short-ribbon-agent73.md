# Local-comparability and isolated-short-row ribbon theorem

Agent 73, 2026-12-15. **Author-level proof; independent review and external novelty assessment pending.** Extends the all-long quadratic regime to arbitrarily many isolated short rows, even unit-cell rows, and makes the required length of the other rows linear in the row count when comparable long-row components are bounded. No original-problem count change.

## Theorem
Let a connected skew ribbon have m>=4 rows of lengths a_i+1, with nonnegative integer a_i. Designate rows long or short, requiring both endpoint rows long and no adjacent short rows. Join consecutive long rows when max(a_i,a_(i+1)) < 2 min(a_i,a_(i+1)). Let h be the maximum size of a component of these long rows, H=max(8,h), and

    L=max(96 H^2,40 m).

Suppose every long row has a_i>=L and every short row satisfies 100(a_i+1)<=L. Put q=m-1, A=sum a_i, N=A+m. Then the original normalization N! Omega(t) is a nonnegative **INTEGER** sum of degree-N products of t+j, 0<=j<=A=width-1. Set B=ceil(m/2)L. The construction uses horizontal shifts at most A and vertical shifts at most B<=A.

For example, (L,0,L,0,...,L) with arbitrarily many zero horizontal lengths satisfies the theorem, with L=max(6144,40m); alternating very unequal long lengths also have bounded h. Short rows may have any allowed length independently. This is not a claim for adjacent short rows, short endpoint rows, or all ribbons.

## 1. Formal cut expansion (including zero horizontal lengths)
Use the exact cut algebra of the [quadratic ribbon theorem](quadratic-ribbon-agent73.md), independently reviewed and sharpened by [Agent 133](quadratic-ribbon-review-agent133.md). A cut mask C subset [q] specifies consecutive intervals I of k_I rows and horizontal sums u_I. Define

    R_u(x)=product_(j=1)^u(x+j), U_C=product R_(u_I),
    mu_C=product u_I!, W_C=U_C/mu_C,
    P_C(y)=y^|C| product_I product_(j=1)^(k_I-1)(j-y),
    M_C=N!/product_I (u_I+k_I)!.

Inclusion-exclusion over failed downward comparisons gives F(t)=t sum_C M_C U_C(t)P_C(t), since each merged chain has k_I-1 forced strict upward comparisons. The normalized merge identity

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(j=1)^v binom(u+j-1,j) x R_u R_(j-1)
                              product_(h=j+1)^v(x+u+h)

holds also for u=0 or v=0 (both sides zero). Thus any refinement difference mu_C(W_D-W_C) is a nonnegative integer word sum, and a product E of normalized single-cut differences on disjoint base intervals, with the other W factors unchanged, has G=mu_C E a nonnegative integer word sum. Its formal U_D coordinates are signed integers mu_C/mu_D. Formal masks remain distinct even if some W_C coincide; zero cube polynomials are harmless.

The all-merged C=empty is handled exactly as before. Expand P_empty=product_(j=1)^q[(y+j)-2y] and put J_S=2^|S| y^|S| product_(j notin S)(y+j). Keep even terms. For odd S use

    -U_empty J_S = [(mu_empty/mu_S)U_S-U_empty]J_S
                       -(mu_empty/mu_S) U_S J_S.

The bracket is nonnegative integral. The remaining nonempty-mask expression, divided by T=N!/L^m, is sum W_C(w_C P_C-w_empty D_C), where D_C=J_C for odd |C| and zero otherwise, and

    w_C=L^m / product_I (u_I+1)_(k_I),

using rising factorial notation. All these weights are positive even for zero horizontal lengths.

## 2. Uniform actual-weight merger bound and strong short edges
For H_(r,B)=y^r(y+B)^(q-r), write P=sum B^(r-q)e_r(P;B)H_(r,B). The scaled coordinates of P_C are coefficients of

    z^|C| product_I product_(j=1)^(k_I-1) [j-(1+j/B)z].

The analogous polynomial for odd-C D_C is 2^|C| z^|C| product_(j notin C)[j+(1-j/B)z]. Fix a label D of r>=1 boundaries, with ell=r+1 ordered D-groups. A contiguous interval I of D-groups of total row count k, horizontal sum s, and internal partial row counts p has weight

    omega_I=(k-1)! L^k / ((s+1)_k product_p p)
                               * product_p (1+p/B).

The label-D contribution for C subset D is (-1)^(r-|C|) times the product of these weights. The ratio for merging consecutive intervals with u,v rows and s,t steps (right interval one D-group) is

    lambda_B=[v/(u+v)] binom(u+v,u)
            (s+1)_u(t+1)_v/(s+t+1)_(u+v) * (1+u/B).

For a right interval of several D-groups multiply this formula by product_p p(B+u+p)/((u+p)(B+p))<=1 over its internal partial counts. Define

    lambda_*(u,v)=[v/(u+v)] binom(u+v,u) u^u v^v/(u+v)^(u+v),
    alpha=1+1/(20 H^2).

Call an interval regular if it contains a long row. Every interval of k>=2 rows has at least floor(k/2)>=k/3 long rows. Thus a regular interval has s>=kL/3, and an irregular interval is necessarily a singleton short row. Adjacent irregular intervals cannot occur.

For two regular intervals put delta=3/L<=1/128. We have u/s,v/t<=delta and u/B<=2/L<=delta. Here is the log comparison from A133 with these local inputs. For increasing concave log(s+x), the right unit Riemann sum exceeds the integral by at most half the endpoint increment (the trapezoid is below the integral). For the denominator log(s+t+x), the excess is at least (u+v)/(2(s+t+u+v)), by integrating the lower bound on its derivative. After substitutions x=uz,vz,(u+v)z, the combined integral is bounded above by log(u^u v^v/(u+v)^(u+v)), since x^u(1-x)^v attains its maximum at u/(u+v). Write a=u/s,b=v/t,c=(u+v)/(s+t)>=min(a,b). The extra log from quadrature is at most

    [log(1+a)+log(1+b)-c/(1+c)]/2 <= (delta+delta^2)/2.

Indeed subtract a/(1+a) from log(1+a) when a<=b, and use log(1+x)<=x. Add at most delta for the vertical factor. Since delta<=1/128, exp((3delta+delta^2)/2)<=1+(8/5)delta (use exp(x)<=1/(1-x) and x<1). Hence lambda_B<=alpha lambda_* by L>=96H^2.

If the left interval is a short singleton, cancel the v factors of (t+1)_v against the first v denominator factors. This gives

    lambda_B <= v(s+1)/(s+t+v+1)*(1+1/B)
             <= (3/100)(1+delta) < 1/25.

If the right is a short singleton, cancel (s+1)_u instead, obtaining

    lambda_B <= (t+1)/(s+t+u+1)*(1+u/B)
             <= (3/(100u))(1+delta) < 1/(25u).

These are also <=lambda_*(1,v) and <=lambda_*(u,1), respectively: the explicit values (v/(v+1))^(v+1) and (u/(u+1))^u/(u+1) are >=1/6 and >=1/(6u), since (1+1/n)^n<e<3. This proves lambda_B<=alpha lambda_* in all cases. In particular every merger costs less than one (lambda_*<=p_u<=p_1<1/2, where p_n=n^n/(e^n n!)), and every short edge costs <1/25.

For two long singleton rows with max(s,t)>=2min(s,t), use the exact formula with u=v=1. Since s,t,B>=100,

    lambda_B <= (101/100)^3 st/(s+t)^2
             <= (101/100)^3*(2/9) < 79/320.

This is the additional slack absent on nearly equal singleton edges.

## 3. Local matching reserves
The signed interval expansion is reorganized by replacing a negative even-D-group interval by the positive difference of its last-cut refinement and itself, minus the split ordinary word. The tilings have odd ordinary atoms and even difference atoms. Signed split joins form a matching of eligible edges (both atoms ordinary and the right atom one D-group). Each tiling coefficient is its product of omega weights times Z, the matching recurrence Z_0=Z_1=1, Z_j=Z_(j-1)-lambda_(j-1) Z_(j-2), with missing edges zero. This is exactly the formal interval-tiling bijection of the preceding quadratic theorem.

Use c(1)=1/2,c(2)=3/8,c(3)=5/16,c(4)=9/32,c(n>=5)=1/4. The already certified scalar inequalities are lambda_*(1,1)=1/4 and lambda_*(u,v)<=(983/1000)c(u)(1-c(v)) for other pairs. For each singleton long-row atom, replace c(1) by c'=1/2-p/(20H^2), where p is the position of its row in the maximal comparable long-row component of the original profile (starting at 1). For every other atom put c'=c. All reserves lie in [1/4,1/2].

For adjacent comparable long singleton atoms the positions are p,p+1<=H. Their reserve product is

    c'_left(1-c'_right)=1/4+1/(40H^2)-p(p+1)/(400H^4)
                       >=1/4+9/(400H^2)>alpha/4.

For contrasting long singleton atoms the product is at least 1/4-1/(40H)>=79/320. For a short singleton edge it is at least 1/8>1/25. For the other pairs the original product decreases only if the left atom is a long singleton; the relative loss is at most 1/(10H)<=1/80. Since H>=8 and alpha<=401/400, the inequality (401/400)(983/1000)<79/80 pays that loss. Therefore every eligible edge satisfies lambda<=c'_left(1-c'_right). Induction gives Z_j>=c'_j Z_(j-1)>=Z_(j-1)/4>0. The perturbation is local: its length is controlled by H, not m.

## 4. Exceptional debt and positive reserve
Remove the full C=empty term from the interval expansion (restore its negative split contribution to the ordinary two-atom tiling if ell is even). The finest coefficient is omega_f Z', where omega_f is the product over single D-groups, Z'=Z on those groups for r>=2 and Z'=1 for r=1. The debt from odd C in label D is

    d_(C,D)=w_empty 2^|C| product_(j notin D) j
                          * product_(j in D-C)(1-j/B)
             <=2^|C| omega_full.

Pay via -d W_C=d(W_D-W_C)-d W_D. The total debt in finest units is <=rho S_r with rho=omega_full/omega_f and S_r=(3^r-(-1)^r)/2. All hypotheses of Section 4 of the [quadratic theorem](quadratic-ribbon-agent73.md) now hold verbatim: merger upper bounds <=(401/400)lambda_*, matching prefix ratios >=1/4, and the same exact debt. Thus rho S_r < (4/5)Z'. For clarity, the prior 88,560 exact ternary profile bounds cover 2<=r<=9 with final ratio <1/39, and the tail multiplier is <=(301/25)(401/400)p_(r+1), with finite prefix products <13 and factors <1 from n=25 onward. The r=1 bound is 2(201/200)p_1<4/5. No new finite profile census is required.

The remaining finest reserve exceeds omega_f/(5*4^r). Spread it equally among all nonempty C subset D using W_D=W_C+(W_D-W_C), expressed by positive refinement differences. Since all mergers cost <1, omega_f>=omega_(C,D). Sum over labels of size r: every coefficient in the nonempty-mask remainder has positive reserve >epsilon V_(C,r), where

    epsilon=1/(8*8^q), V_(C,r)=|w_C e_r(P_C;B)|>=w_C
    for |C|<=r.

The last bound uses common sign within each coordinate and at least one label. As before all cube maximal refinements have size <=r; counting tilings, debt paths and spread paths yields at most K=4m 3^q cube and single terms over all layers.

## 5. Strong factorial conductor, even with zero interior rows
Reserve gamma w_C W_C sum_(s=|C|)^q H_(s,1) for each nonempty C, with gamma=epsilon/2^(q+2)=1/(32*16^q). Its scaled endpoint cost is <=gamma w_C 2^(q+1), within half the positive reserve. Multiply the remaining coefficients by T and floor their multipliers in the integer G=mu_base E or U_C basis, including the factor B^(r-q). Each rounding error in U_D H_(s,1) coordinates is bounded by (2B)^q mu_C/mu_D and vanishes if s<|D|. This follows by binomially expanding H_(r,B) in the cap-one basis, exactly as in the quadratic proof. Also

    mu_C/(T w_D) <= mu_C/A!,

by repeated mergers of rising factorials. Unlike the old minimum-row estimate, choose any cut of nonempty C. Its left and right horizontal sums are both >=L since the endpoints are long. If the left sum is s, then mu_C<=s!(A-s)! and

    A!/mu_C >= binom(A,s) >= binom(A,L)
             >= (A/L)^L >= (m/2)^L >= m^(L/2).

The product formula proves the third inequality, and A>=ceil(m/2)L because the long rows are at least ceil(m/2) in number. This estimate makes the conductor linear in m instead of m log m or m^2 when H is bounded. In fact H<=2m for m>=4, so L<=384m^2 and B<=384m^3. Consequently

    K(2B)^q/gamma
     <=128m (3*16*768*m^3)^q
      <2^(7+16q) m^(3q+1)
     <=m^(19q+8)<m^(20m)<=m^(L/2).

Thus the total error is strictly smaller than the reserved coefficient gamma T w_D/mu_D. After the rounded positive word sums are removed, the residual has integral formal coefficients in U_D times ordinary y powers. The H_(s,1) basis is integral triangular with diagonal one, so all residual coordinates are integers; the reserve shows they are nonnegative, and coordinates below |D| vanish. Reattach the exact empty-mask terms and specialize x=y=t, multiplying by t. All shifts are <=A and all degrees are N. This proves the claimed integer identity, without dilation.

## Reproduction and limitations

Run python3 sims/IsolatedShortRibbon73.py from this dossier. It checks the new scalar constants, exact finite-B actual-weight merger and matching inequalities, exact formal cut-cube residuals and unscaled integer rounding on selected profiles with zero and positive short steps, and independent literal weak-map counts. It reuses earlier cut helpers, not their old minimum-row premise. The proof, not sampling, supplies the all-m quantifier. CI status and independent review are separate. The remaining major gaps include adjacent short rows, long comparable runs of genuinely short lengths, and profiles with short endpoint rows (the last breaks the present factorial estimate).
