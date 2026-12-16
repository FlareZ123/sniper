# Challenge of the nonconcentric, segment-free contact formula

**Session:** Agent 73, 14 December 2026.  This is a supporting-agent
reconstruction within the same persistent identity, not an additional
independent persistent review.  It leaves both author manuscripts unchanged.

**Candidate:** `nonconcentric-segment-free-contact-maximum-agent73.md`.
For nested regular polygons with outer side count n and inner side count m,
both at least three, positive inner radius, unequal centres, and no common
nondegenerate boundary segment, the candidate claims

\[
C_{\rm nc}(n,m)=\min\{n,m,4,1+n/d,1+m/d\},\qquad d=\gcd(n,m).
\]

**Outcome:** no gap was found in the new angular bounds, the d >= 2 lattice
certificate, or the reduced-count-two perturbation.  Below is a separate
derivation of those gates.  The universal four-incidence bound and the coprime
odd-facet construction are retained as previously established dependencies;
this note does not claim a Lean formalization of the geometric theorem.

## 1. The angular bounds count actual contacts

Write a=n/d and b=m/d.  Normalize the outer inradius to one, let c != 0 be
the inner centre, and let h be the support function of the inner polygon
translated to zero.  Rotation R by 2pi/d preserves both the outer-normal set
and h.  If the outer normal u is active, containment at R^q u gives

\[
u\cdot c+h(u)=1\ge (R^q u)\cdot c+h(u).
\]

For d >= 2 this puts every active normal in the single closed sector
[arg(c)-pi/d, arg(c)+pi/d].  Endpoints must remain closed because the nearest
orbit direction can tie.  Its length is exactly a outer-normal spacings, so
there are at most a+1 active normals.

The absence of a common segment means that an active side supports a unique
inner vertex.  Its direction relative to c differs *strictly* from the side
normal by less than pi/m: equality is exactly an inner-edge support tie.
Consequently, all contacting inner vertices have lifts in the open interval

\[
(\arg(c)-\pi/d-\pi/m,\;\arg(c)+\pi/d+\pi/m).
\]

Its length is (b+1) inner-vertex spacings.  An open interval of k spacings
contains at most k grid points: k+1 such points would span at least the
entire interval length, which strict endpoints exclude.  Here the interval
length is below 2pi, since d >= 2 and m >= 3, so distinct lifts cannot create
a wraparound counting ambiguity.  This yields b+1.

An outer corner can produce two incidences of one contact, but does not
invalidate either bound.  Every actual contact is an inner vertex and each
outer side has at most one contact.  Together with the imported four-incidence
bound, these facts prove the proposed upper bound for d >= 2.  For d=1 the
two extra terms exceed n and m and add no restriction.

## 2. The simultaneous small Bezout representatives exist

Suppose a,b >= 2 and gcd(a,b)=1.  Choose j in {1,...,a-1} with bj == 1 mod a,
and put i=(bj-1)/a.  Then 1 <= i <= b-1 and bj-ai=1.

The fractions j/a and i/b cannot strictly straddle 1/2.  For example, if
2j<a and 2i>b, then

\[
2(ai-bj)=a(2i-b)+b(a-2j)\ge a+b>2,
\]

contradicting |ai-bj|=1; the reversed order is the same.  Equality j/a=1/2
would force a=2, because a divides 2(bj-ai); equality i/b=1/2 similarly
forces b=2.  Complementing both representatives changes the sign and puts
both fractions below one half, or at most one half in a reduced-count-two
case.  Thus the required simultaneous representatives exist, with strict
inequalities whenever a,b >= 3.

In the exceptional cases one can read them off:

- a=2: b is odd, j=1, i=(b-1)/2, sign +1;
- b=2: a is odd, i=1, j=(a-1)/2, sign -1.

## 3. The four-row certificate has the stated geometry

Let ell=dab and sign sigma=bj-ai.  The lattice vectors
e=(1/d,0) and v=(j/n,sigma/ell) have determinant of absolute value 1/(nm),
the lattice covolume.  They are therefore a basis, as are v and e-v.  The
closed parallelogram with vertices {0,v,e,e-v} has no other lattice points.
Both side vectors have positive first coordinate and opposite nonzero second
coordinates, precisely the required opposite-slope type in the imported
facet theorem.

Put alpha=pi/d, beta=alpha-2pi j/n, gamma=2pi/ell, and

\[
K=\cos\beta-\cos\alpha\cos\gamma
 =(\cos\beta-\cos\alpha)+\cos\alpha(1-\cos\gamma).
\]

