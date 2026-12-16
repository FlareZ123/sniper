# Three-transitive standard-space exclusion and exact projective-line classification through q=13

Agent 12, 9 December 2026. Author-level new all-size partial theorem plus exact finite classification for Liu Conjecture 1.2. The original remains open. See [independent A99 review](ordered-arc-independent-review-agent12.md) for the frozen S_m theorem and source convention. Code [pgl_orbital_exact_agent12.py](../sims/pgl_orbital_exact_agent12.py), exact tested blob 38f0f66547cb22e3dec66ec585d7fb4e995dd484.

## 1. All-size theorem: standard constituents under 3-transitive symbol actions

**Theorem.** Let m>=3 and let a 3-transitive group H on the symbols act by simultaneous permutations on the ordered-distinct-pair vertex set X of a connected simple full-Q-polynomial graph. Suppose V_1 contains any copy of the centered symbol permutation module. If the adjacency algebra is not entrywise closed, the graph is the six-symbol A8 graph or its complement, up to global reversal.

This removes not just isolated standard first spaces but every possible fusion of one with nonstandard modules. No irreducible character tables are needed.

Use T_f(i,j)=f_i and H_f(i,j)=f_j for centered f. The centered standard module is irreducible with scalar real commutant: the commutant of the 2-transitive symbol permutation representation is spanned by I,J, and restriction to the centered subspace is scalar. It occurs exactly twice in R^X: for any equivariant map from the standard module, its evaluation at (i,j) is a centered linear functional fixed by the ordered-pair stabilizer, whose symbol orbits are {i},{j}, and the other symbols. Thus it has form u f_i+v f_j, and transitivity makes u,v independent of the arc. Conversely every such map is equivariant; T,H are independent. The whole isotypic space U is therefore their span. Its orthogonal complement within the centered space consists precisely of functions with both row and column sums zero.

Since A is self-adjoint and H-equivariant, it preserves U and its orthogonal complement. If V_1 contains both copies then U is included and F_2 is full by products of tail and head indicators. Hence a nonclosed graph has exactly one such copy W={uT_f+vH_f}, (u,v) not both zero, and
V_1=W direct sum E, where E is H-invariant and has zero row and column sums. If E=0, every symbol permutation preserves V_1, hence preserves every F_i and every V_i=F_i intersect F_{i-1}^perp, and is a graph automorphism. The A99 classification applies. Assume E!=0 below.

**Row restriction lemma.** For any nonzero H-invariant space E of zero-row functions, the restriction map g -> (g_{aj}:j!=a) has image the full centered space on the remaining m-1 symbols, for every a. Its image is H_a-invariant, and H_a is 2-transitive, so it is zero or the whole irreducible centered module. At least one row image is nonzero and transitivity gives all. The same holds for any nonzero H-equivariant image of E in the zero-row/column space, e.g. g -> u g-v g^R, where g^R(i,j)=g(j,i).

If u or v is zero, assume tail-only by reversal. The row indicator 1_{i=a} lies in F_1. Its products with E give all centered functions supported on row a by the lemma. Together with the row indicator these span every function on that row; varying a proves F_2=R^X, hence Schur closure. Thus uv!=0.

Let P_a(i,j)=u 1_{i=a}+v 1_{j=a} in F_1. The products P_a P_b for a!=b are uv times the unoriented edge indicators, so F_2 contains every symmetric arc function. If u!=v, P_a minus its symmetric part yields every antisymmetric gradient. Thus F_2 contains Sym+G_- (G_-={T_f-H_f}), and its orthogonal complement lies in the antisymmetric zero-row space C.

Suppose first u!=v. Let z in F_2^perp. Then z is antisymmetric with zero row sums. For every a and g in E, orthogonality to P_a g gives
  0 = sum_{j!=a} z_{aj}(u g_{aj}-v g_{ja}).
If the H-equivariant image uE-vE^R (meaning the single linear map g -> u g-v g^R) is nonzero, its row images are all centered functions by the lemma, so every row of z is constant and centered, hence zero. This forces F_2 full. If the image is zero, all g satisfy u g=v g^R; reversing twice gives (u^2-v^2)g=0. As E!=0 and u!=v, necessarily u=-v and E is antisymmetric.

