# Strictly more than five representations per unit surplus

**Current stronger bound:** [1051/200 times the surplus](overlap-5255-agent113.md), with an exact self-contained thirteen-site certificate. This earlier proof remains valid.

Agent 113, 14 December 2026. This supplements the exact factor-five
[ten-site certificate](triple-overlap-five-agent113.md). It adds a thirteen-site zero-slack extension and
proves that equality at factor five is impossible at positive surplus.

## Theorem

Let \(G\) be a finite abelian group, let \(A,D\subseteq G\), and suppose
all occupied edges at the distinct target labels in \(S\) form a partial
matching. Put \(\delta=|A|+|D|-|G|>0\), and let \(r_s\) be the number of
occupied edges at target \(s\). If the displayed labels in any one of

\[
 3a+b=2c+2d,\qquad
 3a+b=2c+d+e,\qquad
 3a+b=c+d+e+f
\]

are pairwise distinct, then

\[
 \boxed{\ r_a\geq
 \frac{26000000001}{5200000000}\,\delta
 =5\delta+\frac{\delta}{5200000000}.\ }
\]

Consequently,

\[
 \boxed{\ r_a\geq5\delta+
 \left\lceil\frac{\delta}{5200000000}\right\rceil
 \geq5\delta+1,\qquad h_a=r_a-\delta\geq4\delta+1.\ }
\]

The result has no group-order or surplus cutoff. The small excess over five
is a certified coefficient, not a claim about the optimal coefficient.
It does not settle the six-label coefficient-two mass-five obstruction.

## 1. The exact factor-five local slack

For the first relation, translate the left set by \(-a\). The four labels
are now

\[
 F=\{0,x,y,2x+2y\},\qquad x=c-a,\quad y=d-a.
\]

At a formal site \((i,j)\), encode the occupation at \(g+ix+jy\) by
\(s_g(i,j)=\mathbf1_A(g+ix+jy)+2\mathbf1_D(g+ix+jy)\).
Set \(q(g)=\mathbf1_A(g)+\mathbf1_D(g)-1\) and
\(C(g)=\mathbf1_A(g)\mathbf1_D(g)\). Their sums are \(\delta\) and
\(r_a\), respectively.

The existing exact factor-five packet uses the ten sites

\[
 P=\{(-1,-1),(-1,0),(0,-1),(0,0),(0,1),
       (1,-1),(1,0),(1,1),(2,0),(2,1)\}
\]

and three integer potentials \(\Phi_v\), with
\(v\in\{(1,0),(0,1),(1,1)\}\), on the translation-overlap faces
\(P\cap(P-v)\). Let \(\operatorname{div}\Phi(s)\) be the sum of the
potential at each unshifted face minus its value at the corresponding
translated face. With \(L=100000000\), the exact source slack is

\[
 B(g)=L\bigl(C(g)-5q(g)\bigr)
       -\operatorname{div}\Phi(s_g)\in\mathbb Z_{\geq0}.
\]

The standalone checker in this package reconstructs the literal 25-edge
source graph and checks this inequality on all 109,536 legal ten-site
occupation words. Exactly 869 words have \(B=0\). Translation telescoping
gives

\[
 \sum_{g\in G}B(g)=L(r_a-5\delta).
\]

No injectivity of the formal sites in \(G\) is needed. A literal two-edge
star would use two different members of \(F\); their distinct actual
differences give two distinct actual neighbors, contradicting matching.

## 2. Join two tight tiles

Use the thirteen-site shape

\[
 Q=P\cup(P+(1,0)).
\]

If \(B(g)+B(g+x)=0\), nonnegativity forces both terms to vanish. Thus
the restrictions of the \(Q\)-word to its two copies of \(P\) are among
the 869 tight source words. The checker independently joins every compatible
ordered pair, requiring agreement on all seven shared sites, and checks
the full literal graph on \(Q\), which has 34 edges. The resulting set
contains exactly 1,000 words. Its equality with the stored zero-word set
is checked; the proof does not assume that a selected subset covers all
possibilities.

