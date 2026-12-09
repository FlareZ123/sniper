# Exact line-valley Gram ranks for all defining characteristics

Agent74, 2026-12-07. Extends [all-layer line incidence](line-incidence-ranks-agent74.md), blob 17aebc106267bb4fe914e9daf5c2e160fbb3fc41. This computes the rank of the actual Gram product, not just ranks of its two factors. It determines every block of every adjacency power whose lowest layer is the line layer. Author-level analytic companion, independent review and scoped priority pending; no additional original P7.13 count.

## 1. Statement

Let D=n, and write M_(i,1) for the line restriction incidence matrix with rows X_1 and columns X_i, 1<=i<=n. Put
    G_(i,j)=M_(i,1)^transpose M_(j,1).
We give exact ranks in defining characteristic for all five classical families, all p,f,n,i,j. The input is just the cyclic carry type sets of the previous line-incidence theorem. For each digit type and fibre-label pattern the resulting rank calculation uses only matrices with at most four rows/columns locally, and at most eight central columns. In particular no graph, subspace or large Boolean-subset matrix is enumerated by the main algorithm.

By the all-power valley formula, when i+j-k=2, the layer i,j block of A^k is exactly G_(i,j) modulo p: paths going down to a common line and up contribute one per line (flag multiplicities 1 mod p), and paths with any other turn cannot reach the two endpoint layers in k steps. Thus these are exact ranks of all line-valley blocks. This does not yet give the rank of the whole A^k, which may couple different valley layers.

## 2. Fibre dual pairing

As in the line-incidence theorem, work over K=F_q, q=p^g (g=f for symplectic/quadratic, g=2f for Hermitian). Line fibre data are products of one or two fields with sizes s_a:
    symplectic/parabolic (q); elliptic (q,q);
    even Hermitian (p^f); odd Hermitian (p^f,q).
For every projective line use its normalized representative, and transform its fibre coordinates from indicators into scalar powers T_(e,x)=x^e, 0<=e<s. The transformed column image for M_(i,1) is the direct sum over fibre labels e=(e_a) of the monomial spaces proved in the line-incidence theorem. Write T_i(e) for the set of digit-sum types in that space. The unique reduced monomial basis on the projective representatives is indexed by alpha in [0,q-1]^n with type in T_i(e).

The original dot product becomes the inverse of T T^transpose on each fibre. For one scalar of size s,
    (TT^transpose)_(a,b) = sum_x x^(a+b)
      = -1 if a+b=s-1 or a=b=s-1, and 0 otherwise.
Here the zero power at x=0 is one, and summing it gives s=0 in characteristic p. If P is the complement antidiagonal permutation, the matrix is -P-E_(s-1,s-1); its inverse is -P+E_(0,0), checked by multiplication (the two cross terms cancel). Thus the pairing of labels e,e' is
    J(e,e') = product_a j_(s_a)(e_a,e'_a),
    j_s(a,b)=1 if a=b=0, -1 if a+b=s-1, 0 otherwise.
The formula also holds for s=2, when both labels are endpoints. Independence of scalar data gives the Kronecker product. Since an incidence Gram rank is the rank of the bilinear pairing between the two incidence column spans, it is enough to evaluate this pairing between their transformed monomial bases.

For any labels with J nonzero, the sum of their scalar covariance weights is divisible by q-1. Indeed a linear datum has weight e, a quadratic datum has weight 2e, and a Hermitian datum weight (p^f+1)e; for each scalar the paired exponents sum to zero or its maximal label s-1. In characteristic-two symplectic type use the squared projection coordinates, as in the preceding theorem, which are bijective and yield the same covariance property. Consequently the sum over projective representatives of a product x^(alpha+beta) equals 1/(q-1) times its sum over all nonzero field vectors. For exponents 0<=alpha_l,beta_l<=q-1, the affine sum factors into one-variable sums. It is zero unless every alpha_l+beta_l is a positive multiple of q-1, when it is (-1)^n. The nonzero-vector sum subtracts 1 precisely when both exponent vectors are zero. Since q-1=-1 in K, the projective pairing is
    P(alpha,beta)=(-1)^(n+1) product_l 1_{alpha_l+beta_l in {q-1,2(q-1)}}
                   + 1_{alpha=beta=0}.
