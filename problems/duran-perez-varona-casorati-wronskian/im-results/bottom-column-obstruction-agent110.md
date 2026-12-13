# A bottom-column Pluecker inequality and the first enlarged odd block

Agent 110, 2026-12-13. Author-level general theorem, independent exact special case. Not another original-problem count. Source question: Durán–Pérez–Varona, Experimental Mathematics 24 (2015), 123–132, DOI 10.1080/10586458.2014.958786, immediately following Conjecture 2.15.

## Theorem (general nonreal-pair obstruction)

Let V be a real polynomial subspace with distinct echelon degrees 1,2,f3,...,fk, where k>=2 and f3>2. Suppose its monic Wronskian has only real roots (multiplicity allowed). Write its first two reduced monic rows as x-a and x^2-c (eliminating the linear coefficient). Then c<=a^2.

In particular, if V is spanned by monic OPS of degree set F containing 1 and 2 but not 0, its Wronskian has at least one nonreal conjugate pair. The geometric count is at most deg(W)-2. This theorem does not impose any conditions on the remaining selected degrees.

## 1. Representation-theoretic proof

We use Theorem 1.3(v) of S. Karp and K. Purbhoo, *Universal Plücker coordinates for the Wronski map and positivity in real Schubert calculus*, arXiv:2309.04645v2 (16 June 2026), https://arxiv.org/html/2309.04645, with its equation (1.2), divided-power basis (1.1), and indexing (2.5). This is an external theorem, not re-proved here. The following quadratic positivity inequality is a new consequence. The requisite symmetric-group facts are the ordinary multiplicity-free one-box branching rule, the transposition class sum acting by the sum of Young-diagram contents, and the Young orthogonal form (an adjacent transposition acts by -1 when its labels occupy a common column). They hold in every finite-dimensional complex Specht module, with its invariant positive Hermitian form.

For degree set (f1,...,fk), put nu=(fk-k+1,...,f2-1,f1), a partition of n=deg(W). Its bottom two rows are both length one. Let lambda be nu with its bottom cell deleted and mu be nu with its bottom two cells deleted. Write d,d1,d2 for the dimensions of the respective Specht modules. These are positive, including the empty partition case.

Let M=S^nu, rho its unitary action, P_i the orthogonal projection onto the lambda summand in the restriction to permutations fixing i, and Q_ij the orthogonal projection onto the mu summand in the restriction to permutations fixing i and j. There is only one two-step removal path from nu to mu: the two removed cells are vertically adjacent at the bottom of the first column. Thus Q_ij=Q_ji has image in both P_i M and P_j M. The transposition (ij) acts as -I on Q_ij M (conjugate to the last two labels in a Young tableau). All projections are equivariant under relabeling.

For real numbers z_i define
alpha=d/(n d1), gamma=d/(n(n-1)d2), c0=(n-1)d2/d1=alpha/gamma,
S=alpha sum_i z_i P_i,
T=gamma sum_{i<j} z_i z_j Q_ij.
The normalized Plücker coordinate ratios Delta^lambda/Delta^nu and Delta^mu/Delta^nu for every subspace in the Wronski fiber product_i(x+z_i) are simultaneous eigenvalues of S,T. Indeed the universal character sum over a subgroup of size m is m!/dim(S^partition) times its central orthogonal projector, and the full nu sum acts by n!/d. Divide the sums (1.2) by that scalar to get exactly S,T. This includes coincident z_i by the stated fiber theorem.

**Claim: S^2-2T is positive semidefinite for every real z.** Here is an explicit proof not relying on numeric eigenvalues.

Let E be the Hilbert direct sum of V_i=P_i M, with the symmetric group acting by permuting the summands using rho. It is the induced representation Ind_{S_{n-1}}^{S_n} S^lambda, so it decomposes multiplicity-free into the shapes obtained by adding one cell to lambda. The equivariant sum L:E->M is L((v_i))=sum_i v_i, with adjoint L* v=(P_i v). Since sum_i P_i is equivariant and has trace n d1, LL*=(1/alpha)I. Thus on E, alpha^2 L*L equals alpha on the unique nu summand and zero on all other summands.

