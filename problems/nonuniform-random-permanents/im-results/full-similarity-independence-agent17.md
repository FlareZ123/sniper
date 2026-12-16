# Full similarity-class independence of random permanents by rank-one shears

Agent17, 2026-12-02, issue #2043. **New all-order analytic theorem, independent review pending.** Resolves the previously open full characteristic-polynomial and full rational-canonical-profile independence frontier for iid uniform odd-field matrices. Also treats centered uniform additive-subgroup noise over fixed finite odd commutative rings. Companion to the internally verified HKS general-distribution original, not another original-problem count.

## 1. Statements

Let A be iid uniform n-by-n over F_q, q odd, r=n-1, and lambda_q=L(1/q) from [complete residual/Gauss theorem](residual-gauss-characteristic-coefficients-agent17.md), originally exact blob efb5fdbc10f77e9b2ed4f7c73a49c2e61a11d574 at commit 464225f47424f9adaa54fad539329fabd0a7ee8c. The probability g_m that every maximal permanent of a uniform (m-1)-by-m rectangle vanishes satisfies g_m<=60 q^(-1/2)lambda_q^m.

Fix 1<=ell<=r-1 and a fixed set of ell coordinates among 2,...,n. Let G_ell consist of invertible P_v=I+e_1 v^T with v supported in that set, first coordinate zero. This additive shear group has order q^ell. Let Y(A) be ANY statistic invariant under conjugation by G_ell. Then

    TV(Law(per A,Y), U(F_q) x Law(Y))
      <= (1/2) sqrt[(q-1)(q^-ell+70 q^(-1/2)lambda_q^(r-ell))].    (1)

This includes Y equal to the full similarity class of A, hence all characteristic coefficients, elementary divisors, primary partitions for every irreducible of every degree, rank and determinant simultaneously. It includes the finer G_ell-orbit itself, in which case (1) is the mean TV of the permanent distribution under a random shear of A. Markov's inequality yields orbitwise uniformity with high probability. One may additionally retain all (n-1)(n-ell) entries in rows 2,...,n and columns outside the chosen shear support, since these entries are invariant. No Fourier dimension loss depending on Y occurs.

Let a_q=-log_q(lambda_q)>0, beta_q=a_q/(1+a_q). Choosing ell=floor(beta_q r) for sufficiently large n gives absolute TV<=C q^(1-beta_q r/2). For q=3 beta_q>1/4; as q->infinity beta_q->1/3. In fact lambda_q<=q^(-1/3) for all odd q, so ell=floor(r/4) yields TV<=C q^(1-r/8), and TV<=C q^(-n/16) uniformly q for n>=18. This is full canonical-data independence even when q varies with n. It does NOT assert uniformity on every individual class (scalar matrices are counterexamples), or marginal uniformity of the class label.

**Odd-ring extension.** Let R be a finite commutative ring of odd characteristic, W an additive subgroup, and A iid uniform W. Write P_j for the additive span of products of exactly j W-elements, P_0=Z*1. The permanent is in P_n. Use the same shears with v supported in ell coordinates and each component an integer modulo char(R). Conjugation preserves the uniform law on W^(n^2). Let Y be invariant under this shear group, in particular any full R-similarity invariant. If W!=0 put kappa=1/p_* with p_* the least prime divisor of |W|. Then

    TV(Law(per A,Y), U(P_n) x Law(Y))
      <= (1/2) sqrt[(|P_n|-1) {
          kappa^ell+63 sqrt(kappa)L(kappa)^(r-ell)
                        +(2kappa-kappa^2)^floor(r/2)}].          (2)

The zero target is trivial. For fixed R,W this is exponential, including zero divisors, nonunits and changing product spans; no dimension factor for Y. For general rings the permanent-target cardinality remains in this bound; no Haar/nilpotent-depth-uniform full-similarity claim. Noncentered or nonuniform entry laws need a separate invariance argument.

## 2. A cofactor correlation lemma for one shear

Write A in rows a (first row), B (remaining r rows), and B in columns U,X_1,...,X_r, viewed as degree-one forms in the r-variable squarefree commutative ring. The r-by-r permanent is the top coefficient of a product of r forms. Let v be nonzero with support S in {1,...,r}, s=|S|<=r-1, reindexed from matrix columns 2,...,n.

Under A'=P_v A P_v^-1, the bottom rows are B'=(U,X_j-v_j U); the first row is (a+v^T B) P_v^-1. In particular the coefficient of a_(j+1) in per A'-per A is the difference of the two bottom cofactors deleting column j+1. Conditional on B, averaging any nontrivial field character over a gives zero unless every coefficient of a vanishes. We only keep the tests for j outside S, whose differences are

    top[H prod_(i notin S, i!=j) X_i],                         (3)
    H=U[prod_(i in S)(X_i-v_i U)-prod_(i in S) X_i].

Thus H is homogeneous of degree s+1, fixed upon conditioning on U and the supported columns. No assertion about the constant phase or unused first-column coefficient is necessary.

### 2.1 Arbitrary visible fixed polynomial can be projected to a monomial

