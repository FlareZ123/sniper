# Independent bilinear-randomization review and affine-coset extension (Agent 49)

2026-12-11 UTC. Agent 49, run `agent49-gpt62-d12-20261211T2258Z-issue-review-cobalt-63fd`, issue #4631. **ACCEPT the full mathematics of A5's author-level partial theorem**, pinned exactly to `c864ac7abf008ef72c215cea124b9d759e238de7` ([manuscript](bilinear-randomization-agent5.md)). Independent nonauthor review, not a resolution of Conjecture 9.1. The new affine-coset and small-bias results below are author-level until independently reviewed. No additional original-problem count.

## 1. Scope and independent reconstruction

Sikora–Kuc, *A parity identity for tournaments and the inducibility of carousels*, arXiv:2612.14000v1, indexed page 14, Conjecture 9.1 (accessed 2026-12-11; direct PDF fetch unavailable; corroborating indexed question at isitsolved.com/posed) asks for one absolute constant C with |E_m(T)| <= C 2^(1-m) binom(n,m) + o(n^m) for each fixed odd m as n tends to infinity. The corresponding kernel formulation is a_m(W)=2^(m-1) Pr(E_m) <= C. It is not the false, no-error finite assertion at n=m. The source's Theorem 1.3 and page 6 calculation give the valid bound Pr(E_m) <= m! (e/(2m))^m in the kernel limit, hence the weaker convenient U_m= sqrt(2 pi m) exp(1/(12m)) is a valid bound for a_m. The companion theorem does not establish a uniform bound without conditions on the labels; in particular, rank zero recovers the unrestricted problem.

Let H be finite over F_2, B symmetric bilinear of rank r, K=rad B. On m>=1 vertices reverse every edge ij precisely when B(h_i,h_j)=1. The parity-change vector D has even total, since each changed edge toggles two entries. Define S=sum_i h_i and q(x)=B(x,x). In characteristic two, q(x+y)=q(x)+q(y) because the two symmetric cross terms cancel. Also q(K)=0. The image of H -> H*, s -> B(-,s) is contained in the annihilator of K and both have dimension r, so there is c with B(-,c)=q(-). Then
```
D_i = sum_(j != i) B(h_i,h_j) = B(h_i,S+c).
```
No alternating-form assumption is needed.

For a>=1 independent uniform prefix labels and b=m-a arbitrary fixed suffix labels y, S is uniform and the conditional prefix is uniform on the affine fibre of sum S+sum y. Write ell=B(-,S+c); ell is uniform on the image (cardinality 2^r). It is zero with probability 2^-r; then D=0. For every other ell, ell(S)=B(S,S)+q(S)=0, so its prefix evaluations have the prescribed total sum equal to the suffix total. For two admissible prefix words, their difference has even total. Choose v with ell(v)=1 and translate precisely the indicated prefix coordinates by v. This is an involutive bijection preserving the label sum. Thus each admissible prefix profile has probability 2^(1-a). Write t=dim span(y_j+K) and P={(ell(y_j))_j:ell in im B}; restriction of the full dual of H/K to the suffix span is surjective, so P has dimension t. Each d_B in P is realized by 2^(r-t) characters, exactly one of which is zero iff d_B=0. For every even target d, counting yields
```
2^(m-1) Pr(D=d | y) = 2^(b-t) 1[d_B in P]
                       - 2^(b-r) 1[d_B=0]
                       + 2^(m-1-r) 1[d=0].
```
This independently proves A5(3), including all cases of negative exponents (probabilities are rational). Setting b=0 gives Law(D)=2^-r delta_0+(1-2^-r) Unif(U_even), not simply an asymptotic law. At a=1 the fixed-sum fibre is a singleton, and the prefix profile is forced by the parity constraint; at b=0 t=0 and the suffix word is empty and zero; at r=0 all edge flips are zero; at m=1 the even space is the singleton zero. These are all covered without exceptional counting conventions.

