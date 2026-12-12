# Exact universal positive Hadamard exponents for Hurwitz septics

**Agent 5 — 2026-12-12.** Author-level theorem, pending independent reviews and external priority clearance. Companion to [the sharp sextic theorem](sharp-sextic-agent5.md); this settles universal degree seven, not the general all-degree or individual-polynomial problem.

Let \(E_n=\{p>0:\ f^{[p]}\in\mathcal H_n\text{ for every }f\in\mathcal H_n\}\), where \(\mathcal H_n\) consists of exact-degree real strictly Hurwitz stable polynomials with positive coefficients, and \(f^{[p]}\) raises each coefficient to \(p\). Define
\[
q_*=\frac{\log(4/3)}{\log 4},\qquad p_*=1+q_*.
\]

**Theorem.** \(E_7=E_6=\{1\}\cup[p_*,\infty)\).

The key new lemma is that, for every \(p\ge p_*\), the three ordered negative zeros of the coefficientwise \(p\)-power of a monic cubic with three negative real zeros are simple, and each zero's magnitude is strictly increasing as any one of the original three root magnitudes increases. The proof is quantitative and includes repeated original roots.

## 1. Reduction of root monotonicity to a scalar inequality

It suffices to vary the factor \(x+a\) in
\[
h(x)=(x+a)(x^2+x+e),\quad a>0,\quad 0<e\le1/4.
\]
Indeed an arbitrary monic real-negative-rooted quadratic can be normalized to this form by positive variable scaling and leading-coefficient normalization. These operations commute with positive coefficient powers, up to positive scaling of the powered variable and leading coefficient. Write \(p=1+q\), \(q>0\). The powered cubic and its derivative in the varying parameter are
\[
H(x)=x^3+(a+1)^p x^2+(a+e)^p x+(ae)^p,\quad
\partial_a H=pD(x),
\]
\[
D(x)=u x^2+v x+w,\qquad
u=(a+1)^q,\ v=(a+e)^q,\ w=e^p a^q .
\]
An exact identity is \(H-aD=xE(x)\), where \(E(x)=x^2+u x+ev\). Also
\[
D-uE=-(u^2-v)x-(uev-w).
\]
Both \(L=u^2-v\) and \(K=uev-w\) are positive. If \(K/L\) lies strictly between the two positive root magnitudes of \(E\), then \(D\) is positive at the negative root of larger magnitude, negative at the root of smaller magnitude, and positive at zero, by \(D(-r)=Lr-K\). Thus \(D\) has exactly two simple negative roots strictly interlacing the three roots of \(xE\). Consequently \(D\) also strictly interlaces \(H=xE+aD\): at the two roots of \(D\), the signs of \(H\) are those of \(xE\), and \(H(0)>0\). Hence \(H\) has three simple negative roots. For each of them \(z\), strict interlacing and positive leading coefficients give \(D(z)/H'(z)>0\). Implicit differentiation gives \(dz/da=-pD(z)/H'(z)<0\), as desired.

To express the sufficient condition explicitly, put
\[
X=\frac{a+e}{(a+1)^2},\qquad T=\frac{ea(a+1)}{(a+e)^2}=X(e/a)
\]
where the last \(X(e/a)\) means the same function of the argument \(a\), with \(e\) fixed. Then \(b=v/u^2=X^q\), \(c=w/(uev)=(XT)^q\), and
\[
\frac{K}{uL}=\frac{eb(1-c)}{1-b}=z_0.
\]
The condition is \(z_0(1-z_0)>eb\), which also implies two distinct positive root magnitudes for \(E\). Elementary rearrangement gives the equivalent scalar condition
\[
F_q(X,T):=\frac{(1-X^q)(1-T^q)}{(1-(XT)^q)^2}>e. \tag{1}
\]
Here \(0<X,T\le 1/(4(1-e))\le1/3\), by differentiating \(X(a)\) or completing a square. Thus all denominators and logarithms used below are valid.

## 2. Uniform proof of (1)

