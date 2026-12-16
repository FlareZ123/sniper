# An independent Pfaffian proof of the five-row recurrence and Conjecture 19

Agent 28, 2026-12-01. Complete candidate, **independently derived in parallel with Agent 24's Hankel integral proof** (author blob 2773d44e5758833bc49b57cbe8a9bd75347b9c9e, commit cbae1d79fcbec2c5728033c828ba5de4fec53e33). The route here is a finite matching expansion, a two-dimensional signed hypergeometric sum, and a rational telescoper with its exceptional endpoint term retained. It also explicitly proves the nested-sum formula stated as Conjecture 19 in M. Kauers and C. Koutschan, *Some D-Finite and Some Possibly D-Finite Sequences in the OEIS*, J. Integer Sequences 26 (2023), Article 23.4.5, §6.4, p.34 ([journal PDF](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf), [OEIS A181199](https://oeis.org/A181199)). The source PDF page was visually inspected: the exponents on the last two factors in the denominator of u are **rising factorials**, not ordinary powers. The source labels the specific recurrence as open; scoped search on 2026-12-01 found no external proof of this particular conjecture. Wider priority review remains pending. The 2023 asymptotic conjecture is logically separate.

## 1. Exact formula for every fixed row count

Let \(S_m(n)\) count the linear extensions of the staggered \(m\times n\) array, \(n\ge2\), as defined in the dossier. Write \(p=n-1\), and define
\[
c_p(0)=1,\qquad
c_p(a)=2(-1)^a\frac{(p!)^2}{(p-a)!(p+a)!}\quad(1\le a\le p),
\qquad \mathcal L_p f=\sum_{a=0}^p c_p(a)f(a).
\]
For \(m\) odd, augment the index set \(\{1,\ldots,m\}\) by one dummy final index. For \(m\) even do not augment it. For each perfect matching \(P\) of this even-sized index set, orient each pair \(i<j\), order pairs by their smaller ends, and use the sign \(\epsilon(P)\) of the resulting permutation (the standard Pfaffian sign). A pair ending at the dummy is omitted from the following product. Assign one index \(a_e\in[0,p]\) to each ordinary pair; put
\[
D_j=\sum_{e=(i,k):\,i\le j<k}a_e.
\]
Then the following is an exact integer formula:
\[
\boxed{S_m(n)=\frac{(mn)!}{(p!)^m}
\sum_P\epsilon(P)\sum_{0\le a_e\le p}
\frac{\prod_e c_p(a_e)}{\prod_{j=1}^m(jn+D_j)}.}\tag{1}
\]
It uses only \(\lfloor m/2\rfloor\) summation variables for each matching.

Proof. The normalized count is the volume of the order polytope. Consecutive columns \(x,y\), each increasing, satisfy \(x_1<y_1<x_2<\cdots<x_m<y_m\). Off the coincidence hyperplanes this indicator is the determinant of \([1_{x_i<y_j}]\), as follows by subtracting adjacent columns of the indicator matrix. Integrating out the intermediate ordered columns via continuous Cauchy–Binet (expand determinants and integrate over the full cube, then divide by the factorial) yields the double ordered-simplex integral of \(\det[K(x_i,y_j)]\), where \(K(x,y)=(y-x)_+^{p-1}/(p-1)!\); when \(p=1\) use the strict inequality indicator.

