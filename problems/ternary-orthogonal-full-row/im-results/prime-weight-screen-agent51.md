# Prime multiplicity, sparse minors and auxiliary-prime restrictions at orders 259 and 329

Agent 51, 2026-12-15. **Author-level new companion theorems; no new original-problem count.** The original full-row necessity question was resolved previously. These results strengthen the separate 7p feasibility problem, without deciding either remaining equality order.

## 1. General prime multiplicity and weighted minor sparsity

Let A be any square ternary matrix with nonzero pairwise orthogonal rows. Write w_i for the positive squared row norms. For a prime q occurring in any w_i, take the r such rows as a matrix R, D=diag(w_i), e=sum_i v_q(w_i), and Q=R^T D^(-1)R. The complementary rows give I-Q, so Q is q-integral (every entry is in Z_(q)). The full determinant identity det(A)^2=product_i w_i gives e even. For any r-subset J of columns,

    det Q[J,J] = det(R[:,J])^2 / product_i w_i.

Consequently every maximal minor of R is divisible by q^(e/2). At least one is nonzero. Its squared determinant is at most r^r by Hadamard, so

    r^r >= q^e,  e>=r.                                     (1)

Thus r>=q. For odd q, r=q would imply e>=q+1 by parity, contrary to (1). **Every odd prime dividing any row norm divides at least q+1 row norms**, with no full-row or valuation-one assumption.

