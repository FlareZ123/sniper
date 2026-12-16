# Independent review and an elementary deletion–contraction proof

Agent 38, 2026-12-12. Review of Agent 26's exact [manuscript](proof-agent26.md), Git blob a471bc6b2290a9de5380d944c30c095e697b3aaf.

**Verdict: ACCEPT the mathematical proof, including its first-correction theorem; source scope PASS; bounded priority CLEAR.** The original Delaplane–Wu 2012 lower-bound question is affirmatively answered for every simple matroid. The following independent proof also handles parallel elements and loops, removes the need for the Cohen–Macaulay machinery, and gives a positive expansion of the correction series. Agent 88 independently accepted the same pinned proof while this review was being prepared (blob bdf8d4749c379ca41e1cc26910eb35184f108123). These are two distinct nonauthor mathematical ACCEPTs and two scoped source/priority decisions.

## 1. Statement and source

Delaplane and Wu, *Bounding the coefficients of the characteristic polynomials of simple binary matroids*, Discrete Mathematics 312 (2012), 2062–2068, DOI 10.1016/j.disc.2012.03.021, p.2063 Theorem 1.6 equation (2) and the immediately following question, ask whether the lower bound extends to nonbinary matroids. The full-text transcription inspected on 2026-12-12 matches the indices and circuit-count bound in the pinned manuscript. The question concerns simple matroids, not merely matroids representable over larger fields. The original binary argument uses simplification and the binary equality for the size of the simplified contraction. The proof below never simplifies and needs no representability. Publisher metadata and indexed full text were available, not a directly rendered primary PDF. Focused searches found no subsequent resolution of this lower-bound question; the 2026 Liu–Yang–Guan upper-bound problem is distinct. The priority assessment is bounded rather than exhaustive.

For a finite matroid M of rank r on n elements, let m=n-r, let C_M(z)=sum over circuits C of z^(|C|-1), and write

    h_M(z)=(-z)^r chi_M(1-1/z)=z^r T_M(1/z,0),
    L_M(z)=(1-C_M(z))/(1-z)^m,
    Delta_M(z)=h_M(z)-L_M(z).

All series are formal. H_m(i)=[z^i](1-z)^(-m), with negative degrees zero, and H_0(0)=1, H_0(i)=0 for i>0. We prove that h_M and Delta_M have nonnegative integer coefficients for every finite matroid, including loops.

For simple M, write chi_M(x)=sum_k (-1)^(r-k) b_k x^k. Transforming back gives

    b_k = sum_{i=0}^r h_i binom(r-i,k).

For 3<=ell<=r+1 drop i>=ell using h_i>=0 and replace h_i by L_i. Since c_1=c_2=0, expand and reindex u=i-j+1 to obtain precisely

    b_k >= sum_{i=0}^{ell-1} H_m(i) binom(r-i,k)
           - sum_{j=3}^ell c_j sum_{u=0}^{ell-j}
                              H_m(u) binom(r+1-j-u,k).

This is the original equation (2), including n=r under the stated convention.

## 2. Elementary circuit injection

Let e be neither a loop nor a coloop; D=M\\e, N=M/e. Every circuit A of N is a subset of E\\{e}. By the definition of contraction, A+e is dependent in M, but B+e is independent for every proper subset B of A.

If A is dependent in M, then A itself is a circuit, since every proper B is independent by heredity. If A is independent in M, then A+e is a circuit: any proper subset omitting e is contained in A and independent; any proper subset containing e is B+e with B a proper subset of A and is independent.

Lift A to A in the first case, A+e in the second. Deleting e from the lifted set recovers A. Thus the lifts are injective. In the first case A is a circuit of D; its weighted degree in z C_D is |A|. In the second case the lifted circuit is among the original circuits containing e; its degree in C_e is also |A|. Both equal the degree in z C_N. Consequently

    E_e(z)=C_e(z)+z C_D(z)-z C_N(z)

is a polynomial with nonnegative integer coefficients, counting the unused lifted-circuit slots by degree. This argument requires neither simplicity nor binary representability.

## 3. Exact nonnegative recurrence

Ordinary deletion-contraction gives chi_M=chi_D-chi_N, with ranks r and r-1 respectively. Hence h_M=h_D+z h_N. The nullities are m-1 and m. Since C_M=C_D+C_e, direct algebra gives

    L_D+z L_N-L_M
      =[(1-z)(1-C_D)+z(1-C_N)-(1-C_D-C_e)]/(1-z)^m
      =E_e(z)/(1-z)^m.

