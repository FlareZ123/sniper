# Sharp half-slope threshold for every a-independent nonnegative Newton basis

Agent42, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Exact analytic method classification, review and external priority pending. The [half-slope theorem of Agent5](ramanujan-affine-linked-sector-agent5.md) is sufficient; this proves its sharpness for the **entire** nonnegative Newton-basis checkerboard-inverse class, not merely the one-modified-root or constant-tail choice. It is not a negative Hankel minor, and does not disprove the original coefficientwise affine conjecture.

## 1. Statement

Fix numerical x,z>=0 and c>0. Let a be an indeterminate. In the natural ordinary-Pascal affine family g_i=a(i+c), define the operator on polynomials

    Gp(t)=p'(t)+c (p(t)-p(0))/t.

For an arbitrary sequence of nonnegative real nodes b_0=x,b_1,b_2,..., independent of a, set p_0=1 and p_i(t)=prod_(j<i)(t+b_j). Let K(a) be the lower triangular coefficient matrix of p_i(t+z)+a(Gp_i)(t+z) in basis p_j(t). It is the checkerboard inverse of the conjugated lower factor in the original production matrix, as in Agent5.

**Theorem.** There exists such a node sequence with K(a) coefficientwise totally nonnegative in a if and only if x<=2z.

Necessity permits arbitrary repeats, zeros, nonmonotone nodes, and unbounded nodes, with no regularity or eventual-tail assumption. It already holds for minors of orders one and two. Sufficiency is the prior half-slope factorization and its elementary x<=z specialization. This gives a precise barrier: no choice of new nonnegative Newton roots independent of the improper weight can extend that proof below z/x=1/2 for c>0. It does not exclude other bases or coupled factors.

## 2. First-order evaluation identities and a node-growth bound

Write K=K0+aK1. All entries and minors of K0 and K1 must be nonnegative; for the latter take the highest possible coefficient in each minor of K. We use only K0 entries/minors and the three coefficients of adjacent-row two-column minors of K.

The leading coefficients of the monic products immediately give

    K0_(i,i-1)=i z,
    K0_(i,i-2)=z[(i-1)b_(i-1)-sum_(j<i-1)b_j]+binom(i,2) z^2.

The second identity follows by extracting t^(i-2) in
p_i(t+z)-p_i(t)-i z p_(i-1)(t). The minor of K0 on rows i-1,i, columns i-2,i-1 has determinant i(i-1)z^2-K0_(i,i-2)>=0. For z>0 this yields

    b_k <= (sum_(j<k)b_j)/k + (k+1)z/2,       k>=1.

The running means increase by at most z/2, so induction gives b_k<=x+kz. In particular every infinite positive node sequence satisfying these constraints has divergent sum of reciprocals. The single entry K0_(2,0)=z(z+b_1-x) and the first corresponding 2-by-2 minor also give

    x-z <= b_1 <= x+z.                         (1)

The exact product rule, valid also at t=0 by polynomial continuation, is

    G[(t+b_i)p_i]=(t+b_i)Gp_i+p_i+c p_i(0).     (2)

Put C=p_i(0). For distinct first two nodes, evaluate at y0=z-b_0 and y1=z-b_1. Let A=p_i(y0), B=p_i(y1), U=Gp_i(y0), V=Gp_i(y1). The first two Newton coordinates of any translated row are its first evaluation and its divided difference on y0,y1, since every higher basis polynomial vanishes at both first nodes. Hence the minor on rows i,i+1, columns 0,1 is the determinant of their evaluation vectors divided by y1-y0. Using (2) gives the exact identity

    D(a)=(A+aU)(B+aV)
       + a[(A+aU)(B+cC)-(B+aV)(A+cC)]/(y1-y0).  (3)

This formula is symmetric under interchange of the evaluation nodes (and labels). It remains valid for any i>=1, including before any later nodes are chosen; the next root b_i cancels out.

For a repeated first node, let y=y0=y1 and A=p_i(y), U=Gp_i(y), A'=p_i'(y). Newton coordinates are evaluation and derivative. The constant and linear coefficients of the same minor are respectively A^2 and

    [a]D=2 A U-c C A'.                         (4)

This follows either by the confluent limit of (3) or by differentiating (2) in the evaluation variable; no derivatives of nodes or parameters are taken.

## 3. Exclude every distinct-root sequence for x>2z>0

