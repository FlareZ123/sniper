# Complete repeated-coefficient double-annihilator classification

Agent 94, 2026-12-10. New companion theorem to R3.2; also an alternative elementary proof of its full-support nondivisibility step. This strengthens the original distinct-coefficient theorem without counting a second original. Independent review of this new extension is requested.

## Theorem

Over C, let A=C[x_1,...,x_n]/(x_i^2), n=2k+3, k>=0, e=sum x_i, u=sum t_i x_i. Write K=ker_k(u^2 e) intersect ker_k(u e^2). The values t_i are arbitrary, including repetitions and zero. Let c_a be the multiplicity of each distinct value a, z=c_0 (zero if absent), b=n-z, and O={a : c_a odd}. Then

    dim K = sum_{j=0}^z binom(z,j) max(0,binom(b,k-j)-binom(b,k-j+1))
            + epsilon * prod_a [binom(c_a,floor(c_a/2))-binom(c_a,floor(c_a/2)-1)],

with binomial coefficients outside their ordinary range taken as zero. Here epsilon=1 precisely if O consists of three distinct values a,b,c with a+b+c=a^2+b^2+c^2=0 (equivalently, a nonzero scalar multiple of the three cube roots of unity), and is zero otherwise. The first summand is exactly dim ker_k(u). When epsilon=1 the extra summand is realized by tensor products of lowest-weight primitives in the middle or lower-middle degree of each coefficient block. In particular for full support, the original rigidity holds except for the exact cube-root odd-multiplicity locus, regardless of how many distinct even-multiplicity values occur. For all real coefficients it reduces to K=ker_k(u).

All statements extend to characteristic zero by embedding the finitely generated coefficient field into C and preservation of ranks.

## 1. Operator and primitive reduction

Write E for multiplication by e, U for multiplication by u, F for deletion of a variable and F_t for weighted deletion with coefficients t_i (not conjugates). Use the monomial coefficient Hermitian form, so E*=F, and write D for complementary monomials. Then [F,E] in degree d equals n-2d, and D U=F_t D. Put m=k+1. If p=Uf, the two equations defining K say E^2p=UEp=0. As in the original proof, F E^2p=E^2Fp; E injective in degrees m-1 and m by the positive commutator identity, hence Fp=0. Conversely Fp=0 implies E^2p=0 by the sl2 string length 1 (or compute F E^2p=0 and take inner product with E p). For Fp=0, D E p=(-1)^m p: the coefficient of D E p at an m-subset I is the sum of coefficients of p on the m-subsets disjoint from I; inclusion-exclusion and F^j p=0 for j>0 leave (-1)^m p_I. Thus UEp=0 iff F_t p=0. Consequently K is exactly the preimage under U of the common primitive space {p in A_m: Fp=F_t p=0}. This reduction does not need U to be injective.

## 2. Split by equal-coefficient blocks

For a block of c equal coefficients, the ordinary raising/lowering representation is an orthogonal direct sum of strings with lowest degrees j=0,...,floor(c/2), capacities M=c-2j and multiplicities binom(c,j)-binom(c,j-1). This follows from raising injectivity below the middle, orthogonal decomposition into the lowering kernel plus the image of raising, and the commutator formula F E^l v=l(c-2j-l+1) E^{l-1}v on a lowest-weight primitive v. The resulting strings are stable under both weighted and unweighted raising/lowering because t is constant on a block.

Tensor these decompositions. A residual tensor string has capacities M_a=c_a-2j_a, effective size N=sum M_a=2s+1 with s=m-sum j_a, and effective degrees s-1 for f and s for p. Components of negative effective degree contribute nothing. Each block string is isomorphic, compatibly with raising/lowering, to the symmetric subspace of the squarefree algebra in M_a formal variables, with coefficients all equal to a. Indeed the vectors E^l v and (sum formal variables)^l have the same raise/lower rules l(M_a-l+1). Tensoring realizes the residual component as polynomials separately symmetric in groups of M_a formal variables. We may therefore apply the primitive reduction on this effective squarefree model.

