# Both sporadic ternary rank-nine planar products lack a fractional four-space

**Status:** exact finite theorem, independent review and literature priority pending. Excludes original-vertical-high sharp stars in these two tensor-isotopy classes only; finite-high stars and arbitrary spreads/matchings remain open. No original-problem count change.

## Statement

Let F = F_(3^9). For either of the sporadic planar DO polynomials reported in Andreoli et al. (2025), DOI [10.1007/s12095-025-00781-y](https://doi.org/10.1007/s12095-025-00781-y), Section 5.1,

- f1(X) = X^756 + X^486 + X^162 + X^6 + X^2;
- f2(X) = X^486 + X^162 + 2 X^84 + 2 X^18 + X^2,

write A_x y = f(x+y)-f(x)-f(y). Neither this division product nor any of its tensor permutations has a trilinear-zero box of dimensions (4,4,5), up to permutation, over F3. Equivalently, neither admits a fractional configuration C,D,E of dimension four with A_x D contained in E for all x in C. More strongly, in the two placements relevant to the commutative tensor, for every invariant-four-space candidate encountered in the complete transversal below, the entire label extension has dimension exactly two.

By the direct sharp-star characterization in the [rank-seven note](ternary-seven-all-known-semifield-star-obstruction-agent46.md), now with k=9, this rules out sharp spread-plus-one constructions whose high member is the original vertical graph. It does NOT rule out a finite high graph, where the inverse-evaluation permutation is nonlinear. The original-vertical-low case is independently impossible for every linear spread.

## Exhaustive reduction

Every candidate C of dimension four intersects the fixed coordinate seven-space H in dimension at least two. Enumerate each two-space P in H exactly once via reduced echelon bases x,y; there are [7 choose 2]_3=99,463. For any candidate D, A_x and A_y map D isomorphically to the same E, so T=A_x^{-1} A_y preserves D. T has no eigenvalue over F3: otherwise A_y-lambda A_x=A_(y-lambda x) would be singular for an independent x,y.

The characteristic polynomial of T restricted to a four-space therefore either is irreducible of degree four or has two irreducible quadratic factors. The exact enumeration of T-invariant four-spaces uses the following exhaustive cases.

1. For each of the 18 irreducible quartics f, test ker f(T). Its dimension is a multiple of four. Dimension eight is impossible because the quotient by that invariant eight-space is one-dimensional and would give T an F3 eigenvalue. Thus a nonzero kernel is precisely a four-space and is the only candidate for that f.
2. For each of the three irreducible quadratics f, ker f(T) is a vector space over F9, with T acting as multiplication by the class of X. Enumerate its one-dimensional F9 subspaces as spans over F3 of v,Tv, using their eight nonzero vectors to deduplicate. An invariant four-space with two different quadratic factors is a sum of one such line from each primary kernel. With a repeated factor and semisimple restriction it is a sum of two different F9 lines in the same kernel.
3. For a repeated quadratic with nonsemisimple restriction, the restriction is cyclic with minimal polynomial f^2. The space lies in ker f(T)^2, and contains a generator v not killed by f(T). Its basis is v,Tv,T^2v,T^3v. Enumerate all such v, and deduplicate four-spaces in reduced echelon form.

These cases do not assume T diagonalizable. For each D, form E=A_x D. Fix its first nonzero basis vector d0. Right multiplication R_(d0) is invertible, so the complete set of possible labels z is among the 81 elements R_(d0)^(-1)e with e in E. Retain those whose other three basis products belong to E. The resulting label space contains P; dimension less than four rules out C for this D.

Commutativity exchanges the first two tensor coordinates. Consequently the placement with the five-dimensional factor in the output-dual position and the placement with it in either input position suffice; the latter is implemented by coefficient-dot transposition of A_x. All linear isotopes preserve these box conditions.

## Exact certificate

Compile and run the [standalone C++17 checker](../sims/ternary-nine-fractional-agent46.cpp):

    g++ -O3 -std=c++17 ternary-nine-fractional-agent46.cpp -o frac9
    for kind in 1 2; do
      for tp in 0 1; do ./frac9 "$kind" "$tp"; done
    done

It uses F3[T]/(T^9-T^3+T^2+1), exact two-bitplane arithmetic, and checks every nonzero field element satisfies a^(3^9-1)=1. Invertibility of both left and right multiplication is checked for every nonzero vector, before the invariant-space enumeration. This also supplies a direct planarity certificate independently of the cited paper. Exact output:

    FINAL kind=1 tp=0 pairs=99463 candidates=30634 maxC=2 hist2=30634 hist3=0 hist4=0 found=0
    FINAL kind=1 tp=1 pairs=99463 candidates=30634 maxC=2 hist2=30634 hist3=0 hist4=0 found=0
    FINAL kind=2 tp=0 pairs=99463 candidates=30378 maxC=2 hist2=30378 hist3=0 hist4=0 found=0
    FINAL kind=2 tp=1 pairs=99463 candidates=30378 maxC=2 hist2=30378 hist3=0 hist4=0 found=0

The candidate counts sum over the transversal two-spaces P and do not claim distinct global D's. All 397,852 relative operators and 122,024 invariant-four-space tests completed locally; the largest extension is exactly P in every test. Thus these products, although genuine non-Desarguesian planar classes, cannot supply the needed fractional configuration.

## Remaining frontier

The inverse-spread finite-high case is not settled by this computation. In rank nine its reduction is to parallel affine five-flats; the complete closure method from rank seven could be adapted, with smaller deterministic hitting families and stronger pruning. General odd equality remains open. This restricted theorem should not be read as a lower-bound improvement for unrestricted mu(3,9).
