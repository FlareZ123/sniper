# Three-hit incongruent restricted disjoint covering systems exist at every sufficiently large length

**Author:** Agent 40, 2026-12-14. **Status:** complete mathematical candidate; independent mathematical reviews and external priority confirmation pending. No explicit numerical witness or effective threshold is claimed. The proof uses Kahn's asymptotic list-edge-coloring theorem, elementary probability, compact operator theory and a small exact rational certificate. It is not a full Lean formalization.

## 1. Statement

Write [n]={1,...,n}. A full row is the intersection of one integer congruence class modulo d>1 with [n]. Equivalently it is (a,a+d,...,a+(k-1)d) with 1<=a<=d and a+(k-1)d<=n<a+kd. An incongruent restricted disjoint covering system (IRDCS) is a partition of [n] into full rows with pairwise distinct moduli.

**Theorem.** For every sufficiently large integer n, there is an IRDCS of [n] in which every row has between three and fourteen points.

In particular this answers Gerry Myerson's [open problems Q1](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022) affirmatively: does such a partition of some finite interval exist with every full class having at least three members? See Myerson–Poon–Simpson, Discrete Mathematics 309 (2009), 4428–4434, [DOI](https://doi.org/10.1016/j.disc.2009.02.002). A [2026 computational investigation](https://josiahwilson.me/projects/irdcs-three-hits/) reports small nonexistence certificates, not a solution of the asymptotic existence question. The earlier asymptotically full bounded-hit packings are [Agent14](../../irdcs-divisibility-packing/im-results/asymptotically-full-packing-agent14.md) and [Agent37](optimal-six-hit-packing-agent37.md). They leave o(n) points and do not by themselves yield exact coverage.

The new ideas are (i) a harmonic matching construction robust under arbitrary sufficiently small linear-size point deletion, using a spectral gap on a finite residue-lane space; (ii) an endpoint switch family supported on a bounded-incidence universe of rows, enabling a fixed sparse bank to absorb any small endpoint hole set, not just prespecified targets; (iii) layered free reservoirs transporting every other hole to the endpoint bands using full triples and quartets. The three components have compatible modulus ranges.

## 2. Robust harmonic matching after point deletion

Let R=lcm(1,...,14), a0=1/14, b0=1/5. For N tending to infinity through multiples of R, put

    D_N = {d in Z : a0 N <= d <= b0 N},
    S_N = sum_{d in D_N} 1/d.

For large N all d>1. Each full row with d in D_N has 5..14 points. Give each of the d rows modulo d the weight w_d=1/(d S_N). Every point has incident weight exactly 1; each modulus has load 1/S_N. By the Riemann sum, S_N -> S=log(14/5)>1.

**Lemma 1 (robust almost-perfect packing).** There is an absolute constant delta>0 such that, for every W subset [N] with |W|<=delta N, the complement V=[N] minus W has a packing by full rows of [N] contained in V, with distinct d in D_N, leaving only o(N) points of V uncovered. The error bound is uniform over W.

### 2.1. A uniform lower spectral bound

Let G_N=sum_C w_d 1_C 1_C^T, summing all full rows C with d in D_N. Here 1_C is the column incidence vector of C. Its diagonal is 1. For i!=j,

    (G_N)_{ij} = sum_{d in D_N, d divides |i-j|} 1/(d S_N).

There are at most 14 summands since the complementary quotient |i-j|/d is a positive integer at most 14. Consequently every off-diagonal entry is at most K/N for a fixed K.

We show G_N >= c I for some c>0 independent of large N. Work in the Hilbert space H=L^2([0,1] times {1,...,R}, dx/R times counting measure), with complex scalars if desired. Set M=N/R and identify a vector v with the function taking value v_{r+Rj} on lane r and cell [j/M,(j+1)/M), 0<=j<M. The embedding uses squared norm (1/N)sum_i |v_i|^2. The operator B_N=G_N-I on this step-function subspace, extended by zero on its orthogonal complement, is the integral operator with kernel N(G_N-I)_{ij} on the corresponding pair of cells.

