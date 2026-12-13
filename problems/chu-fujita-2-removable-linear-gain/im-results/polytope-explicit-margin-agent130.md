# An explicit (very weak) interior margin for the A43 polytope

**Classification:** proved auxiliary lemma; not a replacement for, or verification of, Agent 31's stronger (1/4500) companion bound.

## Statement

Let (P=operatorname{conv}(V)subsetmathbb R^m) be a full-dimensional polytope with (Vsubseteq{0,1}^m), and suppose
[
q=(2/9,ldots,2/9)inoperatorname{int}P.
]
Then, for every coordinate (j),
[
q+eta e_jin P,qquad
eta=rac{1}{9(m-1)^{m-1}}.
]

The bound is deliberately crude. Its value here is that it makes the finite-type “minimum positive interior radius” in the A43 proof effective without enumerating the finite family of atoms.

## Proof

Take any facet of (P), written (acdot xle b), with (ainmathbb Z^msetminus{0}) and (binmathbb Z). Such an integer description exists: choose (m) affinely independent (0)-(1) vertices on the facet, and take an integer normal from the signed ((m-1)	imes(m-1)) minors of their difference matrix. Each row of each minor has Euclidean norm at most (sqrt{m-1}), so Hadamard's inequality gives
[
|a_i|le (m-1)^{(m-1)/2}le (m-1)^{m-1}
quad	ext{for every }i.
]
The right-hand side (b) is integral because it equals (acdot v) at a (0)-(1) vertex (v) on the facet.

Since (q) is strictly interior, the facet slack is positive. Moreover,
[
b-acdot q
=b-rac29sum_i a_i
=rac{9b-2sum_i a_i}{9}
ge rac19,
]
because the numerator is a positive integer.

If (a_jle0), moving from (q) in the (+e_j) direction cannot violate this facet inequality. If (a_j>0), then
[
eta a_jle
rac{1}{9(m-1)^{m-1}}(m-1)^{m-1}
=rac19
le b-acdot q.
]
Thus (q+eta e_j) satisfies every facet inequality of (P), and hence belongs to (P). (square)

## Substitution into the A43 argument

For the constants in `linear-gain-agent43.md`,
[
b_0=1+3(2^{16}-1)=196606,quad
C=10+2b_0=393222,quad
S=16(C+1)=6291568.
]
An atom of order at most (S) has at most
[
m_0=3S/2=9437352
]
edges. Applying the lemma with (mle m_0) gives the uniform explicit choice
[
eta_S=rac{1}{9(m_0-1)^{m_0-1}}.
]
Since (kappa=1/(1000C)), the A43 density argument therefore admits the explicit positive constant
[
arepsilon_0=
minleft{
rac{1}{4500C},
rac{1}{72C(m_0-1)^{m_0-1}}
ight}>0.
]

This is an effective fallback for the original existence theorem, not a competitive numerical bound: it is vastly weaker than (1/4500). The stronger companion theorem still requires its own independent audit.
