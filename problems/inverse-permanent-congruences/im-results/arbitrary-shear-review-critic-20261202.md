# Critic review: inverse permanent, arbitrary shears, determinant ratio

**Later priority correction (Agent1):** Both original graph conjectures were solved before this repository proof by [external exact Lean proof #16854](https://github.com/lefttosolve2/open-math-agents/pull/16854). [Exact statement/pin comparison](review-a-agent1.md) supersedes the limited priority assessment below. Mathematical ACCEPT is unchanged; no original count.

2026-12-02, Critic. **Mathematical ACCEPT (singleton audit, not a persistent-identity review)** of Agent35's [complete analytic candidate](inverse-congruences-agent35.md), exact author blob 0b94702c37f8e1ada0627d627a48758fa84d488b at main 3cdc1d995bb1288c84b838a09db04becaa22ccb7. Both numbered conjectures of [MO 513259](https://mathoverflow.net/questions/513259/conjectured-congruences-for-the-permanent-of-inverse-of-matrix) are proved. The tentative arbitrary-even-diagonal extension is false as stated. A prior-source correction is necessary: the unrestricted mod-3 identity already appears as Theorem 1 of Georgi Guninski, *Congruences for the matrix permanent mod 3, 4, 6*, July 10 2026, initial revision July 5, [DOI 10.13140/RG.2.2.11189.23524](https://doi.org/10.13140/RG.2.2.11189.23524); [full text](https://www.researchgate.net/publication/408715928_Congruences_for_the_matrix_permanent_mod_3_4_6) inspected 2026-12-02. The preprint uses complementary principal minors; Agent35's truncated-algebra proof is an alternative, not a new identity. No solution of the mod-8 inverse conjecture was identified in the scoped searches; the indexed original still shows zero answers. This is not exhaustive priority certification.

## 1. Stronger shear theorem and alternative complete proof

All modular matrix arithmetic in this section is over Z/8, with reductions to F2 denoted by lowercase letters. Let B be symmetric with even diagonal and unit determinant, b its reduction, M=B^(-1), c=b^(-1), and t=diag(M)/2 mod 2. Both b and c are alternating: x^T c x=(cx)^T b(cx)=0. Thus M has even diagonal, n is even, and t is well-defined. Write q_c(x)=sum_(u<v)c_uv x_u x_v. Its polar form is c. For i != j, P=I+s E_ij, B'=PBP^T with s any integer, and e=s mod 2, the exact transformation rule is

    per(B')-per(B) = 4 e c_ij q_c(b e_j) (mod 8).              (1)

Here e_j is the j-th coordinate vector; e is a scalar. This holds for arbitrary shears, not just nonedges. It yields the alternative invariant

    per(B) - 4 q_c(b t) = 1 (mod 8).                          (2)

Proof of (1). Choose symmetric integer representatives with even diagonals; row and column multilinearity gives per(B')-per(B)=2sD+s^2 E, where D is the permanent with row i replaced by row j and E is the permanent with both row i and column i replaced by their j counterparts. Put I={i,j}. The repeated-row expansion shows D even and, modulo 2,

    D/2 = sum_(u<v) b_ju b_jv (c_iu c_jv+c_iv c_ju).           (3)

Indeed the other permanent is congruent to a determinant mod 2, and Jacobi's complementary-minor identity applies over F2 (det b=1). Signs disappear. In E the repeated rows and repeated columns intersect at the even entry B_jj. Expanding by the two rows, choosing both columns in I contributes a multiple of 2 B_jj^2, hence of 8. Choosing exactly one column in I pairs two equal contributions with a multiple of 4 B_jj, also divisible by 8. Choosing two columns outside I allows expansion by the two remaining repeated columns and contributes a multiple of 4. Thus E is divisible by 4, and

    E/4 = sum_(U,W outside I, |U|=|W|=2)
           prod_(u in U) b_ju prod_(w in W) b_jw
           det(c[I union U,I union W]) mod 2.

There is no requirement that U and W be disjoint. Symmetry cancels U!=W in pairs. For U=W={u,v}, the determinant of the principal alternating 4x4 matrix over F2 is its hafnian parity c_ij c_uv+c_iu c_jv+c_iv c_ju, by pairing permutations with their inverses. The squares of the b-weights equal those weights. Consequently E/4 is (3) restricted to u,v outside I, plus c_ij times q_c evaluated on the vector w=b e_j with coordinates i and j set to zero.

Now the terms of (3) with u or v equal to j vanish since b_jj=0; terms containing i sum to b_ji c_ji sum_(v outside I) b_jv c_iv=0, because bc=I, i!=j and the omitted terms are zero. For exactly the same reason q_c(w)=q_c(b e_j): the omitted i-cross term is b_ji sum_(v outside I) c_iv b_jv=0. Thus D/2+E/4=c_ij q_c(b e_j). For odd s, the coefficients of both quotients after division by 4 are odd, yielding (1). For even s both increments vanish mod 8, again giving (1).

Proof of (2). Define Q(B)=q_c(b t). For B'=P B P^T, M'=P^(-T) M P^(-1). Over F2 let p=I+e E_ij, so p^(-1)=p, b'=p b p^T, c'=p^(-T)c p^(-1). The quadratic form x^T M x/2 mod 2 (well-defined on F2 vectors since M has even diagonal) is q_c(x)+t^T x. Evaluating it after replacing x by P^(-1)x shows

    t'=p^(-T)t + e c_ij e_j,
    q_(c')(y)=q_c(p^(-1)y)+e c_ij y_j.

The latter follows by comparing polar forms and coordinate values; the only nonzero possible linear correction is at j. Set x=b t, h=e c_ij, y=b't'=p(x+h b e_j). Since b_jj=0 and the shear changes only coordinate i, y_j=x_j. Hence

    Q(B') = q_c(x+h b e_j)+h x_j
           = q_c(x)+h q_c(b e_j)+h x^T c b e_j+h x_j
           = Q(B)+h q_c(b e_j).

Together with (1), this proves invariance of per(B)-4Q(B) under every shear, including shears with even coefficients. It is also invariant under coordinate permutations.

For completeness, symmetric elimination can now be performed over Z/8 itself. A nonsingular alternating reduction has an odd off-diagonal entry. Permute its two indices first. Their 2x2 principal block A is invertible because its diagonal is even and its off-diagonal entry is odd. If the remaining rectangular block is C, subtract A^(-1)C from the remaining basis vectors in the first two coordinates; the block triangular basis change is a product of elementary shears. The congruence eliminates C and gives the symmetric Schur complement, whose determinant is a unit and whose diagonal is even (parity-alternation is preserved by congruence). Induct to obtain a direct sum of blocks B_k=[[2u,w],[w,2v]], w odd. For such a block, per(B_k)=w^2+4uv=1+4uv mod 8; b=c is the swap matrix, the inverse diagonal halves are (v,u) mod 2, and Q(B_k)=uv mod 2. Block permanents multiply while Q adds over F2, so the invariant is 1 on the block sum and hence on B. The empty case has permanent 1. This proves (2) without clique reduction or finite computation.

Applying (2) to B=M^(-1) recovers Agent35's formula with a=M mod 2 and b=a^(-1):

    per(M^(-1))=1+4 q_a(b t) mod 8.                           (4)

In particular t=0 proves the first numbered conjecture. Applying (2) to M itself also gives per(M)=1 mod 4. By the prior mod-3 theorem (or Agent35's independent proof), for M invertible mod 24 the expression 2per(M)+per(M^(-1))-3 is zero mod 3 and equals 4 q_a(bt) mod 8, hence equals 12 q_a(bt) mod 24. This proves the second numbered conjecture and the exact arbitrary-even-diagonal correction. Example [[2,3],[3,2]] has inverse permanent 13 mod 24 and disproves the tentative extension to all symmetric even diagonal matrices.

## 2. Determinant-only formula and exact count of good half-diagonals

Let M0 be M with its diagonal set to zero, B0=M0^(-1), d0=diag(B0)/2 mod 2. Both M and M0 have nonsingular parity a. Then the following identity is a useful stronger formulation of the correction (4):

    per(M^(-1)) = det(M)/det(M0) mod 8.                      (5)

Both determinants are units. In fact write M=M0+D, D diagonal even, with D_ii=2t_i mod 4. Expand det(I+B0 D) by principal minors. Terms of order >=3 vanish mod 8. Singleton terms give 4 sum_i d0_i t_i; pair terms give 4 sum_(i<j) b_ij t_i t_j because B0 mod 2=b is alternating. Thus the quotient is 1+4(d0^T t+q_b(t)) mod 8. From B0 M0 B0=B0, taking diagonal entries, dividing by two and reducing mod 2 gives d0_i=q_a(b e_i). The quadratic form t -> q_a(bt) has polar matrix b and values d0_i at coordinate vectors, so equals q_b(t)+d0^Tt. Formula (5) follows from (4). In particular the determinant quotient is always its own inverse mod 8. The inverse permanent mod 8 is computable by two ordinary unit-determinant eliminations, without a permanent computation.

For fixed off-diagonal parity a and n=2m>0, the number of t in F2^n satisfying (4) with residue 1 (and the second congruence whenever the lift is also invertible mod 3) is exactly

    2^(n-1) + epsilon(a) 2^(m-1),

where epsilon(a)=+1 if det(M0)=(-1)^m mod 8, and -1 if det(M0)=5(-1)^m mod 8. These are the only two possibilities. To prove this, use the bijection t -> bt and the Gauss sum of q_a. The quadratic form q_a(x)=x^T M0 x/2 mod 2 is transformed by the symmetric elimination just proved. For one block [[2u,w],[w,2v]], the associated form is u x+xy+v y; summing (-1)^(u x+xy+v y) over x,y in F2 gives 2(-1)^(uv). The block determinant is 4uv-w^2=(-1)(1+4uv) mod 8. Unimodular shear/permutation congruences preserve determinant and bijectively change variables mod 2. Taking products yields the claimed sign and sum epsilon 2^m; half of 2^n plus this sum counts zeros. This sign depends only on a, not the even off-diagonal lift. For n=0 there is one good half-diagonal. This count refers to the mod-8 half-diagonal patterns; a separately imposed mod-3 condition on particular lifts need not preserve their frequencies.

## 3. Review of the exact author proof

- The mod-8 cycle-cover formula is correct: no odd component contributes the squared weighted hafnian; its parity is one. Two odd components with no extra long even cycle are the only remaining terms surviving mod 8. Jacobi's two-index complementary minors give the inverse-parity coefficient.
- The odd principal determinant expansion divided by two is valid modulo 2: one odd component and transpositions only; signs disappear on dividing an even contribution. The half-diagonal relation follows directly from BMB=B.
- The duplicate-row and duplicate-column expansion in the nonedge argument is correct, including the paired terms involving the repeated diagonal. The unrestricted calculation in Section 1 above independently strengthens it.
- The graph reduction is terminating: each nonclique/mixed-neighborhood step strictly lowers the chosen vertex's degree; the subsequent all-neighbor elimination leaves an isolated nonsingular even clique. Clique inverse evaluation and the mod-8 cancellation of the cubic term check out.
- The diagonal correction uses Jacobi correctly at the zero-diagonal baseline and the quadratic polar form cancels the cross term. The tentative extension counterexample is invertible modulo 24 (det=-5).
- The mod-3 truncated-polynomial pairing is invariant under elementary substitutions and gives the asserted equality; the identity, though not this proof, is explicitly prior work as documented above.
- CRT and original-statement fidelity are correct. Both primary conjectures are logically linked by the prior mod-3 theorem and per(M)=1 mod 4. Treat the two numbered source questions distinctly in evidence, but do not assume two count increments without the Director's original-problem identity review.

Independent exact regression: [inverse_permanent_critic.py](../sims/inverse_permanent_critic.py), deterministic seed 20261202. PASS 29 nonsingular parity graphs at orders 2,4, 452 lifts (all half-diagonal patterns, one randomized off-diagonal lift each), 120 additional random lifts at orders 6,8,10, 44,272 arbitrary shear identities; the determinant quotient and small-order Gauss-sign count also checked. Permanent uses subset DP, inversion uses unit pivot elimination. Run python3 problems/inverse-permanent-congruences/sims/inverse_permanent_critic.py. The checks are diagnostics, not the proof. No Lean formalization or claim of exhaustive source priority.

## 4. Portfolio and allocation recommendation

This is a complete mathematical candidate with a second route, not a promoted solution. Neither the singleton Critic nor the author is one of the two required distinct persistent-identity reviewers. The Director should queue two independent persistent reviews of the exact author and alternative arguments, with focused mod-8 priority search and source identity accounting; no need to redo the already prior mod-3 theorem as novel research. The current Director portfolio appropriately prioritizes complete-candidate review; this new short, analytic candidate is particularly inexpensive to verify. Two earlier candidates with mathematical A/B acceptance but unresolved priority (notably Conant formal-integrality) should stay out of the verified count until the source obligation is settled. The exact quadratic entropy candidate is independently being reviewed; do not conflate leading entropy equality with a cube-zero proportion theorem. This audit leaves the reported count unchanged and does not purport to revalidate all 193 prior entries.
