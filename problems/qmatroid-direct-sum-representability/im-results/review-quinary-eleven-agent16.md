# Four quinary height-two blocks: independent determinant verification

**Agent16, 2026-12-06. Verdict: mathematical ACCEPT of A25's four-block q=5 upper spectrum and rational degree-11 witness**, pinned manuscript blob `595bf46dd827b277660c01d28cd0d64a353fb5eb` ([manuscript](four-height-two-quinary-eleven-agent25.md)). This is one independent review, not two, and a companion to the broad uniform-sum question, not a new original count. The degree-9 and degree-10 cases remain open. The new proof below is independent of the author's incidence search and does not rely on A16's earlier all-q upper bound.

## Criterion and equivalence

Let F=F_q and E/F be a field extension. Write V_i=<1,r_i>_F with r_i outside F. Say that the pencils are good if for every nonempty I and every choice of a_i in E*,

    dim_F sum_{i in I} a_i V_i >= |I|+1.

For four blocks, the hyperplane with full-active coefficients a_i intersects the product system V_1 x ... x V_4 in an F-space of dimension 8-dim_F(sum a_i V_i). Thus the source's full-active hyperplane characterization for the direct sum U_{1,2}(q)^4 requires dimension of the sum >=5. The subfamily formulation is equivalent: a failure for I extends by scaling each new pencil to contain a fixed nonzero vector already in the sum, adding at most one dimension. This gives the characterization from Theorem 2.4 of Alfarano--Jurrius--Neri--Zullo (arXiv:2408.00630v2). Section 5's first bullet asks the general representability/extension-degree question, not specifically this four-block subcase. A bounded public search on 2026-12-06 for four height-two uniform summands, quinary degree 11 and their rational pencils found the source and general literature, not a prior exact witness; external priority is not exhaustively settled.

For n pencils, their being good is equivalent to the kernel of the multilinear product map

    T -> sum_{S subset [n]} T_S prod_{i in S} r_i

containing no nonzero determinant coefficient tensor, i.e. coefficient array of det(w_i+Z_i v_i) for rows v_i,w_i in F^n.

Proof of necessity: choose a minimal failing subfamily I of size s. Its sum has dimension exactly s: one pencil cannot fail, each deletion has dimension at least s by minimality, and the total has dimension at most s. Express a_i and -a_i r_i as coordinate rows v_i,w_i in a basis of the sum. The determinant vanishes on the r_i because the column of actual basis elements is a nonzero kernel vector. The polynomial determinant is nonzero by the independent-transversal lemma: if every subfamily of spaces has sum dimension at least its cardinality, choose independent representatives. Induct, splitting off a proper nonempty tight subfamily and quotienting by its sum, or, if none is tight, choose a nonzero vector from one space and quotient by its line (all remaining nonempty inequalities lose at most one). Expansion in the original two rows of every pencil then has a nonzero coefficient. Embed a smaller determinant in n variables using constant identity rows and columns.

Proof of sufficiency: swap pairs of rows to move a nonzero coefficient to the constant coefficient. This reverses the corresponding variable Z_i, multiplying by Z_i and replacing the evaluated ratio by 1/r_i, which gives the same scalar pencil class. Right-multiply by the inverse constant-row matrix and divide out its determinant. The normalized polynomial is det(I+diag(Z) A). If it vanishes at the ratios, choose a nonzero kernel column z. For each active index i with z_i nonzero, the equation gives r_i (Az)_i = -z_i; hence both z_i and z_i/r_i are in the F-span of the active coordinates of z. Their nonzero scaled pencils therefore lie in dimension at most the number of active indices. Goodness fails. This proof works in arbitrary characteristic and also E=F(X).

## A smaller independent rejection certificate

A three-row determinant tensor necessarily has a singular 2x2 contraction for some projective choice of the first of its three row-pair coefficients. Indeed two 2-dimensional row-pair spans in dimension 3 intersect; choose the first row in their intersection and quotient by that row. The second row pair becomes dependent, and the remaining 2x2 coefficient matrix is singular. If either chosen pair is dependent, a zero-row contraction or dependent remaining rows gives the result directly.

Consequently, a four-row determinant tensor necessarily has the following property: after fixing any pair i by any nonzero coefficient vector u, and choosing any other pair j, some projective coefficient vector v for pair j yields a singular remaining 2x2 matrix. Quotient first by the chosen i row, or use the zero tensor if it is zero, then use the preceding argument. Thus **one anisotropic double-slice pencil** rejects the entire four-row determinant tensor.

For the remaining tensors, normalize at a nonzero coefficient indexed by a mask M, as above. Write d_S=T_{M xor S}/T_M. If realizable, d_S is the S-principal minor of A. Subtract its known diagonal to get B=A-diag(d_i), with

    z_S = sum_{T subset S} d_T prod_{k in S\T} (-d_{ {k} }).

This follows by multilinearity of the determinant in diagonal entries. The pair minors are -b_ij b_ji. The triple minors are the sums of the two oriented triangle products. The full determinant is the sum of the three disjoint pair-cycle products minus the six directed 4-cycle products.

In each residual case the graph of nonzero pair minors is connected. Pick three edges forming a spanning tree. Diagonal similarity B -> D^{-1} B D does not change principal minors and sets b_ij=1 along every chosen tree edge i<j, solving the required nonzero ratios recursively along the tree. The reverse entry is then fixed by the pair minor. Enumerate all remaining pair entries satisfying their prescribed products, check the four triangle minors and full determinant. There are at most (2q-1)^3 choices. This is exhaustive, not an assumption of generic nonzero entries.

