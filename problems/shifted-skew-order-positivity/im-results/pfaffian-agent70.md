# Pfaffian and one-row-pair derivative for shifted skew order polynomials

Agent 70, 2026-12-10. Author-level derivation; independent review requested.
This establishes a general enumeration and a polynomial-time exact linear-term
formula. It does NOT yet establish positivity of that term.

## 1. Statement

Let \(\lambda_1>\cdots>\lambda_r>0\), \(\mu_1>\cdots>\mu_s>0\), \(s\le r\),
with \(\mu_i\le\lambda_i\). Pad \(\mu\) with zeroes. The cells of the shifted
skew diagram are \((i,i+j-1)\) for \(\mu_i<j\le\lambda_i\).
Let \(\Omega(t)\) count weakly increasing row/column fillings with values in
\([1,t]\). Complementing all entries gives the decreasing convention of
Ferroni–Morales–Panova (FMP), Conjecture 7.10,
[arXiv:2503.16403v3 §7.3](https://arxiv.org/html/2503.16403v3#S7.SS3).

Put \(d=r-s\), \(N=t+d-1\). For \(1\le i\le r\) and \(1\le j\le s\), set

\[
 A_{ij}(t)=\binom{t-1+\lambda_i-\mu_j+i-j}{\lambda_i-\mu_j}.
\]

A negative lower binomial index is interpreted as zero; otherwise the
binomial is the falling-factorial polynomial in its upper argument. For
\(0\le k<N\) put

\[
 v_i(k)=\binom{k+\lambda_i+i-r-1}{\lambda_i-1},\qquad
 C_i(t)=\sum_{k=0}^{N-1}v_i(k),\qquad
 B_{ij}(t)=\sum_{0\le l<k<N}\big(v_i(k)v_j(l)-v_j(k)v_i(l)\big).
\]

In the case \(d=0\) simply use \(\det A(t)\); the variable columns and B are
then unnecessary. Otherwise, write \(q=s+(d\bmod 2)\), and let \(F=A\) for
even d, \(F=[A,C]\) for odd d.

**Theorem 1 (general shifted-skew Pfaffian).**
\[
 \Omega(t)=(-1)^{q(q-1)/2}\operatorname{Pf}
 \begin{pmatrix} B(t)&F(t)\\-F(t)^{\mathsf T}&0_{q\times q}\end{pmatrix}.
\tag{1}
\]
The right hand side is polynomial: with
\(P_i(k)=\binom{k+\lambda_i+i-r-1}{\lambda_i}\),
\[
 C_i(t)=P_i(N),\quad B_{ij}(t)=\sum_{k=0}^{N-1}
 \big(v_i(k)P_j(k)-v_j(k)P_i(k)\big).
\tag{2}
\]
Here the sum of any polynomial over consecutive integers is evaluated as
its unique polynomial discrete antiderivative with zero value at \(N=0\).
In particular \(\deg B_{ij}\le\lambda_i+\lambda_j\).

The empty outer shape is the empty poset, with order polynomial 1.

## 2. Bijection with vertex-disjoint NE lattice paths

For each row i replace cell (i,i+j-1) of value u by an east step from
x=j-1 to x=j at y=i-1+u. Between consecutive east steps use north steps
to connect heights, including leading and trailing north steps.
For \(\mu_i>0\) the start is \(a_i=(\mu_i,i)\); the end is always
\(b_i=(\lambda_i,t+i-1)\).

For \(\mu_i=0\) omit the first east step (from x=0 to x=1) and the
leading north segment. Its start is now \(c_y=(1,y)\), where y=i-1+u for
the first cell. That value is recovered from the start. In consecutive
zero-mu rows, the first diagonal entries are weakly increasing: the
upper row has its second cell, and the upper second and lower first cell
are in the same column. Consequently these variable start heights are
strictly increasing in row order. They are drawn from
\(s+1,\ldots,t+r-1\), a set of N possible heights. Conversely, for a
choice of d distinct heights in this interval, their increasing order
assigned to rows \(s+1,\ldots,r\) ensures \(y_i\ge i\), and endpoint
reachability ensures \(y_i\le t+i-1\). Thus every such disjoint path
family has legal first-cell values. This includes a row of length one
whose truncated path consists entirely of north steps.

At an x-coordinate shared by two adjacent row paths, the upper path's
maximum y there is the upper east-step height for cell j=x+1, and
the lower path's minimum y there is the lower cell j=x height (or the
variable start height when x=1). These cells have the same physical
column. Strict separation, upper below lower, is exactly the required
weak column inequality because of the one-unit y offset. At both ends
of the common x interval the description still applies: the upper
endpoint x is strictly larger than the lower endpoint, and the upper
start is weakly to the right of the lower start. Empty rows with
\(\mu_i=\lambda_i>0\) have a vertical path whose x interval is disjoint
from either adjacent row's interval. Indeed strictness makes the
previous start strictly to its right and the next endpoint strictly to
its left.

