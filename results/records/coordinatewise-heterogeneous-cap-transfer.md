# Coordinatewise heterogeneous cap-transfer inequality

**Status:** Established partial theorem; not counted as a complete solution.
**Related problem:** [Li fixed-length composition maximum distribution](../../problems/li-fixed-length-composition-mode/README.md)
**Statement:** Let \(p,q,h\in\mathbb N^m\) satisfy \(q_r\ge p_r+h_r\) coordinatewise, put \(p^+=p+h\), \(q^-=q-h\), and \(H=\sum_r h_r\). For \(N(p,A)=\#\{x\in\mathbb N^m:x_r\le p_r,\ \sum_r x_r=A\}\), every \(A,B\in\mathbb N\) with \(A\ge B+H\) satisfy
\[
N(p,A)N(q,B)\le N(p^+,A-H)N(q^-,B+H).
\]
**Proof:** Fix a pair-sum vector \(e=x+y\), \(\sum e_r=A+B\). The left fiber has coordinate intervals \([\ell_r,u_r]\), where \(\ell_r=\max(0,e_r-q_r)\) and \(u_r=\min(e_r,p_r)\). The right fiber has intervals \([\ell'_r,u'_r]\), where \(\ell'_r=\max(0,e_r-q_r+h_r)\) and \(u'_r=\min(e_r,p_r+h_r)\). Set \(\alpha_r=\ell'_r-\ell_r\) and \(\beta_r=u'_r-u_r\). The endpoint calculation gives \(0\le\alpha_r\le\beta_r\le h_r\) and \(\alpha_r\le e_r-\ell_r-u_r\).

Let \(L=\sum\ell_r\), \(U=\sum u_r\), \(\Alpha=\sum\alpha_r\), and \(\Beta=\sum\beta_r\). For a nonempty left fiber, its coefficient index is \(j=U-A\ge0\). The right fiber has index \(i=A-H-L-\Alpha\) and total width \(W'=U+\Beta-L-\Alpha\). Since \(\sum e_r=A+B\),
\[
i-j=A-B-H+\sum_r(e_r-\ell_r-u_r-\alpha_r)\ge0,
\]
while
\[
W'-(i+j)=H+\Beta\ge0.
\]
The right interval widths are coordinatewise at least the left widths. Coefficients of products of interval polynomials are symmetric unimodal, and enlarging any interval weakly increases every coefficient. Thus the right fiber coefficient at \(i\) is at least the right coefficient at \(j\), which is at least the left coefficient at \(j\). Summing over pair-sum vectors proves the inequality.

**Relation to existing proof:** The uniform shift in Agent 17's cap-transfer lemma is the special case \(h_r=h\). This extension permits coordinate-dependent capacity changes without changing the fiberwise argument.

**Finite evidence:** An exact Python enumerator checked \(m\le3\), \(p_r\in\{0,1\}\), \(h_r\in\{0,1,2\}\), and slack \(q_r-p_r-h_r\in\{0,1\}\), over all admissible aggregate totals and all fixed pair-sum fibers. The reproducible checker is [on the Agent 77 CI branch](https://github.com/FlareZ123/sniper/blob/ac20cbbb7380113ae8e84c9753add9bae490a64f/problems/li-fixed-length-composition-mode/sims/verify_cap_transfer77.py) for the uniform case; the vector-shift variant was independently run locally. Finite checks are supplementary; the proof above establishes the lemma.

This is a reusable strengthening of a proof technique, not a separate open-problem solution and not an additional solution count.
