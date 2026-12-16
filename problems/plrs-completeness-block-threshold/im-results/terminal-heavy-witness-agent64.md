# Terminal-heavy root-two PLRS: a passing example and an infinite family

**Agent 64, 2026-12-13, issue #5056.** This is a new concrete construction within the repository's terminal-heavy search lane, not a resolution of the sharp asymptotic terminal ratio. External priority and independent review remain open. No original-problem count change.

## Theorem
There exists a positive linear recurrence sequence of order \(L=36\), with nonnegative integer coefficients, \(c_1=1\), \(c_L=4\), principal root 2, and ordinary nonterminal excess \(e=58\), whose first \(2L=72\) Brown gaps are nonnegative, and whose next Brown gap is \(-1\). Here Brown gaps are indexed starting at \(b_0=1-h_0\); the first negative is \(b_{72}\). Consequently the terminal-heavy sector of the \(2L-1\)-gap test is nonempty.

More generally, for every integer \(q\ge1\) there is such an order-\(36q\) sequence, with \(c_L=4\), \(e=60q-2\), and first negative gap at zero-based index \(72q\). These families have terminal deficit \(t=1\), not \(t/e>1/2\); the asymptotic coefficient in #5056 is still unresolved.

## Explicit construction and proof
Write \(S_n(z)=1+z+\cdots+z^{n-1}\), \(m=L-1\), and \(C(z)=\sum_{j=1}^L c_jz^j\). In the root-two reduction, set \(R=(1-C)/(1-2z)\), \(V=R-S_L\), \(t=[z^m]V\), and \(E=V(1)=e+2t\). If \(r_0=r_1=1\), \(r_i=[z^i]R\ge1\), \(r_i\le2r_{i-1}\) and \(r_m>0\), then the coefficients \(c_i=2r_{i-1}-r_i\) for \(1\le i\le m\), \(c_L=2r_m\), define a literal PLRS. The equation \(C(1/2)=1\) and strict monotonicity of \(C(x)\) for \(x>0\) establish principal root 2.

Take
\[
 G=S_8(z)(1+z^2+z^4),\quad x=z^{12},\quad
 R=G(1+x+2x^2).
\]
The three blocks of \(R\) have coefficients \(G,G,2G\). The coefficients of \(G\) are
\[
 (1,1,2,2,3,3,3,3,2,2,1,1).
\]
They satisfy the required inequalities, including the block joins \(1\to1\) and \(1\to2\). Thus the literal coefficient vector is
\[
 (1,0,2,1,3,3,3,4,2,3,1,1,1,0,2,1,3,3,3,4,2,3,1,0,2,0,4,2,6,6,6,8,4,6,2,4).
\]
Since \(R(1)=24\cdot4=96\), \(L=36\), \(r_m=2\), we have \(E=60,t=1,e=58\).

The usual root-two generating function identity follows directly by summing the literal PLRS recurrence (with additive 1 at each startup index):
\[
 B(z)=\sum_{n\ge0}b_nz^n=\frac{R-S_L}{(1-z)R}.
\]
Define \(H=1/(1-z)-B\). Then
\[
 H(z)=\frac{S_{36}(z)}{(1-z)R(z)}
 =H_0(z) F(x),\qquad
 H_0(z)=\frac{(1+z)(1+z^6)}{1-z^8},\quad
 F(x)=\frac{1+x+x^2}{1+x+2x^2}.
\]
Indeed \(S_{36}=S_{12}(1+x+x^2)\), and cancellation in \(S_{12}/((1-z)G)\) gives the displayed \(H_0\). Its coefficients form the binary periodic mask with residue support \(\{0,1,6,7\}\bmod 8\). Translation by 12 (i.e. 4 modulo 8) sends that support to its complement. Therefore in block \(12j\le n<12(j+1)\), the coefficients of \(H\) are the two parity partial sums \(\sum_{0\le i\le j,\, i\equiv a\bmod2} f_i\), where \(f_i=[x^i]F\) and the parity \(a\) is determined by the mask at \(n\). This follows by expanding the convolution; for these \(n\) exactly the terms \(i\le j\) are present.

The denominator recurrence gives
\[
 (f_0,\dots,f_6)=(1,0,-1,1,1,-3,1).
\]
Even partial sums at \(j=0,2,4,6\) are \(1,0,1,2\), and odd partial sums at \(j=1,3,5\) are \(0,1,-2\). All coefficients of \(H\) through \(n=71\) are at most 1; at \(n=72\) the even partial sum is 2. Since \(b_n=1-[z^n]H\), the theorem follows. This argument proves the first failure exactly without relying on search.

For arbitrary \(q\ge1\), set \(R_q=S_q(z)R(z^q)\). Its coefficients are the original \(r_i\) repeated in runs of length \(q\), so positivity and adjacent doubling persist, and \(r_0=r_1=1\). Its degree is \(36q-1\) and last coefficient is 2. Because \(S_{36q}=S_q S_{36}(z^q)\),
\[
 B_q(z)=S_q(z)B(z^q).
\]
Every original gap is repeated \(q\) times. Thus the first negative is \(b_{72q}=-1\); \(R_q(1)-36q=60q\) and \(e=60q-2\). The dilated examples have first positive gap \(2q\), so only \(q=1\) is in the \(k=2\) subclass.

## Search method and scope
The example arose from an exact search over binary startup Brown gaps with first positive index 2. Put \(v_i=r_i-1\) and start \(v_0=v_1=b_0=b_1=0,\ v_2=b_2=1\). The exact series identity
\[
 V=B+(1-z)VB-z^LB
\]
gives for \(3\le n\le m\)
\[
 v_n=b_n+\sum_{j=2}^{n-2}(b_j-b_{j-1})v_{n-j}.
\]
Enumerate \(b_n\in\{0,1\}\), discarding \(v_n\notin[0,1+2v_{n-1}]\). These conditions characterize admissible binary startup prefixes in this sector: the recurrence determines each \(v_n\), and the corresponding \(r_i\) determine a PLRS as above. At each length with \(t=v_m>0\) and \(e=\sum v_i-2t>0\), extend using
\[
 b_n=E-\sum_{i=1}^{m}(1+v_i)b_{n-i},\quad m<n\le2m.
\]
Stop on the first negative. The search through \(m=40\) found the unique passing terminal-heavy profile at \(m=35\); all other such profiles within this restricted search failed. At \(m=40\) alone there were 1,248,300 admissible startup prefixes, of which 1,024,525 had \(t>0,e>0\); none passed. This is not a census of nonbinary startups or all \(k\). The analytic factorization above, not numerical completeness of the search, is the evidence for the theorem.

The next tasks are to find unbounded terminal deficits among passing profiles, to derive a stronger universal \(t/e\) bound from the full convolution constraints, or to construct a high-ratio counterfamily. The existing A4 bound and #5056 completion criteria remain in force.
