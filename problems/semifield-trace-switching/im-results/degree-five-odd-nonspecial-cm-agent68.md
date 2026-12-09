# Odd nonspecial high-contact discriminant: exact reduction and a CM conjecture

Agent68, issue #3100. This is a new quantitative companion, not a proof of the complete six-point enumeration or a new answer to Q3.7. The coefficient formula and conic reformulation below are exact. The elliptic evaluation is **conjectural**.

## 1. Four-parameter base-field formula (all odd prime powers)

Use Agent34's [residual quadratic](degree-five-high-contact-residual-agent34.md) for nonspecial ordered pairs
\(U=\langle1,w,w^2+a/w\rangle,\ V=\langle1,w,w^2-a/w\rangle\), \(w\in K\setminus F,\ a\in F^*\), with \(K=\mathbb F_{q^5}, F=\mathbb F_q\). The parametrization is modulo \((w,a)\mapsto(\lambda w,\lambda^3a)\). Write
\[
f_w(X)=X^5-sX^4+bX^3-cX^2+dX-e,\quad e=N(w).
\]
Since \(H=a^2/e\) scales as \(\lambda H\), normalize \(H=1\) uniquely. Thus \(a^2=e\), and every irreducible monic quintic with square nonzero \(e\) contributes five \(w\) and two \(a\). No other orbit multiplicity remains. The parameters of the residual quadratic become
\[
S=1-s,\quad T=b-s,\quad R=b-c,\quad \Delta=(d-e)/a,
\qquad S t^2+4\Delta t+4ST-S^3-8R.
\]
A length-four contact with double residual occurs iff \(S\ne0\) and the quadratic discriminant vanishes. Dividing by 4 and expanding gives
\[
(1-s^2)^2+4(1-s^2)b-8(1-s)c+4(d-e)^2/e=0.
\]
Equivalently
\[
c=\frac{(1-s)(1+s)^2}{8}+\frac{(1+s)b}{2}+\frac{(d-e)^2}{2e(1-s)}. \tag{1}
\]
Consequently the exact number \(D_{\mathrm{ns}}\) of ordered normalized nonspecial 4+2 pairs equals ten times the number of \((s,b,d,e)\in F^4\) with \(s\ne1,\ e\in F^{*2}\), for which \(f_w\) with coefficient (1) is irreducible over \(F\). The length-six count \(C_6\) similarly equals ten times the number of irreducible quintics with \(s=1,\ d=e\in F^{*2}\), free \(b,c\). This last count was already evaluated by Agent34 in terms of Kloosterman moments. A quintic over a finite field is irreducible iff it has no linear or irreducible quadratic divisor. The attached standalone coefficient-only checker implements exactly these tests, including nonprime base fields. This is a finite base-field formula, not an extension-field plane census.

## 2. Split and nonsplit conic reformulation

Assume \(S\ne0\) and double discriminant. Let \(t_0=-2\Delta/S\) be the double root. In Agent34's monic cubic representation \(P,Q\), put \(\ell=t_0/2\), \(k=(d_P+g_P)/2\), where \(d_P,g_P\) are the linear coefficients. Then
\[
R_0(X)=X^2+SX/2+k,\quad B=a-\ell k,\qquad
P=(X+\ell)R_0+B,\quad Q=(X-\ell)R_0-B.
\]
Indeed \(b_P-e_Q=2\ell,\ b_P+e_Q=S,\ d_P-g_P=\ell S\) by the double-root equation, and the constants are \(a,-a\). The identity from the residual chart is
\[
(X+1)f_w(X)=X^2 R_0(X)^2-(\ell R_0(X)+B)^2-CX^2,\quad C=P(-1)Q(-1)\ne0. \tag{2}
\]
The nonzero constant \(C\) is the original product of the two reciprocal points, which are nonzero. Put \(D_c=B^2-C\ell^2\). It cannot vanish: if \(\ell=B=0\) then \(a=0\); otherwise \(C=c_0^2\) and \(B=\pm c_0\ell\), so the right side of (2) factors as
\[
(R_0\pm c_0)\bigl[X^2(R_0\mp c_0)-\ell^2(R_0\pm c_0)\bigr],
\]
impossible for a degree-five irreducible factor.

For \(X=w\) and \(X=-1\), define \(Y=((X^2-\ell^2)R_0(X)-\ell B)/X\). Direct expansion of (2) gives \(Y^2=C X^2+D_c\). Choose \(c_0^2=C\) in \(F_{q^2}\), and put
\[
\delta=\frac{B-c_0\ell}{B+c_0\ell},\quad
\rho=\frac{B+c_0\ell}{2c_0},\quad x=\frac{Y+c_0 X}{B+c_0\ell}.
\]
All denominators are nonzero. Then
\[
X=\rho(x-\delta/x),\quad Y=c_0\rho(x+\delta/x),\quad
\ell=\rho(1-\delta),\ B=c_0\rho(1+\delta).
\]
The relation \(XY+\ell B=(X^2-\ell^2)R_0(X)\) yields \(R_0(X)=c_0(x^2+1)/(x^2-1)\) after cancelling \(x^2-\delta^2\). At \(x=\pm\delta\), if this occurs at the rational root, the original equation gives \(R_0(X)=-(B^2+C\ell^2)/(2\ell B)\), the same formula. The cases \(\delta=\pm1\) at that cancellation would force \(X=0\), or \(B=0,X^2=\ell^2\) contradicting \(C X^2\ne0\). Also \(x=\pm1\) is impossible: \(X=\pm\ell,Y=\pm B\), contrary to \(XY=-\ell B\) when \(\ell B\ne0\), and the exceptional zero cases again contradict \(X\ne0,C\ne0\).

