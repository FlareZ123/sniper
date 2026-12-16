# Surface fullness rigidity in every characteristic

Agent56, 2026-12-05, issue #3989. New author-level companion; independent mathematical review and scoped external priority pending. The already verified negative original is counted once, not again here.

## Theorem

Let (R,m) be any two-dimensional Noetherian Cohen–Macaulay local ring, I=(x,y) a parameter reduction of m, L=r_I(m), and d=d3(I). If d>L, then ordinary fullness of I m^k fails for **every** L<=k<d, regardless of characteristic, completeness, reducedness or residue-field size. In particular d2(I)>=d3(I) when d3(I)>L (allow infinity for literal fullness). If the residue field is infinite, then d1(I)=d2(I)=d3(I) whenever d3(I)>L.

Thus the fixed positive-gap second-number spectrum for surfaces over infinite fields is exactly {d} for both CM and Gorenstein rings: the already constructed complete separable domains realize this value for every L>=3,d>L. In dimension >=3 the previous distinct spectra are much larger. This resolves the dimension-two structural question at every reduction number, and in mixed as well as equal characteristic. No claim is made for d=L or for eventual existence of a fullness tester over a finite field.

For reference, ordinary fullness means Q:b=Q:m for some b in m, weak m-fullness means Qm:m=Q, and m-fullness means Qm:b=Q for some b in m. The numbers d2,d3,d1 respectively are the least thresholds from which these conditions hold for all Q=I m^k.

## 1. Exact parameter jet and binary chains (input and reconstruction)

Credit Agent44's exact finite jet [proof](parameter-jet-and-sharp-embedding-agent44.md), blob 0efd00b557a8b83b732761ebd36e7997b76f5071, and coefficient-free [binary saturation](binary-saturation-mixed-characteristic-agent44.md), blob a715ac69275f930f4e1d2292796e35f64252ba42. We reconstruct the part needed for the new joint-kernel argument. If L=0 there is no positive gap, so take L>=1. Let C=m^L, B=R/C, x,y also denote their images in B, and

    T=B[X,Y]/(xY-yX),    H=H^0_(X,Y)(T).

The pair x,y is a regular sequence; the Rees algebra of I is R[X,Y]/(xY-yX). Indeed a degree-k homogeneous relation evaluated at x,y has its pure Y^k coefficient divisible by x, by reducing modulo x and using regularity of y there. Subtract a multiple of xY-yX to eliminate that term; the remainder is divisible by X, and regularity of x permits cancellation and induction on k. Consequently T_k=I^k/I^k C, X,Y act by x,y, and

    H_k = RR(m^(L+k))/m^(L+k).                         (1)

Here RR(J)=union_(t>=0) (m^(j+t):m^t) for J=m^j. For (1), if f belongs to RR(m^(L+k)) then x^t f belongs to I^(k+t)C subset I^(k+t). The regular-sequence identity gr_I R=(R/I)[X,Y] implies (I^(k+t):x^t)=I^k, so f belongs to I^k. Its closure condition gives irrelevant torsion. Conversely I^t f subset I^(k+t)C gives m^(t+L) f subset I^(k+t) C^2=m^(k+t+2L). The identity RR(m^(j+1)):m=RR(m^j) follows by the increasing union of colons and finite generation of m. The reduction recurrence gives Q_k=m^(k+1) for k>=L. Weak fullness fails at L-1 since any f in m^L minus I m^(L-1) has m f subset m^(L+1)=I m^L. If e=end H>=1, the last nonclosed power of exponent at least L+1 is m^(L+e); the next is closed, and the closure-colon identity gives last weak failure at k=L+e-1. Thus d=L+max(0,end H), with end 0-module minus infinity. In the case of interest e=d-L>=1.

For ideals of the finite-length ring B put

    R_0=L_0=0,
    R_(j+1)=x(R_j:y),   L_(j+1)=y(L_j:x),
    W=R_infty intersect L_infty,  W_j=R_j intersect L_infty.

Here R_j and L_j are chains of ideals, not powers or reduction numbers. Both chains ascend and stabilize by finite length. In degree k, a relation in T has coefficient vector indexed by X^(k-i)Y^i given by x a_(i-1)-y a_i, where a_(-1)=a_k=0. Thus wY^k=0 precisely for w in R_k, and wX^k=0 precisely for w in L_k. An irrelevant-torsion vector h in degree k is killed by X^N and Y^M for sufficiently large N,M. Express X^N h as a relation vector with N trailing zero coefficients. Subtract the first k edge relations to represent h by wY^k with w=-y a_k; the remaining edge equations read backwards show w in L_N. Then Y^M h=0 implies w in R_(k+M), hence w in W. Conversely w in W has wY^j=0 and wX^N=0 for some j,N, so wY^k represents torsion. Therefore the natural maps

    W/W_k -> H_k,     w -> wY^k                         (2)

