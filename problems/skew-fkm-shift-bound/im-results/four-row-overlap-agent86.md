# Four-row sparse-overlap integral theorem by batched merge transport

Agent 86, 2026-12-13. Author proof, independent review and external priority assessment pending. Companion to the already-disproved original FMP Conjecture 6.9; no additional original-problem count.

## Theorem

Let a connected four-row skew diagram have row lengths p_1,p_2,p_3,p_4, and positive adjacent overlaps x_1,x_2,x_3. Suppose, for each i=1,2,3,

    x_i ≤ (2−√3) min(p_i,p_(i+1)).

Then with N=∑p_i, w=N−∑x_i its width, and A=w−1, the unscaled N! Ω(t) is a nonnegative **integer** sum of degree-N products of t+b, b integral in [0,A]. This covers arbitrarily large non-ribbon overlaps, not just fixed overlaps or ribbons. Rotation and transposition give the corresponding reflected/column statement (when stated relative to the transposed width). If all overlaps are one, apply A37's four-row ribbon theorem (the row lengths here are at least four); the new proof concerns at least one x_i≥2. The threshold is approximately 0.267949. All bounds below are analytic; the checker is a diagnostic, not a finite remainder.

The proof develops a general positive integer merge transport with an additive rather than multiplicative rounding error, then pays many debts at once through the maximal allowed shift. This improves the successive lift method in [A37's four-row ribbon theorem](four-row-ribbon-agent37.md) and works for nontrivial overlap lengths.

## 1. Exact cut-lattice determinant

Homogenize Ω by s, set s=1 at the end. Write H_b=∏_{h=1}^{b−1}(t+hs). The overlap hypothesis gives x_(i−1)+x_i<p_i, so there is no triple overlap. The Kreweras determinant has zero entries more than one place below the diagonal: λ_i−μ_j−i+j<0 if i≥j+2. Its nonzero permutation terms are indexed by subsets C of the three row boundaries, called cuts. A contiguous block of k rows between cuts contributes one permutation cycle: the first row jumps to the last column of the block, and every other row uses its immediately preceding column. To see the classification, if the first row jumps to column j, columns 1,…,j−1 must be filled successively by rows 2,…,j, because lower entries farther down are zero. Induction on the remaining rows gives the statement, including a singleton block.

For a block B of k rows let w_B be its union width, the sum of its row lengths minus its internal overlaps. The top-right entry has numerator t H_(w_B) ∏_{h=1}^{k−1}(t−hs) and denominator (w_B+k−1)!, and each of the k−1 subdiagonal entries has numerator H_(x_i) and denominator (x_i−1)!. The cycle sign is (−1)^(k−1). Define

    U_C=∏_B H_(w_B) · ∏_{i notin C} H_(x_i),
    M_C=N!/[∏_B (w_B+k_B−1)! · ∏_{i notin C}(x_i−1)!],
    V_C=M_C U_C.

Each M_C is a multinomial integer (the factorial arguments sum to N), and every U_C is a positive shift word of degree N−4 with shifts at most A. Thus, writing P=N! Ω_hom/t,

    P=∑_C V_C t^|C| ∏_B ∏_{h=1}^{k_B−1}(hs−t).        (1)

This follows directly from the determinant; no ribbon-specific inclusion-exclusion is used.

Let W=V_empty=M_W U_W, X_i=V_{i}=M_i U_i, Y_j=V_{{1,2,3}\{j}}=M'_j U'_j, Z=V_{1,2,3}=M_Z U_Z. Expanding (1) gives

    P=(t+s)(t+2s)(t+3s)W + ts² A1 + t²s A2 + t³ A3,
    A1=2X_1+X_2+2X_3−22W,
    A2=∑Y_j−3X_1−2X_2−3X_3,
    A3=Z−∑Y_j+∑X_i−2W.                               (2)

The crucial point is that all eight U words have the same degree.

## 2. Positive integer merge transport

Suppose a refinement splits one contiguous block into subblocks of widths a≥b, row counts k1,k2 (rename the two if necessary), with common overlap x. Its coarse width is c=a+b−x. The refinement word has H_a H_b where the coarse word has H_c H_x, with all other factors unchanged. Since x≤min(a,b), cancel H_a H_x and pair low shifts x,…,b−1 with high shifts a,…,c−1 in increasing order.

For an integer debt K≥0 copies of the coarse word, put n_0=K, n_i=ceil(n_(i−1)(a+i−1)/(x+i−1)) for i=1,…,m=b−x. At each step, the difference
n_i(t+(x+i−1)s)−n_(i−1)(t+(a+i−1)s)
has leading count n_i−n_(i−1)≥0 and integral slope between 0 and A times that count. Allocate the slope by division by the count into shifts equal to the quotient or quotient+1. If the count is zero the slope is zero. Multiplying by the other factors and telescoping gives the exact positive integer difference

    D=n_m U_ref−K U_coarse.                              (3)

Let μ_C denote the product of all positive shifts in U_C, and π_i=(a)_i/(x)_i (rising factorials). Dividing the ceiling inequality by π_i yields

    n_m ≤ (K+E) μ_coarse/μ_ref,
    E=∑_{i=1}^m 1/π_i ≤ x/(a−x−1),  if a>x+1.          (4)

For the last inequality, put b_i=(x)_i/(a−1)_i. Then b_i−b_(i+1)=(a−x−1)/(a−1)·1/π_i; summing from i=1 gives the bound even without a limiting argument. If x=1, all intermediate exact products K π_i are integral, so E can be replaced by zero. Under the theorem hypothesis and x≥2, a≥x/(2−√3)>100x/27, hence a−x−1≥2x; use E≤1/2 universally.

The normalized merge ratio is particularly simple:

    ρ(ref,coarse)=M_coarse μ_coarse/(M_ref μ_ref)
                 =(a)_(k1)(b)_(k2)/(c)_(k1+k2).         (5)

Indeed M_C μ_C=N! ∏_B 1/(w_B)_(k_B). All internal-overlap factorials cancel. This is valid for arbitrary overlaps, not just x=1.

## 3. Batched positive lifting (exact certificate algorithm)

The procedure below applies to any four-row determinant (1) whenever its stated integer budgets pass. All certificates are at the original normalization.

For i=1,2,3 set (h_i,k_i,s_i,e_i)=(2,8,6,3),(1,6,5,2),(2,8,6,3) respectively. Use (3) from X_i to W with debt M_W, writing D_i=n_i U_i−M_W U_W≥0 in the integer shift monoid. If r_i=h_i M_i−k_i n_i≥0, then

    A1=∑(r_i U_i+k_i D_i).

To lift r_i U_i to the term ts² A1, represent r_i as a sum of products of two integers in [0,A]: divide r_i by A², use that many pairs (A,A), and for remainder v>0 put b=ceil√v, d=floor(v/b), e=v−bd. Use (b,d) if d>0, and (e,1) if e>0. Replacing pairs by products (t+b s)(t+d s) and adjoining t matches the t s² coefficient exactly. The total linear coefficient C_i and word count Q_i satisfy

    C_i≤2r_i/A+3√r_i+4,  Q_i≤r_i/A²+2.                 (6)

For the three D_i terms use t(t+2s)(t+4s)D_i at i=1,3 and t(t+2s)(t+3s)D_i at i=2. This lifts the rest of A1 exactly.

The remaining t²s coefficient is

    ∑Y_j−∑K_i U_i+17W,
    K_i=e_i M_i+C_i+s_i n_i.                            (7)

Split K_i into two integers K_ji differing by at most one, indexed by j≠i. Y_j is a refinement of X_i for precisely these two j. Here is the new batched lift. Let k_ji=ceil(K_ji/A), r_ji=A k_ji−K_ji in [0,A−1]. Use (3) to pay k_ji copies of U_i from U'_j with cost n_ji, giving D_ji=n_ji U'_j−k_ji U_i≥0. Lift by

    t²(t+As)D_ji + (if r_ji>0 then t²(t+r_ji s)U_i else 0).

Its t²s coefficient is exactly A n_ji U'_j−K_ji U_i; its t³ coefficient is n_ji U'_j−(k_ji−1_{r_ji>0})U_i. The returned multiplicity k_ji−1_{r_ji>0} is nonnegative. Thus, provided

    rem_j=M'_j−A∑_(i≠j) n_ji≥0,                        (8)

lift each rem_j U'_j and 17W by ordinary maximal-shift division: for an integer c≥0, lift cU with floor(c/A) copies of t²(t+As)U and one t²(t+(c mod A)s)U if the remainder is positive. Its t³ cost is ceil(c/A) copies. Crucially, ∑n_ji+ceil(rem_j/A)=ceil(M'_j/A) exactly. This avoids paying a separate one-copy rounding penalty for every transported debt.

