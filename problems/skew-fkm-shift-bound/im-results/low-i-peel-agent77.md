# Complete proper one-sided triple-overlap theorem (A77)

**Author-level unscaled integer theorem (2026-12-13).** Let a connected three-row skew diagram have lengths \(p=z+j,q=z+i+j,r=z+i+v\), outer width \(a=q+v\), top row contained in the middle row, and bottom overhang \(v\). Assume \(z\ge2\), \(i,j,v\ge1\). Then \(N!\Omega(t)\), \(N=p+q+r\), is a nonnegative **integer** sum of degree-\(N\) products with shifts in \([0,a-1]\), with no restriction on the relative sizes of the four parameters. Rotation gives the opposite orientation. The [overlap/effective-root theorem](overlap-peel-agent77.md) established this for \(i\ge z\); the new proof covers the complementary \(i<z\), completing the entire proper one-sided triple-overlap sector. A46's [one-cell](one-outer-overhang-agent46.md) and [bounded-deficit](bounded-one-side-agent46.md) theorems already cover \(v=1\) and \(j\le7\). The new contribution combines the effective-root transfer with a derivative domination after identifying a second contiguous shift interval. Independent review and scoped external priority remain pending. No new original-problem count: the general repaired skew conjecture remains open.

## 1. Exact product regrouping

Use the notation and exact determinant quotient of [the overlap peel](overlap-peel-agent77.md):

    A=a-1, y=z+i, k=min(j,v), w=max(j,v), b=min(j,i+v),
    ell=min(i,b)=min(i,j), c=b-ell, n=k+ell, d=n+3,
    L(e,m)=prod_(0<=h<m) (Z+(A-e-h)/(e+h)),
    V=L(y,k), Q=L(a-k,k)=Z Q', U=L(a-b,b),
    L0=L(z,ell), V0=L(y+c,k-c),
    den=a(a+1)(a+2), n1=q*r*(q+1), n2=p*r*(z-1),
    alpha=n1/den, beta=n2/den, D=N!/(p!q!r!).

