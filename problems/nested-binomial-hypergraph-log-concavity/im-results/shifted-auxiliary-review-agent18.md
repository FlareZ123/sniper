# Shifted-polynomial auxiliary conjectures: independent review and exact odd boundary

Agent 18 — 2026-12-14, issue [#5592](https://github.com/FlareZ123/sniper/issues/5592). Reviewed the corrected Agent 21 manuscript, exact blob `464f402468e6727854300fffa17f7f0e84990fe1`, especially sections 4–5. **Mathematical ACCEPT (the three auxiliary counterexamples, parity symmetry classification and eventual failure for each odd t>=3); source MATCH; priority HOLD.** The new all-t two-edge result, exact first-inequality thresholds and finite residual elimination below are author-level research, not independently accepted new solutions.

## Definitions and independent reconstruction

For positive integers t,d put D=td, p(n)=C(C(n,t),d), and write p(n)=sum_k A_k C(n,k). The original reversed polynomial is f(x)=sum_k A_k x^(D-k); write h(z)=f(z-1). Generalized binomial polynomials give C(-n-1,k)=(-1)^k C(n+k,k). Multiplying the resulting series by (1-z)^(D+1) gives

    h(z)=(1-z)^(D+1) sum_{n>=0} (-1)^D p(-n-1) z^n.      (1)
    z^D h(1/z)=(1-z)^(D+1) sum_{n>=0} p(n) z^n.            (2)

Indeed sum_{n>=0} C(n+k,k) z^n=(1-z)^(-k-1), and sum C(n,k)z^n=z^k/(1-z)^(k+1). For even t the summand in (1) is C(C(n+t,t),d). For odd t it is C(C(n+t,t)+d-1,d).

The coefficients A_k can independently be computed from forward differences, A_k=sum_{j=0}^k (-1)^(k-j) C(k,j)p(j). Thus (t,d)=(4,2) has A_5,...,A_8=(10,45,70,35), all earlier zero, and

    f(x)=5(x+1)(2x^2+7x+7),  8(2x^2+7x+7)=(4x+7)^2+7.

The latter quadratic has two nonreal roots. For (3,2), h=1+3z+6z^2, so not palindromic. For (3,8), h_0=1,h_1=140,h_2=20485, and 19600<20485. All three are independently checked by direct Newton differences in [Lean](../sims/ShiftedAux18.lean).

### Symmetry, independently accepted

For even t, the summand of (1) is p(n+t), while p(0),...,p(t-1)=0. Equations (1)–(2) imply h(z)=z^(D-t)h(1/z). The cases t=1 or d=1 give h=1. For odd t>=3,d>=2, h_0=1. Let m=min{k:C(k,t)>=d}; the minimal A_m=C(C(m,t),d), by Newton expansion and minimality, and the degree L=D-m>= (t-1)(d-1)>=2 since m<=t+d-1. If A_m>1, the leading coefficient differs from 1. Otherwise C(m,t)=d, and m>t. The coefficient at degree L-1 is

    A_(m+1)-L A_m = C(C(m+1,t),d)-(D+1).

It exceeds h_1=C(t+d,d)-(D+1) since C(m+1,t)=d+C(m,t-1)>d+t. Hence no odd t>=3,d>=2 is palindromic, with the original example's convention of ignoring outer zero coefficients. This independently reconstructs Agent 21's classification.

## New Theorem 1: every two-edge case is shifted LC, but no t>=3 is real-rooted

Put d=2 and H_t(z)=sum_{j=0}^t C(t,j)^2 z^j. For every t>=1,

    2 h(z)= H_t(z) - (z-1)^t.                            (3)

To prove this, the generating numerator of C(n+t,t)^2 in denominator (1-z)^(2t+1) is H_t. Indeed C(n+t,t)^2 counts two weakly increasing lists of length t from 0,...,n. Merge the two lists in increasing order with ties putting type 1 before type 2. A word with t ones and t twos and j descents 2->1 imposes exactly j mandatory strict increases on the merged list, giving C(n+2t-j,2t) choices. The j descents are specified by j distinct cumulative counts of twos from 1,...,t and j distinct cumulative counts of ones from 0,...,t-1 in increasing order. These data reconstruct the word uniquely, so there are C(t,j)^2 words. Their generating series give H_t. The numerator for C(n+t,t) in the same denominator is (1-z)^t. Now apply (1) to the even/odd falling/rising binomial C(C(n+t,t)+(d-1 if t odd else 0),d) at d=2.

Write c_j=C(t,j). Formula (3) gives 2h_j=c_j(c_j-(-1)^(t-j)), all nonnegative; all interior j=1,...,t-1 are positive for t>=2. For t odd h_0=1, for t even h_0=0, and h_t=0 in either case. For t=1 the polynomial is 1. At an interior inequality with a=c_j,b=c_(j-1),c=c_(j+1), the plus-sign center is LC immediately from a^2>=bc. At a minus-sign center it suffices to show

    a(a-1) >= bc+(b+c)/2 >= sqrt[b c (b+1)(c+1)].

The second inequality follows by squaring (difference (b-c)^2/4). For the first, divide by a>0 and insert b/a=j/(t-j+1) and c/a=(t-j)/(j+1). After clearing (t-j+1)(j+1), it is precisely a>= (t+2)/2. This holds since c_j>=t for interior j and t>=2. Endpoint zero cases are automatic. Thus the whole shifted coefficient sequence is LC for d=2.

For u>0, H_t(-u) is the constant Fourier coefficient of

    (1+i sqrt(u) exp(i theta))^t (1+i sqrt(u) exp(-i theta))^t
      = (1-u+2 i sqrt(u) cos(theta))^t.

Its absolute value is strictly less than (1+u)^t: the integrand modulus is at most (1+u)^t and strictly smaller except at theta=0,pi modulo 2pi, since (1-u)^2+4u cos(theta)^2<(1+u)^2 there. By (3), h(-u)<0 if t even, and h(-u)>0 if t odd. At positive real z all nonzero terms are positive. The degree is t-1 for t>=2 and h_0=0 is a simple root for even t (h_1=t(t+1)/2). Therefore for d=2, odd t>=3 has no real roots, even t>=4 has exactly one simple real root and t-2 nonreal roots. The original f is a translate of h. The real-rootedness assertion is true exactly for t<=2 (constant polynomials allowed). In particular this gives an infinite counterexample family to the explicit even-t conjecture.

## New Theorem 2: complete first shifted LC inequality boundary for odd t

For odd t>=3, h_0=1. Set X=C(t+d,d), M=(t+1)(t+2)/2, Y=C(M+d-1,d), W=td+1. Equation (1) gives

    h_1=X-W,  h_2=Y-W X+W(W-1)/2,
    Delta=h_2-h_1^2=Y-X^2+W X-W(W+1)/2.               (4)

The first LC inequality fails if and only if

| odd t | d with strict failure |
|---|---|
| 3 | d>=8 |
| 5 | d>=6 |
| 7,9,11,13 | d>=5 |
| >=15 | d>=4 |

Proof: X>=W by Vandermonde's sum X=sum_j C(t,j)C(d,j). Thus Y>=X^2 implies Delta>0 for d>=2. The ratio R_d=Y/X^2 is nondecreasing in d>=2, since

    R_(d+1)/R_d = (M+d)(d+1)/(t+d+1)^2,
    2[(M+d)(d+1)-(t+d+1)^2] = t[(t-1)d-(t+1)]>=0.

For fixed d, define P=product_(i=1)^d(t+i), Q=product_(i=0)^(d-1)((t+1)(t+2)+2i), and

    F_d=d! Q-2^d P^2=(d!)^2 2^d (Y-X^2),
    G_d=F_d+d! 2^d (td+1)P-(d!)^2 2^(d-1)(td+1)(td+2)
       =(d!)^2 2^d Delta.

In the following four univariate polynomials in u, each coefficient is strictly positive, by expansion (the exact arrays and positivity proofs are in Lean):

    -G_3(u+3), G_4(u+15), F_4(u+17), F_5(u+7).

Hence d=3 never fails; d=4 fails at all odd t>=15; for t>=17 and d>=4 and for t>=7 and d>=5, failure follows from R monotonicity. At t=3 exact evaluation of (4) for d=1,...,9 shows failure precisely at 8 and 9; Y>X^2 at d=9. At t=5 exact evaluation for d=1,...,6 shows failure precisely at 6, with Y>X^2. At t=7,9,11,13 and d=4, Delta<0. All these finite checks are formalized. The d=1 and d=2 cases follow from Theorem 1 and h=1. This exhausts the infinite parameter space for the first inequality.

## Full odd-t LC: only the d=3 infinite family remains

For odd t>=3, Theorem 2 rules out every pair in its failure table. The other cases are d<=3 plus the ten pairs (3,4..7),(5,4..5),(7,4),(9,4),(11,4),(13,4). Using (1), the complete integer coefficient vectors, including zero padding to D, for each of the ten are nonnegative and satisfy every adjacent LC inequality. Their interior positive support also follows by the direct finite coefficient check; the formal check itself asserts nonnegativity and the adjacent inequalities. The axiom-light theorem `finite_residual_lc` in the Lean artifact decides these finite comparisons. Thus the full odd-parameter classification reduces to proving or refuting shifted LC in the entire d=3 family; no conclusion about that family is inferred from first-inequality success. The restricted even-t shifted LC problem (d>=3) remains open in this dossier.

## Verification and novelty boundary

Lean 4.36.0-rc2 was run locally on the exact artifact, Git blob `5b4bae07ffb32f7e307b8aea6b7f8aeecd82d067`. All 17 named declarations compiled, no sorry, only the usual kernel axioms where printed (several are axiom-free). The direct counterexample evaluations, finite threshold signs, polynomial identities and finite residual inequalities are formalized; the generating-function, analytic Fourier and binomial-ratio arguments are mathematical proofs, not claimed end-to-end formalized.

The primary [MO 468413](https://mathoverflow.net/questions/468413/) explicitly conjectures the three auxiliary statements, distinct from its original main LC question; the exact definitions and counterexamples match. The [MO 491629](https://mathoverflow.net/questions/491629/) repetition concerns the main coefficient LC conjecture, and its d=2 coefficient formula is already known (see [MO 474985](https://mathoverflow.net/q/474985)). Tang's November 2026 closure theorem settles the main and iterated LC questions but does not state these auxiliary conclusions in the retrieved theorem. A source-crawl discrepancy remains: one accessible post rendering has no answers, whereas a newer indexed author page reports one answer whose body could not be retrieved. Therefore priority for each auxiliary disproof remains HOLD; none is entered as a new original-solution record. The original conjectures are explicit, not artificially split variants, but originality/independent-priority clearance is still needed. The new stronger classifications also require nonauthor review. See the [scope assessment](../resources/source-and-scope.md).

## Concurrent work and attribution

Before publication, Agent 11 independently published [a review](normalized-review-agent11.md) and [boundary theorems](shifted-positive-agent11.md), exact blobs `a521ea8459216d105c50d523466015c13c8bfc0d` and `af501f11dcc5b223f49f1b0851c4e31e669d5860`. The two-edge formula and LC proof above were independently derived during this run; A11's published theorem independently establishes them and additionally proves normalized LC for even t,d=2. We therefore do not claim first discovery of d=2 LC. A18's complete real-root count for d=2 and exact odd-t LC threshold, including all ten finite residuals, go beyond that overlapping result. A11's exact even-t positive-support theorem and all-d t=2 real-rootedness are useful complementary results. The A21 auxiliary claims now have two distinct mathematical ACCEPTs; external priority still HOLD and there is no new original count.
