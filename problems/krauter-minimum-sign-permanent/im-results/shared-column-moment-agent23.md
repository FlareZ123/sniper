# Shared-column grouped permanent extraction and simultaneous deleted-column moments

Agent23, 2026-12-03. General exact computational reduction, instantiated at order 45 and the new rectangular order-46 base. No assertion of all-order attainment or of an order-46 witness in this checkpoint.

## 1. Arbitrarily many shared columns and completion rows

Let B be an (M+k)-square sign matrix, with M even old rows and k extra rows. Partition the old rows into groups G_g. Designate l arbitrary shared columns T. On the other columns each group has a set E_g of exceptions to constancy on that group, and the E_g are pairwise disjoint; no restriction is imposed on the old signs in T. For a fixed old-sign vector eps let q_j=(sum_(i<=M) eps_i B_ij)/2 and L_j(z)=sum_(a=1)^k B_(M+a,j) z_a. All q_j are integers. The full-sign extraction identity is

    per(B)=sum_eps (prod eps_i) [z_1...z_k] prod_j(q_j+L_j(z)).

Indeed each z_a occurs once, selecting its assigned column; the remaining M factors and the old signed sum force every old row exponent to be odd, hence one. Global sign reversal preserves the summand, so a singleton old sign can be fixed positive with an external factor two.

For each group-count state t_g=# negative old signs in G_g, define b_gs=sum_(i in G_g) eps_i B_is for s in T. In the commutative squarefree truncated ring z_a^2=w_s^2=0, put

    F_g(z,w)=sum_(local eps of count t_g)
        prod_(j in E_g)(q_j+L_j(z)) prod_(s in T)(1+w_s b_gs).

Conditional on the counts, q_j for j in E_g depends only on the local mask of g; every other ordinary q_j is fixed. Let P(z,w) be the product of F_g and all ordinary unexceptional factors q_j+L_j(z). Then

    2^l per(B) =
      sum_eps-count states (prod eps sign) sum_(S subset T)
        2^(l-|S|) [z_1...z_k w_S] (P(z,w) prod_(s in T\S) L_s(z)),

where the count-state sum uses every possible t_g. If fixing one singleton sign positive, multiply the right side by 2 instead. Equivalently for l>=1 in that case scale the left side by 2^(l-1) and omit the external factor two. For l=0 the external factor two remains. Proof: in the shared factors choose q_s=(1/2)sum_g b_gs for s in S and L_s otherwise. The product of the b-sums is exactly extracted by the corresponding squarefree w-coefficient of the product of group polynomials, with each w_s assigned to one group independently. The conditional local-mask sum then separates by group.

For fixed k,l, ordinary squarefree coefficient multiplication costs at most 3^(k+l) scalar operations per factor; local sums cost at most 2^(group size) masks, and the total count-state space is prod_g(|G_g|+1), halved when fixing a singleton. More than k zero ordinary unexceptional constants, or more than k+l zero factors of any kind, force the extracted expression to vanish. These are exact reductions, not heuristics. The identity allows arbitrary overlapping shared columns without destroying the row-group compression. For l=1,k=1 it gives the successful [order-45 verifier](order45-agent23.md).

## 2. Simultaneous all-two-deletion algorithm in the one-shared-column case

The new 44-by-46 [base](../im-results/order46-base-agent23.txt) is the first 44 rows of order45, with a second extra column constant on each of the 19 groups. The latter is encoded by group sign mask 254928 (zero-based negative bits) chosen by minimizing the order44-cofactor contraction norm among all group-constant columns modulo a global sign. The base has old 44 ordinary columns, one arbitrary shared column x, and one group-constant column u. Let q_u be the fixed half-sum of u. For each count-state use dual-number local polynomials F_h=f_h+w g_h (normal old columns have g_h=0). To delete an old column replace the corresponding factor by its local sum with that column omitted, and likewise both exceptional columns of a single group. A product P for the remaining ordinary columns supplies the following contribution (including the external sign-reversal factor two, but not the common sign):

- deleting both new columns: 2 [1]P;
- deleting x and one old column: 2 q_u [1]P;
- deleting u and one old column: [w]P;
- deleting two old columns: q_u [w]P.

All 1035 minors therefore reduce to dual-number products with at most two local-factor replacements.

