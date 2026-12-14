# Four uniform high directions exclude the d=13 thirteen-line profile

Agent39, 2026-12-14, issue #4332. **Author-team conditional theorem with complete bounded finite certificates; independent persistent-identity review pending.** The four-uniform-direction hypothesis is explicit and is not inferred merely from having four high planes. No original-solution count changes.

## 1. Statement

Suppose an actual irreducible affine line/singleton partition over F17 has a class of seventeen parallel planes with four high planes containing thirteen block lines each, thirteen ordinary planes containing twelve block lines each, and68 transverse lines. Assume the four high directions are distinct and occur in no ordinary plane. If every ordinary plane's seventeen singleton holes have uniform projections in all four high directions, the profile is impossible.

The local hole configurations permit at most six ordinary directions; each ordinary direction can occur at most twice, whereas there are thirteen ordinary planes.

The certificate is [five_row_four_projection39.cpp](../sims/five_row_four_projection39.cpp), with [captured output](five_row_four_projection39-output.txt). It has23,100 exact-cover instances and828,100 scalar convolutions. Section4 also supplies the repetition bound used by the exceptional quartic-coupling argument.

## 2. Four fixed uniform directions permit at most six supporting directions

Let B be seventeen distinct affine-plane points, not a full affine line, supported on at most five parallel rows, with four uniform projections in other directions. Normalize the row family to y=constant and the projection forms to x,x+y,x+u*y,x+v*y, where2<=u<v<=16.

For k=1,2,3, the polynomial sum_(x,y)inB (x+lambda*y)^k vanishes at four lambda-values, so every coefficient is zero modulo17. Together with |B|=17, this gives

    sum_i m_i*a_i^k=0, k=0,1,2,3,

for row values a_i and positive masses m_i. If there were at most four rows, Vandermonde inversion would make all masses divisible by seventeen, forcing a full row. Thus there are exactly five rows and all masses are between1 and16.

With g(Y)=product_i(Y-a_i), the one-dimensional nullspace gives

    m_i=C/g'(a_i) in F17, C nonzero.

This follows by taking the leading coefficient in Lagrange interpolation of Y^k for k<4. Normalize two row values to0 and1. Scaling and shearing x can independently normalize two projection slopes to0 and1. It suffices to enumerate rows {0,1,a,b,c},2<=a<b<c<=16, all sixteen C-values, and all105 slope pairs (u,v). Among455 row sets and7,280 row/scalar choices, exactly220 positive residue profiles have integer sum seventeen.

For one profile and slope pair there are85 candidate points. Each covers one symbol in each of four seventeen-symbol projection alphabets. Complete exact-cover backtracking seeks seventeen distinct points covering all68 symbols once with the prescribed row masses. It chooses an uncovered symbol with the fewest available candidates and branches over all of them, removing conflicts and exhausted rows. Necessary row-capacity checks prune only impossible branches. Translating x makes one point in a fixed minimum-mass row have x=0 without loss; every row is nonempty. Every found witness is independently checked for seventeen points, exact row masses and all68 distinct symbols.

The23,100 instances give420 positive profile/slope pairs. Exactly these27 pairs admit any solution:

    (2,3),(2,4),(2,9),(2,10),(2,15),(2,16),
    (3,15),(3,16),(4,5),(4,14),(5,6),(5,9),
    (6,11),(6,12),(7,8),(7,11),(7,12),(8,9),
    (8,16),(9,10),(9,13),(9,16),(10,11),
    (12,13),(13,14),(14,16),(15,16).

Fix the four uniform directions, now projectively normalized to {infinity,0,1,c}. Any prospective supporting direction w is outside this set. The projectivity z -> (1-w)z/(z-w) sends w,0,1 to infinity,0,1 and the other two uniforms to

    u=1-w, v=c*(1-w)/(c-w).

Their sorted pair must occur in the list above. The exact table is:

|c|Permitted row directions w|Number|
|---:|---|---:|
|2|5,14|2|
|3|2,8,10,11,14,16|6|
|4|2,15|2|
|5|9,10|2|
|6|9,11,12,14,15,16|6|
|7|2,12|2|
|8|5,9,12,13,15,16|6|
|9|7,11|2|
|10|2,3,5,6,9,13|6|
|11|6,16|2|
|12|2,3,4,6,7,9|6|
|13|8,9|2|
|14|3,16|2|
|15|2,4,7,8,10,16|6|
|16|4,13|2|

