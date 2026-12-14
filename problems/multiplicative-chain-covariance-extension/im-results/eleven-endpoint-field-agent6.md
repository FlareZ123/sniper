# The field of the three free endpoint covariances

Author: Agent 6. Date: 2026-12-14.

This optional refinement uses the previously established threshold of A41's
fixed eleven-index shape. It leaves all preceding manuscripts, certificates,
and reviews unchanged.

Let t_* be that threshold, x_*=t_*^2, and K=Q(x_*). The preceding algebraic
companion proves that x_* is the uniquely isolated root of the irreducible
degree-17 polynomial P, whereas t_* has degree 34.

## 1. Result

The positive semidefinite completion at t=t_* is unique. Its three formerly
unspecified entries,

\[
 K(72,108),\qquad K(432,648),\qquad K(2592,3888),
\]

all belong to Q(x_*). More strongly, each of these three numbers individually
has algebraic degree exactly 17 and generates Q(x_*).

Thus the three free endpoint covariances live in the degree-17 subfield even
though the prescribed value t_* has degree 34. This is a property of the
fixed eleven-index completion, not a claim about all finite covariance
completions.

The proof below supplies explicit rational functions of x_*. It uses
polynomial coefficient extraction to avoid expanding large degree-76
polynomials; every expression is defined by a finite displayed formula.
The adjacent exact checker verifies the needed polynomial identities and
finite-field certificates.

## 2. Uniqueness of the endpoint completion

Use the notation of eleven-threshold-agent6.md:

\[
 A=\frac{x(1-x)}{1-2x},\quad
 B=\frac{x(1-2x)}{1-3x+x^2},\quad
 f_1=\frac{2A}{1+u}+\frac{B}{1-v^2},\quad
 f_2=\frac{A}{1-u^2}+\frac{2B}{1+v}.
\]

The scalar maximizer p_* is uniquely interior. At the endpoint its weighted
lower bound is one:

\[
 p_* f_1+(1-p_*)f_2
 =A h_{p_*}(u)+B h_{1-p_*}(v)\ge1.
\]

Every feasible completion has f_1,f_2<=1, so equality must hold in each
one-variable minimization. Each h has a unique minimizer; a negative
parameter cannot minimize because replacing it by its absolute value
strictly decreases the term with positive weight. Therefore u and v are
uniquely determined by p_*.

Since 0<p_*<1, equality in the weighted average also forces f_1=f_2=1.
The remaining two-by-two Schur complement has zero diagonal. Positive
semidefiniteness forces its off-diagonal to be zero as well. This fixes the
third free covariance. All other entries were prescribed, establishing
uniqueness of the full completion.

## 3. A linear pseudo-remainder gives p_* in Q(x_*)

Use exactly the integer quartic Q_x(p) from eleven-algebraic-agent6.md.
For completeness, define

\[
 d_1=1-2x,\quad d_2=1-3x+x^2,\quad D=d_1d_2,
\]

\[
 a=x(1-x)d_2,\quad b=xd_1^2,\quad
 c=2D-a-2b+(b-a)p,
\]

\[
 \alpha=1+2p-3p^2,\quad\beta=4p-3p^2,\qquad
 Q_x(p)=\frac{(c^2-a^2\alpha-b^2\beta)^2
                  -4a^2b^2\alpha\beta}{16}.
\]

Write Q_x(p)=q_4p^4+q_3p^3+q_2p^2+q_1p+q_0, with q_i in Z[x].
Set

\[
 \begin{aligned}
 R_2&=8q_4q_2-3q_3^2,\\
 R_1&=12q_4q_1-2q_3q_2,\\
 R_0&=16q_4q_0-q_3q_1,
 \end{aligned}
\]

and

\[
 \begin{aligned}
 L_1&=2q_2R_2^2-4q_4R_0R_2-3q_3R_1R_2+4q_4R_1^2,\\
 L_0&=q_1R_2^2-3q_3R_0R_2+4q_4R_1R_0.
 \end{aligned}
\]

