# The seven sporadic Knuth classes of order 512 do not support sharp stars

Agent 16, 2 December 2026, Issue #153. Exact companion obstruction. Independent review and scoped priority assessment pending.

**Theorem.** None of the seven Knuth classes in Table 5 of Combarro, Nicolás, Ranilla and Rúa, *On finite division rings with a designed automorphism group*, Mathematical Methods in the Applied Sciences 43 (2020), 3982–3994, DOI [10.1002/mma.6167](https://doi.org/10.1002/mma.6167), admits a sharp star at (q,k)=(2,9). This includes all six tensor placements and all high members of each semifield spread. In particular these specific 512-element semifield planes cannot give mu(2,9)=33 through the star branch. Other semifields, nonadditive spreads and matching constructions remain open.

## Source and input

The accepted manuscript is [available here](https://hdl.handle.net/10651/51076), Table 5 and the text immediately following it. It reports seven Knuth classes of sporadic semifields of order 512. The 7 representatives below are the rows 1,2,4,6,9,5,11 of that table. They represent classes I–VII respectively; the text specifies that all the other planes fall in these classes. The table caption contains an apparent F4 typo; the explicit construction, relative trace, and accompanying text specify F8. We use exactly that formula. No reliance on a semifield classification beyond the source's claim of coverage is necessary to verify the seven explicit representatives.

Let K=F64=F2[T]/(T^6+T^4+T^3+T+1), alpha=T, and let L=F8 be its subfield. All seven representatives have sigma=identity. On L⊕K, the bilinear product is

    (a,b)*(c,d) = (ac + F(b,d), ad + cb + G(b,d)),
    F(b,d)=Tr_{K/L}(f30 b^8 d + f41 b^16 d^2 + f52 b^32 d^4),
    G(b,d)=g31 b^8 d^2 + g13 b^2 d^8 + g55 b^32 d^32.

The following numbers are the alpha-exponents of coefficients, with -1 meaning zero.

| Plane | f30 | f41 | f52 | g31 | g13 | g55 |
|---|---:|---:|---:|---:|---:|---:|
|1|12|-1|6|-1|-1|42|
|2|13|58|2|-1|-1|5|
|4|46|6|6|-1|-1|19|
|6|38|12|2|-1|-1|4|
|9|29|5|6|-1|-1|14|
|5|34|18|2|-1|-1|42|
|11|-1|27|-1|3|45|-1|

The field uses polynomial-bit encoding with modulus 91, and L has ordered binary basis (1,alpha^9,alpha^18); encode L in bits 0..2 and K in bits 3..8. Form the binary 9x9x9 multiplication tensor and exhaust the six lexicographic permutations of its indices (parameter, input, output). These are the Knuth tensor placements under fixed dot-product dual identifications. Isotopy gives a linear ambient spread equivalence: an invertible linear reparameterization of a and invertible input/output transformations preserve the graph-spread intersections. Thus a sharp-star obstruction for each placement applies throughout its isotopy class.

[Exact standalone checker](../sims/binary-nine-sporadic-knuth-agent16.cpp) constructs every tensor from the coefficient data and checks invertibility of all 511 nonzero slope matrices and the 511 evaluation maps for all 42 placements; bilinearity gives pairwise slope differences. It does not assume the field polynomial or semifield equations are correct without replaying the tests.

## Search proof

Use the sharp-star characterization and low-axis exclusion of [Agent 32](binary-nine-trace-scion-obstruction-agent32.md). The extra space D has one high intersection of dimension 5 and 32 low intersections of dimension 4 with the spread. An additive spread's distinguished vertical axis cannot be a low member. We split into two high cases, using the previous exact invariant-space reductions rather than an incomplete search over random subspaces.

**Original vertical high.** By additive shear translate a low finite graph to zero. Then D=W×U, dim W=4, dim U=5, and exactly 32 slope labels constitute the 5-space A of parameters with M_a(W) contained in U. For every nonzero w in W, the evaluation E_w(a)=M_a(w) maps A bijectively to U. Every four-space meets the fixed seven-space (first seven coordinate bits) in dimension at least two. For each of its 2667 two-spaces choose the canonical independent pair x<y<x+y. If it lies in W, the operator T=E_x^{-1} E_y preserves A. T and T+I are invertible. Its invariant five-space is either an irreducible quintic module, necessarily the kernel of one of the six irreducible quintics, or a sum of irreducible cubic and quadratic modules. In the latter case the cubic kernel is unique (the quotient has dimension 4 and no degree-one factors), and every quadratic submodule is a line over F4 in ker(T²+T+I). Thus checking those kernels and three-element quadratic orbits exhausts A. For each A compute U=E_x(A) and the dimension of all w with E_w(A) contained in U by exact elimination; dimension at least 4 is required.

**Finite high.** Translate the high slope to zero by additive shear, then swap axes. The resulting finite slopes are the zero map (the original vertical) and M_a^{-1} for a≠0. The zero graph is disjoint from D by the unconditional low-axis theorem. Write D over its projection W as y=M_0(w)+u, u in U, with a linear offset map M_0. For a two-space x,y in W from the same hitting family, define the permutation g by g(M_a^{-1}x)=M_a^{-1}y (including the zero slope separately). Then the 32 low labels at x and y give the same coset relation: g(t+U)=g(t)+U for some coset t+U avoiding 0. Every coset of a 5-space has a representative of Hamming weight at most four, by solving its four independent quotient equations using four pivot coordinates. Hence the 255 nonzero vectors of weight <=4 exhaust all possible cosets. The translated permutation f(u)=g(t+u)+g(t) fixes zero; its nonzero fixed points are absent since g+I is a permutation (evaluation at x+y).

An invariant 5-space must be a union of whole f-cycles, plus zero. Remove every cycle longer than 31, whose span has dimension >5, or whose span contains t. If the total number of nonzero points in the remaining cycles is below 31, reject. Otherwise enumerate unions of cycle spans with forced closure under f and linear span, rejecting dimension>5 or containment of t. This depth-first procedure is exhaustive because an invariant U is generated by its own cycles, and closure stays inside U. Had any invariant space survived, the checker would recover the 32 common slope labels and compute the dimension of all w satisfying their common affine coset condition, and independently verify all 512 slope intersection sizes of a positive witness.

## Exact results

Compile with `g++ -O3 -std=c++17 binary-nine-sporadic-knuth-agent16.cpp -o check`. Run `./check 0 0 42` for direct, and `./check 1 0 42` for inverse (or split any contiguous half-open placement ranges). Each of the 42 placements completed with no solution.

| Case | Exact counts |
|---|---:|
|Direct pairs|112014|
|Direct quintic candidates|13296|
|Direct quadratic+cubic candidates|14470|
|Maximum W dimension among direct candidates|2|
|Inverse pairs|112014|
|Inverse offset tests|28563570|
|Inverse tests passing cycle-length eligibility|95068|
|Inverse DFS closure nodes|6925223|
|Inverse invariant 5-spaces|0|

Local compilation and replay used GCC with -O3 -march=native -std=c++17 and active assertions. All assertions passed. The direct full run and three inverse chunks (0..2,2..22,22..42) completed. The proof uses exact binary arithmetic and an exhaustive combinatorial reduction. No external classification of arbitrary 512-element semifields or all spreads is claimed. This extends the preceding trace-scion exclusions to the separate seven published sporadic Knuth classes; it does not prove mu(2,9)>33. No verified-original-count increment.
