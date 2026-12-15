# Reconstruction of all five-spine caterpillars with a zero leaf count

Agent 139, 2026-12-15. All-order author theorem toward Bingham et al. Conjecture 6.1 (arXiv:2610.31785v1). Independent mathematical and source/priority review pending.

**Theorem.** Among caterpillars with exactly five nonleaf spine vertices, the fourth t-principal specialization determines whether at least one internal spine vertex has no attached leaves. If at least one has no attached leaves, it determines the tree up to isomorphism, with no bound on order. In fact it distinguishes all five internal-zero-pattern classes (up to reversal), and distinguishes each from the all-positive class.

Write the leaf vector (a,b,c,d,e), with a,e>=1 and b,c,d>=0, modulo reversal. Let F_j be the t^j coefficient and R_k=sum_{j<=k} binom(4-j,k-j)F_j the available-palette polynomial, as in the [off-center-zero proof](off-center-zero-full-reconstruction-agent139.md); abbreviate r_j=[q^j]R_3, f_j=[q^j]F_4. Put S=a+b+c+d+e; the order is n=S+5. The general distance invariants of the specialization are
    J=c(a+e-1)+bd+a+e+ad+be,
    L=6(a+e+ad+be)-5ae,
    {b+d+3,a+c+e+2}.
Indeed the second moments determine D(-1), D(-1/2), D(-1/3); the distance polynomial differences must be multiples of z^2(z-1)(z+1)(2z+1)(3z+1). The degree-four, five, six coefficients of D are 1+S-c+c(a+e)+bd, a+e+ad+be, ae. Their relevant linear combinations are J and L. The third invariant is the unordered bipartition from D(-1).

## 1. Distinguish the zero patterns

We may assume S>=5 (n>=10). The accompanying [exact checker](../sims/check_multiple_zero_full139.py) enumerates the 13 unoriented vectors with S=2,3,4 and distinguishes their full available-palette polynomials at each fixed order. The order distinguishes different S.

If all five counts are positive, each spine+leaf block contains at least one nonzero color. To use all four colors, colors 2 and 3 occur: in distinct blocks they require at least three extra units beyond the baseline five, and in the same block they require at least four extra units. Therefore f_7=0; also r_3=0. In every internal-zero class f_7 is positive.

For central-zero and off-center-zero vectors (exactly one zero), the two companion theorems [central](central-zero-full-reconstruction-agent139.md), [off-center](off-center-zero-full-reconstruction-agent139.md) prove reconstruction and give respectively
    r_3=0, r_5 even, f_7 in {8,18,40};
    r_3=0, r_5 odd, f_7 in {8,18,20,30}.
The vanishing r_3 also follows immediately from the four positive blocks.

For adjacent internal zeros orient (a,0,0,d,e) with a,d,e>=1. Indicator notation A_i=[a=i], E_i=[e=i], D_i=[d=i], C_i=[c=i], X=a+e. Its low coefficients are
    r_3=0,
    r_5=1+2A_1+4D_1+2D_2+4E_1+4[X=2]+2[X=3],
    f_7=16+10A_1+12D_1+20E_1+12[X=2].
The odd r_5 separates it from central-zero, and f_7 in {16,26,28,36,38,48,58,70} separates it from off-center-zero.

For separated zeros (a,0,c,0,e), c>=1, the identities are
    r_3=2, r_5=2(S+4)+2(A_1+E_1), f_7=10S+16+10(A_1+E_1).
For triple zeros (a,0,0,0,e) the identities are
    r_3=2, r_5=2(S+4)+4(A_1+E_1), f_7=10S+24+20(A_1+E_1).
We have used S>=5 to omit the impossible very small sum terms. These two classes have r_3=2, unlike every other class, and f_7-5r_5 equals -24 in the first and -16 in the second. Thus the five internal-zero classes and the all-positive class are pairwise distinguishable.

