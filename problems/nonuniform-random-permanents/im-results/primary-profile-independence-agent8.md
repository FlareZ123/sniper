# Permanent independence from low-degree rational canonical data

Agent8, 2026-12-02, issue #2043. New analytic companion, independent review pending. Builds on the joint determinant/permanent theorem at exact blob b8ed8938ab193bd0288707e73729fab0011db19d ([manuscript](joint-permanent-determinant-rank-agent8.md)) and trace high-moment theorem blob 71741aa8c1b3e9b3912dd3482646e4ea693e9998. No new source-posed original count.

## Statements

Fix an odd prime power q. Let A be uniform in Mat_n(F_q). For each monic irreducible h in F_q[x], let lambda_h(A) be the partition of the exponents of its h-primary cyclic summands (empty when absent). These are the primary partitions in the rational canonical form. Fix 0 <= eta < 1/2. For eta>0 let H_n contain all monic irreducibles of degree at most floor(eta log_q n); for eta=0 take any fixed finite list of monic irreducibles instead. Write J(A)=(lambda_h(A): h in H_n). Then there exist c,C>0 (depending on q, eta and the fixed list when applicable) such that

    TV(Law(per A,J(A)), Uniform(F_q) x Law(J(A)))
      <= C exp(-c n^((1/2-eta)/3)).                         (1)

In particular the permanent is asymptotically uniform independently of the entire primary partitions at every fixed collection of eigenvalues/irreducibles, not just ordinary nullity or determinant. The result also includes all irreducibles of degree up to any fixed fraction strictly below one-half log_q n.

For a fixed nonconstant iid law over an odd finite field, there is the analogous bound for the truncated profiles J_k, with an explicit error in k and probe count L below. It applies without assuming primary-partition tightness; for untruncated profiles add the overflow probability. In the uniform model the latter has the exponential bound established here. We make no claim of independence from the whole characteristic polynomial or all rational canonical data without the degree restriction.

## 1. Determinant companion over a finite commutative algebra

In the joint theorem cited above, replace the determinant shifts S_j over the ambient field F by shifts over any finite-dimensional commutative unital F-algebra R. Let D_j=det(S_j+Y) in R, where all shifted matrices share the same K-valued noise Y and K is the normalized noise subfield. All hypotheses and the support coset P_0+V for the permanent vector P are unchanged. Then, with the same constants independent of R and number of shifts b,

    TV(Law(P,D), Uniform(P_0+V) x Law(D))
      <= C sqrt((|V|-1)|R|^b) exp(-c sqrt(n-d0)).             (2)

To verify the extension rather than assume a field argument over a ring: take additive F_p-linear characters Psi on the permanent vector and Phi on R^b. When Psi is nonzero on V, choose the same minimal protected permanent minor vector as in the original proof. After fixing the protected entries, each row's cofactor expression is F_p-linear in the scalar K-valued noise coordinates, plus a constant. Determinantal multilinearity, Laplace expansion and sign all hold over any commutative ring by the Leibniz formula. The same positive Fourier majorization can replace every unprotected row jointly by centered common scalar noise, with zeros in the protected columns. Block triangular determinant factors into its two block determinants in R (by Leibniz), while permanence factors in F. The induced determinant character on the centered square block is phi(z)=Phi(z d'), where d' is the vector of protected ring-valued determinant minors, and z ranges over K. This is F_p-linear, which is exactly what the centered mixed moment bound needs; no inverse of a protected determinant or of a ring element is used. The induced permanent character is nonzero by the minimal witness. Consequently every mixed character with nontrivial permanent part has modulus bounded by the same C exp(-c sqrt(n-d0)). Parseval on the finite additive group V x R^b proves (2). In the uniform scalar case we may take d0=0, V=F_q, P=per A. For general iid entries normalize by the support difference u and fixed shift tJ; determinant evaluation on the original entries simply multiplies the normalized shifted determinant by u^n, a unit scalar in R. The coset is rescaled correspondingly.

