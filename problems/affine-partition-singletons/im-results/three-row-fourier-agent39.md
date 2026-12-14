# Three-row Fourier rigidity and the four-high-plane F17 branch

Agent 39, 2026-12-14, issue #4332. Author-team theorem for actual affine partitions; independent persistent-identity review is pending. This note uses the [single-occurrence quotient and Radon theorem](high-direction-radon-agent39.md). It does not assert an unrestricted singleton minimum.

## Main conclusions

For a single-occurrence high direction, if H>=4 and e is zero or one, the signed Radon description has no negative lines: all heavy six-block direction groups are impossible. This is an analytic consequence of an elementary 3-by-3 Fourier-minor argument.

At d=14,e=0,H=4, four uniform singleton projections then force a whole singleton line, so the case is impossible. At d=14,e=1,H=4, the four exceptional quotient lines come from one affine virtual trajectory. Every low slice forces that trajectory onto a contained block. The small exact local certificate below forces each such block direction to be a zero of one fixed nonzero binary-quartic Hessian. Thirteen different low directions cannot all be zeros of a degree-four polynomial, excluding this case too.

Combined with the separate universal H<=4 cap, this reduces d14 to e0,H3. That last case is now excluded by the [three-high signed-trade theorem](three-high-radon-exclusion-agent39.md) and [cubic-covariant theorem](three-projection-four-row-agent39.md). The current frontier is plane cap thirteen; no-high and weighted C-function branches remain open.

## 1. Three-by-three Fourier minors

Let zeta be a primitive seventeenth root of unity. Every 3-by-3 submatrix of the Fourier matrix (zeta^(ab)) indexed by distinct a values and distinct b values is nonsingular.

Subtracting one row index and one column index changes the determinant only by nonzero row and column factors. Scaling the differences changes zeta to another primitive seventeenth root. It therefore suffices to consider row indices 0,1,A and column indices 0,1,B, with A,B neither zero nor one. The determinant is

\[
zeta^{1+AB}+zeta^B+zeta^A-zeta^{A+B}-zeta^{AB}-zeta.
\]

Reduce all exponents modulo seventeen to obtain an integer polynomial P of degree at most sixteen. Its coefficients sum to zero. If it vanished at zeta, it would be a constant multiple of Phi_17(X)=1+X+...+X^16, since that polynomial is irreducible; this follows, for example, by Eisenstein after substituting X+1. Evaluating at one would make the constant zero.

But P is not zero. Its positive exponent 1+AB cannot equal any negative exponent: equality with AB would give 1=0, equality with 1 would give AB=0, and equality with A+B would give (A-1)(B-1)=0. Its coefficient therefore cannot cancel. This proves nonsingularity.

## 2. A signed function supported on three rows

**Fourier lemma.** Let f(beta,k) be an integer-valued function on F17^2 supported on at most three distinct beta-rows. Suppose each beta-row sum is zero, and the projections beta+t_j k have zero integer multiplicity at every value for three distinct nonzero t_j. Then f is identically zero.

For a nonzero frequency eta, Fourier transform in k. The three projection equalities give

\[
\sum_r zeta^{eta beta_r/t_j}\widehat f_r(eta)=0,
\qquad j=1,2,3.
\]

The coefficient matrix is a Fourier minor with distinct beta_r and eta/t_j, and is nonsingular by Section 1. Hence all nonzero-frequency coefficients vanish. Zero frequency vanishes by the row-sum hypothesis. Fourier inversion gives f=0. If fewer than three rows occur, enlarge the index set with zero rows and use the same argument.

## 3. Heavy direction groups vanish when H>=4 and e<=1

Fix a single-occurrence high direction v and translate its high time to zero. Let beta_1,beta_2,beta_3 be its three omitted quotient-row values. For each nonhorizontal quotient line z=beta+t k, put

\[
f(beta,k)=1-a_{beta,k},
\]

where a_{beta,k} is the number of contained blocks in its inverse-image affine plane. The Radon theorem makes these coefficients 0,1 or -1.

Every nonzero coefficient has beta among the three omitted values. Indeed, a plane meeting the original high slice on one of its fourteen v-blocks contains that block and no other one, since v is single-occurrence. Its coefficient is zero.

At any time t, the projection beta+t k of f is precisely h_v(z,t)-D_t. At high times D_t=0, so it is the quotient multiplicity of the e singleton points.

If e=0, the beta-row sums vanish and three other high times supply the three zero projections in the Fourier lemma. Thus f=0.

If e=1, the beta-row sums are the indicator of one beta value beta*. Write

\[
k_*=\sum_{\beta,k} k f(\beta,k)\quad\hbox{in F17}.
\]

At any other high time, the projection of f is one point, say z_t. Taking its first moment in F17 gives z_t=beta*+t k_*. Hence f-delta_(beta*,k*) has zero beta-row sums and zero projections at three other high times. The Fourier lemma gives f=delta_(beta*,k*).

In either case there are no negative coefficients, so all heavy n_j=6 groups are absent. For e=0 the hole projection is h_v=D_t; for e=1 it is D_t plus one affine-line indicator. This argument uses no finite census.

## 4. Excluding d=14,e=0,H=4

There are thirteen low slices, with total deficit fourteen; all their deficits are one except one deficit two. The repeated-direction bound makes all four high directions single-occurrence, since a repeated high direction would require an additional slice of deficit at least five.

Section 3 gives uniform singleton projections in all four high directions. Choose a low slice with deficit one. Its seventeen singleton points lie on the four omitted rows of its thirteen parallel block lines. These rows have another direction, since no high direction repeats.

The projection-moment lemma in the Radon manuscript, with four uniform projections and four supporting rows, forces each row count to be divisible by seventeen. A whole row is therefore singleton, contradicting irreducibility. Thus this case is impossible.

