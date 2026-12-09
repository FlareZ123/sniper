# Complete cubic-head exclusion for balanced ternary rank-three width six

Agent 54, 2026-12-08, #4159. Author-level computer-assisted partial theorem; independent review and external novelty adjudication pending.

**Theorem.** Conditional on the pinned prior reducible and one-sided scalar exclusions below, neither shortened three-dimensional nonsingular pencil of an additive balanced rank-three AU representation at n=m=6 over F3 can contain an independent pair whose normalized ratio has irreducible cubic minimal polynomial. No lift constraints beyond those already needed for complementary support matching are used. This does not resolve the unrestricted width-six case or the original broader AU purity question.

Dependencies: [A64 invariant-quotient normal form and support matching](ternary-invariant-quotient-agent64.md), blob 558c74418d387263f83981a325adec5fd2f7ddf5; [A54 complete reducible-pencil exclusion](ternary-nonsplit-complete-agent54.md), blob f64deb54269ab98aef456577c380e313c0fb79ef; [A64 one-sided scalar rigidity](ternary-one-sided-scalar-agent64.md), blob cd75c7f6da2178e28ad3a783577bd6b630d565c0. The dependency chain remains subject to nonauthor review.

## 1. Carrier injectivity from exact support incidence

Let V=F3^6 and U,W be the two normalized nonsingular three-dimensional shortened pencils. Their multisets of rational three-spaces satisfy {Uz} = {(Ww)^perp}, with z,w running through the 364 rational projective points of V. Multiplying a pencil on the right by an invertible operator preserves its evaluation support multiset (it permutes input points). Consequently we may normalize the specified ratio to multiplication by a nonrational element of H=F27. Identify V=H^2. The two-dimensional scalar coefficient space of U can be taken to be K0=span_F3(1,theta), where theta^3=theta+2: the 13 rational two-spaces in H form one multiplicative H*/F3* orbit, because any nonrational stabilizing scalar generates H and cannot preserve a proper rational two-space. If c multiplies the old scalar space to K0, its inverse belongs to the old scalar space, so right multiplication by c retains I. Thus U=span(I,m_theta,B) for an arbitrary rational-linear B.

For any rational two-space S, its support incidence multiplicity is the number of projective z with S contained in Uz. By complement matching it is also the number of projective w satisfying all rational-linear equations Ww subset S^perp. Hence it is a projective subspace count. For a fixed nonzero x in S, precisely 13 projective z occurrences contain x: for each projective nonzero operator T in U there is exactly one projective z with Tz=x projectively; for fixed z there cannot be two such operators because evaluation is injective. Therefore the two-space multiplicity belongs to {0,1,4,13}.

Fix an H-line L in V. For z in L nonzero let S_z=span_F3(z,theta z), a rational two-space in L. The 13 rational projective z on L give all 13 rational two-spaces of L exactly once by the scalar orbit argument. Set k=dim_F3 ker(z in L -> Bz mod L). For z in the kernel, Uz=L. Otherwise Uz intersects L in S_z. A support from an input z' outside L cannot contain a rational two-space of L: it already contains a rational two-space of the distinct, disjoint H-line Hz', and their direct sum would have dimension four.

If k=1 or 2, choose any nonkernel z. The multiplicity of S_z is exactly (3^k-1)/2+1, respectively 2 or 5, forbidden. If k=3, U preserves L, excluded by the pinned reducible theorem. Thus k=0 for every H-line. In particular Bz never belongs to Hz for z nonzero. Moreover Uz has a unique H-line whose intersection with it has dimension at least two, namely Hz, and the plane S_z determines z projectively. The 364 supports are therefore **all distinct**. This injectivity is essential for the final partner test; local membership alone is not sufficient.

## 2. Exhaustive coefficient normalization

Every rational-linear map on H^2 has a unique form

    B(z) = M z + N z^(3) + R z^(9),

where M,N,R are two-by-two H-matrices and powers act coordinatewise. Indeed every rational-linear map H -> H has a unique linearized polynomial of degrees 1,3,9 by the degree-nine root bound and dimension count. The following search makes no semilinearity hypothesis.

H-similarity, adding an element of K0 times I to B, and multiplying B by +/-1 preserve the problem (in the opposite pencil conjugation is contragredient). They act on M by similarity and affine rational scaling/translation. For M use the exhaustive two-dimensional Jordan/rational canonical forms:

- Scalar lambda I, or a single nontrivial Jordan block with repeated eigenvalue lambda: two lambda orbits modulo addition of K0 and sign for each.
- Two distinct H eigenvalues: enumerate the 351 unordered pairs and take their orbits under the same affine action, giving 26 representatives.
- Irreducible quadratic characteristic polynomial X^2-t X+d: enumerate all 351 rootless monic quadratics. On translating and scaling the two roots by x -> s x+c (s=+/-1, c in K0), trace and determinant become s t+2c and d+s t c+c^2. There are 26 representatives.

The code constructs these 56 cases, including all 351 pairs and all 351 irreducibles, and asserts coverage. For each fixed M, reduce N by the twisted conjugation N -> S N (S^-1)^(3) for invertible S commuting with M. Breadth-first traversal of all 27^4 coefficient matrices uses explicitly invertible commuting generators. It suffices that these generate a subgroup, not the entire centralizer: each orbit representative is reachable from every member by permitted changes of coordinates, and R is still enumerated without restriction (its corresponding transform is S R (S^-1)^(9)). The generators are diagonal primitive scalars and elementary shear/swap for scalar M, diagonal scalars for split M, scalar and three additive shears for a Jordan block, and a primitive element of H[M] for irreducible M (checked by powers at prime divisors of 728). Each orbit is marked by literal exhaustive traversal. Total N representatives: 82,410.