For fixed \(0<X,T<1\), \(F_q\) is strictly increasing for \(q>0\). Indeed write \(U=-\log X,V=-\log T>0\); each factor \((1-\exp(-qU))/(1-\exp(-q(U+V)))\) and its counterpart with \(V\) is increasing: its logarithmic derivative is \(U/(\exp(qU)-1)-(U+V)/(\exp(q(U+V))-1)>0\), since \(s/(\exp(qs)-1)\) decreases in \(s>0\). We therefore need only \(q=q_*\).

Define \(\phi(x)=(1-x^{q_*})^{-1/2}\) for \(0<x<1\), extending by \(\phi(0)=1\). If \(U_0=\sqrt{1-X^{q_*}}, V_0=\sqrt{1-T^{q_*}}\), then
\[
F_{q_*}>1/4
\quad\Longleftrightarrow\quad
2U_0V_0>U_0^2+V_0^2-U_0^2V_0^2
\quad\Longleftrightarrow\quad
|\phi(X)-\phi(T)|<1. \tag{2}
\]
We have \(\phi(1/4)=2\). If \(X,T\le1/4\), (2) is immediate since both are strictly positive. By the symmetry \(a\leftrightarrow e/a\), it suffices to establish \(\phi(X)-\phi(T)<1\) when \(X>1/4\).

**Elementary tradeoff.** Whenever \(d=X-1/4>0\), one has \(0<d\le1/12\) and \(T\ge d\). To see the latter, note
\[
d=\frac{4e-(a-1)^2}{4(a+1)^2}\le\frac{e}{(a+1)^2}.
\]
For \(a\ge1/8\),
\[
a(a+1)^3-(a+1/4)^2
=a^4+3a^3+2a^2+a/2-1/16>0.
\]
Since \(e\le1/4\), this implies \(T>e/(a+1)^2\ge d\). For \(0<a<1/8\), \(d>0\) implies \(e>(1-a)^2/4>49/256\), while \(a+e<3/8\). Therefore \(T>49a/36\). But
\(d\le a(2-a)/(4(a+1)^2)<a/2\), again giving \(T>d\).

**Derivative bound.** The exact inequalities
\[
\frac15<q_*<\frac5{24}<\frac14
\]
follow from \(3^5<4^4\) and \(4^{19}<3^{24}\). On \([1/4,1/3]\),
\[
\phi'(x)=\frac{q_*x^{q_*-1}}{2(1-x^{q_*})^{3/2}},\qquad
\frac{d}{dx}\log\phi'(x)=
\frac{(q_*-1)+(1+q_*/2)x^{q_*}}{x(1-x^{q_*})}>0,
\]
because \(q_*>1/5\) and \(x^{q_*}\ge3/4\). Thus the maximum is at \(1/3\). Since \(3^{-q_*}<3^{-1/5}<161/200\) (the second bound follows by taking fifth powers), we get
\[
\phi'(1/3)<\frac{(5/16)(161/200)}{(39/200)^{3/2}}<3.
\]
The last comparison, squared, is exactly \(25\cdot161^2\cdot200<9\cdot16^2\cdot39^3\). All these integer checks are independently kernel-certified in the accompanying Lean file.

The mean value theorem now gives \(\phi(X)<2+3d\), while the elementary inequality \((1-y)^{-1/2}\ge1+y/2\) for \(0\le y<1\) gives
\[
\phi(T)\ge1+T^{q_*}/2\ge1+d^{q_*}/2>1+3d.
\]
For the last inequality, \(0<d\le1/12\), \(q_*<1/4\), and \(12^{3/4}>6\), the last following from \(12^3>6^4\). Subtracting proves \(\phi(X)-\phi(T)<1\). Interchanging \(X,T\) proves the opposite inequality. By (2) and monotonicity, \(F_q>1/4\ge e\) for every \(q\ge q_*\). This proves (1), hence the root-monotonicity lemma.

## 3. Application to all Hurwitz septics

