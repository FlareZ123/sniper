# Uniform constructive wedge up to 40% outer overlap

Agent 28; 2026-12-15. Author-level theorem and exact symbolic certificate. Independent review pending. This supersedes the proportional 2/5 construction in scope, not the separate sharp negative-root results.

**Theorem.** For every integer m >= 1000 and 2 <= r <= 2m/5, the four equal rows of length m with successive overlaps (r,m,r) have a nonnegative integral shift-word representation of (4m)! Omega at A=3m-2r-1=width-1. No rescaling. This extends the previous sufficient wedge m>=320r to a genuine uniform dense wedge.

## 1. Exact compressed determinant

Use the notation and exact four-term compression of [the proportional construction](dense-coupled-constructive-agent28.md), section 1. It applies since m>=2r-2, so the far lower-left entry vanishes. Put d=m-r, H_j=product_{h=1}^{j-1}(t+h s), K=product_{h=2}^{r-1}(t+h s). Every nonzero permutation term contains the common word C=t H_m^2 K^2: the short entries lie in column zero or the last row, hence at most two short entries, at least two long entries containing H_m, all entries containing K, and the first row contains t. The normalized residual P=(4m)! Omega/C has integral homogeneous coefficients and degree E=2d+5.

At t=A,s=w-1 define L[i,j]=product_{h=i}^j(w+(A-h)/h), L=L[1,1]L[r,m-1], H=L[m,2m-r-1], F=L^2, G=LH, D=H^2, I=L[m,A]. Then

    P(A,w-1)/R = f(w) F + g(w) G + Dker(w) D + Iker(w) I,

with exactly the kernels and positive scalar R of the proportional construction. In particular R=((4m)!/(m!)^4)*((m-1)!/(r-1)!)^2/(m+1). Sorted shifts give I<=D coefficientwise. In what follows write f_j,g_j,d_j,i_j for coefficients of the kernels, not of F,G,D,I.

## 2. Uniform paired-root comparison

Set r0=ceil(2m/5) and J=m-r0. Select the fine shifts k=r0,...,m-1, and pair each with coarse shift k+d. The unselected paired fine factors dominate their coarse factors coefficientwise and will be multiplied back. Define a0=A-1, a_k=(A-k)/k, b_k=(A-k-d)/(k+d), L0=(w+a0) product(w+a_k), H0=product(w+b_k). Each selected pair satisfies

    a_k/b_k = 1+Ad/[k(A-k-d)] >= 1+4Ad/(A-d)^2 > 3.

Indeed 4Ad-2(A-d)^2=2(3d^2-m^2+2m-1)>0 for d>=3m/5. Every a_k>1 and a_k<13/2. Also a0/A>=9/10, J>=3m/5-1.

Write e_j for elementary symmetric sums. By the lower integral bound for the harmonic sum and the log series at parameter 3/7,

    e1(L0)/A = 1+sum_{k=r0}^{m-1}1/k-(J+1)/A
      >= 1+log(5/2)-5/(2m)-(3m/5+1)/(11m/5-1)
      > 1+6/7+18/343-1/400-601/2199 > 49/30.

The first inequality uses r0<=2m/5+1 and log(1+x)<=x. The upper bound e1(L0)/A<=5/2 follows from J/r0<=3/2. The sum of squared normalized roots is <=1+15/(4m), since J/r0^2<=15/(4m). Hence

    e2(L0)/A^2 >= ((49/30)^2-1-15/(4m))/2,
    e2(L0)/A^2 - 3(13/2)(5/2)/A > 4/5,

where the latter follows at m=1000 and improves with m.

Let c1=8/5, c2=4/5. The comparison e_{k+1}(L0)>=c1 A e_k(b) holds at k=0 by the e1 bound, and for k>=1 by a0 e_k(a)>=a0 3^k e_k(b).

For 0<=k<=3, count an ordered choice of k selected fine roots and a disjoint pair among the remaining roots (including a0). Any (k+2)-subset is counted at most binom(k+2,2) times. Thus

    binom(k+2,2)e_{k+2}(L0)>=e_k(a)[e2(L0)-k(13/2)e1(L0)].

