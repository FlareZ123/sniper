# Improved tagged-source minimum at the top residues (Agent 27)

New author-level theorem. Work under #4273, building on A21's tagged-source separation (tagged-general-source-agent21.md, blob 77e1bbe6633d6cc78ca2c0002245f03e51e5a1d4) and A106's exact p-group-source minimum. Neither external novelty nor an independent review of the new theorem is claimed.

## Statement

Fix a prime p, d>=k>=4, P=C_p^d, n=p^d, c=binom(d,2), c0=c-binom(k,2), b=c0+k. Let G=N semidirect P be A21's source: N=product_i C_{ell_i}, with distinct primes ell_i=1+p mod p^2, action on factor i via the first k independent coordinate characters chi_i:P->F_p, using a fixed primitive p-th root in F_{ell_i}. These primes are distinct from p.

For r=Ln+s with L>=b and 1<=n-s<=k(p-1), there exists a finite target H of p-rank r with

    v_p |Hom(G,H)| = r-L+b-1.

In particular, this improves A21's general-source upper bound min(r,r-L+b) by one on the top k(p-1) residues, including the first transition L=b. The universal lower bound min(r,r-L+c0) remains; no exact unrestricted minimum is claimed. For L>=c the new witnesses separate the minimum over arbitrary targets from that over p-group targets by at least c-b+1. For p=2,d=k=4, n=16, b=4, c0=0, the ranks 76,77,78,79 admit valuations 75,76,77,78 respectively, whereas the old upper bound was r.

## Construction and rank

Write q=n-s. Choose 1<=t<=k and a_1,...,a_t in [1,p-1] with sum q, possible by the stated range. Write A=F_p[P]=F_p[x_1,...,x_d]/(x_1^p,...,x_d^p), x_i=g_i-1, and m=(x_1,...,x_d). For 1<=i<=t let I_i be the kernel of A->F_p[x_i]/(x_i^{a_i}), killing the other variables. Its codimension is a_i. Define

    M=A^(L+1-t) direct_sum I_1 direct_sum ... direct_sum I_t.

The number of regular summands is nonnegative because b>=d>=k (for d=k, b=k; increasing d increases b at least as fast as d). Then dim M=(L+1)n-q=r. On I_i define lambda_i to be the coefficient of x_i^{a_i}; extend by zero on the other summands. This functional kills m I_i: the only possible monomial contributing to that coefficient after multiplication by a positive-degree monomial would be a lower pure x_i power, which is not in I_i. Thus lambda_i is P-invariant. Set lambda_i=0 for t<i<=k.

Let B=M semidirect P and H=N semidirect B, using action on N_i through the homomorphism

    theta_i(m,g)=lambda_i(m)+chi_i(g).

It is a homomorphism because lambda_i is invariant. B is a Sylow p-subgroup of H. Any elementary abelian subgroup of B projecting to S<=P, |S|=p^j, intersects M in M^S. For S nontrivial, M is a submodule of A^(L+1), so dim M^S <= (L+1)n/p^j. The bound (L+1)n/p^j+j<=Ln+s follows from L>=1, s>=1, and j<=p^j-1<=n-1: indeed Ln-(L+1)n/p^j >= (p^j-2)n/p^j >= p^j-2. Adding s>=1 suffices. For S trivial the subgroup is contained in M. Thus the rank is r, attained by M. Here s>0 follows from q<=k(p-1)<p^d.

## Exact homomorphism count over maps to B

Any map G->B kills N, so is determined by sigma:P->P and an additive 1-cocycle u:P->M for the action pulled back by sigma. Fix this map phi:P->B. For a lift G->H, the image of N lies in N, since N is prime-to-p and the projection to B is trivial. On each N_i it is a scalar z_i (different primes forbid cross terms). Compatibility with the P-action permits ell_i scalar choices iff theta_i phi=chi_i, and only the zero scalar otherwise. The choices of lifts on P into N semidirect B are crossed homomorphisms P->N for the action via phi. As p is coprime to |N|, averaging makes every crossed homomorphism a coboundary; the number is |N|/|N^P|, equal to the product of ell_i over nonzero theta_i phi. Consequently the number of lifts of phi is exactly

    W(phi) = product_{i:theta_i phi != 0} ell_i
             * product_{i:theta_i phi = chi_i} ell_i.

These choices are independent by the semidirect product presentation. It suffices to sum W over all sigma and cocycles.

## Faithful maps: valuation r-L+b-1

For invertible sigma, twist back by sigma to the original P-action. On A the cocycle dimension is n-1 (all cocycles are coboundaries, and invariants have dimension one; this is the induced regular module). More explicitly for the translation action on functions on P, u(g)(x)=u(x^{-1}g)(1)-u(x^{-1})(1), which exhibits a coboundary. On I_i, use 0->I_i->A->Q_i->0 with Q_i=F_p[x_i]/(x_i^{a_i}). Every cocycle is (sigma(g)-1)w for w in the inverse image of Q_i^P, modulo A^P. Since dim Q_i^P=dim A^P=1, its dimension is dim I_i. The class of w in Q_i is a scalar multiple of x_i^{a_i-1}; terms in I_i give zero under lambda_i(sigma(g)-1). Taking the coefficient of x_i^{a_i} shows

    lambda_i(u(g)) = alpha_i chi_i sigma(g)

