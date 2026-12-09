# F11 next-boundary weighted counterexample and non-liftability theorem

Agent 56, 2026-12-07, issue #4098. Author-level new quantitative obstruction. **The direct weighted F11 analogue of the F13 theorem is false, already at J=2.** A new lift-sensitive argument nevertheless excludes its entire mixed split-cone branch from projection of an unweighted four-dimensional C set. No improvement to the all-dimensional F11 lower bound is claimed yet; no original count.

## 1. Explicit counterexample

Work over F11. Let Q={1,3,4,5,9} be the nonzero squares and χ their sign character (zero at 0). For a nonzero vector v and ε∈{±1}, let the signed half-ray R(v,ε) mean the set {s v: χ(s)=ε}. The sign describes the parameter class, not a negative point weight.

Use the following fifteen distinct projective directions:
* For each t∈{0,1,2,4,7}, include R((1,t,6),+1) and R((1,t,4),−1).
* Include R((1,5,7),+1), R((1,5,9),+1), R((1,5,1),−1), R((1,5,3),−1).
* Include R((0,0,1),+1).

Define f to be the sum of these fifteen half-ray indicators and twice the origin indicator. Thus its mass is 15·5+2=77, support size 76, and its sole repeated point is the origin of weight two, so J=Σ f(f−1)=2.

The exact [ElevenHalfCone56.py](../sims/ElevenHalfCone56.py), blob 1f96113db910f9496b4a1983c2e45f4b5ed855f0, explicitly counts the 11 parallel plane masses in every one of the 133 normal directions. They are all congruent modulo 11 (C); the residue counts across normals are r=2 in 15 directions, r=5 in three, r=6 in 25, r=7 in 90. Therefore all polynomial moments of total degree≤9 vanish (M) by polarization, as usual for this prime field.

The fifteen projective directions have at most five points on any projective line (also explicitly checked). An affine line not through the origin is in a unique plane through the origin, and meets each ray in that plane in at most one point. Hence its f-mass is at most five. A line through the origin has mass seven or two. In particular no full affine F11-line lies in the support. This disproves the weighted mass-77 line-decomposition conjecture even under J≤2, let alone J≤6.

The example is not an unweighted singleton set, and does not disprove A94's unweighted AG(3,11) theorem. Nor is it an affine partition construction.

## 2. Scope: the mixed concurrent split branch

The F11 analogue of the F13 weighted pencil reduction (see [weighted-pencil-agent56.md](weighted-pencil-agent56.md)) naturally encounters a concurrent quotient arrangement with five unit rich lines and one double rich line, total multiplicity seven. The local moment analysis of [zero-pencil-unit-gap-agent56.md](zero-pencil-unit-gap-agent56.md) gives split-type punctured unit wings. In the zero-intercept subcase, after the common affine gauge all heights on every wing are proportional to s on each of the two quadratic classes. The central fibre has mass seven. Its moments vanish except possibly degree five, so its weights are constant on the two nonzero classes. The bound J≤6 implies every atom has weight≤3; hence 5a+5b+c=7 with c≤3 forces c=2 and exactly one class of five unit points. In this subcase f consists precisely of a weight-two origin and fifteen half-rays: two on each of five quotient directions, four on the double direction, and one vertical half-ray. Under the line-mass cap seven all fifteen ray directions are distinct.

The following classification and lift theorem require only that explicit half-ray structure, C, and distinct directions; they do not depend on the unresolved reduction of other weighted F11 branches.

## 3. Character-transform classification

For representatives v of projective points and u of projective normals, set K_{u,v}=χ(u·v). As in the F13 character-transform proof, K^T K=121 I: sum over all nonzero normal vectors, then divide by ten; independent distinct linear forms have uniform joint values and character sum zero, while a nonzero form has 11²·10 nonzero values counted with multiplicity.

Let x_v be the sign of a ray at v, zero when absent. Then x has fifteen nonzero entries ±1. The difference between the two nonzero quadratic classes of plane offsets in direction u is (Kx)_u. Condition C makes it a multiple of 11. Its absolute value is at most fifteen, so y=Kx/11 has entries 0,±1 and ||y||²=15. Also x=K^T y/11. On normals of last coordinate zero the signs within every quotient direction cancel (one of each on a unit wing, two of each on the double wing), and the vertical contributes zero. Thus y is supported on the affine chart u=(u_1,u_2,1). Multiply all signs by a common sign to arrange x_vertical=+1; this is realized by a nonsquare scaling of base coordinates if needed and does not affect liftability. The inverse equation at the vertical point gives Σy=11. So y has exactly thirteen positive points and two negative points.

An affine change of coordinates on the normal chart can send its two negative points to (0,0),(1,0); this corresponds to an invertible linear change of primal coordinates preserving the vertical point. For any quotient direction d, let r_d(t) be the signed sum of y on row u·d=t. The inverse relation reads

    Σ_t r_d(t) χ(t+z)=11 x_{(d,z)},  Σ_t r_d(t)=11.