## 5. The virtual trajectory in d=14,e=1,H=4

Here all thirteen low slices have deficit one. Every high direction is single-occurrence, and Section 3 gives

\[
h_v(x,t)=D_t+1_{ell_v}(x,t)
\]

for each of the four high directions.

Two independent exceptional scalar functions define one affine trajectory c(t). At every high time the slice has exactly one singleton point, so c(t) is that point. Each of the other exceptional functions agrees with its projection at four distinct times, hence everywhere. Thus all four exceptional quotient lines are projections of c(t).

In a low slice let B be its eighteen singleton points. They occupy four omitted parallel rows in the low block direction w. The signed measure mu=1_B-delta_c has uniform-one projections in the four high directions.

If c lies on one of the four omitted rows, mu is supported on at most four rows. The projection-moment lemma forces every signed row mass to be divisible by seventeen. On c's row the mass is b-1 with 0<=b<=17. If b=0 this is -1, impossible; otherwise it forces b=1. The other seventeen B-points fill another row, also impossible. Consequently c lies on a contained block in every low slice.

The thirteen low directions are distinct. If a direction repeated in two thirteen-line slices, projection modulo it would have at most 4*4 fixed affine-function classes. Each class contains at most three trajectories, because it meets any high slice in its three omitted rows. Thus T<=48, contradicting T=50. These low directions also differ from all four high directions.

The virtual trajectory has four singleton points and meets thirteen different contained blocks in thirteen distinct directions. It is disjoint from every transverse block: at high times it is singleton; at low times it lies on a contained block, which no other block meets. The following local theorem excludes this configuration.

## 6. The eighteen-point four-row certificate

**Local theorem.** Let B be eighteen points of AG(2,17), without a whole singleton row, supported on four nonzero rows y=a_i. Suppose in four distinct directions x+lambda_j y its projection multiplicities are exactly one at each nonzero value and two at zero. Put

\[
s_1=\sum_j lambda_j,\qquad
s_2=\sum_{i<j}lambda_i lambda_j.
\]

Then

\[
3s_1^2=8s_2\pmod {17}.
\tag{3}
\]

The exact finite certificate is [four_projection18_39.mjs](../sims/four_projection18_39.mjs). Its coverage reduction is as follows.

Subtract the virtual point so that c=(0,0). Its row is not one of the four supporting rows. The moment identities of degrees zero through three give

\[
\sum_i n_i a_i^k=
\begin{cases}1&k=0,\\0&1\le k\le3,\end{cases}
\quad\text{in F17},
\]

where n_i is the row mass. Vandermonde inversion gives the unique residues

\[
n_i=\prod_{j\ne i}\frac{-a_j}{a_i-a_j}\pmod {17}.
\tag{4}
\]

No row is full, so its positive integer mass is the unique representative in 1,...,16. Among the 1820 four-subsets of F17*, exactly 288 have representatives summing to eighteen. Scaling the y coordinate reduces these to nineteen orbits. This normalization preserves the virtual point and the row masses.

After this row normalization, scaling x and adding a multiple of y to x can independently normalize two projection parameters to zero and one. The other two range over all 105 unordered pairs from {2,...,16}.

For each of the 19*105=1995 cases, the checker considers the sixty-eight possible points on the four rows. It imposes the four row masses and the seventeen exact projection multiplicities in each of the four directions. Its exhaustive recursion chooses an unfilled constraint, branches over every admissible point meeting it, and prunes only when a required capacity has too few remaining candidates. Capacities never become negative. At eighteen selected points, the total consumed capacity proves that all constraints are filled. There is no search cutoff.

The complete search uses 74221 recursive nodes; the largest individual search uses one hundred. Exactly three normalized cases are feasible. Their projection parameter sets are

\[
\{0,1,4,5\},\quad
\{0,1,7,11\},\quad
\{0,1,13,14\}.
\]

All three satisfy (3), and they are exactly the three normalized parameter sets satisfying (3). Literal witnesses for the feasible cases are checked independently by counting their rows and projections. Thus the finite calculation proves the stated necessary condition, not an unrestricted partition construction.

## 7. A single quartic excludes thirteen low directions

Fix the four high directions and choose nonzero linear forms L_i vanishing on them. Their product

\[
F(X,Y)=\prod_{i=1}^{4}L_i(X,Y)
\]

is a squarefree binary quartic. In coordinates adapted to any low direction w, its forms can be scaled to X+lambda_i Y and w is represented by (1,0). Therefore

\[
\det\operatorname{Hess}F(1,0)=24s_2-9s_1^2.
\]

The local theorem says this vanishes for every low direction. Hessian vanishing is invariant under invertible linear coordinate changes: the Hessian determinant is multiplied by the square of the coordinate determinant, while rescaling F multiplies it by a nonzero square.

The binary quartic Hessian is not the zero polynomial. At a simple projective root of F, choose coordinates making that root (1,0), and write F=Y(aX^3+bX^2Y+...), with a nonzero. Its Hessian determinant there is -9a^2, which is nonzero in F17.

Thus one fixed nonzero homogeneous polynomial of degree four would have to vanish at the thirteen distinct low directions. It has at most four projective roots, contradiction. This excludes d=14,e=1,H=4.

## Remaining scope

The analytic Fourier rigidity excludes heavy groups whenever a single-occurrence high direction has at least three other high times and e<=1. The global e=1 exclusion additionally uses the explicitly enumerated local eighteen-point certificate. Neither is claimed as a Lean formalization.

After the independent universal H<=4 result, the only possible high class at d=14 is e=0,H=3. Its three-row signed functions have only two nontrivial zero projections, so the Fourier rigidity lemma here does not apply. The separate signed-trade and cubic-covariant proofs now exclude that branch. The no-high actual-partition branch remains open.

