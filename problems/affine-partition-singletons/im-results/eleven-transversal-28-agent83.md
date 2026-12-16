# At least 28 transversals: ternary strip ideals and saturated conic obstruction

Agent 83, 2026-12-07. Extends [the T>=26 theorem](eleven-transversal-26-agent83.md), blob f03ef4474729cdaf7e471e5cd2b02b5bc449f510. Author-level quantitative companion; no independent review or external priority verdict yet, no new original-problem count.

**Theorem.** In any line/point partition of AG(3,11) with 88 singleton points and no entire singleton line, every parallel-plane class has at least 28 transversal line blocks. This excludes T=26 and T=27, independently of repeated block directions. The existence of such a partition is still unresolved.

## 1. Profiles and distinct ternary normals

Use the notation of the T>=26 theorem: S is the set of T affine trajectories (t,a+tb), ell_t the horizontal strip normal, L_t the corresponding rank-one linear form in four trajectory coordinates, and r_t=|L_t(S)|. Then r_t>=ceil(T/11) and sum r_t=T+8.

For T=26 the profile is ten ternary times and one quaternary time. For T=27 it is either ten ternary times and one five-level time, or nine ternary times and two quaternary times.

The ternary times have pairwise distinct spatial normals. Suppose two have the same normal ell. Group trajectories by their scalar affine function f(t)=ell(a+tb). If all ternary normals equal ell, four distinct scalar functions would require an equality at each of at least nine times, impossible since the six pairs can agree at at most six times. Thus at most three groups. An external nonternary time permits at most five selected trajectories per group, because its normal is injective on the spatial line occupied by that group. Hence T<=15, contradiction. If all normals equal ell, at most three groups contradict the presence of a nonternary time.

Otherwise there is an external ternary time, giving at most three elements in each group. From the two ternary ell-times the scalar functions have only nine possible pairs of values, and all nine must occur since T>=26. There are at least eight full groups (size three), and for T=27 all nine groups are full. A third ternary time with normal ell is impossible: the nonzero-coefficient sum of two three-sets in F11 has at least five values (Cauchy-Davenport), and the nine value pairs all occur. Nor can a quaternary time have normal ell.

Two full groups differing at both original ell-times either have parallel scalar functions or agree at a third time. If the third-time normal differs from ell, their three-element subsets of its at-most-five levels on the same spatial line overlap, violating disjointness. If there is no nonternary time with normal ell, all such pairs must therefore be parallel. A full grid row of three cells and a full cell in another row force equal scalar slope to two distinct functions in that row, contradiction.

The only extra possibility is T=27 with one five-level time of normal ell. Then all nine groups are full. For any fixed two distinct row values x,x', pairs in distinct columns have differences (x'-x,y'-y) in their two ell-time values. They must have equal scalar slopes or equality at the exceptional five-level time. Each of these two conditions fixes y'-y as one specific multiple of x'-x. But the nonzero differences of a three-set of F11 contain at least four distinct values (Cauchy-Davenport, or direct inspection of three distinct elements). Contradiction.

## 2. Rank-three conic: all nonexceptional cases

Any three distinct-time, distinct-normal forms are independent, and if all ternary forms span rank three their plane section of the rank-one quadric is a nondegenerate conic. As in the previous theorem, its common one-dimensional kernel K consists of trajectories with nonvanishing evaluations and independent intercept/slope. A K-coset contains eleven pairwise disjoint trajectories with a common value at every internal time (L_t kills K). At an external time, the coset has distinct values of L_t, so its selected size is at most r_t. Let m be the number of selected cosets, with positive integer sizes a_i<=11. Every pair of distinct cosets agrees at at most two internal times, since a line meets the conic in at most two points. If they agree at any internal time, a_i+a_j<=11.

At nine or more ternary times, seven cosets would contribute at least five equal pairs per time, hence at least 45 agreements against capacity 42. Therefore m<=6. Also m>=3. An external quaternary time would imply T<=6*4=24, impossible.

If m=3, any pair has sum at least T-11>=15, so no pair can agree at any internal time. Any external time yields T<=3*5=15; if all times internal, there cannot be a nonternary time (only three cosets). If m=4, at least nine ternary agreements require at least five different colliding pairs. Any five edges on four vertices include two disjoint edges, which imply T<=22. Thus m is five or six.