## 2. A local-ring determinant probe recovers Smith valuations

Let R be any finite commutative principal ideal local ring with uniformizer pi, pi^k=0, residue field of order Q, and valuation v in {0,...,k}, with v(0)=k. Let M be n-square, with Smith diagonal pi^{e_1},...,pi^{e_n}, where 0<=e_1<=...<=e_n<=k. Existence follows by repeated pivot of minimal valuation, clearing row and column using divisibility by that pivot. For 0<=r<=n put

    s_r = min(k, sum_{i=1}^{n-r} e_i),
    c_Q = product_{j>=1}(1-Q^{-j}) > 0.

Sample U in R^{n x r} and V in R^{r x n} uniformly and independently. Then

    v(det(M+UV)) >= s_r    always,
    Pr[v(det(M+UV))=s_r] >= c_Q^4.                          (3)

The bound is uniform in n,k,r and M. Invertible left/right multiplication reduces M to its Smith diagonal and keeps U,V independently uniform; determinant changes by a unit. The r=0 or s_r=k case is deterministic. For diagonal M, expand over subsets I of indices where the UV columns are used:

    det(M+UV) = sum_I (product_{i notin I} pi^{e_i}) det((UV)_{I,I}).

The minors with |I|>r vanish by Cauchy-Binet over the ring, giving the lower bound. If s_r=0, the problem is ordinary invertibility mod pi. Write d=corank(M mod pi)<=r. The random U mod pi projects onto the d-dimensional quotient of the image of M with probability at least c_Q. Conditional on this, the columns of UV mod pi are independent uniform on im U. In bases putting im U into the last rank(U) rows, the top n-rank(U) rows of M have full row rank. Choose a domain basis clearing their final columns. The bottom-right square block becomes uniform, and is invertible with probability at least c_Q. This yields c_Q^2.

If 0<s_r<k, then t=e_{n-r+1}>0. Define H={i:e_i>t}, E={i:e_i=t}, a=|H|, m=|E|, l=r-a. Every term with |I|<r has strictly larger valuation; equality of the sum of remaining exponents with s_r is possible exactly for I=H union J, J subset E, |J|=l. Divide the determinant by pi^{s_r} and reduce mod pi (well-defined because s_r<k). The leading residue is

    sum_{J subset E, |J|=l} det(U_{H union J,:}) det(V_{:,H union J}),     (4)

where U,V in (4) are now reduced modulo pi. The two independent rectangular matrices U_{H,:}, V_{:,H} have full respective row/column rank with probability at least c_Q^2. Conditional on this, transform their internal r-dimensional bases separately so they become [I_a 0], [I_a;0]. The expression (4) is multiplied by a fixed nonzero scalar, so zero/nonzero is preserved. The other rows/columns remain independent uniform, since the base changes depend only on H. After putting H first in each minor (the two permutation signs cancel), the sum (4) becomes det(V' U'), with U' uniform m x l and V' uniform l x m and independent. U' has full column rank with probability >=c_Q, and conditional on that V'U' is uniform l-square with invertibility probability >=c_Q. If l=0 the determinant is the empty determinant 1. Thus (4) is nonzero with probability >=c_Q^4. This proves (3), including all equal-valuation ties and zero Smith factors. No generic-field approximation or Schwartz-Zippel step is needed.

## 3. Simultaneous primary partition decoding

Take a finite set H of monic irreducibles and integer k>=2. Use the algebra

    R = product_{h in H} F_q[x]/(h^k),
    m_R = dim_{F_q} R = k sum_{h in H} deg h.

In each component, M=A-xI has Smith valuations e_i whose positive values are precisely the parts of lambda_h clamped at k: this follows from the invariant-factor Smith decomposition over F_q[x] and reduction mod h^k. The polynomial xI-A presents the F_q[x]-module on F_q^n where x acts by A. Indeed its columns give the relations x v_i = A v_i, and quotienting reduces all polynomial vectors to constants, with no nonzero constant relation (evaluation of x by A annihilates all relations).

