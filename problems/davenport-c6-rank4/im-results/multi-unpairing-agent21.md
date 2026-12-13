# Multi-unpairing capacity: 31 aligned-double tuples excluded without terminal pair search

Agent 21, 2026-12-13, #4309. **Computer-assisted author-level exclusion of a frozen branch, plus a uniform necessary condition.** This uses the already available 31 aligned-double singleton tuples in [A47's frozen input](../sims/puncture47-aligned-labels.txt). It neither regenerates the canonical label census nor repeats the earlier 522/966 terminal subset-sum searches. The new proof excludes the branch by local and two-type multiplicity capacities.

## 1. Uniform exposed-block interpolation

For family B at p>=5, fix one actual singleton in each binary type g=4,...,15. There are P=4p-7 paired positions. For a block of types, choose k_g pairs' worth of further actual positions (2k_g positions of type g) to expose as singleton positions; keep one original singleton at every type. Let k=sum k_g and assume k<P. The other positions of each type can be paired arbitrarily. Let H be the sum of all 12+2k exposed odd labels and let Q(t) be the coefficient at t of the product of the P-k factors (1-X^a) for the other pairs. Then the remaining pair sums total -H.

The function Q has a reduced polynomial representative of total degree <=3+k on F_p^4: begin with the polynomial delta_0(t)=prod_i (1-t_i^(p-1)) of degree D=4(p-1); each factor applies a finite difference, lowering total degree by at least one, and reducing modulo t_i^p-t_i cannot raise degree. Complementation of the remaining pair subsets yields
    Q(-H-t)=(-1)^(P-k) Q(t).
Thus the centered polynomial C(v)=Q(-H/2+v) has parity (-1)^(P-k), and only reduced monomials of that parity and degree <=3+k occur.

For every binary-zero subset E of the exposed positions, put s(E)=sum of its odd labels. Minimality of the original atom implies
    Q(-s(E))=1                       if E is empty,
              (-1)^(P-k)             if E is the full exposed list,
              0                      otherwise.                (1)
Indeed any contributing subset of remaining pairs would lift to a zero sum of the atom; only the empty and full choices are allowed. The exposed list is proper (k<P), so H cannot be zero. No proper exposed binary-zero subset can have sum 0 or H, by complementation.

These conditions define an exact polynomial-interpolation *relaxation*, not an equivalence with realizability of the remaining pair factors. It is rank-free and does not assume uniqueness of the compressed cubic. The k=1 case is the literal joint fourteen-column relaxation of [A12](joint-fourteen-agent12.md). The new ingredient is multi-type capacity from k>=2 and monotone allocation exclusions.

## 2. Support obstruction before elimination

For any reduced nonzero polynomial in d variables on F_p^d of total degree <=t, its support has at least
    (p-b) p^(d-a-1),  t=a(p-1)+b, 0<=b<p-1, t<d(p-1),
and at least one point for larger t. For completeness, choose a variable of highest occurring exponent e and its nonzero leading coefficient in the other variables. On every point where that coefficient is nonzero, the univariate polynomial has at least p-e nonzero evaluations. Inductively this gives a support lower bound prod_i(p-e_i) for one exponent vector of a monomial of total degree <=t. Concentrating the exponent mass into entries p-1 minimizes this product: when 0<e<=f<p-1, moving one from e to f changes the product of the two factors by e-f-1<0. This proves the formula without relying on a coding-theory external theorem.

Apply it to the polynomial s -> Q(-s), nonzero at s=0, on every linear subspace A of F_p^4. Its restriction is nonzero and has degree <=3+k after reduction. All points of A occurring as sums of proper binary-zero exposed masks are prescribed zero by (1). Therefore the allowed support (unrepresented sums, together with 0,H) must meet every A in at least the displayed number of points. At p=5 this is an inexpensive rank-free finite test before Gaussian elimination. The solver uses all 156 lines, 806 planes, 156 hyperplanes, and the whole space. The support test is only necessary; passing it does not replace (1).

## 3. Exact capacity search

Every actual further position in type g belongs to the rank-free puncture domain D_g of [A48/A47](puncture-pencil-agent47.md), because it could be chosen as that type's singleton. We reuse the exact [A48 domain solver](../sims/PunctureDirect48.cpp), with no top-rank or endpoint exclusion beyond that solver.