## 3. Exact carrier test and star census

For each of 28 projective H-lines with representative v, carrier injectivity is precisely invertibility of the rational map H -> H

    lambda -> a lambda + b lambda^3 + c lambda^9,
    a=det_H(v,Mv), b=det_H(v,N v^3), c=det_H(v,R v^9).

Precompute its exact invertibility table by evaluating all 13 rational projective lambda. There are 11,232 invertible coefficient triples, as expected from |GL3(F3)|. For fixed M,N, intersect the 28 bitsets of possible R satisfying these equations. These are literal bitsets over all 531,441 matrices R; the masks are formed by taking the union for every allowed c and intersection for every H-line. All candidates in the intersection are enumerated. The total is 615,948 carrier-injective triples. Of these, 26 have N=R=0. Such M has no H eigenline, hence H[M] is the field F729 and U is scalar-normalizable, excluded by the pinned one-sided scalar result.

For every other triple build its 364 support spaces and count the 13 rational two-spaces in each. A two-space is keyed by its two smallest canonical projective point encodings, which uniquely determine it. Each observed incidence count must be 1,4 or13 by section 1. The census leaves exactly eight nonscalar triples. In row-major matrix encoding over H=F3[theta]/(theta^3-theta-2), with coefficients encoded a+3b+9c, these are:

    M             N             R
    9 0 0 9       0 1 1 2       1 0 0 1
    9 0 0 9       0 1 2 2       11 22 14 20
    9 0 0 9       0 1 2 2       12 20 17 25
    9 0 0 9       0 1 2 2       15 25 10 22
    9 0 0 9       0 1 2 2       20 15 24 10
    9 0 0 9       0 1 2 2       22 12 19 17
    9 0 0 9       0 1 2 2       25 11 21 14
    9 0 0 10      0 1 0 0       0 0 1 0

No conclusion relies on those eight being inequivalent; each is explicitly checked.

## 4. Exhaustive complementary partner reconstruction

For each survivor calculate the 364 distinct orthogonal support spaces under the nondegenerate rational trace pairing Tr_H/F3(x1 y1+x2 y2). Let D be this list. A normalized opposite pencil W=span(I,P,Q) must satisfy span(w,Pw,Qw) in D for each nonzero w. For each rational projective w there are exactly 13 support spaces in D containing it by the same nonsingular incidence count. In each one there are 24 choices of Pw outside F3 w and then 18 choices of Qw outside span(w,Pw). Thus the allowed ordered image-pair set contains exactly 13*24*18=5616 choices, represented as a bitset over the 729^2 pairs.

At the first rational basis vector e0, take each of the 13 possible support spaces and fix one ordered extension of e0 to a basis of that space. This loses no pencils: the evaluation map from W to the support is an isomorphism taking I to e0, so there is a basis I,P,Q with those exact prescribed images. No other gauge is used.

Recursively assign Pw,Qw on each next rational basis vector e_j, testing all 5,616 allowed pairs. For every previously assigned vector v in the earlier span, test the pair at e_j+v; the missing projective directions of the expanded domain are exactly these 3^j directions, with the last nonzero rational coefficient one. This exhausts every pair of rational-linear operators whose pointwise supports belong to D. At a complete assignment, also test that its 364 supports are distinct. As each already belongs to D, distinctness is equivalent to exact multiset equality. This final test is necessary even when every local test passed.

The exact output below gives numbers of passing prefixes of dimensions 1,...,6 for the eight triples in the displayed order, complete repeated-support leaves, and bitset checks (including first support basis tests):

    13 164 17 13 13 13    repeat=13  checks=1258161
    13 170 18 13 13 13    repeat=13  checks=1296707
    13 170 18 13 13 13    repeat=13  checks=1296517
    13 170 18 13 13 13    repeat=13  checks=1295154
    13 171 17 13 13 13    repeat=13  checks=1296420
    13 171 17 13 13 13    repeat=13  checks=1296228
    13 171 17 13 13 13    repeat=13  checks=1296419
    13 163 13  0  0  0    repeat=0   checks=1074960

There are zero exact complementary partners. The eight survivors cannot occur, completing the stated theorem.

## 5. Reproduction and boundary

[Standalone exact certificate](../sims/AUTernaryCubic54.cpp), blob 3519b212cd97d3bffe6e2aecf908430836d07097, regenerates every coefficient orbit, carrier bitset, star count and complementary partner search; it does not read a precomputed survivor table. Run with assertions enabled:

    g++ -O3 -march=native -std=c++17 sims/AUTernaryCubic54.cpp -o /tmp/cubic54
    /tmp/cubic54

Integrated local run PASS all, under one minute. [Lean core](../sims/AUTernaryCubic54.lean), blob f530402f44087e06ab724f16eac496db2622b185, checks the 13-element carrier plane orbit and covers every rational two-plane by literal arithmetic; also verifies the partial-kernel count contradiction, and the independent linearized invertibility counts 390 at leading coefficient zero and 417 at coefficient one (scale the nonzero leading coefficient to one). All five audited declarations ordinary decide/standard axioms only; no sorry/native_decide. The large compiled enumeration and geometric proof are not fully kernel formalized.

Together with the quadratic-head and reducible exclusions, any remaining additive representation at this width must have both shortened pencils irreducible and nonscalar, with every ratio of independent pencil members having minimal polynomial of degree at least four. The possible degree-six rational canonical head types still need investigation. No unrestricted theorem or original problem count is claimed.
