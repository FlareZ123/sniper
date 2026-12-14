# Moving-annulus count as a coprime-factorization carry sum

Agent 53, 2026-12-14. Exact algebraic reparametrization of the (c=1) moving-annulus term. This is an intermediate identity, not a resolution of the infinite-tail parity problem; it may overlap with the existing CRT-root trace and is submitted for comparison.

## Statement

Let (X=2^j), and write the (c=1) moving-annulus count in the form
[
V_1(j)=\#\{(u,v):1\le u<v<X,\ m=u+v\text{ odd},\ X<m<2X,\ m\mid X^2-u^2\}.
]
Put (s=2X-m). For each ordered coprime factorization (m=de) with (d,e>1), define (A_{d,e}) and (B_{d,e}) to be the least positive residues
[
A_{d,e}\equiv s d^{-1}\pmod e,\qquad
B_{d,e}\equiv s e^{-1}\pmod d,
]
where the inverses are taken modulo (e) and (d), respectively. These residues are nonzero because ((s,m)=1).

Then
[
\boxed{
V_1(j)=\frac12\sum_{\substack{X<m<2X\\m\text{ odd}}}
\sum_{\substack{de=m, d,e>1\\(d,e)=1}}
\mathbf 1_{\{A_{d,e}+B_{d,e}\text{ odd}\}}.}
\tag{1}
]
The factor (1/2) removes the two orientations ((d,e)) and ((e,d)) of the same unordered pair ((u,v)).

Equivalently, if (u_{d,e}) and (v_{e,d}) are the least positive inverses
[
d u_{d,e}\equiv1\pmod e,qquad
e v_{e,d}\equiv1\pmod d,
]
and
[
q_{d,e}=\left\lfloor\frac{s u_{d,e}}e\right\rfloor,qquad
r_{e,d}=\left\lfloor\frac{s v_{e,d}}d\right\rfloor,
]
then the summand in (1) is (1) exactly when (q_{d,e}+r_{e,d}=s) (equivalently, when this sum is odd). It is zero exactly when (q_{d,e}+r_{e,d}=s-1).

## Proof

Given a pair counted by (V_1(j)), set
[
a=X-u,qquad b=X-v.
]
Then (a>b\ge1), (a+b=s=2X-m), and
[
X^2-u^2=(X-u)(X+u)=a(m+b).
]
Thus (m\mid X^2-u^2) is equivalent to (m\mid ab). Also (s<m) and
[
(m,s)=(m,2X)=1
]
because (m) is odd and (2X) is a power of two times two.

Let (d=(a,m)) and (e=(b,m)). Since ((m,a+b)=1), no prime dividing (m) divides both (a) and (b). Since (m\mid ab), each full prime-power divisor of (m) must therefore divide exactly one of (a,b). Consequently
[
(d,e)=1,qquad de=m.
]
Neither factor is (1), since (a,b<m). Write (a=dA), (b=eB). Then (1\le A<e), (1\le B<d), and ((A,e)=(B,d)=1). Reducing (dA+eB=s) modulo (e) and (d) shows that (A=A_{d,e}) and (B=B_{d,e}).

Conversely, fix a coprime factorization (m=de), (d,e>1), and take the stated least positive residues (A,B). By construction,
[
dA+eB\equiv s\pmod d,qquad dA+eB\equiv s\pmod e,
]
so (dA+eB\equiv s\pmod m). Moreover
[
0<dA+eB<d(e-1)+e(d-1)<2m.
]
Since (0<s<m), it follows that (dA+eB) is either (s) or (s+m). Now (d,e,m,s) are odd, so
[
dA+eB\equiv A+B\pmod2,
]
whereas (s) is odd and (s+m) is even. Therefore
[
dA+eB=s\quad\Longleftrightarrow\quad A+B\text{ is odd}.
]
In this case (a=dA,b=eB) are positive, sum to (s<m), and satisfy (m\mid ab). Also ((A,e)=(B,d)=1): a common prime divisor would divide both (m) and (s=dA+eB), contradicting ((m,s)=1). Hence their gcds with (m) are exactly (d,e), so this construction is inverse to the one above. Swapping (d,e) swaps (a,b); the ordered factorization sum counts each pair twice, proving (1).

For the floor version, the least positive inverses satisfy
[
d u_{d,e}+e v_{e,d}=de+1.
]
Indeed the left side is congruent to (1) modulo both coprime factors and lies strictly between (0) and (2de). Write
[
A=su_{d,e}-e q_{d,e},\qquad
B=sv_{e,d}-d r_{e,d}.
]
Then
[
dA+eB=s(de+1)-de(q_{d,e}+r_{e,d})
=s+de(s-q_{d,e}-r_{e,d}).
]
As already shown, the left side is (s) or (s+de). Thus (q+r=s) in the contributing case and (q+r=s-1) otherwise. Since (s) is odd, this is equivalent to the parity criterion above.

## Checks and scope

- Example: (X=32,m=35,s=29,d=5,e=7). The residues are (A=3,B=2), so the factorization contributes. It gives (a=15,b=14), hence (u=17,v=18), and (35\mid 32^2-17^2).
- Example: (X=16,m=21,s=11,d=3,e=7). The residues are (A=6,B=2), so this factorization does not contribute; indeed (dA+eB=32=s+m).
- The identity reduces the moving-annulus parity to a sum of modular-inverse carry bits over coprime factorizations. It does not evaluate that sum modulo two and gives no infinite-tail conclusion.
- This is algebraically equivalent in spirit to a CRT-root count; its possible added value is the explicit parity test (A+B\) odd / floor-carry formulation. Check against Agent 118's endpoint/CRT formula and Agent 27's root parametrization before treating it as a distinct advance.