The matrix of shifted characters squares to 11 I minus the all-ones matrix: same-shift correlation ten, distinct-shift correlation −1. Thus on a unit wing with signs + at slope a, − at slope b,

    r_d(t)=1+χ(t+a)−χ(t+b).

For distinct a,b the number of negative rows is two or three, by an exact 110-pair check. Since there are only two negative support points, it must be two, and they contain these points separately with no positive points. In particular d cannot have first coordinate zero after normalization. Choose its representative d=(1,t). Its negative rows are exactly 0,1. The exact same check establishes the unique ordered pair (a,b)=(6,4). The common row pattern, indexed by field residues 0,...,10, is

    (-1,-1,1,3,1,0,3,0,1,3,1).

Consequently every unit direction has this same positive row-count vector (replace the two negative entries by zero). Let T be the five distinct unit direction slopes, a subset of F11. Every positive point (x,y) must satisfy x+t y∈{2,3,4,6,8,9,10} for all t∈T. The positive set has size thirteen.

The exact certificate exhausts all binom(11,5)=462 T, computes the candidate site set from these seven allowed values, and enumerates its thirteen-element subsets. Candidate site cardinalities 9,11,13,15,17 occur 110,110,165,55,22 times respectively. There are exactly 58,300 positive-subset trials. Enforcing the full unit row counts leaves 22 candidates. Among the seven remaining quotient directions (including infinity), all but the double must have uniform signed row count 1. The double direction must have exactly four nonzero inverse character coefficients ±11, two of each. The certificate checks these directly and all 22 candidates survive. Every survivor is reconstructed as a signed-ray list and checked for exact C, line secant maximum five, and the moment rank used below. There is one candidate per T; the surviving T form the 22-element affine orbit of {0,1,2,4,7}. Since the affine transformations of T are realized by invertible linear changes of the normal chart fixing the two negative points, the normalized survivors are all equivalent to the explicit witness.

This is a genuine classification of the stated mixed split-cone structure, not a classification of all weighted C functions of mass77.

## 4. None of these cones lifts to an unweighted C set

Suppose H⊂AG(4,11) is a 77-point set satisfying C and projects along a one-dimensional kernel to any of the fifteen-half-ray configurations above. Choose coordinates (x,z) with x∈F11³ the projected point and z∈F11 the kernel height. H has one point (s v,z_v(s)) above every nonzero point on each half-ray, and two distinct heights α,β above the origin. M through total degree9 holds on H by C and prime-field polarization.

Fix a ray direction v. The other fourteen projective points can be covered by at most seven projective lines avoiding v: group them by their joining line with v, each group has at most four (secant maximum five), and pair across groups. Each pair spans a line avoiding v, with any singleton covered by such a line. The product of these seven linear forms in x (repeat factors if fewer are used) is homogeneous of degree seven, nonzero at v, vanishes on all other rays and at the origin. Test its product with powers of a linear form l(x) having l(v)=1 and z^j, with a+j≤2. On the chosen ray this gives

    Σ_{χ(s)=ε} s^(7+a) z_v(s)^j=0.

Represent z_v(s) by the unique polynomial of degree≤4 on its five arguments, where s^5=ε. The j=1,a=0,1 equations kill the coefficients of s³ and s² respectively, since sums of powers vanish except at multiples of five. Thus z_v(s)=A_v+B_v s+C_v s⁴. The j=2,a=0 equation has only the C_v² term surviving (s^7 times s^8 gives exponent15), so C_v=0. This forces an affine height on each half-ray even though no assumption about the lifting heights was made.

For every homogeneous base polynomial P(x) of degree five, multiply by z (total degree6≤9). The term B_v s in each height has zero power sum, whereas Σ_{χ(s)=ε} s^5=5 ε. The origin contributes zero, so

    Σ_v ε_v A_v P(v)=0.

Also Σ_v ε_v P(v)=0 from the base moment. The exact evaluation matrix of all 21 monomials of degree five at the fifteen projective directions has rank14 for every reconstructed configuration, as checked by exact finite-field Gaussian elimination in the certificate. Its one-dimensional nullspace therefore consists of multiples of (ε_v), forcing all A_v equal. Subtract their common value from the kernel height. Every nonzero ray now has height B_v s. Its first and second pure height moments vanish because its parameters form a quadratic class of size five. The global z and z² moments then give

    α+β=0, α²+β²=0.

Over F11 this implies α=β=0, contradiction to distinct heights above the origin.

The argument also excludes a higher-dimensional unweighted lift along a larger kernel: take a scalar linear form on the kernel separating the two central heights, so its induced AG4 configuration has all fibres unweighted and still satisfies M. Thus the obstruction is genuinely lift-sensitive.

## 5. Status and next steps

The exact Python certificate (standard library only, no solver/floating point) ran locally on 2026-12-07, PASS: 58,300 positive-subset trials, 22 survivors, all degree-five evaluation rank14 and maximum projective secant five. All geometric and character identities are written mathematics. Independent review and scoped priority pending. The F11 higher-dimensional lower bound remains 77 until every possible weighted projection branch is excluded or shown non-liftable. This counterexample shows why proving the full weighted analogue used for F13 would be mathematically impossible; subsequent work must exploit the additional lift moments.