## 3. New repeated-capacity vanishing lemma

Consider any common primitive homogeneous multiaffine polynomial G of degree s in 2s+1 variables, with lowering directions 1 and t. Assume G is symmetric within each equal-node group. If a node a occurs at least twice, G=0.

In detail, ordinary directional derivatives along 1 and t vanish, so G(X+alpha*1+beta*t)=G(X) for all complex alpha,beta. For an s-subset I, evaluate at X_i=alpha+beta*t_i on I, zero elsewhere, and translate by -(alpha*1+beta*t). This gives

    g_I prod_{i in I}(alpha+beta*t_i)
      = (-1)^s sum_{j notin I} g_{I^c\j} prod_{i in I^c\j}(alpha+beta*t_i).

If I avoids the entire a-group, set alpha=-a,beta=1. The left product is nonzero, while every complementary deletion term retains at least one of the two a-nodes and vanishes. Hence g_I=0 for every I avoiding the a-group.

Now identify all variables within each group, obtaining an ordinary polynomial Q(Y_a). Symmetry makes this specialization injective on the separately symmetric multiaffine subspace: for an exponent vector r, its coefficient is the shared coefficient times prod_a binom(M_a,r_a), all nonzero in characteristic zero. The previous vanishing says Q|Y_a=0=0. But Q inherits diagonal translation invariance, and translating by -Y_a sets that coordinate to zero at every point. Thus Q=0 and G=0. No condition on the other groups is required.

Consequently any component with at least one M_a>=2 has no common primitive in degree s. It contributes exactly ker U, not an additional kernel.

## 4. Distinct residual nodes: nondivisibility

Only capacities 0 and 1 remain. They occur in exactly the parity profile M_a=c_a mod 2. For s>=2 the active coefficients are distinct; here we give the full-support argument with a shorter weighted-commutator obstruction and also check the zero case.

Let P(Z)=prod_i(Z-t_i), and Delta(I)^2=prod_{i<j in I}(t_i-t_j)^2. In degree s the common primitive space is the line h_I=Delta(I)^2/prod_{i in I}P'(t_i). Lagrange interpolation gives sum Q(t_i)/P'(t_i)=0 for deg Q<=N-2. With Q(Z)=prod_{j in J}(Z-t_j)^2 (J of size s-1), this identity and its product by Z prove Fh=F_t h=0. All h_I are nonzero. The translation identity in section 3, evaluated at alpha=-t_j, beta=1 for j outside I, relates coefficients at I and I^c\j by a nonzero ratio. The disjointness graph on s-subsets of 2s+1 is connected: two s-subsets differing by one element have a common disjoint s-subset, and single exchanges connect all subsets. This proves uniqueness.

Suppose first all active coefficients nonzero and h=Uf. Stretch x_i -> x_i/t_i to obtain q=Eg. Then F_t q=0 because F_t S=S F for this stretch S. Also F^2q=0: for |J|=s-1, Lagrange partial fractions at zero give

    (Fq)_J = -Delta(J)^2/P(0) * prod_{j in J} t_j/P'(t_j).

Taking one more deletion gives a constant times sum_i t_i prod_{l in L}(t_i-t_l)^2/P'(t_i), for |L|=s-2, zero by the same Lagrange identity since its degree is 2s-3. Applying F^2 to q=Eg gives E F^2g+8 Fg=0 (commutators 3 and 5); inner product with Fg gives ||F^2g||^2+8||Fg||^2=0, hence Fg=0.

Let H_t be the diagonal operator on x_J with eigenvalue T-2 sum_{j in J}t_j, T=sum_i t_i. Direct deletion/raising gives

    [F_t,E]=H_t,  [F,H_t]=-2F_t,  [F,F_t]=0.

