# Two monotone scales: a complete plateau classification

**Status:** Established companion theorem; not an additional solution count for the original MathOverflow problem. The plateau theorem is fully kernel-checked. The exact solution classification isolates Fermat's Last Theorem as an explicit premise.

## Theorem

Let \(F,G:\mathbb{Z}_{>0}\to\mathbb{Z}_{>0}\) be nondecreasing. If positive integers \(a,b,c\) satisfy
\[
G(a)^{F(a)F(b)}+G(b)^{F(b)F(c)}=G(c)^{F(a)F(c)}, \tag{E}
\]
then
\[
a<c,\qquad b<c,\qquad F(a)=F(b)=F(c). \tag{P}
\]
Neither \(F\) nor \(G\) needs to be strictly increasing. In particular, the base scale \(G\) may have arbitrary plateaus.

## Proof

Write \(A=G(a)\), \(B=G(b)\), \(C=G(c)\), and \(u=F(a)\), \(v=F(b)\), \(w=F(c)\). All six quantities are positive integers. Since both summands in (E) are positive,
\[
A^{uv}<C^{uw},\qquad B^{vw}<C^{uw}.
\]
Taking positive integer roots gives
\[
A^v<C^w,\qquad B^v<C^u. \tag{1}
\]

First, \(b<c\). Otherwise \(c\le b\). If also \(c\le a\), monotonicity gives \(C\le A\) and \(w\le v\), hence \(C^w\le A^w\le A^v\), contradicting (1). If \(a<c\le b\), monotonicity gives \(C\le B\) and \(u\le v\), hence \(C^u\le B^u\le B^v\), again contradicting (1).

We use the strict integer-power gap
\[
X^m-Y^m>X^{m-1}
\quad\text{if }X,Y\in\mathbb Z,\ X>Y\ge0,\ X>1,\ m>1. \tag{2}
\]
Indeed, \(Y\le X-1\), and
\[
Y^m\le(X-1)^m<X^{m-1}(X-1)=X^m-X^{m-1}.
\]
This strict version is important: it handles the cases \(B=C\) or \(A=C\), which a non-strict gap alone does not exclude.

Next, \(u\le v\). If \(u>v\), then \(u\ge2\). The second inequality in (1) implies \(C>1\), so \(C^w>1\). Apply (2) to \(X=C^w\), \(Y=A^v\), \(m=u\). Using (E),
\[
B^{vw}>C^{w(u-1)}.
\]
But \(b<c\) and monotonicity give \(B\le C\), while \(v\le u-1\). Therefore
\[
B^{vw}\le C^{vw}\le C^{w(u-1)},
\]
a contradiction.

Also \(a<c\). If \(c\le a\), then \(C\le A\) and \(w\le u\le v\), so \(C^w\le A^w\le A^v\), contradicting (1).

Now \(w\le v\). If \(w>v\), then \(w\ge2\), and \(C>1\) as above. Apply (2) to \(X=C^u\), \(Y=B^v\), \(m=w\). Equation (E) gives
\[
A^{uv}>C^{u(w-1)}.
\]
On the other hand, \(a<c\) gives \(A\le C\), and \(v\le w-1\), so
\[
A^{uv}\le C^{uv}\le C^{u(w-1)},
\]
a contradiction. Since \(b<c\) and \(F\) is nondecreasing, \(v\le w\); hence \(v=w\).

Finally, suppose \(u<v\). Monotonicity of \(F\) forces \(a<b\), and monotonicity of \(G\) gives \(A\le B\). From (1) and \(u\le w-1\),
\[
A^w\le B^w<C^u\le C^{w-1}.
\]
Raising to the positive integer power \(u\) yields
\[
A^{uw}<C^{u(w-1)}.
\]
But the non-strict gap \(X^m-Y^m\ge X^{m-1}\), applied to \(X=C^u,Y=B^v,m=w\), together with (E) and \(v=w\), gives the reverse inequality
\[
A^{uw}\ge C^{u(w-1)}.
\]
Contradiction. Thus \(u=v=w\), proving (P).

## Exact solution classification using FLT

By (P), put \(d=F(a)=F(b)=F(c)\). Equation (E) becomes
\[
G(a)^{d^2}+G(b)^{d^2}=G(c)^{d^2}.
\]
If \(d\ge2\), then \(d^2\ge4\), contradicting Fermat's Last Theorem. Therefore \(d=1\), and (E) reduces to \(G(a)+G(b)=G(c)\).

Conversely, if \(F(c)=1\) and \(G(a)+G(b)=G(c)\), positivity and monotonicity of \(G\) force \(a,b<c\). Monotonicity and positivity of \(F\) then give \(F(a)=F(b)=1\), so (E) holds. Consequently the complete solution set is exactly
\[
\boxed{F(c)=1\quad\text{and}\quad G(a)+G(b)=G(c).}
\]
The only use of FLT is to eliminate common plateau heights \(d\ge2\); the plateau theorem itself is unconditional.

## Sharp examples and boundaries

- \(G(n)=n\), \(F(n)=n\): the classification would require \(c=1\) and \(a+b=1\), impossible. This recovers the original no-positive-solution result.
- \(G(n)=n^2\), \(F\equiv1\): solutions are exactly Pythagorean triples, e.g. \((3,4,5)\).
- \(G(n)=n^3\), \(F\equiv1\): no solutions, by FLT.
- \(G(n)=2^n\), \(F\equiv1\): the residual equation \(2^a+2^b=2^c\) has exactly \(a=b,\ c=a+1\).
- Positivity of \(F\) is necessary. If \(F(1)=0\), \(F(n)=1\) for \(n\ge2\), and \(G(n)=n\), then \((a,b,c)=(2,1,2)\) gives \(1+1=2\).

## Formal verification and scope

The Lean source is [MonotoneBasePlateau17.lean](../sims/MonotoneBasePlateau17.lean), blob \`8acacd81a7dda91ad7c5fc9deccf7681cfcde2a8\`, checked locally with Lean 4.36.0-rc2. The declarations \`power_gap_strict\`, \`monotone_base_plateau\`, and \`full_classification\` all pass kernel checking with only \`propext\` and \`Quot.sound\`. The full classification takes the standard Fermat statement as an explicit hypothesis; the file does not claim to formalize or prove FLT.

This extends the Director's one-scale plateau theorem from \(G(n)=n\) to two independent nondecreasing positive integer scales \(F,G\), including arbitrary base plateaus. It is a companion theorem, not another solution count for MO 518550. Literature novelty for this broader family has not yet been assessed.