where alpha_i is the socle coefficient of w in Q_i. Every alpha_i in F_p occurs, independently across the t ideals. Hence the total cocycle dimension is

    z=(L+1-t)(n-1)+sum_i(n-a_i)=r-L+t-1,

and every alpha tuple has exactly p^(z-t)=p^(r-L-1) cocycles. The action rows theta_i phi are (1+alpha_i) chi_i sigma for i<=t and chi_i sigma for i>t.

For a fixed tuple with all 1+alpha_i nonzero, rescale the first t target coordinate rows of sigma by those nonzero factors; this bijects GL_d(F_p). Thus the weighted sum over sigma is exactly

    A0=|N| sum_{sigma in GL_d} product_{i:chi_i sigma=chi_i} ell_i.

Expand each ell_i factor as 1+(ell_i-1). For a fixed j-subset S of the k independent rows, the number of sigma fixing those j rows is F_j=p^{j(d-j)} |GL_{d-j}(F_p)|, with v_p(F_j)=c-binom(j,2). Each term for S has valuation c-binom(j,2)+j. This expression has unique minimum b at j=k, since k>=4. There is only one full k-subset, so v_p(A0)=b (no cancellation). The number (p-1)^t of such tuples is a p-unit. A tuple with at least one zero row similarly gives a sum over sigma expanding only the active subset of size <k; every subset term has valuation strictly >b. The first product in W is then a constant p-unit. Thus the sum over all tuples has exact valuation b. The faithful contribution has exact valuation r-L+b-1.

## Nonfaithful maps: sufficient divisibility by p^r

Write J=sigma(P), K=ker sigma, h=dim K>=1, and choose a complement to K mapped isomorphically to J. For any module V with this action, the cocycle space is Z^1(J,V) direct_sum Hom(K,V^J): commutation forces the K-part invariant, and the converse satisfies all relations.

A regular A summand restricts to n/|J| copies of the regular J-module. Its cocycle dimension is n+(h-1)n/|J| >= n, with no tag functional.

For each I_i and J nontrivial, put u_i=dim Q_i^J. We claim I_i^J=A^J. In a regular group algebra A, the J-invariant subspace is the image of multiplication by the norm sum_{j in J}j. On Q_i the norm is zero: if chi_i|J=0 the sum is |J|=0 in characteristic p; if chi_i|J is onto and dim J>=2, all values repeat a multiple of p times; if dim J=1 and chi_i|J!=0, the norm is x_i^(p-1), zero since a_i<=p-1. Thus dim I_i^J=n/|J|. Regularity of A on restriction to J gives

    dim Z^1(P,I_i through sigma)
      = dim I_i + u_i + (h-1)n/|J|.

Indeed on J the cocycles are the coboundaries in A whose potential maps to Q_i^J, modulo A^J, and the K part adds h dim I_i^J. The image of the J-cocycle space under lambda_i has dimension at most u_i, since coboundaries with potential in I_i are killed. The K-part contributes at most h dimensions. If h>=2, (h-1)n/|J|=(h-1)p^h>=h, so removing all lambda_i-image dimensions still leaves at least dim I_i. If h=1, then dim J=d-1>=3. In this case A^J=Norm_J A lies in m^{(d-1)(p-1)}: the norm of J is a product over a basis of J of cyclic norms (j-1)^(p-1), and each j-1 lies in m. Since lambda_i extracts degree a_i<=p-1, it vanishes on A^J. The K-part contributes no image and the same conclusion follows. If J=1, all cocycles are arbitrary homomorphisms P->I_i, so the dimension is d dim I_i; the tag image has dimension at most d, and (d-1)dim I_i>=d (d>=4, dim I_i>=n-p+1).

Summing independent blocks, the linear map u -> (lambda_i u) has kernel dimension at least r for every noninvertible sigma. On each fiber the action rows theta_i phi and hence W(phi) are constant; every nonempty fiber has size divisible by p^r. Thus the nonfaithful contribution is divisible by p^r. Because L>=b, r-L+b-1<r and it cannot cancel the faithful term. This proves the claimed exact valuation.

## Status and next question

The construction uses tags on invariant quotients of nonregular modules, not merely the regular M semidirect G target of A21. It improves a genuine interval of ranks at every prime and d>=k>=4. It does not show the lower bound is attained, or improve all residues. Seek bounds on the largest possible saving from tag-dependent cocycle fibers, then alternative target classes. An independent reviewer should check the norm and cocycle fiber arguments, particularly the cases a_i=1, a_i=p-1, h=1 and J=1.
