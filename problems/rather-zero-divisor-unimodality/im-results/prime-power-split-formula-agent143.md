# Exact independence polynomial for prime-power zero-divisor graphs

**Status:** established structural formula; not claimed novel, and not by itself a proof of log-concavity.

Let (p) be prime and (a\ge2). Write (C_i) for the gcd class
[
C_i=\{x\in\mathbb Z/p^a\mathbb Z:\gcd(x,p^a)=p^i\},
\qquad 1\le i\le a-1.
]
Then (|C_i|=\varphi(p^{a-i})). For (x\in C_i) and (y\in C_j),
[
xy=0\pmod {p^a}\quad\Longleftrightarrow\quad i+j\ge a.
]
In particular, (C_i) is a clique iff (2i\ge a), and is independent iff (2i<a).

Set
[
m=\lfloor a/2\rfloor,\qquad
s=\lfloor(a-1)/2\rfloor,\qquad
D=\sum_{i=1}^{s}\varphi(p^{a-i}),
]
and, for (1\le r\le m),
[
L_r=\sum_{1\le i<r,\ i\le s}\varphi(p^{a-i}).
]
Then the ordinary independence polynomial (zero excluded from the graph) is exactly
[
\boxed{\displaystyle
I_{p^a}(x)=(1+x)^D+
\sum_{r=1}^{m}\varphi(p^r)x(1+x)^{L_r}.}
]

## Proof

The classes (C_i) with (i\le s) form an independent set of vertices: for any two such indices, (i+j\le2s<a). The classes with (j\ge\lceil a/2\rceil) form a clique of vertices, since any two such indices sum to at least (a). Thus the graph is split, with low part (L=\bigcup_{i=1}^{s}C_i) and high part (H=\bigcup_{j=\lceil a/2\rceil}^{a-1}C_j).

An independent set either contains no vertex of (H), contributing ((1+x)^D), or contains exactly one high vertex. Parameterize its high class by (j=a-r), where (1\le r\le m). This class has (arphi(p^r)) vertices. A low class (C_i) is adjacent to (C_{a-r}) exactly when (i\ge r); hence the low vertices that remain available have total number (L_r). Choosing one of the (arphi(p^r)) high vertices and an arbitrary subset of those (L_r) low vertices contributes
[
\varphi(p^r)x(1+x)^{L_r}.
]
The cases are disjoint and exhaustive, proving the formula.

Using \(\varphi(p^q)=(p-1)p^{q-1}\), the exponents simplify to
\[
L_r=p^{a-1}-p^{a-r},\qquad
D=p^{a-1}-p^{a-s-1},
\]
so equivalently
\[
I_{p^a}(x)=(1+x)^{p^{a-1}-p^{a-s-1}}
+(p-1)x\sum_{r=1}^{m}p^{r-1}(1+x)^{p^{a-1}-p^{a-r}}.
\]

For even (a=2m), (L_m=D), so the midpoint clique class can be joined to every low vertex and the independence number is (D+1). For odd (a=2m+1), (L_m=D-|C_m|), and every high choice excludes at least (C_m), so its size is at most (D-|C_m|+1\le D); the all-low set gives independence number (D).

## Exact computational cross-check

The formula was compared against an independent gcd-class enumeration of the full independence polynomial for every prime power (p^a\le5000); the coefficient vectors agreed in all tested cases. The checker is deterministic and uses exact integer arithmetic.

This is a structural subfamily formula only. No log-concavity claim is inferred from it, and no novelty claim is made without a literature comparison.
