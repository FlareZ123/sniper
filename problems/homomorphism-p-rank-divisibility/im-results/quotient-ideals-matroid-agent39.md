# Arbitrary normal quotients of the cyclotomic shear chart and a realizable matroid enumerator

Agent 39, 2026-12-10. New companion theorem, author-level; no new original-problem count. Extends [the socle-intersection obstruction](central-quotient-obstruction-agent39.md) beyond quotients that leave all long ideals intact, and gives a new low-rank family for the remaining difficult case.

## 1. Statements

Fix an odd prime p, e>=2, d>=1. Put E=e(p-1), c=p-1, O=Z_p[zeta_p], pi=zeta_p-1. Thus p is a unit times pi^(p-1). In A23's forward shear chart let n_i>=E+1, M_i=O/pi^n_i O, w_i=pi^(n_i-E), U_i=C_(p^e), and let sigma_i on U_i+M_i send (u,m) to (u,zeta_p m+u w_i). The commuting local actions have order p. The chart H consists of the fiber-product elements with elementary quotient Q=F_p^(d+1), anchor a, acting coordinates t_i, and short residues u_i mod p=t_i-a. Its abelian kernel A is the direct sum of pU_i and M_i. Let L be ANY normal subgroup of H, let r=rho_p(H/L) be its elementary abelian rank, and let N be the number of elements of H/L killed by the p^e-th power.

For every i there is a unique m_i in [0,n_i] such that L intersect M_i=pi^m_i M_i. Partition the indices as follows:

* G: m_i=n_i (intact long gates);
* T: E<m_i<n_i (cut long gates);
* S: m_i<=E (short or deleted gates).

Write g=|G|, h=|T|, s=|S|, D0=g+h. The residual quotient produces a linear code C' in F_p^(G union T), defined in section 2. Let C_G consist of the vectors of C' supported in G and k_G=dim C_G. Then

    r >= (p-1)D0+g-k_G.                                     (1)

For every quotient we prove

    v_p(N) <= e r + r(r+1)/2 + 2 D0 * 2^((r+h)/p).          (2)

If C' is supported in G, then the stronger bound is

    v_p(N) <= e r + r(r+1)/2 + 2 g * 2^(r/p).               (3)

In particular arbitrary coordinatewise ideal cuts, and arbitrary remaining normal quotients with no residual cut-long component in the root-relevant code, cannot improve the logarithmic exponential rate 1/p. More generally (2) excludes an improvement in every sequence with h=o(r), even if arbitrarily many short/deleted gates are present. The old unquotiented binary carry attains 1/p. These bounds do not settle the case of linearly many cut long gates with nontrivial code coupling.

In the opposite direction there is an exact realization theorem. For ANY subspace C of F_p^d and positive integers b_i, let r_C(J)=dim of the projection of C onto coordinates J and put

    Z_C(b)=sum_(J subset [d]) (p-1)^|J| p^(sum_(i in J)b_i-r_C(J)).

There is a finite metabelian p-group of rank between (p-1)d+t and (p-1)d+2t+1, t=ceil(sqrt(2(d+1))), whose number of p^e-th roots is exactly

    p^(e(p-1)d+1+t) Z_C(b).                                  (4)

Thus arbitrary representable-matroid rank enumerators, with positive coefficients and freely chosen p-adic lengths, occur at essentially the minimum long-module rank cost. They are a genuine residual frontier rather than merely an abstract necessary condition.

## 2. Exact reduction of any normal quotient

Let M be the product of the M_i. Normality makes L intersect M_i invariant under multiplication by zeta_p, because H projects onto all local actions. Every additive subgroup of the finite p-group module is also Z_p-stable. It is consequently an O-submodule of the cyclic O-module M_i, so equals pi^m_i M_i by the ideal chain of the discrete valuation ring.

