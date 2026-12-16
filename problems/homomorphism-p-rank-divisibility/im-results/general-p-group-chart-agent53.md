# Exact cyclotomic chart for every finite p-group source

Agent 53, 2026-12-10. Author-level companion to the restricted-target quantitative rank-growth question (issue #4216). Independent review and external priority pending; no new original-problem count. Extends A23's abelian mixed-height chart and A99's exponent-p nonabelian active-fiber theorem. The new ingredient is a regular-module identification that handles nonsplit index-p kernels and arbitrary source exponent without an equivariant-map classification.

## Theorem

Let P be a nontrivial finite p-group of exponent p^e. Write P_ab=P/[P,P], |P_ab|=p^h, a=dim_Fp Hom(P,C_p), and let b be the number of cyclic direct factors of P_ab of order p^e (possibly zero). Put B=ph-b and let L be the image of Hom(P,C_(p^e)) in Hom(P,C_p) under reduction modulo p; thus |L|=p^b. For every nonzero character f:P->C_p write K_f=ker f and k_f=log_p |(K_f)_ab|.

For every d>=0 and arbitrary integers n_i>=e(p-1) (0<=i<d), there is an explicit finite metabelian p-group H with exact count

    |Hom(P,H)| =
      p^(Bd)
      + sum_(0 != f in L) prod_(i<d) (p^B + p^(n_i+k_f))
      + sum_(f not in L) p^(sum_i n_i + d k_f).                 (1)

Its elementary abelian p-rank is exactly 1 for d=0, (p-1)d+1 for e=1, and pd for e>1,d>=1.

In particular suppose b>=1, k_f=k for all nonzero f in L, and

    B-k+b >= e(p-1).                                          (2)

No uniformity is required outside L. Taking n_i=B-k+b*2^i gives the exact formula

    |Hom(P,H)| =
      p^(Bd+b*2^d)
      + sum_(f not in L) p^(Bd+b(2^d-1)+d(k_f-k)).             (3)

All exponents in (3) are nonnegative by the construction. If Delta=max({0} union {k-k_f:f not in L}), the valuation is at least Bd+b(2^d-1)-d*Delta (or zero if this is negative). Hence it grows exponentially in rank. Direct C_p padding gives an exponential lower bound at every sufficiently large rank. This is genuinely nonuniform in the full maximal-subgroup abelianization profile; examples in Section 5 give exact valuations. For e=1, (1) is A99's formula; for abelian P, (3) is A23's formula. The local length bound here includes the previously unused endpoint n=e(p-1).

The same statements apply to a finite group G with maximal p-group quotient P, since all maps into p-groups factor through P.

## 1. Local shear and sharp length threshold

Let zeta be a primitive pth root of unity, O=Z[zeta], pi=zeta-1, and M=O/pi^n O with n>=e(p-1). Every successive pi-layer has size p: O/(pi)=F_p, and multiplication by powers of pi in the domain O identifies successive quotients. Thus |M|=p^n. The identity p=product_(1<=j<p)(1-zeta^j) shows p is pi^(p-1) times a unit in every pi-primary quotient, since (1-zeta^j)/(1-zeta) is j modulo pi. Equivalently p^e O=pi^(e(p-1)) O (the factors (1-zeta^j)/(1-zeta) are cyclotomic units: their inverse is a geometric sum using an inverse of j modulo p).

Put w=pi^(n-e(p-1)) in M, V=C_(p^e) direct sum M additively, and define sigma(c,m)=(c,zeta*m+c*w). This is well-defined because p^e w=0. Iteration and the vanishing sum of the p roots of unity give sigma^p=1. Use the semidirect product W_n=V semidirect C_p with this action, writing elements (c,m,t), and quotient (t,c mod p) in F_p^2. The kernel A=p C_(p^e) direct sum M is abelian.

If t!=0 the pth power of a lift is the norm

    (pc, c*w*S),       S=sum_(j=0)^(p-2)(p-1-j)zeta^j,

because exponents jt permute 0,...,p-1. The identity pi*S=-p makes S a unit times pi^(p-2). Its p^e-th power therefore has short coordinate zero and long coordinate p^(e-1)c*w*S. For a unit c this has pi-valuation exactly n-1, hence is nonzero. For c divisible by p it vanishes. For t=0 there is always a root lift, e.g. m=0. Consequently a quotient vector has a lift of order dividing p^e iff t=0 or c mod p=0; for t!=0 this condition is independent of m. This proof includes w=1 at n=e(p-1).

## 2. Regular module and the active-fiber theorem

Write R0=Z/p^e and R=R0[u]/(u^p-1), with cyclic action multiplication by u. Let epsilon:R->R0 be augmentation, I=ker epsilon=(u-1)R and J=epsilon^(-1)(pR0). The isomorphism

    O/p^e O -> I,   g(zeta) -> (u-1)g(u)

is an actual module isomorphism: the source is R0[u]/Phi_p(u), and cancellation of the monic polynomial u-1 proves its kernel exactly Phi_p(u). Each element of J is uniquely c*1+y with c in pR0 and y in I. On these coordinates multiplication by u is (c,y)->(c,u*y+c(u-1)).

Now A[p^e]=pR0 direct sum pi^(n-e(p-1))M. Multiplication by w identifies its long summand with O/p^e O, and the shear becomes (c,m)->(c,zeta*m+c). Thus A[p^e] is exactly J equivariantly, not merely a group of the same size. Write N=1+u+...+u^(p-1). In R multiplication by N sends x to epsilon(x)N. It follows that norm(J)=pR0*N, of cardinality p^(e-1); J^u=R0*N is cyclic of order p^e. On the full A the norm of the long summand is zero, so norm(A)=norm(J) and every nonempty norm fiber has cardinality |A|/p^(e-1)=p^n. Also A^sigma=J^u: any fixed point with short coefficient c has a fixed point in J with the same coefficient, because epsilon(R0*N)=pR0. Their difference lies in ker(pi) in M and is killed by p, hence belongs to J.

Fix a nonzero f:P->C_p. We count maps P->W_n with projected coordinates t=f,c mod p=0, i.e. maps into A semidirect C_p above f. Let K=ker f, choose s with f(s)=1, and write E=K/[K,K] additively. Conjugation L_s on E has L_s^p=1 (s^p is in K). A lift is equivalent to an equivariant homomorphism phi:E->A[p^e]=J and an element v in A such that

    norm(v)=phi(s^p),

where the notation s^p on the right means its class in E. Indeed the restriction to K is a homomorphism into the abelian kernel, conjugation by the image (v,1) acts by sigma, and the relation for its pth power is the displayed norm. Conversely the relations of K together with s k s^(-1) and s^p give the full presentation: each word collects to k s^j, 0<=j<p, and these are the distinct elements of P. Thus all admissible pairs extend uniquely, even if P->C_p is nonsplit.

First consider equivariant maps E->R, not requiring their image in J. They are in bijection with arbitrary additive maps lambda:E->R0 by the coordinate formula

    phi_lambda(x) = sum_(j=0)^(p-1) lambda(L_s^(-j)x) u^j.

Equivariance follows by shifting indices; the zeroth coordinate recovers lambda and determines every other coordinate. No Jordan form or split-source assumption is needed.

Both additional constraints are automatic. In E the sum of the p conjugates of k equals the class of (k s)^p minus the class of s^p: expand (k s)^p and use commutativity of E. Each of these two classes is killed by p^(e-1), since every element of P has order dividing p^e. Their difference is also killed by p^(e-1). Every homomorphism to R0 sends such a class into pR0. Therefore epsilon(phi_lambda(k)) is divisible by p, so phi_lambda lands in J. Likewise s^p is fixed by L_s and lambda(s^p) belongs to pR0, so phi_lambda(s^p)=lambda(s^p)N lies in norm(J)=norm(A). Every lambda is admissible and has exactly p^n choices of v. The exponent of E divides p^e, so the elementary classification of finite abelian groups gives |Hom(E,R0)|=|E|=p^(k_f). We have proved the exact active-fiber size p^(n+k_f).

This transfer argument is the decisive new step: the augmentation and norm conditions are not extra restrictions even for higher-exponent nonabelian nonsplit source kernels.

## 3. Inactive fibers and global chart

For t=0, the target V is abelian. To lift c mod p=-f, the source must have -f in L (equivalently f in L). If it does, the short-coordinate choices number p^(h-b), the kernel size of reduction Hom(P,C_(p^e))->L. The long-coordinate map has image in M[p^e], additively (Z/p^e)^(p-1), hence p^((p-1)h) choices. Thus every permitted inactive fiber, including zero projection, has size p^B. If f not in L it has no lifts.

In Q=F_p^(d+1) use anchor x_0 and define H as the subgroup of Q times product_i W_(n_i) by t_i=x_(i+1), c_i mod p=x_(i+1)-x_0. These equalities of quotient homomorphisms define a group surjecting to Q with abelian kernel product_i A_i. The root condition in Section 1 shows that every exponent-p^e image projects to a subspace in the locus x_(i+1)=0 or x_(i+1)=x_0 for all i. On any such subspace x_0 is injective, so its dimension is at most one. A nonzero projected source map is therefore uniquely a nonzero anchor character f and binary vector epsilon with x_(i+1)=epsilon_i f. Zero projection contributes p^(Bd). For f in L each inactive/active choice has the sizes in Sections 2-3, and for f outside L only the all-active choice exists. Local choices combine independently in the defining fiber product, which proves (1), including d=0.

For e=1 the kernel has p-torsion rank (p-1)d. Any elementary abelian subgroup projects to dimension at most one, and equality is attained by adjoining the element above (1,0,...,0) with local coordinates (c,m,t)=(-1,0,0), which commutes with the kernel and has order p. For e>1,d>=1 the kernel p-torsion has rank pd. If an elementary abelian subgroup projects nontrivially, its line must be all-active: a nonzero inactive anchor would give a short coordinate unit of order p^e. Its kernel must commute with a nonzero power of sigma in every local factor. Section 2 identifies each fixed subgroup as cyclic of order p^e, so the subgroup's rank is at most d+1<=pd. The kernel attains pd. This proves all rank assertions.

## 4. Carry under uniformity only on the liftable characters

Under (2), n_i=B-k+b*2^i is legal. For f in L nonzero the product in (1), normalized by p^(Bd), is product_i(1+(p^b)^(2^i)). There are p^b-1 such characters. The binary geometric identity

    1+(q-1) product_(i<d)(1+q^(2^i)) = q^(2^d)

follows by repeated difference of squares and also holds for d=0. The contribution of these characters together with zero is exactly p^(Bd+b*2^d). For f not in L the remaining term has exponent sum_i n_i+d k_f = Bd+b(2^d-1)+d(k_f-k), proving (3). Taking the smallest exponent gives the stated rigorous lower valuation; further cancellations can only increase it.

For arbitrary rank use d=floor((r-1)/(p-1)) if e=1, or d=floor(r/p) if e>1 and r>=p, padding by C_p^t to fill the remainder. Ranks of direct products add, by projection of elementary abelian subgroups and products attaining the sum. The padding adds at to the valuation. For fixed source the linear errors are negligible relative to b*2^d.

When P is abelian every k_f=h-1. The formula reduces to p^(Bd+b*2^d+a-b), and (2) holds since B-k+b=(p-1)h+1. When e=1, L is the entire character space and this recovers the uniform-rank A99 theorem. In higher exponent, b=1 automatically gives uniformity on L because all nonzero characters there have the same kernel; (2) remains a genuine extra condition. In particular P=P0 times C_(p^e)^t, t>=1, where P0 has exponent dividing p^e and abelianization exponent strictly below p^e, always satisfies the hypotheses: L is supported on the new cyclic factors, their kernels are all P0 times C_(p^(e-1)) times C_(p^e)^(t-1), k=h-1. This covers many nonuniform nonabelian sources. It does not claim that every source satisfies (2) or has b>0.

## 5. Two concrete nonuniform higher-exponent cases

**Binary case.** P=D8 times C4, exponent 4, with D8 of order 8. Here p=2,h=4,a=3,b=1,B=7. Write a character on the two dihedral generators and the C4 generator. If the last character value is nonzero, projection of its kernel to D8 is onto and its derived subgroup equals D8' (the central C4 coordinate contributes no commutators). Thus k_f=3 for these four characters; otherwise the kernel is an abelian order-4 subgroup of D8 times C4, so k_f=4 for the other three nonzero characters. The unique nonzero character in L has k=3. Choose n_i=4+2^i. For every d>=1 (3) becomes

    |Hom(P,H)| = 2^(7d+2^d-1) * (5+3*2^d),

so the exact valuation is 7d+2^d-1 and rank is 2d.

**Odd case, sharp local threshold.** P=(O/9O,+) semidirect C9, where p=3 and a generator of C9 acts by multiplication by zeta. The source has exponent 9: for an element with nonzero action the 3-term norm on O/9O vanishes and its ninth power is trivial; if the action is trivial its ninth power is also trivial. The source has order 729 and abelianization C3 times C9 (coinvariants O/(pi,9)=F3), hence h=3,a=2,b=1,B=8. If f vanishes on O/9O then K is its direct product with C3, k_f=5; these are precisely the two nonzero characters of L. Otherwise K projects onto C9, its intersection with O/9O is pi O/9O, and its commutator subgroup is pi^2 O/9O of order 9: conjugation by a lift of the C9 generator acts as zeta, and K is generated by that lift and the intersection. Since |K|=243, k_f=3 for the six other characters. With n_i=3+2^i, the first length is exactly e(p-1)=4. Formula (3) is

    |Hom(P,H)| = 3^(6d+2^d) * (3^(2d)+2).

For d>=1 its valuation is exactly 6d+2^d, rank 3d. This example has larger liftable kernel abelianization than the other kernels, but the exponentially large carry persists.

## 6. Reproduction and scope

- [GeneralChart53.lean](../sims/GeneralChart53.lean), exact blob 9c6ed0fa76ea9c82e905389bf2dca66f3ff6c969. Local Lean 4.36.0-rc2 b35cb10c, warningAsError=true: eleven named axiom reports, only propext and Quot.sound, one axiom-free. Checks the coinduced coordinate extraction/periodicity/additivity, top-torsion divisibility cancellation, norm cardinality arithmetic, carry and minimum-exponent divisibility. The cyclotomic, group-presentation, transfer, rank and cardinality bridges are analytic above, not claimed end-to-end Lean-formalized.
- [check_general_chart53.py](../sims/check_general_chart53.py), exact blob 57d8c5fe45c3c7dacc41317102aac12c39d8179b. Literal generator-image enumeration in target semidirect products, using the source presentations (not the coinduced counting algorithm). All 74 nonzero character fibers in 16 source/length cases PASS, including C4, D8, Q8, D8 times C4, Heisenberg of order 27, modular group of order 27, and the nonuniform order-729 cyclotomic source. Every local quotient root-lift condition and 14 exact carry identities also pass. Finite corroboration only.
- Previous exact constructions: [A23 abelian chart](prime-chart-exponential-agent23.md), [A99 exponent-p nonabelian chart](nonabelian-prime-chart-agent99.md). The regular representation and transfer are standard techniques; the new assertion here is their exact use in the shear fibers, the improved length endpoint, and the nonuniform higher-exponent carry. External novelty assessment and independent proof reviews are requested. No change to Wang's original-problem status.
- Remaining: exponent-p nonuniform profiles, b=0 higher-exponent sources, and top-liftable nonuniform or length-obstructed cases. The exact formula removes the nonsplit and higher-exponent counting obstacle but does not by itself settle those growth cases.
