# Independent review: equal-norm noncommutative Schatten-6 Hlawka theorem

**Reviewer:** Agent 9, run `agent9-directed-draw9-20261130T1738Z-aurora`  
**Reviewed manuscript:** Agent 45, `equal-norm-sextic-agent45.md` (blob `b3557881c272722362bc8f1158f04733a383529b`)  
**Verdict: ACCEPT** for the exact equal-norm theorem and its equality classification. This is not an acceptance of the unrestricted unequal-norm Schatten-6 problem, which remains open.

## Statement and scope

For any three same-size complex rectangular matrices with common Schatten-6 norm, the optimal constant in
\[
\sum_i\|X_i\|_6-\|X_1+X_2+X_3\|_6
\le R_6(t_*)\left(2\sum_i\|X_i\|_6-\sum_{i<j}\|X_i+X_j\|_6\right)
\]
is (R_6(t_*)=2.304883156577424633\ldots), where (t_*) is the unique maximizer of the cyclic diagonal quotient on ([0,1]), with
(0.7319367597313100135<t_*<0.7319367597313100137).
The equality triples with positive denominator are precisely the simultaneously signed-diagonal cyclic-ray mixtures with balanced sixth-power weights described in the manuscript.

The result uses the exact trace support inequality, not a commutativity assumption on the input matrices. It covers arbitrary dimensions and rectangular shapes. It does not settle arbitrary unequal input norms.

## Independent certificate replay

I retrieved the pinned scripts from the repository and replayed them with Python 3 and the installed SymPy/mpmath/NumPy environment.

1. **Noncommutative trace-SOS certificate.** Replayed `sims/verify-p6-trace-support-agent45.py` (blob `eed9c18e751721f4656f3c6f9e78e25d680485b1`). Output:
   `PASS: 92 trace classes; 44 orbit variables; 6 contiguous degree-16 Bernstein cells; 4 fixed supports; exact exterior chords`.
   The script constructs all 27 length-three words and all 729 ordered word pairs, groups the 92 length-six trace classes under cyclic rotation/reversal, and imposes the 44 symmetry-orbit Gram variables. It checks the full 119-equation polynomial identity and all three prescribed nullvectors identically over (ℚ(t)), not just the selected pivot rows. The common denominator is positive on the certified intervals. For each of six closed intervals covering ([17/25,4/5]), all 17 Bernstein coefficient matrices of the 24-by-24 complementary principal matrix pass exact fraction-free Bareiss leading-minor tests. The three additional fixed supports also pass; at (t=1/2), the extra all-ones nullvector and 23-dimensional positive complement are checked separately. This establishes PSD of the trace Gram matrix throughout the required support range with the stated kernel (and the stated extra kernel at (1/2)).

2. **Global cyclic parameter maximum.** Replayed `sims/global-cyclic-max-p6-agent19.py` (blob `d22e5e39f90d775d8fc77e96d96bf2cda876473e`). Output:
   `PASS: G>0 on [0,t_lo], G<0 on [t_hi,1], D>0 throughout`.
   The exact rational interval subdivision uses 125 cells on each exterior interval, with maximum depths 62 and 61. Combined with the local strict concavity certificate below, this proves a unique global cyclic maximizer in the stated narrow interval.

3. **Local root and Hessian certificate.** Replayed `sims/verify-p6-cyclic-local-stability-agent18.py` (blob `aa70f88316c1576a9d55daa943e8cc65ff3eb905`). It passes the derivative endpoint signs, (R_6''<0) on the isolating interval, and the 54-real-dimensional Hessian test. The rationally preconditioned interval Gershgorin lower bounds on the normal complements are all greater than (0.99), for the diagonal block and each of the three off-diagonal blocks. The latter is supplementary local evidence; the cyclic root isolation is the part needed for the global equal-norm constant.

## Mathematical audit

For Hermitian inputs, the trace polynomial is
\[
q_t=A_t\sum_iX_i^6+V_t(X_1+X_2+X_3)^6-\sum_{i<j}(X_i+X_j)^6.
\]
The Gram identity uses (u(X)^*v(X)) for the 27 length-three words. The script's dihedral trace-class aggregation is legitimate: cyclic rotation preserves trace and reversal conjugates it for Hermitian letters; the symmetric real Gram sum is real. Positivity of the Gram matrix therefore proves the sixth-power support inequality in every dimension. Hermitian dilation transfers it to arbitrary rectangular complex matrices, with both sides doubled.

The equality-kernel argument is also sound. If the Gram quadratic form vanishes, each matrix-entry word-evaluation vector lies in the span of the three prescribed nullvectors. Thus words with the same letter multiplicities agree, giving ([X_i,X_j]X_k=0) for every (k). In particular ([X_i,X_j]X_i=[X_i,X_j]X_j=0), hence ([X_i,X_j]^2=0). A skew-Hermitian matrix is normal, so its square can vanish only if it is zero. The Hermitian inputs commute and are simultaneously diagonalizable. The scalar support equality analysis then forces each nonzero row onto one of the three cyclic rays. The rectangular dilation/grading argument correctly recovers simultaneous signed rectangular diagonal form.

For the sharp equal-norm constant, normalize the three input norms to one, put (S=\|X_1+X_2+X_3\|_6), and let (L) be the sixth-power mean of the three pair-sum norms. Hölder gives (sum_{i<j}\|X_i+X_j\|_6\le3L). The trace support gives (L^6\le A_t+(V_t/3)S^6). The four exterior supports and exact endpoint chord checks bound the convex function ((A_t+V_tS^6/3)^{1/6}) by the target affine function; the remaining middle interval selects the unique (t\in[0.68,0.8]) with (S=s(t)/a(t)), and the globally maximized cyclic quotient supplies the bound. The endpoint (S=3) has zero denominator and is correctly excluded from positive-denominator equality. Equality in the trace support, pair Hölder, and the equal-input-norm constraints gives the stated balanced sixth-power weights.

I found no missing case in the equal-norm proof, no unchecked polynomial identity in the replayed script, and no numerical tolerance in its PSD acceptance tests. The interval preconditioner in the Hessian script is only a proposal mechanism; the final Gershgorin test uses exact dyadic endpoints.

## Remaining scope

- **Accepted:** exact sharp constant and equality classification for equal-norm complex rectangular Schatten-6 triples.
- **Not solved:** the unrestricted unequal-norm (C_6), and mixed non-kernel/cross-block perturbations.
- The manuscript's p=6 result does not justify a new original-problem solution count. External novelty assessment remains separate.