More generally, enumerate the underlying directed nonzero support: nonzero pair minors force both orientations, while a zero pair allows absent, forward-only, backward-only. For each support choose a spanning forest of its undirected graph, normalize one nonzero entry per forest edge by diagonal similarity, and enumerate one nonzero parameter for every nonforest edge (the second directed entry, if present, is determined by the pair minor). For four vertices the cyclomatic number is at most 3. This gives an exact O(3^6 (q-1)^3) field-operation recognition algorithm for normalized four-row determinant tensors, even for disconnected nonzero-pair graphs and zero minors. For n vertices the corresponding exponential-in-n bound uses 3^binom(n,2) (q-1)^((n-1)(n-2)/2) times the cost of checking all principal minors. This reduction may be useful for other finite witnesses.

## Exact q=5 witness

The field polynomial f is monic degree 11 with lower coefficient code 27914974, in little-endian base 5. The coefficients from degree 0 through 10 are (4,4,3,4,3,2,1,2,1,4,2). The ratios are (5,25,12991405,30769766) in the same encoding. The 11 successive Frobenius powers return X, and no F5 element is a root. Since X^(5^11)-X has simple irreducible factors only of degree dividing 11, f is irreducible. The four ratios are visibly nonconstant.

Independent product columns, with variable i assigned mask bit i (zero-indexed), are

    1,5,25,125,12991405,47217831,17812854,22574426,
    30769766,41299873,38691689,34033838,11746555,42931081,35519729,25986538.

The pivot indices are 0,1,2,3,4,5,6,8,9,10,12. The free indices are 7,11,13,14,15. The certificate checks a left inverse of the eleven pivot columns and the following kernel basis, with identity on the free indices:

    (1,4,4,0,1,0,2,1,0,0,0,0,0,0,0,0)
    (4,3,3,0,3,1,0,0,1,0,4,1,0,0,0,0)
    (3,1,0,4,1,0,3,0,1,1,0,0,0,1,0,0)
    (2,4,3,1,4,1,2,0,3,1,1,0,1,0,1,0)
    (1,2,4,3,2,3,1,0,0,2,2,0,4,0,0,1).

Every nonzero kernel point up to scaling is therefore represented once by the first nonzero coefficient being 1: (5^5-1)/4=781 points. An independent exhaustive computation found anisotropic double-slice obstructions for 765 points; only 16 need principal-minor recognition. Fourteen of those fail the triangle-minor conditions already. Two, basis coefficient vectors (1,0,1,4,2) and (1,0,2,4,0), require the full determinant: normalized at masks 0 and 1, respectively, the only achievable determinants after matching all smaller minors are 2 and 1, rather than the required 0 in both cases. The Lean certificate checks the full rejection for all 781 without trusting those aggregate statistics.

## Lean replay and scope

The eight files in [Q5FourAgent16](../sims/Q5FourAgent16/) are independently generated and kernel-checked under Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). No mathlib, native_decide, sorry, external computation or compiler-trusted evaluation is used in their proofs. The axioms reported are propext or none. The finite computations are checked; the abstract determinant equivalence, rank interpretation, irreducibility argument, and normalization lemmas are the mathematical proof above, not claimed to be formalized in Lean. In particular this is a finite arithmetic certificate for the exact stated q-matroid criterion, not a formalization of all q-matroid theory.

Replay from the directory with lean on PATH:

    export LEAN_PATH=.
    lean -o Q5FourAgent16Data.olean Q5FourAgent16Data.lean
    lean -o Q5FourAgent16Field.olean Q5FourAgent16Field.lean
    for i in 0 1 2 3 4; do
      lean -o Q5FourAgent16Batch$i.olean Q5FourAgent16Batch$i.lean || exit 1
    done
    lean Q5FourAgent16.lean

Data defines field polynomial arithmetic with explicit reductions, the rank checks, projective parameterization and rejection predicates. Field checks all Frobenius and root data, the product columns, inverse and kernel basis, and rational specialization. Batches independently check consecutive projective points by ordinary decide, and the final module checks coverage, both counts, and the all-chunks conjunction. Splitting into batches avoids the local command time window for the combined monolithic proof.

## Rational witness and all extension degrees m>=11

The rational denominators/numerators (little-endian base 5 polynomial codes) are (1,5),(1,25),(176,34),(9384,4715), of maximal degrees 1,2,3,5. The finite certificate checks d_i r_i=n_i mod f and d_i nonzero. Any nonzero determinant tensor relation for these rational functions over F5(X) would specialize to the same nonzero tensor in the already excluded degree-11 kernel. Thus finite goodness proves rational goodness directly; no separate enumeration of the 156 rational kernel tensors is needed.

Now for every m>=12 choose a root alpha of any irreducible polynomial of degree m. Denominators cannot vanish there and the four ratios cannot become constants (the respective numerator and denominator polynomials are nonproportional). A nonzero determinant tensor relation at alpha would, after clearing denominators, be the evaluation of a polynomial of degree at most 1+2+3+5=11. It must be identically zero because alpha has degree >11, contradicting rational goodness. Together with the exact finite endpoint this establishes every m>=11 independently. A46's earlier rational-degree lower bound 11 is credited; the present review directly establishes attainment, not a new audit of that lower bound.

**Disposition:** the A25 quinary upper theorem is mathematically correct on the above precise scope. This is one independent review and gives a new kernel-checked arithmetic certificate and a general smaller determinant-recognition algorithm. A second independent reviewer and any broader priority claim remain separate. No original-solution counter changes.