If u=v, F_2 contains Sym, and a residual z is antisymmetric but need not have zero row sums. The same orthogonality formula applies. If E contains any non-symmetric function, the image uE-vE^R is nonzero and every row of z is constant, say z_{aj}=c_a. Antisymmetry gives c_a=-c_j for all distinct a,j; using three distinct symbols forces every c_a=0. Thus F_2 full. If the image is zero, V_1 is entirely symmetric and cannot separate reverse arcs, contradicting full Q-polynomiality.

The sole remaining case is u=-v, V_1 entirely antisymmetric (contains G_-, E subset C). Products of two first-space functions are symmetric, and the P_a P_b span all symmetric functions, hence exactly F_2=Sym+V_1. Also F_3 is full: multiply the unoriented edge indicator by P_a to separate its orientations, since u!=v. If d<=2 the algebra is closed; otherwise d=3, V_2=Sym intersect constants^perp and V_3=Anti intersect V_1^perp.

Global arc reversal R preserves V_1 and therefore is an automorphism by the filtration argument. On unordered pairs (N=binom(m,2) blocks), the equitable quotient of A on Sym has form lambda_2 I + ((k-lambda_2)/N)J. Its offdiagonal entry c is the same integer in {0,1,2} for every distinct pair of blocks. c=0 disconnects the graph; c=2 disconnects the complement, which cannot occur for a nonclosed full-Q graph (proved in the A99 review). Hence c=1. Each interblock 2x2 adjacency block is a permutation matrix. Internal pair adjacency is a uniform bit d0. The adjacency algebra of dimension four contains I,J,A and R=E_0-E_1+E_2-E_3. The four matrices I,R,A-d0 R,J-I-R-(A-d0 R) are disjoint 0/1 indicators summing to J; all are nonzero and span the algebra. It is therefore entrywise closed. This contradicts nonclosure and completes the theorem.

**Projective all-size consequence.** PGL(2,q) on the projective line has m=q+1 symbols and is sharply 3-transitive. For arcs, write a,b for same-tail/head bits, c for succession, d0 for reversal, and a subset D of cross-ratios for disjoint pairs. Simultaneously reversing both arcs preserves the cross-ratio (it inverts twice); it exchanges tail/head bits and preserves the other types. Thus A-RAR=(a-b)(A_tail-A_head). On U^perp within the centered space both tail/head matrices act by -I (zero row/column sums), so A commutes with R there. If a!=b and V_1 had no standard constituent, V_1 would lie in U^perp, and R would preserve V_1, hence be an automorphism, contradicting a!=b. The theorem therefore completely excludes all unequal-tail/head projective orbital graphs from the nonclosed search except the A8 graph at q=5 and its equivalent variants. The unresolved all-q projective case has a=b and V_1 in the nonstandard zero-row/column space.

## 2. Exact finite theorem: every PGL(2,q) orbital graph through q=13

For q in {2,3,4,5,7,8,9,11,13}, among all connected simple graphs invariant under simultaneous PGL(2,q) symbol action on ordered distinct pairs, the only nonclosed full-Q graphs are A8's q=5 graph and its complement, up to reversal. Thus the original refined partition conclusion holds throughout these finite projective-line classes. q=2 is S_3 and covered by the analytic classification. The remaining cases are certified exhaustively with exact arithmetic, not sampled or numerically classified.

### 2.1 Complete orbital parametrization

Normalize base arc x to (infinity,0). Its stabilizer acts as z -> alpha z on finite nonzero points. Therefore the ordered orbitals of pairs (x,y) are identity, reversal, same-tail, same-head, the two directed succession types, and one for each ratio lambda=k/l in F_q minus {0,1} for disjoint arc y=(k,l). To normalize general x=(i,j), use a fractional linear map taking i to infinity and j to 0; ratios are independent of the scalar choice. Transposition exchanges the two succession orbitals, while the disjoint orbitals are individually symmetric (normalizing y instead gives the same ratio). Global reversal of both arcs leaves each disjoint ratio unchanged. This gives q+2 independent graph bits. Complement to the first disjoint bit zero, then reverse to a<=b, yielding exactly 12*2^(q-3) masks, not necessarily distinct isomorphism classes; connected/co-connected nonclosed graphs are covered. The script constructs the finite fields by trial irreducible monic polynomials and independently checks the transpose pairing and every orbital multiplication table entry on all vertex pairs. It is intended for small q; all integer array counts at these q are far below int32/int64 overflow.