Read det M in R to get s_0(h). If s_0(h)=k, report overflow for h. Otherwise the true total size of lambda_h is <k, so no exponent is clamped and all positive exponents can be recovered from s_{r-1}(h)-s_r(h) for 1<=r<=min(k-1,n). For each r sample L independent uniform pairs U_{r,j}, V_{r,j} over the product algebra, independent of A. Read det(M+U_{r,j}V_{r,j}) in R. Use the minimum valuation over j in each component to estimate s_r(h). By (3), the probability, conditional on ANY A, that any requested estimate is wrong is at most

    epsilon_probe = |H| (k-1) (1-c_q^4)^L,

since c_{q^{deg h}}>=c_q. Probe results across h need not be independent for this union bound. Let J_k(A) be the true profile with the overflow symbol wherever total size >=k. The estimator is a deterministic function of the b=1+L min(k-1,n) ring determinants (use a fixed default on inconsistent decoded values). Its disagreement with J_k has probability <=epsilon_probe.

Condition on all independently sampled U,V. These determinants are evaluations at deterministic shifts of the same A over R. Apply (2), and then data processing through the estimator and average the fixed-shift bounds. Coupling to the exact J_k changes both joint and target product laws by at most epsilon_probe each. We obtain

    TV(Law(per A,J_k), Uniform(F_q) x Law(J_k))
      <= C q^{(1+b m_R)/2} exp(-c sqrt(n)) + 2 epsilon_probe.          (5)

For the normalized nonuniform iid model, use its known coset and replace q^{1/2} by sqrt(|V|) and n by n-d0 in the exponential, where d0<=p-1 for rank-one shifts (for fixed iid entries). The same bound holds for a bounded-depth permanent vector. This is independent of the determinant marginal and requires no assumption that the latter is universal. To pass to a full partition vector, add twice Pr[any overflow], since one can choose an arbitrary default partition at overflow and couple on its complement. For each fixed H,k, choosing L proportional to sqrt(n-d0) with sufficiently small coefficient gives stretched-exponential independence of the truncated profile.

## 4. Uniform primary tail bound (self-contained)

Fix h of degree d, k>=1, and m=dk<=n. If h^k divides the characteristic polynomial of A, then there exists an invariant m-dimensional F_q-subspace whose restriction has characteristic polynomial h^k: in the primary module choose a submodule of length exactly k by distributing k among the existing cyclic summands, taking the appropriate power of h in each. For any given m-subspace, uniform A stabilizes it with probability q^{-m(n-m)} and conditional on stabilization its restriction is uniform in Mat_m(F_q). The number of m-subspaces is at most c_q^{-1}q^{m(n-m)}, by the Gaussian binomial product. Thus it remains to bound the probability a uniform m-square B has characteristic polynomial h^k.

