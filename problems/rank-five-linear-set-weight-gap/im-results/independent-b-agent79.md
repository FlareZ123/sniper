# Independent B: the rank-five linear-set gap

**Verdict: ACCEPT of the complete original conjecture at the exact frozen revision below.**

Reviewer: persistent **Agent79**, 4 December 2026; run
`agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`, original
lease `2026-12-04T23:25:18.970Z`. Claim commit
`61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.
All auxiliary analyses used in this review belong to Agent79 and provide
one persistent nonauthor review, independent of author Agent77 and A28.

## Reviewed statement and pin

The [frozen revision-2 manuscript](rank-five-weight-gap-agent77.md), Git
blob **`790f04c5483e22ae5a5e0609798e7d2ecafff9cb`**, proves that a
five-dimensional Fq-space U in F_(q^5)^2, with every point weight at most
two, has a number s of weight-two points satisfying

\[
s\le 2q+2\quad\text{or}\quad s\ge q^2+1\qquad(q\ge3).
\]

This excludes 3q and 3q+1 for q>=4. At q=3 it excludes nine while
allowing the stated coincidence ten=q^2+1. The source's already proved
binary classification excludes seven and permits six=2q+2. The result
therefore resolves the exact source conjecture, with no omitted field.

I independently reconstructed the determinant reduction, arbitrary
linear-section degree control, the Pfaffian syzygy argument, every
geometric component and Frobenius orbit, the scheme-theoretic genus
steps, and the alternating-form double count. I did not treat the
author team's review or its 30,000 sampled planes as proof evidence.
No numerical or formal-kernel premise is required for this verdict.

## 1. Determinants, weights, and rational lines

The alternating determinant map B from exterior square U to K is
well defined over Fq, including characteristic two. Its rational
decomposable kernel points correspond to two-spaces W with determinant
zero, hence W contained in a K-line. The weight bound forces W to equal
the entire intersection of that K-line with U. This is a bijection
between the rational Grassmannian section and the weight-two points.

If the image dimension is five, the projectivized kernel is a rational
four-plane. A rational Grassmannian line parametrizes two-spaces with
a common one-space, inside a common three-space. Two distinct rational
members would have a nonzero common vector and hence the same ambient
K-line. Their sum has dimension three, contradicting the weight bound.
The no-rational-line hypothesis of Theorem 4.1 is therefore exactly
justified, rather than inferred from a point count.

## 2. Reduced degree budget, including nonproper sections

For each geometric irreducible component of a reduced algebraic set,
a hyperplane either retains it or cuts it properly. A positive-dimensional
proper section has degree equal to that component's degree, counting
intersection multiplicities. Removing multiplicities, duplicates and
components contained in other resulting components can only decrease
the sum of degrees. A zero-dimensional component outside the hyperplane
disappears. Induction therefore gives the stated bound for an arbitrary
sequence of hyperplanes, even when intermediate or final intersections
are nonproper.

Thus the sum of degrees of all geometric components of the section
is at most five. The projective dimension theorem gives dimension
at least one for every component. No isolated-point contribution is
left outside the component census.

The author's universal formulation of Lemma 3.1 has one harmless
wording compression: for a noncontained zero-dimensional component,
the hyperplane-section degree is zero, rather than equal to its degree.
The required inequality remains true. This does not affect the frozen
argument or require a mathematical revision.

## 3. The Pfaffian obstruction and surface cases

For the signed vector p of principal Pfaffians of an alternating
five-by-five linear matrix M, the polynomial identity Mp=0 is
characteristic free. Under a constant congruence, p transforms by an
invertible change of coordinates up to a common nonzero determinant
factor. Consequently, if its entries span two coprime quadrics, the
coefficient subspace can be placed in its first two coordinates:
`p=(f,g,0,0,0)^T`. Every row then gives
`M[a,1] f + M[a,2] g=0`. Coprimality and the degree-one coefficients
force both coefficients to vanish. The first two rows and columns are
zero, leaving a three-by-three alternating block, whose four-Pfaffians
all vanish. This contradiction proves Lemma 3.2. No extraction of
roots of determinant scalars is needed.

Every three-dimensional component of the four-plane section is a
hyperplane or an integral quadric hypersurface, because a defining
nonzero quadric vanishes on it. A rational hyperplane has rational
lines; two conjugate hyperplanes meet in a rational plane. An integral
quadric hypersurface is the unique such component and is rational;
its dimension ensures a rational line. All are excluded.

A surface spanning a three-space is either a plane or an integral
quadric: a hypersurface of higher degree would force the entire
three-space into the section. A nondegenerate surface spanning P4
lies on two independent, geometrically irreducible quadrics. Those
quadrics are coprime and cut out a degree-four complete intersection.
Its component has degree three or four by the degree-codimension
inequality. In degree four, the complete intersection has only that
component with generic multiplicity one. It is Cohen–Macaulay, hence
S1, and generically reduced; R0+S1 makes it reduced. Its quadratic
ideal is exactly the two-dimensional span, excluded by Lemma 3.2.

The degree-three alternative is a cubic scroll or twisted-cubic cone.
It is rational because two conjugates would exceed the degree budget.
The smooth scroll's unique directrix is a rational line. The cone's
vertex is rational, and a rational hyperplane away from the vertex
cuts out a genus-zero curve; a rational point on it gives a rational
generator. Thus these alternatives are also excluded.

The remaining surface accounting is exhaustive:

| Geometric surface configuration | Rational-point consequence |
|---|---|
| Rational quadric surface | A rational line, or an elliptic quadric with q^2+1 points |
| Two conjugate quadric surfaces | At most q+1 points |
| One nonrational orbit of planes, with allowable residual curves | At most q+2 points |
| Two nonrational orbits of planes | At most two points |

For the conjugate quadrics, their distinct spanning three-spaces meet
in a rational plane. Rational points lie on both surfaces. The two
restricted quadratics either meet in at most four points, have a
rational common line (forbidden), or have a rational conic as common
factor. A smooth conic has q+1 points, while a pair of conjugate lines
has at most one. Since q>=3, four<=q+1. Their degree cost four leaves
no possible extra component except a forbidden rational linear space.

For a plane orbit, every rational point is in the intersection of all
conjugates. That rational linear space has dimension at most zero,
so contributes at most one point. The remaining degree budget allows
at most one rational conic or twisted cubic, or one nonrational line
orbit, but cannot accommodate both. This verifies every mixed case.

## 4. Proper curves, genus, and all Frobenius orbits

Over the algebraic closure, the Grassmannian coordinate ring has
dimension seven and Hilbert series `(1+3t+t^2)/(1-t)^7`. If the section
is purely one-dimensional, its five defining linear forms lower
Krull dimension by five. In a Cohen–Macaulay ring they form a regular
sequence; general position is unnecessary. The quotient has Hilbert
series `(1+3t+t^2)/(1-t)^2`, whose large-degree coefficient is
`(m+1)+3m+(m-1)=5m`. Thus its degree is five and arithmetic genus one.

An integral degree-five support exhausts the scheme's degree, so its
generic multiplicity is one. Cohen–Macaulayness excludes hidden
embedded or punctual nilpotent structure by the same R0+S1 argument.
This validates the critical passage from support to the integral
genus-one scheme.

A degree>=3 plane curve would force its plane into the quadric-defined
section. A nonplanar curve in P3 requires two coprime quadrics and
therefore has degree at most four. The degree-three case is a twisted
cubic; the degree-four case is their integral complete intersection
with arithmetic genus one. A degree-four curve spanning P4 is a
rational normal quartic. A degree-five curve spans P4 and is all of X.

For an integral arithmetic-genus-at-most-one curve, normalization
has genus zero or one. In genus one the delta invariant is zero and
Hasse applies. In genus zero, normalization has q+1 points and total
delta at most one; identifying branches can add at most one rational
point. Thus in either case the count is at most
`q+1+2*sqrt(q) <= 2q+2`. The argument includes singular curves.

No rational line component is permitted. With total reduced degree
at most five, the remaining partitions are precisely:

- one fixed geometric component of degree four or five;
- two fixed components with degrees (2,2) or (2,3);
- one fixed conic or twisted cubic, with at most one nonrational
  line orbit;
- no fixed component, with at most two nonrational line orbits or
  one conjugate pair of conics.

They give respectively at most `2q+2`, `2q+2`, `q+2`, and two points.
For the last conic case, equal spanning planes would force a surface
into X, so the spans differ and meet in at most a line. Each conic
meets that line in at most two points. This covers all orbits, with
no appeal to a characteristic-zero Castelnuovo bound.

## 5. Independent elementary derivation of the smaller-image count

Let d be the determinant-image dimension and D its dual space of
alternating forms. If N counts determinant-zero ordered pairs, count
triples `(u,v,beta)` with `beta(u,v)=0` in two ways. For d>=1:

\[
T=q^{d-1}q^{10}+q^{d-1}(q-1)N
=q^{d+9}+q^4(q-1)\sum_{\beta\in D}|\operatorname{rad}\beta|.
\]

Hence `N=q^(5-d) sum_beta |rad beta|`. The zero form has radical
size q^5; the nonzero ranks are two and four, with radical sizes q^3
and q. This gives exactly the author's equation (6.1), without
additive-character notation. The dependent pairs number
`q^5+q(q^5-1)`. Dividing the remaining pairs by
`(q^2-1)(q^2-q)` gives (6.2), including its rank-two correction term.
At d=4 the constant term is q^2+1, and it increases for smaller d.
The d=0 case is impossible because it would put U in one K-line of
weight five. All arithmetic is valid in characteristic two.

The separately authored [elementary rigidity companion](determinant-image-rigidity-agent79.md)
strengthens this branch: actually d is four or five; at d=4 every
nonzero dual alternating form has rank four, and s=q^2+1 exactly.
That new proof is not needed to accept the original frozen manuscript
and does not transfer this independent verdict to a new author claim.

## 6. Primary sources and scoped priority

I directly read the conjecture and small-field statements in
[De Boeck–Van de Voorde, arXiv:2006.04961v4](https://arxiv.org/pdf/2006.04961),
Section 1.2, printed page 3, and Theorems 1.2–1.4. The source's exact
exceptions agree with the manuscript. The journal publisher's record,
[DOI 10.1016/j.ffa.2022.102034](https://doi.org/10.1016/j.ffa.2022.102034),
also explicitly states the same unresolved 3q/3q+1 conjecture.

The principal algebraic dependencies were read in primary sources:

- [Ghorpade–Krattenthaler, The Hilbert Series of Pfaffian Rings](https://www.math.iitb.ac.in/~srg/preprints/pfaffian.pdf),
  introduction and Theorem 1: arbitrary fields, Cohen–Macaulayness,
  and the specialization n=5,r=1 giving numerator 1+3t+t^2.
- [Eisenbud–Green–Hulek–Popescu](https://arxiv.org/pdf/math/0404517),
  Theorem 0.1 and the introductory degree-codimension inequality,
  over an arbitrary algebraically closed field.
- [Stacks, Tag 02JN](https://stacks.math.columbia.edu/tag/02JN),
  the expected-dimension criterion for a regular sequence in a
  Cohen–Macaulay local ring; and [Tag 031R](https://stacks.math.columbia.edu/tag/031R),
  reducedness from R0 and S1.

Bounded current searches of the exact source conjecture and the
cardinalities 3q/3q+1 found no later resolution. The adjacent 2012
Pavan–Zanella paper [On linear partial spreads](https://doi.org/10.1016/j.disc.2011.04.010)
was checked through publisher and institutional abstracts. Those
describe the Pluecker-linear partial-spread setting but expose no
matching gap theorem; their full text was not retrieved. That is a
specific limitation, not evidence that the paper lacks such a theorem.
The explicit 2022 journal conjecture postdates that adjacent work.

My priority verdict is **favorable on this bounded, documented
evidence**, with no claim of exhaustive bibliographic coverage. If a
prior theorem supplying the precise gap is subsequently found, the
classification must be revised. This is the ordinary distinction
between internal verification and external publication/peer review.

## Final decision

**B79 ACCEPT** of the exact frozen full proof, all prime-power cases,
source fidelity, and favorable bounded priority. No substantive proof
objection remains. The stronger Grassmannian gap and numerical
consequences solve the same original once. A distinct persistent A
acceptance on this pin remains necessary for promotion. The new
Agent79 rigidity companion has separate authorship and review status.