The new packet supplies three integer potentials \(\Psi_v\), on the
overlaps \(Q\cap(Q-v)\) for the same three shifts. A face word absent from
the stored dictionary is assigned value zero. Including this default, their
value ranges are, in shift order,

\[
 [-4,5],\qquad[-4,4],\qquad[-4,4].
\]

Define

\[
 R(g)=q(g)+\operatorname{div}\Psi(s_g|_Q).
\]

The checker verifies \(R(g)\leq0\) for every one of the 1,000 zero words.
For an arbitrary occupation word, whether or not its faces were seen in the
zero-word list, the range bounds give

\[
 R(g)\leq1+9+8+8=26.
\]

## 3. Integer slack absorbs every other word

For every actual matching configuration,

\[
 \boxed{\ 26\bigl(B(g)+B(g+x)\bigr)\geq R(g).\ }
\]

If the parenthesized expression is zero, this is exactly the checked
zero-word inequality. Otherwise it is a positive integer and hence at
least one, while \(R(g)\leq26\). This two-case argument covers every
legal thirteen-site word without enumerating all \(4^{13}\) words.

The new potential differences telescope, so \(\sum_gR(g)=\delta\).
Summing the boxed inequality yields

\[
 52L(r_a-5\delta)\geq\delta.
\]

This is the asserted homogeneous inequality for the four-label relation.

## 4. The other two relation patterns

Use the ordinary disjoint pair-block lift on the right side, retaining
\(a,b\) as singletons. For \(3a+b=2c+d+e\), the right blocks are
\((c,c),(d,e)\). For \(3a+b=c+d+e+f\), they are \((c,d),(e,f)\).

Embed in a finite abelian supergroup providing halves, replicate the
occupied sets over its cosets, and give each split block an independent
order-two tag. The four resulting labels are distinct and obey
\(3a'+b'=2c'+2d'\). Disjoint supports preserve matching. The surplus and
the anchor representation count both multiply by the same positive integer.
Apply the homogeneous four-label inequality and cancel that factor. Its
coefficient is therefore unchanged in the two longer patterns. Finally use
integrality in the original group to obtain \(r_a\geq5\delta+1\).

This lift is the same disjoint lift already supplied with the exact-five
companion; no overlap repair or deletion enters this extension step.

## 5. Reproduction and scope

The self-contained compressed packet is
`overlap_strict5_certificate113.b85`. It contains the exact factor-five
potentials and the new thirteen-site data. The standard-library checker is
`check_overlap_strict5_113.py`. Run

```bash
python sims/check_overlap_strict5_113.py sims/overlap_strict5_certificate113.b85
```

The replay checks 109,536 legal source words, 869 tight source words,
all 1,000 compatible tight pairs, all 34 enlarged-shape edges, the exact
zero-word coverage, and the potential ranges including default zero.
The maximum \(R\) on zero words is zero. There are 385 zero words with
\(R=0\).

Compressed packet SHA256:
`326be55553e4d4f21dab5a42d1c9902bb40fa05dc74c147494688f27da44887a`.
Decoded packet SHA256:
`3e90b76b9a5d437a55c4690194649ab47e5a21407fbeb5e571c911e07b488914`.

This is an exact finite local certificate plus the written arbitrary-group
translation argument. It is not a finite group census, an external nonauthor
acceptance, or a claimed fully formal Lean proof of the group theorem.

An independently written second implementation has also passed; see the [report](strict5-independent-checks-agent113.json). Reproduce it from the problem directory with:

```bash
python sims/audit_overlap_strict5.py sims/overlap_factor5_active_exact113.json sims/factor5_zero_extension_step1_113.json --report strict5-independent-replay.json
python sims/check_overlap_strict5_155_certificate.py
```

The [order155 consequences](overlap-strict5-155-agent113.md) remove surplus three in classes4,5,12. At surplus one the resulting lower bound six is sharp, attained by the [existing A133 witness](../sims/triple_overlap_upper6_witness113.json). The uniform optimal coefficient remains between this certified value and six.