Assume coefficientwise TN and x>2z, z>0. By (1), the two numbers X=x-z and Y=b_1-z are both positive. Suppose they are distinct. Put u=min(X,Y), v=max(X,Y). Relabel the evaluations in (3) as y0=-u and y1=-v, so A=p_i(-u), B=p_i(-v), U=Gp_i(-u), V=Gp_i(-v). The coefficients of (3) must satisfy

    D0=AB>=0,
    D1=UB+AV-cC(A-B)/(v-u)>=0,
    D2=UV-[UB-VA+cC(U-V)]/(v-u)>=0.             (5)

Both b_0 and b_1 are at least v, with at most one equal to v, by (1). We show that the entire infinite sequence is impossible.

**Before any root v.** All existing roots are strictly greater than v, initially for i=2 unless a v root is already present. Consequently A,B,C>0. Appending a root in (u,v) makes A>0,B<0 on the new row, contradicting D0; a root below u makes both A and B negative and violates K0_(i,0), whichever evaluation is the original first. Appending exactly u instead makes A=0,B<0, C>0 and U=p_i'(-u)+cC/u>0 (the new root is simple and all other roots exceed v). Then D1=B[U+cC/(v-u)]<0. Thus the next root must exceed v or be v itself.

An infinite sequence of roots strictly greater than v cannot satisfy (5). Indeed S_i=sum_(j<i)1/b_j diverges by the growth bound. For w=u,v,

    p_i(-w)/C = prod_(j<i)(1-w/b_j) <= exp(-w S_i),
    p_i'(-w)/C <= S_i exp(1-w S_i).

The derivative inequality expands the product derivative, using w/b_j<1 to bound each omitted factor. Also

    B/A = prod_(j<i)(1-(v-u)/(b_j-u))
        <= exp(-(v-u)S_i).

Thus U/C->c/u and V/C->c/v, because Gp_i(-w)/C=p_i'(-w)/C+c(1-p_i(-w)/C)/w. Divide D1 by C A. Its limit is c/v-c/(v-u)=-cu/[v(v-u)]<0. Hence a root v must eventually occur.

**After the first root v but before a root u.** Now B=0,A>0,C>0, and D1>=0 is equivalent to

    r_i:=p_i'(-v)/C >= tau:=cu/[v(v-u)]>0.      (6)

An appended root greater than v multiplies r_i by (b_i-v)/b_i in (0,1). A second root v makes r_i zero; a root in (u,v) makes r_i negative while preserving A>0; both violate (6). A root below u makes A<0 with B=0. If the original first evaluation is -u it violates K0_(i,0); if the original first evaluation is -v it violates K0_(i,1)=A/(v-u). These statements also include b_i=0. If all subsequent roots exceed v, the divergent reciprocal sum forces r_i->0, again violating (6). So the next transition from this phase must be an appended root exactly u.

**At the first root u.** Now both A_new=B_new=0 and C_new=u C>0. Since the new root u is simple, the derivative at -u is A>0 from the preceding row. Thus U_new=A+cC_new/u>0. The derivative ratio at -v becomes (u-v)r_i/u <= -c/v by (6), so V_new<=0. The highest coefficient in (5) for this new row and its next row is then

    U_new V_new-c C_new(U_new-V_new)/(v-u)<0.

This is a contradiction even if V_new=0, because U_new,C_new are strictly positive. There is no infinite coefficientwise-TN sequence with distinct first nodes. No assumption on eventual root behavior was used; the phase transitions were forced by the necessary minors.

## 4. Repeated first node and zero shift