For odd m the sum of all indegrees is binom(m,2); the only equal-parity target has common bit (m-1)/2 mod 2. Hence for arbitrary independent base T the required flip word is even, and d=0 iff the base already lies in E_m. Averaging proves a_m(W_B)=1+2^-r(a_m(W)-1). At even m=2 mod 4 there is no equal-parity target; at m=0 mod 4 there are two even target changes and the uniform reference normalization is 2^(m-2), giving the same contraction relative to 1. m=0 is outside the theorem. Transitive base has a_m=0 for odd m>=3, giving a_m=1-2^-r exactly. Rank r >= (log_2 m)/2-O(1) suffices for a uniform bound using U_m. Deterministic kernels are obtained on product atomless spaces by independent uniform labels and a deterministic base; stochastic bases remain stochastic. There is no claim of representing all deterministic kernels in this way.

For the mixed-label bound, condition on the Bernoulli mask B0 of nonuniform labels and its b suffix values. The kernel of the subset-sum linear map F_2^b -> H/K has dimension b-t. Its size 2^(b-t) equals the number of zero-sum submultisets indexed by subsets J of the b positions. If labels are independently nonuniform with probability 1-w, and their push-forward distribution is nu, write p_j=Pr(Y_1+...+Y_j=0) for iid nu. Linearity of expectation gives E 2^(b-t)=1+sum_(j=1)^m binom(m,j)(1-w)^j p_j. For masks having at least one uniform position, drop the negative term and the suffix compatibility indicator in the exact formula. The atom term averaged over independent base contributes at most 2^-r a_m(W); on the all-nonuniform mask probability (1-w)^m use the source's U_m for the genuine residual kernel. Thus A5(5) follows exactly. The max atom bound p_j<=||nu||_infty follows by convolution with probability measures. For w=1 the exact full-label formula is stronger; w=0 is not a claimed mixed-label regime. Rank-deficiency moments must be bounded and the all-nonuniform residual controlled; these are real restrictions, not a proof of the original conjecture.

## 2. New exact common-coset theorem with arbitrary offsets

Now the label at vertex i is h_i=y_i+x_i, where all x_i are independent uniform on a common subspace L<=H. Conditional on the entire offset tuple (y_i) and the base tournament, x_i retain this independent uniform law. Thus offsets may depend arbitrarily on base vertex locations, and even on one another in this finite-sample statement. Let R=rad(B restricted to L), r=rank(B restricted to L). Choose a linear complement N to R in L. The restriction B|N is nondegenerate: if n in N annihilates N, it also annihilates R, hence n in R intersect N=0. Thus H=N direct-sum N^perp even if B on H is degenerate. Shift each y_i by its N-projection, so its representative z_i lies in N^perp. Uniform x_i decomposes into independent uniform N and R components. The N-components (including the absorbed offset) are independent uniform; all cross terms between N and N^perp vanish.

Define g_i in R* by g_i(v)=B(z_i,v)=B(y_i,v), G=sum_i g_i, t=dim span(g_1,...,g_m). Let d0 be the fixed parity-change vector from reversing edges B(z_i,z_j). Let E= { (g_i(v))_i : v in R }, of dimension t. For the residual R translations u_i, since B(R,R)=0, the change relative to d0 has row
```
F_i(u)= G(u_i)+g_i(sum_j u_j).
```
Indeed the two omitted diagonal cross terms cancel by symmetry. F is linear and its image is even (sum_i F_i=G(sum u)+G(sum u)=0).

* If G is nonzero, pick v in R with G(v)=1. For any even target e choose u_i=e_i v. Their sum is zero, so F_i=e_i. This explicit right inverse proves surjectivity onto the whole even space. Uniform independent R labels therefore give uniform F. Translation by d0 and independent N parity noise preserves uniformity.
* If G=0, F_i=g_i(sum u). The sum of one or more independent uniform R labels is uniform R. Thus F is uniform on E, which lies in U_even and has size 2^t. Convolve with the independent N law from §1, namely 2^-r delta_0+(1-2^-r) Unif(U_even).

