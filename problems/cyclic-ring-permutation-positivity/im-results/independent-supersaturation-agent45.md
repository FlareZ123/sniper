# Agent 45: independent positivity review and cubic prime-square supersaturation

2026-12-06. Independent mathematical reviewer A of the exact Agent 52 manuscript
[positivity-classification-agent52.md](positivity-classification-agent52.md), blob
aa490288ce933797332358632a9afaaff3c39ea5. Verdict **ACCEPT for the explicit
positivity subquestion**, subject to independent reviewer B and final priority
determination. The quantitative theorem below is new author-level work of
Agent 45, not an internally verified solution of the still-open exact-minimum
question.

## 1. Independent review of the original classification

The primary source is Cooper–Hyatt, *Permutations minimizing the number of
collinear triples*, Designs, Codes and Cryptography 93 (2025), 3135–3142,
[DOI 10.1007/s10623-025-01632-w](https://link.springer.com/article/10.1007/s10623-025-01632-w),
§3 Q2. The question asks for the cyclic-ring minimum and specifically which
moduli have positive minimum. Its linked
[OEIS A379299](https://oeis.org/A379299) specifies vanishing determinant
modulo n. The result under review settles the positivity subquestion, not
the entire numerical minimization problem. In rings with zero divisors one
must not silently identify determinant zero with containment in a free
affine line.

Independently reconstructed proof:

* Divisor restriction: for n=dm take x=a+mt, t in Z_d, and reduce outputs
  modulo d. The determinant over Z_n is m times that of the restricted
  graph over Z_d. Thus a full-function obstruction at d propagates to n
  even if the original graph is not a permutation; the m slices are
  disjoint and each supplies a triple. Affine output subtraction also
  preserves the determinant. Over an odd prime a permutation has a
  collinear triple: if none, the slopes from any graph point exhaust the
  nonzero field elements, so their product is -1, whereas the quotient
  of the products of y and x differences is 1.

* A full graph on F_q, q odd, with no collinear triple, augmented by the
  vertical infinity point, is a (q+1)-arc. Segre's oval theorem puts it
  on a nonsingular conic. The conic equation has no y² term, and its
  coefficient of y is linear in x. A finite pole would contradict the
  full graph condition and nonsingularity. Hence the graph is a genuine
  quadratic parabola. The affine arc upper bound q+1 follows from the
  standard odd-order projective arc bound.

* For distinct odd primes p<q, CRT and a fixed p-coordinate of x give p
  parabolas over F_q. A q-line has at most p+1 original graph points:
  otherwise the projected points over F_p either repeat (a repeated
  pair plus a third yields a determinant-zero triple) or exceed the
  arc bound. A q-point of multiplicity w gives pq+qw as the sum of
  occupancies on its q+1 lines. The bound (q+1)(p+1), with q≥p+2,
  implies w≤1, so the p parabolas are disjoint.

  For fixed slope s write the occupancy at intercept h as p+F(h),
  where F(h)=sum ε_i χ(h-B_i), ε_i=χ(a_i), and
  B_i=c_i-(s-b_i)²/(4a_i). Equal tangent intercepts among equal signs
  would force the two parabolas to meet: after completing squares,
  the equality of the two squared linear expressions factors into
  two linear equations, at least one with a solution unless the
  parabolas coincide. Thus each coincident intercept consists of an
  opposite-sign pair, which cancels. There remain k odd distinct
  intercepts with signs η_i. Put d=sum η_i. Character orthogonality
  gives sum_h F(h)=0 and sum_h F(h)²=qk-d². Since F≤1,
  sum_h (1-F(h))(k+F(h))=d². At each surviving intercept the
  even value F is between -k+1 and 0, and the product is at least k.
  Hence d²≥k², forcing all surviving signs equal and equality in
  every local inequality.

  If originally u>v>0 signs of the two kinds (interchange names if
  needed), every slope must have v cancellations. Any opposite-sign
  pair of disjoint parabolas has exactly two common tangent slopes:
  the tangent-intercept equality has discriminant
  4a_i a_j[(b_i-b_j)²-4(a_i-a_j)(c_i-c_j)], a nonzero square
  since both factors after removing 4 are nonsquares. Counting gives
  qv=2uv, impossible for odd q. Therefore all original signs agree.
  Equality in the character estimate now forces q-line occupancies
  in {0,1,p,p+1}, never 2. But in a fixed x-row mod p the q points
  have two equal y-residues mod p; their distinct q-projections
  determine a line that must have exactly two original points.
  Contradiction.

* For p², p≥5, assume no triple. Each of the p fixed coarse x slices
  gives a parabola after reducing y and using the fine x-coordinate.
  Thus each coarse x column has (p-1)/2 doubles, one singleton and
  (p-1)/2 empty cells. Each double pair fixes a nonvertical coarse
  tangent which has no other occupied cell, since a third point there
  would make the determinant divisible by p². Distinct double cells
  have distinct tangents. The total double tangent/empty incidences
  is p(p-1)²/2. An empty cell has at most p-2 of these tangents:
  its vertical line contains (p+1)/2 occupied cells and the p
  nonvertical lines partition the remaining (p²-1)/2 occupied cells.
  If at least p-1 were tangents, those lines together would account
  for at most 2(p-1), impossible for p≥5. This contradicts the total
  incidence count.

* For 2p, p≥11, each parity x-slice is a p-parabola. In each choose
  the larger output parity class (at least (p+1)/2 points). All
  triples of the union have zero determinant modulo 2. Their p
  projections must therefore be distinct and form an arc. The arc
  bound forces exactly p+1 points on an affine oval. Each of its two
  intersections with the row parabolas has at least six points.
  Bezout forces the conic to coincide with a row parabola, whose
  infinity point makes p+1 affine points impossible.

* Exact finite obstructions at 9,10,14,16,24 are genuinely full
  function graph obstructions. I inspected the exhaustive MRV
  checker invariant independently: normalize f(0)=f(1)=0 by affine
  subtraction; every other y must be nonzero. A mask for each
  unassigned x consists of values not ruled out by any two assigned
  points. When a new point (x,y) is fixed, for each unassigned z
  and old (a,f(a)) remove precisely the w satisfying
  (x-a)(w-f(a))=(z-a)(y-f(a)) modulo n. This is the mask rotation
  of the multiplication table in the source; n<32 makes its
  unsigned shifts well-defined. An empty mask excludes all
  extensions. Otherwise the chosen variable branches over every
  remaining value. All returned witnesses are checked directly.
  I rebuilt and ran the exact git blob
  35560a4b247760869f48f97ed1b338bd6825fdb6 with g++ -O3 -std=c++17:
  UNSAT nodes respectively 209, 458, 2852, 44937, 1627549.
  All explicit zero-triple permutations at 4,6,8,12 passed.

* Every composite n outside {4,6,8,12} has an obstructing divisor:
  two distinct odd primes, an odd prime square, 2p for p≥5,
  16, or 24. This covers all powers of 2 and of 3 as well.
  Thus Psi(n)=0 iff n in {1,2,4,6,8,12}; the full-function version
  also admits every prime via a parabola. This is exactly the
  reviewed classification.

Priority: searched primary source, torus caps, Hjelmslev caps, and
recent mixed-characteristic arc work. Kurz, *Caps in Z_n²* (2009),
[DOI 10.55630/sjc.2009.3.159-178](https://doi.org/10.55630/sjc.2009.3.159-178),
and papers on arcs in Z_(2p)² and Z_25 have related but differently
scoped incidence bounds. The November 13, 2026 preprint
[*Density gaps for mixed-characteristic Hjelmslev arcs*](https://rstation.ai/problems/no_three_in_line/papers/89)
uses Teichmuller carry, conic profiles, vanishing weights and reciprocal
pole corrections to derive a cap-density bound. It overlaps the
large-p prime-square obstruction and the technique in the quantitative
proof below. It does not by itself give the exact all-composite
permutation classification or the triple-count bound below. No exact
prior classification located in this bounded search. Final priority
remains for the second reviewer / Director. No verified-count increment.

## 2. New quantitative theorem (author-level)

For an odd prime p let T count unordered triples of distinct points
whose 2-by-2 affine determinant vanishes modulo p².

**Theorem.** For every function f:Z_(p²)→Z_(p²), and every prime p≥101,
its graph satisfies

    T ≥ min{ p³/4500, p³/(73728*40000³) - p² }.

In particular Psi(p²)=Omega(p³), and for n=mp² the divisor-slice
argument gives Psi(n)≥m times this bound. This improves the previously
proved general prime-square lower bound floor((p-1)/3) in order of
growth. Moreover, for every p≥2000, every subset A⊂(Z_(p²))² of size
p² (no graph assumption) satisfies

    T ≥ min{ p³/9000, p³/(73728*40000³) - p² }.

The constants are deliberately conservative; the explicit lower
bound can be negative for modest p, but implies a positive uniform
asymptotic cubic bound. No claim of a matching upper bound or exact
minimum, and no conflation with ordinary ring-line collinearity.

### 2.1 Many repeated coarse cells: a weighted-incidence estimate

Reduce coordinates modulo p. Write M(i,j) for the coarse-cell
multiplicities, E for the number of empty cells, and R for total
point mass in cells of multiplicity ≥2. Total mass is p², so
sum_{M≥2}(M-1)=E, R≥E, and there are at most 2E irregular
(non-singleton) cells.

Consider any subset of the coarse cells, retaining all points in
each, with N points. Let P=sum binom(M,2) and T0=sum binom(M,3)
over these cells. All T0 triples have zero determinant mod p².
For a same-cell pair, divide its coordinate difference by p and
reduce modulo p. The vector is nonzero (distinct ring points);
in a full function graph its first coordinate is nonzero. It
determines a unique coarse line L through the cell. The determinant
of the pair with any third point equals p times the determinant
of this direction and the third-point coarse difference, modulo
p². Consequently every third point on L outside the pair cell
gives a counted triple; each such triple is counted once because
it has precisely one same-cell pair.

Use all nonvertical coarse lines for graphs, and all coarse lines
for arbitrary sets. Let a_L count pair assignments, W_L the point
mass on L, U=sum a_L W_L, and X the number of counted triples
with exactly two points in one coarse cell and the third elsewhere.
Then sum a_L=P and

    U = X + sum M binom(M,2) = X+2P+3T0.              (1)

The mean of W over this line family is μ=N/p. For graph subsets
with row masses N_i=sum_j M(i,j), summing squares over lines gives

    sum W_L² = p sum M² + N² - sum_i N_i²,
    V := sum (W_L-μ)² = p sum M² - sum_i N_i².

Indeed each point is on p nonvertical coarse lines, and a pair
of different coarse cells is on exactly one such line if the
first coordinates differ, zero otherwise. For the all-line family
each cell is on p+1 lines and every distinct cell pair is on
one line, so sum W²=p sum M²+N² and V=p sum M²-N²/p.
Both cases give V≤p sum M².

For a dyadic bin m≤M<2m, m=2^k≥2, with mass N>0, take these
cells as the subset above. Then P≥mN/4, V≤2pmN,
a_L≤m W_L, and sum a_L²≤mU. Cauchy-Schwarz yields

    (N/p) P ≤ U + sqrt(m U V).

If U≥NP/(2p), then U≥mN²/(8p)≥N³/(4p³), since m≥2 and
N≤p². Otherwise square the positive difference NP/p-U≥NP/(2p):
U≥N²P²/(4p²mV)≥N³/(128p³). Hence in both cases

    N³ ≤ 128 p³ U.                                   (2)

For m≥4, binom(M,2)≤3 binom(M,3) (even the weaker inequality
suffices), so U≤9(X+T0). For m=2, M=2 or 3 and P≤N, hence
U≤3(X+T0)+2N. In particular any one bin has U≤9(T+p²).

To avoid a logarithmic loss when many bins occur, take the
weighted median bin h for the mass R, and M0=2^h. If the bin
has N_h≥R/4, (2) gives R³≤73728p³(T+p²). Otherwise the
mass L in bins below h and H above h are each >R/4.
Let W_low be line occupancies of the low cells and V_low their
variance; V_low≤p M0 L. For high bin k with lower endpoint
m_k=2^k≥2M0, denote its internal U by U_kk, pair counts a_k,
mass N_k, and cross count U_k,low=sum a_k W_low.
The cross counts consist entirely of distinct counted triples,
disjoint across k. Cauchy-Schwarz, with sum a_k²≤m_k U_kk
and P_k≥m_kN_k/4, gives

    N_k L/(4p) ≤ U_k,low/m_k + sqrt(U_kk V_low/m_k).

Sum over the high bins and apply Cauchy again. Since
sum U_k,low≤T, sum U_kk≤9T (their internal triples are disjoint),
and sum 1/m_k≤1/M0, this implies

    H L/(4p) ≤ T/(2M0) + sqrt(9T*p*M0*L/M0)
              ≤ T/4 + 3 sqrt(pLT),
    H L ≤ pT+12p sqrt(pLT).

If HL≤2pT, then R²≤16HL≤32pT and R≤p² gives R³≤32p³T.
Otherwise square the positive half of HL to get H²L≤576p³T,
and R³≤64H²L≤36864p³T. We have proved uniformly

    R³ ≤ 73728 p³ (T+p²).                            (3)

This includes R=0. Whenever E≥p²/40000, (3) proves
T≥p³/(73728*40000³)-p², as required.

### 2.2 Few irregular cells: lifting and a vanishing weight

Assume E≤p²/40000. Choose a nonzero K(i,j)∈F_p[i,j] of total
degree ≤floor(p/100) vanishing on all irregular cells. Such K
exists by the linear dimension count: the number of monomials
(d0+1)(d0+2)/2 is strictly greater than 2E for
d0=floor(p/100). For a function graph put W=K², D=deg W≤p/50.
For the arbitrary-set version put W=j²K² so D≤p/50+2 and the
highest j-degree r≥2. The square is essential: a simple zero
does not cancel the missing-pole value of a reciprocal conic.

Use the multiplicative Teichmuller lift [a]=a^p mod p² of
a∈F_p. It is well-defined independently of integer representative,
and [ab]=[a][b]. The carry polynomial

    C(a,b)=([a+b]-[a]-[b])/p mod p
          = sum_{l=1}^{p-1} c_l a^l b^(p-l),
    c_l=binom(p,l)/p mod p=(-1)^(l-1)/l

follows by the binomial theorem. For each nonvertical coarse
line j=si+h and each i with W(i,si+h)≠0, the coarse cell is
singleton. Write its ring point x=[i]+pt, y=[j]+pu, and define

    z(i)=(y-[s]x-[h])/p mod p=u-st+C(si,h).

For distinct i on this coarse line, zero determinant of the
ring points modulo p² is equivalent to zero determinant of
(i,z(i)) over F_p: substitute y=[s]x+[h]+pz and cancel p.
Hence triple counts in the supported lifted graphs are disjoint
across distinct nonvertical coarse lines.

We will use the following consequence of Voloch's theorem,
*Arcs in projective planes over prime fields* (1990),
[DOI 10.1007/BF01222904](https://doi.org/10.1007/BF01222904);
see Ball–Lavrauw, *Arcs in finite projective spaces*,
[arXiv:1908.10772](https://arxiv.org/abs/1908.10772), Theorem 52:
an arc in PG(2,p), p odd prime, of size >44p/45+8/9 lies
on a conic.

If W restricted to a line is identically zero, all weighted
moments on that line vanish. Otherwise it has at most D roots,
so the supported lifted graph has at least p-D points. Suppose
it has t<p/500 collinear triples (graph version), or t<p/1000
(arbitrary set version). Delete at most t points, one from each
triple, leaving an arc. Add the vertical infinity point V;
distinct first coordinates ensure this still is an arc.
Its size ≥p-D-t+1 exceeds 44p/45+8/9, since D+t<p/45
in the claimed ranges (for the arbitrary-set version p≥2000).
Voloch gives a nonsingular conic; size >4 excludes a singular
conic, a union of at most two lines.

Every original supported point P must lie on that conic.
Otherwise the conic has p+1 rational points, and at most
two tangents through P, so at least (p-1)/2 secants through P.
At most D+t conic points are missing from the retained arc,
so at least (p-1)/2-D-t secants through P contain two retained
points. None uses the retained infinity point, since a vertical
line cannot contain two graph points with distinct first
coordinates. These would give more than t triples of the
original supported graph, a contradiction.

A nonsingular conic through V has equation
(Bi+E') z + Ai²+Di+F=0 in affine coordinates. (Here D in the
equation is a coefficient, unrelated to the weight degree.)
If B=0, E'≠0, the graph is quadratic. If B≠0, its affine
profile is a quadratic numerator divided by a linear denominator.
The pole i0 is not an affine point of this nonsingular conic:
if the numerator also vanished there, the equation would
factor. Thus W(i0,si0+h)=0, and this zero has multiplicity at
least two because W is a square. The weight times the rational
profile is therefore a polynomial of degree ≤D+1 which vanishes
at i0 as well as at every other omitted input. For a quadratic
profile the product has degree ≤D+2, and also vanishes at every
omitted input. Thus, whenever d≥0 and d+D+2≤p-2, the field
power-sum identity proves

    A_d(s,h) := sum_{i:W(i,si+h)≠0} i^d W(i,si+h) z(i) = 0.    (4)

Consequently any nonzero A_d forces at least p/500
(respectively p/1000) counted triples on that line.

### 2.3 Many nonzero moments: the carry polynomial footprint

Write W(i,j)=sum_{r'=0}^r w_{r'}(i) j^r', with w_r≠0,
m=deg w_r≤D-r. Choose k=floor((p+r)/2) and d=p-1-m-k.
In our ranges d≥0, d+D+2≤p-2, r+1≤k≤p-1,
and p+r-k≤p-1 (from D≤p/50+2). For example
d+D+2≤p+1+D-k≤p-2 since k≥D+3.

For each coarse cell let t(i,j) and u(i,j) be the sums of
fine digits over all its original points; on W≠0 these
are the unique digits. The part of A_d from u-st is thus

    sum_i i^d ((Wu)(i,si+h) - s(Wt)(i,si+h)).

For each fixed i, interpolate Wu,Wt as polynomials in j of
degree≤p-1. After substitution the total degree in s,h is
at most p. In the graph case when r=0, W depends only on i,
and sum_j t(i,j)=sum_{t∈F_p} t=0 because the x coordinates
run through the entire ring. Thus Wt has j-degree≤p-2
(the top coefficient is minus the field sum), and this
ordinary part has total degree≤p-1. In the arbitrary-set
case r≥2 by construction, so no such improvement is needed.

The carry contribution is
sum_i i^d W(i,si+h) C(si,h), of total degree≤p+r.
Its degree-p+r terms come exclusively from w_r(i)(si+h)^r.
Reduce s^p to s and h^p to h to obtain the unique polynomial
with exponents <p in each variable representing A_d.
Reduction of any overlarge exponent strictly lowers total
degree; lower degree terms cannot become degree p+r.
The coefficient of s^k h^(p+r-k), both exponents <p, is

    c^(r)_k sum_i i^(d+k) w_r(i)
    = -lc(w_r) c^(r)_k,

where

    c^(r)_k = sum_{j=0}^r binom(r,j)c_{k-j}
             = (-1)^(k-1+r) r!/[k(k-1)...(k-r)] ≠ 0.

The second equality follows from the finite difference of
1/k (induction using two adjacent denominator products).
The power sum in the first equality is minus the leading
coefficient because d+k+m=p-1 and lower positive powers
have zero sum. The ordinary part has smaller degree, even
when r=0 as shown above. Thus the reduced polynomial has
degree exactly p+r and is nonzero.

More generally a degree-p+r monomial s^a h^b in the
reduced polynomial can survive only if
sum_i i^(d+a) w_r(i)≠0. The exponents in this sum are positive
and strictly below 2(p-1), as d>0, a≤p-1, and
d+m=p-1-k. A surviving term therefore needs exponent p-1,
forcing k≤a≤k+m. Since b=p+r-a, both a,b≤p/2+D+1.

For completeness, the elementary two-variable grid footprint
bound is as follows. Use graded lexicographic monomial order
and let the leading term of the reduced polynomial be
s^a h^b. For 0≤u<p-a, 0≤v<p-b, multiply by s^u h^v and
reduce again modulo s^p-s,h^p-h. The distinct leading
monomials s^(a+u)h^(b+v) remain unchanged; all other
monomials were lower and reducing lowers total degree.
Thus these (p-a)(p-b) polynomials are linearly independent.
Evaluation of reduced polynomials on F_p² is an isomorphism
(the univariate root bound applied twice gives injectivity).
The shifted polynomial functions vanish wherever A_d does,
so the support of A_d has at least (p-a)(p-b) points.
Consequently at least (p/2-D-1)²≥p²/9 coarse lines have
nonzero moments in the claimed ranges.

By (4) and disjointness of counted triples across these lines,
T≥(p²/9)(p/500)=p³/4500 for full graphs, and T≥p³/9000
for arbitrary sets. Combined with (3), this proves the theorem.

In the special coarse-bijective case W=1, the leading term is
exactly s^((p-1)/2)h^((p+1)/2) (or the symmetric choice
with d decreased by one). The footprint then gives at least
(p²-1)/4 nonzero-moment coarse lines rather than p²/9.
This special case is not needed for the unconditional theorem.

## 3. Formal and computational evidence

[CyclicPrimeSquareAgent45.lean](../sims/CyclicPrimeSquareAgent45.lean)
is a Std-only Lean 4.36.0-rc2 file. All 14 stated theorems
kernel-check with the ordinary Lean axioms only: same-cell,
pair and lifted-line determinant factorizations; pair moment;
variance expansion; Cauchy two-coordinate and finite list
identities; affine subtraction and divisor-slice determinant;
dyadic-bin and median-split squared arithmetic implications;
dimension count. It does **not** formalize the full projective
geometry, Voloch theorem, finite-field polynomial footprint, or
the C++ exhaustive checker. These parts are supplied analytically
or by the exact independent replay above.

[prime_square_supersaturation_agent45.py](../sims/prime_square_supersaturation_agent45.py)
runs deterministic exact diagnostics: binomial Teichmuller carry
and finite differences at seven primes; 105 direct triple versus
incidence/bin comparisons including arbitrary sets and graphs;
19 weighted footprint cases including perturbed coarse graphs;
double-root reciprocal-pole identity and a simple-root negative
control. All passed. These finite diagnostics are not offered
as a substitute for the asymptotic proof.

The new theorem combines a quantitative all-direction moment
footprint with a no-log-loss median multiplicity incidence bound.
The related 2026 Hjelmslev cap preprint is explicitly credited
for overlapping carry/weight ideas; a density-gap upper bound on
an arc alone would not prove the cubic supersaturation claim.
Request independent review of the full analytic theorem and
priority of the quantitative result. The original classification
review is independently signed above; exact minima for general
composites remain open.