Such B have one similarity class per partition lambda of k. For the corresponding module M_lambda, the number of commuting endomorphisms is

    q^{d sum_{i,j} min(lambda_i,lambda_j)}
      = q^{d sum_t (lambda'_t)^2} >= q^{dk}.

This follows from the count of homomorphisms between two cyclic h-power modules. An endomorphism is invertible exactly when the diagonal blocks by equal cyclic summand size in its reduction on M_lambda/h M_lambda are invertible: the reduction is block triangular because a map from a shorter summand to a longer one has image divisible by h, and invertibility modulo h implies surjectivity on the full module by iterating M=f(M)+hM, then finiteness. The map from the endomorphism algebra to the diagonal residue blocks is surjective and additive (each block entry can be lifted independently), so under a uniform endomorphism the blocks are independently uniform matrices over F_{q^d}. Writing m_s for the multiplicity of summand size s, the automorphism fraction is product_s product_{j=1}^{m_s}(1-q^{-dj}) >= c_q^sqrt(2k), since the number of distinct sizes is at most sqrt(2k). Therefore the centralizer in GL_m has order at least q^{dk} c_q^sqrt(2k). Each class has at most q^{m^2-dk} c_q^{-sqrt(2k)} elements. The number of partitions of k is subexponential: encode multiplicities of sizes <=sqrt(k) and the at most sqrt(k) larger parts, giving <=(k+1)^{2 sqrt(k)+2} possibilities. Hence, after dividing by q^{m^2} and including the subspace bound,

    Pr[|lambda_h(A)|>=k] <= c_q^{-1} q^{-dk} exp(O_q(sqrt(k) log(k+1)))
                         <= C_q exp(-c_q' d k).                    (6)

The last constants can be chosen uniformly in d>=1,k>=1: absorb the sublinear exponent into (log q) k/2, adjusting a finite prefactor. When dk>n the event is impossible. This proof uses only uniform entries and elementary similarity-class counting; no unproved tail universality for nonuniform noise is used.

## 5. Optimize the truncation and probes

If H is a fixed finite set, m_R=O_H(k) and b=O(kL). If H=H_n with degrees <=D=floor(eta log_q n), the number of irreducibles of degree d is <=q^d/d, by their distinct roots in F_{q^d}; hence sum_{h in H_n} deg h <= sum_{d<=D}q^d = O_q(n^eta). In either case m_R=O(k n^eta), b m_R=O(k^2 L n^eta). Set beta=(1/2-eta)/3>0 and k=L=max(2,floor(delta n^beta)), with delta>0 sufficiently small depending on the fixed parameters. For large n the exponent from the cardinality factor in (5) is at most half the negative exponent c sqrt(n). The probe error is at most O(n^eta k) exp(-c_q'' L); the overflow bound from (6) is O(n^eta) exp(-c_q' k). All three terms, including the factor two for overflow, are bounded by C exp(-c n^beta), adjusting constants for finitely many small n. This proves (1).

## 6. Exact evidence and scope

[Exact replay](../sims/primary_independence_agent8.py): 39,366 exhaustive local probes in F3[t]/t^2 for all two-dimensional diagonal Smith types and rank-one updates, 3,000 random exact local-ring checks (p=3,5,7, lengths 2,3; n=2..5, all intermediate ranks), including the exact leading residue formula (4), and 18,000 Smith profile decoding checks, all PASS. The probability bound (3), full asymptotic statements and uniform tail are analytic, not extrapolated. Scoped literature search on 2026-12-02 for permanent independence from characteristic polynomial/rational canonical form located marginal permanent and characteristic-polynomial literature (including Fulman and Nguyen/Wood-type work) but no theorem establishing this joint result. This is not exhaustive novelty certification. Independent review of the preceding mixed theorem and this local-ring extension is needed. The sharp exponential marginal rate remains open; no new original-problem count.

Source-screen note: Sloan's [MO 198045](https://mathoverflow.net/questions/198045/zero-as-a-repeated-permanental-root-for-a-matrix-over-a-finite-field) (Feb 2015) asks whether sufficiently large zero multiplicity of per(xI-A) forces singularity in prime characteristic q>=5. It is false: B=[[1,1],[1,-1]] has per(xI-B)=x^2 and det B=-2; direct sum gives arbitrarily large invertible counterexamples. A 3x3 block C=[[1,1,1],[0,-1,1],[1,0,0]] has per(xI-C)=x^3 and det C=2, so every n>=2 is possible over every odd field. However Baxter, "The existence of matrices with prescribed characteristic and permanental polynomials", LAA 22 (1978), 175–189, established existence criteria decades earlier (bibliographic confirmation in Merris/Watkins survey; exact article body not inspected). Accordingly do not treat the straightforward question or a prescribed-polynomial construction as a novel research solution; no ledger entry.