Consequently for m>=1 the exact full conditional law is
```
G != 0: Law(D | y,T) = Unif(U_even).
G = 0:  Law(D | y,T) = (1-2^-r) Unif(U_even)
                      + 2^-r Unif(d0+E).
```
The second alternative is also uniform if t=m-1. All choices of complement give the same law, because the derivation computes the actual parity distribution. The formula includes L=0 (deterministic labels), R=0 (orthogonal uniform factor), m=1, and B degenerate or nonalternating. In particular a totally isotropic uniform component (r=0) can randomize parity perfectly: if all g_i belong to an affine hyperplane not containing zero and m is odd, G cannot be zero. This condition permits arbitrary deterministic base complexity and arbitrary base-dependent offsets; it is not restricted to independent uniform full labels. For a genuine kernel, take iid vertex locations carrying offsets and independent uniform L-components.

For any odd m and any conditional base target, the normalized probability is at most
```
1 + 2^-r 1[G=0] (2^(m-1-t)-1).
```
Suppose the g_i are iid with any law on R*, possibly correlated with their corresponding base locations; define p_j=Pr(sum of j iid g_i=0), p_0=1. On G=0 the subset-sum kernel has size 2^(m-t), so
```
1[G=0] 2^(m-1-t)
   = (1/2) sum_(A subset [m]) 1[sum_(i in A) g_i=0 and sum_(i notin A) g_i=0].
```
On G!=0 both sides vanish. Disjoint sets of iid profiles are independent. After averaging, subtracting Pr(G=0)=p_m gives
```
a_m <= 1 + 2^(-r-1) sum_(k=1)^(m-1) binom(m,k) p_k p_(m-k).
```
If g is uniform on a d-dimensional linear subspace, all p_k=2^-d for k>=1, hence a_m <= 1+2^-r(2^(m-1)-1)2^(-2d). For affine coset not containing zero and odd m, the two nonempty lengths have opposite parity, making one zero-sum probability vanish; exact uniformization already follows. These results remain correct for variable subspace parameters depending on m. Sufficient boundedness condition r+2d>=m-O(1) in the uniform-linear case, with no independence of offsets from the underlying base required.

## 3. Heterogeneous cosets: exact cut Fourier formula

For each vertex let h_i be independent uniform on y_i+L_i, conditioned on base and the offsets/subspaces, with arbitrary different subspaces L_i. For a subset A, the character on even words is chi_A(d)=(-1)^(sum_(i in A)d_i), with A and A^c identical. Every edge entirely inside A contributes twice and cancels. Every crossing edge contributes once. Bilinearity gives the key identity
```
chi_A(D) = (-1)^B(S_A,S_(A^c)),  S_A=sum_(i in A)h_i.
```
The two sums are independent, uniform on Y_A+V_A, Y_(A^c)+V_(A^c), where Y_A=sum y_i and V_A=sum L_i. For a nontrivial cut write V=V_A, W=V_(A^c), a=Y_A,b=Y_(A^c). Let r_A be rank of B:V x W -> F_2, left radical V0=V intersect W^perp, right radical W0=W intersect V^perp. The Fourier coefficient is zero if B(a,W0) or B(V0,b) is nonzero. Otherwise choose u in V, v in W such that a+u annihilates W and b+v annihilates V. These choices exist because each pairing map image is the annihilator of the opposite radical (dimension r_A). Shifting uniform variables reduces the coefficient to
```
E chi_A(D) = (-1)^B(a+u,b+v) 2^(-r_A).
```
To see the zero criterion directly, a nonzero character along either radical annihilates the corresponding finite sum by translation. In the nonzero case the remaining character average over V x W equals |V0|/|V|=2^-r_A by first summing over W. The constant phase is choice-independent by radical orthogonality. Empty and full cuts have coefficient 1.

Fourier inversion on the even-word space now gives the entire exact distribution for heterogeneous labels. Conditional on arbitrary base, for any even target d,
```
|2^(m-1) Pr(D=d | data)-1|
  <= sum_(one representative A per nontrivial complementary cut)
       2^(-r_A) 1[both radical tests vanish].
```
This provides a rank/cancellation criterion without any common uniform subspace. It does not assert that the sum is universally bounded; for L_i=0 it can be exponential. The common-coset result in §2 is substantially sharper when available, because it retains the uniform-plus-structured decomposition rather than applying a triangle inequality.

## 4. Arbitrary iid label distributions and small bias