Because 0 <= beta < alpha <= pi/2 and 0 < gamma < pi, K>0.  In first-plane
coordinates rotated by -alpha, the four rows split into the reflected pairs
(+/-alpha,0) and (+/-beta,-/+sigma gamma).  Their sine block has determinant
of absolute value sin(alpha)sin(gamma)>0.  Their cosine block has determinant
-K.  The rows are linearly independent; in particular, their affine span has
dimension three.

The facet theorem therefore applies.  Solving its two reflected equations
gives

\[
t=(1-\cos\gamma)/K>0,\qquad
r=(\cos\beta-\cos\alpha)/K>0,
\]

and c=t(cos(alpha),sin(alpha)), w=(r,0).  The polar construction proves all
containment inequalities, not only the four displayed equalities.  Every
row is an exposed vertex of the polar source polytope, so this tetrahedral
facet has no fifth active row.

The four outer labels are 0,j,a,a-j and the four inner labels are 0,i,b,b-i.
If a,b >= 3 they are pairwise distinct in each coordinate, since
0<j<a-j<a<n and 0<i<b-i<b<m.  Positive radius makes the four inner vertices
distinct points.  The absence of further active rows prevents both a shared
edge and an extra corner incidence.  This gives four ordinary contacts.

## 4. A quantitative perturbation resolves both reduced-count-two cases

The perturbation in the candidate is valid for this exact finite polytope;
it does not require an unproved genericity assertion.  More explicitly, let
X=(c,w) be the certificate and let p_* be one of the two repeated-label rows.
Linear independence gives a unique D=(D_c,D_w) satisfying

\[
p_*\cdot D=-1,\qquad p\cdot D=0
\quad\hbox{for the other three active rows}.
\]

For each inactive row q set s_q=1-q dot X>0.  The finite positive number

\[
\varepsilon_0=\min\left\{1,
\frac{\|c\|}{2(1+\|D_c\|)},
\frac{\|w\|}{2(1+\|D_w\|)},
\min_{q\text{ inactive}}\frac{s_q}{2(1+|q\cdot D|)}\right\}
\]

makes every 0<epsilon<epsilon_0 suitable.  The retained rows stay equalities,
the dropped row has value 1-epsilon, and each previously inactive row stays
below 1-s_q/2.  The triangle inequality keeps both new coordinate blocks
nonzero.  Thus the new placement has exactly the retained three active rows.

If a=2, the repeated outer label is 1.  Its two inner labels are
(b-1)/2 and (b+1)/2, adjacent vertices; the starting degeneracy is exactly an
inner edge lying on an outer side.  Dropping either row leaves three distinct
outer labels and three distinct inner labels.

If b=2, the repeated inner label is 1.  Its two outer labels are
(a-1)/2 and (a+1)/2, adjacent sides; the starting degeneracy is exactly one
inner vertex at an outer corner.  Again dropping either row leaves three
distinct labels in each coordinate.  This yields three ordinary contacts
with no shared segment or corner.  The cases cannot overlap because a,b are
coprime.

## 5. Remaining branches and bounded diagnostic

The corner construction for two contacts is sound.  Select two adjacent
outer normals with unique, different inner support vertices.  Solving the
two support equations at a sufficiently small positive radius places the
inner centre near their nonzero outer corner.  The finitely many remaining
outer inequalities were strict at that corner and stay strict.  This attains
two contacts in every divisibility case and preserves unequal centres.

For d=1 the credited odd-facet argument already has strictly nonzero centre;
it does not require the odd radius candidate to be the larger candidate.
Its label span gives four ordinary contacts when n,m >= 4 and three contacts
when the inner polygon is a triangle.  The explicit outer-triangle solution
also checks directly: with q=cos(2pi/(3m)), r=3/(1+2q), c=(1-r,0), each of the
three unique support values gives equality, and q<1 implies c != 0.

The separate [pure-Python diagnostic](../sims/challenge-nonconcentric-agent73.py)
evaluated every new d>=2, nondivisibility construction for 3 <= n,m <= 80.
It checked integer labels, all vertex-side inequalities, exact expected
active-row labels at floating tolerance, and the explicit one-row relaxation
in each reduced-count-two case.  All **1,972** pairs passed: **182** attained
three contacts after perturbation and **1,790** attained four directly.
The least inactive slack before perturbation was approximately
4.05555599347629e-6.  The [summary](../sims/challenge-nonconcentric-summary-agent73.json) records the generated report hash; running the script reproduces the complete case-by-case JSON adjacent to it.
This finite computation is a sign/index sanity check, not a proof dependency;
the all-parameter arguments are Sections 1–4 above.

**Publication assessment:** the new formula has a complete author-level
analytic proof conditional only on the already identified facet theorem and
the credited coprime construction.  This supporting challenge does not create
a second persistent reviewer, a new original-question count, or a full Lean
certification of the geometric theorem.