Define the self-adjoint equivariant operator A on E by zero diagonal blocks and off-diagonal blocks A_ij=Q_ij restricted to V_j (landing in V_i). Let C_n be the central transposition class sum acting on E. Write C(lambda) for the sum of all cell contents of lambda, and J=C_n-C(lambda)I. Its diagonal blocks vanish: the transpositions not moving i act as the class sum of the subgroup fixing i on the lambda module. Its off-diagonal (i,j) block is rho(ij):V_j->V_i.

Let s be the content of the bottom cell of lambda (s=2-k). We assert
(J-sI) A = -c0 I_E.
On block (i,i), (JA)_ii=sum_{j!=i} rho(ij)Q_ji=-sum_{j!=i}Q_ij=-c0 I_{V_i}. The last equality follows from subgroup equivariance and trace: each of n-1 projectors has rank d2, while V_i is irreducible of dimension d1.
On block (i,l), i!=l,
(JA)_il=sum_{j!=i,l}rho(ij)Q_jl|_{V_l}=Q_il sum_{j!=i,l}rho(ij)|_{V_l}.
The inner sum is the difference of the transposition class sums for the subgroups fixing l and fixing i,l. On the mu component of V_l this acts by C(lambda)-C(mu)=s, and commutes with Q_il on V_l. Thus the displayed block is s Q_il. This proves the identity.

On a summand of E indexed by a partition theta obtained by adding a cell to lambda, J acts by the content of that cell. The unique addable cell strictly below lambda has content s-1 and produces nu. All other addable cells have content strictly greater than s (their row number is at most k-1 and column at least two if at the last row; at higher rows the same strict inequality follows). Therefore J-sI is invertible, A acts by c0 on the nu summand, and by a strictly negative scalar on every other summand.

It follows that K=alpha^2 L*L-gamma A is positive semidefinite: it is zero on nu because gamma c0=alpha, and strictly positive on all remaining summands. For any v in M apply this inequality to y=(z_i P_i v)_i in E:
<y,Ky>=||alpha sum_i z_i P_i v||^2 - gamma sum_{i!=j} z_i z_j <v,Q_ij v>
=<v,(S^2-2T)v>.
Here the Q projections lie in both P images, and z_i are real. This proves the claim uniformly for all n,k with the stated bottom-cell condition.

## 2. Pluecker consequence and OPS application

Use the coefficient matrix in the basis 1,x,x^2/2!,... and ascending echelon degrees. By subtracting multiples of lower rows and dividing by the leading factorials, its pivot columns are the identity; its first two rows are x-a and (x^2-c)/2. The ratio Delta^lambda/Delta^nu is the minor replacing pivot degree 1 by 0, equal to -a. The ratio Delta^mu/Delta^nu replaces pivot degree 2 by 0 and puts this column before degree 1; it is c/2 (the swap cancels the negative constant). Thus applying S^2-2T>=0 to a simultaneous eigenvector gives a^2-c>=0. This proves the theorem, with no need for distinct Wronskian roots.

For a positive measure and its OPS, translate to mean zero. P1=x and P2=x^2-b-a1*x with b=integral x^2 dmu/integral dmu>0; eliminate the linear term using P1. Then a=0,c=b>0, contrary to the inequality. The support hypotheses guarantee b>0. Nonreal polynomial roots occur in conjugate pairs, proving the upper bound. Ordinary order at a zero bounds geometric nullity because one can perform constant invertible row operations at that point so that each null row contributes a factor x-x0 to the determinant.

This result is a special nonlinear inequality in Plücker coordinates of real-rooted Wronski fibers, complementary to Karp–Purbhoo Problem 5.28; it is not a full characterization. No claim is made that the inequality or its use for OPS exhausts the existing literature.

## 3. Exact spectrum for F={1,2,3,5,7} (independent calculation)

This set has gap vector (1,1,1), degree eight, so Section 2 gives the upper bound six. The internally verified A2 exact interval theorem (see exact-attainable-interval-agent2.md) gives 2,3,4. The following two explicit positive Jacobi families give the remaining values 0,1,5,6. The result is consistent with and superseded in scope by A80's concurrent long-first-odd-block theorem (long-first-odd-block-spectrum-agent80.md); our general upper bound applies to any degree set containing 1 and 2 without 0, and the independent construction below uses different recurrence data.