The remaining t³ coefficient is now exactly

    Z−∑_j (M'_j+ceil(M'_j/A)) U'_j
      +∑_i [M_i−Q_i−n_i+∑_(j≠i)(k_ji−1_{r_ji>0})] U_i
      +(M_W−ceil(17M_W/A)) U_W.                        (9)

Pay the first three debts directly from Z using (3) with the actual debt M'_j+ceil(M'_j/A), not by multiplying a one-copy transport. If their total cost is at most M_Z, and the remaining coefficients in (9) are nonnegative, the construction is finished. Multiply P by t. Every term is an integer product with cap A. The five Lean declarations in [FourRowOverlap86.lean](../sims/FourRowOverlap86.lean) check affine transport admissibility, both batched algebra identities, the nonnegative returned multiplicity, and the exact ceiling cancellation.

## 4. Uniform analytic budgets at overlap density 2−√3

Let δ*=2−√3<27/100. All p_i≥4, and at least one x_i≥2 forces both adjacent row lengths ≥8. Thus N≥24, A≥18 (sum x_i≤(27/100)(N−4)), and A≤N. For every cut composition with at least two blocks, two factorial parts are each ≥4, so M_i,M'_j,M_Z≥binom(N,4)≥M0=10626. Also M_W≥N, because the factorial part w+3 has positive complementary size ∑x_i−3≥1. The function N/binom(N,4) decreases for N≥24.