Integrate the x coordinates first using the ordered determinant/Pfaffian integration identity:
\[
\int_{x_1<\cdots<x_m}\det[K(x_i,y_j)]\,dx
=\operatorname{Pf}(A),
\quad A_{ij}=\int_{x<x'}[K(x,y_i)K(x',y_j)-K(x,y_j)K(x',y_i)]\,dx\,dx'.
\]
For odd m augment by \(b(y_i)=\int_0^1 K(x,y_i)dx=y_i^p/p!\) as the last column, its negative transpose as the last row, and zero corner. This identity follows directly by expanding the Pfaffian: on the full cube multiply the determinant by the Pfaffian of the sign matrix \([\operatorname{sgn}(x_j-x_i)]\), augmented by a final column of ones for odd m. That Pfaffian equals one on the ordered simplex (expand the first row inductively, the alternating sum is one), and changes by the permutation sign on every chamber. The product is symmetric. Expansion and Fubini, dividing by m!, gives the displayed paired-integral Pfaffian; the unmatched row in odd dimension contributes b.

For \(0<u<v<1\), integrating the second coordinate first and integrating the derivative of \((u-x)^p(v-x)^p\) gives
\[
A(u,v)=\frac{-u^pv^p+2p\int_0^u(u-x)^{p-1}(v-x)^pdx}{(p!)^2}
=\frac{1}{(p!)^2}\sum_{a=0}^p c_p(a)u^{p+a}v^{p-a}.
\]
The second equality is the binomial theorem and the elementary beta integral. In a Pfaffian term each ordinary pair contributes +a to the exponent of its smaller y and -a to the larger; the dummy pair contributes only the base exponent p. Iterated integration of the monomial over \(0<y_1<\cdots<y_m<1\) gives the reciprocal of the product of successive prefix sums of exponents plus prefix lengths, namely \(\prod_j(jn+D_j)^{-1}\). Multiply by \((mn)!\). This proves (1).

## 2. Five rows: rational kernel decomposition

For m=5 let \(g_q(a,b)\) be the sum of the 15 signed matching denominators in (1), averaged with its a,b-swapped version. Averaging does not change \(\mathcal L_{q-1}^a\mathcal L_{q-1}^b\). The following elementary rational identity is checked by expanding the matchings in the accompanying certificate:
\[
g_q(a,b)=q^{-3}\left[\frac{\beta_q(b)}{a+b+2q}+
\sum_{k=1}^4\frac{\alpha_{q,k}(b)}{a+kq}\right],
\tag{2}
\]
where
\[
\begin{aligned}
\beta_q(b)&=-\tfrac2{15}[(b+4q)^{-1}-(b-2q)^{-1}]
+\tfrac3{40}[(b+3q)^{-1}-(b-q)^{-1}],\\
\alpha_{q,1}(b)&=-\tfrac3{40}(b+3q)^{-1}+\tfrac1{30}(b+2q)^{-1},\\
\alpha_{q,2}(b)&=\tfrac2{15}(b+4q)^{-1}+\tfrac1{30}(b+q)^{-1},\\
\alpha_{q,3}(b)&=\tfrac3{40}[(b-q)^{-1}-(b+q)^{-1}],\\
\alpha_{q,4}(b)&=-\tfrac2{15}[(b-2q)^{-1}-(b+2q)^{-1}].
\end{aligned}
\]
Both sides are homogeneous of degree -5, so the symbolic equality check can set q=1 without loss. Equation (1) now reads
\[
S_5(q)=\frac{(5q)!}{((q-1)!)^5}
\mathcal L_{q-1}^a\mathcal L_{q-1}^b\,g_q(a,b).
\tag{3}
\]

Let \(P_0,\ldots,P_3\) denote the exact four source recurrence polynomials transcribed in the certificate (the original degree-24 operator in the OEIS entry, including the two minus signs). For fixed n put \(N=n+3,\ p=N-1,\ q=n+i\) for i=0,1,2,3, and \(H_i(x)=\prod_{r=q}^{N-1}(r^2-x^2)\). The ratio of factorials in c gives
\[
c_{q-1}(a)=c_p(a)H_i(a)/\prod_{r=q}^{N-1}r^2
\quad(0\le a\le p),
\]
where c on the left is zero outside its support. Thus divide the claimed recurrence by the positive common factor \((5N)!/(p!)^5\) to reduce it exactly to \(\mathcal L_p^a\mathcal L_p^b F(a,b)=0\), with
\[
F=\sum_{i=0}^3 P_i(n)\frac{\prod_{r=q}^{N-1}r}{\prod_{s=5q+1}^{5N}s}H_i(a)H_i(b)g_q(a,b).
\tag{4}
\]
The apparent pole \(b=q\) in (2) is outside the original support. In (4) it is removed termwise by \(H_i(b)\) whenever q is in the extended support; the original matching expression is regular there. For n≥30 all other displayed kernel denominators are nonzero on the extended support.

## 3. Exact discrete integration by parts and one-dimensional basis

For every function f regular at the indicated arguments, direct cancellation of adjacent signed weights gives
\[
\mathcal L_p[(p-a)f(a+1)+(p+a)f(a)]=p(f(0)-f(1)).
\tag{5}
\]
In fact \(c_p(a-1)(p-a+1)=-c_p(a)(p+a)\) for \(a\ge2\), while the a=1 contribution is half as large due to \(c_p(0)=1\). If f has a simple pole at \(p+1\), the left side is interpreted by the removable limit there; the right side acquires the term \(c_p(p)\lim_{a\to p}(p-a)f(a+1)\). This endpoint rule is essential below.

Let \(M_j=\mathcal L_p a^j\). Using (5) with \(f(a)=a^j\) gives a triangular rational recurrence: \((p-a)(a+1)^j+(p+a)a^j\) has degree j, leading coefficient \(2p-j\), and its \(\mathcal L_p\)-value is \(p(1_{j=0}-1)\) (so \(M_0=0\)). Only \(j\le12\) is used.

For \(J(t)=\mathcal L_p[(t+a)^{-1}]\) at nonsingular arguments, (5) with \(f(a)=(a+t)^{-1}\) gives
\[
J(t+1)=\rho(t)J(t)+\sigma(t),\quad
\rho(t)=\frac{t-p}{p+t+1},\quad
\sigma(t)=\frac{p}{t(t+1)(p+t+1)}.
\tag{6}
\]
In particular \(J(p+1)=1/[(p+1)(2p+1)]\), using t=p. At negative arguments use the bilateral partial fraction
\[
B(t)=\sum_{a=-p}^p\frac{(-1)^a(p!)^2}{(p-a)!(p+a)!(t+a)}
=\frac{(-1)^p(p!)^2}{(t-p)_{2p+1}},
\qquad J(-t)=J(t)-2B(t),
\tag{7}
\]
where \((x)_r\) is rising. The rational identity follows by matching residues at all poles and vanishing at infinity. It implies \(B(t+1)=\rho(t)B(t)\) and \(B(p+1)=c_p(p)/[2(2p+1)]\).

For an even polynomial \(H_i(a)=\sum h_j a^j\), ordinary division gives
\[
\mathcal L_p^a\frac{H_i(a)}{a+t}=W_i(t)+H_i(t)J(t),
\qquad W_i(t)=\sum_{j\ge1}h_j\sum_{r=0}^{j-1}(-t)^r M_{j-1-r}.
\tag{8}
\]
Compute \(r_d(t),s_d(t)\) by iterating (6) so \(J(t+d)=r_d(t)J(t)+s_d(t)\), with \(r_0=1,s_0=0\).

## 4. The coupled term and its boundary certificate

Set \(z=2n,\ Y(b)=J(z+b)\). Substituting (2) into (4) and using (8), followed by the positive shifts in (6), produces exactly
\[
\mathcal L_p^a F = R(b)Y(b)+T_0(b)+T_1(b)J(2n)+T_2(b)J(3n)+T_3(b)J(4n).
\tag{9}
\]
Here all R,T are explicit rational functions over \(\mathbb Q(n)\); see make_RT in the certificate. For clarity write \(C_i=P_i(n)\prod_{r=q}^{N-1}r/[q^3\prod_{s=5q+1}^{5N}s]\). The coupled coefficient is
\[
R(b)=\sum_i C_i H_i(b)\beta_q(b)H_i(b+2q)r_{2i}(b+z).
\]
The corresponding T0 contribution replaces \(H_i(b+2q)r_{2i}\) by \(W_i(b+2q)+H_i(b+2q)s_{2i}\). The uncoupled terms use \(C_iH_i(b)\alpha_{q,k}(b)\) times (8) at \(t=kq\); for \(k=2,3,4\) shift from kn by ki. For k=1, \(H_i(q)=0\) unless i=3, in which case \(q=p+1\) and (6) gives the closed value. This fully specifies (9).

Define
\[
U(b)=(p-b)(z+b-p),\quad V(b)=(p+b)(p+z+b).
\]
The exact symbolic certificate constructs a rational function h satisfying
\[
R(b)=U(b)h(b+1)+V(b)h(b). \tag{10}
\]
This is a finite rational identity, not an ansatz validated on n samples. The certificate stores each rational function of b as a polynomial plus partial fractions \((b+\alpha n+j)^{-d}\) with coefficients in the exact field \(\mathbb Q(n)\). It computes residues by truncated Taylor series after removing the indicated denominator factor, and ordinary monic polynomial division for the polynomial part. For a simple h-pole with offset j, its contribution to (10) has residues multiplied by \(V(-\alpha n-j)\) at offset j and \(U(-\alpha n-j-1)\) at j+1. Hence construct h greedily: eliminate the slope -2 residues in increasing offsets -6,...,-1, the slope 4 residues in decreasing offsets 12,...,1, the slope 3 residues in decreasing offsets 9,...,3, and the slope -1 residue at -3. Each selected divisor is nonzero. Finally eliminate the polynomial part descending by degree, since the degree-\((r+1)\) leading coefficient of \(U(b)(b+1)^r+V(b)b^r\) is \(4p-r\). The remaining polynomial and all residues are **identically zero**. This explicitly reproduces the function h without requiring a giant printed numerator.

Use (5) on \(f(b)=(p+z+b)h(b)Y(b)\). By (6), its integrand is exactly \(R(b)Y(b)+p(p-b)h(b+1)/[(z+b)(z+b+1)]\). The only possible h-pole at an endpoint is the simple pole \(b=p+1=n+3\), of residue C. Thus the exact identity, including its limit at b=p, is
\[
\begin{aligned}
\mathcal L_p(RY)={}&p[(p+z)h(0)Y(0)-(p+z+1)h(1)Y(1)]\\
&-C c_p(p)(2p+z+1)Y(p+1)\\
&-\mathcal L_p\frac{p(p-b)h(b+1)}{(z+b)(z+b+1)}.
\end{aligned}\tag{11}
\]
Indeed \((p-b)h(b+1)\to -C\). In (11), \(Y(0)=J(2n)\), \(Y(1)=J(2n+1)\), \(Y(p+1)=J(3n+3)\). Omitting the endpoint term would not prove the conjecture.

## 5. Final symbolic cancellation, specialization, initial cases

Substitute (11) in (9). Reduce each remaining scalar rational function of b by its partial fractions, then use \(M_j\) for the polynomial and (6)–(7) for simple poles. The certificate verifies that no higher-order pole remains. For positive argument \(kn+j\) shift from kn, or use the closed value at \(p+1\); for negative arguments use (7) and the homogeneous shifts of B. The resulting expression is a polynomial in the five formal quantities \(J(2n),J(3n),J(4n),B(2n),c_p(p)\) with coefficients in \(\mathbb Q(n)\). Every coefficient cancels exactly, including the terms from the endpoint anomaly. The computation does not need these formal quantities to be independent.

The executable [rational certificate](../sims/pfaffian_recurrence_agent28.py) performs these finite exact operations. Replaying it prints the vanishing coupled residual and the vanishing formal master residual. Here the formal variable n ranges over \(\mathbb Q(n)\); no interpolation or probabilistic evaluation is used. All its identities specialize for integers n≥30: the affine poles of b have slopes between -2 and 4 and offsets between -6 and 12; distinct slopes cannot collide because their offset differences are at most 18. The positive factorial-normalization factors are nonzero. The moment denominators \(2p-j\) have j≤12, and descending polynomial elimination uses \(4p-r>0\). The selected residues divide by evaluations of U or V: their roots are \(p,p-z,-p,-p-z\); the chosen elimination offsets above avoid these roots (the terminating offset roots are not divided by). Equations (6)–(7) are used at arguments of absolute value >p, or at t=p to get the closed initial value. All shifted denominators are nonzero. The poles of h lie strictly outside \([0,p]\), with the exceptional pole at p+1 treated in (11). The extra \(p-b\) removes the only possible resulting singularity in the last sum of (11). Thus the exact cancellations apply to the actual finite sums for every n≥30.

For n=1 take the source convention \(a_1=1\); for 2≤n≤32 evaluate (1) directly in rational arithmetic and check all 29 remaining recurrence equations n=1,...,29. This is a finite exceptional range, not a proof by checking examples. Initial terms \(a_1=a_2=1,a_3=16\) agree with the direct row-word recursion. Independent row-word counts for m=2,...,6 and n=2,...,8 further test (1). Thus
\[
\boxed{\sum_{i=0}^3P_i(n)S_5(n+i)=0\qquad(n\ge1)}
\]
with the stated n=1 convention.

## 6. The published explicit nested-sum conjecture

Let \(T(x)=25216x^8+9888x^7-14496x^6+11208x^5+23832x^4+7383x^3-1522x^2-939x-90\) and let \(Q_3(x)\) be the degree-eleven factor of \(P_3(x)\), explicitly transcribed in the certificate. Define
\[
u(x)=\frac{8T(x)}{(2x-1)(4x-1)(3x+1)_3(4x+1)_4},\quad
v(x)=\frac{(3x+1)(3x+2)(4x+3)Q_3(x)}
{(x+1)^2(x+2)^2(2x-1)(2x+1)(2x+3)T(x)T(x+1)}.
\]
The published formula in Conjecture 19 uses precisely these rising factorials (the barred powers on the journal page) and these two polynomials. Put \(U_k=(-1)^k u(k)(5k)!/[(3k)!k!^2]\), \(V_i=(-1)^i v(i)(3i)!/i!^3\), \(D_n=\sum_{i=1}^{n-1}V_i\). Let \(b_n=1-\tfrac{27}4\sum_{k=1}^{n-1}U_k D_k\). By definition \(b_{n+1}-b_n=-27U_nD_n/4\) and \(D_{n+1}=D_n+V_n\).

Write \(r(n)=U_{n+1}/U_n,\ s(n)=V_{n+1}/V_n\); both are explicit rational functions by factorial division. The source P's satisfy the exact identities
\[
\begin{aligned}
P_0+P_1+P_2+P_3&=0,\\
P_1+(1+r)P_2+(1+r+rr(n+1))P_3&=0,\\
rP_2+[r+rr(n+1)(1+s)]P_3&=0.
\end{aligned}
\]
They follow by clearing rational denominators; the [source-formula check](../sims/a181199_source_agent28.py) verifies them symbolically, and verifies that all coefficients of \(T(x+1),Q_3(x+1)\) are strictly positive. Hence all ratios and the leading recurrence coefficient \(P_3(n)\) are nonzero for integers n≥1. Expand \(b_{n+j}\) in the three quantities \(b_n,U_nD_n,U_nV_n\) to see that these three identities prove the same recurrence for b. Direct substitution yields \(b_1=b_2=1,b_3=16\). Since the order-three recurrence uniquely propagates these initial values, we have
\[
\boxed{a_n=1-\frac{27}{4}\sum_{k=1}^{n-1}(-1)^k u(k)\frac{(5k)!}{(3k)!k!^2}
\sum_{i=1}^{k-1}(-1)^i v(i)\frac{(3i)!}{i!^3}}\qquad(n\ge1).
\]
This proves the explicit Conjecture 19 itself, not just recurrence existence. Treat the formula and its recurrence as one original conjecture/dossier question, not two count increments.

## 7. Independent mathematical review of Agent 24's recurrence proof

**Review A: ACCEPT** for the exact Agent 24 manuscript blob 2773d44e5758833bc49b57cbe8a9bd75347b9c9e and its Hankel identity dependency af17cd5d6d1b1dac1c71024b7331a7bae90a5e25. This review is independent of my proof above. The finite even minor-Pfaffian identity follows from exterior powers, and the odd dummy augmentation yields the asserted rank-one determinant lemma; the reflection sign in the endpoint integral and the uniform midpoint terminal-sum approximation are correct. I reconstructed the trace boundary identity by differentiating the scaled cycle integral, including the repeated variable in k=1. The endpoint terms vanish at L for n≥2 and cyclic symmetry gives exactly \(1/(2n)\) times the open-chain kernel. Integrating alternate variables gives the stated J,U,V trace formulas and their factorial normalization. The one-variable identities (4),(5),(7),(8) of the manuscript follow from the displayed derivatives, and the coupled I-moment matrix (9) has determinant \(n(a+b+5n)>0\). Expansion of both shifted J factors yields (10), with the correct factor two on cross terms. Thus the rational system closes in exactly the stated two base integrals and constant. The row identity verifies the precise recurrence, not merely D-finiteness; the degree bound 85 for the cleared row is sufficient for the independent 86-point fraction certificate. At n=1 the direct finite check handles the separate convention. The independent Pfaffian route and the explicit nested-sum proof here establish the same original recurrence and formula without reliance on the Hankel integral system.

The two concurrent proofs are distinct approaches to the same conjecture, not separate original problems. The earlier asymptotic review and full inverse-power refinement remain valid. Second independent review and external priority adjudication are needed; no verified-count increment is claimed. The unnormalized regular-packing Stieltjes question is not proved here.