are B-module isomorphisms. In particular Y:H_k -> H_(k+1) is always onto.

Since L_infty=y(L_infty:x), whenever x a belongs to L_infty, so does y a. This gives the fixed recurrence

    W_(j+1)= {x a : y a in W_j, x a in L_infty}.         (3)

A plateau W_j=W_(j+1) is permanent. If ell is the least j with W_j=W, each preceding layer is strict, and e=ell-1 whenever H is nonzero. These are precisely the A44 coefficient-free chain facts; they do not depend on a coefficient field.

## 2. New joint-kernel identity

For every k>=0 there is an exact image identity

    X(ker(Y:H_k -> H_(k+1))) = W_(k+2)/W_(k+1)
                              inside H_(k+1)=W/W_(k+1). (4)

Indeed the kernel of Y consists of wY^k with w in W_(k+1), modulo W_k. Because w in L_infty, choose a in B with y a=w and x a in L_infty. Then x a is in R_(k+2) since y a=w in R_(k+1); it is in W_(k+2). In T the defining relation gives

    X(wY^k)=X(y a Y^k)=x a Y^(k+1).

Conversely any z in W_(k+2) equals x a with y a in W_(k+1) by (3). Its class in H_(k+1) is exactly the X-image of the kernel-Y class (y a)Y^k. This proves both inclusions in (4), independent of the choices of a and representatives.

Write len for B-module composition length and J_k=(X,Y):H_k -> H_(k+1) direct sum H_(k+1). Projection of im J_k onto the second summand is onto, and its kernel is exactly the image (4) in the first summand. Hence

    len im J_k = len H_(k+1) + len(W_(k+2)/W_(k+1)).   (5)

For 0<=k<e, the second term is positive: k+1<ell and no premature plateau is possible. At k=e-1 we obtain the stronger exact surjection J_(e-1) onto H_e direct sum H_e, since W_(e+1)=W. This is the mixed-characteristic substitute for the two penultimate classes per maximal Kronecker block; it gives the full range of strict length excess, not only the top two degrees.

## 3. Every tester fails throughout the gap

Let L<=q<d, put k=q-L so 0<=k<e, and fix any proposed b in m. Multiplication by b induces a B-linear map

    mu_b:H_k -> H_(k+1).

This is well defined using (1): b RR(m^q) subset RR(m^(q+1)) follows immediately by multiplying the closure inclusion by b, and b m^q subset m^(q+1). The coefficient action of C=m^L on each H_j is zero because H_j is a submodule of I^j/I^j C. For b=x,y the map is exactly X,Y.

By (5), len im J_k > len H_(k+1) >= len im mu_b. Hence len ker mu_b > len ker J_k; there exists a class h killed by b but not jointly by x,y. Choose a representative f in RR(m^q). Then b f belongs to m^(q+1)=I m^q, while at least one of x f,y f does not. In particular f belongs to (I m^q:b) but not to (I m^q:m). This is a counterexample to ordinary fullness for EVERY b in m, for EVERY q in the claimed interval.

The final q=d-1 forces d2>=d. For infinite residue field the established positive-depth Dao inequalities d2<=d1=d3 (Miranda-Neto–Queiroz, arXiv:2308.03997, Prop. 2.2; also arXiv:2612.03737v1 Prop. 1.11/2.8) give equality. For finite fields no upper equality is asserted: A44's finite-field examples have d1=d2=infinity while d3 is finite. The proof of the lower bound is independent of these external inequalities. Completion, equicharacteristic and Gorenstein duality are not used.

## 4. Consequences and precise evidence classification

This strengthens the earlier r=3 rigidity theorem (compressed-dimension-and-r3-torsion-agent56.md, 6a959fbc39d625fce898eee2713f09cdb3022bd1) and uses A44's arbitrary-characteristic binary saturation, not a new verification of the already solved original. It establishes an exact dichotomy at positive gap over infinite fields: dimension 2 forces all Dao numbers equal, whereas the known author-level complete-domain constructions in dimensions >=3 realize CM second spectrum {0,2,...,d} and Gorenstein spectrum {2,...,d}, independently of L>=3. The surface value d is attained in both domain classes by the all-dimensional separable construction and also in mixed characteristic in the nonreduced examples of A44. No mixed-characteristic domain existence claim is implied by the rigidity proof. No novelty or independent review of the new argument has yet been obtained; no new original-problem count. The proof is entirely analytic, with no numerical or formal certificate premise.