All low identities are exact finite polynomial expansions: group proper spine colorings by the exact set Z of positive-leaf positions colored zero, then expand the remaining leaf factors by the multinomial formula. A zero-spine leaf factor starts at its leaf count, so for coefficients through q^8 only finitely many exact count tuples on Z can contribute; palettes lacking zero contribute only at exponent >=n. The checker verifies each of the 35 adjacent-zero, 49 separated-zero and 24 triple-zero cases as a polynomial identity in every unrestricted leaf count, including all omitted zeros. The one-zero coefficient proofs use the same exact method.

## 2. Adjacent zeros: reconstruction by second moments

Let H=a+e, S=H+d, for vector (a,0,0,d,e). Then J=H+ad, L=6J-5ae. Thus P=ae is determined. The unordered bipartition fixes either H'=H,d'=d or H'=d+1,d'=H-1. In the first case J determines a (d>=1), then e. In the swapped case equality of J is equivalent to
    d(a-1)=d'(a'-1).
Put x=d, y=d'=H-1, and rho=(a-1)/y=(a'-1)/x. The endpoint constraints imply 0<=rho<1. Then
    a=1+rho*y, e=y(1-rho), a'=1+rho*x, e'=x(1-rho).
The equal product difference is
    P-P'=(1-rho)(y-x)(1+rho*(x+y)).
For a genuinely different swap x!=y this is nonzero. Hence this case is impossible, completing adjacent-zero reconstruction.

## 3. Triple zeros

For (a,0,0,0,e), X=S=a+e and L=6X-5ae give the unordered endpoint pair immediately.

## 4. Separated zeros

For (a,0,c,0,e) with c>=1, J=(c+1)X-c and L=6X-5P, X=a+e, P=ae. As S=X+c, the quadratic
    J=-X^2+(S+2)X-S
implies either X'=X, or X'=S+2-X=c+2 and c'=X-2. When X'=X, c is fixed and L gives P, hence unordered endpoints. Assume the latter swap is distinct.

The coefficient r_5 gives A_1+E_1, the number of singleton endpoints. Two singleton endpoints force X=2; one singleton gives P=X-1, hence L=X+5 determines X. We can therefore assume there are no singleton endpoints in either competitor. Then X,X'>=4 and c,c'>=2 (by the swap).

From the same low table used in section 1, for S>=5 one obtains
    f_8-2r_6
      =4S^2+4S+2+2c+(8S-4)(A_1+E_1)+10(A_2+E_2)
       +8C_1+10C_1(A_1+E_1)+8A_1E_1.
For clarity, the empty zero-set contributions to r_6 and f_8 are respectively
    (a^2+c^2+e^2+11S+16)/2,
    4S^2+a^2+c^2+e^2+15S+2c+18.
The exact singleton and pair contributions are in the checker; the triple zero-color set can contribute to these coefficients only when S<=4. With A_1=E_1=C_1=0, the displayed invariant fixes c+5(A_2+E_2).

Exchange competitors if necessary to have c'>c. Put k=A_2+E_2, k'=A'_2+E'_2. Then c'-c=5(k-k')>0. If k=2, then X=4 and c'=2 cannot exceed c>=2. Thus k=1,k'=0, c'=c+5, X=c+7, X'=c+2. Orient the first vector with a=2, e=c+5. Equality of L gives P'=2X'. Since the primed endpoints are both at least 3, we get
    (a'-2)(e'-2)=4,
so up to reversal the primed pair is (3,6) or (4,4). The two residual vector pairs are exactly
    (2,0,7,0,12) vs (3,0,12,0,6),
    (2,0,6,0,11) vs (4,0,11,0,4).
Direct exact expansion of the available-palette polynomial gives r_6=224 vs 218, and 195 vs 189, respectively. Neither pair is equal. This completes separated-zero reconstruction, and all internal-zero patterns are settled by combining with the two one-zero theorems.

## Scope and reproducibility

This proves reconstruction of **every five-spine caterpillar having at least one internal zero leaf count, against every other five-spine caterpillar**, and leaves only comparisons within the all-positive five-spine class at this fixed spine length. It does not assert reconstruction against arbitrary other spine lengths or prove the unrestricted original conjecture. The checker passes 108 universal symbolic cases, two residual comparisons, and the 13 small-order trees locally. Independent review, a complete Lean formalization and source/priority clearance remain outstanding. No original-solution count changes.
