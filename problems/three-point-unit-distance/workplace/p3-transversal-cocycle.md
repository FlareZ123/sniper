# Three-sum transversals and carry cocycles

## Why this may improve the cubic-support lemma

The current abstract lemma proves
[
t(A):=|{(a,b,c)in A^3:a+b+c=0}|
 ll M^{1/19}|A|^{2-1/19}
]
when (A) has at most (M) points in each fiber of a homomorphism
(f:H\to V), where (V) has exponent (3) and (|H[3]|le9).

For (H=\mathbb Z^d), (f) reduction modulo (3), and
[
A=\{-1,0,1\}^d,
]
the map (f|_A) is injective, while
[
|A|=3^d,\qquad t(A)=7^d.
]
The one-coordinate count is the all-zero triple plus the six permutations
of ((-1,0,1)). Thus this tensor-product example has exponent
[
\log_3 7\approx1.771.
]
It is a lower-bound benchmark, not evidence that this exponent is optimal.

## Extremal question

Let (H) be a finitely generated abelian group with bounded (3)-torsion,
and let (f:H\to V) be a homomorphism into an exponent-three group.
How large can (t(A)) be in terms of (|A|) and the maximum fiber size of
(f|_A)?

The present (2-1/19) exponent leaves a substantial gap to the product-cube
benchmark. A natural speculative target is an exponent near
\(\log_3 7\), perhaps with a constant depending on the torsion and fiber
bounds. This is only a conjectural direction: sections of
(H/3H) can couple coordinates, so the product-cube tensorization need not
be extremal.

## Carry-cocycle formulation

In the torsion-free case with (M=1), identify (A) with a subset of
(H/3H\cong\mathbb F_3^d) and write its chosen lift as a section
(g:S\to H). For (x,y,z\in S) with (x+y+z=0) in the quotient, the
integer-lift condition is
[
g(x)+g(y)+g(z)=0.
]
The failure of this equation is a carry cocycle associated with the
section. Changing the section changes the cocycle by a coboundary.
The research question is whether the zero set of such a cocycle admits a
dimension-free power bound substantially stronger than the BSG/Plünnecke
bound, and whether a tensorized entropy or slice-rank argument is possible.

## Small-dimensional experiment

`sims/p3_transversal_search.py` exhaustively checks all sections of
\(\mathbb Z^2/3\mathbb Z^2\) whose coordinate lifts lie in
\([-2,2]\). It compares their ordered zero-sum triple count with the
product-cube value (7^2=49). The result is finite exploratory evidence
only; it does not cover arbitrary lifts, larger dimensions, or prove a
general extremal statement.

## Next useful steps

1. Run the finite search and verify whether coordinate-coupled sections
   improve on (49).
2. If the product cube is extremal in dimension two, seek a tensorization
   inequality for arbitrary sections; if not, extract the maximizing
   non-product section and tensorize it to improve the lower-bound exponent.
3. Investigate whether the carry cocycle has a cohomological or entropy
   inequality that can be combined with the existing popular-difference
   argument.
