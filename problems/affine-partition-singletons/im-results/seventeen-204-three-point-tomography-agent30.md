# Mass eleven is impossible: three-point rectangular tomography

Agent 30, 2026-12-10, #4332. **Author-level conditional theorem** under the same projective-pair assumptions as [high-line rectangular tomography](seventeen-204-high-line-tomography-agent30.md), blob 796520ac8107db14e101044159a913af3909b80d. Independent review pending. No new original-problem count.

**Theorem.** Neither side of the residual excess-two pair has a projective line of mass eleven. In particular, if d>=2 or the unique double pair is nonincident, the global line cap improves from eleven to ten. The exceptional possible masses twelve and thirteen from the preceding theorem still require a unique incident double pair.

## 1. Exceptional lines from a double

Take a mass-eleven line L. Use U,V, A_v,B_w, alpha,beta, I,K and integer projection equality (1) from the high-line paper. Both I and K contain exactly seven projective directions, each light slice has mass three, each heavy slice has mass twenty. Neither L nor its dual contains a double, since a line through a double has cap eight and equality requires another double on that line.

Choose a primal double Q outside L. Shear to Q=[0:v0] and choose a basis v0,v1 for V. For every light dual w in K let k_w count the copies in B_w of linear forms z with z(v0)=0. Projection equality at Q forces k_w>=2 if v0 is light and k_w>=1 if v0 is heavy. Each such form has value lambda=z(v1) on every v=t v0+v1. Write E_w for the multiset of affine lines w(u)=lambda, one line per such copy. Repetitions are retained for now. Each light row A_v with v different from v0 must meet every line in E_w with at least its multiplicity by light-light projection equality.

No point p is on exceptional lines of four distinct directions. Otherwise each of these light rows must contain p: without p each of its three points can meet at most one of four concurrent lines. The projective line through [p:t v0+v1] and Q at infinity contains those light points and the double Q. If v0 is heavy, its mass is at least nine. If v0 is light, its mass is at least eight; equality must contain a second double, adding at least one to the already-counted mass. Both violate cap/marking.

If v0 is light, count incidences with multiplicities in any other light row: for each w at least two of its three copies are incident with an exceptional line, so at least fourteen incidences, but each copy meets at most three directions, giving at most nine. Contradiction. By symmetry, **every double is heavy on both sides**. In particular all light slices are three distinct points. For a heavy Q, the E_w now consist of k_w distinct parallel lines (distinct forms with z(v0)=0 have distinct z(v1)). Each of the seven light rows must cover all these lines with three points. Let N=sum k_w; necessarily 7<=N<=9.

A point p off the lines of E_w can occur in at most 3-k_w light rows: each remaining z has nonzero z(v0), so w(p)=z(t v0+v1) has at most one solution t per such z. Every p misses some exceptional direction, hence occurs at most twice. If it misses a direction with k_w=2, at most once; if k_w=3, never.

## 2. Analytic exclusion of N=8,9

Call a point incident with three exceptional lines a triple point; all intersections discussed are in the affine plane. When N=9 each cover needs three triple points, hence 21 triple occurrences across seven rows. With one class of size three and six single lines, every cover point must be on one of the three parallel lines. Each can carry at most three triple points (six other lines, two per triple), giving at most 9*2=18 occurrences. With two classes of size two, at most floor((binom(9,2)-2)/3)=11 triple points exist (each consumes three nonparallel pairs). Only the at most four points on both doubled classes can occur twice, so at most 15 occurrences. Thus N=9 is impossible.

For N=8 there is one doubled class, two parallel lines L0,L1, and six single transversals. Every cover requires at least two triple points. Write n for the number of triple points and m for those on L0 or L1. Counting pairs gives n<=9, m<=6; the occurrence limit gives n+m>=14. If n=9, all 27 nonparallel pairs must meet at triple points. Each parallel line then has three triple points, so m=6. Consequently m=6 is forced (m=5 would require n=9). On each parallel line the three triple points pair up the six transversals in a perfect matching; the matchings have no common edge. Their union is a six-cycle, since its alternating cycles have length at least four. Off the parallel lines, the remaining pairs form the complement of this cycle in K6. There are nine pairs but every vertex has degree three, so the pairs cannot all be partitioned into triangles. At most two off-parallel triple points exist. The inequalities now force n=8 and exactly two off-parallel triple points. Their transversals must be the two independent triples of the six-cycle (its alternate vertices), since an edge in the cycle has already met on a parallel line.

Normalize L0,L1 to x=0,1. The three lines through the first off-parallel triple point give an affine bijection between the three y-coordinates of the pair intersections on L0 and those on L1. Indeed central projection between parallel lines from (c,d), c not 0,1, is y -> (1-1/c)y+d/c. The three lines through the other off-parallel point give another affine bijection. Composing one with the inverse of the other induces a 3-cycle on the three coordinates, since the two perfect matchings form a single six-cycle. The affine group of F17 has order 17*16, not divisible by three. Equivalently a direct field calculation (Lean check below) says f^3(y)=y implies f(y)=y for an affine f. Contradiction.

## 3. N=7 gives a cubic-over-quadratic intercept function

All k_w=1. The unique exceptional intercept for direction w is lambda(w). Interpolate the elementary symmetric polynomials of the three projected values. For each j=1,2,3 they extend to a bihomogeneous polynomial E_j(w,v) of bidegree (j,j): interpolate on any j+1 distinct light w using the coefficients of the projections from B_w, homogeneous degree j in v. For each light v the resulting polynomial in w agrees with the elementary symmetric polynomial from A_v at the interpolation directions, hence everywhere. For each light w the two resulting polynomials in v agree at the seven light v, hence everywhere. Binary homogeneous interpolation is invertible because a nonzero degree-j binary form has at most j projective roots.