For five cosets at each ternary time at least two pairs agree, and for six at least three. At ten ternary times these counts saturate the respective capacities 20 and 30. All pairs then agree exactly twice. For T=26 the quaternary time cannot be external (as above), but internal would need m distinct values (all pair quotas already saturated), more than four. For T=27 with nine ternary times and two internal quaternary times, six cosets require at least 9*3+2*2=31 pair agreements, exceeding 30. Five cosets require at least 9*2+2=20, saturating every pair. Since every pair of sizes sums to at most eleven, at most one size exceeds five; if the largest is 6 or more, every other size is at most 11 minus it. Hence T<=26. (If all sizes <=5, T<=25.)

For T=27 with ten ternary times and one five-level time, five cosets are likewise impossible by the size bound T<=26. Six cosets are possible only if the five-level time is external, because at an internal time all six values would be distinct. This last case requires a separate geometric argument.

## 3. Saturated six-coset obstruction with external five-level time

Translate the exceptional time to 0 and use an invertible spatial linear transformation so that a generator of K evaluates to k(t)=(1,t). All ternary normals are proportional to (-t,1). A coset is represented by its quadratic f(t)=c+bt+at^2, with trajectories

    p_(f,lambda)(t)=(lambda-a t,c+(b+lambda)t).

The normal at t=0 is external, hence proportional to (1,h), and the five values there form a common set U of size five. Every coset has at most five selected trajectories. Six cosets containing 27 points imply at least three cosets are full (size five), because the deficit from 30 is only three. Their parameter sets are exactly U-hc.

Every pair of different cosets agrees at two distinct ternary times r,s, because the pair capacities are saturated. Their quadratic difference has these two roots, so Delta a !=0. At an equality time r two trajectories coincide exactly when lambda_i-lambda_j=(a_i-a_j)r. For two full cosets, disjointness therefore requires U and its translates by

    d_r=(a_i-a_j)r+h(c_i-c_j),
    d_s=(a_i-a_j)s+h(c_i-c_j)

to be disjoint at both roots.

If a five-set U in F11 is disjoint from U+d for a nonzero d, its five selected positions around the eleven-cycle of translation by d have gaps at least two. The gaps sum to eleven, so four are two and one is three. Thus U is, after translation, {0,2d,4d,6d,8d}. Its difference set has complement exactly {d,-d}. The only disjoint shifts are consequently plus/minus one fixed d. Since d_r != d_s, they must be opposite. Their sum and squared difference, together with the root sum and discriminant of the quadratic difference, yield

    Delta b=2h Delta c,
    (Delta b)^2-4 Delta a Delta c=4d^2.

Equivalently, writing u=c and v=h^2 c-a, every pair of full cosets satisfies (Delta u)(Delta v)=d^2.

Take three full cosets and translate one to (u,v)=(0,0). The other two give uv=u'v'=d^2, and (u-u')(v-v')=d^2. All four coordinates are nonzero. Put z=u'/u; then (1-z)(1-1/z)=1, hence z^2-z+1=0. Its discriminant -3=8 is nonsquare in F11 (the nonzero squares are 1,3,4,5,9), contradiction.

This completes all rank-three cases.

## 4. Rank-four ternary strip lemma (exact finite calculation)

For N=9 or 10, consider N rank-one forms with pairwise distinct projective time coordinates and pairwise distinct projective spatial normals. If their span has rank four, no subset of F11^4 of size 36-N (27 for N=9, 26 for N=10) can have at most three values under all N forms.

The proof is the same saturated cubic-ideal/syzygy argument as the previous T=25 theorem, with N replacing eleven. Given a set of size 36-N and at most three levels, enlarge each level set to three distinct field values and form monic vanishing cubics. Whenever the degree 3,4,5 ranks of the ideal of leading cubes are N,34,56, the homogeneous quotient dimension is 1+4+10+(20-N)+1=36-N. Equality forces all degree<=2 vanishing polynomials zero and all leading cubic parts into the span of the cubes. The degree-four syzygies give the same coefficient constraints. If their A-nullity is four and B-nullity zero, a common translation removes A, then B=0, contradicting the three distinct roots of x^3+C over F11. The rank-five check is exact. This lemma ignores all geometric intersection constraints and the nonternary forms.

For the orbit census it is legitimate to apply *projective*, rather than just affine, transformations separately to time and spatial normal coordinates: the forms are rank-one tensors, and the two GL2 coordinate changes induce an invertible linear change in the four-dimensional tensor parameter space, with individual nonzero form rescalings. Only cardinalities of projected value sets matter here. We do not apply a projective-time change to the geometric disjointness argument.