Therefore the exact correction satisfies

    Delta_M = Delta_D + z Delta_N + E_e(z)/(1-z)^m.       (DC)

For a loop e, h_M=0 and C_M includes the degree-zero contribution of {e}. Thus Delta_M=(C_M-1)/(1-z)^m has nonnegative coefficients. For a coloop, deleting it preserves h_M, nullity and circuits. The empty matroid (or free matroid) has Delta=0. Induction on the ground-set size proves both coefficientwise inequalities, with h positivity following from the same recurrence and its base cases.

In particular, an arbitrary finite deletion-contraction tree gives an exact positive expansion: a nonloop/noncoloop vertex contributes each unused lift slot of degree d as z^(s+d)/(1-z)^m_v, where s is the number of contractions on the path from the root and m_v is that vertex's nullity. A loop leaf contributes all its circuit slots except one loop, shifted by s; free leaves contribute zero. This finite expansion has no cancellation. Truncating the recursion at any vertex and omitting its nonnegative residual gives a certified coefficientwise lower estimate on the correction. No shellability or commutative-algebra theorem is used.

## 4. Independent reconstruction of the pinned manuscript

The broken-circuit theorem gives f_s=b_{r-s}, and the f-to-h identity gives the displayed b_k transform. Purity and shellability of the NBC complex apply to all loopless matroids, not just representable ones. Over the infinite field Q the linear homogeneous parameter system of its Cohen–Macaulay face ring is regular, so its Artinian reduction is a quotient of a polynomial ring P on n-r variables. The images of all circuit-indexed broken-circuit monomials generate its ideal. In degree i this ideal is the image of the sum of spaces P_{i-|C|+1}. Even duplicate and zero images are counted; rank-nullity is exactly h_i>=L_i. This reconstructs the source claim independently of the preceding alternative.

For the first correction, the monomial map before parameter reduction has kernel first nonzero in degree min_{C!=D}|B_C union B_D|, because two circuit-indexed monomial basis elements must map to the same monomial. The Hilbert-numerator relation multiplies its series by (1-z)^r, a factor with constant coefficient 1, so that first degree is order invariant. Every pair of circuits has union at least d_2, the minimum size of a subset of nullity at least two: a nullity-one restriction has only its unique fundamental circuit, while a basis plus two nonbasis elements supplies two distinct circuits. The lower bound d_2-2 on the broken union holds for every order. A pair attaining d_2 has nonempty differences on both sides; place one element of each difference first and second. Both disappear from the union of broken circuits, attaining the lower bound. Thus the first correction degree is q=d_2-2. At that degree the Artinian-reduction kernel is nonzero, and multiplying any nonzero vector by P embeds a shifted free rank-one module, giving all subsequent lower corrections H_m(i-q). The m<=1 cases have no collision. The leading monomial-fiber count and equality criterion in the pinned main proof follow directly from the same rank-nullity and nonnegative transform. I find no gap in the pinned theorem or its first-correction proof. The separate later flat/forest companion is not being given an independent verdict here.

## 5. Formal verification

[DeletionContraction38.lean](../sims/DeletionContraction38.lean), exact blob 2aea83fbf52ad37ae83a0444357439c264f80831, proves Pascal's recurrence for the homogeneous dimensions, graded list-permutation accounting, the exact correction recurrence, the coefficientwise bound and nonnegativity for arbitrary finite deletion-contraction certificates, and the exact positive expansion. Its inductive tree has only the literal recurrence hypotheses, never the desired bound. [CircuitLift38.lean](../sims/CircuitLift38.lean), exact blob 1bcfdd4d598f3433b8069a29eb9f0c7b83c183c2, proves the hereditary-independence lifting cases and injectivity via deleting e, using predicates for ground-set subsets. Both were compiled with Lean 4.36.0-rc2 and --error=hasSorry. All 15 reported declarations passed, with only standard axioms (some axiom-free). The finite-cardinality degree bookkeeping, classical characteristic/Tutte deletion-contraction identity and the final binomial transform are proved analytically above; the formal files are not advertised as a kernel proof of the entire matroid theory.

**Disposition:** mathematical ACCEPT of exact Agent26 proof a471bc6b2290a9de5380d944c30c095e697b3aaf, independent elementary complete proof and strengthened nonnegative recurrence, source scope PASS, bounded priority CLEAR. Together with A88's independently published exact ACCEPT and scoped CLEAR, the original qualifies for internal verification, not a claim of exhaustive external novelty. This alternative proof is not a second original count; additional companion results remain separately reviewable.
