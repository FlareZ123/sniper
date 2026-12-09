# A ramification obstruction for four cubes of integer-valued polynomials

**Status:** partial analytic result, independent review and priority check pending. It does not settle the original conjecture.

## Source and target

Chris, [On sums of cubes of four integer valued polynomials](https://mathoverflow.net/questions/446494/on-sums-of-cubes-of-four-integer-valued-polynomials), MathOverflow 446494, 10 May 2023, asks whether
\[
\sum_{i=1}^4 f_i(x)^3=Px+Q,\qquad f_i\in\operatorname{Int}(\mathbb Z),\ P,Q\in\mathbb Z
\]
implies \(3\mid P\). The post gives a proof for maximum degree at most 9 and reports a proof up to degree 27. The post had no answers at the time of this investigation (2 December 2026). Related work on sums of cubes of integer polynomials includes L. J. Mordell, [On the representation of a linear polynomial as a sum of four cubes](https://matwbn.icm.edu.pl/ksiazki/aa/aa16/aa1643.pdf); the distinction between ordinary integral coefficients and integer-valued rational coefficients is essential here.

Suppose that \(v_3(P)=0\). By an integer translation arrange \(Q\equiv4\pmod9\). Since an integer cube modulo 9 is 0, 1 or -1, a sum of four such residues equal to 4 modulo 9 forces all four to be 1. Thus \(c_i=f_i(0)\equiv1\pmod3\). The arguments below depend only on this residue condition and the coefficient valuations, not on the degree.

## 1. Polynomial Markov descent in characteristic three

**Lemma 1.** If \(X,Y,Z\in\mathbb F_3[t]\), all have zero constant coefficient, and
\[
 X^2+Y^2+Z^2=XYZ,
\]
then \(X=Y=Z=0\).

If one variable is zero, the others satisfy a sum of two squares equal to zero; they must both vanish since -1 is not a square in \(\mathbb F_3(t)\) (compare leading coefficients). Otherwise write their positive degrees as \(a\le b\le c\). If \(b=c\), the right-hand side has degree \(a+2c>2c\), which is impossible. Hence \(c>b\), so the unique highest-degree square gives \(2c=a+b+c\), i.e. \(c=a+b\). The Vieta involution \(Z'=XY-Z\) preserves the equation and the zero constant coefficient. Moreover \(ZZ'=X^2+Y^2\), so \(\deg Z'\le 2b-c=b-a<b\) unless \(Z'=0\). The new triple has strictly smaller degree sum. Induction proves the claim.

**Lemma 2 (coefficient rigidity).** If \(B_i\in\mathbb Z_3[t]\), \(\sum B_i^3\equiv4\pmod9\) coefficientwise, then every \(B_i\equiv1\pmod3\) coefficientwise.

Put \(c_i=B_i(0)\equiv1\), \(u_i=B_i-c_i\), \(S=\sum u_i\), and \(T=u_1+u_2+u_3\). Frobenius gives \(S\equiv0\pmod3\). The exact cubic identity
\[
 \sum u_i^3=S^3-3S^2T+3ST^2-3(u_1+u_2)(u_1+u_3)(u_2+u_3)
\]
follows by substituting \(u_4=S-T\). Subtracting the constant cubes and dividing by 3, then reducing modulo 3, gives
\[
 \sum \bar u_i^2=(\bar u_1+\bar u_2)(\bar u_1+\bar u_3)(\bar u_2+\bar u_3).
\]
Here the linear terms sum to zero since \(\bar c_i=1\) and \(\sum\bar u_i=0\). For \(X=\bar u_1+\bar u_2, Y=\bar u_1+\bar u_3, Z=\bar u_2+\bar u_3\), one has \(\sum\bar u_i^2=X^2+Y^2+Z^2\). Apply Lemma 1; the linear transformation from the first three \(\bar u_i\) to \((X,Y,Z)\) has determinant -2, a unit, so all four vanish.

## 2. Critical Newton slope theorem

Let \(f_i\in\mathbb Q_3[x]\), \(f_i(0)=c_i\in1+3\mathbb Z_3\), at least one nonconstant, and suppose \(\sum f_i^3=Px+Q\) with \(P\in\mathbb Q_3\) (possibly zero). For nonzero nonconstant coefficients \(a_{ik}=[x^k]f_i\) define
\[
 s=\max_{i,k\ge1,\ a_{ik}\ne0} -v_3(a_{ik})/k=b/e,\quad \gcd(b,e)=1,\ e>0.
\]
**Theorem.** Necessarily \(3\mid e\). Moreover if \(P\) is a 3-adic unit then \(s>4/3\).

We also obtain an explicit structural constraint on the leading reductions, below.

Take \(K=\mathbb Q_3(\pi)\), \(\pi^e=3\). The Eisenstein polynomial gives valuation group \((1/e)\mathbb Z\) with residue field \(\mathbb F_3\). Put \(x=\pi^b t\), \(u_i(t)=f_i(\pi^b t)-c_i\). Every coefficient of \(u_i\) is integral in \(K\), and at least one coefficient is a unit. Write \(S=\sum u_i\), \(T=u_1+u_2+u_3\). For a polynomial over \(K\), let its valuation be the minimum coefficient valuation, with zero polynomial of valuation infinity. This is multiplicative by reduction after extracting a power of the uniformizer.

The exact identity is
\[
 P\pi^b t=S^3+3R,qquad
 R=-S^2T+ST^2-(u_1+u_2)(u_1+u_3)(u_2+u_3)
 +\sum_i(c_i^2u_i+c_i u_i^2).
\]
The derivative at zero shows \(v(P\pi^b)\ge1\), since \(P\pi^b=3\sum c_i^2u_i'(0)\). In particular \(P\pi^b t\) reduces to zero, and so does \(S\) by Frobenius. Set \(A=v(S)>0\). If \(3A<1\), then \(S^3\) has valuation strictly below that of \(3R\) and the left side, a contradiction. Thus \(A\ge1/3\).

Reduce \(R\) modulo the maximal ideal. With \(U_i=\bar u_i\), \(\sum U_i=0\), and \(X=U_1+U_2,Y=U_1+U_3,Z=U_2+U_3\), this yields the polynomial
\[
 M=X^2+Y^2+Z^2-XYZ.
\]
It is nonzero by Lemma 1 and the existence of a unit coefficient in some \(u_i\). Also it has zero constant and linear coefficients. If \(A>1/3\), division by 3 and reduction would give either \(M=0\) or \(M=ct\) for a nonzero constant \(c\), both impossible. Therefore \(A=1/3\). Since \(A\in(1/e)\mathbb Z\), this proves \(3\mid e\), and in particular \(s\notin\mathbb Z\).

If \(P\) is a unit, the derivative bound implies \(s\ge1\). Suppose \(s\le4/3\), so \(1<s<2\). Then \(v_3(a_{i1})\ge-1\). Differentiating the original identity gives \(P/3=\sum c_i^2a_{i1}\), hence \(v_3(\sum a_{i1})=-1\) because each \((c_i^2-1)a_{i1}\) has valuation at least zero. Consequently the coefficient of \(t\) in \(S\) has valuation \(s-1\ge A=1/3\), forcing \(s=4/3\). Here \(e=3\). Every unit coefficient in an \(u_i\) has degree divisible by 3 (since \(v_3(a_{ik})+ks=0\)); thus \(M\) has no term of degree 3, as all \(U_i\) have zero constant and start at degree at least 3. But dividing by 3 and reducing gives \(M=-(\overline{S/\pi})^3\), since \(v(P\pi^b)>1\); the nonzero linear coefficient of \(\overline{S/\pi}\) produces a nonzero degree-3 term. Contradiction. Thus \(s>4/3\).

## 3. Leading-residue restriction

For the general theorem, \(s\notin\mathbb Z\) and \(v(P\pi^b)\ge1\) imply \(v(P\pi^b)>1\). Let \(e=3d\); divide by 3 and reduce:
\[
 M=-(\overline{S/\pi^d})^3.
\]
All the \(U_i\) have degrees in \(e\mathbb Z_{>0}\); set \(w=t^e\) and \(U_i(t)=V_i(w)\). For a coefficient of \(S/\pi^d\) to be a unit requires
\[
 v_3([x^k]\textstyle\sum_i (f_i(x)-c_i))+ks=1/3,
\]
so \(bk\equiv e/3\pmod e\). After cubing, the corresponding exponent in \(w\) is \(3k/e\equiv b^{-1}\pmod3\). Hence the nonzero polynomial
\[
 (V_1+V_2)^2+(V_1+V_3)^2+(V_2+V_3)^2
 -(V_1+V_2)(V_1+V_3)(V_2+V_3)
\]
is supported on **one nonzero congruence class of degrees modulo 3**, specifically \(b^{-1}\pmod3\). These constraints hold for all degrees and all rational 3-adic coefficients with the stated constant residues.

## 4. Implications and limitations

A counterexample to MO 446494, translated to constant term 4 modulo 9, must have a critical Newton slope strictly larger than 4/3 whose reduced denominator is divisible by 3; in particular a critical monomial has degree divisible by that denominator. It must also realize the prescribed nonzero Markov-defect support. This excludes every coefficient pattern with an integral critical slope, or with a critical slope of denominator prime to 3, without any degree cap.

Integer-valuedness further bounds each coefficient: if \(D\) is the degree bound and \(L_D(k)\) is the sum of the \(k\) largest valuations of the integers 1 through \(D\), then \(v_3(a_{ik})\ge-L_D(k)\). Indeed expand the integral binomial-basis representation using \(\binom{x}{m}=(-1)^{m-1}(x/m)\prod_{j=1}^{m-1}(1-x/j)\). Also \(\sum f_i-Px-Q\) is 3 times an integer-valued polynomial: values vanish modulo 3 by Frobenius, so all its finite-difference coefficients are divisible by 3. Thus for \(k\ge2\), \(v_3([x^k]\sum f_i)\ge1-L_D(k)\). These inequalities can be combined with the exact critical-slope equalities.

The defect support condition alone is insufficient to force all \(V_i\) to vanish: for example \(X=w,Y=-w,Z=0\) has defect \(2w^2\). Lifting such reductions to rational polynomial identities satisfying integer-valuedness is the remaining challenge. No complete answer or new record on the maximum degree is claimed. The all-degree Newton slope obstruction is a new candidate partial result; priority and independent review remain pending.