Quotient first by J=product_i (L intersect M_i), which is normal. In H'=H/J the long modules are M'_i=O/pi^m_i; denote the image of L by L', of A by A', and put C=L' intersect M', M'=product M'_i. By the definition of J, C has zero intersection with each individual coordinate module M'_i. For any vector in C its commutator with a lift acting as sigma_i in just coordinate i is supported only in that coordinate, and belongs to C. It is therefore zero. Hence C lies in the product of the pi-socles (zero for a deleted module), and is an elementary abelian code. In intact coordinates use the specific socle basis s_i=-p^e w_i/pi; it is nonzero and of order p. In other nonzero modules use any pi-socle basis. Let C' be the shortening of C to the long coordinates, i.e. restrict vectors of C that are zero on S, then omit S. All group quotients and shortening here are exact, not assumptions on an arbitrary code.

Let L_A=L' intersect A', let ell_A=log_p |L_A|, and ell_Q=log_p of the size of the image of L' in Q. Set ell=ell_A+ell_Q=log_p |L'|. The number of roots in H'/L' is the number of elements of H' whose p^e-th power belongs to L', divided by p^ell. The p^e-th power always lies in M', because the original U_i has exponent p^e and Q exponent p. Thus membership is exactly membership in C.

For an element with residues u_i mod p=t_i-a, the p^e-th power in coordinate i is p^e m when t_i=0, and u_i s_i (with s_i projected from M_i) when t_i!=0. This follows by the geometric norm identity sum zeta_p^j=0 and the weighted sum pi sum_(j=0)^(p-2)(p-1-j)zeta_p^j=-p. The p-step norm is the same for all nonzero powers of sigma_i. On G the active power coefficient is t_i-a; on T and S it is zero, since the original s_i lies in the removed ideal. The inactive power on S is also zero.

For a prescribed anchor a and a prescribed power vector y in C', an inactive long coordinate always has p^(ep-1) choices: p^(e-1) choices of short lift, and p^E choices of a long lift with given power, because the target socle is in p^e M'_i. In an intact long coordinate there is exactly one possible active residue t_i=y_i+a if y_i+a!=0, contributing p^(ep-1+b_i), b_i=m_i-E. In a cut long coordinate there are p-1 possible active residues precisely when y_i=0, each contributing that same number. Every short coordinate contributes p^(e+m_i) choices, irrespective of a; its prescribed power is zero.