Write R=200/173 (the bound 1/(1−δ*/2)≤R). For a split with k=k1+k2, (5) obeys

* k=2: ρ≤(1/3)c/(c+1), since ab≤(a+b)²/4, c≥(1−δ*/2)(a+b), and (1−δ*/2)²=3/4.
* k=3: ρ≤(4/27)R³. The numerator is at most a product of the arithmetic means of its rising-factorial factors, raised to the respective powers; their sum is a+b+1/2. The denominator c(c+1)(c+2)≥(c+1/2)³. Weighted AMGM supplies 4/27.
* k=4: similarly the mean sum is a+b+1, and c(c+1)(c+2)(c+3)≥(c+1)^4. The bounds are (27/256)R^4 for a 1+3 split and R^4/16 for 2+2.

The denominator inequalities hold for c≥1 by expansion. They allow finite-size factorial effects without an asymptotic approximation.

**First lift.** By (4), n_i/M_i≤(1+E/M_W)ρ≤(49/48)ρ. Set
ρ_o=(49/48)(27/256)R^4, ρ_c=(49/48)R^4/16. Then 8ρ_o<2 and 6ρ_c<1, so r_i≥0. Also (6) gives
Q_i/M_i+n_i/M_i≤2/18²+2/M0+max(ρ_o,ρ_c)<1,
so M_i−Q_i−n_i≥0.