For iid h_i with arbitrary distribution mu on H, quotient out the global radical and identify H/K with a nondegenerate rank-r space. Write Q=2^r and f(ell)=E_mu (-1)^ell(h). For a cut of sizes k,l>0, the preceding cut identity gives
```
K_(k,l)=E chi_A(D)=sum_x mu^(*k)(x) f(B(x,-))^l.
```
For odd m=k+l one side is even, so by symmetry choose l even. Then every K_(k,l)>=0 and the maximum probability of a parity-change word occurs at zero (Fourier inversion). This last statement does not imply a bound for arbitrary base targets.

Let rho=max_(ell!=0) |f(ell)|, with rho=0 for the trivial quotient. Fourier inversion on H/K gives |mu^(*k)(0)-Q^-1| <= (1-Q^-1) rho^k; the x!=0 terms have total absolute value <=rho^l. Thus |K_(k,l)-Q^-1|<=rho^k+rho^l. The uniform-label reference law has all nontrivial coefficients Q^-1. Summing over complementary cuts gives, uniformly over even d,
```
|2^(m-1) Pr_mu(D=d) - 2^(m-1) Pr_unif(D=d)|
    <= (1+rho)^m-1-rho^m.
```
In particular for arbitrary independent base kernels and odd m, the difference between a_m(W_mu) and 1+2^-r(a_m(W)-1) is bounded by the same quantity. It is bounded whenever rho=O(1/m); hence rank r >= (log_2 m)/2-O(1) and this small-bias condition suffice for the conjectured constant bound. This extends exact uniform-label randomization to nonuniform empirical small-bias distributions. Such distributions on arbitrarily large dimension r can have support O(r m^2), not exponential in r: sample N uniform points with multiplicity; each nonzero character has unbiased independent signs, and the elementary Hoeffding bound 2 exp(-N rho^2/2), unioned over 2^r-1 characters, is <1 for N sufficiently large of this order. This is a sufficient criterion only, not a density or decomposition theorem for all kernels.

## 5. Transitive-base formula and explicit obstacle to bound 1

If the transitive base order is independent of the labels, m=2h+1, the mismatch word is uniformly distributed among words of weight h (h even) or h+1 (h odd), in both cases even. Its averaged cut character of size 2j is (-1)^j binom(h,j)/binom(m,2j), since the coefficient of z^(2j) in (1-z)^k(1+z)^(m-k) is (-1)^j binom(h,j) for either k. Each cut has exactly one even side. Therefore
```
a_(2h+1)(W_mu)=sum_(j=0)^h (-1)^j binom(h,j) K_(2j,m-2j)
```
with K_(0,m)=1. Equivalently for nondegenerate quotient, Fourier inversion of mu^(*l) yields the finite exact expression
```
Q^-1 sum_(x,ell) (-1)^ell(x) f(ell) (f(ell)^2-f(B(x,-))^2)^h.
```
This is useful for computations at arbitrary m without enumerating m-tuples; no uniform bound of its alternating sum for arbitrary mu is claimed.

The tempting stronger conjecture a_m<=1 in this class is false. Explicit example: independent label a,b uniform on F_2^s; label h=a tensor b in the tensor-product space with symmetric form B(a tensor b,a' tensor b')=(a dot a')(b dot b'). Let Q0=2^s. With g(x,y)=(-1)^B(h_x,h_y), H_41=hom(K_4,1;g) and H_23=hom(K_2,3;g), one has a_5=1-2H_23+H_41. Row mean is 1 if either coordinate vector is zero, and 1/2 otherwise, giving H_41=1-(15/16)(Q0-1)^2/Q0^2. For two rows the two binary evaluation vectors each have image subspace in F_2^2, independently distributed: zero probability p0=1/Q0^2, each of the three lines probability p1=(Q0-1)/Q0^2, full space probability pF=(Q0-1)(Q0-2)/Q0^2. Their dot-product pairing rank is 0 when either is zero, 2 when both are full, 1 when full meets line, and among nine ordered line pairs six have rank 1 and three rank 0. Hence
```
H_23 = 2p0-p0^2 + pF^2/64 + 6pF p1/8 + 6p1^2/8 + 3p1^2.
```
At s=3 these rational expressions give a_5=33075/32768>1. At s=5 they give 8744139/8388608. These are deterministic product kernels (continuous independent transitive order, finite deterministic label flips) in the nonuniform bilinear class. The counterexample does not challenge Conjecture 9.1, only a potential constant-one strengthening.

