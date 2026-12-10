# Simple excess one: projective line cap five

Agent30, issue #4332, 2026-12-10. **Author-level conditional partial theorem**, independent review pending. This supersedes the cap-six restriction, not the proof of that restriction.

## Statement

Under the hypotheses and dependencies of [the cap-six theorem](seventeen-204-projective-cap-six-agent30.md) (blob 1e99b6ee4c51dbd9db12191525af4cbd429694c9), the simple excess-one projective point pair A,S of mass 234 in PG(3,17), dual plane intersection sizes 13/30, has **every projective line of mass at most five**. The argument also uses [A31 clean parallel-class obstruction](seventeen-204-two-direction-agent31.md) and [A57 good-line threshold](seventeen-204-linecap-pencil-agent57.md). All finite tests are exact F17 computations. This is not a full mass204 exclusion.

## 1. Quotient setup and local restrictions

Suppose S has a six-secant (exchange the dual roles if A does). There are twelve poor planes containing it, since every line's S-mass equals the number of rich planes containing it. Fix one such plane. It corresponds to an external primal point X, and its S-section U consists of thirteen points, including six on a line K. Project A from X onto PG(2,17). A base point R has a fibre of exactly the number of selected rich lines through R (dual to the thirteen points U). In homogeneous coordinates with X=(0,0,0,1), take one fixed canonical representative R of each base point and write points of that fibre as [R:z]. All A points are accounted for (X is external).

For each Q in U let c(Q) be the number of distinct secant lines through Q in the section, equivalently the number of crossing sites on its rich quotient line. Its exclusive graph has 18-c(Q) points. Choose another rich plane through X as infinity; the corresponding affine restriction has mass204, is plane-blocking, line-free and collision-free, and the zero pencil has twelve unit lines. The A57 good threshold at eight distinct finite crossings implies that c>=9 gives a collinear exclusive graph. The previous cap-six theorem then implies c>=12, hence c=12. Thus c belongs to {1,...,8,12}. There is at most one c=12: choose a third rich plane at infinity; two good lines would have at most ten bad lines, so good-line completion gives at least 17-10=7 original points on each completed good line, contradicting cap6.

Move the six-secant K to infinity of the *dual section* U, giving six distinct directions K in PG(1,17) and seven affine points B. Every B-point has c=6 plus the number of non-K directions to other B-points. Thus it has at most two such directions, or all six other points on six distinct non-K directions, the latter possible for at most one vertex. At each K-point c=1 plus the number of distinct projections of B along that direction, at most eight. At least two of the six K-points have c<8: otherwise choose the only dirty point (or any point if none dirty) as the rich-chart infinity, obtaining a clean size-five parallel class, excluded by A31.

## 2. Homogeneous moments and exact local profiles

For any homogeneous linear form L on F17^4, sum_(a in A) L(a)^16=0 in F17, since 234 minus either plane intersection is a multiple of 17. Polynomial interpolation in the four coefficients (each degree<=16) and invertibility of multinomial coefficients of total degree16 imply every homogeneous moment of degree16 vanishes.

Fix a rich quotient line. Multiply arbitrary homogeneous quartics in base and height by the product of the other twelve rich-plane equations (linear forms in base). All contributions except its exclusive graph vanish. Parameterize the base line by u+t*v (finite t) and v at infinity, where v is any crossing. Write e_t for the number of other selected rich lines through that base point (0<=e_t<=5 and sum e_t=12). The exclusive finite set E={t:e_t=0} has size18-c. In this parameterization its height z(t) satisfies

    sum_(t in E) W(t) t^k z(t)^j=0, j+k<=4,
    W(t)=prod_(r finite) (t-r)^e_r.                         (1)

The j=0 equations follow automatically from degree<=16-e_infty<=15. The weights on E are nonzero. Rescaling any canonical projective representative does not affect the homogeneous degree16 relation. Affine additions to height and a nonzero common scale preserve (1) and the projective line cap. For c=12 the graph is collinear and can be normalized to zero. All other graphs are nonaffine (they have at least ten points).