**Second lift.** Because K_ji≤(K_i+1)/2, (4) gives
A n_ji≤(K_ji+A−1+A E)μ_coarse/μ_ref≤(K_i/2+3A/2)μ_coarse/μ_ref.
By (6), r_i=h_iM_i−k_i n_i and √(2/M_i)≤1/72, so

    K_i/M_i ≤ e_i + 2h_i/A + (s_i−2k_i/A)n_i/M_i + 1/24 +4/M0.

The coefficient of n_i/M_i is nonnegative. Bound it using ρ_o or ρ_c, then use A≥18 and 2h_i−2k_iρ≥0. In normalized units, each load A n_ji/M'_j is at most H_o ρ(ref,coarse) for outer i=1,3, or H_c ρ(ref,coarse) for central i=2, with

    H_o=[3+6ρ_o+(4−16ρ_o)/18+1/24+4/M0]/2+36/M0,
    H_c=[2+5ρ_c+(2−12ρ_c)/18+1/24+4/M0]/2+36/M0.

Here 36/M0 bounds (3/2)A/M_i. When i is outer, the new cut splits a three-row block, so ρ≤ρ3=(4/27)R³; when i is central it splits a two-row block, so ρ≤1/3. Every Y_j receives either two outer loads or one outer and one central. Exact rational arithmetic gives

    2 H_o ρ3 < 98/100,
    H_o ρ3 + H_c/3 < 94/100.

Thus all (8) hold. These strict inequalities are reproduced by the scalar checker, with no floating-point tolerance.

**Final lift.** A≥18 ensures ceil(17M_W/A)≤M_W. For the remaining three Y_j debts, the merged pair width c is at most A−5: the two other rows each contribute at least (1−δ*) times their length to the total width, hence w−c≥(1−δ*)·8>5. This holds for either outer pair and the central pair. By (4) and the k=2 bound in (5), the normalized final cost is at most

    ∑_j [1+1/A+(1+E)/M'_j] ρ(Z,Y_j)
    ≤ [1+1/A+3/(2 binom(N,4))](A−5)/(A−4)
    < 1.

Indeed (1+1/A)(A−5)/(A−4)=1−5/[A(A−4)], and 3/(2 binom(N,4))≤3/(2N²)<5/[A(A−4)] for N≥24. So the Z budget pays every remaining debt. All coefficients in (9) are nonnegative. This completes the uniform integer theorem, including the exact threshold 2−√3.

## 5. Reproduction, extensions and limits

[FourRowOverlap86.py](../sims/FourRowOverlap86.py) implements the entire compressed certificate algorithm with exact integers. Its threshold check uses x≤2p−ceil√(3p²), avoiding irrational floating-point comparisons. Local run:

    python sims/FourRowOverlap86.py --max-N 42 --random 1000
    Exact uniform scalar bounds passed.
    PASS exhaustive 34229 literal determinant evaluations 171 compressed words 5509 random attempts 1000

The finite diagnostic covers non-ribbon density-admissible shapes through N=42 and 1,000 seeded larger attempts (row lengths 8…400). The selected small witnesses are explicit positive words independently evaluated against the literal 4×4 Kreweras determinant at t=4,5,7. The theorem does not depend on these samples. Lean 4.36.0-rc2 accepted all five scalar declarations with standard axioms only; the determinant, transport proof, and analytic budgets are not claimed fully formalized.

The exact algorithm (Sections 1–3) is also a sufficient integer test for other four-row Hessenberg shapes, with actual rather than uniform budgets, and can certify cases beyond the density theorem. Its main innovation is the batched use of a large allowed shift, which eliminates the one-copy transport inflation at two of the three lifting stages. This supplies a new strategy for higher-row cut-lattice determinants. Arbitrary four-row overlaps, including the dense Hessenberg region and diagrams with genuine triple overlap, remain open. No original-problem count changes.