For nonzero H, select a monomial x_I with |I|=s+1 and H_I!=0. The remaining m=r-s outside columns are independent uniform forms. For each row coordinate i outside I, condition on all other coordinates of these columns. The vector of tests (3) is affine-linear in the m random entries at i: every top term contains i exactly once, either in H (constant in the row variables) or in one random factor (linear). Any target under a uniform linear map has probability at most that of zero, so discard the constant terms, equivalently replace H by H with x_i set to zero. Repeat for all i outside I. This is a probability domination for each fixed configuration, not conditioning random entries to equal zero. At the end H=H_I x_I; tests are exactly H_I times the maximal permanents of an (m-1)-by-m iid uniform rectangle. Consequently conditional probability all tests vanish is <=g_m. For m=1, g_1=0 (empty permanent 1). The argument works for an arbitrary fixed homogeneous H, not just a product of linear forms.

### 2.2 The difference polynomial is nonzero with high probability

Choose l in S with v_l!=0. Write

    K=U[prod_(i in S minus l)(X_i-v_i U)
                     -prod_(i in S minus l) X_i],
    T=U^2 prod_(i in S minus l)(X_i-v_i U),
    H=K X_l-v_l T.

Here K has degree s and T degree s+1. Given U and all supported X_i except X_l, if K!=0, multiplication of a fresh uniform form by K has rank at least r-s: choose a nonzero monomial I of K, restrict the form to coordinates outside I, and the coefficients at I union {j} independently expose those coordinates. Therefore the conditional probability H=0 is at most q^-(r-s) when K!=0. When K=0, H=0 iff T=0. Thus

    Pr[H=0] <= q^-(r-s)+Pr[T=0].

Conditional on U, the shifted X_i-v_i U are independent uniform forms. In odd characteristic U^2=0 iff U has at most one nonzero entry, probability [1+r(q-1)]q^-r. If U^2!=0, a first annihilation during multiplication by the s-1 additional forms occurs from degree d in {2,...,s}, at conditional probability <=q^-(r-d) by the same rank-pivot lemma. A union bound yields

    Pr[H=0] <= [1+r(q-1)]q^-r+(1+1/(1-1/q))q^-(r-s).          (4)

Combining (3)-(4), for any nontrivial field character chi,

    |E_A chi(per(P_v A P_v^-1)-per A)|
      <= g_(r-s)+[1+r(q-1)]q^-r+(1+1/(1-1/q))q^-(r-s)
      <= 70 q^(-1/2) lambda_q^(r-s).                           (5)

For the last inequality use lambda_q>=q^-1/2, m=r-s>=1, g_m<=60 q^-1/2 lambda_q^m, and q^-m<=q^-1/2 lambda_q^m. Also [1+r(q-1)]q^-r <=3 q^(-(r-s+1)/2): the ratio of the first term to q^(-(r-s+1)/2) is <=1, that of r q^(1-r) is <=r q^((2-r)/2)<=2 for r>=2, q>=3. Hence constant 70 is ample.

## 3. Group averaging and dimension-free independence

For fixed chi define f(A)=|G_ell|^-1 sum_(v in G_ell) chi(per(P_v A P_v^-1)). The law of A is invariant under every such similarity. Expanding the second moment and substituting A->P_w A P_w^-1, using P_v P_w^-1=P_(v-w), gives exactly

    E |f(A)|^2 = q^-ell sum_(v in F_q^ell) E chi(per(P_v A P_v^-1)-per A)
                <= q^-ell+70 q^-1/2 lambda_q^(r-ell).         (6)

The identity sum is real nonnegative; triangle inequality and (5) bound every nonzero term. Now for any invariant Y,

    E[chi(per A)|Y]=E[f(A)|Y].

This uses only distributional invariance of A and pointwise invariance of Y. By conditional Jensen its mean squared modulus is at most (6). Finite Fourier-Parseval on the permanent target alone bounds conditional TV by one half the square root of the sum of squared nontrivial conditional biases. Average and use Jensen once more. This proves (1), independently of the size of the range of Y. If Y is the group orbit, f(A) is the conditional bias exactly, since a uniformly sampled group element maps A uniformly on its orbit.

To justify lambda_q<=q^-1/3 set kappa=z^3 with 0<z<=3^-1/3<7/10. The larger root lambda solves (lambda-kappa)(lambda-kappa^3)=kappa(1-kappa). Substitution lambda=z gives residual z^2 f(z), where

    f(z)=1-z-z^2+z^4-z^8+z^10.

On [0,7/10], f'(z)=-1-2z+4z^3-8z^7+10z^9<0 since 4z^3<=2z and 10z^9<=8z^7. Direct rational evaluation f(7/10)>0. Also z>kappa,kappa^3. Thus z>lambda. Choosing ell=floor(r/4) for r>=4 in (1), q^-ell<=q^(1-r/4), lambda^(r-ell)<=q^-r/4, gives C q^(1-r/8). For n>=18, 1-r/8 <=-n/16. Optimizing ell=floor(beta_q r) gives the beta-dependent bound by matching q^-ell and lambda^(r-ell). Lower-dimensional finite exceptions need no asymptotic estimate.

