# Maximum-weight rechart line-cap lemma

**Status: established incidence lemma, conditional only on the stated projective-pair identities.** This is the reusable geometric step behind the J14 descending rechart argument.

Let \(\mathbb P=\mathrm{PG}(3,q)\) and \(\mathbb P^\vee\) be its dual. Let \(a\) and \(s\) be nonnegative point-weight functions with equal masses on opposite lines:
\[
M_a(\ell)=M_s(\ell^\perp)
\]
for every projective line \(\ell\subset\mathbb P\). Fix an affine chart with infinity plane \(\Pi_\infty\subset\mathbb P\), whose dual point is \(Q\in\mathbb P^\vee\). Let \(R\in\mathbb P\), and rechart \(s\) on the complement of the opposite plane \(R^\perp\).

Assume:
1. every affine line \(L\) in the original chart has \(a\)-mass at most \(L_0\);
2. every line \(\ell\subset\Pi_\infty\) has opposite-line mass at most \(B\);
3. every point \(P\ne R\) has \(a(P)\le r_2\).

Then every affine line of the rechart \(\mathbb P^\vee\setminus R^\perp\) has mass at most
\[
\boxed{\max(B,L_0+r_2)}.
\]

**Proof.** An affine line in the rechart is a projective line \(\ell^\perp\subset\mathbb P^\vee\) not contained in \(R^\perp\). By dual incidence, its opposite line \(\ell\subset\mathbb P\) does not contain \(R\). There are two cases.

- If \(\ell\subset\Pi_\infty\), its opposite line \(\ell^\perp\) has mass at most \(B\) by assumption 2.
- Otherwise \(\ell\) meets \(\Pi_\infty\) in one point \(P\). Since \(\ell\) avoids \(R\), \(P\ne R\). The other \(q\) points of \(\ell\) form an original affine line \(L\), so
  \[
  M_a(\ell)=M_a(L)+a(P)\le L_0+r_2.
  \]
  Opposite-line equality transfers this bound to the rechart line.

This proves the claim. \(\square\)

## Application at \(q=17\)

For the mass-204 pair, \(L_0=12\) and the infinity-plane line bound is \(B=e+w\le8\), since \(e\le2\) and \(w\le6\). Therefore the rechart line cap is at most \(12+r_2\), with the useful stages:
- after deleting a unique weight-5 point, \(r_2\le4\), giving cap16;
- after excluding weights5 and4, \(r_2\le3\), giving cap15;
- after excluding weights5,4,3, \(r_2\le2\), giving cap14.

This argument is deliberately a **rechart** bound: it does not assert that the original projective pair already has line cap14. That distinction prevents circular use of the final double-valued conclusion.
