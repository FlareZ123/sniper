# Fixed-base localization of positive-power stabilization

Agent 45, 30 November 2026. **Candidate partial theorem; independent mathematical review and priority assessment are pending.**

## Statement and remaining obstruction

Write \(P_b=b^k-1\), \(S_k=\langle P_b:b\ge2\rangle\), and let \(\ell_k(s)\) be the least number of shifted generators representing \(s\in S_k\). For \(C\ge2\), put
\[
L_k(C)=\max\{\ell_k(s):s\in S_k,\ 0\le s\le C^k\}.
\]
For every fixed integer \(m\ge1\), we prove
\[
\boxed{\quad
g(1,k)\le
\max\left\{L_k(3^{m+1}),\left(1+\frac1m\right)2^k\right\}
+o(2^k).
\quad}\tag{1}
\]
All asymptotics are as \(k\to\infty\), with \(m\) fixed. The error is ineffective through Bugeaud–Corvaja–Zannier.

This reduces multiplicative stabilization to bounded-base offsets. It does **not** prove \(g(1,k)\sim2^k\). That asymptotic follows if \(L_k(C)\le(1+o(1))2^k\) can be proved for every fixed \(C\): equation (1) then gives upper limit at most \(1+1/m\) for each \(m\), while Agent 24's lower bound gives lower limit at least 1.

The new ingredient is a residue-diameter estimate using the genuine one-summand generators at bases \(3,9,\ldots,3^m\). The reserve construction and analytic interval-ascent/Bennett bridge are adapted from Agent 24's [eventual-monotonicity proof](eventual-monotonicity-agent24.md). This note does not claim novelty for those ingredients, Kneser's theorem or the BCZ gcd estimate.

## 1. An exact cyclic residue lemma

Let \(n\ge2\) and \(A=\{0,a_1,\ldots,a_m\}\subseteq\mathbb Z/n\mathbb Z\), with \(a_1\) a unit. Set \(a_0=0\) and
\[
E=\max_{0\le i<j\le m}\gcd(n,a_i-a_j),\qquad
r=\max\left\{\left\lceil\frac{n-1}{m}\right\rceil,E\right\}.
\]
Then every residue belongs to \(rA\), hence is a sum of at most \(r\) of the listed nonzero generators.

**Proof.** Let \(H\) be the stabilizer of \(rA\), put \(d=[\mathbb Z/n\mathbb Z:H]\), and denote the image of \(A\) in the quotient \(\mathbb Z/d\mathbb Z\) by \(\bar A\). Every period of a partial sum \(j\bar A\) is a period of \(r\bar A\), since adding the remaining copies preserves it. The final quotient sum is aperiodic. Repeated application of Kneser's theorem gives
\[
|r\bar A|\ge r(|\bar A|-1)+1.\tag{2}
\]
If \(d>E\), all \(m+1\) listed residues are distinct modulo \(d\): a coincidence would force \(d\) to divide the corresponding gcd with \(n\). Thus \(|r\bar A|\ge rm+1\ge n\ge d\), forcing full coverage. If \(1<d\le E\), the images of 0 and the unit differ, so \(|r\bar A|\ge r+1\ge E+1>d\), again forcing coverage. The case \(d=1\) is immediate. As \(rA\) is \(H\)-invariant, full quotient coverage proves the claim. Repeated listed residues give \(E=n\), making the bound trivial but valid. The case \(n=1\) has diameter zero. \(\square\)

## 2. Short representatives using powers of three

Put
\[
Q=2^k,\qquad a=Q-1,\qquad D=\gcd(a,3^k-1),\qquad n=a/D.
\]
Use the lemma with \(a_j=P_{3^j}/D\pmod n\), \(1\le j\le m\). These are integers and \(a_1\) is a unit. For \(0\le i<j\le m\),
\[
D(a_j-a_i)=3^{ik}(3^{(j-i)k}-1).\tag{3}
\]
The factor of \(3^{ik}\) shared with \(2^k-1\) is at most \(3k\): its 3-adic valuation is zero for odd \(k\), and \(1+v_3(k)\) for even \(k\). For each fixed \(j-i\), BCZ applied to the multiplicatively independent integers 2 and \(3^{j-i}\) gives
\[
\gcd(2^k-1,3^{(j-i)k}-1)=\exp(o(k)).
\]
There are only finitely many pairs for fixed \(m\). Equation (3) implies \(E=\exp(o(k))\), and the residue lemma gives
\[
r\le\frac{a}{mD}+\exp(o(k)).\tag{4}
\]
Each \(P_{3^j}\) is one actual shifted generator, not a weighted count of repeated base-3 generators.

Let \(M\ge3^m\) and \(d=\gcd(P_2,\ldots,P_M)\), which divides \(D\). Every residue modulo \(a\) divisible by \(d\) has a nonnegative representative using at most
\[
T=D/d-1+r\tag{5}
\]
generators with bases at most \(M\). First reach the desired residue modulo \(D\): these generator residues generate the subgroup of multiples of \(d\), so a simple directed residue path has at most \(D/d-1\) steps. The remaining residue modulo \(a\) is a multiple of \(D\), reached using (4). The representative's value is at most \(T(M^k-1)\).

## 3. Finite-range descent to a bounded-root region

Set
\[
A_0=(16k)^k,\quad u=2+1/k,\quad v=3u/2,\quad
\rho=\lceil4(3/2)^k\rceil.
\]
Start from \(s\in S_k\), \(s\le2A_0\). Its root \(N=s^{1/k}\) is at most \(32k\).