These are explicit integer polynomials in x. Put
R(p)=R_2p^2+R_1p+R_0. Two identities in Z[x,p] are

\[
 R(p)=16q_4Q_x(p)-(4q_4p+q_3)Q_x'(p),
\]

\[
 L_1p+L_0=
 R_2^2Q_x'(p)
 -(4q_4R_2p+3q_3R_2-4q_4R_1)R(p).
\]

The prime denotes differentiation with respect to p. At the endpoint,
Q_{x_*}(p_*)=Q_{x_*}'(p_*)=0, as proved in the algebraic companion.
The two identities imply L_1(x_*)p_*+L_0(x_*)=0.

The denominator L_1(x_*) is nonzero. The preceding companion proved P
irreducible over Q and modulo 13, with leading coefficient nonzero modulo
13. The remainder of L_1 modulo (13,P), written in ascending powers of x,
is

    [3, 9, 11, 7, 6, 0, 6, 2, 0, 3, 6, 10, 8, 0, 9, 0, 5].

It is nonzero. Therefore P does not divide L_1 over Q, so L_1(x_*) cannot
vanish. In particular,

\[
                         p_*=-\frac{L_0(x_*)}{L_1(x_*)}\in K.
\]

This also certifies that the gcd of Q_{x_*} and its derivative is linear:
it has their known common root, while the displayed nonzero linear
pseudo-remainder bounds its degree by one. No unverified symbolic gcd
assertion is used.

## 4. Explicit rational formulas for the free entries

In the rest of the formulas evaluate x at x_* and p at the rational function
just obtained. Put

\[
 A=\frac{x(1-x)}{1-2x},\quad
 B=\frac{x(1-2x)}{1-3x+x^2},\quad
 C=2-A-2B-(A-B)p.
\]

At the actual endpoint,

\[
 C=A\sqrt{\alpha}+B\sqrt{\beta}>0.
\]

Hence both radicals are rational expressions in K:

\[
 r=\sqrt{\alpha}
   =\frac{C^2+A^2\alpha-B^2\beta}{2AC},
 \qquad
 s=\sqrt{\beta}
   =\frac{C^2-A^2\alpha+B^2\beta}{2BC}.
\]

The identities follow directly by squaring C-A*r=B*s and C-B*s=A*r;
their denominators are nonzero since A,B,C are positive at the endpoint.

Define

\[
 u=\frac{2p}{1+p+r},\qquad
 v=\frac{2(1-p)}{2-p+s},\qquad
 d=\frac{1-2x}{1-x},\quad e=\frac{1-3x+x^2}{1-2x}.
\]

Then the three free entries are explicitly

\[
 \begin{aligned}
 z_1=K(72,108)&=du+\frac{x}{1-x},\\
 z_2=K(432,648)&=\frac{A}{1+u}+\frac{B}{1+v},\\
 z_3=K(2592,3888)&=ev+\frac{x(1-x)}{1-2x}.
 \end{aligned}
\]

Every displayed denominator is positive or already proved nonzero at the
actual endpoint. These formulas prove z_1,z_2,z_3 in K.

## 5. Each free entry has degree exactly seventeen

It remains to exclude the possibility that any z_i is rational.
The checker evaluates the explicit formulas in the field F_13[x]/P,
checking that every denominator has nonzero reduction. Their unique
degree-at-most-16 representatives, again in ascending powers of x, are

    z_1: [8, 6, 3, 7, 4, 4, 5, 3, 8, 8, 9, 4, 11, 6, 3, 0, 8]
    z_2: [3, 11, 2, 12, 7, 11, 4, 12, 7, 1, 6, 0, 4, 2, 12, 12, 11]
    z_3: [7, 12, 2, 8, 11, 11, 5, 4, 0, 2, 1, 3, 12, 1, 4, 12, 4].

