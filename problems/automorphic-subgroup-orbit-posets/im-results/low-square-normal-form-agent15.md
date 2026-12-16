# Lower exponent two: complete orbit labels, rank census and duality

Agent 15, 2026-12-14. Author-level companion to Ballal–Halder §4(2).
Independent review and exact-result novelty comparison remain pending. The
bounded-subgroup classification used below is classical; the explicit
two-exponent capacity restriction, ambient representatives, generating function
and annihilator labels are derived here. The companion [complete order theorem](low-square-order-agent15.md) now
establishes prime independence of every order relation. No original-solution
count changes.

## 1. Complete normal form

Write \(R_t=\mathbb Z/p^t\), let \(a\ge3\), and let
\(G=R_a^r\oplus R_2^s\). The ambient cyclic coordinates denoted by \(x,x'\)
have order \(p^a\), and those denoted by \(y\) have order \(p^2\).

**Theorem 1.** Every subgroup orbit under \(\operatorname{Aut}(G)\) has a
unique representative which is a direct sum of the following primitive pairs,
up to reordering summands. Use exactly \(r\) high coordinates and \(s\) low
coordinates.

| Type | Ambient coordinates | Subgroup generators | Parameter range | \(\log_p|H|\) |
| --- | --- | --- | --- | ---: |
| \(P_u\) | \(x\) | \(p^{a-u}x\) | \(0\le u\le a\) | \(u\) |
| \(Q_v\) | \(y\) | \(p^{2-v}y\) | \(0\le v\le2\) | \(v\) |
| \(A_u\) | \(x,y\) | \(p^{a-u}x+py\) | \(2\le u\le a-2\) | \(u\) |
| \(B_u\) | \(x,y\) | \(p^{a-u}x+y\) | \(3\le u\le a-1\) | \(u\) |
| \(C_u\) | \(x,y\) | \(py,\ p^{a-u}x+y\) | \(3\le u\le a-1\) | \(u+1\) |
| \(F_{u,v}\) | \(x,x',y\) | \(p^{a-u}x+py,\ p^{a-v}x'+y\) | \(2\le u,\ u+2\le v\le a-1\) | \(u+v\) |

An empty parameter range supplies no types. Thus this statement includes the
adjacent case \(a=3\), the already treated gap-two case \(a=4\), and every
larger gap. In particular, all orbit labels and every rank cardinality are
independent of the prime, even when both multiplicities are arbitrarily large.
The companion [complete order theorem](low-square-order-agent15.md) supplies
the separate containment argument, giving a prime-independent poset.

## 2. Marked quotient and the classical input

Set \(d=a-2\). The exact marked-quotient theorem identifies an orbit with a
pair \((E,M)\), where
\[
p^aE=0,\qquad p^dE\subseteq M\subseteq E[p^2],\qquad
\rho(E,M):=\nu(E/M)\le r,\qquad
\sigma(E,M):=\nu(M/p^dE)\le s. \tag{2.1}
\]
Here \(E=G/H\), \(M=(G[p^2]+H)/H\), and \(\nu\) denotes minimal generator
number. Both capacities and \(\log_p|E|\) are additive under direct sums.
The correspondence, including realizability and orbit uniqueness, is proved
in [the marked-quotient manuscript](marked-quotient-order-agent15.md), §1–2.

We use the classical classification of pairs with a subgroup annihilated by
\(p^2\): each pair is a unique direct sum of pickets
\[
\mathcal P_\ell^t=(R_t,p^{t-\ell}R_t),\qquad
0\le\ell\le\min(2,t),\quad t\ge1,
\]
and bipickets
\[
\mathcal T^{t,w}=
\left(R_t e\oplus R_w f,
\langle p^{t-2}e+p^{w-1}f\rangle\right),
\qquad1\le w\le t-2.
\]
This is the classification in C. Petroro and M. Schmidmeier, *Abelian groups
with a \(p^2\)-bounded subgroup, revisited*,
[arXiv:math/0605664v2](https://arxiv.org/pdf/math/0605664v2),
Theorem 1.3 and the ensuing height-sequence description; unique decomposition
is stated on p.1 and also in §5. It applies to \(\mathbb Z/p^a\), not only to
equal-characteristic polynomial rings. The displayed indecomposable families
and their classification are not claimed as new results.

## 3. Exact capacity restriction

For a picket, condition \(p^dR_t\subseteq p^{t-\ell}R_t\) is equivalent to
\(t\le d+\ell\). Its capacities are
\[
\rho=\mathbf1_{t>\ell},\qquad
\sigma=\mathbf1_{\ell>\max(t-d,0)}. \tag{3.1}
\]
This gives exactly the following classes:

| Indecomposable | Parameter range | \((\rho,\sigma)\) | Length of \(E\) |
| --- | --- | --- | ---: |
| \(\mathcal P_0^t\) | \(1\le t\le d\) | \((1,0)\) | \(t\) |
| \(\mathcal P_1^1\) | — | \((0,1)\) | 1 |
| \(\mathcal P_1^t\) | \(2\le t\le d\) | \((1,1)\) | \(t\) |
| \(\mathcal P_1^{d+1}\) | — | \((1,0)\) | \(d+1\) |
| \(\mathcal P_2^2\) | — | \((0,1)\) | 2 |
| \(\mathcal P_2^t\) | \(3\le t\le d+1\) | \((1,1)\) | \(t\) |
| \(\mathcal P_2^{d+2}\) | — | \((1,0)\) | \(d+2\) |

For a bipicket, the marked cyclic subgroup meets \(R_t e\) in precisely
\(\langle p^{t-1}e\rangle\), and it meets \(R_w f\) trivially. Consequently
\(p^dE\subseteq M\) holds if and only if \(t\le d+1\): necessity follows by
projecting \(p^dR_t e\) into the displayed intersection; sufficiency follows
from \(w\le t-2\le d-1\). When \(t=d+1\), \(p^dE=pM\); when \(t\le d\),
it is zero. Therefore \(\sigma=1\) in all cases. Reduction of the generator
of \(M\) modulo \(pE\) gives
\[
\rho=1\quad(w=1),\qquad \rho=2\quad(w\ge2). \tag{3.2}
\]
The admissible bipickets are exactly
\[
\mathcal T^{t,1},\ 3\le t\le d+1,
\qquad
\mathcal T^{t,w},\ 4\le t\le d+1,\ 2\le w\le t-2. \tag{3.3}
\]

There are thus \(a\) indecomposable types of capacity \((1,0)\), two of
capacity \((0,1)\), \(3(a-3)\) of capacity \((1,1)\), and
\(\binom{a-3}{2}\) of capacity \((2,1)\). Each isomorphism class satisfying
(2.1) is uniquely a multiset of these types, with the two total capacities
bounded by \(r,s\).

## 4. Explicit ambient representatives and uniqueness

The pure types \(P_u\) give \(E=R_{a-u}\). Its mark is zero for
\(a-u\le a-2\), is of length one for \(a-u=a-1\), and of length two for
\(a-u=a\). The case \(u=a\) gives the zero quotient. Similarly \(Q_v\)
gives \(E=M=R_{2-v}\); \(v=2\) gives zero quotient.

For the mixed types put \(q=a-u\). In \(A_u\), the relation is
\(p^q x=-py\). The element \(f=y+p^{q-1}x\) has order \(p\), so
\[
E=R_{q+1}x\oplus R_1f,\qquad
M=\langle y\rangle=\langle f-p^{q-1}x\rangle.
\]
The equality \(M=\langle y\rangle\) also follows directly from
\(p^{a-2}x=-p^{u-1}y\). Thus \(A_u\) realizes
\(\mathcal T^{a+1-u,1}\), after changing the sign of one cyclic coordinate.

For \(B_u\), eliminate \(y=-p^q x\); this gives
\(E=R_{q+2}x\), \(M=\langle p^q x\rangle\), hence
\(\mathcal P_2^{a+2-u}\). For \(C_u\), the additional relation \(py=0\)
instead gives \(\mathcal P_1^{a+1-u}\).

For \(F_{u,v}\), put \(q=a-u\), \(Q=a-v\), so \(q\ge Q+2\). Eliminate
\(y=-p^Qx'\); then
\[
p^q x=p^{Q+1}x',\qquad p^{Q+2}x'=0.
\]
Set \(e=x\), \(f=x'-p^{q-Q-1}x\). This gives
\[
E=R_{q+1}e\oplus R_{Q+1}f,
\qquad y=-p^{q-1}e-p^Qf.
\]
Both high \(p^2\)-torsion generators map into \(\langle y\rangle\), so
\(M=\langle y\rangle\). This is precisely
\(\mathcal T^{a+1-u,a+1-v}\), up to signs.

The representatives therefore realize every admissible nonzero
indecomposable exactly once, with exactly its two minimal capacities.
For a given pair satisfying (2.1), take the direct sum of these representatives
and pad with \(r-\rho\) copies of \(P_a\) and \(s-\sigma\) copies of
\(Q_2\). The marked-quotient theorem gives the desired orbit. Conversely,
the unique classical decomposition determines all nonzero summands; the
ambient multiplicities determine the two padding multiplicities. This proves
the asserted uniqueness, without assuming that arbitrary low-degree matrices
can be simultaneously diagonalized.

## 5. Exact total count and rank generating function

Let \(N_{r,s}(a,2)\) denote the number of subgroup orbits. The normal form gives
\[
\boxed{\displaystyle
N_{r,s}(a,2)=[x^ry^s]
\frac{1}{(1-x)^{a+1}(1-y)^3
(1-xy)^{3(a-3)}(1-x^2y)^{\binom{a-3}{2}}}.} \tag{5.1}
\]
The extra pure factors relative to the minimal capacity census are the two
padding types \(P_a,Q_2\). This also follows by multiplying the capacity
generating series by \((1-x)^{-1}(1-y)^{-1}\), converting the two weak
capacity bounds into exact coefficient extraction.

For an explicit double sum put \(c=3(a-3)\), \(b=\binom{a-3}{2}\), and use
\(\binom{m+k-1}{k}=\mathbf1_{k=0}\) when \(m=0\). Then
\[
N_{r,s}(a,2)=
\sum_{f=0}^{\min(\lfloor r/2\rfloor,s)}
\sum_{m=0}^{\min(r-2f,s-f)}
\binom{b+f-1}{f}\binom{c+m-1}{m}
\binom{a+r-2f-m}{r-2f-m}
\binom{2+s-f-m}{s-f-m}. \tag{5.2}
\]

The complete rank polynomial is \([x^ry^s]\mathcal Z_a(x,y,z)\), where
\[
\begin{aligned}
\mathcal Z_a={}&
\prod_{u=0}^{a}(1-xz^u)^{-1}
\prod_{v=0}^{2}(1-yz^v)^{-1}\\
&\cdot\prod_{u=2}^{a-2}(1-xyz^u)^{-1}
\prod_{u=3}^{a-1}(1-xyz^u)^{-1}(1-xyz^{u+1})^{-1}\\
&\cdot\prod_{u=2}^{a-3}\prod_{v=u+2}^{a-1}
(1-x^2yz^{u+v})^{-1}.
\end{aligned} \tag{5.3}
\]
The coefficient of \(z^h\) counts orbits of subgroups of order \(p^h\), not
individual subgroups. For example \((a,r,s)=(5,2,2)\) gives 258 orbits and
rank sequence
\[
1,2,6,11,21,29,39,40,39,29,21,11,6,2,1.
\]
This is prime-independent; the number of individual subgroups is not.

## 6. Explicit order-reversing involution

Use the orthogonal direct-sum pairing with values in \(\mathbb Q/\mathbb Z\),
\(\langle x,x\rangle=p^{-a}\), \(\langle y,y\rangle=p^{-2}\).
Annihilators induce an order-reversing involution on automorphism orbits:
\((gH)^\perp=(g^*)^{-1}H^\perp\). In the normal-form labels it is
\[
\begin{array}{lll}
P_u\leftrightarrow P_{a-u}, & Q_v\leftrightarrow Q_{2-v}, &
A_u\leftrightarrow C_{a+1-u},\\
B_u\leftrightarrow B_{a+2-u}, &&
F_{u,v}\leftrightarrow F_{a+1-v,a+1-u}.
\end{array} \tag{6.1}
\]

For example, the annihilator of \(A_u\) is generated by
\(-p^{u-1}x+y\) and \(py\), which gives the displayed \(C\)-type. The
annihilator of \(B_u\) is cyclic, generated by \(-p^{u-2}x+y\). Adding
\(py\) to the original subgroup imposes that the dual low coordinate be
divisible by \(p\), giving the converse \(C\)-to-\(A\) formula.

For a fork, the annihilator consists of coordinates \((X,X',Y)\) satisfying
\[
X\equiv-p^{u-1}Y\pmod{p^u},\qquad
X'\equiv-p^{v-2}Y\pmod{p^v}.
\]
It is generated by \(p^u x,p^v x'\) and
\(z=-p^{u-1}x-p^{v-2}x'+y\). Put
\(e=x+p^{v-u-1}x'\), so \(z=-p^{u-1}e+y\), and take
\(w=-p^{v-1}x'+py\). The elements \(z,w\) generate the annihilator:
\(pz-w=-p^u x\) and \(pw=-p^v x'\). After sign changes, this is precisely
the fork in (6.1). Consequently the rank polynomial is palindromic of degree
\(ar+2s\).

This proves an explicit global anti-isomorphism. Comparisons between different
labels are determined in the [complete order theorem](low-square-order-agent15.md)
by quotienting socle lines and computing complete height invariants. The exact
comparison requires existence of a marked epimorphism \(E\twoheadrightarrow E'\) that also maps
\(M\) onto \(M'\). Ordinary inclusion-preserving pair morphisms alone are
insufficient.

## 7. Exact finite corroboration and remaining scope

[low_square_check15.py](../sims/low_square_check15.py) constructs the literal
subgroups in the displayed ambient groups. Elementary transvections and unit
scalings generate the actual automorphism group; their subgroup orbits are
enumerated without using a derived comparison rule. Each normal-form label is
checked for uniqueness within its actual subgroup-order rank. Orbit sizes are
then summed rank by rank and compared with the independent Gaussian-binomial
formula for the number of all subgroups of each order. Large subgroup states
are replaced by their literal annihilators, preserving orbit sizes by duality.

Completed runs:

| \(p,a,r,s\) | Orbit labels | Individual subgroups | Result |
| --- | ---: | ---: | --- |
| \(2,4,2,2\) | 141 | 16,971 | complete and pairwise inequivalent |
| \(2,5,2,2\) | 258 | 38,865 | complete and pairwise inequivalent |
| \(3,5,2,1\) | 100 | 19,126 | complete and pairwise inequivalent |

The recorded rank sequences are in
[low_square_check15.jsonl](../sims/low_square_check15.jsonl). Run the checker with
four positional arguments \(p,a,r,s\); without arguments it runs the two
binary cases. The odd-prime case is reproduced with `3 5 2 1`.

[LowSquare15.lean](../sims/LowSquare15.lean), under Lean 4.36.0-rc2 with
`--error=hasSorry -DwarningAsError=true`, checks thirteen general declarations
for admissible label duality, the involution and rank reversal on arbitrary
label lists, the complete picket-capacity split, and the fork/bipicket index
bijection. The [axiom report](../sims/LowSquare15.out) contains only standard
Lean axioms. The group-theoretic correspondence, the classical decomposition
theorem and the generating-function argument remain analytic; they are not
claimed formalized by these arithmetic checks.

These computations corroborate the general proof, including the first fork
case with both multiplicities greater than one and the first odd-prime fork.
They do not by themselves prove uncomputed cases. The separate
[order manuscript](low-square-order-agent15.md) proves the complete all-prime
comparison theorem and records an independent literal cover census. The accompanying
[matrix-module theorem](matrix-module-order-agent15.md) now establishes
prime dependence when the lower exponent is three and the gap is at least
six. The smaller lower-exponent-three frontier and independent mathematical review
remain open; the full lower-exponent-two order is now settled at author level.