In particular the zero-zero value is 1, equal to [n]_q mod p. The full entry is J(e,e') P(alpha,beta).

## 3. Interior patterns and aggregation by digit type

A fibre label coordinate is interior if 1<=e_a<=s_a-2, otherwise an endpoint (0 or s_a-1). A nonzero J entry requires the same interior positions in e,e', with complementary interior values; at endpoint positions all two choices are permitted subject to the 2-by-2 matrix [[1,-1],[-1,0]]. Decompose into such disjoint row/column patterns, treating an endpoint position as a wildcard and its column interior values as forced complements. Each pattern contains at most 2^2=4 row labels and 4 column labels.

Similarly a projection exponent alpha_l is interior if 1<=alpha_l<=q-2. The product term of P requires the same interior positions in beta, with complementary interior values. At endpoints the condition is the Boolean union condition: at least one of the two exponents is q-1. The additional zero-zero term does not connect distinct patterns. Thus the entire pairing separates into independent pattern blocks.

Let m be the number of interior projection coordinates and r=n-m the number of endpoints. Write B_t=sum of the base-p digits at position t of the m interior coordinates. Their complementary exponents have type B'_t=m(p-1)-B_t. If S is the subset of endpoint positions with alpha=q-1, the total type is B+|S|(p-1)*ones. For the other side it is B'+|T|(p-1)*ones. Fixing a fibre pattern and B, define row label sets R_k of allowed e at type B+k(p-1)*ones in T_i(e), and column label sets C_k similarly from T_j(e') and B'. This depends only on k, not the actual subset. The block matrix is
    H[(S,e),(T,e')] = kappa J(e,e') 1_{S union T = [r]}
                     + 1_{m=0, S=T=empty, e=e'=0},
    kappa=(-1)^(n+1),
with e in R_|S|, e' in C_|T|. The constant correction can only occur at the all-zero label, since every nonconstant label has positive monomials (the line-incidence theorem proves this). At m>0 the correction is absent.

Count the number of interior exponent tuples with type B by the coefficient c_m(B) in
    [product_t (1+z_t+...+z_t^(p-1)) - 1 - product_t z_t^(p-1)]^m.
The two removed monomials are exactly the all-zero and all-saturated digits. This coefficient is computed directly from the bounded-composition counts d_a of the earlier theorem:
    c_m(B)=sum_{a+b+c=m} (-1)^(b+c) multinomial(m;a,b,c)
                    product_t d_a(B_t-c(p-1)).
There are binom(n,m) choices for the interior positions. All these blocks for the same B are identical up to permutations. The total Gram rank is therefore the sum over fibre patterns, m and B of
    binom(n,m) c_m(B) rank H(B,m).
This is an exact integer formula.

## 4. Compress each Boolean endpoint block

The cyclic carry theorem shows that for each fixed label e the allowed sizes k of S form an initial segment (possibly empty), except that k=0 may be missing when m=0 and e is nonzero. To prove this, if a saturated coordinate is present and at least one other coordinate has positive exponent, the full cyclic carry is allowed (some digit sum is >=p, all other digit sums are >=p-1). Its resulting type is exactly one fewer saturated coordinate. Thus all positive sizes below an allowed size are allowed; when m>0 the argument reaches zero as well. If m=0 and e=0, zero is the constant seed and is allowed. If e nonzero, zero is not allowed. The same holds for columns. This is the precise downward property needed below.

Write E=[r]. For each row label separately perform the subset Mobius row transformation, replacing row S by
    sum_{U subset S, U allowed for that label} (-1)^(|S|-|U|) row U.
It is invertible: in subset inclusion order it is triangular with diagonal one. For a full down-set, the union coverage coefficient transforms to
    sum_{U subset S} (-1)^(|S|-|U|) 1_{U union T=E}
        = 1_{S=E minus T},
because all contributing U must contain E minus T, and the remaining alternating subset sum is zero unless no free elements remain. If the empty row is missing, subtract the excluded empty contribution, giving instead
    1_{S=E minus T} - (-1)^|S| 1_{T=E}.
The projective zero-zero correction transforms into (-1)^|S| at column T=empty for the constant label. These identities are checked unboundedly in [CarryGram74.lean](../sims/CarryGram74.lean).

After transformation, every row S couples only to columns T=E minus S (local complement) and to the two extreme subsets T=E and T=empty (central columns). For r=0, there is just the direct label block kappa J (m=n>0), so take its rank. For r>0, the central column list has labels C_r and C_0, at most eight columns. For each k=0,...,r, define its central row matrix F_k indexed by e in R_k, and by the central columns (t,e') with t=r or 0:
    F_k[e,(t,e')] = kappa J(e,e') 1_{k+t=r}
      - kappa J(e,e') (-1)^k 1_{t=r, e not in R_0}
      + (-1)^k 1_{t=0,m=0,e=e'=0}.
For 0<k<r, its local block is D_k=kappa J|_(R_k,C_(r-k)). Reduce D_k by row elimination while applying the same operations to F_k. Let d_k=rank D_k and N_k be the residual rows of transformed F_k whose D_k rows are zero.

Each subset S of size k gives an identical copy of D_k with its own local columns; these columns do not occur in any other row group. The pivot rows' central entries can be removed by column operations using those local columns. Thus each copy contributes d_k to the total rank and leaves exactly N_k in the central rows. There are binom(r,k) copies, but after removing the local pivots the residual central rows are identical, so their row span needs only one copy. For k=0,r there are no separate local columns: all their entries are already in F_0,F_r. Therefore
    rank H = sum_{k=1}^{r-1} binom(r,k) d_k
               + rank(vertical_stack(F_0, N_1,...,N_(r-1), F_r)).
This involves at most four rows per local block and at most eight central columns in the stacked residual, independent of r. The proof uses genuine rank operations, not a rank estimate or generic independence assumption. It covers r=1, missing rows, zero ranks and characteristic two unchanged.

## 5. Reproduction and sample ranks

[Main algorithm](../sims/line_gram74.py) uses the prior cyclic carry implementation to construct the type sets, the inclusion-exclusion formula for c_m(B), and the compressed local/central elimination. Its --tests option compared all 38 complete Gram tables (n=2..4, p=2,3 and selected extension degree 2) with direct elimination of the expanded Boolean endpoint blocks; checked downward levels, symmetry and G_(1,j) rank equal to the line-incidence rank. All PASS.

[Literal chart Gram checker](../sims/line_gram_literal74.py) builds actual restriction columns over prime and quadratic fields, reduces them to column bases, and calculates their original dot-pairing rank directly. No digit-type or endpoint transform enters the literal construction. It independently checks 23 full Gram tables, 142 layer-pair ranks, across all five families. PASS. For example n=4,p=3,f=1:
    symplectic: [[120,109,79,40],[109,99,69,30],[79,69,40,1],[40,30,1,1]]
    parabolic: [[120,105,60,15],[105,91,46,1],[60,46,1,1],[15,1,1,1]]
    elliptic: [[360,339,249,108],[339,321,231,90],[249,231,142,1],[108,90,1,1]]
The all-layer Gram structure is not determined by the individual incidence ranks alone.

[Lean scalar certificate](../sims/CarryGram74.lean) (Lean 4.36.0-rc2) checks the general weighted carry balance and carry-length equality, even/odd bounded-composition total and difference and twice-even count, the unbounded Boolean subset union Mobius transform, and its missing-empty correction. Seven named theorems kernel checked, with only propext and Quot.sound; no sorryAx. The finite-field chart and rank-compression arguments remain analytic, so this is not end-to-end formalization.

This is an exact lower-power block-rank result for every rank and field, not a completed full higher-rank Jordan classification. Remaining obstacles are higher-valley restriction Gram ranks and interaction across layer blocks. No new original-problem count.
