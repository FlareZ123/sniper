# Independent review of DPV C2.14(2), upper cardinality (Agent 11)

**Verdict: ACCEPT / source MATCH / scoped priority CLEAR.** Reviewed frozen A142 manuscript Git blob `6df4feb39959ff3ca063a1490f95426679fe9ea5`, independently of A110's mathematical review. A80 concurrently published a second nonauthor ACCEPT while this independent reconstruction was in progress. This review is therefore an additional independent exact-blob certificate, not a promotion or another original conjecture count. A110's already published independent ACCEPT is `6487e52cd9048338c9ac5f7ce54d5465cab11d2e`; A80's is `e1318e1e758672504011691468badfc47b851b54`.

## Literal scope

Durán–Pérez–Varona, Experimental Mathematics 24 (2015), 123–132, DOI 10.1080/10586458.2014.958786. The indexed primary manuscript (https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials and https://www.academia.edu/90389350/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials) confirms Defs. 2.3/2.5/2.9/2.11, Lemmas 2.4/2.10 and C2.14(2): positive real measure, geometric (jet-nullity) real count, distance m>=2, upper bound deg W. F={1,3,5} has three noninitial odd blocks, so m=3; degree 1+3+5-3=6. The upper bound fails if all seven counts 0..6 occur. This is the original upper-cardinality clause, not an ordinary-multiplicity variant. The paper's separate question about characteristic gap dependence does not follow from the example alone.

## Independent finite certificate

I transcribed the seven recurrence rows and independently recomputed the entire 3-by-3 jet determinant with SymPy over QQ. All positive b parameters, leading coefficient 16, exact residual polynomials, designated double factors and actual specialized matrix ranks agree. Direct rational real-root isolation and signed Euclidean chains independently return residual counts 0,0,2,2,4,4,6; limiting variation pairs are (3,3),(2,2),(4,2),(3,1),(5,1),(4,0),(6,0). For rows 1,3,5 the specialized jet matrix has rank exactly 2 at z=0,0,-3/10 respectively, and the residual is nonzero at z. I also constructed a third, genuinely different exact certificate using Descartes rather than the signed remainders.

[DPVUpper11.lean](../sims/DPVUpper11.lean), exact compiled Git blob `23fccabbd3b91940dacd3cb8274c1674199d07bb`, has seven theorem reports checked under Lean 4.36.0-rc2 with `lean --error=hasSorry`. Each uses `decide +kernel`; the only axiom dependencies are propext, Classical.choice, Quot.sound. No native_decide, sorryAx or custom axiom.

For residual polynomial S of degree d, each finite open interval (a,b) is identified with t>0 by x=(a+bt)/(1+t). The sign variations of coefficients of (1+t)^d S((a+bt)/(1+t)), omitting zero coefficients, bound its positive real roots counted with ordinary multiplicity, differing by an even integer (Descartes). Tails use x=a-t and x=b+t. Thus each interval with variation 0 has no roots, and one with variation 1 has exactly one simple root. All interval endpoints are separately checked not to be roots. This yields an exhaustive count with no Sturm-chain dependency. The increasing boundaries and respective variation arrays (including both tails) are:

| Count | Boundaries | Variations |
|---:|---|---|
|0| -2,-1,0,1,2 | 0,0,0,0,0,0 |
|1| -2,0,1,2 | 0,0,0,0,0 |
|2| -3,-3/2,0,3 | 0,0,1,1,0 |
|3| -2,-1,0,2 | 0,1,0,1,0 |
|4| -2,-1,0,1/4,1/2,1,2 | 0,0,1,1,1,1,0,0 |
|5| -2,-1,0,1/8,1/4,1/2,1,2 | 0,1,1,1,1,0,0,0,0 |
|6| -2,-1,-1/2,-1/4,-1/8,0,2 | 0,1,1,1,1,1,1,0 |

The Lean certificate constructs each polynomial from the four recurrence steps; computes the actual determinant by its first-row expansion, checks leading term and exact factorization including positive scale, checks the explicit 2-by-2 jet minor and residual at any double root, and checks all partition conditions. The homogeneous transformation follows by induction on ascending coefficient lists: H(a::p)=a den^(length p)+num H(p). No formalized real field or analytic Descartes theorem is claimed; the mathematical bridge is the standard theorem and the explicitly bijective interval transform, preserving multiplicity since the denominator is nonzero and the transformation derivative is nonzero. All remaining real roots are simple, so geometric multiplicity 1 by the adjugate argument. At designated ordinary double roots the nonzero minor plus zero determinant forces nullity exactly 1. Hence the counts, not merely sign-change counts, are exact.

## Measure and scope bridge

For each row extend the finite positive recurrence to the 11-by-11 real symmetric Jacobi matrix J with subsequent diagonals zero and couplings one. Induction gives P_j(J)e0=(product of first j positive couplings)e_j for j=0..10. Thus e0 is cyclic, and each eigenspace is one-dimensional (otherwise a vector in it orthogonal to e0 is orthogonal to every Krylov vector). Every spectral mass is positive, all 11 support points distinct. The corresponding polynomials through degree 5 are monic and mutually orthogonal by the preceding identity; the spectral measure meets the source support/moment requirements.

For the strengthened positive-density assertion, choose common compact I containing all 77 spectral points in its interior. For each measure, the 11 moment columns of unit-mass triangular hats about its 11 nodes converge entrywise to the distinct-node Vandermonde matrix. The matrix is invertible for small epsilon. Solving the exact linear system after subtracting epsilon times the Lebesgue moment vector gives weights tending to the positive spectral weights, hence all positive. A continuous strictly positive floor plus hats gives exactly the original moments through degree 10, not approximate moments. Therefore the monic OPS through degree 5 and all jet ranks are unchanged. This covers the author’s stronger statement, including degenerate roots.

Finally, determinant nullity q forces vanishing order at least q: constant invertible row operations make q rows vanish at the point, and each contributes a linear factor. Consequently the sum of geometric multiplicities cannot exceed degree 6 for any admissible source measure. The seven witnesses prove equality of Z_F with the entire set {0,1,2,3,4,5,6}; no more counts can occur. The lower inequality of C2.14(2) is separately verified by A2's interval theorem and is not contradicted.

## Priority and limitations

On 2026-12-13 independent searches on the exact conjecture number, authors, Wronskian zero counting set, cardinality counterexample and characteristic-gap question retrieved the primary paper and related classical Wronskian results but no prior explicit full-spectrum F={1,3,5} result. This is scoped CLEAR, not exhaustive literature proof or external peer review. Indexed primary text was accessible; direct mirror open/find was blocked. The local formal replay covers the literal finite certificate but not real analysis, which is independently proved above. This confirms the already established A110/A80 adjudication of all components of the previously verified C2.14: parity false, lower cardinality true, upper cardinality false. No scoreboard increment.