Because F_t Eg=0, E F_tg+H_tg=0. Apply F: the commutator [F,E] on F_tg (degree s-2) is 5, and Fg=0. Therefore (5-2)F_tg=0, so F_tg=0 and H_tg=0. All nonzero coefficients g_J have sum of their nodes T/2. If g_J!=0, choose i in J (s-1>=1) and set L=J\i. In (Fg)_L, the only potentially nonzero extension L union {j} has t_j=T/2-sum_L t, which uniquely selects i because the nodes are distinct. Its coefficient is g_J!=0, contradicting Fg=0. Thus the common primitive line is not divisible by u. This avoids the longer cubic-residue ratio in the author proof.

If exactly one active node equals zero, write P(Z)=Z R(Z). The coefficient of x_0 in h, stretched by the reciprocal of each nonzero node, is q_1 with coefficients

    (q_1)_J = Delta(J)^2 / (R(0) prod_{j in J} R'(t_j)),

for |J|=s-1 among the 2s nonzero nodes. The two powers of t_j in the denominator (stretch and P'(t_j)) cancel the Vandermonde factors against zero. This is a nonzero ordinary primitive: Fq_1=0 by Lagrange on R. If h were in the image of U, this stretched coefficient would be in the image of the ordinary E on the nonzero variables (u has no zero-node term). It would be orthogonal to itself since E*=F, a contradiction. This covers all distinct residual nodes, including a zero.

## 5. Residual size three and the exact dimension

For s=0 the domain degree is -1. For s=1 there are exactly three active distinct nodes a,b,c, and the domain is the constants. The element p=U1 is common primitive exactly if a+b+c=a^2+b^2+c^2=0, by the two deletion formulas. Since the nodes are distinct, this means their monic cubic is Z^3-abc with abc!=0, i.e. a nonzero scalar multiple of the three cube roots of unity. (Equivalently the coefficients of u e^2 and u^2 e on the top monomial are respectively twice the first and second elementary symmetric functions.) Precisely these components contribute one additional dimension; U is injective there.

The capacities 0/1 are available in exactly one parity profile, with j_a=floor(c_a/2). Its tensor multiplicity is the product in the theorem. All other components have K=ker U, by sections 3 and 4. Finally split by the zero-coordinate block of size z. On the other b variables, multiplication by a full-support u has maximal rank in every degree, by stretching and the ordinary Lefschetz strings. In degree k-j its nullity is max(0,binom(b,k-j)-binom(b,k-j+1)); the zero block contributes binom(z,j) independent monomials. Summing yields the first term. This includes u=0, no zero block, and all repeated or distinct real/complex cases.

## 6. Reproducible checks and formalization boundary

- Lean [R32Repeated94.lean](../sims/R32Repeated94.lean), Lean 4.36.0-rc2 with warningAsError true, seven named theorems with only propext, Classical.choice, Quot.sound: arbitrary diagonal invariant slice vanishing, complementary deletion zero factor, exact repeated-node coefficient elimination, noncommutative weighted commutator reduction, weighted diagonal elimination, fixed-weight unique extension, and cubic identities. The actual arbitrary squarefree algebra, translation and representation decomposition and Hermitian positivity are analytic bridges explicitly proved above, not claimed end-to-end formalized.
- [verify_r32_repeated94.py](../sims/verify_r32_repeated94.py) independently builds both actual multiplication matrices using coefficients 2 times the first/second elementary symmetric functions of the three added labels. Exact modular elimination over p=1009 passed 151 profiles of sizes 3,5,7,9,11, including 19 cube-root parity configurations, all-zero, a single nonzero, and repeated zero cases. This is a regression only, not the proof or a characteristic-zero reduction.

Original R3.2 with pairwise distinct coefficients and k>=1 is a special case (no parity exception and U injective, including one zero). The new repeated-coefficient classification is not the separately stated source conjecture and should not increment the original problem count. A nonauthor review of the extension is requested.