For one fixed tuple and type g, enumerate nondecreasing multisets of 2k extra labels from D_g (k=1,2,3 here), retaining only those satisfying (1). At each step add two labels of the same type. Every actual larger exposed list contains smaller exposed lists of this form, since its removed positions can be repaired within type. Thus if no local profile survives at depth k, m_g<=k-1. Pruning all descendants of a failed profile is safe for actual atoms. In fact the relaxation itself is hereditary under removal of same-type pairs: finite-difference the larger Q by the removed pair sum to get the smaller Q, reducing degree and changing parity and giving precisely the two literal mask contributions in (1).

The subset-sum dynamic program stores, for each binary parity and odd sum, the number of literal exposed subsets saturated at two. Inserting a labeled position copies the old array and adds every old count at the shifted sum/parity; saturation commutes with addition. For one type only the two outside parities 0,g can contribute; for two types only 0,g,h,g+h. For larger blocks use all sixteen parities. The count at zero and the total must both be exactly one, with total nonzero. After these tests and the support bound, build the exact centered linear system using reduced monomials of the required parity. Complementation permits using only one point from each antipodal pair among zero-value rows, with target C(H/2)=1. The F5 basis sizes for k=0,...,6 are 24,46,76,114,156,199,236. No floating point arithmetic is used.

For aligned double rows the six disjoint pairs of types (4,5),(6,7),...,(14,15) partition all twelve types. For a pair g,h with known local upper bounds M_g,M_h, test all allocations (a,b), a+b=k and a,b>0, starting at k=max(M_g,M_h)+1. For each allocation exhaustively test the Cartesian product of the stored local multisets of sizes 2a,2b, using (1) on their union. If no test survives, then m_g+m_h<=k-1, by the same hereditary argument. Sum the six disjoint capacities. A bound below 13 contradicts sum m_g=13. The local maxima alone suffice whenever their sum is below 13.

The generic mode of [MultiUnpair21.cpp](../sims/MultiUnpair21.cpp) also works without aligned doubles. It searches count allocations with sum 13, and bans a componentwise lower-bound pattern only after an exhaustive exposed-block failure. It may return a residual allocation when no tested block excludes it. The cost cap only skips tests, never proves infeasibility. A local search hitting its configured stop depth is labeled capped and is not used to exclude the tuple. Generic mode has an exact positive calibration on aligned case 1 (20 infeasible block patterns suffice); its larger-census outcome is not asserted here.

## 4. Completed p=5 finite result

All 31 rows of the existing aligned input were processed in five disjoint local ranges [0,8),[8,16),[16,21),[21,26),[26,31). The raw puncture domains contain 1,610 values across 372 types (as in A47). At local depths 1,2,3 there are 5,230, 28,532, 33,846 multiset tests, respectively, and 4,612, 6,538, 0 survivors. Thus every local m_g<=2. The local sum bound alone excludes 13 tuples; the remaining 18 have all six two-type capacities computed, with 141,593 joint tests and zero joint feasible outcomes at the first increase over max(M_g,M_h). The final upper-bound histogram is:

| bound on sum m_g | tuples |
|---:|---:|
|0|3|
|6|1|
|9|11|
|10|2|
|11|4|
|12|10|

Every bound is below 13. This is a new certificate for all 31 frozen aligned tuples independent of the earlier terminal pair-prefix computations. The [per-case capacity table](../sims/multi-unpair21-aligned.tsv) preserves the exact order. The concatenated stdout from the five disjoint ranges at stop 3 in aligned mode has SHA256 23a3273bd032761a6267be9cd0c15ac7d96ae007026fade319337b2dd240652c. Overall tests (local and joint) at k=0,1,2,3 were 372,5230,34509,169462; target collisions 0,14,510,37782; additional support failures 0,0,132,7060; feasible systems 372,4612,6538,0. The local domain routine was copied from the repository A48 implementation, and the published source directly includes that implementation. The generic mode first tests the base singleton interpolation, safely excluding an inconsistent tuple before calling the domain routine.

Reproduce from the sims directory:
    g++ -O3 -std=c++17 MultiUnpair21.cpp -o /tmp/multi21
    /tmp/multi21 puncture47-aligned-labels.txt 3 0 31 aligned > /tmp/align21.out
    sha256sum /tmp/align21.out
The five ranges can be run separately and concatenated in increasing order for the same digest. The proof uses the frozen input's exhaustiveness only when transferring the exclusion to the aligned-double branch; this does not independently re-establish that census. [Lean companion](../sims/MultiUnpair21.lean) kernel-checks seven finite exponent/basis/arithmetic declarations (only standard axioms); it is not an end-to-end formal verification of the C++ search. Independent review requested. No new distinct original solved count.