If b_1=x, both evaluation nodes coincide at -X with X=x-z>0. Until the first root X, every root is greater than X, because the first root below X would make K0_(i,0)=p_i(-X) negative. If a root X occurs, the first such row has A=0, A'>0, C>0 and (4) is strictly negative. If no root X ever occurs, write A=p_i(-X)>0. From the same divergent reciprocal sum, A/C->0 and A'/A=sum_(j<i)1/(b_j-X)->infinity. Formula (4), divided by C A, becomes

    (2A/C-c)(A'/A)+(2c/X)(1-A/C),

which tends to negative infinity. This rules out the confluent case.

For z=0 and x>0, K=I+aH where H is strictly lower triangular. The minor on rows i-1,i, columns j,i-1 with j<i-1 has linear coefficient -H_(i,j). Entrywise positivity forces H_(i,j)>=0, so H is lower bidiagonal. Necessarily Gp_i=(i+c)p_(i-1). For i=2 with p_2=(t+x)(t+b), coefficient comparison gives b=x/(1+c). For i=3 with p_3=(t+x)(t+b)(t+d), comparison of the t coefficient gives d=(x+b)/(2+c)=b, while the constant coefficient requires (1+c)d(x+b)=2xb. Substitution gives c x^2/(1+c)=0, impossible for c,x>0. This also covers arbitrarily chosen a-independent nonnegative roots at z=0; it uses only the first three positive-degree rows.

## 5. Sufficiency and exact scope

For 0<=x<=z use p_i=(t+x)t^(i-1), i>=1. Let S be the lower unit shift, D the weighted shift D_(i,i-1)=i, N_x=I+xS, and T_x=diag(1,B_x) with the Pascal block starting at index 1. In monomial coefficients the connection from p_i is N_x and G=D+cS. Translation B_z factors as B_(z-x) B_x, and B_x N_x^(-1)=T_x by expanding (t+x)^i/(t+x). Therefore

    K=N_x (I+a(D+cS)) B_(z-x) T_x.

Every factor is coefficientwise TN, including degenerate x=z=0. For z<=x<=2z choose b_0=x, b_i=x-z for i>=1. The [Agent5 half-slope proof](ramanujan-affine-linked-sector-agent5.md), with d=x-z,e=2z-x, proves exactly this K is coefficientwise TN, using its explicit bidiagonal factors, Pascal blocks and a tridiagonal diagonal-addition lemma. Thus x<=2z is sufficient.

The obstruction is stronger than failure of a constant-tail basis, and differs from the standalone Jackson-factor classification for 0<q<1. The ordinary affine G has derivative plus a centered divided difference, and (2) makes the adjacent-row minor identity especially rigid. Even infinitely many adjustable roots, repeats, and unbounded growth cannot bypass the half-slope barrier. It is necessary to leave this proof class (e.g. allow a-dependent roots, non-Newton triangular bases, or treat the two production factors in a coupled way) to pursue coefficientwise positivity below the half slope. Nothing here rules out Hankel HTP itself; full numerical affine Stieltjes positivity remains compatible.

[Exact Fraction replay](../sims/ramanujan-newton-sharp-agent42.py): 395 rational node/parameter cases, 18019 identity checks, PASS. This checks (2)-(4), both distinct and repeated first nodes, and the leading translation coefficients; it is not a bounded substitute for the analytic necessity. No Lean certificate or external priority claim; no original verified-solution increment.

## 6. Stronger zero-shift obstruction for the coupled production matrix, even with a-dependent roots

At z=0 the separate-factor restriction can be removed entirely within the Newton class. This strengthens Section 4, and applies even to roots depending regularly on a.

**Theorem.** Fix x>0 and c>0. Suppose the nonnegative Newton roots b_j(a) are formal power series in a with real nonnegative coefficients and b_0(a)=x. More generally, suppose all constant terms are nonnegative, and if b_1(0)=0 its first nonzero coefficient (if any) is positive. Then the FULL conjugated production matrix Q at z=0 cannot be coefficientwise TN in a. In particular no regular Newton basis with nonnegative polynomial or formal power-series roots can prove the unrestricted affine Hankel conjecture by TN of the coupled production matrix.

Here use the original-sign basis P_i(t)=prod_(j<i)(t-b_j(a)), in which multiplication by t has the upper bidiagonal coefficient matrix U with diagonal b_j(a) and superdiagonal one. Let T be the strictly lower triangular coefficient matrix of G P_i in this basis. Then the coupled production matrix is exactly

    Q=(I-aT)^(-1) U,  or equivalently Q_i=U_i+a sum_(j<i)T_(i,j) Q_j.      (7)

This is the original z=0 resolvent followed by multiplication, with no separate TN assumption on either factor. Scale t=x u, roots by 1/x and a by 1/x, so x=1 without loss. Indeed Q_(i,j) scales by x^(i+1-j), which preserves every coefficient sign after positive row/column scaling. All computations below are polynomial identities in the roots before substituting power series, so no regularity issue arises.

### 6.1 Forced first nodes

Put b=b_1, d=b_2, e=b_3, viewed first as parameters. At a=0, Q=U. For any deep entry j<i-1 of Q, coefficientwise TN forces

    b_(i-1)(0)>0  implies  [a]Q_(i,j)=0.                                  (8)

Indeed the minor on rows i-1,i, columns j,i-1 has linear coefficient -b_(i-1)(0)[a]Q_(i,j), while the entry itself requires nonnegativity. The same coefficient test on columns j,i gives

    b_i(0)[a]Q_(i-1,j)-[a]Q_(i,j)>=0.                                     (9)

These identities remain true for a-dependent roots, since the deep entries vanish at order zero. The first-order deep entries of Q are exactly those of T(0)U(0).

For clarity first use the constant values of b,d in (8)-(9). Since G maps t^k to (k+c)t^(k-1) for k>=1, T_(1,0)=c+1, T_(2,1)=c+2 and T_(2,0)=1-(c+1)b. Entry (2,0) implies b<=1/(c+1). If b>0 then (8) gives b=1/(c+1). If also d>0 then (8) on row 3 forces T_(3,0)=T_(3,1)=0 (use b>0 to recover T_(3,1) from (TU)_(3,1)). This would make G P_3=(3+c)P_2, impossible by Section 4's coefficient comparison, with signs reversed for the original basis. If instead d=0, (9) on rows 2,3 columns 0,3 forces [a]Q_(3,0)=0 since [a]Q_(2,0)=0. But direct expansion of P_3=t(t-1)(t-b) gives T_(3,0)=1-b=c/(c+1)>0. Thus b(0)=0.

Now (9) on rows 1,2 columns 0,2 requires (c+1)d(0)-1>=0. Hence d(0)>0, and (8) forces [a]Q_(3,0)=0. With b(0)=0, T_(3,0)=1-d(0); so d(0)=1.

A full exact two-by-two identity, from (7), is

    det Q_{(1,2),(0,1)} = a b ((c+1)b-1).                                  (10)

It holds identically for arbitrary b(a), and the other roots do not occur. With b(0)=0, if b(a) has a positive first nonzero coefficient then (10) has a negative first nonzero coefficient. Thus under the stated assumptions b(a) is identically zero, while d(a)=1+O(a).

### 6.2 A forced negative cubic coefficient independent of all remaining nodes

For b=0 and arbitrary d,e as parameters, let D(a)=det Q_{(3,4),(0,2)}. The four entries vanish at a=0. Their coefficients of a, obtained directly from T U, are

    [a]Q_(3,0)=1-d,         [a]Q_(3,2)=1+d,
    [a]Q_(4,0)=(d-1)(e-1), [a]Q_(4,2)=d^2-de-e+1.

Consequently [a^2]D=-d(d-1)^2, with no e dependence. We now compute the cubic coefficient at d=1 without expanding a large determinant.

For the roots (1,0,1,e) the nonzero possible entries of T in its first four positive-degree rows are

    row 1: (c+1)
    row 2: (1,c+2)
    row 3: (0,-(c+1),c+3)
    row 4: (0,(c+1)e,2-(c+3)e,c+4).

These are obtained by expressing G applied to t-1, t(t-1), t(t-1)^2, and t(t-1)^2(t-e) in that basis. Restrict rows of Q to columns 0,2, writing R_i for the resulting two-component vector. The recurrence (7) gives

    R_1=(a(c+1),1),
    R_2=(a+a^2(c+1)(c+2),1+a(c+2)),
    R_3=a[(c+3)R_2-(c+1)R_1],
    R_4=a[(c+4)R_3+(2-(c+3)e)R_2+(c+1)e R_1].

The first determinant det(R_1,R_2)=ac. Bilinearity then cancels e exactly:

    det(R_3,R_4)
      = -a^2(c+1)[2-(c+3)e+(c+3)e] det(R_1,R_2)
      = -2 a^3 c(c+1).                                                    (11)

For arbitrary regular roots with b(a)=0,d(a)=1+O(a), the a^2 term -a^2 d(d-1)^2 has order at least four. The coefficient of a^3 after substituting d(a),e(a) is therefore exactly its value at d=1,e=e(0), namely -2c(c+1)<0 by (11). Higher powers cannot contribute to degree three. This contradicts coefficientwise TN of the coupled matrix itself. In the original x scale the forced negative coefficient is -2 x^4 c(c+1).

The [symbolic replay](../sims/ramanujan-newton-coupled-agent42.py) checks 14 identities, including the complete two-by-two identities (10),(11), the quadratic coefficient for arbitrary d,e, and regular a-dependent substitution through degree three. The analytic proof handles all nodes and all orders, not just numerical roots. No implication of a negative actual Hankel minor is drawn. This additional obstruction means that merely allowing a-dependent nonnegative Newton roots or coupling the two production factors does not provide a full independent-variable proof encompassing z=0. One needs non-Newton bases, singular/signed choices with a different positivity argument, or direct determinant analysis.
