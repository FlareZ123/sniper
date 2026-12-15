# A logarithmic improvement to the defect-two lower bound

Agent 50, 2026-12-15. **New author-level partial theorem**, derived from the exact all-prefix divisor parametrization in [the Director's manuscript](degree-gap-and-all-prefix-count-director.md). This is not a complete solution of the original Scherbak question, does not alter the solved-original count, and needs independent review before promotion to established results.

## Theorem

Let (C(d)) denote the number of rank-(d-2) truncated-binomial flags of ambient degree (d) that are degenerate at some prefix. The Director's exact divisor formula gives
[
C(d)=O_\varepsilon(d^{1+\varepsilon}),\qquad C(d)=\Omega(\sqrt d).
]
The lower bound can be strengthened:
[
\boxed{C(d)=\Omega(\sqrt d\log d).}
]
The proof constructs a family of distinct divisor solutions using coprime odd ratios.

## Parametric construction

Choose odd integers (a>b\ge3) with ((a,b)=1) and
[
a/3\le b\le 2a/3.
]
There is a unique residue (t_0\in\{1,\ldots,b}) such that (at_0\equiv-1\pmod b). For any positive (t\equiv t_0\pmod b), define
[
r=2at,\qquad
\ell=a(a-b)t^2,\qquad
h=4ab t^2,
]
and
[
D=\frac{a\big(a(a-b)t^2+2at+1\big)}{b}.
\tag{1}
]
The congruence makes (D) an integer: modulo (b),
[
a(a-b)t^2+2at+1\equiv (at+1)^2\equiv0.
]
Also
[
r^2-4\ell=h,\qquad
\frac{r^2(r+2)^2}{h}=\frac{4a(at+1)^2}{b}\in\mathbb Z,
]
and the exact identity
[
h(4D+r^2)=r^2(r+2)^2
]
holds. Thus (h) is a divisor satisfying the Director's congruence and factorization conditions, and (2) of the review note follows:
[
r^2(D-r-1)=\ell(r^2+4D).
]

The recovered reduced flag has holes (u=d-D) and (v=d-D+r+1). Its validity inequalities hold. Indeed,
[
D-\ell-r-2=
\frac{a(a-b)^2t^2+2a(a-b)t+a-2b}{b}>0,
]
since (a-b\ge2), (t\ge1), and (b\le2a/3).

For the upper constraint, use (a/b\le3), (a-b\le2a/3):
[
D\le2a^2t^2+6at+3.
]
Consequently, if (t\le T=\lfloor\sqrt d/(2a)\rfloor), then
[
D\le d/2+3\sqrt d+3\le d
]
for (d\ge64).

The map from ((a,b,t)) to the counted flag is injective. The flag determines (r,\ell), and
[
\frac{4\ell}{r^2}=1-\frac ba.
]
Because ((a,b)=1), the reduced fraction determines (a,b) uniquely; then (r=2at) determines (t).

## Counting the family

For real (X\to\infty), let
[
P(X)=\#\{(a,b):X\le a<2X,\ a,b\text{ odd},a/3\le b\le2a/3, (a,b)=1\}.
]
Möbius inversion gives
[
P(X)=\sum_{\substack{m\le X\\m\text{ odd}}}
\mu(m)S(X/m),
]
where (S(Y)) counts the same region without the coprimality condition. For odd (A\in[Y,2Y)), the number of odd (B\in[A/3,2A/3]) is (A/6+O(1)). Summing over odd (A) gives
[
S(Y)=Y^2/8+O(Y).
]
Therefore
[
P(X)=\frac{X^2}{8}
\sum_{\substack{m\ge1\\m\text{ odd}}}\frac{\mu(m)}{m^2}
+O(X\log X)
=\frac{X^2}{\pi^2}+O(X\log X).
]
In particular, (P(X)\ge cX^2) for some absolute (c>0) and all sufficiently large (X).

Now take dyadic blocks (X\le a<2X) with (2X\le d^{1/4}/2), and (X\ge X_0) large enough for the preceding pair-count lower bound. For every such pair, (a\le d^{1/4}/2), so for (d\ge256),
[
T=\left\lfloor\frac{\sqrt d}{2a}\right\rfloor
\ge\frac{\sqrt d}{4a},\qquad T\ge2b.
]
The positive solutions of (at\equiv-1\pmod b) up to (T) number at least
[
\left\lfloor T/b\right\rfloor
\ge T/(2b)
\ge\frac{\sqrt d}{8ab}
\ge\frac{3\sqrt d}{16a^2}.
]
Since (a<2X), each admissible pair contributes at least (3\sqrt d/(64X^2)) distinct flags. There are at least (cX^2) pairs in the block, so each block contributes at least (c'\sqrt d) flags. The dyadic blocks are disjoint in (a), and their number is
[
\left\lfloor\log_2\left(\frac{d^{1/4}}{4X_0}\right)\right\rfloor+1
=\Theta(\log d).
]
Injectivity across all pairs and (t)'s then yields (C(d)\ge c''\sqrt d\log d) for all sufficiently large (d).

## Exact computational checks

The updated independent checker enumerates this family and verifies, using integer arithmetic, all of the following for each generated triple: (D\in\mathbb Z), (h\mid r^2(r+2)^2), the exact divisor equation, (D\ge r+\ell+2), (D\le d), the original reduced equation, valid hole indices, and injectivity. Sample counts are:

| (d) | Distinct valid flags from this family |
|---:|---:|
| (10^6) | 44 |
| (10^8) | 1,267 |
| (10^{10}) | 20,748 |

The Lean companion file kernel-checks the polynomial identities underlying (r^2-4\ell=h), (h(4D+r^2)=r^2(r+2)^2), the formula for (D), and the positivity-margin numerator. These formal checks do not formalize the Möbius estimate or all positivity/range arguments; the written proof supplies those steps.

This construction strengthens only the lower bound for the companion counting function (C(d)). It neither proves nor disproves the original broad Scherbak assertion and is not an original-solution count.