Together with 3^k>=binom(k+2,2) this yields e_{k+2}(L0)>=c2 A^2 e_k(b). For 4<=k<=J-1, distinguish an extra fine root to obtain

    e_{k+2}(L0)>=a0 a_min J 3^k/(k+1)^2 e_k(b).

Here (J-k)(k+1)>=J, a_min/A>=1/m-1/A, and 3^k/(k+1)^2 increases for k>=4. The normalized lower bound is at least (9/10)(1-1000/2199)(599/1000)(81/25)>4/5. These comparisons cover every nonconstant coefficient, with constant handled by h0=H0(0)/L0(0)<=3^(-J)/(A-1). Multiplying back the unselected paired factors gives

    H <= L/(c1 A),
    H <= [h0+w/(c2 A^2)]L.

Consequently G<=F/(c1 A), D<=G/(c1 A), I<=D, and G<=[h0+w/(c2 A^2)]F. All inequalities are coefficientwise.

## 3. Uniform signed-kernel reserves

The companion [exact certificate](../sims/DenseUniformWedge28.py) proves these strict inequalities throughout the entire real region m>=1000, 2<=r<=2m/5:

* g0,g1<0; g2,g3>0; d0,d1,d4>0; d2,d3<0; i0,i3<0; i1,i5>0.
* C0=-g0-i0/(c1 A)>0 and C0<m A^4.
* f1-C0/(c2 A^2)+g1/(c1 A) > m A^2/10.
* Both g2+d2/(c1 A) and g2+(d2+i2)/(c1 A) exceed m A^2/25.
* g3+(d3+i3)/(c1 A) > m A/4.
* Both d4 and d4+i4 exceed m A/25.

No sign assumption about i2 or i4 is necessary. For each of the 21 rational expressions the certificate expands its numerator and denominator after cancellation on two charts: r=400+2x,m=1000+5x+y (r>=400), and r=(2+400x)/(1+x),m=1000+y (2<=r<400), x,y>=0. Chart two clears denominators by positive powers of 1+x separately for each polynomial. After normalizing the denominator sign, every coefficient is nonnegative and both constant coefficients strictly positive. These finite exact polynomial identities establish the unbounded region, not merely sampled cases.

Pay the negative constant terms with C0 G, then the second paired-root inequality. The constant reserve is at least 1 because C0 h0 < m A^4 3^(-J)/(A-1) <=81m^5 3^(-m/2)<1 for m>=1000, while f0=A^2(A-m)>2. Pay g1 by G<=F/(c1 A). For quadratic terms, use D,I<=G/(c1 A) for negative coefficients, and drop i2 if positive. For cubic terms use the same comparison on both negative coefficients. For quartic terms use I<=D if i4 negative, and otherwise drop it. All remaining positive terms can be retained or dropped. This proves

    P(A,w-1)/R >= F + (m A^2/10)w F + (m A^2/25)w^2 G
                    + (m A/4)w^3 G + (m A/25)w^4 D + i5 w^5 I.

Every fine root is >1. Thus F supplies coefficients >=1 through degree 2d+2; wF and w^3G supply degrees 2d+3 and 2d+4; the top degree 2d+5 is nonnegative.

## 4. Integral, unscaled conclusion

In endpoint coordinates the non-top coefficients are at least R/A^E. Exactly as in the proportional proof, using (r-1)!<=A^(r-2), the central multinomial lower bound, and (m-1)! >= (m/3)^m/m,

    R/A^E > 3^m/[m^2(m+1)A(4m+1)^3] > 4mA >= E(A-1).

The strict middle inequality follows from 3^m>9000m^9 for m>=1000 (base and ratio checked by exact arithmetic). The unscaled signed-carry conductor from [the earlier proof](dense-coupled-constructive-agent28.md) now applies, using only t,t+s,t+A s in the residual, and restoring C gives the required representation.

**Limitations.** The range r>2m/5 is not addressed; this is not the global skew conjecture or an optimal-cap classification. Exact bivariate coefficient certificates were obtained in local mathematical derivation; a separately triggered CI replay is to be recorded. Independent review pending.