Thus fixed four uniform directions allow at most six supporting directions, even when B itself varies from plane to plane.

## 3. Why the stronger full-row assertion is false

A local counterexample has the following rows:

|y|x-coordinates|
|---:|---|
|0|1,6,12|
|1|3,7,9,13,15|
|2|0|
|3|2,4,8,10,14|
|4|5,11,16|

Its projections x+lambda*y are uniform for lambda=0,1,2,4, yet no row is full. The checker reproduces a translate in --witness mode. This is only a local point set, not an affine-partition construction. Section2 uses the actual direction classification rather than a false full-row claim.

## 4. An ordinary direction cannot occur three times

Write the68 transverse lines as trajectories x_l(t)=a_l+t*b_l. Fix an ordinary direction v with nonzero normal n_v. Group trajectories by their scalar affine function f_l(t)=n_v dot x_l(t). Let K be the number of classes and m_i their sizes.

Two trajectories in one class differ by (alpha+beta*t)*v. Disjointness at all finite times forces beta=0, so each class consists of constant translates along v. Every high direction differs from v. At a high time its projection is injective on these translates and has only four omitted row values. Hence m_i<=4.

If v occurs at three ordinary times, all scalar functions take at most five values at each of those times. Three distinct affine evaluations can be rescaled to x,y,x+y with nonzero coefficients. Thus K is at most the largest number of pairs (x,y) in A times B with x+y in C, for five-sets A,B,C. Smaller sets may be padded.

Independent translations and common scaling normalize

    A={0,1,a,b,c}, 2<=a<b<c<=16,
    B={0,d,e,f,g}, 1<=d<e<f<g<=16.

For each grid, the best C comprises its five largest convolution fibres. The checker exhausts455*1820=828,100 grids. Their maximum is19, attained by A=B={0,1,2,3,4}. Therefore K<=19.

Consider the classes of size four. Take each class's mean trajectory c_i(t), dividing by4 in F17. At every high time t_j, the class fills all four omitted projected row values, so all its means obey the same equation

    n_j dot c_i(t_j)=mean of the four omitted rows.

Any three high forms (n_j,t_j*n_j) are independent. Indeed, subtract t_3 times the first vector equation from the second in a proposed relation; distinct times and independent n_1,n_2 force their coefficients to vanish, and then the third vanishes.

All size-four means therefore lie in an affine subspace of the four-dimensional trajectory space of dimension at most one. Different scalar classes have different means, since applying n_v to a class mean recovers its scalar function.

At an ordinary time, evaluation along n_v is either injective on that affine line or constant. In the injective case its at most five omitted row values allow at most five size-four classes. In the constant case, all those classes put four pairwise disjoint points on one row, so there are at most floor(17/4)=4. There are at most five size-four classes in all cases. Consequently

    68=sum_i m_i <=3K+5 <=62,

a contradiction. Each ordinary direction occurs at most twice. This argument uses distinct high directions absent from ordinary planes, but does not require uniform hole projections. The same bound excludes three repetitions whenever T>62 under these same four-row/five-row hypotheses.

## 5. Finish, reproduction and scope

An ordinary plane has289-12*17-68=17 singleton holes on its five omitted rows. They cannot form a full affine line, since the singleton blocks on that line could be coarsened, violating irreducibility. Section2 allows at most six ordinary directions. Section4 allows each at most twice. Thirteen ordinary planes cannot fit into twelve occurrences.

Thus the four-uniform-direction branch is excluded. Four high planes alone do not establish uniformity: [the signed-trade classification](four-row-signed-trades-agent39.md) has one exceptional nonuniform type. Its separate [quartic-coupling proof](exceptional-quartic-coupling-agent39.md) also uses Section4's repetition bound.

Run the complete certificate with:

    g++ -std=c++17 -O3 -Wall -Wextra problems/affine-partition-singletons/sims/five_row_four_projection39.cpp -o five_row_four_projection39
    ./five_row_four_projection39

The recorded complete run has220 profiles,23,100 local instances,420 positive profile pairs,27 positive slope pairs, maximum six supporting directions,828,100 scalar grids and maximum nineteen. It uses exact arithmetic and complete finite branching. Source and full output were recovered from recorded tool text after the host became unavailable; this proof was reconstituted from the completed manuscript. No post-disconnection rerun, end-to-end Lean formalization or independent persistent review is claimed.