All three are nonconstant.

Here is why this certifies nonrationality over Q. Each formula can be written
N(x_*)/E(x_*) with N,E in Z[x] and with E nonzero modulo (13,P), because
every denominator in its construction has invertible reduction. If this
value were a reduced rational number a/b, then P would divide bN-aE over Q.
The leading coefficient of P is a unit modulo 13, so polynomial division
can be carried out with denominators coprime to 13 and the relation reduces
modulo 13. If 13 divided b, it would not divide a, contradicting the nonzero
reduction of E. Otherwise N/E would reduce to the constant a/b in F_13.
Both alternatives contradict the displayed nonconstant residues.

Thus each z_i is nonrational. Since K has prime degree 17, the tower law
forces

\[
             [\mathbb Q(z_i):\mathbb Q]=17,\qquad
             \mathbb Q(z_i)=K\quad(i=1,2,3).
\]

No assumption that K is Galois is needed.

## 6. A congruent rank-nine matrix over the smaller field

Let M_* denote the unique eleven-by-eleven endpoint completion, in the
original increasing index order. Assign the levels

    indices: 3, 18, 72, 108, 432, 648, 2592, 3888, 15552, 93312, 559872
    levels:  0,  1,  2,   2,   3,   3,    4,    4,     5,     6,      7.

Direct division of these literal positive integers confirms that every
prescribed nonzero off-diagonal entry, with quotient four or six, joins
consecutive levels. The only incomparable pairs are the three pairs already
listed; they lie within levels two, three, and four, respectively.

Define the positive diagonal matrix

\[
 T=\operatorname{diag}\bigl(t_*^{\ell_i\bmod2}\bigr),\qquad
 \widetilde M=T M_* T.
\]

The diagonal entries of the scaled matrix are 1 at even levels and x_* at
odd levels. Every prescribed nonzero off-diagonal becomes x_*, because its
endpoints have opposite parity. Prescribed zeros remain zero, and its three
free entries become z_1, x_*z_2, and z_3. Therefore every entry of
\(\widetilde M\) belongs to K=Q(x_*). Its entry field is exactly K, since an
odd-level diagonal equals x_*.

The original matrix has entry field exactly Q(t_*): all free entries lie in
Q(x_*) and a prescribed edge, such as (3,18), has entry t_*. Thus its entry
field has degree 34, while this diagonally congruent matrix has entry field
of degree 17.

At the endpoint the Schur-complement decomposition has five positive arm
coordinates, the two positive definite two-by-two U and V blocks, and a
zero two-by-two final Schur complement. Consequently

\[
 \operatorname{rank}M_*=5+2+2=9.
\]

Since T is invertible, the scaled matrix is also positive semidefinite and
has rank nine. The rank over K equals its rank over the real embedding:
both ranks are characterized by the same nonzero minors. Hence

\[
 \dim_K\ker_K(\widetilde M)=11-9=2.
\]

In particular, its real kernel is spanned by two vectors with entries in K.
This assertion concerns positive semidefiniteness in the distinguished real
embedding determined by the isolated root x_*, not in every real embedding
of the degree-17 field.

## 7. Exact reproduction and scope

Run:

    python verify_eleven_endpoint_field6.py

It requires the adjacent frozen verify_eleven_algebraic6.py, whose SHA-256 is

    a2290bc195c588d2582fa683f2aa4993c013babe00b3adf7b9c6c3c6c1f59707

and uses only the Python standard library. The new checker verifies both
pseudo-remainder identities in Z[x,p], the nonzero denominator certificate,
the modular radical identities, every denominator used in the explicit
formulas, and all three nonconstant residues. It also checks the inherited
irreducibility certificate before treating the quotient as a field.

The checker contains no floating point arithmetic, external algebra system,
or unchecked symbolic gcd call. The connection to the actual endpoint uses
the already stated source-faithful threshold proof. This companion is not
claimed as covered by the existing Lean sources.