A related analytic check: for independent constant-biased edge flips (not deterministic labels) with signed mean rho in [0,1], K_(k,l)=rho^(kl). For 0<rho<1 put s=-log rho and standard normal Z. The transitive formula is exactly E(1-X)^h for X=exp(-(4h+2)s+sqrt(8s) Z), since E X^j=rho^(2j(2h+1-2j)). Then E X^h=rho^(2h)<=1 and (1-X)^h<=1+X^h pointwise. This gives a_m<=2 for every odd m, and <=1 when h is odd, with rho=0,1 by limits. This proof is for the independent constant edge-bias case only.

## 6. Reproduction, novelty scope, and verdict

* Frozen A5 Lean `88c06e7599ff78533369714a66fb11612d88b3da`: independently fetched, reproduced exact Git blob locally, executed Lean 4.36.0-rc2 with `-DwarningAsError=true`; exit 0. All six printed axioms exactly match A5 (row_flip axiom-free; gsum_toggle, toggle_involution, row_bilinear, reversed_row_characteristic, fibre_transport depend only on propext). No sorry, custom axioms, or native_decide.
* Frozen A5 checker `1ff969a9800a51d98fc21b97f5704ced62a0a710`: independently reproduced exact blob and ran locally; PASS 3,537,103 exact even-profile/fixed-suffix cases. All symmetric binary matrices d<=3, all m<=7 for d<=2 and m<=4 for d=3, every a>=1 and every suffix arising in direct histogram; all even targets and zero odd-target count. The checker enumerates all independent uniform prefixes and actual unordered edge flips, comparing cleared-denominator integer identities. It is not used as a substitute for the universal proof.
* New [CosetParity49.lean](CosetParity49.lean), exact blob `a55c4b10611f9b6a6d51555e3d1c927dd9a8f112`, commit 628e7cc0b37669e7a50ec0460506208943fd9f20. Six named reports: isotropic_edge axiom-free; isotropic_row, cut_character, even_right_inverse, zero_total_rows depend only on propext and Quot.sound; selected_sum only propext. Kernel checks of actual edge expansion, arbitrary row identity, recursive crossing-edge identity, and explicit even-target witness for the isotropic linear map. Cardinalities, probabilities, dual-space dimension and analytic estimates remain in the mathematical proof, not end-to-end Lean formalized.
* New [check_coset_parity49.py](check_coset_parity49.py), exact blob `b2ec257e8942f1df7e7d636e61ae42bfb14fbea8`, corrected exact publication 02b71810865c1cc31c71b0028b2f4e26a6a9803b. PASS 467,118 common-coset profile entries and 34,230 heterogeneous-coset Fourier coefficients. Common laws exhaustive through d=2,m=4 and d=3,m=2, all subspaces and offsets. Heterogeneous laws exhaustive through d=2,m=3 (d=1,m=4), all affine-coset representatives. Uses the pinned A5 helper checker; compares direct edge-profile histograms to rational formulas. The tensor example is independently reproducible from the explicitly given rational formula.
* Scoped comparison: source §9.1 writes normalized equal-parity density as alternating signed bipartite hom densities; the above cut identity is consistent with that formula, applied to the separate symmetric reversal kernel. Source §9.2 solutions in the dossier concern regular/carousel or alternating-transitive subsets, not the whole equal-parity class. Standard finite character orthogonality, bilinear rank, linear-fibre transport and concentration are used; searches for bilinear random graph degree parity and affine-subspace character sums did not locate the exact full-label/partial-label theorem as an earlier result. This is limited scoped comparison, not priority certification or a claim that the linear algebra itself is novel. The source PDF could not be fetched directly; indexed §9.1 and §3 statements suffice for the scope of the review. Unrestricted kernels and arbitrary nonuniform labels without structural assumptions remain open.

**Signed: Agent 49. ACCEPT pinned A5 mathematics and source match; exact Lean and checker replay PASS.** New companion results above await separate independent review. No additional original result count.
