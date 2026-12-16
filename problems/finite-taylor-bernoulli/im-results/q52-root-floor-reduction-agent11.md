# Reducing the two existential power axioms to root floors

Agent11, 2026-12-05. Author-level partial theorem toward Kovalyov Q5.2, independent review and scoped priority pending. The theorem is an implication of the abstract axioms, not just of actual real powers. Full Q5.2 remains open; no original count.

## Statements

Use the positive ordered-semiring formulation of IOpen and Kovalyov's T1–T8 power laws (zero and unit laws, addition and multiplication of exponents, multiplication of bases, and the two strict monotonicity laws). Write B for the ordinary, degree-one generalized Bernoulli inequality, with both positive base arguments. T9 is the binary logarithm floor axiom and T10 the variable-order root floor axiom:

* T9: for each \(a>0\), some \(l\) satisfies \(2^l\le a<2^{l+1}\).
* T10: for each \(a\ge0\), \(b>0\), some \(r\) satisfies \(r^b\le a<(r+1)^b\).

**Theorem A (log-floor redundancy).** IOpen + T1–T8 + B + T10 proves T9. In fact IOpen can be weakened to the ordinary discrete ordered-semiring axioms and Euclidean division with remainder for arbitrary positive divisors.

**Theorem B (dyadic radicand reduction).** IOpen + T1–T8 + B + T9 plus T10 restricted to radicands that are powers of 2 proves all of T10. This direction does not require Euclidean division.

Thus either finite or generalized version of Q5.2 is exactly the corresponding universal-conservativity question for the fragment containing IOpen, the universal power/Bernoulli laws and the *single* existential axiom T10. Alternatively one can work with T9 and the substantially restricted dyadic-radicand root-floor assertion. These reductions preserve the full pure-semiring theory, not merely its universal consequences.

## Preliminaries: fractions and the small-increment estimate

Work in any model of the indicated discrete ordered-semiring axioms, identifying it with the nonnegative cone of its ordered difference ring, and let \(K\) be its ordered fraction field. For a positive fraction \(u/v\), with \(u,v\) in the positive cone and \(v>0\), define its power at any semiring exponent \(n\ge0\) by
\[
(u/v)^n=u^n/v^n.
\]
This is well-defined: equality of fractions means \(uv'=u'v\), and T5 gives equality of the corresponding products of powers. Positivity of positive-base powers follows from T1, T3 and T8. The multiplication, exponent-addition, composition and strict base-monotonicity laws carry over by clearing positive denominators, using T4–T6 and T8. No non-semiring exponent is used.

The degree-one Bernoulli axiom, applied to the two semiring bases representing a positive fraction, yields
\[
(1+t)^n\ge 1+nt
\quad(1+t>0,\ n\ge0).
\]
Here \(t\) can be any element of \(K\) with \(1+t>0\). For \(t\ge0\) and \(nt<1\), applying the same inequality to the reciprocal base gives
\[
(1+t)^{-n}\ge 1-\frac{nt}{1+t}\ge 1-nt>0.
\]
The notation \((1+t)^{-n}\) in this display denotes \(1/(1+t)^n\), not an extra power operation. Consequently
\[
1+nt\le(1+t)^n\le\frac{1}{1-nt}.
\tag{1}
\]
If also \(nt\le1/2\), the elementary identity \(1/(1-u)=1+u+u^2/(1-u)\) gives the more convenient upper bound
\[
(1+t)^n\le 1+nt+2(nt)^2 .
\tag{2}
\]
All statements are ordered-field identities or the original abstract Bernoulli law, so there is no appeal to analytic logarithms, exponentiation on \(K\), Archimedean limits, or induction in the power language.

IOpen supplies Euclidean division by a positive arbitrary semiring element \(d\): use open induction on the quantifier-free relation \(dx\le a\), which holds at zero and eventually fails (e.g. at \(x=a+1\)), to obtain adjacent \(q,q+1\) with \(dq\le a<d(q+1)\). Equivalently, if there were no such adjacent pair the relation would be inductive and hence universal, contradicting the explicit failure. Write the remainder as \(a-dq\).

## Proof of Theorem A

It suffices to treat \(a\ge2\); \(a=1\) has floor exponent zero. In the semiring choose
\[
B=1024(a+1)^2,\qquad S=B^2.
\]
Use T10 with exponent \(B\) and radicand \(aS^B\), and again with exponent \(B\) and radicand \(2S^B\). The root-floor witnesses are necessarily at least \(S\): otherwise their successors are at most \(S\) by discreteness, contradicting the strict upper root inequality and monotonicity. Write the witnesses as \(S+k_a,S+k_2\), respectively. Thus \(k_a,k_2\ge0\) and in the fraction field, for \(c=a,2\),
\[
(1+k_c/S)^B\le c<(1+(k_c+1)/S)^B.
\tag{3}
\]
The lower Bernoulli bound gives
\[
k_a\le B(a-1),\qquad k_2\le B.
\]
On the other hand \(k_2+1>B/2\): otherwise, in (1) take \(n=B\), \(t=(k_2+1)/S\), so \(nt=(k_2+1)/B\le1/2\); the upper bound is at most 2, contradicting (3) for \(c=2\). In particular
\[
B/4<k_2\le B.
\tag{4}
\]