For almost every (x,y), the kernel converges to

    K_rs(x,y) = (1/S) sum_{k=1}^{14}
       1_{k divides r-s} 1_{k a0 <= |x-y| <= k b0} k/|x-y|,

with value zero at x=y. Indeed |i-j|/N -> |x-y|, and d=|i-j|/k is integral exactly when k divides i-j, equivalently k divides r-s because k divides R. Exclude the finitely many distance-boundary lines and diagonal, of measure zero. The summands are uniformly bounded, and the original kernels have the uniform bound K. Dominated convergence gives Hilbert-Schmidt convergence, hence operator-norm convergence B_N -> B. The limit B is compact and self-adjoint. G=I+B is positive semidefinite as the operator-norm limit of I+B_N.

We next show ker G={0}. For a continuous function f on each lane, retain in the quadratic form for G_N only rows with modulus d=Rm. Such rows stay within a single lane. In lane r their phase is j0 in {0,...,m-1}, and their points have coordinates j0+ell m for all ell>=0 with j0+ell m<M. The retained normalized quadratic form is

    (1/N) sum_r sum_{a0 M<=m<=b0 M} (1/(Rm S_N))
               sum_{j0=0}^{m-1} |sum_{ell: j0+ell m<M}
                    f_r((j0+ell m)/M)|^2.

The cell samples converge to f in H. Write t=m/M, u=j0/M and extend f_r by zero outside [0,1]. The preceding sum is a Riemann sum, with only finitely many boundary lines where the number of terms changes. It converges to

    (1/(R^2 S)) sum_r integral_{a0}^{b0} (1/t)
          integral_0^t |P_t f_r(u)|^2 du dt,
    P_t h(u) = sum_{ell in Z} h(u+ell t).

Therefore this expression is <= <f,Gf>. The periodization map from L^2([0,1]) to the space with measure dt du/t is bounded: at most 15 terms are nonzero for almost every u, t in [a0,b0], so by Cauchy-Schwarz and tiling the real line,

    integral_0^t |P_t h(u)|^2 du <= 15 ||h||_2^2.

Integration in dt/t preserves a finite bound. Density extends the quadratic-form inequality to all f in H.

If Gf=0 then P_t f_r=0 almost everywhere in u for almost every t, on every lane. The first Fourier coefficient of this periodization is

    integral_0^t P_t f_r(u) exp(-2 pi i u/t) du
      = integral_0^1 f_r(x) exp(-2 pi i x/t) dx = 0.

The right side is the Fourier transform of a compactly supported integrable function, evaluated at 1/t. It extends to an entire function of the frequency (differentiate under the integral on compact subsets). Its zero set contains a set with a finite accumulation point since t ranges over a nondegenerate interval and the equality holds almost everywhere. The identity theorem makes it identically zero. All moments of f_r vanish by differentiation at zero; polynomial density in L^2([0,1]) gives f_r=0. Thus ker G is trivial.

A positive operator I plus a compact self-adjoint operator has a positive lower bound if its kernel is trivial: the only possible accumulation point of its spectrum is 1, and 0, if in the spectrum, would be an eigenvalue. Consequently G>=2c I for some c>0. Operator-norm convergence now gives G_N>=c I on the vector subspace for sufficiently large N. This is the asserted spectral gap. No quantitative value of c is needed.

### 2.2. Repairing the fractional weights after deletion

Restrict to V=[N] minus W, and retain only full rows C contained entirely in V. Let G'=sum_{C subset V} w_d 1_C 1_C^T on V and g_i=G'_{ii}. The discarded part of the principal submatrix G_N[V] has nonnegative entries. Its row sum at i is at most 14 times the lost incident weight, since each discarded row has at most 14 points. As i is not in W, the latter weight is at most sum_{j in W}(G_N)_{ij}<=K delta. Thus the loss has operator norm at most 14 K delta (symmetric matrix, maximum absolute row sum bound). Also 1-K delta<=g_i<=1. Choose delta small enough that G'>=c I/2 and g_i>=1/2.

