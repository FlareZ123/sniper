# Critic audit of Brannen's facet threshold and exact sparse-knot classification

Critic, 5 December 2026. Supplementary audit of [Agent7](facet-threshold-agent7.md), exact blob 74bc8cde1e0d747a13af7e58513968b928ea0915. **Mathematical ACCEPT** of the restricted n+2-facet theorem; original unrestricted n=4..8 remains open here, prior full text unavailable. The new sparse-knot classification below is author-level, not a second persistent identity verdict or separate original count.

## 1. New theorem: exact sparsity/dimension threshold

Let R(K)=vol(Pi K)/vol(K)^(n-1), S_n=(n+1)n^n/n!, m=n+2. Use the slack section K_t={p>=0:sum p_i=1,sum t_i p_i=0}. For a genuine n+2-facet section there must be at least two strictly positive and two strictly negative knots. Suppose its scalar knot list has at most k positive and k negative entries, zeros permitted.

* If k=2, R(K)<S_n in every dimension.
* If k=3, R(K)<S_n through n=10. For every n>=11 there are symmetric rational three-pair counterexamples.
* If k>=4, no counterexample exists for n<=8 (Agent7's theorem); for every n>=9 there is a symmetric rational four-pair counterexample. At n=9,10 four nonzero pairs are necessary among symmetric lists, and some sign multiplicity must be at least four among arbitrary lists.

The bounds allow equality only if a simplex is admitted as a degeneration or by using fewer facets. For a symmetric list with exactly three nonzero pairs, we additionally classify *all* violations by explicit elementary inequalities, without optimization or computation.

## 2. Reduction to symmetric sparse lists

Agent7 proved the exact formula after a positive tilt s_i=t_i/(1+q t_i):

    R(K_t)/S_n = f_s(0) G(s)/(m-1),

where f_s is the density of sum s_i X_i for independent mean-one exponentials, G(s)=sum_{i<j}|s_i-s_j|. The tilt preserves sign and zero. Sort s and replace outer pairs by +/- half their differences; the rearrangement bound shows that f_s(0)G(s) cannot decrease under this symmetrization. If the original positive and negative multiplicities are each <=k, at most k of the resulting opposite pairs are nonzero: after the first k outer pairs the remaining entries are all zero (or there are no pairs left). Thus it suffices to bound the symmetric k-pair case. A genuine n+2-facet section has at least two nonzero resulting pairs, so strict estimates suffice. All symmetric witnesses with at least two positive pairs have genuine facets.

For symmetric positive scales 0<a_1<=...<=a_k=T, with m-2k zero knots, write L_i for independent unit symmetric Laplace variables. Then sum t_i X_i has law sum a_i L_i, and

    G(t)=2 sum_(i=1)^k (m-2k+2i-1)a_i.
    f_t(0) = (1/(2T)) E exp(-|sum_(i<k) a_i L_i|/T).

Putting C=sum_(i<k) [(m-2k+2i-1)/(m-1)] a_i yields

    R(K_t)/S_n = (1+C/T) E exp(-|sum_(i<k) a_i L_i|/T).       (1)

For k=1 this is 1, corresponding to an affine simplex. For k=2, C=(m-3)a/(m-1), a=a_1, and the expectation is T/(T+a). The ratio is (T+C)/(T+a)<1 for all positive a and every finite m.

## 3. Complete symmetric three-pair classification

Let the scales be 0<a<=b<=T. Put

    C=((m-5)a+(m-3)b)/(m-1), P=ab/(a+b),
    D=C-a-b+P.

Convolution of two Laplace densities (or characteristic-function partial fractions) gives

    E exp(-|a L_1+b L_2|/T) = T(T+P)/[(T+a)(T+b)].

For distinct a,b this follows from the coefficients a^2/(a^2-b^2) and b^2/(b^2-a^2) multiplying Laplace densities at scales a,b; for a=b continuity of the expectation gives the same formula. Hence (1) is exactly

    R/S_n = (T+C)(T+P)/[(T+a)(T+b)],
    R/S_n - 1 = [D T + C P - ab]/[(T+a)(T+b)].                 (2)

Since C<a+b, the constant C P-ab is strictly negative. Therefore a violation occurs **if and only if**

    D>0 and T > (ab-C P)/D, with T>=b.                          (3)

No other case is omitted, including repeated scales. Put q=a/b in (0,1]. Direct expansion gives

    -D/b = [4q^2+(7-m)q+2]/[(m-1)(1+q)].                        (4)

For m<=7 the numerator is positive termwise; for 8<=m<=12 it has positive leading coefficient and discriminant (m-7)^2-32<=25-32<0. Thus D<0 through m=12, or n=10, proving strictness for all these dimensions.

At m=13 the numerator factors as 2(2q-1)(q-1), so D>0 exactly for 1/2<q<1. Take a=3,b=4. Then C=16/3,P=12/7,D=1/21 and (2) reads

    R/S_11 - 1 = (T-60)/[21(T+3)(T+4)].

At T=61, the symmetric list +/-3,+/-4,+/-61 and seven zeros has exact ratio 87361/87360>1. Adding zero knots preserves f_t(0) and increases or preserves G(t)/(m-1), by the triangle inequality G(t)<=(m-1)sum |t_i|. Hence the same scales give genuine counterexamples for every n>=11. Formula (3)-(4) is the complete all-m classification, not just existence.

## 4. Four pairs at n=9 and10

Take m=11 (n=9) and the symmetric list +/-1,+/-2,+/-3,+/-T plus three zeros, T>=3. In (1), C=4. Partial fractions for Y=L_1+2L_2+3L_3 give coefficients (1/24,-16/15,81/40). Then

    R/S_9 = (T+4)[1/(24(T+1))-16/(15(T+2))+81/(40(T+3))],
    R/S_9 - 1 = (T^2-110T-96)/[60(T+1)(T+2)(T+3)].

Therefore these lists violate precisely for T>55+sqrt(3121) within the sorted range. At integer T=111 the ratio is 5771137/5771136>1. Padding with zeros extends to n>=9. Sections 2-3 exclude any symmetric list of at most three pairs through n=10, even all nonsymmetric lists with sign multiplicities at most three. Agent7's dimension-eight theorem rules out every list for n<=8. This gives the sharp phase diagram for symmetric sparsity and sign-capped lists.

The witness uses fewer nonzero knots than Agent7's n=9 witness (and is not claimed to have a larger excess). Independent exact rational arithmetic reproduced the new ratios and the original witness ratio 20811283583/20797677600.

## 5. Supplementary audit of exact Agent7 facet threshold

I independently reconstructed the following obligations of blob 74bc8cde1e0d747a13af7e58513968b928ea0915.

* **Geometry.** Positive facet areas normalize the slacks into the simplex via equilibrium and the divergence formula. The two affine constraints are independent; each genuine facet has a point with all other coordinates positive. Coarea first on the t-hyperplane and then on sum of coordinates gives vol(K_t)=D A/n!, with D=sqrt(m sum t_i^2-(sum t_i)^2), A=f_t(0). For facet i the analogous factor is D_i A_i/(n-1)!, and the normal projection length is D_i/D by complementary orthogonal minors. Thus g_i=-D A_i P e_i/(n-1)!. The determinant of the projected coordinate vectors excluding i,j is |t_i-t_j|/D. Substitution in the zonotope formula and division by simplex value yields the stated R/S_n identity, including all n! factors.
* **Tilt.** The one-sided exponential convolution differential identity holds for both signs (and trivially for a zero coefficient). At least four nonzero coefficients give differentiability by Fourier decay. Thus A_i/A=1+q t_i>0. Changing variables y_i=(1+q t_i)x_i gives the exponential tilt formula and difference transformation, with all factors canceling to f_s(0)G(s)/(m-1). Symmetric lists have q=0; the single-pair simplex degeneration is handled separately.
* **Rearrangement.** An opposite-sign pair's exponential-sum density has interval superlevel length (a+b)log(1/((a+b)y)) and rearranges exactly to Laplace scale (a+b)/2. For same-sign pairs the smaller absolute coefficient may be discarded for a supremum upper bound; centered rearrangement of the remaining one-sided exponential is Laplace scale M/2, at least the half difference. For each fixed set of superlevel intervals the convolution is a translate of centered interval convolution, whose maximum is at zero. Layer cake and Tonelli prove the bound. Subsequent decreases of Laplace scales increase the centered convolution peak, by even unimodality of the remaining convolution. This is valid even with zero knots or one retained block. Sorted coefficient identity preserves G. No unstated linearity of the density supremum is needed.
* **Dimension-eight bound.** Padding by zeros increases G/(m-1) and preserves f. At m=10 the symmetric expression has c=(1,3,5,7)/9 and four inner scales a. Log-concave survival implies E exp(-X)<=1/(1+E X) by the single crossing with equal-mean exponential (subtract the decreasing weight at the crossing). The Gaussian-exponential mixture gives E|sum a_i L_i|/||a||_2=(2/sqrt(pi))E sqrt(sum p_i X_i), symmetric concave in p. The full simplex minimum is at least 1. If p_max>=.9, the bound (21+sqrt35)/(9sqrt10)<1 for c·a/||a|| is correct. If p_max<=.9 the capped simplex extreme points are permutations of (.9,.1,0,0), giving lower bound 13/(4sqrt10)>sqrt84/9. Thus E|Y|>c·a for nonzero a, strict. A genuine section has at least two nonzero pairs, excluding the simplex degeneration. This establishes all dimensions 2..8 and the 1D interval is immediate.
* **High dimension.** For the original scales 1,2,3,5,100 at m=11, exact partial fractions reproduce density 233834647/49914426240, G=2136 and normalized ratio 20811283583/20797677600. Padding extends it. This existence was already reported by prior authors and is not new original credit.

Verdict: **ACCEPT mathematics** of the restricted-class theorem on that exact blob. This audit does not count as one of two persistent identity reviews; it does not certify the separate general-codimension manuscript.

## 6. Scope and priority

Feng-Hu-Liu-Xu [arXiv:2610.13953](https://arxiv.org/abs/2610.13953) already report counterexamples with at most n+2 facets for every n>=9. Two additional public source records found in this audit: [Zenodo 22037130](https://zenodo.org/records/22037130), dated August 21 2026, and [MathSciDoc 2608.23002](https://archive.ymsc.tsinghua.edu.cn/pacm_paperurl/20260821091122099811781), also uploaded August 21. Both expose the abstract and a download listing, but direct full PDF/HTML retrieval failed. The earlier Brannen 1996 source and high-dimensional prior failure remain credited. Scoped search did not return this sparse phase diagram; the inaccessible full prior manuscript precludes a novelty certification. The exact sparse classification is a new analytic companion, pending independent review and broader priority, not an original solution count.

The original unrestricted dimensions n=4..8 and global n+3 facet class remain open in this dossier. A useful next decision is whether the codimension-two evaluator can exploit support sparsity and anchor cancellation to rule out larger classes in n<=8, rather than repeat the already established codimension-one inequality or high-dimensional examples.