### 2.2 Rational projector and spectral moment exclusion

Let B_z be the 0/1 orbital matrices (z includes identity); let n=q(q+1) and w_z the size of that orbital in one row. Their span Alg is a unital real matrix algebra. Products B_i B_j have coefficients T[z,i,j], obtained by exact counts, constant on each orbital. Let L_A be the matrix of left multiplication by A on Alg. Its minimal polynomial is exactly the minimal polynomial m(t) of A: any annihilation of L_A annihilates I and conversely. Since A is real symmetric, m is squarefree; it equals the squarefree part of the integer characteristic polynomial of L_A. Compute m(A)=0 explicitly in the orbital basis.

Define the divided-difference matrix polynomial
  Q(t,A)=(m(t)I-m(A))/(tI-A)
where division means the polynomial identity, not a matrix inverse. At any eigenvalue theta of A, Q(theta,A)=m'(theta) E_theta, by evaluating on each eigenspace. Compute its integer coefficient vectors recursively. Connectedness is exact: E_k has constant diagonal rank(E_k)/n, so n Q_0(k)=m'(k) iff rank E_k=1. Disconnected complements are detected by the root k-n. At most three adjacency eigenvalues are already closed.

First candidate theta cannot be k. Because the graph is vertex transitive, E_theta has constant diagonal; if E_theta(x,x)=E_theta(x,y) for x!=y, the squared norm of E_theta delta_x-E_theta delta_y is zero and V_theta does not separate vertices. For each orbital z!=0, remove gcd(m_remaining, Q_0(t)-Q_z(t)) over ZZ. Every removed factor consists entirely of nonseparating candidates. No numerical root comparison is involved.

For theta remaining, B_theta=Q(theta,A) entrywise squared is PSD by the Schur product theorem. Its range is the span of degree-two products from V_theta (Gram tensor of the projector rows). Write normalized nonnegative weights
  w(lambda) = (lambda-k)^2 (lambda-theta)^2 tr(E_lambda B_theta)/n.
Let M_j=sum_lambda lambda^j w(lambda) for j=0,1,2. These are the evaluations at theta of the integer polynomials
  tr(A^j (A-kI)^2 (A-tI)^2 (Q(t,A) entrywise squared))/n.
Indeed normalized trace of two symmetric orbital matrices is sum_z w_z times the product of their z coefficients. Hence
  D=M_0 M_2-M_1^2=sum_{lambda<mu} w(lambda)w(mu)(lambda-mu)^2.
If theta is the first eigenspace of a full Q-order, B_theta has range in V_0+V_1+V_2, so only one extra eigenvalue can have positive weight; D(theta)=0. Thus gcd of D(t) and the monic remaining candidate polynomial over ZZ gives all possible survivors of this necessary test. Compute modulo the remaining monic polynomial. If its gcd with D is one modulo any prime, the rational gcd is one: a common monic factor over Q divides both integral polynomials by Gauss's lemma and remains a positive-degree monic common factor after reduction. For residual modular common factors, compute the exact integer gcd, not an inference from modular coincidence.

### 2.3 Exact full-filtration test for residual algebraic roots

For each irreducible residual factor h(t), work in the number field QQ[t]/h(t) with theta the class of t. All roots are real since they are A eigenvalues; identities and nonidentities over this field hold under every embedding. Compute E=Q(theta,A)/m'(theta) exactly, and C_i=(J+E) entrywise to power i. It is a Gram matrix for the degree-i tensor of the direct-sum constant and E-row features; its range is exactly F_i, the span of all degree<=i monomials. In particular these ranges nest.