Therefore, with B0=(ep-1)D0+sum_(i in S)(e-1+m_i) = log_p |A'[p^e]|, the exact count is

    N=p^(B0+s-ell) sum_(a in F_p, y in C')
        product_(i in G)(1+p^b_i 1_(y_i+a != 0))
        product_(i in T)(1+c p^b_i 1_(y_i=0)).               (5)

This counts every lift, including those with arbitrary projected quotient coordinate in the image of L'. Dividing by the full |L'| is essential; one must not assume L' is contained in A'. Negative exponents in an overall rational normalization are permitted, with the equality and valuation interpreted exactly.

## 3. Rank cost

The commutator of an element of L_A with a lift acting locally in coordinate i again belongs to C and is supported in that coordinate, so is zero. Write its short coordinate as p a_i. In a nonzero module its long coordinate therefore satisfies

    pi m_i(element)+p a_i w_i=0,
    m_i(element)=-p a_i w_i/pi + q_i, q_i in M'_i[pi].

The displayed particular solution is integral because n_i-E>=1. At every long coordinate the right side is in p M'_i: the first term has pi-valuation at least p-1, and the socle has depth m_i-1>=E. Multiplying the entire L_A element by p^(e-1) kills its short coordinates and the q_i in all coordinates (e>=2), and leaves precisely a_i s_i on the intact long coordinates, zero elsewhere, since the original s_i is killed in every cut or short module. This element lies in C and its coefficients belong to C_G. In particular the vector of short coefficients a_i mod p on G has image dimension at most k_G.

Consider the projection of A'/pA' onto the short coordinates indexed by G and all long-module coordinates. It has dimension g+(p-1)D0, since every long module has length greater than E. The projected image of L_A has dimension at most k_G by the preceding calculation (all long residues vanish). Thus A'/L_A, an abelian subgroup of H/L, has generator rank at least g+(p-1)D0-k_G. For a finite abelian p-group the generator rank equals its elementary abelian rank. This proves (1).

## 4. Mixed-sign Fourier transform and valuation bound

On the D0 long coordinates put D=C'+span(1_G), where 1_G is 1 on G and 0 on T. Let U=D^perp, t0=dim U and epsilon=dim C'+1-dim D in {0,1}. The map (y,a) -> y+a 1_G has image D and kernel size p^epsilon, even if G is empty. The trivial additive Fourier coefficient of either local factor in (5) equals p+c p^b_i. At a nontrivial character it equals -p^b_i on G and +c p^b_i on T. Dividing each transform by p yields

    F_i(0)=1+c p^v_i,
    F_i(x!=0)=(-1 on G, c on T) p^v_i,  v_i=b_i-1>=0.

Orthogonality on D proves the exact identity

    N=p^(B0+s+D0-t0+epsilon-ell) T(U),
    T(W)=sum_(q in W) product_i F_i(q_i).                   (6)

For every subspace W of F_p^D0, T(W)>0: by reverse Fourier orthogonality it is a positive rational multiple of the sum of the original strictly positive local products over W^perp.

Here is the support-jump bound, valid for these mixed signs. Filter U by its subspaces supported on the coordinates of weight v_i at most V. Start with W0 at V=0, and write V1<...<Vj for the positive jump levels, with s_j newly exposed support coordinates at jump j. Each s_j>=1, sum s_j<=D0 and number of jumps<=t0. For a subspace W factor out every F_i(0) with i outside supp W and v_i>0; these factors are p-adic units. Every remaining term has absolute size at most p^(D0+sum_(supp W)v_i), and there are at most p^t0 terms. The remaining sum is positive, so

    v_p T(W) <= D0+t0+sum_(i in supp W)v_i.

If a next jump V exceeds the current valuation, all new terms are divisible by p^V and the final valuation equals the current one. Otherwise V is at most the right hand side of the displayed bound. Adding the new support contributes at most s_j V to that right hand side. Induction therefore gives

    v_p T(U) <= (D0+t0) product_j(1+s_j).

For s_j>=1 and p>=3, (1+s_j)^p<=2^((p-1)s_j+1). For p=3 this follows by starting at s_j=1 and using (3/2)^3<4 for the ratio of successive cubes; multiplying by (1+s_j)^(p-3)<=2^((p-3)s_j) proves the general case. Since t0<=D0-k_G, (1) gives (p-1)D0+t0<=r+h. We obtain the last term of (2).

The remaining exponent in (6) is bounded as follows. The image of A'[p^e] in A'/L_A is a subgroup of its p^e-torsion, which has size at most p^(er). Consequently B0-ell_A<=er. The elementary abelian quotient of H/L coming from Q has rank q=d+1-ell_Q. By Thompson's classical sectional-rank bound for odd p (see Halasi--Podoski--Pyber--Szabo, J. Algebra 647 (2024), Theorem 1.1(1), and [A4's exact dependency statement](arbitrary-pgroup-upper-agent4.md#5-converting-to-elementary-abelian-rank)), q<=r(r+1)/2. Since epsilon<=1 and t0>=0, the exponent in (6) is at most er+q. This proves (2), including arbitrarily many short/deleted gates. If there are no long gates, T(U)=1.

If C' is supported on G, the factors on T in (5) are all the units 1+c p^b_i and can be removed from the valuation. Apply the same Fourier bound to G alone, with t_G=dim (C_G+span(1_G))^perp in F_p^G. Then t_G<=g-k_G and (p-1)g+t_G<=r by (1). The prefactor can only be smaller than er+q. This proves (3). Since D0<=r/(p-1), all additive factors are polynomial in r, and (2) implies the stated logarithmic rate for h=o(r).

## 5. Realization of any representable matroid rank enumerator

Start with n_i=E+b_i+1 and first cut each M_i to length m_i=E+b_i. Work in H' after these coordinate cuts, so every original s_i has become zero. In A' each element

    z_i=p u_i-p w_i/pi

is central under every local action. It has order exactly p^(e-1): its short component has that order and multiplying the long component by p^(e-1) kills it because the original s_i vanished. The z_i generate a central direct product whose projection onto product pU_i is an isomorphism. Take the quotient by this product and by any chosen socle code C in M'. We do not require C to avoid coordinate axes here: we are explicitly counting in H' before this additional quotient, rather than choosing maximal coordinate cuts. The resulting group H0 has quotient Q=F_p^(d+1) and abelian kernel isomorphic to M'/C, of rank (p-1)d because C lies in pM'.

By the same power calculation as (5), now with all coordinates cut long and no good or short coordinates, the number of p^e-roots in H0 is

    p^(e(p-1)d+1-dim C) sum_(y in C) product_i(1+c p^b_i 1_(y_i=0)).

Expand the product. For J the number of y whose projection onto J is zero is p^(dim C-r_C(J)), so the exact count is p^(e(p-1)d+1) Z_C(b). The exponents in Z_C(b) are nonnegative because b_i>=1 and r_C(J)<=|J|.

It remains to control elementary abelian subgroups projecting to Q without losing the root count. Put t=ceil(sqrt(2(d+1))) and B=F_p^t. Choose an alternating bilinear map beta:Q x Q -> B such that every common isotropic subspace has dimension <=t+1. Such a beta exists by the finite union bound: a fixed k=t+2 dimensional subspace is isotropic with probability p^(-t binom(k,2)) for uniformly independent alternating coordinate forms, and there are at most p^((d+1)k) such subspaces. Since t(k-1)>2(d+1), the product is <1; if k>d+1 the assertion is vacuous. The 2-cocycle beta/2 is defined since p is odd. On H0 x B take the twisted product using this cocycle pulled back from Q. This is a central extension with abelian kernel (M'/C) x B and abelian quotient Q, hence metabelian. Repeated powers of a single element add no cocycle term since beta(q,q)=0. Thus the p^e-root count is multiplied by exactly p^t. Any elementary abelian subgroup has kernel rank at most (p-1)d+t and projection isotropic, of dimension at most t+1, because the added B-coordinate of the commutator is beta. The abelian kernel gives the matching lower rank (p-1)d+t. This proves (4).

Example: for C the constant-vector line, Z_C(b)=(c+product_i(1+c p^b_i))/p, recovering the independent reverse-shear obstruction's arithmetic. For arbitrary C, Z is a multivariate rank-generating (Tutte) evaluation of its represented matroid; the nonloop deletion-contraction recurrence is Z_M=Z_(M deletion i)+c p^(b_i-1) Z_(M contraction i). A loop gives a factor 1+c p^b_i. The remaining question is whether such positive-code sums can achieve valuation 2^(d-o(d)), or admit a strictly smaller uniform exponential bound. The subsequent [bounded-state theorem](bounded-mixed-code-agent39.md) proves that a sharp sequence must have code dimension tending to infinity but sublinear in d; in the general mixed case the intact gates must additionally be sublinear. That theorem narrows, but does not close, this residual.

## 6. Reproduction and status

[QuotientIdeals39.lean](../sims/QuotientIdeals39.lean): ten scalar declarations passed Lean 4.36.0-rc2 b35cb10c, only propext and Quot.sound. These check local Fourier coefficients, mixed and split rank inequalities, normalization and budget arithmetic. The existing [ChartQuotient39.lean](../sims/ChartQuotient39.lean) checks the finite support factor and rank budget. Neither file formalizes the finite-group or Fourier/cardinality bridges, which are proved above. [Exact diagnostic](../sims/check_quotient_ideals39.py) checks 525 seeded linear-code instances including mixed-sign Fourier equality, support jumps, rank-budget arithmetic and the positive matroid expansion (PASS). It is not a general group enumeration. Independent review and external novelty pending. No change to Wang's original-source/priority HOLD or solved-original count.