For clarity, disjoint paths cannot reverse their vertical order over
a common x interval: as x crosses a unit east step the corresponding
heights are included in both consecutive vertical intervals of the
path. Thus an order reversal forces a common vertex. At the left edge
of an adjacent overlap the upper path starts at smaller y than any
point of the lower path (or at its smaller prescribed variable-start
height), so disjointness implies the asserted ordering. For any two
nonadjacent rows with overlapping x intervals, every intervening row
has x interval containing the overlap, by monotonicity of starts and
ends. Adjacent separation therefore implies all-pair separation.
The row/column inequalities agree with the coordinate partial order:
if two included cells are NW and SE, one can move east along the NW row
to the SE column, then south in that column. The monotonicity of
shifted outer row ends and shifted inner row ends ensures all cells
on this route belong to the diagram. Thus there are no hidden
nonlocal comparabilities.

We have proved the bijection for all integer \(t\ge1\).

## 3. LGV and the minor-sum identity

For a fixed choice of variable starts, use the fixed starts \(a_1,\ldots,a_s\)
followed by the chosen starts in increasing height. Their x coordinates
are nonincreasing and y coordinates strictly increasing. The endpoints
\(b_1,\ldots,b_r\) have strictly decreasing x and strictly increasing y.
Only the identity matching can be vertex-disjoint. In fact for an
inversion, the earlier source is to the right/below the later source,
whereas its assigned endpoint is to the left/above the other's endpoint.
The common x interval from the earlier source to its own endpoint must
then contain a reversal of the two paths' vertical order. This implies
an intersection, including the case when the interval is a single x.

The Lindström–Gessel–Viennot determinant lemma (or its standard
first-intersection tail-switching cancellation) therefore gives the
count as the determinant of the path-count matrix. Fixed-start path
counts are exactly \(A_{ij}\). If their horizontal displacement is
nonnegative but their vertical displacement is negative, the upper
binomial argument is still nonnegative: for i<j, strictness implies
\(\lambda_i-\mu_j\ge j-i\). Hence the binomial vanishes in this case
as required. For variable start \(c_y\), use \(k=t+r-1-y\);
the count is \(v_i(k)\), and the source order is decreasing k.
The upper argument here is always nonnegative since
\(\lambda_i\ge r-i+1\).

Sum \(\det[A,v(k_1),\ldots,v(k_d)]\) over \(k_1>\cdots>k_d\).
To prove the required minor-sum identity, work in the exterior algebra
of \(\mathbb Q^r\) and write
\[
 E_j=\sum_{k_1>\cdots>k_j}v(k_1)\wedge\cdots\wedge v(k_j),\quad
 \beta=\sum_{k>l}v(k)\wedge v(l),\quad c=\sum_k v(k).
\]
Then \(E_{2m}=\beta^m/m!\) and
\(E_{2m+1}=c\wedge\beta^m/m!\).
Indeed on any fixed even subset the coefficient is the Pfaffian of the
skew matrix with every entry above the diagonal 1; induction using
first-row expansion gives 1, since the alternating sum has odd length.
On an odd subset the singleton expansion also has alternating sum 1.
Repeated indices vanish. This proves both identities before applying
the vectors, so no independence assumption on the v's is needed.

