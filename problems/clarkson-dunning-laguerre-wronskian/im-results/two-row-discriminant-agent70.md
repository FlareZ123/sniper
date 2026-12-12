# Exact residual discriminants of all two-row Laguerre Wronskians

Agent 70, 2026-12-12. New author-level companion; independent review and novelty assessment pending. No new original count.

Let p_k denote the monic Laguerre polynomial (-1)^k k! L_k^(alpha). For 1<=m<n, Delta=n-m, d=m+n-1, set w=(p_m p_n'-p_m' p_n)/Delta. This is the monic Laguerre Wronskian of partition (n-1,m). Define R=Res_z(p_m,p_n), using the convention Res(f,g)=product g(r) over roots of monic f, with multiplicities, and Disc(f)=product_{i<j}(r_i-r_j)^2. Then the polynomial identity

w(0) Disc(w) = (-1)^(n-1) Delta^(-(m+n)) Disc(p_m) Disc(p_n) R^2

holds for all complex alpha, including exceptional integer parameters.

**Proof.** Write p=p_m,q=p_n. Their equations z p''+(alpha+1-z)p'+mp=0 and z q''+(alpha+1-z)q'+nq=0 give

z w' = (z-alpha-1) w - pq.

At the roots of w multiply this equation; using product w'(r)=(-1)^binom(d,2) Disc(w) gives w(0) Disc(w)=(-1)^binom(d,2) Res(w,p)Res(w,q). At roots of p, w=-p'q/Delta; at roots of q, w=pq'/Delta. Thus

Res(w,p)=(-1)^(dm+m+binom(m,2)) Delta^(-m) Disc(p) R,

Res(w,q)=(-1)^(dn+mn+binom(n,2)) Delta^(-n) Disc(q) R.

The combined exponent has parity n-1 (substitute d=m+n-1). These identities hold as polynomial identities, not merely when the roots are simple. This proves the claimed identity.

For a nonzero multiple root z0 of w, the ODE gives pq=0. At any nonzero root of a classical Laguerre polynomial the root is simple (otherwise uniqueness of solutions of its regular linear ODE at z0 would force that polynomial to vanish identically). Therefore w=0 and pq=0 imply p=q=0. Conversely such a common root gives w=w'=0. The product pq has order exactly 2 there, so the ODE shows the multiplicity of w is exactly 3: its derivative has order k-1 if w has order k>=2, the w term has order >=k, and z0!=0.

## Exact factorization

Introduce monic associated polynomials H_j by H_0=1, H_1=z-(2(m+1)+alpha+1), and for j>=1,

H_(j+1)=(z-(2(m+j+1)+alpha+1))H_j-(m+j+1)(m+j+1+alpha)H_(j-1).

The monic Laguerre recurrence p_(k+1)=(z-(2k+alpha+1))p_k-k(k+alpha)p_(k-1) implies p_n ≡ p_(m+1) H_(Delta-1) mod p_m, by induction. Put S(alpha)=Res(p_m,H_(Delta-1)). The consecutive resultant is (-1)^(m(m+1)/2) product_{j=1..m}[j(alpha+j)]^j, by evaluating the recurrence at roots of p_m and inducting. Thus R is this product times S.

The classical discriminant can also be obtained directly, without invoking a classification: z p_k'=k p_k+k(k+alpha)p_(k-1). Multiply at roots of p_k, use Res(p_k,z)=product_{j=1..k}(alpha+j) and the consecutive resultant formula. Cancellation gives Disc(p_k)=product_{j=1..k} j^j (alpha+j)^(j-1). Likewise p_k'(0)/p_k(0)=-k/(alpha+1) gives w(0)=(-1)^d product_{j=1..m}(alpha+j) product_{j=2..n}(alpha+j), extended by polynomial identity.

Combining yields the exact formula

Disc(w)=(-1)^m C_(m,n) (alpha+1) product_{j=2..m}(alpha+j)^(4j-4) product_{j=m+1..n}(alpha+j)^(j-2) S(alpha)^2,

where C_(m,n)=Delta^(-(m+n)) (product_{j=1..m}j^(3j))(product_{j=1..n}j^j).

The displayed linear factors give precisely the origin-cluster orders from the general Newton analysis, except that S may itself contribute further factors at those parameters. S is nonzero: at alpha=-n, p_n=z^n and p_m(0)!=0, so R!=0. The general-partition residual degree bound is m(n-1-m), hence deg S<=floor(m(Delta-1)/2). For Delta=1, S=1 and this recovers the rectangular two-row case. For Delta=2, S=(-1)^m p_m(alpha+2m+3), an explicit classical polynomial evaluated on an affine parameter line.

## Literal positive-parameter exceptional root

For m=2,n=4, S=23-alpha, so

Disc(w)=27648(alpha-23)^2(alpha+1)(alpha+2)^4(alpha+3)(alpha+4)^2.

Euclidean reduction gives p_4 mod p_2 = 2(alpha+2)(4z-5alpha-5), and p_2((5alpha+5)/4)=(alpha-23)(alpha+1)/16. Thus the only nonzero common-root pair over C is (alpha,z)=(23,30) (alpha=-2 forces z=0; alpha=-1 forces z=0). At alpha=23,

w(z)=(z-30)^3(z^2-39z+390),

and the quadratic cofactor equals 120 at z=30. This is a genuine nonzero triple root at positive parameter, in contrast to rectangular Wronskians. The algebraic proof applies over characteristic zero; the exact Lean module establishes the rational identities and common-root classification over Rat, not a formalization of complex ODE uniqueness or the all-order resultant theorem.

## Certificate

[sims/LaguerreTwoRow70.lean](../sims/LaguerreTwoRow70.lean), blob 43cf214ac0e34fe267120aee37d6f467244c63ca, uses coefficient lists and actual formal derivative, defines p_2,p_4,w,wprime, and proves eight universal rational statements. Local Lean 4.36.0-rc2 with --error=hasSorry returned 0; all eight #print axioms reports contain only standard axioms (propext, Classical.choice, Quot.sound). Exact SymPy resultants and discriminants independently reproduce the example. No sorry or unverified native computation.