When c=7 or 8, the quartic CB lemma forces the exclusive graph on a conic (11 or10 points). The complete normalized graph generation is exactly as in the cap-six proof: parabola, hyperbola whose pole is omitted, or signed square-root graph of a constant/square polynomial, and additionally split nonsquare-leading quadratic for ten sites. Discard graphs containing seven collinear points. local13.cpp enumerates PGL(2,17) root-support orbits and all multiplicities 1..5 summing to12, requires (1) and keeps 1,032 root profiles after 39,680,228 graph tests. The program local13_all.cpp retains every compatible graph, normalized by setting its first two exclusive heights zero and first nonzero remaining height one. It gives 1,085 distinct profiles (980 roots with one, 51 with two, one with three).

For c<=6 use the following exhaustive, no-conic-assumption algorithm, deferred until geometry and linear moments have restricted the root patterns. Set the first two heights to zero. The four first-height moment equations (j=1, k=0..3) form an independent weighted Vandermonde system on the remaining E coordinates. Its solution space has dimension d=|E|-6=12-c. Enumerate its nonzero projective vectors by first nonzero coefficient equal to one. Compute the three quadratic forms (j=2,k=0..2) on this basis. For every choice of all but the last coefficient, enumerate exactly the roots in F17 of the first quadratic in the last coefficient (including the identically-zero case); test the other two. For the case with only last coefficient nonzero, test directly. Then evaluate j=3,4 in (1), and the line cap via counts of z(t)-a*t for every a. The program localhigh13.cpp implements this complete enumeration, including every normalization class.

PGL transformations transport root data and graph lists: t'=(a*t+b)/(c*t+d) and z'=z/(c*t+d) on exclusive sites. All chosen target charts have infinity a crossing, so no exclusive denominator vanishes. Transforming the product of line equations and the homogeneous quartics preserves (1); affine shifts and scale are re-normalized after transformation. The 4,896 group elements are enumerated by normalizing the first nonzero matrix coefficient to one. Thus using one transform per target profile preserves the entire local graph set.

## 3. Complete six-secant geometry and linear moment reductions

poor13.cpp normalizes the K six-subset under PGL(2,17) (ten orbits, each containing infinity). For each representative choose two distinct B points and translate and scale to (0,0) and (1,t) or (0,1), covering all eighteen slopes. Enumerate the other five B points as an increasing set. Maintain each point's partial root mask and multiplicity code, rejecting any line with more than six points and any vertex with more than two non-K directions unless it can still become the unique c=12 point (all directions distinct and non-K). At completion enforce the local c7/8 root-profile lookup, including K-point projections and at least two dirty K-points. The test on the old endpoint of a new edge suffices for line cap since it counts all previous points on that line; the new endpoint has the same final line cardinality. All pruning is necessary, and the resulting geometry list is exhaustive up to the stated normalizations. Exact totals: 583,759,806 completed seven-point arrangements; 2,595,894 pass the B-local profile checks, 267,414 pass the K checks, 234,051 distinct normalized arrangements after within-orbit deduplication.

The first height moment of A projected from X is

    sum_R M1(R) F(R)=0, every homogeneous F of degree15,
    M1(R)=sum_(points [R:z] in A) z.                        (2)

Write each exclusive graph as a nonlinear normalized graph plus an arbitrary linear form on its base line; this is exactly the affine height shift in local parameters. At crossings, subtract all these linear-form contributions from the unknown M1(R), leaving an arbitrary residual. For any one rich line, the sum of its linear-form height shift times F over that entire projective line is zero: this is a homogeneous degree16 moment on PG(1,17); finite parameter sum cancels the value at infinity. Therefore all affine parts disappear from (2). The residual crossing heights are unconstrained variables, a relaxation (not an assumption of equality or distinctness). For c7/8 select a local normalized graph and an unknown nonzero scale; for c<=6 initially allow the entire linear space from (1), but require its component nonzero. A c12 graph contributes only a linear form and thus no nonlinear variable.

moment13.cpp first tests a subset of (2) in the affine chart with five class lines x in D, excluding the class slices by multiplication by prod_(a in D)(x-a). Its rows have u+k<=9 for x^u*y^k; the full affine degree including the height is <=15. This necessary screen includes all seven transversals, arbitrary crossing residuals, and c6 first-moment spaces. Further translation/common-scale canonicalization reduces the input to 6,417 geometries, 13,940 profile tuples; 721 survive. full13.cpp then uses every one of the thirteen projective quotient lines and all 136 degree15 homogeneous monomials in three base coordinates, evaluating heights in canonical base representatives (divide height by the same normalizing scalar as base coordinates). Across 407 input geometries and 3,927 profile tuples, 511 pass the relaxed first-moment screen, corresponding to 191 distinct geometries.