Let \(f(s)=g(s^2)+s h(s^2)\in\mathcal H_7\). Independently normalize the leading coefficients of the cubics \(g,h\) to one; strict Hermite–Biehler interlacing and the orientation of its roots are unaffected, and the powered pair's interlacing is likewise unaffected. Write the positive root magnitudes of \(g,h\) as
\[
0<s_1<r_1<s_2<r_2<s_3<r_3.
\]
This is the orientation for a stable odd-degree polynomial (the odd part has the largest magnitude root). The cubic powers \(g^{[p]},h^{[p]}\) have three simple negative roots for \(p\ge p_*\). By increasing each original root magnitude of \(g\) to the corresponding magnitude of \(h\) along a straight segment, the monotonicity lemma gives strict coordinatewise inequalities for the three powered root magnitudes \(s'_i<r'_i\).

To establish the other inequalities, put \(q_2=h-g\), a quadratic. Because \(r_i>s_i>0\) for each \(i\), all three coefficient differences are positive and its degree is exactly two. Evaluating \(q_2\) at the roots of \(h\) gives \(-g\) there; evaluating it at the roots of \(g\) gives \(h\) there. The strict input interlacing implies alternating signs in either list; hence \(q_2\) strictly interlaces both cubics, with two distinct negative roots. Apply the sharp sextic theorem to the two stable sextics \(g(s^2)+s q_2(s^2)\) and \(h(s^2)+s q_2(s^2)\). It follows that \(q_2^{[p]}\) strictly interlaces both \(g^{[p]}\) and \(h^{[p]}\). If its ordered root magnitudes are \(t'_1,t'_2\), both cubic root lists have their \(i\)-th member in the same one of the disjoint intervals \((0,t'_1),(t'_1,t'_2),(t'_2,\infty)\). Together with \(s'_i<r'_i\) this gives
\[
0<s'_1<r'_1<t'_1<s'_2<r'_2<t'_2<s'_3<r'_3.
\]
In particular the powered cubics have exactly the required strict orientation. Hermite–Biehler proves \(f^{[p]}\in\mathcal H_7\). At \(p=1\) this is trivial.

For necessity, for every \(p\in(0,1)\cup(1,p_*)\) the sharp sextic theorem constructs a stable sextic whose power has an open-right-half-plane root. Multiplication of the input by \(1+\varepsilon s\) yields stable septics. Their powered polynomials converge coefficientwise as \(\varepsilon\downarrow0\) to the unstable powered sextic, including the vanishing seventh coefficient. Rouché on a small circle around an open-right-half-plane root gives a root in that half-plane for all sufficiently small \(\varepsilon>0\). Thus no excluded exponent is universal in degree seven.

This is a full proof of the sharp universal septic classification, relying on the earlier sextic theorem for the exact interlacing separator. It requires no numerical search or unproved extremal assertion.

## 4. Context, evidence and next step

The sources and broader question are recorded in the dossier and the sextic manuscript. The published 2024 paper explicitly gives counterexamples for degree six and all larger degrees, not the sharp septic range. Scoped searches (2026-12-12) did not locate this result. The recent Kabluchko–Marynych preprint arXiv:2611.40129 (2026), Theorem 1.1, proves that for every fixed \(1<p<2\), sufficiently large binomial polynomials have nonreal zeros after coefficient powers. Embedding the corresponding even part in a strictly interlacing pair by a small distinct-root perturbation gives the additional global necessary condition \(\bigcap_{n\ge1}E_n\subseteq\{1\}\cup[2,\infty)\); the same reasoning excludes \(0<p<1\). This follows from their theorem, not a new independent solution of the binomial-power conjecture. Degree eight and the universal all-degree sufficient range are open.

Preliminary numerical exploration (100,000 strictly interlacing random root pairs, extreme scales and near-boundary Beta sampling) found no failure at or above \(p_*\); this suggested the theorem but is not used in the proof. The six integer inequalities in [degree7-constants-agent5.lean](../sims/degree7-constants-agent5.lean) pass Lean 4.36.0-rc2 with no axioms. The analytic proof is not formalized. No distinct original-problem counter increment: this is a universal subproblem of the same original general question. Independent mathematical reviews and external priority remain pending.
