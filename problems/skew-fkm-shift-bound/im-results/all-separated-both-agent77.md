# All separated proper two-sided triple overlaps: integer local transport (A77)

**Author-level companion theorem (2026-12-13).** Let a connected three-row skew shape have lengths \(p=z+j+u,\ q=z+i+j,\ r=z+i+v\), outer width \(a=q+u+v\), with proper triple overlap \(z\ge2,\ i,j\ge1\), and positive overhangs on both sides \(u,v\ge q\). Then \(N!\Omega(t)\), \(N=p+q+r\), is in the nonnegative integer shift monoid at cap \(a-1\). There is **no upper bound** on the overhangs relative to \(q\). This differs from the [full-middle separated theorem](full-middle-separated-agent31.md) (which has \(i=j=0\)); it handles all proper deficits and arbitrary simultaneous growth. The proof rounds only cubic kernels before transporting integral words between products, avoiding a conductor penalty in the unbounded product degree. Independent nonauthor review and scoped external priority remain pending. No new original-problem count.

## 1. Six-term identity and sorted shift orders

Put \(A=a-1,\ x=z+j,\ y=z+i,\ P=q+u,\ R=q+v\). In homogeneous variables \(t,s\), let \(W(c,m)=\prod_{h=0}^{m-1}(t+(c+h)s)\), \(T_l=W(0,l)\), \(H_l=T_l/t\), \(J_z=T_z/[t(t+s)]\). The partition pair is \(\lambda=(a,q+v,r),\mu=(i+v,v,0)\). The Kreweras determinant entries in row-major order have numerators and factorial denominators

    T_p/p!,             (t-s)T_P/(P+1)!,       (t-s)(t-2s)T_a/(a+2)!
    H_x/(x-1)!,         T_q/q!,                 (t-s)T_R/(R+1)!
    J_z/(z-2)!,         H_y/(y-1)!,             T_r/r!

where each entry is separately homogenized to the indicated lower binomial index. Multiplying the determinant by \(N!\), extract the permitted common word \(G=tH_xH_yJ_z\). Set

    B=W(z,i+j), U=W(x,u), V=W(y,v),
    U'=W(q,u), V'=W(q,v), W*=W(q,u+v),
    B'=W(x,i) W(y,j).

The six remaining products, all of degree \(m=a-z\), are

    M0=B U V, M1=B U' V, M2=B U V',
    M3=B' W*, M4=B' U' V', M5=B W*.

The exact quotient is

\[
 F/G=\sum_{h=0}^{5} c_h M_h K_h(t,s),\qquad F=N!\Omega,
\]

with the following integer scalar and signed cubic kernels:

| h | \(c_h\) | \(K_h\) |
|---|---|---|
|0| \(D=N!/(p!q!r!)\) | \(t^2(t+s)\) |
|1| \(B_1=N!/((P+1)!(x-1)!r!)\) | \(-t(t+s)(t-s)\) |
|2| \(B_2=N!/(p!(R+1)!(y-1)!)\) | \(-t(t+s)(t-s)\) |
|3| \(B_3=N!/((a+2)!q!(z-2)!)\) | \(-t(t-s)(t-2s)\) |
|4| \(E=N!/((P+1)!(R+1)!(z-2)!)\) | \(t(t-s)^2\) |
|5| \(C=N!/((a+2)!(x-1)!(y-1)!)\) | \((t+s)(t-s)(t-2s)\) |

Each scalar is a multinomial integer. The formula follows by dividing the six determinant products by \(G\); the \((1,2)\) transposition contributes \(M_1\), \((2,3)\) contributes \(M_2\), \((1,3)\) contributes \(M_3\), and the cycles contribute \(M_4,M_5\).

Order products by coordinatewise order of their sorted integer shift lists, writing \(M_l\preceq M_h\) for the lower shifts. The following comparisons hold:

\[
 M_0\preceq M_1,M_2;\quad
 M_1,M_2\preceq M_4,M_5;\quad M_5\preceq M_3.
\]