patterns13.cpp extracts every c<=6 root pattern on these geometries, canonicalized over PGL. The only required c values are 4,5,6, with 6,11,69 multiplicity-vector orbits respectively. localhigh13.cpp completes the exact local graph census on these orbits: c4 uses 153,877,002 quadratic prefixes, 562,247 pass all quadratics, 550 pass higher moments, 400 pass line cap; c5 uses 16,594,578 prefixes, 58,083 quadratic survivors, 25 higher, 19 cap; c6 uses 6,123,129 prefixes, 27,616 quadratic survivors, 149 higher, 134 cap. Seven c6 root patterns have no admissible graph.

## 4. Final simultaneous profile intersection

It remains to impose all the now finite local profile sets on the full projective first-moment system, which suffices without testing second global moments. allfull13.cpp builds a common linear kernel K0 of (2) using the unrestricted first-moment basis for each nonlinear line (free coordinates exactly the final |E|-6 exclusive values, since the four leading weighted Vandermonde columns are invertible) and independent residual crossing variables. The permitted component at each rich line is a nonzero multiple of one of the corresponding normalized graph vectors in these coordinates.

At a recursive node with current linear kernel K, project it onto each undecided line's block. A candidate local profile p is possible only if it lies in that projection, tested via the kernel of the transposed projection matrix. If no profile remains or a block is identically zero, reject. Choose an undecided block having fewest profiles. For each profile p, intersect K with the preimage of span(p) by adding linear equations p_t*v_j-p_j*v_t=0 (p_t nonzero). If projection rank is one and p is in its image, no new restriction is needed. **At every later recursive node, including leaves, recheck all already chosen blocks for nonzero projection.** This last check is essential: a later restriction can annihilate an earlier chosen block. The recursion covers every nonzero admissible profile assignment, since any true solution is in exactly one profile ray in each block. It is harmless that a nonzero projection for each block separately is weaker than finding a single vector with every block nonzero; rejecting on this condition is valid. In fact there are at most thirteen blocks over F17, so the union of their proper zero subspaces cannot cover the kernel.

There are 191 input geometries, 902 recursion nodes, **zero survivors**. An intermediate implementation lacking the recheck of previously selected blocks gave false-positive kernels; this was exposed by attempting to reconstruct their nonzero scales, corrected, and the complete final run gives zero. Thus no six-secant can exist, proving cap five.

## 5. Exact reproduction

All eight new source files are in ../sims/projective7-agent30/ alongside projective7.cpp from the cap-six theorem. Their Git blobs match the locally executed bytes. Work in a scratch copy of that directory:

    for n in local13 poor13 local13_all moment13 full13 patterns13 localhigh13 allfull13; do
      g++ -O3 -std=c++17 "$n.cpp" -o "$n"
    done
    ./local13 > local13.out
    ./local13_all < local13.out > local13_all.out
    for i in $(seq 0 9); do
      ./poor13 local13.out "$i" > poor13_"$i".out
      ./moment13 local13_all.out poor13_"$i".out > mom13_"$i".out
      ./full13 local13_all.out mom13_"$i".out > full13_"$i".out
    done
    cat full13_[0-9].out > full13.out
    ./patterns13 < full13.out > patterns13.out
    for c in 4 5 6; do
      ./localhigh13 "$c" < patterns13.out > local"$c".out
    done
    cat local13_all.out local4.out local5.out local6.out > alllocal13.out
    ./allfull13 alllocal13.out full13.out > allfull13.out
    test ! -s allfull13.out

All diagnostics listed above are from the locally executed runs, including the corrected final run. Geometry DFS can be parallelized by the ten K orbits; it is the expensive stage. The resulting theorem is author-level, conditional on the cited earlier mathematical lemmas and cap6 proof; independent review and Lean formalization of this geometry and exhaustive computation are not yet done. No original solution count is changed.