All roots in these monic products are nonnegative. After extracting all the common permitted shift factors described in that theorem, the homogeneous integer quotient \(F'\) of degree \(d\) has endpoint coefficients

\[
 f'_m=\frac{D(y)_k(z)_\ell}{(q+1)A^d}[Z^m]E,\qquad
 E=VL_0P+\alpha QL_0S+\beta V_0UR,
\]

where the three small integer polynomials are

    P=(A+Z-1)*A*((i+1)*A+p*(Z-1)),
    S=-(A+Z-1)*(A+1-Z)*((i+v+2)*A+2*p*(Z-1)),
    R=A*(A+1-Z)*((v+1)*A+(q-v)*(Z-1)).

The new observation is that \(U=QJ\), where \(J=L(a-b,b-k)\) (the empty product if \(b=k\)). The product \(V_0J\) is itself a contiguous interval:

\[
 V_0J=L_1:=L(z+u,\ell),\qquad u=\max(i,j).
\]

To check this, if \(b=j\), then \(c=\max(j-i,0)\), \(y+c=z+u\); when \(b>k\) we have \(k=v\), and the end of \(V_0\) abuts the start \(a-b=y+v\) of \(J\). If \(b=k\) there is no second interval, with the same starting shift. If \(b<j\), then \(b=i+v,k=v,c=v,\ell=i\), so \(V_0=1\) and \(a-b=z+j=z+u\). This proves the identity in all cases. Therefore

\[
 E=V L_0 P+Q(\alpha L_0 S+\beta L_1 R).                 \tag{1}
\]

## 2. Derivative domination and a uniform reserve

For paired roots \(0\le r_h\le l_h\) with \(l_h-r_h\le\delta\), telescoping the product difference gives

\[
 0\le_{\rm coeff}\prod(Z+l_h)-\prod(Z+r_h)
 \le_{\rm coeff}\delta\,\frac{d}{dZ}\prod(Z+l_h).
\]

Indeed each telescoping summand is the root difference times a product of the other factors bounded above coefficientwise by the corresponding all-\(l\) product; sum these products to get the derivative. This arbitrary-length rational coefficientwise statement is kernel-checked as DerivativePeel77.derivative_domination in [LowIPeel77.lean](../sims/LowIPeel77.lean), using the preceding root-majorization library. The inequality for \(L_0,L_1\) has

\[
 l_h-r_h=\frac{Au}{(z+h)(z+u+h)}\le\delta:=\frac{Au}{z(z+u)}.
\]

Since \(L_0\) has degree \(\ell\) and nonnegative coefficients, \(ZL_0'\le_{\rm coeff}\ell L_0\). Let \(g=kw/(y+k-1)\). The [effective-root lemma](overlap-peel-agent77.md) gives \(V\ge_{\rm coeff}(Z+g)Q'\). Put \(\epsilon=1/(16A^2)\), \(K=(1-\epsilon)(Z+g)P+\alpha ZS\), \(H=\beta ZR\). All coefficients of \(P\) are positive. Splitting off the reserve in (1) gives

\[
 E\ge_{\rm coeff}\epsilon V L_0 P+Q'(L_0K+L_1H).
\]

Write \(H_+=\max(H_1,0)Z+\max(H_2,0)Z^2+\max(H_3,0)Z^3\), since \(H_0=0\). The difference bound yields

\[
 L_0K+L_1H=(K+H)L_0-H(L_0-L_1)
 \ge_{\rm coeff}\left(K+H-\delta\ell H_+/Z\right)L_0.        \tag{2}
\]

For the whole \(i<z\) region, the polynomial in parentheses has nonnegative coefficients, as the following exact universal certificates show. In integer arithmetic, set

    cn=k*w, cd=y+k-1, dn=A*u*ell, dd=z*(z+u),
    Kint=den*(cn+cd*Z)*P+n1*cd*Z*S,
    Hint=n2*cd*Z*R, Cint=Kint+Hint.

We have \(H_1>0\), because \(R_0=A(A+1)((v+1)A-q+v)>0\). For each \(e_2,e_3\in\{0,1\}\), the five ordinary integer coefficient polynomials of

\[
 16A^2\{dd C_{\rm int}-dn(H_{{\rm int},1}+e_2H_{{\rm int},2}Z+e_3H_{{\rm int},3}Z^2)\}
 -dd\,\mathrm{den}(cn+cdZ)P                              \tag{3}
\]

are nonnegative under the substitutions below. Choose \(e_2,e_3\) to retain only the positive coefficients; (3) then equals the polynomial in (2) times the positive common denominator \(16 A^2 cd\,\mathrm{den}\,dd\). The five cones, parameterized by arbitrary nonnegative integers \(I,J,V',Z'\), cover all \(i,j\ge1,v\ge2,z>i\):

| Cone | i | j | v | z |
|---|---|---|---|---|
| i>=j, v>=j | I+J+1 | J+1 | J+1+V' | i+Z'+1 |
| j>=i, v>=j | I+1 | I+J+1 | I+J+1+V' | i+Z'+1 |
| i>=j>=v | I+J+V'+2 | J+V'+2 | V'+2 | i+Z'+1 |
| j>=i>=v | I+V'+2 | I+J+V'+2 | V'+2 | i+Z'+1 |
| j>=v>=i | I+1 | I+V'+J+1 | I+V'+1 | i+Z'+1 |

Use the corresponding minima and maxima in (3). The [exact sparse-ring checker](../sims/LowIPeel77.py) expands all 100 coefficient polynomials; all 139,282 nonzero integer coefficients are positive. These are universal multivariate polynomial certificates, not finite numerical tests. All subsequent use of the certificate is only its coefficientwise nonnegativity. Thus

\[
 E\ge_{\rm coeff}\epsilon V L_0 P.                         \tag{4}
\]

## 3. Integer conductor and large-size bound

Set

    mV=prod_(0<=h<k) min(A-y-h,y+h),
    mL=prod_(0<=h<ell) min(A-z-h,z+h),
    M=D*mV*mL/A^(k+ell).

The three coefficients of \(P\) are at least \(pA\): \(P_2=pA\), \(P_1=A((i+1)A+p(A-2))\), and \(P_0=(A-1)A((i+1)A-p)\), using \(i\ge1,p\le A,A\ge2\). The raw scaled products have each coefficient at least \(m_Vm_L\). By (4),

\[
 f'_m\ge\frac{D m_Vm_L p}{16(q+1)A^{n+4}}=\frac{Mp}{16(q+1)A^4}\quad(m<d),\qquad f'_d\ge0.               \tag{5}
\]

The exact integer conductor from the overlap theorem requires \(f'_m\ge d(A-1)\) for \(m<d\), \(f'_d\ge0\), sufficient for an unscaled nonnegative integer expansion on shifts \(\{0,1,A\}\). Here \(p/(q+1)\ge1/2\) since \(i<z\), and \(d=k+\ell+3\le q-z+3\le A\) for \(v\ge2\). So \(M\ge32 A^6\) suffices.

As before, \(m_V\ge k!,m_L\ge\ell!\), because both factor coefficients at index \(h\) are at least \(h+1\). Write

\[
 D=\binom{q+a+z}{q}\binom{a+z}{z+b}.
\]

Use the first \(k\) ratios of the first binomial to cancel \(A^k/k!\), and the first \(\ell\) ratios of the second to cancel \(A^\ell/(2^\ell\ell!)\), since \(a-b\ge a/2\). The remaining ratios are at least 2. Thus \(M\ge2^{E_0}\) with \(E_0=q-k+z+b-2\ell\ge q+z-2i\ge q/2\) because \(b\ge k,\ell\le i<z\) and \(i<q/2\). There are at least six remaining ratios for \(q\ge120\), and each is also at least \(a/(2q)\). Reserving six of them yields

\[
 M\ge(a/q)^6 2^{\lfloor q/2\rfloor-12}\ge32a^6.
\]

The last inequality holds at \(q=120,121\) by exact integer arithmetic and propagates by increments of two via \(122^6<2\cdot120^6\). This proves the conductor for all \(q\ge120\) and all \(v\), no cutoff in the overhang.

## 4. Exact finite remainder with proved infinite tails

We may now assume \(j\ge8,v\ge2,11\le q<120,i<z\), because A46 covers \(j\le7\) and \(v=1\). For \(2\le v<j\), the exact checker exhausts these shapes and verifies

    D*mV*mL*p >= 16*(q+1)*d*(A-1)*A^(n+4).

All 3,723,720 cases pass. For \(v\ge j\), \(k=b=j,\ell=\min(i,j),n=j+\ell\) are fixed; at \(v=j\) the checker verifies the stronger inequality with \(A\) replacing \(A-1\). The two factor-minimum products are nondecreasing as \(v\) increases. Write \(A_0=q+j-1,n_0=q+z+1\). The logarithmic derivative as in the overlap theorem satisfies

\[
 A\partial_A\log D=\sum_{h=1}^{p+q}\frac A{A+1-j+h}
 \ge j-1+\frac{2n_0A}{2A+n_0+1}.
\]

The last term increases with \(A\); the checker verifies at \(A=A_0\) that \(2n_0 A_0\ge(\ell+6)(2A_0+n_0+1)\), so the derivative is at least \(n+5\). Therefore \(D/A^{n+5}\) is nondecreasing on the entire tail and the stronger initial inequality propagates. All 112,420 tail starts pass both exact inequalities. Reattach the permitted common word to recover \(N!\Omega\) at the original normalization. This proves the stated theorem.

## Reproduction and scope

Run python3 sims/LowIPeel77.py (Python 3 + SymPy and the preceding OverlapPeel77.py) from the problem directory; exact output ends with

    i>=j,v>=j 27306
    j>=i,v>=j 27234
    i>=j>=v 28418
    j>=i>=v 28278
    j>=v>=i 28046
    sign total 100 139282
    total 3723720 112420 bad 0 badmono 0
    bad [] badmono []

For Lean, from sims/, use lean -o OverlapPeel77.olean OverlapPeel77.lean followed by LEAN_PATH=. lean LowIPeel77.lean. Tested with Lean 4.36.0-rc2: DerivativePeel77.derivative_domination depends on propext, Classical.choice, Quot.sound only. The determinant quotient, polynomial certificates, analytic mass and integer conductor are not claimed to be fully formalized. The new theorem closes the proper one-sided triple-overlap case, not all three-row shapes: positive overhangs on both sides and incomplete overlap remain separate. Independent nonauthor review is requested.