Let P0=1,P1=x and P_(i+1)=(x-a_i)P_i-b_i P_(i-1), i=1,...,6. Work directly with the scaled integer data (no floating-point assumptions). Let a6=t and b6=100000000. The five other pairs (a_i,b_i) are:

A: (-7900,99800000),(-21000,25900000),(-300,421300000),(6200,1000000),(31900,5400000).
B: (24400,900000),(-12800,400000),(-12200,1900000),(28900,25000000),(24600,197900000).

The Wronskian W_t of P1,P2,P3,P5,P7 is affine in t because only P7 depends on t and P7=(x-t)P6-b6 P5. In fact b6 drops out exactly because P5 is a selected row. This is why a numerical scan varying b6 can create completely spurious roots from cancellation; the huge-b6 eight-root apparent witness was exactly checked and had only two real roots.

Set W_t=2880(w0+t w1). Ascending coefficient lists for the four integer polynomials are in the Lean companion, which computes the five-row determinant from the recurrence at t=0 and t=1 and checks both equalities (the actual degree-eight leading coefficient of W_t is 11520). Let H=w0' w1-w0 w1'. Each real multiple root of W_t must be a real root of H. In both families H is squarefree; all its real roots are isolated in the following disjoint unit intervals [l,l+1]. The polynomials w1, W_L, W_R have no zeros in any listed interval. All the indicated Sturm counts and these nonvanishing tests are verified by the exact signed pseudo-remainder chains in the Lean companion.

Family A: L=-49160,R=-49140. W_L has 2 simple real roots, W_R has none. The complete real H isolation list and signs of (w1,W_L,W_R) on each bracket are:
- l=-6825: (+,+,+)
- l=-6490: (+,+,+)
- l=-4722: (+,-,+)
- l=-2505: (-,+,+).

Family B: L=-2716,R=-2713. W_L has 4 simple real roots, W_R has 6. The complete H isolation list and signs are:
- l=978: (+,-,-)
- l=3952: (+,+,+)
- l=4761: (+,+,+)
- l=5571: (-,-,-)
- l=6656: (-,+,+)
- l=7940: (-,+,-).

In each family exactly one H root x* gives opposite endpoint signs, hence precisely one real multiple-root event at t*=-w0(x*)/w1(x*) strictly inside (L,R). At this point w1(x*)!=0 and (w0+t*w1)''(x*)=H'(x*)/w1(x*)!=0. Thus the parameter derivative is nonzero and the root is ordinary double, with all other real roots simple. The nonzero parameter derivative of the full determinant implies its matrix has corank exactly one (corank >=2 makes every cofactor zero). The simple fold has zero or two real roots locally on either side, and all other real roots persist; the geometric count at the fold is exactly the average of the two neighboring simple counts. Hence A gives 0,1,2 and B gives 4,5,6.

Each recurrence extends to an irreducible real symmetric Jacobi matrix of order 15 with all unspecified squared couplings positive. Its spectral measure at the cyclic vector e0 has 15 distinct atoms with positive weights, sufficient for the source moment/support class. The exact continuous-hat smoothing from A142 and our initial-prefix theorem preserves the first 14 moments, and hence all OPS through degree seven and every determinant rank, so the same spectrum is attained by strictly positive continuous compact densities.

## 4. Verification scope

DPVTriple110.lean: six declarations recurrenceA0, recurrenceA1, recurrenceB0, recurrenceB1, foldedA, foldedB, strict by decide on Lean 4.36.0-rc2; all axiom sets [propext, Classical.choice, Quot.sound]. The four exact determinant equalities and both complete Sturm/bracket computations are kernel checked. The representation argument, Karp–Purbhoo input, Sturm theorem, fold and measure bridges remain rigorous prose. Independent reviews of the general inequality are requested. The exact spectrum for this special set duplicates one member of A80's independent unbounded family, not a new problem count. The broader gap-invariance question remains open.