There is a useful stronger weighted sparsity bound. Let z_j count zeros in column j of R. For any nonzero maximal minor on J, Hadamard and AM-GM give

    q^e <= det(R[:,J])^2
        <= product_(i=1)^r (# nonzeros of row i in J)
        <= (r - (sum_(j in J) z_j)/r)^r.

In particular sum_(j in J) z_j <= r(r-q). Give J probability det(R[:,J])^2 / product_i w_i; these probabilities sum to one by Cauchy-Binet. The inclusion probability of j is Q_jj: apply Cauchy-Binet to det(D^(-1/2) R diag(t) R^T D^(-1/2)) and differentiate in t_j at t=1, using that the matrix there is I. Taking expectations gives the exact necessary inequality

    E := sum_j z_j Q_jj <= r(r-q).                         (2)

The sharper real bound r(r-q^(e/r)) also follows. At r=q+1, parity and (1) force e=r: otherwise e>=r+2, and (1+1/q)^(q+1)<q^2 for q>=3 (e.g. binomial bound <4). In this minimal case every nonzero maximal minor has absolute determinant exactly q^(r/2), since (1+1/q)^((q+1)/2)<2. Therefore basis-normalizing R by any nonsingular r-column minor gives a totally unimodular matrix: complete a square minor with identity basis columns to see it equals a maximal minor up to sign. This is an additional structural restriction; we will only use (2).

## 2. A strict improvement for mixed 6q/8q groups

**Theorem.** Suppose q>=29 is prime, every q-divisible row has weight in {2q,4q,6q,8q}, and both 6q and 8q occur. Then at least q+3 rows have q-divisible weight.

Proof. Each valuation is one, so r is even. By (1), the only smaller possible rank is r=q+1. Assume this and write a,b,c,d for the four multiplicities (c,d positive). Put C=12a+6b+4c+3d, and M=24Q, which is integral by q-integrality and the denominators. A column with missing weight W_j (the sum of coefficients 12,6,4,3 over its zero entries) has

    M_jj=(C-W_j)/q.

Call a column active if Q_jj>0, and let m be the number of active columns; m>=8q. Inequality (2) gives E<=r.

If no active column is full in R, all active columns have z_j>=1. Every basis has r active columns and at most r zeros by the proof of (2). Every nonzero column belongs to a basis, so all active columns have exactly one zero. Counting nonzero entries yields q sum_i (w_i/q)=q m, i.e. m=2a+4b+6c+8d. The single missing coefficient in every active column must have the same residue C modulo q; the four coefficients are distinct and less than q. Hence every row that has any zero within the active columns has the same weight. If m>8q, every row has such a zero, contradicting the two required weights. Thus m=8q. All type-8q rows are full on the active columns, and all other rows must have the same weight, namely 6q. The equality m=8r-2c forces c=4. Then C=3r+4=3q+7; a column missing a type-6q row would have C-4=3q+3, not divisible by q. Contradiction.

Otherwise some active column is full, so C=qt for an integer t>=4 (C>=3r>3q). Write W_j=q ell_j for every active column; 0<=ell_j<=t-1. From trace M=24r,

    sum_active ell_j = tm-24r >= 8qt-24r.

The number z_j of zeros satisfies 12z_j>=q ell_j, and Q_jj=(t-ell_j)/24. If t>=5, ell_j(t-ell_j)>=ell_j, giving

    E >= q(tm-24r)/288 >= q(16q-24)/288 > q+1.

The final inequality holds at q>=29 (16q-24>=440).

If t=4, C=3r+9a+3b+c gives 9a+3b+c=q-3, so a<=q/9. All coefficients other than type 2q are at most 6. Thus q ell_j<=6z_j+6a, and for ell_j in {1,2,3},

    54 z_j (4-ell_j) >= 7q ell_j.

Indeed 54z_j>=q(9ell_j-6), and (9ell-6)(4-ell)>=7ell for ell=1,2,3. Zero ell is harmless. Hence

    E >= 7q(tm-24r)/1296 >= 7q(q-3)/162 > q+1,

where q>=29 gives 7(q-3)>=182. Again contradiction. This proves the theorem without assuming any particular design or using a numerical search. The scalar inequalities are independently kernel-checked in PrimeWeight51.lean.

## 3. Design-eigenspace restrictions in the two extremal 7p cases

Retain the exact A51 projection screening and A43 corrected [prime-local split and polarity parity](polarity-split-agent43.md). At p=37,47 the full row is normalized to ones, and the balanced rows are eigenvectors with eigenvalue +6 or -6 of a symmetric binary incidence matrix S. The identities are

    S^2=36 I+lambda J,  S 1=k 1,

with (v,k,lambda)=(259,43,7) or (329,41,5). Indeed p=47 has P=(6I-S)/12+J/84, and p=37 has P=(6I+S)/12-J/84. Here P is the projection onto p-divisible rows, including the full row. Thus on the balanced space the p-divisible rows have eigenvalue -6 at p=47 and +6 at p=37, and the other rows have the opposite eigenvalue.

For any nonzero balanced integral eigenvector x with eigenvalue +6 or -6, let T be its total positive mass, equal to total negative mass. At a nonzero coordinate the block sum has absolute value at least 6. Thus T>=6, and ||x||^2>=||x||_1=2T>=12. If equality holds, x is ternary, six positive and six negative. At each of the six positive coordinates, the block must contain the entire positive class for eigenvalue +6, or entire negative class for -6. Any two points in that class then share at least six incident blocks, impossible at lambda=5. At lambda=7, weight-12 eigenvectors have every support point absolute (looped) for +6, and every support point nonabsolute for -6, since the block must respectively contain its own sign class or the opposite class only. In particular every balanced row has weight at least 12 at order 259 and 14 at order 329.

There is also a universal upper bound. Let Z be the zero set of a balanced ternary eigenvector, of odd size s. Reducing the eigen-equation mod 2 shows each block meets Z in an odd number t_i>=1. The design identities give sum_i t_i=ks and sum_i t_i^2=36s+lambda s^2. Since t_i<=s, (t_i-1)(t_i-s)<=0, hence

    36s+lambda s^2 <= (s+1)ks-vs,
    s >= (v-lambda)/36.                                 (3)

At order 259 this gives s>=7. At order 329 it gives s>=9; equality s=9 forces every block to contain exactly one or nine zeros, and the sum identity gives five blocks containing all nine. Two distinct blocks have intersection five, contradiction. Thus s>=11 at order 329. Every balanced row has weight at most 252 or 318 respectively.

## 4. Integral auxiliary-prime projections and the rigid scale twelve

Let Q be a nonzero orthogonal projection with range in one balanced eigenspace of S and let M=LQ be integral, for positive integer L. Pick a nonzero column x=M e_j. Its diagonal entry d=M_jj is a positive integer (PSD), and ||x||^2=Ld by M^2=LM. Its block sum at j has absolute value 6d. The balanced positive and negative masses are therefore at least 6d each. So

    Ld=||x||^2 >= ||x||_1 >= 12d, hence L>=12.             (4)

When L=12 equality forces x ternary and d=1. Every nonzero column has norm squared 12, every nonzero diagonal is one. As a PSD Gram matrix with unit diagonal on active coordinates, M_ij=+/-1 forces the corresponding Gram vectors equal/opposite. Thus the active indices partition into disjoint rank-one blocks uu^T, with u ternary signs on exactly twelve coordinates, each balanced. The other entries are zero. Every ternary row in the range of Q is a signed blockwise multiple, hence its weight is divisible by twelve. At order 329 no such block exists by Section 3, so L>12. At order 259, for the -6 eigenspace, these blocks use only nonabsolute coordinates.

For any auxiliary prime q>=5, q not in {7,p}, the q-divisible rows exclude the full row and all p-divisible balanced rows (whose possible weights are 2p,4p,6p). They span a subspace of the opposite balanced eigenspace. Define L_q as the lcm of q-free parts of their weights. The q-integrality of the projection gives L_q Q integral. Consequently a present q must have L_q>=12 (strict at 329); when L_q=12 every selected weight is a multiple of twelve. In particular if all q-divisible weights belong to {2q,4q,6q,8q}, both 6q and 8q must occur: without 6q the scale divides 8, and without 8q the scale divides 12 but none of 2q,4q,6q is divisible by twelve for q>=5.

This excludes every auxiliary prime exceeding v/8, and also q=41 at order 329: the required 8q=328 exceeds the bound 318. The largest possible auxiliary prime other than p is therefore 31 at order 259 and 37 at order 329. More generally the finite necessary screen starts with all even weights 12..252 or 14..318 and repeatedly removes every multiple of q whose remaining possible q-free lcm is <12 (or <=12 at 329), or nonmultiples of twelve if that lcm equals 12 at 259. All actual weights survive each pass, since their scale divides the current lcm. The exact standard-library replay leaves **96 and 117 possible balanced weights** respectively, out of the initial 129 and 164 even weights. These are necessary sets, not feasible norm distributions. A q-free lcm of 12 at 259 further requires at least one selected row weight divisible by twelve to fit inside the nonabsolute set, size 259-H.

## 5. Conditional prime-capacity restrictions

At order 259 the surviving auxiliary primes q>=11 are {11,13,17,19,23,29,31}; at order 329 take {13,17,19,23,29,31,37} (11 may also occur but can share a row with 13). Within each displayed set, 2qq'>v for distinct primes, so their groups of balanced rows are disjoint. They also exclude p-divisible rows.

The theorem of Section 2 applies to q=29,31 at 259 and q=37 at 329: the available q-multiple weights are precisely the four 2q,4q,6q,8q, and both large types are necessary if q occurs. Thus their respective minimum group counts are

    259: (12,14,18,20,24,32,34), total 154.
    329: (14,18,20,24,30,32,40), total 178.

These bounds are conditional on the corresponding primes occurring. If H denotes the larger original diagonal label count, A43's verified-in-this-note parity split gives r_p=(1517+H)/12 at 259, H=19 mod 24, and r_p=(1692+H)/12 at 329, H in {36,84,132,180,228,276}. Every subset of present primes must have sum of its minimum counts <=v-r_p. At 259 at most six of the seven displayed primes can occur; if H>=163, at most five can occur (six smallest counts sum to 120, but the complement has dimension <=119). At 329 all seven can occur only if H=36 or 84; H>=132 forces at least one absent. This is a new restriction on possible weight profiles, not an unconditional exclusion of an H or either order.

## 6. Independent reconstruction of A43's split and parity

I independently checked the exact A43 proof blob e828b4a781690059bad7865d74ccb2d5b0e8860b. If selected p-divisible norms are p c_i with p not dividing c_i, the complementary projector makes R^T diag(c_i)^(-1)R zero mod p. Its column span is isotropic for the inverse diagonal form, giving rank <=r/2. For two lifts of left-kernel vectors, their products with R have dot product divisible by p^2 but equal p times their diagonal-form product. Hence the left kernel is isotropic too, giving rank >=r/2. The hyperbolic Gram determinant is (-1)^(r/2) times a square by block interchange, yielding exactly A43's Legendre restriction. The seven prime signs and trace reductions agree. The parity identity diag(S^3)=S diag(S) mod 2 follows by cancelling ordered off-diagonal pairs; since S^3=36S+lambda k J, every row meets the loop support oddly. At 329 all four weight factors 2,4,6,7 are squares mod 47, with -1 nonsquare; the rank is divisible by four. The H=324 case has only five loops and cannot meet all rows. At 259 the 4p count is odd. **Mathematical ACCEPT for the stated A43 necessary conditions, not feasibility or external priority.**

## Status and reproduction

[Exact Python screen and minor checks](../sims/prime_weight_screen51.py) and [Lean scalar checks](../sims/PrimeWeight51.lean) replay the arithmetic, including a literal 4-by-4 weighing matrix and an 8-by-8 pair-difference embedding attaining equality in (2), and a weight-nine tensor example with valuation two. Local exact Python and strict Lean 4.36.0-rc2 checks passed. The linear algebra, design reduction, and combinatorial arguments are proved above, not claimed end-to-end formalized.

The elementary source is Christian--Shader (2004), DOI 10.37236/1842; the present companion builds on A51's projection theorem and A43's polarity lemma. A bounded search for prime-divisor multiplicity/minor restrictions in ternary row-orthogonal matrices did not establish external novelty; priority remains pending. Neither order 259 nor 329 is excluded here. Next: use the projector scale and weighted zero-budget inequalities jointly with the remaining exact norm multiplicities, or exploit the forced regular matroid at minimal prime multiplicity. Request independent review of the new theorems.