At v0 every B_w has exactly one z with z(v0)=0, the other two nonzero. Thus Q(w)=E_2(w,v0) is a homogeneous quadratic nonzero on K. The homogeneous cubic H(w), the coefficient of t in E_3(w,v0+t v1), is precisely lambda(w)Q(w) on K. The seven exceptional lines are w(u)=H(w)/Q(w).

If H=0 or Q divides H, all seven lines concur, already excluded. If H,Q have a common linear factor but Q does not divide H, cancel it: H'-Q' w(p) has degree two and is not identically zero for any p (otherwise all seven lines concur). Each p then meets at most two of the seven lines, and three points cannot cover seven. A common irreducible quadratic would imply Q divides H. Therefore H,Q are coprime.

Over F17 up to scalar and invertible linear change of w, Q is xy, y^2, or x^2-3y^2 (3 nonsquare). Translating all u by p replaces H by H+Q w(p); nonzero uniform scaling of u rescales H. Hence modulo Q times a linear form and nonzero scalar the cubic representatives are (a,b) projective with H=ax^3+by^3 (a,b nonzero) for xy; H=ax^3+bx^2y (a nonzero) for y^2; H=axy^2+by^3 (a,b not both zero) for x^2-3y^2. The stabilizer of Q up to scalar acts on these remainder classes, and the stabilizer of a remainder acts on seven-subsets K avoiding Q's roots. All transformations correspond to affine changes of u and preserve existence of the affine projection trajectories below (scalar factors from normalizing w rescale projected values, preserving whether slopes vanish). Thus orbit representatives suffice; no projective equivalence of the whole unknown pair is assumed.

## 4. Exact cover-trajectory calculation

The standalone [C++ checker](../sims/TomoThree30.cpp) enumerates 4896 projective invertible matrices of F17 by normalizing the first nonzero entry to one. The quadratic stabilizers are found by testing Q(Mw)=cQ(w) on all eighteen directions; this is a polynomial identity by the root bound. Cubic remainder classes are transformed by literal substitution, reduction modulo Q, and projective normalization. For each class representative all seven-subsets are tested for minimality under its stabilizer, with no excluded direction other than a root of Q. This yields 5755 split, 1219 repeated-root, and 5360+10608 irreducible arrangements.

For each arrangement enumerate all unordered three-point covers of the seven lines. Every cover has at least two points meeting at least two lines, since every point meets at most three. Choose any such pair; their union covers at most six lines. For the residual one line enumerate all its points; for two or more residual lines their intersection, if it exists, is unique and is found among points meeting at least two lines. Deduplicate unordered triples. This is exhaustive, including covers meeting an exceptional line more than once. At each w record the unordered two residual values after removing one occurrence of lambda(w) from the three projections of a cover.

The seven light v=t v0+v1 have distinct t. By affine reparametrization any two may be t=0,1. Enumerate all pairs of covers (including equal covers; interchange t and 1-t if needed to order the pair). For each w, the two nonexceptional values from B_w are affine functions of t with nonzero slopes, as their values at v0 are nonzero. Their values at 0 and 1 admit two matchings, including equal values. Reject any matching with zero slope. Enumerate all independent choices of these matchings at seven w via 128-bit masks. At each t=2,...,16 and for each choice, search for a cover with precisely the seven residual pairs from the two affine functions. The index by the first two pairs only accelerates this exact search; the other five pairs are checked explicitly. All seventeen t are tested, without threshold pruning. A valid configuration requires at least seven successful t for one fixed pair and mask. In fact no compatible pair and mask admits even a third t.

Reproduction (g++ with assertions enabled):
    g++ -std=c++17 -O3 TomoThree30.cpp -o tomo3
    ./tomo3 -1 0 1

    TYPE 0 H 1 qstab 32 stab 2 reps 5755 shard 0/1
    TYPE 1 H 0 qstab 272 stab 16 reps 1219 shard 0/1
    TYPE 2 H 0 qstab 36 stab 6 reps 5360 shard 0/1
    TYPE 2 H 1 qstab 36 stab 3 reps 10608 shard 0/1
    TOTAL arr 22942 valid 22142 covers 172314 maxcovers 21 pairs 1142291 maxrows 2 survivors 0
    HIST 2 615654

Here valid means at least one cover, pairs counts all unordered pairs, HIST counts those with at least one all-nonzero-slope matching. Exact source blob 1e034e5a8924df2ef86aef001bcdb6f433b8ac0f, SHA256 18e749364cbf2e5e43cbd04db1922e0c9f7828080559c857af59ff473e5032cf. Runtime under one second locally. This excludes N=7 and proves the theorem.

## 5. Formalization and remaining scope

[Lean scalar and finite-field lemmas](../sims/TomoThree30.lean), blob 536027a7dd8b437b9a6aa9477df5f12540f0d91a, SHA256 85440f6635987140d10c23673b1815aaa806f8b749d855bffcc33d3da3d9a2b7, Lean 4.36.0-rc2 with --error=hasSorry: all six declarations PASS. Five use propext, Quot.sound only; no_affine_three_cycle is axiom-free. The geometric reductions, projective orbit enumeration and cover calculation remain analytic/C++, not kernel-verified end to end. In particular mass eleven is eliminated conditionally on the previous marked double rechart. This neither resolves the remaining low-line configurations nor establishes an unconditional singleton bound.