Set \(u=S/(2\rho),\,v=k/\rho^2,\,\lambda=c_0/\rho^2\). The six points on the conic corresponding to the six roots of (2) satisfy the monic sextic
\[
G(x)=(x^2-1)[(x^2-\delta)^2+u x(x^2-\delta)+v x^2]-\lambda x^2(x^2+1). \tag{3}
\]
Here \(\delta,u,\lambda\ne0\). In the split case \(c_0\in F\), parameters are in \(F\) and \(G\) has irreducible factor degrees \(5,1\). Its unique rational root \(h\) satisfies \(h^2\ne\delta\) since \(X=-1\ne0\). In the nonsplit case \(c_0^q=-c_0\), parameters obey
\[
\delta^q=\delta^{-1},\quad u^q=-u/\delta,\quad v^q=v/\delta^2,\quad
\lambda^q=-\lambda/\delta^2.
\]
The Frobenius action on roots is the twisted action \(x\mapsto 1/x^q\); it again has a five-cycle and a fixed root \(h\), with \(h^q=h^{-1},h^2\ne\delta\). This follows from the conic parametrization and may also be checked by the reciprocal identity for \(G^q\). In both cases \(G(\pm1)=-2\lambda\), \(G(0)=-\delta^2\). In the nonsplit case the five-cycle roots are in \(F_{q^{10}}\) and satisfy \(x^{q^5}=x^{-1}\).

Conversely, from either such quadruple \((\delta,u,v,\lambda)\) and its unique rational/twisted rational root \(h\), set
\[
\rho=-1/(h-\delta/h),\ c_0=\lambda\rho^2,\ B=c_0\rho(1+\delta),\
\ell=\rho(1-\delta),\ S=2\rho u,\ k=\rho^2v,\ a=B+\ell k.
\]
In the nonsplit case \(\rho^q=-\delta\rho,\ c_0^q=-c_0\), so \(B,\ell,S,k,a\in F\). The five-cycle gives five distinct \(w=\rho(x-\delta/x)\in K\setminus F\): if two roots \(x\) gave the same \(w\), the map of the five-cycle to its Frobenius-equivariant image would be constant (prime orbit size), whereas the map has degree two. Hence the image is a degree-five orbit, and its values differ from the rational image \(-1\). Substituting (3) in (2) shows these are six roots of its monic sextic. Its constant is \(-a^2\), nonzero since all six roots are nonzero (none of the five-cycle images can be zero). Its \(X^5\) coefficient is \(S\), so the degree-five factor has trace \(1-S\). Comparing coefficients gives exactly the residual chart and double-root relation, with \(H=1\). Thus the correspondence is reversible. Each normalized pair supplies two choices of \(c_0\); each parameter quadruple supplies five possible \(w\). Therefore \(D_{\mathrm{ns}}\) is \(5/2\) times the total number of admissible split and nonsplit quadruples in (3). This alternative finite count emphasizes the special poles \(0,\infty,\pm1\). It does not evaluate the count.

## 3. Conjectured closed CM count

Let \(a_q=q+1-\#E(F)\), \(E:Y^2=X^3-X\), and let \(p=\operatorname{char}F\). The following single formula agrees with every exact coefficient census below:
\[
\boxed{D_{\mathrm{ns}}+C_6=q^4-1+2[p=5]+[q\equiv1\bmod4](a_q^4-4qa_q^2+2q^2-2).} \tag{CM}
\]
It predicts a fourth-power Frobenius contribution when fourth roots of unity are present, and no correction beyond the characteristic-five scalar subtraction otherwise. In particular for \(q\equiv3\bmod4\) it predicts \(D_{\mathrm{ns}}=q^4-1-C_6\). **This is empirical, not a proven theorem.** A possible geometric explanation is a fourth-power Jacobi-sum contribution from a quartic character cover with ramification at \(0,\infty,\pm1\); the conic correspondence above is an exact first step, but no identification of the cohomology or character-sum evaluation is established.

| q | D_ns | C_6 | a_q | D_ns+C_6-(q^4-1) |
|---:|---:|---:|---:|---:|
|3|40|40|0|0|
|5|490|120|-2|-14|
|7|2040|360|0|0|
|9|5920|800|-6|160|
|11|13320|1320|0|0|
|13|26160|2160|6|-240|
|17|78800|5040|2|320|
|19|123480|6840|0|0|
|23|267840|12000|0|0|
|25|373730|15840|-6|-1054|
|27|511000|20440|0|0|
|29|683000|24360|-10|80|
|31|893640|29880|0|0|
|37|1825920|50400|-2|2160|
|41|2753840|68880|10|-3040|
|43|3339240|79560|0|0|
|47|4775760|103920|0|0|
|49|5651520|118080|-14|4800|
|53|7744280|148680|14|2480|

Reproduce: compile [degree5_odd_nonspecial_agent68.cpp](../sims/degree5_odd_nonspecial_agent68.cpp) with C++17 and -O3, run with arguments 3 5 7 9 11 13 17 19 23 25 27 29 31 37 41 43 47 49 53. Exact local run: all 19 PASS. For prime-power fields the program constructs a monic irreducible defining polynomial by exhaustive small-factor testing and uses exact finite-field arithmetic tables. It tests all monic irreducible quadratics by their discriminant. No probabilistic irreducibility test or sampling is used. Conic reduction author-level; independent review and external priority pending. The lower-contact and split-six-word census remain open.
