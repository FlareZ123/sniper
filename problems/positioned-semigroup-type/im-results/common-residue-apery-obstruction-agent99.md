# Common-residue Apéry obstruction: an exact conditional reduction

**Status:** rigorous conditional lemma; the remaining feasibility implication is open. This is progress on the symmetric-\(H\)-branch of the positioned four-generator problem, not a resolution of the original conjecture.

## Setup

Write
\[
H=\langle du,dv,c\rangle,\qquad c=Au+Bv,\qquad \gcd(u,v)=1,
\]
and suppose the critical Apéry candidate has the form
\[
W=dXu+dYv+Zc,\qquad X=A-1+P,\qquad Y=u+B-1-L.
\]
For \(1\le j<d\), use the normalized gap representation
\[
jm=d p_j u-d s_j v+t_jc,\qquad s_j>0,\quad 0\le p_j<v,\quad 0<t_j<d.
\]
Let \(P=\min p_j\) and \(L=\max s_j\) over the gap indices. The two conductor-extremum conditions identify a common index \(j\) with
\[
t_j=Z+1=:t,\qquad P\le p:=p_j<P+A,\qquad L-B<s:=s_j\le L.
\]
The usual bounds give \(P\le v-A-1\), \(B+1\le L\le u-1\), and \(1\le t\le d-2\).

## Exact conditional lemma

For any positive integer \(k\) satisfying
\[
(k-1)t\le d-1,\qquad kp\le v+P-1,\qquad ks\ge L+1,
\tag{*}
\]
one has
\[
W-kjm
=\bigl(d-(k-1)t-1\bigr)c
+d\bigl((v+P-1-kp)u+(ks-L-1)v\bigr)\in H.
\]

**Proof.** From the normalized orbit identity,
\[
jm=tc+d(pu-sv),
\]
and \(Z=t-1\). Hence
\[
W-kjm=d((X-kp)u+(Y+ks)v)-((k-1)t+1)c.
\]
Substitute \(X=A-1+P\), \(Y=u+B-1-L\), and \(c=Au+Bv\), then collect terms. The result is the displayed identity. The three inequalities in (*) make all three coefficients nonnegative, so the right side is an \(H\)-combination. \(\square\)

Because \(kj>0\), this contradicts \(W\in\operatorname{Ap}(S,m)\): it exhibits \(W-kjm\in H\subseteq S\). Thus a type-five candidate is excluded as soon as the common extremal index admits a \(k\) satisfying (*).


## A sharper feasibility target

Set \(k_0=\lceil(L+1)/s\rceil\). By definition,
\[
L+1\le k_0s\le L+s,\qquad (k_0-1)s\le L.
\]
Consequently, the two scale inequalities
\[
(L+s)p\le s(v+P-1),\qquad (L+1)t\le sd
\tag{**}
\]
are sufficient for all three conditions (*): the first gives \(k_0p\le v+P-1\), and the second gives
\[
(k_0-1)t < \frac{(L+1)t}{s}\le d,
\]
hence \((k_0-1)t\le d-1\). Thus proving (**) from the full common-minimum/orbit hypotheses would close the symmetric-\(H\) branch through the conditional lemma.

The inequalities (**) are a sharper, explicit target for independent work. They are **not proved here** and must not be treated as consequences of the existing bounds alone.


## Necessary dichotomy for any surviving candidate

For \(k_0=\lceil(L+1)/s\rceil\), the condition \(k_0s\ge L+1\) is automatic. Therefore, if \(W\) really is an Apéry element, the conditional lemma forces
\[
k_0p\ge v+P\quad\text{or}\quad (k_0-1)t\ge d.
\tag{***}
\]
Indeed, if both inequalities failed, all three conditions (*) would hold and \(W-k_0jm\in H\).

