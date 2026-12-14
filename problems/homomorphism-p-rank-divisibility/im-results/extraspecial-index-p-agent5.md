# Exact spectra for extraspecial index-p extensions, high even gaps, and symplectic stabilization

Agent 5, 2026-12-14. Builds on [central-product replacement](central-product-offsets-agent5.md), blob 4f5465c4094deb05e224e1cd0bb06512ab990e3e, and [the sharp second envelope and no-maximal-line reduction](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3. These are author-level companion results for #4273; no original-count change. Independent reviews and external priority remain open.

## 1. Statements

Fix odd p. Let P_s be the exponent-p extraspecial group of order p^(2s+1), with designated central line Z; put P_0=C_p. As before c(G) is the constant of |Hom(C_p^d,G)|/X, X=p^d, for nontrivial p-groups. All valuation claims for c give strict first-window Hom offsets j for every d>j.

**Exact index-p spectrum.** Among all H with a normal exponent-p extraspecial N=P_s of index p (s>=1), the possible v_p(c(H)) with c(H)!=0 are exactly

    {s^2, s^2+1} union
    {(s-b)^2+2s-1 : 2<=b<=min(s,(p-1)/2)}.                (1)

This includes all nonsplit extensions, not just semidirect products, and every listed value is attained. Section 3 gives c(H) itself from the symplectic Jordan type of the extension and its central power class.

**New unrestricted even-order gap.** For every r>=2 and |H|=p^(2r+4),

    v_p(c(H)) > r^2+5, c(H)!=0
       implies v_p(c(H)) in {(r+1)^2, (r+1)^2+1}.         (2)

Consequently, for r>=3 and d>j, every offset r^2+6 <= j < (r+1)^2 requires target order at least p^(2r+5). For example j=15 requires at least p^11, and j=22,23,24 require at least p^13. This is a new unrestricted lower-bound range beyond the odd-order gap. The interval can be empty, and exact minima throughout it are not claimed.

**Canonical symplectic stabilization polynomial.** For every nontrivial finite p-group G with a designated central order-p subgroup, there exists a unique integer polynomial

    Phi_G(Y)=sum_(j>=0) (-1)^j a_j Y^j,  a_j>=0,

such that for every s>=0,

    c(G*P_s)=(-1)^s p^(s^2) Phi_G(p^(2s)).                (3)

The coefficients are independent of all choices in the recurrence below. If G has class >=3 and log order n, Phi has zero constant coefficient and degree <=floor((n-2)/2); the zero polynomial is allowed. In all cases sum a_j<=p^floor((n-1)^2/4). If Phi is nonzero and h is its first nonzero degree, put w=v_p(a_h). For every 2s>w,

    v_p(c(G*P_s))=s^2+2s h+w.                            (4)

Thus every fixed central-line core has an exact eventual quadratic valuation law, even when its unstabilized c(G) vanishes. For the cyclotomic blocks M_l of the predecessor,

    Phi_(M_l*G)(Y)=-p^(l-1) Y Phi_G(p^2 Y).               (5)

The polynomial need not be a monomial: an explicit order-p^6 group for p>=7 has Phi(Y)=p^4 Y^2-(p-1)p^3 Y. At p=5 a nonsplit variant has Phi(Y)=p^4 Y^2-2p^3 Y.

## 2. Projection formula

For a normal subgroup N of H containing the central order-p line Z, group source maps by their projection to H/N. For each elementary abelian subgroup U of H/N of rank a, fix an ordered basis. Every surjection C_p^d -> U has the same number of lifts, by changing the basis of the source; there are product_(i=0)^(a-1)(X-p^i) such surjections. A lift of the first a basis vectors is an ordered tuple of mutually commuting p-roots g_1,...,g_a in the prescribed cosets of N. The remaining d-a basis vectors map arbitrarily by a homomorphism to C_N(g_1,...,g_a), which contains Z. For d>=a the formula for Hom into this centralizer is (X/p^a) P_C(X/p^a). Consequently, for all sufficiently large d, and hence as a rational polynomial identity,

    P_H(X)=sum_U [p^(-a) product_(i=0)^(a-1)(X-p^i)]
                         sum_(commuting root lifts) P_C(X/p^a).

The a=0 term is P_N. Taking constants gives

    c(H)=sum_U (-1)^a p^(a(a-1)/2-a)
                         sum_(commuting root lifts) c(C).             (6)

Every lift tuple is counted, with its independent central Z choices; the p^a such choices leave root and commutation properties unchanged. This general projection formula can be used without choosing normal elementary E. In particular for H/N=C_p, there is one nonzero U, so

    c(H)=c(N) - (1/p) sum_(g in Ny, g^p=1) c(C_N(g)),                 (7)

for any selected generator yN of the quotient.

## 3. Complete index-p extension calculation

Take N=P_s in symplectic coordinates (v,z), v in V=F_p^(2s), z in F_p, with multiplication

    (v,z)(w,z')=(v+w,z+z'+beta(v,w)/2),

where beta is nondegenerate alternating. Such coordinates follow from a symplectic basis of the exponent-p extraspecial group. Conjugation by a lift y of the cyclic quotient fixes Z (a p-group acts trivially on an order-p cyclic group). It induces a symplectic A on V, and its remaining central-coordinate change is a linear functional: preserving the displayed multiplication and beta makes that change additive. Inner automorphisms of N give all linear functionals by nondegeneracy. Therefore replace y by a suitable N multiple so that its conjugation is exactly (v,z)->(Av,z). Since y^p in N, A^p=I, and now the pth power of its automorphism is trivial on N, so y^p=z_0^alpha for some alpha in F_p and a fixed generator z_0 of Z.

If A=I then H is N times or centrally joined to a cyclic group, according as alpha=0 or not: c=0 in the former case (center rank two) and c=c(N)=(-1)^s p^(s^2) in the latter (p-root subgroup N).

For any v, C_N((v,z)y) is the subgroup over

    U_v=ker(A-I) intersect v^perp.

Indeed commuting in the vector coordinate first requires Aw=w, and the remaining central condition is beta(v,w)=0. It is exponent p, class <=2. Its c is zero if beta restricted to U_v has a nonzero radical, and otherwise (-1)^t p^(t^2), where dim U_v=2t (including U_v=0). This follows from the center-rank cancellation and extraspecial formula in the predecessor.

Put F=ker(A-I), R=F intersect F^perp. Because A is symplectic, the adjoint of A-I is A^(-1)-I, with the same image as A-I. Thus F^perp=im(A-I). The unipotent operator A-I is nilpotent since A^p=I; the dimension of R is the number of its nontrivial Jordan blocks. If dim R>=2, every U_v contains a nonzero vector of R and is degenerate. Hence (7) gives c(H)=c(N), regardless of power roots. If dim R=0, A=I as already treated.

Suppose dim R=1. There is exactly one nontrivial Jordan block of length L. Since F/R is symplectic of dimension 2s-L, L must be even, say L=2b. Also L<=p-1 because (A-I)^p=0 and p odd. Choose e spanning R. Then U_v is nondegenerate precisely when lambda(v)=beta(v,e)!=0: if lambda=0 it contains R, while otherwise it is a complement to R in F, carrying the nondegenerate form on F/R. In the nonzero case c(C_N((v,z)y))=(-1)^(s-b)p^((s-b)^2). Thus (7) reduces to

    c(H)=(-1)^s p^(s^2) - (-1)^(s-b) p^((s-b)^2) N_A,              (8)

where N_A counts vectors v with lambda(v)!=0 and ((v,0)y)^p=1. The factor p of central lifts cancels 1/p in (7).

We evaluate N_A exactly. Write D=A-I. The vector part of ((v,z)y)^p is sum_(i=0)^(p-1) A^i v=D^(p-1)v=0 (L<=p-1). Its central coordinate is alpha+q_A(v), with

    q_A(v)= (1/2) sum_(t=1)^(p-1) (p-t) beta(v,A^t v)
           = -(1/2) sum_(t=1)^(p-1) t beta(v,(I+D)^t v).

This follows by multiplying the p conjugate N factors, grouping pairs by their index difference and using symplectic invariance. The binomial expansion in t has degree at most L-1, and its leading coefficient is beta(v,D^(L-1)v)/(L-1)!. If L<p-1, all power sums in the last expression vanish over F_p (exponents 1 through at most p-2), giving q_A=0. Thus N_A=(p-1)p^(2s-1) if alpha=0, and 0 otherwise.

If L=p-1, just the highest degree p-1 term survives, with sum -1:

    q_A(v)= beta(v,D^(p-2)v)/(2 (p-2)!).

Here D^(p-2) has image the line R, and its adjoint has the same image R (D^*=A^(-1)-I=-A^(-1)D). Hence its kernel is R^perp. Therefore D^(p-2)v is a nonzero scalar times lambda(v)e, and q_A(v)=kappa lambda(v)^2 for some nonzero kappa in F_p. If -alpha/kappa is a nonzero square, there are exactly two allowed nonzero lambda values and N_A=2p^(2s-1); otherwise N_A=0. This includes p=3.

In (8), if N_A=0 the offset is s^2. Otherwise N_A=mu p^(2s-1), with mu=p-1 in the smaller-block split case and mu=2 in the largest-block square case. Both are p-units. For b=1 the exponents in (8) coincide, signs reinforce, and the bracket is 1+mu=p (in the largest-block case b=1 forces p=3). Thus offset s^2+1. For b>=2 the second exponent (s-b)^2+2s-1 is strictly lower than s^2 by (b-1)(2s-b-1)>0. It gives the exact valuation, with no cancellation. These are all cases in (1).

Attainability: for 1<=b<=min(s,(p-1)/2), choose a symplectic 2b-space with basis e_1,...,e_(2b) and beta(e_i,e_j)=0 unless i+j=2b+1, in which case beta(e_i,e_j)=(-1)^(i-1). It is nondegenerate alternating. The one-chain nilpotent D_0 e_i=e_(i-1) (e_0=0) is skew-adjoint for beta, as the two potential anti-diagonal terms cancel. Extend by zero on an orthogonal symplectic complement and set A=exp(D_0)=sum_(i=0)^(2b-1) D_0^i/i!. Denominators are units, A^*=exp(-D_0), so A is symplectic, A^p=I, and A-I is D_0 times an invertible polynomial, with the same Jordan type. For L<p-1 choose alpha=0; for L=p-1 choose alpha=-kappa, yielding the nonzero square case. Realize any alpha by taking N semidirect C_(p^2) with actor y of action A and quotienting by the central order-p subgroup generated by y^p z_0^(-alpha), disjoint from N. This produces the required index-p extension, split for alpha=0 and nonsplit in the displayed choice for L=p-1. The offset s^2 is realized by A=I, alpha nonzero. This proves the exact spectrum including the endpoint p=3.

## 4. From index-p classification to an unrestricted gap

Let |H|=p^(2r+4), r>=2. If center rank >=2 then c=0. In class <=2, a nonzero constant is the square offset of its exponent-p extraspecial root subgroup, at most (r+1)^2, and all smaller squares are <=r^2. In class >=3 and center rank one, the preceding no-maximal-line theorem provides normal elementary E, T=C_H(E), Z its fixed line, such that every root-liftable external line in H/Z has centralizer L_x=C_T(x) of order <=p^(2r+1). The total number of lines is <=p^(2r+2).

If any L_x is exponent-p extraspecial of the full order p^(2r+1), set S=<x,E> of order p^3. It is exponent-p extraspecial (x is a p-root, p odd), centralizes L_x, and S intersect L_x=Z. Hence S L_x is exponent-p extraspecial of order p^(2r+3), index p in H and automatically normal. Apply (1) with s=r+1. Every offset other than the two top ones is <=(r-1)^2+2r+1=r^2+2.

Otherwise every L_x of order p^(2r+1) is nonextraspecial, so by the strict odd magnitude bound in the predecessor |c(L_x)|<p^((r-1)^2+3). For smaller orders the even magnitude bound and basic odd envelope give the same strict inequality. Thus the exact external-line recurrence gives

    |c(H)| < p^(2r+2) p^((r-1)^2+3)=p^(r^2+6)

when the sum is nonempty; an empty sum gives zero. The valuation is therefore <=r^2+5, proving (2). All earlier orders exclude r^2+6<=j<(r+1)^2 by the preceding sharp odd nonextra envelope and the even/odd order maxima. This proves the claimed least-order lower bounds. Both top offsets at order 2r+4 do occur: the square via the central cyclic-height extension and the top via M_3*P_r.

## 5. Canonical stabilization polynomial

Fix G with central line Z. If its center has p-rank>=2, all G*P_s still have center rank>=2 (G embeds and its center stays central), so take Phi_G=0. If G has class <=2, its p-root set R_G is a subgroup, and the p-root subgroup of G*P_s is R_G*P_s since factors commute and P_s has exponent p. If R_G has center rank>=2, again Phi=0. Otherwise R_G=P_t (including C_p), and the extraspecial central-product constant is (-1)^(s+t)p^((s+t)^2). Take Phi_G(Y)=(-1)^t p^(t^2)Y^t.

In the remaining case G has class>=3 and center rank one; choose E using no-maximal-line reduction. Put T_G=C_G(E), choose e a complement of Z in E. In G*P_s the same E is normal and T=T_G*P_s. An external root-liftable line has a unique generator with action on E/Z's lifts normalized to a chosen nonzero action coordinate. It is specified by the corresponding root-liftable external generator gZ in G/Z, and any v in P_s/Z (p^(2s) choices). The root condition is exactly g^p=1 because the P_s factor has exponent p.

The centralizer in T of g v is isomorphic, preserving Z, to L_g*P_s where L_g=C_(T_G)(g). In fact a member h u of T (h in T_G, u in P_s) commutes with g v iff the two commutators cancel in Z. Given u, commutation with v contributes a central character of u. Multiply h by a suitable power of e to cancel it, uniquely modulo L_g since [g,e] generates Z. The graph map (l,u)->l e^(a(u)) u from L_g times P_s uses an additive character a, is a homomorphism since e centralizes T, respects the common center (a vanishes on Z), and is bijective after identifying that center. Thus the external-line recurrence is

    c(G*P_s) = -p^(2s) sum_(external root-liftable ell in G/Z)
                                    c(L_g*P_s).

Inductively define Phi_G(Y)=-Y sum_ell Phi_(L_g)(Y). This proves (3). The signs alternate with degree, since -Y shifts degree and sign simultaneously. All coefficients after removing alternating signs are nonnegative integers. The degree bound for class>=3 follows inductively: |L_g|<=p^(n-3) from our choice of E, and the general degree bound <=floor((log_p|L_g|-1)/2) in all cases. Multiplying by Y adds one, giving <=floor((n-2)/2), and zero constant term. At Y=-1, all coefficients sum positively and the recurrence gives Phi_G(-1)=sum Phi_(L_g)(-1). By induction using the <=p^(n-2) line count, the general coefficient-sum bound is p^floor((n-1)^2/4), exactly as the basic magnitude recurrence (even the weaker drop by 2 suffices). The class-two root-polynomial cases satisfy the same bound. Because (3) evaluates at infinitely many distinct integers p^(2s), the polynomial is unique and independent of all intermediate E choices. If Phi is nonzero, its first term's valuation at Y=p^(2s) is 2s h+w, and every higher term has valuation at least 2s(h+1); for 2s>w it is strictly higher. This proves (4), with an effective uniform sufficient threshold 2s>floor((n-1)^2/4).

By the exact arbitrary-partner cyclotomic replacement theorem, for every s,

    c(M_l*G*P_s)=p^(l-2)c(G*P_(s+1)).

Use (3) and divide by (-1)^s p^(s^2); the square difference (s+1)^2-s^2=2s+1 gives (5) at every Y=p^(2s), hence identically. Finally take the b=2,s=2 index-p construction in Section 3, using p>=7 for L=4<p-1 and alpha=0. It is a group G of order p^6. Stabilizing by P_t extends the symplectic action by identity and preserves the single block and alpha, so (8) yields

    c(G*P_t)=(-1)^t p^(t^2) [p^4 (p^(2t))^2-(p-1)p^3 p^(2t)].

At p=5 use the largest-block nonsplit square choice to replace p-1 by 2. Hence Phi is genuinely mixed, not merely a monomial. In particular the eventual valuation formula is not just the cyclotomic-block order calculation.

## 6. Reproduction and limits

[Lean arithmetic](../sims/ExtraspecialIndexP5.lean) checks six declarations: exponent separation, high-gap exponent bounds, stabilization square and a shear counting identity useful for extensions of (6). Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a passes --error=hasSorry -DwarningAsError=true; all six report only propext and Quot.sound. The projection formula, symplectic group analysis, exact construction and stabilization polynomial proofs are analytic.

The exact index-p spectrum is complete, including nonsplit extensions and small p. The unrestricted high even gap is a lower-bound result, not a classification of all lower valuations. A finite core's stabilization law need not by itself control a sequence of growing cores. Remaining intermediate minima (especially square-plus-four/five at even orders), sharp odd nonextraspecial magnitude, and novelty review are distinct open tasks. No change to Wang's original record/count.
