# Independent hyperplane certificate: no uniform weight-two rank-six subspace over F_128

## Theorem and exact scope

There is no six-dimensional F_2-subspace U of F_128² for which every
projective point meeting U has F_2-weight exactly two. This is a finite
mathematical statement certified by an exhaustive normalized calculation.
The certificate uses 236,313 rank-five spaces and 135,387 scalar
extensions, rather than enumerating all rank-six subspaces.

The program is `uniform_rank6_128.cpp`; it uses only C++17 integer
arithmetic. Field elements are polynomials modulo T^7+T+1, represented by
seven-bit integers. The program checks that each nonzero element has
exactly one inverse. A vector (x,y) is encoded by x+128y. Its projective
direction is y/x when x is nonzero and the symbol 128 when x=0.

## 1. Every hyperplane contains the entire direction set

Suppose such a U exists, and let W be any five-dimensional F_2-hyperplane
of U. Each nonzero projective fibre U∩P has dimension two, hence its
intersection with W has dimension one or two. In particular W and U have
exactly the same projective support, of size (2^6−1)/(2²−1)=21.

If f fibres have dimension two in W, the remaining 21−f have dimension
one, and counting nonzero vectors gives 3f+(21−f)=31. Therefore f=5.
Thus W has five fibres of weight two and sixteen singleton fibres.

Choose any two of W's weight-two fibres. A K-linear coordinate change
sends their directions to the coordinate axes. Their intersections with W
then have the form S_a×{0} and {0}×S_b after independently scaling the two
coordinates, where S_a=span_F2{1,a} and S_b=span_F2{1,b}.

## 2. Complete axis normalization

Different choices of an ordered nonzero basis for a two-dimensional binary
subspace replace its ratio a by one of

a, a^(−1), 1+a, (1+a)^(−1), a/(1+a), (1+a)/a.

All six are distinct in F_128: a collision outside {0,1} would yield an
element of F_4, which is not a subfield of F_128. The program checks each
six-element orbit explicitly. The 126 elements outside F_2 therefore
give exactly 21 ratio-shape orbits. Independent coordinate scaling permits
both axis ratios to be replaced by their chosen canonical representatives.
Exchanging the two coordinates permits a≤b. There are exactly
21·22/2=231 normalized unordered pairs.

For each pair the four-dimensional core is

V=S_a×S_b=span_F2{(1,0),(a,0),(0,1),(0,b)}.

All rank-five spaces W containing V are inverse images of one-dimensional
subspaces of the ten-dimensional binary quotient K²/V. Over F_2 there is
one such line for each nonzero quotient vector, giving exactly 2^10−1=1023
possibilities. The program constructs an explicit vector-space complement
by binary row reduction and enumerates every nonzero vector of it. This
produces all 231·1023=236,313 normalized possibilities. Duplication across
different choices of the original two fibres is harmless.

For each W, the program directly counts all 31 nonzero vectors by
direction, rejecting any fibre containing more than three nonzero vectors.
It retains precisely the cases with five three-vector fibres and sixteen
one-vector fibres. There are 2,149 retained spaces.

## 3. Complete scalar extension test

Fix a singleton direction of a retained W, and let w be its unique
nonzero vector in W. If U is a uniform weight-two rank-six extension of W,
then U∩Kw has four elements, so some cw lies in U\W, where c∉F_2. Since
U/W has dimension one, U=W⊕span_F2{cw}.

Two scalars c,d yield the same extension precisely when (c+d)w∈W,
which holds precisely when c+d∈F_2. Choosing the even seven-bit values
c=2,4,…,126 therefore exhausts the 63 distinct possibilities once each.
The program explicitly checks that cw does not lie in W.

The new coset cw+W has 32 vectors. For a uniform extension, each must lie
in one of W's sixteen singleton directions; it cannot create a new
direction or enlarge an existing weight-two fibre. Conversely, if all 32
coset vectors lie in those singleton directions, each of those affine
line intersections has exactly two elements (because W meets the line in
exactly {0,w'}). Therefore every one of the sixteen singleton directions
is filled, no direction has weight greater than two, and U is uniform.
Thus the implemented membership test is necessary and sufficient.

All 2,149·63=135,387 extension candidates fail. No probabilistic search,
floating point, or unproved symmetry reduction is used.

## Exact run output

```text
field=F2[t]/(t^7+t+1)
shape_orbits=21 normalized_unordered_pairs=231
quotient_lines=236313 overweight_rejected=14973
fat_hist=0:0 1:0 2:106421 3:90363 4:22029 5:2149 6:378 7:0 8:0 9:0 10:0
five_fat_hyperplanes=2149 extensions=135387 coset_tests=288436 solutions=0
```

Compile and run:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic uniform_rank6_128.cpp -o uniform_rank6_128
./uniform_rank6_128
```

The recorded run returned exit status zero. The code returns nonzero and
prints a complete basis if a counterexample is found.

## Relation to the all-weights-at-least-two reduction

The preceding certificate settles only the uniform weight-two residual.
For a rank-six subspace spanning K², if all nonzero point weights are at
least two, the remaining cases have complementary fibres of dimensions
4+2 or 3+3. Their exclusions are analytic:

- In the 4+2 case, put U=A×B, with dimensions four and two. Every nonempty
  A∩tB has dimension two, so A is stable under the ratio of a basis of B.
  This ratio has degree seven over F_2, forcing A to be a vector space over
  F_128, a contradiction.
- In the 3+3 case, put U=A×B. There is at most one non-axis fibre of
  dimension three because the stabilizer field of a three-dimensional
  subspace has degree dividing both three and seven. Counting
  63=7·(#weight-three)+3·(#weight-two) forces exactly three weight-three
  points, and hence A is a scalar multiple of B. Normalize to A=B.
  Some t∈A/A outside F_2 then gives dim(A∩tA)=2. Set
  Z=A∩t^(−1)A. The two planes Z and tZ lie in A and meet nontrivially,
  yielding v,tv,t²v∈A. They are independent because t has degree seven, so
  A=v·span_F2{1,t,t²}. But A∩t²A then has dimension one, since
  1,t,t²,t³,t⁴ are independent, contradicting the absence of singleton
  fibres.

These reductions, combined with the exact residual certificate, exclude
all spanning rank-six binary subspaces without a weight-one point over
F_128. Their independent proof and classification should be preserved
alongside the finite certificate; the computation does not replace them.