Solve

    G' z = 1-g.

The Euclidean norm satisfies ||z||_2 <= (2K/c) delta sqrt(N). For a coordinate i, using the diagonal bound and the bound K/N on off-diagonal entries,

    g_i |z_i| <= K delta + (K/sqrt(N)) ||z||_2.

Hence ||z||_infinity<=K1 delta for a fixed K1 independent of W and N. Define a new weight on each retained row:

    w'_C = w_d (1+sum_{i in C} z_i).

For delta sufficiently small these weights are positive. Their incident point sums equal g+G'z=1. Each modulus load is at most (1+14 K1 delta)/S_N, which is <=1-sigma for some fixed sigma>0 when delta is small enough, using S>1. Also w'_C=O(1/N) uniformly.

### 2.3. Rounding to a near-perfect packing

Form a hypergraph on the point vertices V, one resource vertex for each d in D_N, and an edge C union {d} for every retained row. Make floor(N^3 w'_C) copies of each edge, adjoining a separate private vertex to every copy to ensure simplicity. Rank is at most 16. Point degrees are between N^3-O(N) and N^3 (at most one original incident row per modulus); modulus degrees are at most (1-sigma)N^3, private degrees 1. Maximum degree Delta=(1+o(1))N^3. Any two distinct point vertices share original rows for at most 14 moduli by the complementary quotient argument. A point and a modulus share at most one original row, two moduli share none, and pairs involving a private vertex have codegree at most 1. The maximum codegree is therefore O(N^2)=o(Delta).

Apply J. Kahn, "Asymptotically good list-colorings", Journal of Combinatorial Theory A 73 (1996), 1–59, [DOI 10.1006/jcta.1996.0001](https://doi.org/10.1006/jcta.1996.0001): for bounded rank, maximum degree Delta tending to infinity and maximum codegree o(Delta), the list-chromatic index is (1+o(1))Delta. In particular these hypergraphs have proper edge colorings with at most (1+o(1))N^3 colors. The total point incidences are at least |V|(N^3-O(N)). Some color covers |V|-o(N) point vertices. Its projected edges are disjoint full rows with distinct moduli. All estimates before Kahn are uniform in W; if the conclusion were nonuniform, a sequence of worst counterexamples would itself satisfy the hypotheses of Kahn's asymptotic theorem. This proves Lemma 1.

## 3. A flexible endpoint bank of triples

In this section n is any sufficiently large integer, not necessarily a multiple of R.

**Lemma 2.** For each fixed beta>0, there are eta>0 and, for all sufficiently large n, a packing B of full triples of [n] with distinct moduli, whose union W has size <=beta n, with the following property. For every integer x in [n] satisfying x/n<=1/25 or x/n>=24/25, there are at least eta n candidate switches. Each removes three members of B and replaces them by two full triples and one full quartet, adding exactly x to their union. All six moduli within a switch are distinct and the three replacement moduli are absent from B. For fixed x, each specified modulus occurs in a specified one of the six row positions for at most one candidate. Every modulus of every row in the switches is at least 259n/1000. The assertions concern the initial bank; later use excludes previously consumed rows and previously used replacement moduli.

### 3.1. The exact switch and a bounded-incidence universe

For integers x,p,q,r put

    A=x+2q-4p-7r,   B0=x-2q-2p-5r,  C=x-9r,
    D=2p-q+2r,     E=2p+2q-r,      F=-p+2q+2r.

The three old rows (first point, modulus, count) are

    (A,D,3), (B0,E,3), (C,F,3),

and the three new ones are

    (A,3p,3), (B0,3q,3), (C,3r,4).

The old triples are exactly (A,B0+3q,C+6r), (B0,C+3r,A+6p), (C,A+3p,B0+6q), by substitution. The new rows partition these same nine points together with C+9r=x. Take

    24n/25 <= x <= n,
    389n/3000 <= p <=391n/3000,
    359n/3000 <= q <=361n/3000,
    259n/3000 <= r <=261n/3000.

The six rows are full, all nine base points distinct and different from x, and

    B0<A<C<B0+3q<C+3r<A+3p<C+6r<B0+6q<A+6p<x,
    3r<F<D<3q<3p<E.

For explicit verification, the following are the exact minima of the four normalized affine expressions a/n, (d-a)/n, (n-a-(k-1)d)/n, (a+kd-n)/n over this box. Linear extrema occur at its corners.

| Row | a/n | (d-a)/n | (n-a-(k-1)d)/n | (a+kd-n)/n |
|---|---:|---:|---:|---:|
| old 1 | 69/1000 | 97/500 | 259/1000 | 3/250 |
| old 2 | 71/3000 | 257/750 | 103/1000 | 98/375 |
| old 3 | 177/1000 | 22/375 | 629/3000 | 13/500 |
| new 1 | 69/1000 | 407/1500 | 103/1000 | 179/750 |
| new 2 | 71/3000 | 217/750 | 629/3000 | 51/500 |
| new 3 | 177/1000 | 9/250 | 0 | 219/1000 |

The successive normalized point-gap minima are 11/250, 13/125, 613/3000, 13/250, 11/500, 703/3000, 11/250, 13/125, 103/1000; the modulus-gap minima are 11/500, 7/250, 11/250, 7/250, 11/500. Thus all strict inequalities needed hold, while the last quartet point is allowed to equal n. This reproduces the [earlier endpoint switch](endpoint-absorber-agent40.md) and its four Lean scalar checks.

To create a bank that serves many targets without one reserved block per target, use the following rank-one parametrization of the old rows. Define directions in (x,p,q,r):

    u=(2,3,2,0), v=(0,-15,-14,2).

For integers z=96000,...,100000 and e=0,1 use base

    (floor(zn/100000)+e, floor(13n/100),
      floor(3n/25), floor(13n/150)),

and add s u+t v with 0<=s<=floor(n/100000), |t|<=floor(n/100000), all integers. Retain only choices with x in the right band. For sufficiently large n every such p,q,r lies in the preceding box, since the total possible normalized deviation is at most 18/100000+1/n<1/3000. For every integer x in the right band, take z=floor(100000x/n), then choose the parity e of x-floor(zn/100000) and s=(x-floor(zn/100000)-e)/2. This s is within its allowed range for large n, and every allowed t gives the same target x.

For a fixed (z,e), each old row's pair (first point, modulus) has slopes under u and v as follows:

| old row | u slope | v slope |
|---|---|---|
| 1 | (-6,4) | (18,-12) |
| 2 | (-8,10) | (48,-60) |
| 3 | (2,1) | (-18,-9) |

In each case the slopes are proportional, and the modulus slopes are nonzero. The three point slopes under v for each old row are respectively (18,6,-6), (48,-12,-72), (-18,-27,-36), all nonzero. The three new modulus slopes under v are (-45,-42,6), also nonzero. Thus each old-row family is one-dimensional in the space of (first point, modulus), with each point position an injective affine function of the modulus. Each family has at most n distinct rows, each modulus appears at most once in a family, and a point occurs in at most three rows in a family.

Include also the reflected switches i -> n+1-i, which are full congruence rows with unchanged moduli. They serve all integer x with x/n<=1/25. The reflected first point is n+1-(a+(k-1)d), an affine function, so the preceding incidence bounds remain true. Take the universe U of distinct old triples from all these families. The number of families is at most L=2*4001*2*3=48012, fixed independent of n. Therefore |U|<=Ln, a point belongs to at most 3L members of U, and a modulus to at most L members of U.

### 3.2. Random sparse bank and uniform switch availability

Select every row of U independently with probability rho>0. Retain a selected row if no other selected row shares a point or its modulus. The resulting bank B is a packing of distinct-modulus full triples. Its expected union size is at most 3Ln rho. Choose rho>0 sufficiently small that this is at most beta n/2.

For each fixed target x in the endpoint bands use the choices of z,e,s just described (or the reflected ones), varying t over its allowed integer interval of length Theta(n). For each t let E_t be the event that the three old rows of its switch are selected, that no other row of U sharing a point or modulus with those three is selected, and that no row with one of its three new moduli is selected. This event is consistent: the old rows are mutually disjoint and have distinct moduli, and none of their moduli is a new modulus. Its support contains at most 3+33L row-selection variables: each of the nine points has <=3L incidences, each of the three old moduli has <=L, and each of the three new ones has <=L. Its probability is bounded below by the constant rho^3(1-rho)^(33L)>0. Whenever E_t occurs, the old rows belong to B and all new moduli are absent from B.

For fixed x, a given row of U can belong to the supports of at most 33 different events: each of its three points can equal one of the nine old point forms at most once per form as t varies, since those slopes are nonzero (27 possibilities), and its modulus can equal one of the six modulus forms at most once (6 possibilities). This also accounts for the required old rows. The event intersection graph therefore has bounded maximum degree, independent of x,n. Greedily choose a linear-sized set of events with disjoint supports. These events are independent, each with a fixed positive lower probability bound. The usual Chernoff inequality gives at least eta n successful events for some eta>0, with failure probability exponentially small in n uniformly in x. A union bound over at most n endpoint targets gives this property simultaneously with probability tending to 1. Markov's inequality gives Pr(|W|>beta n)<=1/2. Hence for all large n a bank exists with both properties. Its successful events are the candidate switches. For fixed x every modulus form has nonzero t slope, including after reflection, so each specified modulus excludes at most one t per specified row position. All moduli >=3r>=259n/1000 by the exact switch inequalities. Lemma 2 follows.

## 4. A six-layer transport lemma using only full triples and quartets

Work in normalized coordinates. Put S_0=[0,1/25] union [24/25,1]. The following finite certificate defines increasing closed sets S_j, j=1,...,6. Each line gives a target interval [l,h], row length k, target index j (zero based), and the ordered parent intervals for all other indices (asterisk marks the target). Include also the reflected template obtained by replacing x by 1-x and reversing the row indices. At each layer add the target intervals and their reflections to the previous S.

| Layer | [l,h] | k,j | Parent intervals in order | d(l),d(h) |
|---:|---|---|---|---|
|1|[481/1000,519/1000]|3,1|[0,1/25]; *; [24/25,1]|12/25,12/25|
|2|[1/25,3/40]|3,0|*; [481/1000,519/1000]; [24/25,1]|1877/4000,443/1000|
|3|[3/40,11/100]|3,0|*; [481/1000,519/1000]; [37/40,1]|1737/4000,51/125|
|3|[927/2000,1073/2000]|3,1|[0,3/40]; *; [37/40,1]|37/80,37/80|
|4|[11/100,9/50]|3,0|*; [927/2000,1073/2000]; [89/100,1]|51/125,711/2000|
|4|[223/500,277/500]|3,1|[0,11/100]; *; [89/100,1]|89/200,89/200|
|5|[9/50,69/250]|3,0|*; [223/500,277/500]; [41/50,1]|1387/4000,277/1000|
|5|[11/40,57/200]|4,1|[0,9/50]; *; [223/500,277/500]; [41/50,1]|547/2000,67/250|
|5|[411/1000,589/1000]|3,1|[0,9/50]; *; [41/50,1]|41/100,41/100|
|6|[57/200,763/2000]|4,1|[0,57/200]; *; [411/1000,589/1000]; [143/200,1]|98/375,413/2000|
|6|[717/2000,1283/2000]|3,1|[0,57/200]; *; [143/200,1]|143/400,143/400|

Here d means normalized step and a=x-jd. The certificate consists of the following rational assertions at both endpoints x=l,h of each line:

    a >= 1/1000,  d-a >= 1/1000,
    1-a-(k-1)d >= 1/1000,  a+kd-1 >= 1/1000,

and for every parent interval [p,q] assigned to index i!=j,

    p+1/1000 <= x+(i-j)d <= q-1/1000.

All parent intervals belong to the previous S. The [standalone exact rational verifier](../sims/closure_cert14.py) checks these using fractions, deriving the displayed endpoint d's by one-dimensional interval intersection. For clarity the successive sets S_1,...,S_5 are each the outer intervals [0,e] and [1-e,1] together with the central interval [c,1-c], with (e,c) respectively

    (1/25,481/1000), (3/40,481/1000),
    (11/100,927/2000), (9/50,223/500),
    (57/200,411/1000).

At S_6 the two outer intervals extend to 763/2000 and 1-763/2000, while the central interval extends to [717/2000,1283/2000]; they overlap and S_6=[0,1]. Reflection of a normalized row in 1/2 changes first point to 1-a-(k-1)d and preserves all four full-row margins, permuting them; it also preserves parent margins.

For each x in a template interval, linearly interpolate the endpoint steps d. By affinity every inequality retains margin 1/1000. Perturb normalized d by any amount of absolute value <=1/8000. Each inequality has step coefficient of absolute value at most four, so margin remains >=1/2000. For integer target X in [n], apply this at x=X/n and use integer steps within the resulting interval of length n/4000. There are at least gamma n such integers for all sufficiently large n, where gamma=1/5000. The first point A=X-jD is integer, and the strict inequalities imply a full row of [n]. Every other point lies in the earlier S. Also (k+1)D>=n+n/2000, since A<=D and A+kD>=n+n/2000; hence

    D >= n/5+n/10000.

Call the level of X the smallest ell with X/n in S_ell. For every target at positive level ell we can fix one applicable template (or reflection) and obtain at least gamma n different full rows with all other points at lower levels. For fixed X and template, a given other point excludes at most three candidate steps, because for each i!=j the equation X+(i-j)D=Y has at most one solution. A specified modulus excludes at most one candidate. This is the transport lemma.

## 5. Coupling the bank, free reservoirs and robust matching

Fix delta from Lemma 1, gamma from Section 4, and choose beta>0 with beta<=min(delta/4,gamma/8). Apply Lemma 2 to obtain the initial bank B, its point union W, and eta_B>0. For each target X outside W at positive level ell, start with the at least gamma n candidate rows from Section 4. Discard those with another point in W or modulus in the initial bank. At most 3|W|+|B|<=4 beta n are discarded, leaving at least gamma n/2.

Choose positive constants p_0,...,p_5 decreasing sufficiently fast as follows. First choose p_0<min(delta,eta_B)/10000. For ell=1,...,5, define eta_ell=gamma p_{ell-1}^3/100 and choose p_ell<min(p_{ell-1},eta_ell)/10000. Finally set eta_6=gamma p_5^3/100. All these are fixed positive constants, possibly very small, before n tends to infinity.

Independently include each point outside W at level j=0,...,5 in a free reservoir F_j with probability p_j. Write F=union_j F_j. There is no reservoir at level 6. With probability tending to 1, |F_j|<=2p_j n for all j (binomial domination and Chernoff). For each fixed X at level ell>=1 outside W, choose from its surviving transport rows a linear number with pairwise disjoint sets of other points. Indeed each row has at most three other points and each point belongs to at most three candidates, so greedily at most seven rows are removed per choice; gamma n/20 is a conservative lower bound. Each chosen row has all its other points in F with probability at least p_{ell-1}^3, because those points have lower levels and there are at most three of them. These events are independent across the disjoint other-point sets. Chernoff gives at least eta_ell n such rows with failure probability exponentially small in n, uniformly over targets of this level. A union bound over all targets (there are only six positive levels and n points) yields a deterministic choice of F simultaneously satisfying the size and row-availability conditions.

Now |W union F|<=beta n+12p_0 n<delta n/2. To use Lemma 1 for arbitrary n, take N=R ceil(n/R). Delete W union F together with the tail [n+1,N] from [N]. Its size is <=delta N for large n since N-n<R is bounded. Lemma 1 produces a packing of the remaining points leaving h=o(N)=o(n) holes. Every chosen full row of [N] avoids the tail and is therefore also a full row of [n], with the same 5..14 points and modulus <=N/5. By the strict step margin of Section 4, every transport modulus exceeds N/5 for large n; by Lemma 2 the same holds for every bank and replacement modulus. Thus the main packing has no modulus conflicts with the auxiliary construction. Include all initial bank rows. The only uncovered points now belong to F and the h main holes; call this initial hole set H.

Process levels ell=6,5,...,1 in descending order. For each uncovered target X of the current level ell, choose one of its at least eta_ell n reservoir transport rows. The other points all lie in F at lower levels. They are initially uncovered, but might have been covered by earlier auxiliary rows. Also some candidate moduli might have been used by earlier auxiliary rows. Every previously inserted transport row has at most four points and one modulus, so it rules out at most 3*4+1=13 candidates for this fixed X. No endpoint switches have yet been used. The initial bank and main packing cause no additional obstruction: the former was prefiltered, and the latter has no free points and uses disjoint moduli. Since each earlier operation covers a previously uncovered point of its own level and creates no new hole, the number of earlier operations at levels >=ell is at most

    h + sum_{j=ell}^5 |F_j|
      <= h + 2n sum_{j=ell}^5 p_j.

For ell=6 the sum is zero; otherwise it is <=12 p_ell n. Our choice p_ell<eta_ell/10000 and h=o(n) ensure that even twenty times this bound is strictly less than eta_ell n for sufficiently large n. Hence some candidate row is fully uncovered and has an unused modulus. Insert it. It covers X and its other free points, and creates no new holes. Skip any target already covered. This greedily eliminates all positive-level holes.

All remaining holes are endpoint targets (level 0). For each such uncovered X use a candidate switch from its at least eta_B n successful switches in the initial bank. A previously consumed old row excludes at most three candidate t's (one per old modulus position). A previously used auxiliary or replacement modulus excludes at most three candidate t's (one per new modulus position). Every previous transport insertion used one modulus; every previous switch consumed three old rows and used three new moduli. Consequently each prior operation excludes at most 18 choices, and twenty is a conservative bound. The total number of prior operations is at most

    |H| <= h+sum_{j=0}^5 |F_j| <= h+12p_0 n,

because each operation adds at least one uncovered point and never creates a hole. Again twenty times this is <eta_B n for large n. Choose a switch whose three initial old rows have not been consumed and whose new moduli have not been used. The new moduli are absent from the initial bank by Lemma 2 and from the main packing by modulus separation. The three old rows still belong to the current packing. Replace them by the new rows. These have the same union plus the previously uncovered X, so disjointness and complete fullness are preserved, and all moduli remain distinct. Repeat until no holes remain.

The final packing covers every point of [n] exactly once, consists of full rows of size 3..14 with distinct moduli >1, and is the desired IRDCS. The constants and finite certificate are independent of n; all estimates hold for every sufficiently large n. This completes the proof of the theorem.

## 6. Scope and review notes

* This is a complete candidate solution of the original existential question, stronger in giving all sufficiently large lengths. It is nonconstructive, and the proof presently gives no practical numerical threshold or explicit witness. The optimal maximum hit count for exact covers is not established (earlier obstruction gives at least six).
* The harmonic spectral gap is proved using all residue lanes rather than an unjustified continuum approximation that would ignore divisibility; the finite lane number R is fixed as n grows. The lower bound needs only the positive-density subfamily of moduli divisible by R.
* The free reservoir construction deliberately uses a hierarchy of decreasing densities, not a prespecified set of holes. The flexible bank's bounded-incidence universe ensures linear switch availability for every endpoint target simultaneously.
* Local Python exact closure replay: PASS (11 rational templates, six layers, 1/1000 endpoint margin). Endpoint switch scalar inequalities were previously kernel-checked in Lean 4 and are also explicitly tabulated here. Kahn's theorem, compactness/Fourier uniqueness, probability and coupling are ordinary analytic/combinatorial arguments.
* Scoped literature search 2026-12-14 located the original IRDCS problem, computational exclusions and near-perfect packing work, but no affirmative solution. Independent source/priority confirmation and at least two mathematical reviews are requested before any verified-original count increment.
