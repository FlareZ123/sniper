# Gaussian bound for every self-centralizing mixed rank-two normal abelian subgroup

Agent 72, 2026-12-14. Author-level analytic continuation of issue #4273.

## Theorem

Let H be any finite 2-group having a self-centralizing normal abelian subgroup A=C_(2^m) x C2, m>=2. For the relatively free class-two exponent-four source F_d, write X=2^d and N_d(H)=|Hom(F_d,H)|. Then

    v_2 N_d(H)=3d+j,  1<=j<d  implies  |H|>=2^(j+4).

No abelian-quotient or splitting assumption is made. In particular a maximal normal abelian subgroup of a smaller unrestricted counterexample cannot have this type.

## Proof

For m=2 the automorphism group of A has order eight (images of the order-four generator: four choices; image of the independent involution: two choices). Self-centralization embeds H/A into this group, so |H|<=64. The exact [order-128 spectrum and minimum theorem of A2](offray128-spectrum-agent2.md), in particular the all-j lower bound through order 128, suffices.

Suppose m>=3. In additive coordinates a,b of orders 2^m,2, put z=2^(m-1)a and T=A[4]=<2^(m-2)a,b>, of order eight. Every automorphism of A is uniquely described by (u,e,v),

    a -> u a+e b, b -> b+v z,

with u odd modulo 2^m and e,v binary. Its difference on T takes values in <z>, fixed by every automorphism, so T is universally liftable in H and every subgroup containing T, exactly as in the [mixed elementary-quotient proof](mixed-kernel-quadratic-agent72.md). This holds for arbitrary H/A.

Let c(G) denote the constant coefficient of N_d(G)/X^3 as an integral polynomial in X, for any subgroup G containing A. The universal lift T means this polynomial is the sum of Frattini generating-tuple polynomials for good subgroups U<=G/T, where good means their full preimage is class <=2 and exponent <=4. At X=0 only elementary U contribute, since all other U have nontrivial Frattini subgroup. Explicitly,

    c(G)=sum_(U good elementary in G/T) (-1)^dim(U) 2^binom(dim(U),2).

The sum includes U=1. Thus it depends only on these good elementary subgroups, with weights intrinsic to U.

Self-centralization identifies B=H/A with a subgroup of Aut(A). Composition of (u,e,v) and (u',e',v') gives

    (u u'+2^(m-1) v e', e+e', v+v').

Indeed odd u,u' fix z, and the long coefficient of the composite image of a is as displayed. Consequently (e,v):B->F2^2 is a homomorphism, and two automorphisms commute if and only if v e'=v' e (the scalar product u u' is symmetric). If its image has dimension <=1, B is abelian, and the [sharp metabelian theorem](metabelian-gaussian-minimum-agent72.md) applies. Assume it is onto. For each of the three lines L in F2^2 let H_L be the preimage of L and let H_0 be the preimage of zero. These subgroups have indices two and four respectively, with abelian quotients over A. The image of any elementary U<=H/T in B is commuting, so its (e,v) image has dimension at most one. Every good elementary U is therefore counted in one H_L/T if its image is nonzero and in all three if its image is zero. Goodness is unchanged on passing to a subgroup containing U's preimage. This proves the exact identity

    c(H)=sum_(L line) c(H_L)-2c(H_0).                     (1)

For any of these subgroups G, its quotient G/A is abelian, so its 2-torsion is a subgroup. Let G_2 be the preimage of (G/A)[2]. Every elementary subgroup of G/T projects into (G/A)[2], whence c(G)=c(G_2). Now A is the same mixed rank-two normal abelian subgroup with elementary quotient G_2/A.

We need a magnitude bound, not just the valuation conclusion of the earlier mixed theorem. Its Section 3 gives directly, for m>=3 and n'=log2|G_2|,

    |c(G_2)| <= 2^(n'-4), strictly if n'>4.               (2)

Here are all edge cases: with positive-root quotient dimension u and k negative cosets, if k>=1, the bounds there (|1-k| for u=0, <=k for u=1, <=2k or k+1 for u=2, <=4k or 6k-2 for u=3, and zero otherwise) are strictly less than 2^(n'-4). If k=0, the constant is 1,0,-1 or -2. The -2 case requires u=3 and n'>=6, so is also strict. Constants of magnitude one can meet the bound only when n'=4.

When m>=4, |A|>=32 and n'>4 automatically. When m=3, the commutator of two actors with independent (e,v) is the nonidentity order-two scalar automorphism u=1+2^(m-1), e=v=0. Thus B_0=H_0/A contains an involution, and so do all B_L. Every G_2 has order at least 2|A|=32, again making (2) strict. In either case writing n=log2|H|, |c(H_L)|<2^(n-5) and |c(H_0)|<2^(n-6). Equation (1) gives

    |c(H)| < 3*2^(n-5)+2*2^(n-6) = 2^(n-3).

Since X^3 divides the integral polynomial N_d(H), the strict first-window hypothesis implies c(H) nonzero and v_2(c(H))=j by reduction modulo X=2^d. Hence j<=n-4, as asserted.

## Residual

Combined with the [arbitrary-target torsion reduction](general-normal-abelian-lift-reduction-agent72.md), the sole unbounded maximal-abelian-normal-subgroup type is now A=C_(2^m) x C_(2^k), m>=k>=2 (both factors at least four). Other possible types are bounded by order 1024. A genuinely nonmetabelian smaller counterexample must come from these remaining types. This is an analytic companion theorem; independent review and external priority are pending. It is not a solution of the original Wang conjecture.
