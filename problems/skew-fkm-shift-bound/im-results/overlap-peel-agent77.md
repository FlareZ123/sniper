# Overlap/effective-root peel: all one-sided deficits i >= z (A77)

**Author-level unscaled integer theorem (2026-12-13).** Let a connected three-row skew diagram have lengths \(p=z+j,q=z+i+j,r=z+i+v\), outer width \(a=q+v\), top row contained in the middle row, and bottom overhang \(v\). Assume \(z\ge2\), \(i,j,v\ge1\). If **\(i\ge z\)**, then \(N!\Omega(t)\), \(N=p+q+r\), is a nonnegative integral sum of degree-\(N\) products with shifts in \([0,a-1]\). Rotation gives the opposite orientation. This strictly extends [A77's quarter-deficit theorem](quarter-peel-agent77.md), which required \(i\ge z+\lfloor\min(j,v)/4\rfloor\), and [A130](one-sided-peel-agent130.md). For example \(z=i=2,j=v\to\infty\) is now covered. The new ideas are the remaining common-factor extraction and a coefficientwise effective-root transfer; they eliminate the exponential mass loss of the earlier proof. Independent review is pending. No new original-problem count: the repaired companion outside established sectors is still open.

## 1. Quotient after the additional common factor

Set \(A=a-1,y=z+i,k=\min(j,v),b=\min(j,i+v),\ell=\min(i,b),c=b-\ell,n=k+\ell,d=n+3\). Use homogeneous variables \(t,s\) with \(W(e,m)=\prod_{h=0}^{m-1}(t+(e+h)s)\). In the exact determinant reduction in [A46](bounded-one-side-agent46.md) and [the quarter theorem](quarter-peel-agent77.md), the quotient has the three product pairs \(W(y,k)W(z,b),W(a-k,k)W(z,b),W(y,k)W(a-b,b)\) and signed low-degree kernels. Since \(b\le i+k\), the low intervals overlap in **exactly \(c\)** factors \(W(y,c)\); this divides all three summands, with allowed shifts. Extract it as well. If \(c=0\), the factor is 1. The new homogeneous quotient \(F'\) is an integer polynomial of degree \(d\). The original common permitted word is unchanged except for this additional factor.

For explicit endpoint algebra, at \((t,s)=(A,Z-1)\) set

    L(e,m) = product_(0<=h<m) (Z+(A-e-h)/(e+h)),
    V=L(y,k), Q=L(a-k,k), L=L(z,b), U=L(a-b,b),
    H=L(y,c), V0=L(y+c,k-c), L0=L(z,ell),
    den=a(a+1)(a+2), n1=q*r*(q+1), n2=p*r*(z-1),
    alpha=n1/den, beta=n2/den, D=N!/(p!q!r!).

Thus \(V=HV_0,L=HL_0,Q=ZQ'\), with all root constants nonnegative and \(U\le L\) coefficientwise. The exact endpoint identity from the previous determinant proof, divided by the common factor, is

\[
 F'=\sum_{m=0}^d f'_m t^{d-m}(t+As)^m,\qquad
 f'_m=\frac{D(y)_k(z)_\ell}{(q+1)A^d}[Z^m]E,
\]
\[
 E=V L_0 P+\alpha Q L_0 S+\beta V_0 U R,
\]

where \((e)_m\) denotes a rising factorial and

    P=(A+Z-1)*A*((i+1)*A+p*(Z-1)),
    S=-(A+Z-1)*(A+1-Z)*((i+v+2)*A+2*p*(Z-1)),
    R=A*(A+1-Z)*((v+1)*A+(q-v)*(Z-1)).

Indeed the former quotient had endpoint numerator \(VLP+\alpha QLS+\beta VUR\); dividing by \(H\) and its raw rising factor \((y)_c\) replaces \((z)_b\) by \((z)_\ell\). The extraction is exact even when the overlap is empty. The determinant and its original normalization are not changed.

## 2. A stronger product comparison (Lean-checked general lemma)

If \(v_1\ge\cdots\ge v_k\ge0\), \(q_1,\ldots,q_{k-1}\in[0,v_k]\), let \(C_*=\sum v_h-\sum q_h\). Then

\[
 \prod_{h=1}^k(Z+v_h)\ \ge_{\rm coeff}\ (Z+C_*)\prod_{h=1}^{k-1}(Z+q_h).                 \tag{1}
\]

Start with the roots \(C_*,q_1,\ldots,q_{k-1}\). Transfer \(v_{h+1}-q_h\ge0\) from the first root to the \(h\)th small root successively. The first root never goes below \(v_1\), so each pair transfer increases the quadratic constant while preserving its linear and leading coefficients: for transfer \(\delta\), \((x-\delta)(y+\delta)-xy=\delta(x-y-\delta)\ge0\). Multiplication by the other nonnegative factors preserves coefficientwise order. The final roots are \(v_1,\ldots,v_k\). The **arbitrary-length rational coefficientwise statement**, not merely the scalar identity, is kernel-checked as RootMajorization77.effective_root in [OverlapPeel77.lean](../sims/OverlapPeel77.lean). Lean 4.36.0-rc2 accepted it with only propext, Classical.choice, Quot.sound.

Apply (1) to \(V,Q'\): all root constants of \(V\) dominate all those of \(Q'\), since \(y+k-1<a-k\) (use \(j+v\ge2k\)). With \(w=\max(j,v)=a-k-y\), their full root-sum gap (including the zero root of \(Q\)) satisfies

\[
 C_* = A\sum_{h=0}^{k-1}\frac{w}{(y+h)(a-k+h)}\ \ge\ C_0:=\frac{kw}{y+k-1}.
\]

Hence \(V\ge_{\rm coeff}(Z+C_0)Q'\). This replaces the earlier comparison using a single actual root by the total gap, which is much stronger when the two root intervals are separated. Also \(0<C_0\le w\le A\).

## 3. Uniform coefficient certificates and reserve

For polynomial \(R\), let \(R_-\) retain its nonpositive coefficients only. Put \(C=P+\beta R_-\) and \(B=(Z+C_0)C+\alpha ZS\). We prove the following explicit bounds on the entire \(i\ge z,j\ge8,v\ge2\) region (indices are coefficients of \(Z\)):

\[
 (C_0^{\rm coeff},C_1,C_2)\ge(A^3,pA^2,pA/2),\quad
 (B_0,B_1,B_2,B_3)\ge(A^3,pA^2,pA,pA/2).
\]

Here \(C_0^{\rm coeff}\) denotes the constant coefficient of \(C\), not the root-gap bound \(C_0\). The top coefficient \(B_4=2p\alpha>0\).

The exact sign certificate is small-dimensional and universal. Expand

    P0=(A-1)*A*((i+1)*A-p), P1=A*((i+1)*A+p*(A-2)), P2=A*p;
    S0=-(A*A-1)*((i+v+2)*A-2*p),
    S1=-2*(A*A*p+(i+v+2)*A-3*p), S2=(i+v+2)*A-6*p, S3=2*p;
    R1=A*((A+2)*(q-v)-(v+1)*A), R2=-A*(q-v).

The constant \(R_0>0\) (because \((v+1)A-q+v>0\)). For each \(e_1,e_2\in\{0,1\}\), use

    Cint=den*P+n2*(e1*R1*Z+e2*R2*Z^2),
    cn=k*w, cd=y+k-1,
    Bint=(cn+cd*Z)*Cint+n1*cd*Z*S.

The seven differences are \(Cint_0-den A^3, Cint_1-den pA^2, 2Cint_2-den pA, Bint_0-cd\,den A^3, Bint_1-cd\,den pA^2, Bint_2-cd\,den pA,2Bint_3-cd\,den pA\). For \(j\le v\) substitute \(z=Z_0+2,i=z+I,j=J+8,v=j+V_0\); for \(v\le j\) substitute \(z=Z_0+2,i=z+I,v=V_0+2,j=v+J\). The variables \(Z_0,I,J,V_0\) are arbitrary nonnegative integers. [OverlapPeel77.py](../sims/OverlapPeel77.py) expands all 56 integer polynomials; all 18,346 nonzero coefficients are strictly positive, minimum constant 18,816. These seven inequalities for the relevant sign choices therefore hold on the entire infinite region. This is not a sample scan.

Because \(V_0 U R\ge_{\rm coeff}V_0 U R_-\ge_{\rm coeff}V_0 L R_-=V L_0 R_-\), we have \(E\ge L_0(VC+\alpha Q S)\). Let \(\epsilon=p/(8qA)\). The coefficientwise comparison (1) and nonnegativity of \(C\) imply

\[
 E\ge_{\rm coeff}\epsilon V L_0 C+L_0Q'\big((1-\epsilon)(Z+C_0)C+\alpha ZS\big).       \tag{2}
\]

The bracket is nonnegative. At degree 0 we only reduce a positive term by \(\epsilon<1\); degree 4 is unchanged and positive. For degrees 1,2,3, use \(C\le P\) coefficientwise and \(C_0\le A\). The corresponding coefficients of \((Z+C_0)C\) are at most \(4qA^3,3qA^2,pA\), respectively. Multiplication by \(\epsilon\) costs at most \(pA^2/2,3pA/8,pA/8\), below the proved bounds for \(B\). Thus the first summand of (2) is a quantitative reserve for every degree \(m<d\), while \([Z^d]E\ge0\).

## 4. Integer conductor and large-size mass

Write

    mV=product_(0<=h<k) min(A-y-h,y+h),
    mL=product_(0<=h<ell) min(A-z-h,z+h),
    M=D*mV*mL/A^(k+ell).

After clearing the rising factors each linear factor of \(V L_0\) has both coefficients at least its indicated minimum; every degree has at least one product. Since every coefficient of \(C\) is at least \(pA/2\), (2) gives

\[
 f'_m\ge \frac{D m_Vm_L p^2}{16q(q+1)A^{n+3}}=\frac{M p^2}{16q(q+1)A^3}\quad(m<d),\qquad f'_d\ge0.       \tag{3}
\]

The exact integral conductor of A46 (recalled in the quarter theorem) applies if \(f'_m\ge d(A-1)\) for \(m<d\) and **\(f'_d\ge0\)**. The latter is a slight strengthening: retained residue mass at the top coordinate is strictly below 1, so a nonnegative top input leaves an integral endpoint coefficient strictly greater than -1, hence nonnegative; it need not start at 1. The other coordinates use the same Euclidean residues and bounds as A46. This integral endpoint step preserves the unscaled normalization. The elementary strict-integer implication is also Lean-checked in the accompanying file.

By A46's bounded-\(j\)/one-cell theorems and A77's quarter theorem, it suffices to prove (3) reaches the conductor for \(j\ge8,v\ge2,z\le i<z+\lfloor k/4\rfloor\). The new quotient has \(n=k+\ell\le j+i=q-z\), so \(d\le A\). In particular \(M\ge64A^7\) suffices for (3).

For \(q\ge140\), obtain uniform mass directly. We have \(m_V\ge k!\), because \(A-y-h=j+v-1-h\ge k\) for \(h<k\), and \(y+h\ge h+1\). Similarly \(m_L\ge\ell!\), since \(i+j+v\ge2b\) and \(h<\ell\le b\). With \(p+r=a+z\), \(\min(p,r)=z+b\), \(\max(p,r)=a-b\),

\[
 D=\binom{q+a+z}{q}\binom{a+z}{z+b}.
\]

Use the first \(k\) product ratios of the first binomial to cancel \(A^k/k!\); the remaining \(q-k\) ratios are at least 2. The first \(\ell\) ratios of the second binomial are at least \(A/(2h)\) at index \(h\), since \(a-b\ge a/2\); its remaining \(z+b-\ell\) ratios are at least 2. Thus \(M\ge2^{E_0}\) with \(E_0=q-k+z+b-2\ell\). Since \(b\ge k,\ell\le i\) and \(i\le z+j/4\), we have \(E_0\ge q+z-2i\ge q/2\) (equivalently \(3i\le3z+j\)). There are at least seven remaining ratios, and each is also at least \(a/(2q)\). Reserve any seven for growth in \(a\); this gives

\[
 M\ge(a/q)^7 2^{E_0-14}\ge(a/q)^7 2^{\lfloor q/2\rfloor-14}.
\]

The base checks at \(q=140,141\) give \(2^{\lfloor q/2\rfloor-14}\ge64q^7\); it persists by increments of two because \(142^7<2\cdot140^7\). Hence \(M\ge64a^7\ge64A^7\) and the large-size conductor is proved with no restriction on the overhang.

## 5. Exact small-size remainder, with infinite tails

For \(12\le q<140\), enumerate \(z\ge2,i\ge z,j=q-z-i\ge8,i<z+\lfloor j/4\rfloor\). When \(v<j\), the residual condition is precisely \(v\ge4(i-z+1)\); the finite check tests

    D*mV*mL*p^2 >= 16*q*(q+1)*d*(A-1)*A^(n+3).

All 1,382,355 such cases pass. When \(v\ge j\), \(k=b=j\), \(\ell=\min(i,j)\), \(n=j+\ell\) are fixed; the checker at \(v=j\) instead tests the stronger inequality with \(A\) replacing \(A-1\). This is sufficient for the entire tail because \(D/A^{n+4}\) is nondecreasing there and both factor-minimum products are nondecreasing. To see the former, for \(A\ge A_0=q+j-1\), write

\[
 D=\frac{\prod_{h=1}^{p+q}(A+1-j+h)}{p!q!},\quad
 A\partial_A\log D=\sum_{h=1}^{p+q}\frac{A}{A+1-j+h}.
\]

The first \(j-1\) ratios are at least 1; the remaining \(n_0=q+z+1\) have offsets \(1,\ldots,n_0\), so convexity of the reciprocal gives a sum at least \(2n_0A/(2A+n_0+1)\), increasing in \(A\). The exact finite check at \(A_0\) verifies \(2n_0 A_0\ge(\ell+5)(2A_0+n_0+1)\), so the total is at least \(j-1+\ell+5=n+4\). All 41,184 tail starts pass both this monotonicity check and the stronger mass inequality. This is an exhaustive finite remainder with proved infinite tails. Reattaching every extracted permitted factor gives the stated integer theorem.

## Reproduction and scope

Run python3 sims/OverlapPeel77.py (Python 3 + SymPy) from the problem directory; exact local output:

    sign region: j<=v polynomials 28 positive nonzero coefficients 9140
    sign region: v<=j polynomials 28 positive nonzero coefficients 9206
    sign total: 56 18346 minimum constant 18816
    finite mass cases: 1382355 infinite tail starts: 41184
    PASS: overlap/effective-root peel on i>=z (new residual outside quarter theorem)

lean sims/OverlapPeel77.lean checks the general rational effective-root theorem and selected arithmetic lemmas. It does **not** formalize the determinant identity, full integer conductor, or symbolic mass check; those use the prose proof and exact executable certificates. The remaining one-sided frontier is now \(i<z\), \(j\ge8,v\ge2,z\ge2\), outside other established families; both-positive overhang remains open. Scoped external novelty and independent review remain pending. No new original-problem count.