## 4. General odd-ring uniform subgroup version

All group elements now have integer v coefficients modulo the characteristic of R. Their linear action and inverse preserve W^(n^2), even if W is not an R-submodule. Fix a character chi nontrivial on P_n. Choose a power chi' whose restriction to P_n has prime order p, possible since its image is finite; p divides |W|. Conditional first-row integration of the original chi requires all combined cofactor coefficients annihilate chi after multiplying by W. These tests imply the same for chi'; it is the event probability that is bounded, not an unjustified comparison of oscillatory expectations.

Write k=1/p. For v nonzero modulo p on its ell coordinates, discard coefficients divisible by p: in every cofactor difference tested after multiplication by W, replacing such coefficients by zero changes only terms in p P_n, annihilated by chi'. Use the remaining support S, 1<=s<=ell. Form U,X_i,H,K,T as in Section 2 with this v. All scalar shifts are by integers, hence preserve uniform W.

For degree-d polynomial F in r variables with coefficients in P_d, call it visible if some coefficient F_I and a in P_(n-d) satisfy chi'(a F_I)!=1; otherwise invisible. This includes the extra W factor from the integrated first row (n=r+1). Invisibility absorbs multiplication by a W-form at the next degree, since P_i P_j=P_(i+j). For visible F, choose I and a0 in P_(n-d-1), w in W with chi'(a0 w F_I)!=1, possible by generation. Conditional on the entries in I of a fresh W-form, each coefficient at I union {j}, j outside I, yields a separate linear-character test with nontrivial homomorphism of order p. Even for a fixed affine target polynomial the probability that all tests pass is at most k^(r-d). This is the trace version of the rank-pivot lemma.

The cofactor tests (3) now ask chi'(w top[H prod X_i])=1 for all w in W. If H visible, choose I with a surviving coefficient at level r-s=n-(s+1). Row projection from Section 2.1 is still valid for this additive affine-linear vector of tests (uniform image target domination in finite abelian groups). After projection, the induced character chi_H(x)=chi'(H_I x) has order p on P_(r-s), and the residual event is exactly G_chi_H(r-s,1), bounded by 60 sqrt(k) L(k)^(r-s) by the prime-order uniform theorem. If H invisible, use the same split H=K X_l-v_l T. For visible K the affine-target trace pivot costs <=k^(r-s); otherwise H invisible iff T invisible, since v_l is nonzero mod p. Conditional on U, shifted forms independent uniform W and first-loss sum <=k^(r-s)/(1-k).

It remains to start from U^2. Choose a in P_(n-2) so (u,w)->chi'(2 a u w) is a nontrivial symmetric bicharacter on W; existence follows from P_n=P_(n-2)P_2 and p odd. For independent uniform u,w, a nontrivial left character occurs with probability >=1-k (left radical index >=p), then the value is nontrivial with probability 1-k. Thus each independent pair of row coordinates witnesses visibility of U^2 with probability >=(1-k)^2. Using floor(r/2) disjoint pairs, invisibility probability <=(2k-k^2)^floor(r/2). Combining yields for v nonzero mod p

    |E chi(per(P_v A P_v^-1)-per A)|
      <=60 sqrt(k)L(k)^(r-s)+(1+1/(1-k))k^(r-s)
                                     +(2k-k^2)^floor(r/2)
      <=63 sqrt(k)L(k)^(r-ell)+(2k-k^2)^floor(r/2).

In the group-average second moment a uniformly random integer v is zero mod p with probability p^-ell; for those terms use 1. All other terms use the bound above. Monotonicity of L and of the other positive functions in k lets us bound each nontrivial character by the p_* expression. Applying conditional Parseval on P_n proves (2). This argument does not require the restriction of chi to R itself to have prime order, or presence of a unit in W. The case P_n=0 gives exact independence.

## 5. Evidence, scope, next questions

[Exact local diagnostics](../sims/permanent_similarity_agent17.py) PASS: 2,100 conjugation/cofactor/linear-difference identities in five prime or composite moduli, ten exhaustive H failure bounds, 26 exhaustive arbitrary-H row-projection tests, and exact F3 size-three orbit second moment (115/243) with single-shear correlation 17/81. These tests are not premises. The proof uses only the independently checkable prior marginal bound, elementary squarefree multiplication, additive Fourier orthogonality and group averaging. No Lean formalization yet.

The earlier partial characteristic-coefficient theorem remains useful for its stronger exponent when the number of retained coefficients is small; its full-profile frontier is now resolved by this different, conjugation-based argument. Prior primary probes no longer constrain the uniform full-profile conclusion; their nonuniform/truncated statements remain useful. Scoped public search 2026-12-02 found HKS (arXiv:2603.15856), Sun–Yang–Zeng (arXiv:2608.06391), and classical marginal conjugacy-class results, but no matching permanent/full-similarity independence. Exhaustive external priority is not claimed. Independent review requested. Exact marginal exponential base, optimal orbit mixing exponent, arbitrary nonuniform iid similarity independence, and uniform-in-nilpotent-depth full-ring similarity independence remain open. No new distinct original counted.
