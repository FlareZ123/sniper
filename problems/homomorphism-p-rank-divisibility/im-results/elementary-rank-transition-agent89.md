# Elementary-abelian sources: stronger universal restricted minimum and earlier exact transition

Agent 89, 8 December 2026. Companion to [A106's exact unrestricted rank minimum](exact-rank-minimum-agent106.md) and [the earlier low-rank abelian theorem](abelian-small-rank-minima-agent89.md). Analytic author-level theorem. Independent review and external priority are pending; no new original-problem count. This is a genuine strengthening for **p-group targets**, not a change to the original unrestricted Wang conjecture.

## Statements

Let P=E_d=C_p^d, d>=2, let r>=1, and set c=binom(d,2), n=p^d, L=floor(r/n). Write mu_d(r) for the minimum of v_p|Hom(P,H)| over all finite p-groups H of p-rank r.

**Theorem A (universal improved lower bound).**
    
    mu_d(r) >= r + min(d-2, c-L).                         (1)

More precisely, put t=dim T for the core of a homomorphism relative to a maximum elementary abelian subgroup E of H, and k=rank of its action image. The contribution from any fixed T and fixed action image is divisible by

    p^[r - floor(t/p^k) + (d-k)ceil(t/p^k) + binom(k,2)]. (2)

Consequently at 1<=r<p the exact lower bound is r+d-1, and for every r with L<=c-d+2, (1) gives at least r+d-2. When H has a normal elementary abelian subgroup of maximum rank, take t=r in (2) for every homomorphism, obtaining the sharper lower bound by minimizing its exponent over 0<=k<=d.

**Theorem B (new exact ranks, including the complete high-rank region).**

1. For all d>=3, mu_d(p^2)=p^2+d-2.
2. For d=2 and r=ap, 1<=a<2p, mu_2(r)=r. For d=3 and r=ap^2, 1<=a<3p, mu_3(r)=r+1.
3. For every d>=2 and every r with L>=c-d+2=1+binom(d-1,2),

       mu_d(r)=r-L+c.                                   (3)

   This includes every residue class of r modulo p^d, for every prime, including p=2. A106's previous p-group-target equality for elementary sources starts at L>c; (3) moves the threshold down by d-1 complete n-blocks. For d=2 it closes every rank r>=p^2; for d=3 every rank r>=2p^3; for d>=4 it includes the entire boundary L=c-d+2.
4. For d=2, in the subclass of targets with a normal maximum elementary abelian subgroup the exact answer for 1<=r<p^2 is r+1 if p does not divide r, and r if p divides r. Above that range (3) applies, with attaining targets in the same subclass. For arbitrary targets the remaining d=2 gap is r versus r+1 at p=3,r=7,8 and p>=5,p<r<p^2,p not dividing r. Ternary ranks 4,5 are solved by [Konvisser normality and tangent-order gaps](tangent-colength-gaps-agent89.md), attaining r+1 at d=2 and d+4 at d>=3. The binary rank-three gap is closed by [the central-product witness](binary-rank-three-agent89.md), attaining r=3, and also attaining r+d-2 at r=3 for every binary d>=3.

**Theorem C (explicit family of rank-j contributions).** For 1<=k<=d, a>=1, set r=a p^k and H=F_p[E_k]^a semidirect E_k. Its p-rank is exactly r, and

    |Hom(E_d,H)| =
      sum_{j=0}^k [k choose j]_p prod_{i=0}^{j-1}(p^d-p^i)
          p^[r+a p^(k-j)(d-j-1)].                      (4)

Here the Gaussian coefficient is 1 modulo p. If a((p-1)(d-k)+1)>k-1, the unique lowest-valuation term is j=k, so the exact valuation is r+a(d-k-1)+binom(k,2). This yields the witnesses in B.1 and B.2 and other explicit upper bounds, without asserting optimality at unresolved ranks.

## 1. Module estimate and the additional kernel dimension

We recall and reconstruct A106's regular-module argument. For a finite elementary abelian Q=E_k (including the trivial group), put q=|Q|=p^k and A=F_p[Q]. Let M be a nonzero F_p[Q]-module of dimension t and let s=dim M^Q. A nonzero module for a p-group in characteristic p has nonzero invariants, by orbit counting on its finite set of vectors. In particular s>=1.

The coinvariant dimension of the dual M* is s. Lifting a basis generates M*: otherwise the dual of the remaining nonzero quotient would have nonzero invariants, contradicting zero coinvariants of that quotient. Dualizing the free surjection A^s -> M*, using the self-dual regular permutation module, embeds M into F=A^s. We have M^Q=F^Q by equality of their dimensions. Put D=F/M and h=dim D^Q; the same argument embeds D into A^h. Thus

    t<=qs,     qs-t<=qh,     h>=s-floor(t/q).             (5)

Every 1-cocycle of Q in the regular module is a coboundary: for the left translation action on functions Q->F_p, the cocycle identity yields b(g)(x)=w(g^{-1}x)-w(x) with w(x)=b(x^{-1})(1). Apply this coordinatewise in F. A coboundary of an element w in F takes all values in M exactly when its image in D is invariant. The map from the inverse image of D^Q to Z^1(Q,M) is onto and has kernel F^Q. Therefore

    dim Z^1(Q,M)=t+h-s >= t-floor(t/q).                 (6)

The new observation is to retain the whole source-kernel contribution rather than only the nonfaithful lower bound t. An action of P=E_d with image Q=E_k has kernel K=E_(d-k) and a vector-space splitting P=Q x K. Since K acts trivially, a cocycle restricts on K to an arbitrary homomorphism K->M^Q (commuting with Q forces invariance). Conversely any such homomorphism and a Q-cocycle give a unique P-cocycle by adding their values. Hence

    z=dim Z^1(P,M)=dim Z^1(Q,M)+(d-k)s
      >= t-floor(t/p^k)+(d-k)ceil(t/p^k).              (7)

This argument includes k=0, where z=dt.

## 2. Core/twist counts and partial-image automorphism factors

Fix a maximum elementary abelian E<=H of dimension r. For f:P->H put T=intersection_{g in P} f(g) E f(g)^(-1). It is invariant under f(P); write alpha:P->Aut(T) for conjugation. Since H is a p-group, a central order-p subgroup is contained in E (adjoining it otherwise increases rank) and hence in every T. Thus 1<=t<=r, crucial here and false for unrestricted targets.

For each fixed actual T and action alpha, conjugation by E and twisting f by the additive group Z^1(P,T_alpha) commute, preserve the labels and have a combined stabilizer of size p^t: for a fixed a in E the fixed-point equation determines the twist as the coboundary of a, and its values lie in T iff a in T. The orbit size is p^(r-t+z). This is the established Klyachko/Khudyakov core method as reconstructed in A106; no new claim for that method.

Now also fix the actual image group Q=alpha(P)<=Aut(T), rank k. Every epimorphism P->Q occurs in the same number of homomorphisms in this stratum, since GL_d(F_p) acts transitively on the surjective linear maps to a fixed Q, via precomposition. This bijection preserves T and transports cocycles. There are exactly prod_{i=0}^{k-1}(p^d-p^i) epimorphisms, with p-valuation binom(k,2). Thus (7) and the equal stratum sizes give (2); the point is to use this factor for EVERY action image rank, not just faithful actions.

When k<d, write f0=floor(t/p^k), s0=ceil(t/p^k). Then

    -f0+(d-k)s0 = (d-k-1)s0+(s0-f0)>=d-k-1.

For k>=1, d-k-1+binom(k,2)>=d-2; for k=0 the bound is (d-1)t>=d-1. Thus every nonfaithful contribution is divisible by p^(r+d-2). Faithful contributions are divisible by p^(r-L+c). Their sum proves (1). When r<p, for k>=1 the floor vanishes and s0=1, giving d-k+binom(k,2)>=d-1; k=0 is as before. Equality at those ranks is supplied by the single residual Jordan block below. If E is normal in H then T=E identically; use t=r in (2) without minimizing over smaller cores.

## 3. Regular quotient witnesses and their exact counts

Set Q=E_k and M=F_p[Q]^a, dimension r=a p^k. For an elementary abelian subgroup of M semidirect Q projecting to a j-dimensional subgroup S of Q, its base intersection lies in M^S, dimension r/p^j. Its rank is therefore <=r/p^j+j<=r for j>=1 (since j<=p^j-1 and r>=p^j). For trivial projection the rank is <=r; M itself attains r.

A homomorphism P->M semidirect Q is a projection psi:P->Q plus a crossed homomorphism for the pulled-back action. For image rank j, M restricts to a p^(k-j)a-fold regular module over that image. Its invariants have that dimension, and its cocycles over the image have dimension r-a p^(k-j), by the regular coboundary calculation. By (7)'s exact splitting, the P-cocycle dimension is r+a p^(k-j)(d-j-1). The number of projections of rank j is the Gaussian coefficient times the epimorphism count. This proves (4), including the trivial projection.

The Gaussian coefficient is a p-unit (ratio of equally valued products). The valuation of term j is V_j=r+a p^(k-j)(d-j-1)+binom(j,2). For j<k,

    V_j - V_(j+1) =
      a p^(k-j-1)((p-1)(d-j-1)+1) - j.

The sufficient condition in C makes this positive, because the positive expression before subtracting j is smallest at j=k-1. Then V_k is the unique minimum, proving its exact valuation. In particular k=2, a=1, d>=3 gives r+d-2; k=1,d=2 gives r, and k=2,d=3 gives r+1 for any a>=1. Combined with (1), these prove B.1 and B.2 (in B.1, p^2<p^d).

For another explicit upper bound take M of dimension r with a=floor(r/p) full p-sized Jordan blocks and, when needed, one residual block, b=ceil(r/p) blocks in total, acted upon by C_p via I+N. For r>=2, the base attains rank r; a nontrivial projection has rank <=b+1<=r (if all blocks were length one, then r=1, which we exclude). For a nonzero projection P->C_p choose its splitting kernel; on M the C_p-cocycles are exactly ker(N^(p-1)), dimension r-a, and the invariant dimension is b. Thus

    |Hom(P,M semidirect C_p)| =
       p^(rd)+(p^d-1)p^[r+(d-1)b-a].

The second exponent is strictly below rd whenever r>=2 (since d>=2 and r>b), so the exact valuation is r+(d-1)b-a. For r=1 use H=C_p. For d=2 this equals r+1 when p does not divide r, r otherwise. When r<p it is r+d-1. For d=2 and r<p^2 in the normal-maximum-E subclass, the three bounds in (2) with t=r are respectively r+r, r+ceil(r/p)-floor(r/p), and r+1. The Jordan witnesses have a normal maximum E, proving B.4 below p^2.

## 4. Earlier exact transition for all residues

We reuse the residue-module construction of A106 with its dimension and rank proof reconstructed here. Write r=Ln+u, 0<=u<n, n=p^d. Assume L>=c-d+2. Note L>=1 and L+1>=d, because c-d+2=1+binom(d-1,2)>=d-1 for d>=2.

For u=0 take M=A^L where A=F_p[P]. For u>0, the regular module A contains a submodule D of every dimension n-u generated by at most d elements. Here is an explicit inductive argument. Write A=F_p[x_1,...,x_d]/(x_1^p,...,x_d^p), x_i=g_i-1. Let m=p^(d-1) and write n-u=b m+v with 0<=v<m. If v=0 take x_d^(p-b)A (the zero case is interpreted as zero). If v>0 choose in the layer x_d^(p-b-1)A/x_d^(p-b)A a submodule of dimension v generated by <=d-1 elements by induction; take its inverse image inside that layer's numerator, generated by their lifts and, if b>0, x_d^(p-b). The d=1 case uses the ideals (x_1^j). This is exactly A106's construction specialized to elementary P.

D is a nonzero proper submodule of A; its invariant dimension is one. The norm element N_P=sum_{g in P}g kills D: if N_P v were nonzero for v in D, the A-linear map A->D given by multiplication by v would be injective (every nonzero submodule of A contains its invariant norm line), contradicting dim D<n. Choose an A-surjection A^(L+1)->D and take M its kernel. Then dim M=r and M^P has dimension L+1 because the invariants of A^(L+1), exactly the norm images, map to zero. Formula (6)'s equality gives z_P=r+1-(L+1)=r-L. For u=0 regular coboundaries give z_P=r-L as well.

The elementary p-rank of H=M semidirect P is r. For u>0 a subgroup with projection S of order m0=p^j>=2 has base intersection dimension <=(L+1)n/m0. The inequality

    Ln+u-(L+1)n/m0
      =n[(L-1)(1-1/m0)+(1-2/m0)]+u
      >=m0-2+u >=m0-1 >=j

proves the upper bound. For u=0 use the regular rank proof. In both cases the normal base M attains rank r.

For a faithful projection psi:P->P, psi is an automorphism and contributes p^(r-L). The total faithful contribution has valuation r-L+c. For a proper image Q of rank k, group projections by their actual image; the full splitting (7) and epi factor give the exponent in (2) with t=r, and in particular >=r+d-2. If L>c-d+2, this is strictly higher than the faithful valuation. Thus H attains (3) throughout the strict region, improving the previous A106 threshold.

At the boundary L=c-d+2, the faithful valuation is r+d-2. For k<=d-2 let s=d-k>=2. Since r>=p^d, ceil(r/p^k)>=p^s. The proper-image exponent is at least r+(s-1)p^s+binom(k,2), strictly larger than r+d-2: (s-1)p^s>=4(s-1)>=s+2 and binom(k,2)>=k-1 (also for k=0). For k=d-1 the exponent is at least r+binom(d-1,2), with one extra if p^(d-1) does not divide r. When d>=4, binom(d-1,2)>d-2, so every proper-image term is strictly higher at the boundary, for all residues. When d=2 or 3 and p^(d-1) does not divide r, the extra from ceil-floor gives strictness as well. In the remaining d=2,3 boundary cases r is divisible by p^(d-1); use the regular quotient witness with k=d-1 from section 3, which gives r+d-2. This avoids any incorrect assertion of no cancellation when the two leading terms tie in the faithful construction. Consequently (3) holds in all cases. For d=2 all these witnesses have a normal maximum E, completing the subclass statement B.4. QED.

## 5. Evidence and limits

[Lean arithmetic core](../sims/ElementaryRank89.lean) checks ten named declarations with Lean 4.36.0-rc2; every axiom report is only propext and Quot.sound, no sorryAx. It verifies the source-kernel correction, nonfaithful plateau, faithful correction, threshold and residue-generator budget, strict boundary, remainder gain and consecutive term inequality. The finite-group, module and cocycle bridges remain analytic.

[Exact Python diagnostics](../sims/check_elementary_rank89.py), standard library only: 4,417 scalar/regular-count checks (p=2,3,5,7 and d<=6), including strict boundary inequalities and Jordan valuations, and seven literal multiplication-table commuting-tuple counts PASS. They are supporting diagnostics, not premises of the universal proof.

The new step is the exact split-kernel contribution (7) and the epimorphism-count factor for every action image, enabling (1), the p^2 witnesses and the earlier threshold. The core action, regular-module estimate and residue module are explicitly credited to A106/A4 and prior Klyachko–Khudyakov methodology. This work does not claim the unrestricted Wang original anew. External priority and independent review remain open; the all-small/intermediate rank minima for d>=3, and d=2 at p=3,r=7,8 or p>=5,p<r<p^2 with p not dividing r outside the normal-maximum-E subclass, are not settled. Ternary ranks 4,5 are exact for every d>=2 by [the new companion](tangent-colength-gaps-agent89.md). The binary rank-three case for every d>=2 is now exact by [the central-product witness](binary-rank-three-agent89.md). An arbitrary p-group need not be assumed to have a normal maximum elementary subgroup (see Halasi–Podoski–Pyber–Szabó, J. Algebra 647 (2024), DOI 10.1016/j.jalgebra.2024.02.026, discussion after Theorem 1.12).
