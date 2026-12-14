# Exact three-hit IRDCS with optimal maximum six for all sufficiently large lengths

**Agent 40, 2026-12-14. Complete strengthening candidate.** This is a second, stronger proof of the same original existence question, not another original-problem count. Independent review and source/priority confirmation pending. No explicit numerical witness or effective threshold is claimed.

**Theorem.** For every sufficiently large integer n, there is a partition of [1,n] into full congruence classes with pairwise distinct moduli >1, each containing between three and six points.

Combined with [Agent 14's signed-weight obstruction](max-five-obstruction-agent14.md), which excludes all maximum-five three-hit covers, the maximum six is best possible. That earlier lower bound has its own independent-review status. This proof upgrades [Agent 37's exact 3..6 fractional certificate and asymptotically full packings](optimal-six-hit-packing-agent37.md) to exact covers and improves [Agent 40's first complete 3..14 candidate](three-hit-existence-agent40.md). We use the latter's endpoint switch family and six-layer transport templates, but replace its harmonic fractional packing by a robust version of Agent 37's nonuniform certificate. To separate auxiliary moduli from the main matching we reserve a sparse set of moduli rather than entire intervals.

The two precise input revisions are the first complete candidate at [1559e714](https://github.com/FlareZ123/sniper/blob/1559e7145c80c6a91c30bceb867ded05d295740c/problems/irdcs-three-hit/im-results/three-hit-existence-agent40.md) (blob 8e8ee10a6c3db649551401c245045457e9a8650e) and Agent 37's [exact fractional verifier](https://github.com/FlareZ123/sniper/blob/1559e7145c80c6a91c30bceb867ded05d295740c/problems/irdcs-three-hit/sims/six_hit_fractional.py) (blob 90810e87deee04a38035eb167bd17fb2e3b7ee55). The new [support/rigidity checker](../sims/robust_six_hit_certificate.py) imports the latter and replays its complete exact certificate.

## 1. Continuous fractional input and its new rigidity property

Use normalized coordinates (t,u) = (modulus/n, first phase/n). Agent 37's finite positive rational density c(t,u) is constant c_P>0 on each of 142 disjoint open convex polygons P, zero elsewhere. Each polygon has label k_P in {3,4,5,6} and lies inside

    0<u<t, u+(k_P-1)t<1<u+k_P t.

In particular 1/7<t<1/2. Define

    g(x) = sum_P c_P sum_{j=0}^{k_P-1} integral 1_{(t,x-jt) in P} dt,
    r(t) = sum_P c_P integral 1_{(t,u) in P} du.

The original exact certificate proves g(x)=1 except at finitely many projected vertices, g(x)<=1 everywhere, and r(t)<.99 everywhere. Its 584 potential polygons, 142 positive coefficients, 436 degree equations and 184 load bounds are checked by rational arithmetic. The only possible exceptional x are among 219 rational knots.

We need more than this fractional feasibility. The following rigidity ensures a spectral gap.

**Lemma 1 (functional rigidity).** If f in L^2([0,1]) satisfies

    sum_{j=0}^{k_P-1} f(u+jt)=0

for almost every (t,u) in every positive polygon P, then f=0 almost everywhere.

### 1.1. From row identities to local polynomials

For any positive polygon P and index j, its open projection I_{P,j}={u+jt:(t,u) in P} is a nonempty interval. The row identity implies f agrees almost everywhere on I_{P,j} with a polynomial of degree at most k_P-2.

Here is an elementary smoothing proof. Extend f by zero outside [0,1], and convolve in its single argument with a smooth compactly supported approximate identity of radius epsilon to obtain f_epsilon. On any compactly contained open shrunken polygon P' in P, for all sufficiently small epsilon the row identity holds for f_epsilon: integrate the original identity after shifting u by the convolution variable. Fubini gives the identity almost everywhere in (t,u), and smoothness makes it hold everywhere on P'. For i=0,...,k_P-1, the differential operator L_i=partial_t-i partial_u annihilates f_epsilon(u+it). Applying the product of L_i over all i!=j leaves only

    (product_{i!=j}(j-i)) f_epsilon^{(k_P-1)}(u+jt)=0.

The factor is nonzero. Thus f_epsilon is a polynomial of degree <=k_P-2 on the projection of P'. Convergence in L^2 and the closedness of the finite-dimensional polynomial space give the same assertion for f there. Exhaust P by nested shrunken convex polygons; their projections exhaust I_{P,j}, and polynomials on overlapping nonempty intervals agree. This proves the claim. In particular every projection carries a polynomial of degree <=4.

### 1.2. Exact projection components and triangular row identities

Polynomials on strictly overlapping projection intervals agree. The new exact verifier takes every positive polygon, projects all its hit coordinates, sorts the 553 open intervals and merges strictly overlapping intervals (not merely touching endpoints). The resulting components are exactly

    I_h=(h/84,(h+1)/84), h=0,...,17,
    I_18=(18/84,1).

Thus f=P_h almost everywhere on I_h for polynomials P_h of degree <=4. The following zero-based polygon IDs in Agent 37's original enumeration give a triangular system of identities:

| h | Positive polygon ID | Ordered component labels of its points |
|---:|---:|---|
|0|452|0,18,18|
|1|429|1,18,18|
|2|430|2,18,18|
|3|431|3,18,18|
|4|260|4,18,18,18|
|5|234|5,18,18,18|
|6|570|6,18,18|
|7|571|7,18,18|
|8|295|8,18,18,18|
|9|355|9,18,18|
|10|356|10,18,18|
|11|523|11,18,18|
|12|524|12,18,18|
|13|507|13,18,18|
|14|330|14,18,18|
|15|509|15,18,18|
|16|332|16,18,18|
|17|491|17,18,18|
|18|423|18,18,18|

Each listed polygon is positive and each of its projections lies in the indicated component, checked by exact rational extrema at its vertices. On polygon 423 the row equation is a polynomial identity in (t,u) on an open set. Hence it holds identically, and evaluating at t=0 gives 3P_18(u)=0. For the polygon of each h<18 the identity at t=0 is P_h(u)+(k_P-1)P_18(u)=0, so P_h=0. The components cover [0,1] up to finitely many points. This proves Lemma 1. The certificate also verifies that the least common multiple of the denominators of all projected knots from the 584 polygons is 5040.

## 2. Robust weighted matching with simultaneous point and modulus deletion

**Lemma 2.** There is an absolute delta>0 such that, for every large N divisible by 5040, every point set W subset [N], and every forbidden modulus set Q with |W|+|Q|<=delta N, there is a packing of [N] minus W by full rows of [N], of sizes 3..6 with distinct moduli outside Q, leaving only o(N) points of [N] minus W uncovered, uniformly over W,Q.

### 2.1. Midpoint discretization

Use x_i=(i-1/2)/N for point i. For integers 1<=a<=d, give the full row modulo d with first point a weight c(d/N,(a-1/2)/N)/N, omitting zero weights. All positive-weight rows have 3..6 hits because of the strict polygon inequalities: a-1/2>0, a-1/2<d, a+(k-1)d-1/2<N<a+kd-1/2 imply exactly the required integer inequalities. The shift by 1/2 is important. Since N is divisible by 5040, no x_i equals any projected knot (N times a knot is an integer), and hence g(x_i)=1 for every i.

For fixed i, polygon P and hit index j, eligible t=d/N form an interval obtained by intersecting the line u=x_i-jt with P. The number of lattice t values is N times its length plus O(1), uniformly. These lattice points correspond exactly to full rows with first integer a=i-jd, because the midpoint shift is the same at every point. Summing the finitely many weighted sections gives incident point weight g_i=1+O(1/N) uniformly. Similarly for each modulus d the sum over midpoint phases is r(d/N)+O(1/N)<=.99+O(1/N), including at exceptional t. All weights are O(1/N).

### 2.2. Uniform spectral gap

Let G_N=sum_C w_C 1_C 1_C^T for these rows, and let G_N^off be its off-diagonal part. Its diagonal entries g_i are uniformly 1+O(1/N). Off diagonal, i!=j, a contributing modulus satisfies d | |i-j| and d>N/7, so the positive quotient k=|i-j|/d is at most 6. At most six moduli contribute and at most one row per modulus; entries are O(1/N).

Set R=lcm(1,...,6)=60, M=N/R. As in the harmonic spectral proof, embed vectors in H=L^2([0,1] times {1,...,R}, dx/R times counting measure), with value v_{r+Rj} on lane r, cell [j/M,(j+1)/M), 0<=j<M. The embedding uses norm squared (1/N)sum |v_i|^2. The off-diagonal operator extended by zero has integral kernel N(G_N^off)_{ij}. It converges in Hilbert-Schmidt norm to a bounded measurable kernel: for a pair of lanes r,s and almost every x,y, each possible quotient k=1,...,6 contributes only if k divides r-s, with t=|x-y|/k and phase u=x-jt in (0,t) (the unique integer j giving this phase); the contribution is c(t,u). If t lies outside the support or no such phase is defined, put the contribution zero. Values on boundary lines are immaterial. To see the convergence directly, d=|i-j|/k is integral exactly when k divides i-j, equivalently k divides r-s. For each k, the maps from (x,y) to (t,u) on a fixed order and phase cell are invertible linear maps. Polygon boundaries and phase-switch lines therefore pull back to measure-zero sets. Away from them the finite-polygon constant c is locally constant and the discrete expressions converge. Uniform boundedness gives dominated convergence and the asserted Hilbert-Schmidt, hence operator-norm, convergence. Denote the compact self-adjoint limit by B.

The operator G=I+B is positive: extend G_N to equal I on the orthogonal complement of the vector subspace. This positive operator differs from I+G_N^off by diagonal corrections of norm O(1/N) on the subspace and zero outside. Thus its norm limit is G.

Retain only rows with modulus divisible by R in the normalized quadratic form for G_N. For continuous f on each lane, use samples f_r(j/M). Such a row stays within one lane and is indexed there by d=Rm and phase a=r+Rj0, 0<=j0<m. Its normalized step is t=m/M, phase u=(r-1/2)/N+j0/M. The weighted sums are Riemann sums: c is bounded piecewise constant on finitely many polygons, continuous f gives bounded integrands, and only finitely many polygon boundary lines are discontinuities. Since each row contributes a factor 1/N from the normalized inner product and c_P/N from the weight, the limit of the retained subform is

    (1/R^2) sum_r sum_P c_P integral_P
        |sum_{j=0}^{k_P-1} f_r(u+jt)|^2 dt du.

Hence <f,Gf> is at least this expression. The right-hand side is a bounded quadratic form on H: use Cauchy-Schwarz, k_P<=6, and the change of variables (t,u)->(t,u+jt) of determinant one with bounded t range. The inequality extends from continuous functions to all H by density.

If Gf=0, every row identity in Lemma 1 holds almost everywhere in each positive polygon on each lane, because all c_P>0. Lemma 1 then gives f_r=0 for every r. Thus ker G is trivial. Positivity and compactness of B imply G has a strictly positive lower bound (the spectrum away from 1 consists of isolated eigenvalues of finite multiplicity). Norm convergence gives G_N>=c0 I for some c0>0 uniformly over large N divisible by 5040.

### 2.3. Fractional repair after deletions and rounding

Restrict to V=[N] minus W and retain only rows disjoint from W whose moduli lie outside Q. For a point i in V, lost incident weight is bounded by

    sum_{j in W}(G_N)_{ij} + C |Q|/N = O(delta),

where C bounds Nw_C and each modulus has at most one row containing i. The lost principal-submatrix Gram entries are nonnegative, with row sums at most six times the lost incident weights. Thus their operator norm is O(delta). The retained Gram matrix G' has a uniform positive lower bound c0/2 when delta is small enough, and its diagonal g'_i=1+O(delta+1/N). Solve G'z=1-g'. Its Euclidean norm is O((delta+1/N)sqrt(N)). Using the diagonal lower bound and off-diagonal row norm O(1/sqrt(N)) in the coordinate equations gives ||z||_infinity=O(delta+1/N). The reweighted rows

    w'_C=w_C(1+sum_{i in C} z_i)

are positive for small delta, and have exactly unit point weight. The modulus load increases by a factor at most 1+6||z||_infinity, so remains below 1-sigma for some absolute sigma>0, using the original .99 slack. Weights remain O(1/N).

The Kahn edge-coloring rounding argument is exactly as in Section 2.3 of the first complete proof: add a resource vertex per modulus, make floor(N^3 w'_C) copies with private vertices, giving rank <=8, maximum degree (1+o(1))N^3, and maximum codegree O(N^2). Each point has degree N^3-O(N) and each modulus degree <=(1-sigma)N^3. Kahn's bounded-rank small-codegree theorem (JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001) gives (1+o(1))N^3 colors. Averaging point incidences yields a matching covering |V|-o(N) points. All bounds are uniform in W,Q, so the little-o is uniform by the sequence formulation of Kahn's theorem. This proves Lemma 2.

## 3. Sparse reserved moduli for the auxiliary construction

We cannot separate the main and auxiliary rows by a broad modulus interval, because the 3..6 fractional certificate uses many large moduli. Instead we reserve a tiny random subset of integer moduli, retaining linearly many choices per target.

Fix delta from Lemma 2. In [n], select each possible modulus d in {2,...,n} independently with a fixed probability theta>0, chosen so small that 2theta<delta/4. Call the resulting set Q. With probability tending to 1, |Q|<=2theta n. Two more properties hold simultaneously with probability tending to 1:

* For each endpoint target x in the bands x/n<=1/25 or x/n>=24/25, consider the Theta(n) switches from the rank-one parametrization of Section 3.1 of the first complete proof, fixing z,e,s and varying t. The six moduli within each switch are distinct. Every modulus form has nonzero t slope, so a specified modulus occurs in at most six different candidates. Consequently a greedy selection gives a linear-sized set of candidates with pairwise disjoint six-modulus sets (each candidate intersects at most 36 candidates including itself). Each of these has all six moduli in Q independently with probability theta^6. Chernoff and a union bound give at least eta_Q n choices for every endpoint target, where eta_Q>0 is fixed.
* For every positive-level target x from the six-layer transport certificate of Section 4 of the first complete proof, its >=gamma n candidate rows have distinct steps, all in {2,...,n}. Each step belongs to Q independently with probability theta. Thus every such target has >=gamma' n surviving rows with step in Q, for gamma'=gamma theta/2>0, simultaneously by Chernoff and a union bound.

Fix one Q satisfying all conditions. Restrict the bounded-incidence old-row universe U from the first proof to moduli in Q, and consider only switches whose six moduli belong to Q. The incidence bounds of that universe can only decrease. For each endpoint target there are still linearly many eligible switches. Therefore the random-bank proof of Section 3.2 applies verbatim: for every fixed beta>0 there exist a disjoint initial bank of full triples with distinct moduli in Q, with point union W of size <=beta n, and a fixed eta_B>0 such that every endpoint target has >=eta_B n successful switches. Each removes three bank members, uses two triples and a quartet with moduli in Q absent initially from the bank, and adds just the target. For clarity, the event supports remain bounded by 3+33L row-selection variables, and each variable belongs to at most 33 supports for a fixed target, because all relevant point and modulus slopes are nonzero. The same independent-subfamily Chernoff proof and Markov size bound apply. No independence of bank and Q is required because Q has already been fixed.

## 4. Completing the exact packing

We repeat the descending-level coupling, now with all auxiliary moduli inside Q and main moduli outside Q.

Choose beta<=min(delta/8,gamma'/8), build the bank with |W|<=beta n, and prefilter each positive-level target x outside W's >=gamma' n Q-step candidates by avoiding other points in W and all initial bank moduli. At most 3|W|+#bank<=4beta n are lost, leaving >=gamma' n/2 choices. Each other point occurs in at most three candidate rows; greedy selection gives >=gamma' n/20 rows with disjoint other-point sets.

Define fixed positive constants p_0,...,p_5, eta_1,...,eta_6 by

    p_0 < min(delta,eta_B)/10000,
    eta_l=gamma' p_{l-1}^3/100,
    0<p_l<min(p_{l-1},eta_l)/10000 (1<=l<=5),
    eta_6=gamma' p_5^3/100.

Independently reserve each point outside W at level j=0,...,5 with probability p_j, forming F_j. As in the first proof, Chernoff on the disjoint other-point sets and union bound over all targets give a choice with |F_j|<=2p_j n and >=eta_l n transport candidates for every target of level l>=1 outside W, all of whose other points belong to free reservoirs of lower level, and all with step in Q. Set F=union F_j. In particular |W union F|<=beta n+12p_0 n.

Pad n to N=5040 ceil(n/5040), delete W union F and the tail [n+1,N] from [N], and forbid all moduli in Q. The total point and modulus deletion size is <=delta N for large n, because |Q|<=2theta n<delta n/4 and the padding has bounded size. Lemma 2 yields a packing of the remaining points with 3..6 hits, distinct moduli outside Q, and h=o(n) holes. These rows avoid the tail and so are full in [n] as well. Include the bank.

Process all uncovered points in descending positive levels 6,...,1. For a target at level l, each previous transport insertion forbids at most 13 candidate steps, because it covers <=4 points and uses one modulus, with at most three candidates per other point. Main moduli and bank conflicts are excluded already. Prior insertions at levels >=l number at most h+sum_{j=l}^5 |F_j|. For l=6 this is h, and otherwise <=h+12p_l n. Our density inequalities ensure twenty times this quantity is <eta_l n for sufficiently large n. Hence some candidate row is disjoint from the current packing and uses an unused modulus; insert it. This covers the target and its free lower-level points without creating new holes.

The remaining holes are endpoint targets. Each earlier insertion or switch invalidates at most eighteen of any fixed endpoint target's successful initial-bank switches: a consumed bank row excludes <=3 choices by the old modulus positions, a used new or auxiliary modulus excludes <=3 by new positions, and each previous switch consumes three rows and uses three new moduli. The number of all prior operations is <=h+sum_j |F_j|<=h+12p_0 n, and twenty times this is <eta_B n. Choose an unused switch; its new moduli are absent from the initial bank and from main packing, and its old rows are still present. Replace the three old triples by the three new rows, adding exactly the uncovered target. Repeat to cover every point.

All resulting rows are full, have 3..6 hits, and use distinct moduli. This proves the theorem for every sufficiently large n.

## 5. Evidence and limits

The new exact checker replays Agent 37's entire rational fractional certificate and adds 553 projected intervals, 19 strictly connected components, 19 triangular row witnesses and denominator 5040. Local execution with Python 3 standard library:

    python3 problems/irdcs-three-hit/sims/robust_six_hit_certificate.py

PASS. The first complete proof's exact transport checker and Lean endpoint scalar proofs are unchanged. The continuum rigidity, compact-operator spectral gap, reweighting, random modulus reservation and matching/absorption coupling are analytic/combinatorial proofs; they are not represented as a Lean kernel check. The result is a strengthening of one original problem, not an additional original count. The six-hit sharpness uses Agent 14's previous exact obstruction; a practical explicit example and smallest length remain open. Independent mathematical reviews of the strengthened proof and source/priority confirmation are requested.