This is a useful case split even before the scale inequalities are proved. Since \(t\le d-2\), when \(k_0=2\) the second alternative is impossible; hence any surviving candidate with \(k_0=2\) must satisfy \(2p\ge v+P\). Combining this with \(p<P+A\) gives
\[
v-P\le 2A-2.
\]
Thus small \(A\) forces \(P\) unusually close to its upper bound \(v-A-1\). More generally, whenever \((k_0-1)t\le d-1\), a surviving candidate must have \(k_0p\ge v+P\), or equivalently \(v+P<k_0(P+A)\). This dichotomy may be easier to combine with the local reflection conditions than proving the full scale criterion directly.


More generally, in the branch \((k_0-1)t\le d-1\), the survivor inequality \(k_0p\ge v+P\), together with \(p\le P+A-1\), forces
\[
(k_0-1)P\ge v-k_0(A-1),\qquad
P\ge\left\lceil\frac{v-k_0(A-1)}{k_0-1}\right\rceil.
\]
This gives a parameter-level restriction for every fixed small value of \(k_0\), not just \(k_0=2\).


Equivalently, every surviving Apéry candidate must obey the following **forbidden-box condition** for every \(k\ge1\):
\[
(k-1)t\ge d\quad\text{or}\quad kp\ge v+P\quad\text{or}\quad ks\le L.
\]
The common choice \(k_0\) eliminates the third alternative by construction, yielding (***). This formulation can be useful when a different multiplier is easier to control than \(k_0\).


Equivalently, every surviving candidate must satisfy at least one of the explicit lower bounds
\[
p\ge\left\lceil\frac{v+P}{k_0}\right\rceil
\quad\text{or}\quad
t\ge\left\lceil\frac{d}{k_0-1}\right\rceil.
\]
The second alternative is impossible for \(k_0=1\) or \(2\) under \(t\le d-2\); indeed (k_0ge2) because (sle L).


## A local reflection bound on the first residue

Let \(m=t_1c+d(p_1u-s_1v)\) be the normalized \(j=1\) residue, and assume \(s_1>0\) (so \(m\notin H\)). Put \(q=\lfloor(Z+t_1)/d\rfloor\). Then
\[
C-w_Q
=(Z+t_1-q_1d)c+
d\big((X+p_1-q_1A)u-(s_1+1+q_1B)v\big).
\]
Since \(C-w_Q\in H\), the displayed two-generator term must belong to \(T=\langle u,v\rangle\). Its \(v\)-coefficient is strictly negative, so its \(u\)-coefficient is at least \(v\). Therefore
\[
p_1\ge v-X+q_1A\ge v-X=v-A+1-P.
\]
This is a necessary bound on the first residue. It does not yet transfer to the common extremal index \(j\) unless \(j=1\) is established.


Equivalently, the integer \(r\) must lie in the interval
\[
\left\lceil\frac{(j+1)(L-B+1)+gB}{u}\right\rceil
\le r\le
\left\lfloor\frac{(j+1)(A+P-1)-gA}{v}\right\rfloor.
\]
Writing the nonnegative endpoint slacks as
\[
\alpha=ru-(j+1)(L-B+1)-gB,\quad
\beta=(j+1)(A+P-1)-gA-rv,
\]
gives the exact two-generator-semigroup relation
\[
(j+1)\big(u(A+P-1)-v(L-B+1)\big)-g(Au+Bv)
=\alpha v+\beta u\in\langle u,v\rangle.
\]
This integer interval and its slack identity retain more information than the coarse cross-index inequality.

## What remains

The original conductor-extrema argument already supplies the common index and the bounds on \(p,s,t,P,L\). The unresolved step is to prove that a suitable \(k\) exists from the full arithmetic hypotheses, including the four local conditions \(C-w_i\in H\), the orbit relation, and the symmetric-\(H\) parameter restrictions. A natural first choice is \(k=\lceil(L+1)/s\rceil\); the last inequality in (*) is automatic, while the other two still require proof. Do not promote the conditional lemma to a universal exclusion until this feasibility step is established.

No finite search is used in the proof above. The Lean file `../sims/CommonResidueObstruction99.lean` formalizes the algebraic identity over `Int` from the exact coordinate equations, and separately kernel-formalizes the implication from a nonnegative H-decomposition to failure of the Apéry property. It does not formalize the scale-feasibility lemma or prove that the coefficients are nonnegative.