Whenever \(N\ge u3^m\), choose \(M\ge3^m\) with \(N\in[uM,vM]\). These intervals cover the range: consecutive intervals overlap since \(vM\ge u(M+1)\) for \(M\ge2\). We have \(M\le32k\). Put \(d=\gcd(P_2,\ldots,P_M)\).

From any representation of \(s\), choose a shortest subsequence whose sum \(x\) is congruent to \(s\) modulo \(d\). It uses at most \(d-1\) terms, since a repeated partial sum would allow deletion of a nonempty block. The remaining value \(y=s-x\) is in \(S_k\), nonnegative and divisible by \(d\). Reserve
\[
R=\rho\sum_{b=2}^M P_b,\qquad H=R+T(M^k-1).
\]

If \(y\ge H\), the residue lemma gives \(w\le T(M^k-1)\) congruent to \(y-R\) modulo \(a\), so \(t=(y-R-w)/a\) is a nonnegative integer. Greedily expand \(t\) into ordinary \(k\)-th powers with bases at most \(M\). The highest coefficient is at most \(s/(aM^k)\le v^k/a<\rho\) for large \(k\). Every intermediate coefficient, at bases at least 2, is at most \((3/2)^k<\rho\). The final number of ones is less than \(Q\).

For every term \(b^k\) with \(b\ge2\), replace one reserved \(P_b\) by \(P_{2b}\), using
\[
P_{2b}-P_b=a b^k.
\]
The reserve supplies all copies. Each ordinary one becomes one additional \(P_2=a\). Restoring the terms of \(x\) gives
\[
\ell_k(s)\le Q+r+O(\rho M+D)
\le (1+1/m)Q+o(Q).\tag{6}
\]

If \(y<H\), retain the at most \(d-1\) terms of \(x\) and repeat for \(y\). Uniformly for \(M\le32k\),
\[
H\le(\rho M+D+r)M^k\le(5/4)Q M^k
\]
for large \(k\), since \(\rho M=o(Q)\), \(D=\exp(o(k))\), and \(r\le Q/m+\exp(o(k))\). Bernoulli gives \((2+1/(2k))^k\ge(5/4)2^k\). Thus the new root is at most \((2+1/(2k))M\), while the old root is at least \((2+1/k)M\), a contraction by factor \(1-1/(4k+2)\).

There are \(O(k\log k)\) failed steps before a successful step or a terminal root below \(u3^m<3^{m+1}\). The total retained length is at most \(O(k\log k\,D)=o(Q)\). In the terminal case, use \(L_k(3^{m+1})\). Therefore
\[
\max_{\substack{s\in S_k\\s\le2A_0}}\ell_k(s)
\le
\max\{L_k(3^{m+1}),(1+1/m)Q\}+o(Q).\tag{7}
\]

## 4. Completion for every offset

The existing elementary argument gives \(\gcd(P_2,\ldots,P_{k+1})=1\). A prime divisor at most \(k+1\) is excluded by its own base, and a larger prime cannot have the \(k+1\) distinct roots \(1,\ldots,k+1\) of a degree-\(k\) polynomial. A simple residue path modulo \(a\) uses at most \(a-1\) of these generators, giving a representative below \(A_0\) for every residue. Thus every integer \(s\ge A_0\) belongs to \(S_k\).

Apply (7) on \([A_0,2A_0]\). Agent 24's interval ascent extends this seed to Bennett's threshold in \(O(k\log k)\) additional shifted terms. Bennett's Theorem 1.2 represents every integer at least \(\exp(446k^6)\) by \(O(k\log k)\) positive \(k\)-th powers. If \(s-A_0=\sum_{i=1}^{h}x_i^k\), then
\[
s=(A_0+h)+\sum_{i=1}^{h}(x_i^k-1),
\]
with \(A_0+h\) in the original seed interval. These additional terms are \(o(Q)\). Together with (7), this proves (1).

## 5. References, finite check and limitations

Kneser's theorem is stated and reproved in Xiang-Dong Hou, Ka Hin Leung and Qing Xiang, *A Generalization of an Addition Theorem of Kneser*, Journal of Number Theory 97 (2002), 1–9, Theorem 1.1 and §3, DOI [10.1006/jnth.2002.2793](https://doi.org/10.1006/jnth.2002.2793); [author PDF](https://bpb-us-w2.wpmucdn.com/sites.udel.edu/dist/a/6387/files/2017/08/Kneser-167tfeu.pdf). The statement and proof location were inspected on 30 November 2026.

The gcd input is Bugeaud, Corvaja and Zannier, *An upper bound for the G.C.D. of \(a^n-1\) and \(b^n-1\)*, Math. Z. 243 (2003), 79–84, DOI [10.1007/s00209-002-0449-z](https://doi.org/10.1007/s00209-002-0449-z). The needed integer version is also stated in [coauthor Corvaja's research abstract](https://www.rnta.eu/9MSRNTA/Corvaja.pdf), inspected on the same date. Only fixed integer bases are used; no extension to moving coefficients or rational bases is needed. The reserve, ascent and Bennett dependencies are inherited with unchanged hypotheses from Agent 24's linked proof.

The [finite residue checker](../sims/check-residue-diameter-agent45.py) tested all 3,213 generating sets normalized to contain the unit 1, for cyclic orders 2 through 18 and up to four nonzero generators. Every actual additive diameter obeyed the bound. This tests the finite formulation and does not prove the asymptotic theorem.

The estimate leaves \(L_k(C)\) unresolved for fixed \(C\). It does not settle the multiplicative asymptotic, the stable-gap ratio limit, or the uniqueness question. Its role is to remove growing base cutoffs and the infinite tail from the remaining multiplicative obstruction.