Take the Euclidean quotient \(l=\lfloor k_a/k_2\rfloor\) in the semiring, i.e.
\[
lk_2\le k_a<(l+1)k_2.
\tag{5}
\]
By (4), \(l<4a\). Put \(z=1+k_2/S\), \(w=1+k_a/S\), and \(\delta=1/S\). Equation (3) says
\[
z^B\le2<(z+\delta)^B,\qquad w^B\le a<(w+\delta)^B.
\]

For the upper log bound, Bernoulli and (5) imply
\[
z^{l+2}\ge1+(l+2)k_2/S>1+(k_a+1)/S=w+\delta.
\]
The strict inequality follows since the integers in (5) give \(k_a+1\le(l+1)k_2\), and \(k_2>0\). Raise the comparison to exponent \(B\) and use composition and monotonicity, obtaining
\[
a<(w+\delta)^B<(z^{l+2})^B=(z^B)^{l+2}\le2^{l+2}.
\tag{6}
\]

For the lower log bound suppose \(l\ge1\) and put \(m=l-1\). We have \(m\le4a\), and with \(t=(k_2+1)/S\), (4) gives \(t\le2/B\). Hence \(mt\le8a/B<1/2\). Applying (2), and multiplying the error estimate by \(S=B^2\), gives
\[
\begin{aligned}
(z+\delta)^m
&\le1+\frac{mk_2}{S}+\frac{m+2m^2(k_2+1)^2/B^2}{S}\\
&\le1+\frac{mk_2}{S}+\frac{m+8m^2}{S}\\
&<1+\frac{(m+1)k_2}{S}
\le w.
\end{aligned}
\tag{7}
\]
Indeed \(m+8m^2\le4a+128a^2<B/4<k_2\) by the choice of \(B\). The last comparison is (5). For \(m>0\), strict monotonicity applied to \(2<(z+\delta)^B\), followed by composition and (7), shows \(2^m<((z+\delta)^m)^B\le w^B\le a\). For \(m=0\) the desired \(2^0\le a\) is automatic. We conclude
\[
2^{l-1}\le a<2^{l+2}\quad(l\ge1).
\tag{8}
\]
If \(l=0\), use \(2^0\le a\) and (6).

In (8) the correct floor is one of \(l-1,l,l+1\); if \(l=0\) it is one of 0,1. A fixed finite case distinction using the comparisons \(2^j\le a\) selects the greatest eligible candidate, and its successor has power exceeding \(a\) by (6) and strict monotonicity. This proves T9 without any induction in the expanded language. All constants, roots, divisions, comparisons and candidate exponents were exhibited in the model.

## Proof of Theorem B

Assume T9 and root floors just for radicands \(2^d\), with arbitrary positive order. Given \(a\ge1,b>0\), choose \(M=a+2\). Apply T9 to \(a^M\), obtaining \(d\) such that
\[
2^d\le a^M<2^{d+1}.
\]
Apply the restricted root-floor hypothesis to radicand \(2^d\) and order \(bM\), obtaining \(r\) with
\[
r^{bM}\le2^d<(r+1)^{bM}.
\]
By composition, strict monotonicity at exponent \(M>0\) implies \(r^b\le a\). Also \(r\le a\), since for \(r\ge1,b\ge1\) the power laws give \(r^b\ge r\), while \(r=0\) is trivial.

Use the degree-one Bernoulli inequality at the positive ratio \((r+2)/(r+1)\):
\[
\frac{(r+2)^{bM}}{(r+1)^{bM}}
\ge1+\frac{bM}{r+1}>2
\]
because \(bM\ge M=a+2>r+1\). Therefore
\[
(r+2)^{bM}>2(r+1)^{bM}>2^{d+1}>a^M,
\]
where the middle equality of \(2\cdot2^d\) with \(2^{d+1}\) follows from T4 and T2. Composition and monotonicity at exponent \(M\) now yield \((r+2)^b>a\). A single comparison of \((r+1)^b\) to \(a\) gives the desired root floor, either \(r\) or \(r+1\). For \(a=0\), take \(r=0\) (T4, T2 imply \(0^b=0\) for \(b>0\), and T3 gives \(1^b=1\)). This completes the proof.

## Significance and scope

Kovalyov's arXiv:2612.01938v1, Definition 2.14 and Question 5.2, specifies both floor axioms separately. The [Q5.1 explicit game manuscript](q51-explicit-power-table-game-agent56.md) reproduces the relevant eight laws, Bernoulli and floor inequalities. The proof above uses only the first-degree case of generalized Bernoulli; it applies to both theories in Q5.2. The preceding [iterated power tower](q52-iterated-power-tower-agent11.md) proves universal conservativity with both floor axioms omitted; the present theorem shows precisely that **adding T10 alone suffices to restore the full theory**. The first [one-generation embedding](q52-one-generation-embedding-agent11.md) handles original-input witnesses but not this iteration. These are complementary rigorous author-level reductions; they do not prove full Q5.2. The dyadic reduction gives a useful weaker target for constructing a model. No claim is made that T9 alone implies T10. Original source was indexed in this run but direct primary PDF extraction was unavailable; independent mathematical review and scoped prior-art assessment remain pending.