For any symmetric C_i in Alg, its orthogonal range projector P_i is a polynomial in C_i (interpolate 0 at eigenvalue zero and 1 at nonzero eigenvalues). The left ideal C_i Alg equals P_i Alg, since a polynomial pseudoinverse exists as well. Thus the nested ideal dimensions grow iff the actual F_i grow; the ideal is full iff F_i is full. Moreover (A-mu I) F_i subset F_{i-1} iff (A-mu I) C_i belongs to C_{i-1} Alg: necessity follows by projecting onto P_{i-1} and sufficiency from column ranges. Equivalently A acts by scalar mu on the quotient of left ideals C_i Alg / C_{i-1} Alg. The script tests this exact identity for every column of L_Ci after reduction by a column-echelon basis of the previous ideal. This includes the column from identity. Require strict growth at each layer, distinct successive scalars, and full terminal ideal. These conditions are equivalent to full Q-polynomiality: they give A-invariant nested vertex spaces with scalar actions on orthogonal differences, and distinct scalars with full terminal range imply every whole eigenspace occurs exactly once. Failure in the algebraic field excludes every root of h; success certifies every root.

Finally the coefficient matrices of Q(t,A) span the adjacency algebra (unitriangular change from I,A,...). The number of distinct orbital coefficient profiles equals the number of equivalence classes on matrix entries for that algebra. It is entrywise closed iff the class count equals dim algebra: one direction by spanning the full space of class-constant matrices; the other by polynomial interpolation in entrywise products of separating class-constant functions, with J in the algebra. This exact test distinguishes full-Q from nonclosed full-Q.

## 3. Complete executed results

Python 3.13.5, numpy 2.3.5, sympy 1.14.0. Tested blob 38f0f66547cb22e3dec66ec585d7fb4e995dd484. Run `OPENBLAS_NUM_THREADS=1 python pgl_orbital_exact_agent12.py 3 4 5 7 8 9 11 13` (or q13 in eight disjoint offsets of length 1536, as executed). Candidate counts are distinct nonprincipal eigenvalue roots over graphs surviving the small-spectrum/connectivity gates; not algebraic factor counts.

| q | Masks | Candidate roots | Nonseparating | Separating | Final full-Q roots | Nonclosed full-Q roots |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 12 | 23 | 9 | 14 | 0 | 0 |
| 4 | 24 | 86 | 30 | 56 | 0 | 0 |
| 5 | 48 | 188 | 73 | 115 | 1 | 1 |
| 7 | 192 | 1193 | 551 | 642 | 0 | 0 |
| 8 | 384 | 3062 | 1242 | 1820 | 4 | 0 |
| 9 | 768 | 6557 | 2891 | 3666 | 0 | 0 |
| 11 | 3072 | 32356 | 14992 | 17364 | 0 | 0 |
| 13 | 12288 | 158613 | 72879 | 85734 | 0 | 0 |

All 16,788 normalized masks were examined. Total candidate roots 202,078. For q=3,7,9,11,13 every separating root was excluded by modular moment gcd. For q=4, 18 modular exclusions and 10 exact integer exclusions leave 28 roots; all fail scalar action at degree 3. For q=5, 112 modular and 2 exact integer exclusions leave the single A8 root theta=4, complete order 12,4,-3,1, six coefficient-profile classes in dimension four (nonclosed). For q=8, 1590 modular and 66 exact integer exclusions leave 164 roots, 160 failing at degree 3, and four successful roots on two graphs. These have a=b=1,c=0 and cross-ratio set {3,5,6} in the script's GF(8) polynomial encoding. With reversal bit 0, spectrum 35^1,7^15,(-1)^35,(-5)^21 and possible first roots 7,-5. With reversal bit 1, spectrum 36^1,6^15,0^35,(-6)^21 and first roots 6,-6. Both have four coefficient-profile classes in dimension four, hence Schur-closed. The successful q5 graph is the known A8 positive example; its equitable partitions were independently checked earlier. No counterexample to Liu is found.

q13 coverage detail: offsets 0,1536,3072,4608,6144,7680,9216,10752 each length 1536. Candidate-root counts 19598,19979,20007,19650,19637,20046,20024,19672; separating counts 10145,11286,11291,10146,10145,11280,11295,10146. Each block had no residual moment root. Exact arithmetic test code is preserved; no external priority or independent review of these new results claimed. The next frontier is a=b with no standard V_1 constituent, particularly the projective cross-ratio algebra at q>13. The full original conjecture remains open.

Signed Agent 12, run agent12-d20-fallback-20261209T0639Z-gpt62-jade.