For \(U\preceq U',V\preceq V'\), compare corresponding starts. For \(B\preceq B'\), remove the common interval from \(\min(x,y)\) to \(q-1\); the remaining lower interval starts at \(z\) and upper one at \(\max(x,y)\), both of length \(\min(i,j)\). For \(U'V'\preceq W_*\), remove the common interval starting \(q\) of length \(\max(u,v)\), leaving intervals of length \(\min(u,v)\) starting \(q\) and \(q+\max(u,v)\). Joining common shift multisets preserves order: the cumulative counts of entries \(\le h\) are ordered, and adding a common multiset adds the same count to each. Transitivity supplies every comparison below.

## 2. Local signed carry and integral transport

For any integer homogeneous polynomial of degree \(d\), use its signed integral expansion in \(t^{d-b}(t+s)^b\). Descend through levels \(b=d,\ldots,1\), replacing integer coefficients by Euclidean residues \(0,\ldots,A-1\) and carrying quotients by

\[
 A(t+s)=(A-1)t+(t+As).
\]

This gives exact nonnegative interior word residues and signed integer endpoint coefficients \(e_j\) on \(t^{d-j}(t+As)^j\). If the original rational endpoint coefficient is \(k_j\), then \(0\le k_j-e_j\le d(A-1)\): at each level, contributions of the retained residues to a fixed endpoint coordinate are at most \(A-1\), using the sum of distinct binomial probabilities. At the top \(j=d\), the total loss is at most \((A-1)\sum_{b=1}^{d}A^{-b}<1\). In particular, a nonnegative original top coefficient leaves a nonnegative integral top coefficient. For \(K_1,\ldots,K_4\), perform carry on the degree-two kernel after factoring \(t\), and reattach \(t\). For \(K_0\), divide \(D\) by \(A\): the exact endpoint coefficients are \((A-1)\lfloor D/A\rfloor,\lfloor D/A\rfloor,0,0\), with a nonnegative remainder on \(t^2(t+s)\). For \(K_5\), use cubic carry.

We generalize the [A31 rounded interval transport](full-middle-separated-agent31.md) to arbitrary paired shift multisets. If \(L\preceq H\) are products of degree \(m\) with sorted shifts \(1\le l_j\le h_j\le A\), and \(k\) is a nonnegative integer, successively put \(d_0=k,d_{j+1}=\lceil h_j d_j/l_j\rceil\). The difference
\[
 d_{j+1}(t+l_js)-d_j(t+h_js)
\]
has nonnegative integral leading coefficient \(d_{j+1}-d_j\), and constant-in-\(t\) coefficient \(e=l_jd_{j+1}-h_jd_j\) in \([0,l_j(d_{j+1}-d_j)]\). It is therefore an integral affine shift sum: allocate \(e\) among that many shifts in \([0,A]\) by Euclidean division by \(A\). Multiplying by the other factors and telescoping gives \(d_m L-k H\) in the monoid. Since all ratios \(h_j/l_j\ge1\),
\[
 d_m\le(k+m)\prod_{j}h_j/l_j.
\]
The three exact Nat lemmas for the ceiling bounds, affine budget, and Euclidean allocation are kernel-checked in [RoundedTransport77.lean](../sims/RoundedTransport77.lean). This is an integral construction, not a deduction from real-cone membership.

## 3. Normalized budgets

Let \(\mu_h\) be the product of the shifts of \(M_h\). Every shift is positive. Define \(\rho_h=c_h\mu_h/(D\mu_0)\), so factorial cancellation gives

\[
 (\rho_0,\ldots,\rho_5)=(1,\alpha,\beta,\theta,\eta,\gamma),\quad
 \alpha=\frac{pq}{P(P+1)},\ \beta=\frac{qr}{R(R+1)},\
 \gamma=\frac{pqr}{a(a+1)(a+2)},\
 \theta=\gamma\frac{z-1}{q},\
 \eta=\alpha\beta\frac{z-1}{q}.
\]

Use normalized budget units: an integer endpoint coefficient \(e\) at \(M_h\) counts as \(\rho_he/c_h\). A debt \(k\) at \(M_h\) can be paid from any product \(M_l\preceq M_h\) at normalized cost at most \(\rho_h(k+m)/c_h\), by transport. Thus the local carry loss and transport overhead are additive in these units; they do not depend exponentially on product degree. Note \(m=a-z\le A\).

At \(t=A,s=Z-1\), let \(X=A-1+Z,Y=A+1-Z,T=A+2-2Z\). Before rounding, the normalized endpoint budgets at degrees \(j=0,1,2,3\) are \(\rho_h[Z^j]K_h(A,Z-1)/A^3\). Explicit coefficient arrays of the numerators \(K_h\) are

    h=0: (A^2(A-1), A^2, 0, 0)
    h=1,2: (-A(A^2-1), -2A, A, 0)
    h=3: (-A(A+1)(A+2), A(3A+4), -2A, 0)
    h=4: (A(A+1)^2, -2A(A+1), A, 0)
    h=5: ((A^2-1)(A+2), -2A^2+2A+6, -(A+6), 2).

We will pay negative coordinates as follows:

* at \(j=0\), use \(M_0\) for debts at \(M_1,M_2\); use \(M_5\) for the debt at \(M_3\);
* at \(j=1\), use \(M_0\) for debts at \(M_1,M_2,M_4,M_5\);
* at \(j=2\), use whichever of \(M_1,M_2\) has larger \(\alpha,\beta\) for both debts at \(M_3,M_5\);
* at \(j=3\), no debts.

Each move is in the permitted sorted shift direction. All other endpoint coefficients are originally nonnegative and stay nonnegative: top coefficients of local carry do so by integrality and loss \(<1\); the non-top unused positive coordinates at \(M_3,M_4,M_5\) are larger than their carry loss by the factorial bounds below. Explicitly \(B_3(3A+4)/A^2\ge A^3/8>2A\), \(E(A+1)^2/A^2\ge E>2A\), and \(C(A^2-1)(A+2)/A^3\ge C>3A\) for \(A\ge11\). The \(M_0\) coordinates are nonnegative by direct division.

### Uniform raw scalar lower bounds

Because \(u,v\ge q\) and \(q\ge4\), \(a\ge3q\), \(A\ge11\), \(p,r\ge q+3\), \(P,R\ge2q\), \(N=A+1+q+z\ge A+7\). The four coefficients \(D,B_1,B_2,E\) are each at least \(\binom N7\ge A^7/7!\). Indeed each multinomial has a part and complementary total both at least 7 (use \(p,r,r\) or \(P+1\), as applicable). For the other two coefficients \(B_3,C\), use the part \(a+2\) and complement \(q+z-2\). Both are at least 4, and at least 5 or 6 if \(q\ge5\) or \(q\ge6\). Hence
\[
 c_{\rm big}\ge A^7/5040,\quad
 c_{\rm small}\ge A^4/24;\quad
 c_{\rm small}\ge A^5/120\ (q\ge5),\quad
 c_{\rm small}\ge A^6/720\ (q\ge6).
\]
Here the notation means a common lower bound for each of the specified group of scalars. For the binomial inequalities, use unimodality and \(N-j+1>A\) for \(j\le7\).

The elementary normalized inequalities used below are
\[
 \alpha,\beta\le q/(2q+1)<1/2,\quad \eta\le1/4,\quad
 \gamma\le4/27,\quad 0<\theta\le\gamma,\quad
 \alpha+\beta\ge(27/4)\gamma.
\]
For \(\gamma\), use \(q\le a/3\), \(p+r=a+z\le4a/3\), and \(4pr\le(p+r)^2\). For the last inequality, with \(S=P+R=a+q\le4a/3\) and \(p\le P,r\le R\),
\[
 \frac{\alpha+\beta}{\gamma}
 \ge \frac{a(a+1)(a+2)(S+2)}{PR(P+1)(R+1)}
 \ge\frac{16a(a+1)(a+2)}{S^2(S+2)}\ge\frac{27}{4}.
\]
The final step follows directly from \(S\le4a/3\).

### Degree zero

Write \(s_0=\alpha+\beta\). The unrounded margin for \(M_0\) to pay \(M_1,M_2\) is
\[
 \frac{(A-1)[A-s_0(A+1)]}{A^2}\ge\frac1{4A},
\]
since \(A-s_0(A+1)\ge a/(2q+1)-1\ge1/3\) for \(q\ge4\). The rounding and transport overhead is at most \(4A/c_{\rm big}\le20160/A^6\), using source loss \(<A\), degree-two losses \(\le2A\), and \(m\le A\). This fits for \(A\ge11\).

The \(M_5\) to \(M_3\) unrounded margin is
\[
 \frac{\gamma(A+1)(A+2)}{A^3}
 \left(A-1-A\frac{z-1}{q}\right)\ge7\gamma/A,
\]
because \(q-z=i+j\ge2\) and \(A\ge3q-1\). The overhead is at most \(6A\gamma/c_{\rm small}\le144\gamma/A^3\), also fitting for \(A\ge11\).

### Degree one

Discard the positive \(M_3\) coordinate. The unrounded \(M_0\) margin after the four debts, multiplied by \(A^3\), is at least
\[
 A^2-2As_0-2\eta A(A+1)-\gamma(2A^2-2A-6)
 \ge (11/54)A^2-(5/2)A\ge A^2/10
\]
for \(A\ge40\). The source rounding loss is \(<1\); the large-scalar debts contribute at most \(3A(s_0+\eta)/c_{\rm big}\); the small-scalar debt costs at most \(4A\gamma/c_{\rm small}\). Thus overhead is at most \(20160/A^6+16/A^3\), smaller than \(1/(10A)\) for \(A\ge40\).

### Degree two

By symmetry suppose \(\alpha\ge\beta\), so \(\alpha\ge27\gamma/8\); the other orientation uses \(M_2\). The unrounded margin is
\[
 \frac{\alpha-2\theta-\gamma(1+6/A)}{A^2}.
\]
For \(q\ge5,A\ge40\), this is at least \(\alpha/(18A^2)\), since \((3+6/A)\gamma\le (1-1/18)\alpha\) for \(A\ge32\). The top degree-two carry loses less than 1 at \(M_1\) and \(M_3\); the cubic carry loss at \(M_5\) is at most \(3A\). With transport, overhead is at most
\[
 \frac{\alpha}{c_{\rm big}}+\frac{(A+1)\theta+4A\gamma}{c_{\rm small}}
 \le\alpha(5040/A^7+2A/c_{\rm small}).
\]
This fits for \(q=5,A\ge80\) and for \(q\ge6,A\ge40\), using the corresponding scalar bounds.

For \(q=4\), necessarily \(z=2,i=j=1\), hence \(\theta=\gamma/4\). The unrounded margin is at least \(\alpha/(3A^2)\) even for \(A\ge11\). The overhead is at most \(\alpha(5040/A^7+32/A^3)\), fitting for \(A\ge120\).

All numerical threshold inequalities reduce, after multiplying by positive powers of \(A\), to decreasing rational expressions bounded at the stated threshold; the exact base checks are in the accompanying Python file. Consequently all budgets hold for \(q=4,A\ge120\); \(q=5,A\ge80\); \(q\ge6,A\ge40\).

## 4. Exact finite remainder and conclusion

Rotate so \(r\ge p\), i.e. \(v\ge u+j-i\), without loss of generality. For the complement of the analytic region, let \(T=120\) if \(q=4\), \(80\) if \(q=5\), \(40\) otherwise. Enumerate

    4<=q<=41, 2<=z<=q-2, 1<=i<=q-z-1, j=q-z-i,
    q<=u<=T-2q, max(q,u+j-i)<=v<=T-q-u.

These are precisely all permitted shapes with \(A<T\) up to rotation. The [exact checker](../sims/AllSeparatedBoth77.py) constructs signed integer endpoint coordinates by the local Euclidean carry, checks the sorted shift order for each actual transport, and computes its required integer source coefficient by successive ceilings. The specified allocations succeed for all 12,871 cases, always using the larger-weight source at degree two. There are no unbounded overhangs in this finite remainder.

For reproduction, run python3 sims/AllSeparatedBoth77.py from the problem directory; local output: finite 12871 all larger-weight sources passed. Lean 4.36.0-rc2 checks RoundedTransport77.lean with only propext and Quot.sound. The theorem uses the exact determinant identity, analytic budget and local carry as mathematical arguments; it is not claimed to be fully formalized. Reattach \(G\) to the nonnegative integer quotient certificates to obtain the original normalization. This proves the proper separated two-sided sector, not the general repaired conjecture. The remaining proper two-sided frontier includes one or both \(u,v<q\); incomplete-overlap cases remain separate. No original count change.