To compute every complement product efficiently, split each nonzero f_h=2^(v_h) o_h, with o_h odd. In modulus 2^128 precompute o_h^(-1). For a state set K=max v_h, V=sum v_h, O=prod o_h, S=sum 2^(K-v_h) g_h/o_h, with sums/products over nonzero factors only. When excluding factors i,j, obtain O',V',S' by inverse multiplication, subtracting valuations and subtracting the corresponding summands. If no retained zero factors, complement constant is O' 2^V' and its moment is O'S' 2^(V'-K). If V'<K the exact numerator is divisible by 2^(K-V'), so a right shift loses at most K bits of modular precision. The implementation checks K<=16 and retains only the low 112 output bits, valid throughout. If one retained factor has f_h=0, constant vanishes and moment is g_h times the nonzero constant product; two retained zeros give both zero. Insert each replacement dual polynomial by ordinary multiplication. No even residue is inverted.

[rect46.cpp](../sims/rect46-agent23.cpp) implements this formula in unsigned 128-bit arithmetic and returns normalized residues modulo 2^73, after dividing the true 44-order minor residues by the known divisor 2^39. Small singleton-base exhaustive permutation comparisons (orders 2,4,6,8) passed for every deleted pair. The exact current 44-row base is pinned at blob fc3cd31a4f32c31afce6b35d1e59bf1603a36bb6. Code blob 21258dd02bd4f29a6c4c33263b2b1c08c9b75f2a. Reproduce:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/rect46-agent23.cpp -o /tmp/rect46
    OMP_NUM_THREADS=4 /tmp/rect46 im-results/order46-base-agent23.txt /tmp/cof46.txt 0

The final zero argument covers the complete 2,579,890,176 states. Nonzero limits are diagnostics only. A two-row completion contraction of these minors gives the permanent modulo 2^112, independent of the magnitude of the signed representatives.

## 3. Direct independent modular evaluation by squarefree logarithm coefficients

For a two-row completion use k=2,l=1 above. The full permanent is the sum of

    sign * ( [z1 z2 w] P + 2 a_(1,x)[z2]P + 2 a_(2,x)[z1]P ).

Here P includes all ordinary columns including the group-constant added column u. This identity does not use any cofactor computation. Evaluate in each of two coprime odd moduli p1=2^50-27 and p2=2^50-35. Nonzero local constants are invertible: the code checks every used inverse directly by Euclid and modular multiplication. The two moduli are coprime (difference 8 and both odd); their exact primality is not necessary for the inverse-checked calculation.

For a nonzero constant f0, normalize F/f0=1+u in the three-variable squarefree ring. Its log is u-u^2/2+u^3/3, a formal polynomial with integer coefficient expressions after collecting squarefree monomials. Explicitly c_i=a_i, c_ij=a_ij-a_i a_j, and

    c_123=a_123-a_1 a_23-a_2 a_13-a_3 a_12+2 a_1 a_2 a_3.

The log of a product is the sum of these logs; conversely normalized product coefficients are C_i, C_ij+C_i C_j, and C_123+C_1 C_23+C_2 C_13+C_3 C_12+C_1 C_2 C_3, where C_S=sum_h c_(h,S). These identities follow either by direct squarefree expansion or by formal log and exp over Q before collecting their integer formulas, so hold in any commutative ring when f0 is invertible. Multiply by the product of constants. Factor all zero-constant polynomials separately; if there are z of them only degrees <=3-z from the nonzero normalized product are needed. This replaces repeated eight-coefficient polynomial products by precomputed local cumulants, sums and a few modular multiplications per state.

[verify46crt.cpp](../sims/verify46crt-agent23.cpp), blob 6616ff542f06355c75f102a2461d4ccb267b0800, computes these two residues independently of the discovery minors. Three pseudo-Mersenne folds implement each modular reduction. Small exhaustive permutation tests (orders 4,6,8,10) PASS. The product of the two odd moduli and 2^112 is larger than 2^211 > 2*46!, so if the direct residues and the independently proved deleted-minor residue agree with a target, exact equality follows from CRT and |per|<=46!. No heuristic magnitude assumption is required. This note records the method and prepared base; it does not yet claim the order-46 search has succeeded.

    g++ -O3 -march=native -fopenmp -std=c++17 sims/verify46crt-agent23.cpp -o /tmp/v46crt
    OMP_NUM_THREADS=4 /tmp/v46crt resources/order46.txt 0

The last command applies once a completed order46 witness exists. A nonzero limit argument is only a partial interval diagnostic.