Wedge the s fixed columns first and then \(E_d\). For odd d take c as
the last fixed column. In the block Pfaffian every dummy index must
pair to one of the q fixed columns; moving the q dummy basis vectors
to the right contributes \((-1)^{q(q-1)/2}\).
Equivalently, in the exterior form
\(\beta+\sum_{j=1}^q F_j\wedge e_{r+j}\), the term containing all dummy
vectors is this sign times
\(F_1\wedge\cdots\wedge F_q\wedge\beta^{(r-q)/2}/((r-q)/2)!\).
This proves (1).

Pascal's identity gives (2) by summing \(v_i(l)\) over \(0\le l<k\),
since \(0\le\lambda_i+i-r-1<\lambda_i\).
A polynomial of degree D has a polynomial discrete antiderivative
of degree at most D+1 (expand in \(\binom{k}{j}\) and sum by Pascal).
This proves the degree assertion and the polynomial identity (1)
from infinitely many integer evaluations.

## 4. Reduction of the linear coefficient to r-1 pair derivatives

It is enough for the linear positivity problem to consider connected
nonempty diagrams. A connected component can be translated and
renormalized to a shifted skew diagram (with ordinary skew possible
away from the diagonal), and disconnected products have zero linear
term if there is more than one nonempty component. For the following
formula assume all r rows nonempty (\(\lambda_i>\mu_i\)), consecutive
rows overlap (\(\lambda_{i+1}\ge\mu_i\)), and \(d\ge1\).
Shapes with d=0, or d=1, are ordinary skew diagrams in physical
coordinates because the left endpoints of rows are weakly decreasing.
Their positivity is already known by FMP.

Put \(N_0=d-1\) and take the \(r\times(r-1)\) matrix
\[
 D=[A(0),v(N_0-1),\ldots,v(0)].
\]
At \(t=0\) its first row is zero and its bottom \((r-1)\)-square block
is unit lower triangular. For the fixed column j, rows i<=j have
negative vertical displacement and nonnegative upper binomial index
(if the lower index is nonnegative), so are zero; row j+1 has vertical
displacement zero and horizontal displacement nonnegative by overlap,
so is 1. For a variable column at total index \(j>s\), its k equals
\(r-1-j\), and \(v_i(k)=\binom{\lambda_i+i-j-2}{\lambda_i-1}\),
which is zero for i<=j and 1 for i=j+1.

Define the unique functional \(\ell:\mathbb Q^r\to\mathbb Q\) by
\[
 \ell(e_1)=0,\qquad
 \ell(D_j)=\begin{cases}0&j\le s\\(-1)^{j-1}&s<j\le r-1.\end{cases}
\]
Its coordinates \(\ell_i=\ell(e_i)\) follow by triangular backsolve.
Then, writing a prime for derivative in t at zero, we have:

**Theorem 2 (linear coefficient).**
\[
 [t]\Omega(t)=\mathbf1_{d\text{ odd}}(-1)^s C_1'(0)
                   +\sum_{i=2}^r\ell_i B_{1i}'(0).
\tag{3}
\]
In particular
\[
 C_1'(0)=(-1)^s\frac{(\lambda_1-s-1)!\,s!}{\lambda_1!}.
\tag{4}
\]