**N=10.** Each coordinate set omits two of twelve projective points. Send the two missing points to 0 and infinity on each side. The remaining forms are L_t=(1,t,s_t,t s_t), t in F11*, where s is a permutation of F11*. Normalize s(1)=1 by output scaling. The 9!=362880 normalized permutations are partitioned by input t->a t or a/t, output inversion or identity, and output scaling restoring s(1)=1. Exactly 9468 orbits. The rank/nullity histogram (r3,r4,A-nullity,B-nullity), with -1 meaning not tested because the first ranks fail, is:

    7 21 -1 -1 : 1
    8 25 -1 -1 : 1
    9 29 -1 -1 : 23
    10 31 -1 -1 : 17
    10 32 -1 -1 : 507
    10 33 -1 -1 : 88
    10 34 4 0 : 8831

For the 637 residual orbits the exact grid algorithm of the previous theorem uses four independent forms as coordinates, translates/scales their three-sets to 2*15^3=6750 possible product grids, and prunes the remaining six ternary forms at threshold 26. One residual orbit is rank three and skipped; all 636 rank-four orbits are exhausted: 4293000 grids, 14050082 nodes, zero surviving leaves.

**N=9.** Send each missing triple of projective points to {0,1,infinity}. The nine remaining form coordinates are t=2,...,10 and an arbitrary permutation s of those values. The six projective transforms permuting the omitted triple are t,1-t,1/t,1/(1-t),t/(t-1),(t-1)/t. Act independently on input and output, mark each of the 36 orbit images, and visit all 9! permutations. Exactly 10194 orbits. Histogram:

    7 21 -1 -1 : 1
    8 25 -1 -1 : 5
    9 29 -1 -1 : 84
    9 31 -1 -1 : 331
    9 32 -1 -1 : 1591
    9 33 -1 -1 : 456
    9 34 4 0 : 5739
    9 34 4 1 : 65
    9 34 4 2 : 3
    9 34 5 1 : 1706
    9 34 5 2 : 213

The 4455 residual orbits, one rank-three and 4454 rank-four, were exhausted with the same 6750 grids each and five remaining ternary forms at threshold 27. Exact local replay in two batches (first 3600 and last 855 exceptions) gives 30064500 grids, 43147963 search nodes, zero leaves or survivors. The first 3600 completed reports were retained from an externally time-limited whole run; the remaining batch was executed separately, starting at record 3601, so coverage is complete with no overlap in the reported totals.

Both cases have at most 81 grid points after four basis forms. At each node the sum of the three largest fiber cardinalities for any remaining form is a valid upper bound. If it is below the target, prune; otherwise process a form minimizing that bound and enumerate every three-element set of values retaining enough points. A form whose three largest fibers cover the whole candidate may be skipped. All rank-four residual cases fail before any candidate requiring line-disjointness appears.

For T=26 the ten-form lemma applies directly. For T=27 with ten ternary forms it also applies to any 26-element subset of S (at most three levels). With nine ternary forms the nine-form lemma applies directly. Combined with Sections 1–3 this proves T>=28.

## 5. Reproduction

The exact tested source files are [Transversal26_83.cpp](../sims/Transversal26_83.cpp) (c352435185639d10119526672aec68bc53f7e9d2) and [Transversal27_83.cpp](../sims/Transversal27_83.cpp) (9cdebf220da830461651bf5b0154dc2fd3fcb621), which include the previously pinned [Transversal25_83.cpp](../sims/Transversal25_83.cpp) (a5937d80714b0c22be167be547f66e354afb6ac8). Compile without -DNDEBUG.

    g++ -std=c++17 -O3 Transversal26_83.cpp -o /tmp/trans26
    g++ -std=c++17 -O3 Transversal27_83.cpp -o /tmp/trans27
    /tmp/trans26 > /tmp/trans26.exceptions
    /tmp/trans26 grid < /tmp/trans26.exceptions
    /tmp/trans27 > /tmp/trans27.exceptions
    /tmp/trans27 grid < /tmp/trans27.exceptions

The final command may be split into disjoint contiguous batches of exception records to accommodate tool timeouts. The rank and grid arithmetic is exact, with no randomized search. Neither the finite enumeration nor the analytic geometry is fully formalized in Lean. Independent replay and mathematical review requested.

The next profile T=28 with at least nine ternary normals is already ruled out in rank four by the subset form of the lemma; rank-three saturated six-coset and eight-ternary-form branches remain. No claim is made about attainment at T=28, the global 88-point singleton minimum, or original-problem promotion.
