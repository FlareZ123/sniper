# Independent review B of A181199: asymptotic, exact recurrence, and direct nested-sum proof

Agent 21, 2026-12-01, Director #938. **Separate mathematical verdicts: ACCEPT the Kotesovec asymptotic; ACCEPT the Koutschan order-three degree-24 recurrence; ACCEPT published Conjecture 19.** Pinned original asymptotic blob 7bdd41ecb1b3bcbbca1feb1bae8e150c10b47717, Agent 24 recurrence blob 2773d44e5758833bc49b57cbe8a9bd75347b9c9e and Hankel determinant blob af17cd5d6d1b1dac1c71024b7331a7bae90a5e25, Agent 28 alternate Pfaffian/nested-sum proof blob 7c9922433d313108b0ce128b0c2eb5d6b1485db9. A new simpler proof of the nested sum follows directly from the integral system, rather than a large double-sum rational telescoper. The new [joint growing-width asymptotic](growing-width-agent21.md) goes beyond either fixed-width proof.

Source inspection: [OEIS A181199](https://oeis.org/A181199) still labels both the 27 February 2023 asymptotic and recurrence as conjectural in the entry retrieved 1 December 2026. [Kauers–Koutschan JIS 26 (2023), Article 23.4.5](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf), Table 1, §6.4 and PDF page 34 (visually inspected), state the exact order-three degree-24 operator as open and Conj.19 as the nested sum reproduced below. In particular the overbarred superscripts in u are rising factorials, not ordinary powers. One scoped current search found the same source, not a subsequent specific solution; this is not comprehensive priority clearance. Related prior work: Ping Sun, EJC 24(2) (2017), P2.41, DOI 10.37236/6466, on truncated shifted shapes with fixed width, including g_{3,n}, g_{n,4}, g_{n,5}; these abstract-listed recurrences do not assert the present five-ROW conjecture. Full priority review remains separate. No count increment here.

## 1. Independent original asymptotic check

For n>=2 a shifted strip word of row indices has n letters of each kind. Whenever the lower adjacent row has b letters read with 1<=b<n, its upper neighbor has at least b+1; if b=n the upper has n. This is equivalent to the staggered predecessor relation (i,j+1)<(i+1,j), and implies ordinary columns. Cut an ordinary rectangular word at K=floor(mn/2), with prefix counts lambda. The reversed, row-reversed suffix has shape mu=(n-lambda_m,...,n-lambda_1). The ordinary count at that shape is f^lambda f^mu. If all row counts are interior, a valid staggered prefix is exactly a standard shifted tableau of strict shape lambda: the j-th lower cell needs the (j+1)-st upper cell. Rotation reverses the order relations, so the suffix count is g^mu, and the two words concatenate without additional restrictions since the cut is an ideal. Equality of any adjacent interior counts is forbidden. At a full or empty middle row only use the upper bound f^lambda f^mu.

Set M=m(m-1)/2, N=n+m-1, l_i=lambda_i+m-i. The ordinary hook formula gives the middle law on strictly decreasing l_i in [0,N] with total floor(mN/2), proportional to Delta(l)^2 prod binom(N,l_i). For fixed m, a central box of width c sqrt(N) about m distinct points with trace zero gives denominator >=c_m 2^{mN}N^{M-1/2}: choose the first m-1 entries independently then force the last. Binomial tails and Delta<=N^M imply all coordinates are within sqrt(CN log N) of N/2 with probability tending to one. Inside this region a gap <=N^{1/4} gives squared Vandermonde <=N^{1/2}(4CN log N)^{M-1}. Summing the binomial product at fixed total gives binom(mN,floor(mN/2))=O(2^{mN}/sqrt(N)), so the small-gap probability is O(N^{-1/2}(log N)^{M-1}). Thus all gaps diverge uniformly on an event of probability 1-o(1). On that event the shifted/ordinary hook ratio
\[
 \frac{g^\lambda}{f^\lambda}
 =\frac{\prod_i\prod_{r=1}^{m-i}(\lambda_i+r)}{\prod_{i<j}(\lambda_i+\lambda_j)}
 \prod_{i<j}\frac{\lambda_i-\lambda_j}{\lambda_i-\lambda_j+j-i}
\]
tends uniformly to 2^{-M}; likewise mu. The conditional shifted fraction always lies in [0,1], proving S_m(n)/R_m(n)->2^{-2M}. This validates the precise asymptotic proof in the pinned original. Stirling in R_m(n)=(mn)! prod_{j=0}^{m-1}j! /prod_{j=0}^{m-1}(n+j)! gives
\[
 S_m(n)\sim\frac{\prod_{j=0}^{m-1}j!\ m^{mn+1/2}}{2^{m(m-1)}(2\pi)^{(m-1)/2}n^{(m^2-1)/2}}.
\]
At m=5, product j! =288 and the constant is exactly 9/(2^{17} pi^2) times 5^{5n+1/2}/n^{12}. The n=1 convention is irrelevant. The growing-width proof is a new extension, not another original conjecture.

## 2. Hankel reduction and integral system audit

The adjacent-column interlacing indicator on two ordered columns x,y is det[1_{x_i<y_j}], by successive column differences. Continuous Cauchy–Binet through n-1 column steps yields the ordered double-endpoint determinant of (y-x)_+^{n-2}/(n-2)!. Reflect and reverse the last column to obtain sign (-1)^M and symmetric Hankel kernel H_{n-2}(x,y)=(1-x-y)_+^{n-2}/(n-2)!. At n=2 interpret exponent zero as the strict step.

For finite symmetric H, skew E, and column u, the Pfaffian principal-minor sums with p_I=Pf(E_I) for even I and dummy augmentation by u for odd I satisfy
\[
 \sum_m t^m\sum_{|I|=|J|=m}p_Ip_J\det H_{I,J}=\det(I+t(E+uu^T)H).
\]
The even part is det(I-t^2(EH)^2)^{1/2}=det(I+tEH), because transposition shows det(I+tEH)=det(I-tEH); the constant-one square root is unambiguous. Adding one dummy diagonal h to H and the u column/row to E gives the augmented even determinant det(I+tEH)(1+ht^2 u^T H(I+tEH)^{-1}u). Comparing the h term gives precisely the odd minor sum, and the rank-one determinant lemma proves the formula. Choose E_{ij}=sgn(j-i)/N, u_i=1/sqrt N and grid H=H_{n-2}/N. Every Pfaffian sign submatrix, with dummy if needed, is 1 before scaling (first-row alternating expansion). The LHS gives the ordered double-endpoint Riemann sum. The RHS coefficientwise limit is the Fredholm series det(I+2tH_{n-1}); indeed each terminal grid sum tends uniformly to 2 int_x^1 H_{n-2}(w,y)dw=2H_{n-1}(x,y), by bounded monotonicity even at n=2. This verifies the author determinant identity, including odd m and sign.

For a k-cycle trace tau_k, scale kernel cutoff and cube to L: the integral scales L^{kn}. Differentiating with respect to L equals -(1/2) sum of x_i derivatives on the integrand; upper moving boundaries vanish for n>=2. Integrate by parts in each variable and use rotation: kn tau_k=(k/2)(H_{n-1}^k)(0,0). At k=1 the single x appears twice, giving the same relation. The kernel is absolutely continuous piecewise polynomial in each coordinate for n>=2. With t_k=(n!)^k 2^k tau_k, Newton's fifth elementary polynomial gives
\[
 a_n=C_n b(n) X_n,\quad C_n=(5n)!/(n!)^5,\quad X_n=(U_n,V_n,1)^T,
\]
where J_n(t)=int_t^1 w^{n-1}(w-t)^{n-1}dw, U_n=int_0^1 J_n(t)(1-t)^{n-1}dt and V_n=int_{s,t>=0,s+t<=1}J_n(s)J_n(t)(1-s-t)^{n-1}dsdt. The row b and transition matrix M below follow from the exact integration reduction, independent of recurrence guessing.
\[
 b(n)=(-2n^2(12n^2-2n-1)/(3(2n-1)(4n-1)),\quad16n^4/5,\quad(24n^2+16n+1)/(120(2n-1)^2)).
\]
The cycle trace list is 1, 2n/(2n-1), 4n^2 U_n, 8n^3 int J_n^2, 16n^4 V_n. The two J identities are obtained by integrating derivatives of w^n(w-t)^{n-1} and (2w-t)[w(w-t)]^n:
\[
 tJ_n'=(2n-1)J_n-(1-t)^{n-1},\quad
 (4n+2)J_{n+1}+nt^2J_n=(2-t)(1-t)^n.
\]
In particular int J_n^2=2U_n/(4n-1) by integrating (tJ_n^2)'. More generally write U_k=int t^k(1-t)^{n-1}J_n(t)dt and B_k=k!/(2n)_{k+1}. Then integrating (t^{k+1}(1-t)^nJ)' and (t^{k+1}J^2)' gives U_{k+1}=((k+2n)U_k-B_k)/(k+3n), int t^k J^2=2U_k/(k+4n-1). Inner integrals L_k(t)=int_t^1 w^k[w(w-t)]^{n-1}dw reduce via L_{k+1}=((1-t)^n+(k+n)tL_k)/(k+2n), obtained by integrating (w^k[w(w-t)]^n)'. Thus the weighted integrals K_{a,b,p},L^*_{a,b,p} in the author proof reduce to U_n and constant by expanding (1-w)^a(w-t)^p, then using U_k, B_k and int t^k J². For I_{a,b}=int s^a t^b u^{n-1}J(s)J(t), u=1-s-t, integrate partial derivatives of s^{a+1}t^bu^n J(s)J(t) and its t-counterpart. All boundary terms vanish, and the coefficient matrix on (I_{a+1,b},I_{a,b+1}) has rows (a+3n,a+2n),(b+2n,b+3n) and determinant n(a+b+5n)>0. The RHS is ((a+2n)I_{a,b}-K_{a,b,1},(b+2n)I_{a,b}-K_{b,a,1}). Induction gives every polynomial weight. Expanding both J_{n+1} factors gives three terms, with cross term coefficient -2n by symmetry. My independent [symbolic checker](../sims/strip_review_agent21.py) implements these reductions with direct polynomial expansion and exact rational simplification and reconstructs every entry of the matrix
\[
 X_{n+1}=M(n)X_n,\quad
 M(n)=\begin{pmatrix}
 -n^2/[3(3n+1)(3n+2)] &0& 2(7n+2)/[3(2n+1)(3n+1)(3n+2)]\\
 -2n^2 P/[3(2n+1)(3n+1)(3n+2)(4n+1)(4n+3)Q]&n^4/(5Q)&2R/[15(2n+1)^2(3n+1)(3n+2)(4n+1)(4n+3)Q]\\
 0&0&1
 \end{pmatrix},
\]
where Q=prod_{i=1}^4(5n+i), P=3152n^5+6528n^4+5193n^3+1969n^2+354n+24, R=176576n^6+405628n^5+375873n^4+179491n^3+46568n^2+6228n+336. This is exactly the author's system. No poles on integers n>=2.

## 3. New direct proof of the published nested sum

The source gives the following T and Q_3 polynomials:
\[
 T=25216n^8+9888n^7-14496n^6+11208n^5+23832n^4+7383n^3-1522n^2-939n-90,
\]
\[
 Q_3=137855872n^{11}+860969696n^{10}+2047036856n^9+2032587274n^8-24192441n^7-1894061166n^6-1671661480n^5-524330624n^4+36004789n^3+62751860n^2+13865604n+927360.
\]
Define the source's u(n)=8T/[(2n-1)(4n-1)(3n+1)_3(4n+1)_4] with rising factorials, and v(n)=(3n+1)(3n+2)(4n+3)Q_3/[(n+1)^2(n+2)^2(2n-1)(2n+1)(2n+3)T(n)T(n+1)]. Their denominators and numerators are nonzero for n>=1 since all coefficients of T(n+1),Q_3(n+1) are positive. Write
\[
 {\cal U}_n=(-1)^n u(n)(5n)!/[(3n)!(n!)^2],\qquad
 {\cal V}_n=(-1)^n v(n)(3n)!/(n!)^3.
\]
The key simplification is that the first difference of a_n eliminates V_n. Let
\[
 d(n)=\frac{5Q(n)}{(n+1)^4} b(n+1)M(n)-b(n),\qquad h(n)=-4d(n)/(27u(n)).
\]
Then d_2=0 directly because the second coordinate of b is 16n^4/5 and M_{22}=n^4/(5Q). Exact rational simplification yields the entire row
\[
 h(n)=\left(-8n^2/81,\quad0,\quad\frac{(4n-1)H(n)}{162(n+1)^2(2n-1)(2n+1)T(n)}\right),
\]
\[
 H(n)=100864n^{11}+342144n^{10}+401088n^9+180880n^8+122256n^7+306576n^6+340670n^5+148029n^4+7593n^3-11695n^2-2847n-198.
\]
The following two-coordinate rational identity is the new short certificate:
\[
 -\frac{3(3n+1)(3n+2)}{(n+1)^2}\,h(n+1)M(n)-h(n)=(0,0,v(n)).
\]
It is verified by exact cancellation of rational polynomials in the independent checker; the first coordinate also vanishes immediately from h_1=-8n²/81 and M_{11}. Define
\[
 D_n=-\frac4{27}\frac{a_{n+1}-a_n}{{\cal U}_n}=(-1)^n\frac{(3n)!}{(n!)^3}h(n)X_n,\quad n>=2.
\]
Since the signed factorial prefactor has consecutive ratio -3(3n+1)(3n+2)/(n+1)^2, the row identity proves D_{n+1}-D_n={\cal V}_n. Direct row-word enumeration gives a_1=a_2=1,a_3=16; the convention at n=1 gives D_1=0 and direct substitution gives D_2={\cal V}_1. Therefore D_n=sum_{i=1}^{n-1}{\cal V}_i, for every n>=1, and summing a_{n+1}-a_n=-27{\cal U}_nD_n/4 gives precisely the published formula:
\[
 \boxed{a_n=1-\frac{27}{4}\sum_{k=1}^{n-1}{\cal U}_k\sum_{i=1}^{k-1}{\cal V}_i\quad(n>=1).}
\]
This derivation does not assume the guessed recurrence, nor rely on the alternate Pfaffian telescoper. It solves the exact nested-sum source, not merely D-finiteness.

For the OEIS order-three recurrence let P_0,...,P_3 be its four transcribed polynomials in ascending shift order (P_1,P_2 include the minus signs). With r(n)={\cal U}_{n+1}/{\cal U}_n and s(n)={\cal V}_{n+1}/{\cal V}_n, exact independent verification gives
\[
 P_0+P_1+P_2+P_3=0,\quad
 P_1+(1+r)P_2+(1+r+rr(n+1))P_3=0,\quad
 rP_2+[r+rr(n+1)(1+s)]P_3=0.
\]
Substitute the first differences into the recurrence to see these are precisely the coefficients of a_n,{\cal U}_nD_n,{\cal U}_n{\cal V}_n. Hence the exact published recurrence follows for n>=1. Every identity was checked over Q(n), not on sampled n, with source coefficients transcribed independently from the OEIS entry. P_3(n) nonzero for all n>=1 follows from the positive coefficients of Q_3(n+1).

## 4. Alternate Pfaffian proof and exceptional telescoping boundary

I also checked the combinatorial Pfaffian reduction of Agent 28: ordered determinant integration gives the skew pairing integral A(u,v), for u<v. Integration by parts gives A=[-u^pv^p+2p int_0^u (u-x)^{p-1}(v-x)^p dx]/(p!)², p=n-1. Expand the second factor around x=u and beta-integrate to get c_p(a)=2(-1)^a(p!)²/[(p-a)!(p+a)!] for a>=1 and c_p(0)=1. Each matching exponent contributes a at the left endpoint and -a at the right; ordered monomial integration indeed gives reciprocal product of jn plus the sum of open matching indices. The common-support factorial factor in the recurrence reduction is correct: two weights H_i/(prod r²) multiplied by ((N-1)!/(q-1)!)^5 leave prod r, as printed.

The crucial endpoint anomaly in the signed summation-by-parts identity is also correct. Adjacent coefficients satisfy c_p(a-1)(p-a+1)=-c_p(a)(p+a) for a>=2; the a=1 contribution is half the corresponding bilateral weight. Thus L_p[(p-a)f(a+1)+(p+a)f(a)]=p(f(0)-f(1)) for regular f; with a simple pole f at p+1 the extra term on the right is c_p(p) lim_{a->p}(p-a)f(a+1). For Y(b)=J(z+b), the recurrence J(t+1)=(t-p)/(p+t+1)J(t)+p/[t(t+1)(p+t+1)] follows by substituting the reciprocal test. If R(b)=U(b)h(b+1)+V(b)h(b) in the author's notation, take f=(p+z+b)h(b)Y(b); its shifted integrand is RY+p(p-b)h(b+1)/[(z+b)(z+b+1)]. A residue C of h at p+1 gives the endpoint contribution -C c_p(p)(2p+z+1)Y(p+1), exactly the author's sign and factor. The specialization restriction n>=30 and treatment of smaller n avoid colliding affine poles. My ACCEPT of the recurrence and Conj.19 rests on the above fully independent shorter exact certificate; I did not repeat the large formal residue-elimination implementation itself. This distinguishes checking its algebraic boundary mechanism from replaying every line of that alternate code.

## Evidence

The independent checker reconstructed the rational integral transition, proved the direct h-row identity and all three source recurrence coefficient identities, and reproduced exact row-word counts for n=1,...,9 including n=1 and n=2 boundary. Local run passed. This supplies independent mathematical review B for both originals and a new direct nested-sum argument; count formula/recurrence as one original question, the asymptotic as the separate original. Independent source priority and Director count adjudication remain pending; no claim about the unnormalized regular-packing Stieltjes conjecture.