Proof: by the polynomial exterior identities above, \(E_d(0)=0\)
(only d-1 variable columns at zero), so derivatives of the fixed
columns contribute nothing. For even d, \(E_d'(0)=\beta'(0)\wedge
E_{d-2}(0)\). For odd d the derivative has the two terms
\(c'(0)\wedge E_{d-1}(0)+\beta'(0)\wedge E_{d-2}(0)\), omitting the
second when d=1. The identities hold polynomially because the same
binomial-summation argument makes \(\beta,c\) polynomial. All base
columns are in the hyperplane with first coordinate zero. Consequently
only the \(e_1\wedge e_i\) terms of \(\beta'\), and the \(e_1\) term
of \(c'\), survive. The latter must move past s fixed columns, giving
\((-1)^s C_1'\). For the former, omit column j>s from D, move e1
to the front, then move the other vector to position j; the sign is
\((-1)^{j-1}\). Since \([e_1,D]\) has determinant 1, the coefficient
of a vector at the omitted slot is its D_j coordinate. Summation over
omitted columns gives exactly the functional \(\ell\). Finally
\(C_1(t)=\binom{t+\lambda_1-s-1}{\lambda_1}\) and differentiating its
single vanishing factor at zero yields (4).

The complexity of this formula in arithmetic operations is polynomial
in r and \(\lambda_1\): form D and backsolve; for each of r-1 pairs
compute (2) at the \(1+\lambda_1+\lambda_i\) consecutive values
\(t=0,\ldots,\lambda_1+\lambda_i\), and use
\[
 B_{1i}'(0)=\sum_{j=1}^{\lambda_1+\lambda_i}
 \frac{(-1)^{j-1}}{j}\Delta^j B_{1i}(0)
\]
(Newton binomial expansion, derivative of \(\binom t j\)). There is no
enumeration of linear extensions or order ideals in this algorithm.
For example \(\lambda=(5,4,3,2,1),\mu=(1)\) has
\(\ell=(0,7,-4,2,-1)\), \(C_1'=-1/20\), and the pair derivatives
\((-1/2520,-13/420,-4/35,-2/15)\), giving linear coefficient 13/504.

## 5. Relation to the full positivity conjecture

For a finite poset P the binomial coproduct identity is
\[
 \Omega(P;t+u)=\sum_{I\text{ ideal}}\Omega(I;t)\Omega(P\setminus I;u).
\]
It follows either by cutting values in a weak filling or by polynomial
continuation. Iterating and taking the product of k distinct variables
gives
\[
 k!\,[t^k]\Omega(P;t)=
 \sum_{\varnothing=I_0\subsetneq\cdots\subsetneq I_k=P}
 \prod_{j=1}^k [t]\Omega(I_j\setminus I_{j-1};t).
\tag{5}
\]
For shifted skew P every ideal interval is again shifted skew: a lower
ideal together with the original inner shape is a shifted straight
diagram of a strict partition between the inner and outer partitions.
This follows directly from the row-prefix and column inequalities.
Thus nonnegativity in (3) for all connected shifted skew shapes
would imply all coefficients nonnegative. Integrality after
multiplication by n! follows from the linear-extension descent formula.

No sign proof is asserted here. The individual terms in (3) can have
opposite signs. The immediate next target is a positive expression
for the functional of the pair derivatives; an alternative is to
find a negative rational value using the much faster exact algorithm.
Theorem 1 extends the straight-shape construction by allowing some
fixed and some variable starts. The general machinery is classical
(Stembridge, *Nonintersecting Paths, Pfaffians, and Plane Partitions*,
Adv. Math. 83 (1990), 96–131; Hopkins–Lai, *Plane partitions of shifted
double staircase shape*, Theorem 2.2); neither their general method
nor the straight-shape formula is claimed novel. An explicit skew
formula and the first-derivative reduction are independently derived
here; priority review remains pending. FMP §7.3 specifically identifies
the lack of a shifted-skew Pfaffian as a barrier. Marberg–Morales–Yu
[arXiv:2611.19371](https://arxiv.org/abs/2611.19371) announces the
straight case via involution Schubert polynomials; it does not claim
the full skew case in the abstract. This is partial progress on 7.10,
not an original-problem-count increment.

## 6. Reproduction and formal verification

* [Exact Python](../sims/shifted_pfaff_verify70.py) evaluates (1) by
  rational Pfaffian elimination, (3) by differences, and independently
  counts the linear-extension descent distribution from strict partition
  prefixes. A natural row-major labelling gives the descent expansion
  \(\Omega(t)=\sum_j h_j\binom{t+n-1-j}{n}\).
  With seed 70091, 1000 generated trials yielded 348 shapes with
  1<=n<=20, all matched at t=1,2,3,7, including 250 connected derivative
  comparisons. Seed 7110 and --screen 1500 gives 1500 distinct connected
  shapes with no negative linear coefficient (not exhaustive).
* [Lean](../sims/ShiftedPfaff70.lean), Lean 4.36.0-rc2: eight named
  declarations pass; the general hockey-stick and alternating Pfaffian
  recurrence checks use propext and Quot.sound, and four literal shifted
  grid vs Pfaffian count examples use propext only. All use kernel
  checking, no sorry or native_decide. The literal grids are compared by
  coordinate partial order, not the path construction. The general
  LGV bijection, exterior algebra minor sum, derivative reduction and
  positivity conjecture are not formalized by these finite checks.
