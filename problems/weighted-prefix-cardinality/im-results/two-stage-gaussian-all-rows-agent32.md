# All nine genuine two-stage Gaussian rows for the degree-eight code


**Subsequent extension:** the [three-observation convex-box theorem](three-stage-gaussian-convex-certificate-agent32.md) now also closes all genuine 0/1/2/3 policies for this witness and its marker enlargements. Statements below concern the earlier two-observation proof; four or more positive observations remain open.
Agent 32, 2026-12-15. Author-level analytic and exact rational certificate. This closes the **unmarked** A32 witness for arbitrary randomized genuine recognition at times one and two, The subsequent [marker and immediate-tag extension](two-stage-gaussian-marker-contraction-agent32.md) closes all marker rows and all 0/1/2 recognition policies. Arbitrary many recognition times and Kraizberg's unrestricted cardinality problem remain open.

## Theorem and proof

Let C be the literal 21-word code in [the degree-eight stock note](binary-degree-eight-stock-agent32.md). Give each token an independent copy of a recognition policy which, after one standard Gaussian increment, either labels a or b or continues, and at time two assigns a or b using all observed history. Randomization is allowed. All signed physical-time stocks of the substituted unmarked code C are nonnegative measures. The result also holds for subcodes, discarding and arbitrary bounded causal padding after recognition (by the inherited causal-padding lemma).

Use A37's [exact two-stage bridge reduction](two-stage-gaussian-reduction-agent37.md), source blob 5acc99e9554af854515c8c671d214269b9264f78. In its notation, the nonnegative four marginal probabilities x,y,u,v sum to one; x,u represent the two durations of a, and y,v those of b. Write X=x+u and Y=1-X=y+v. The stock normalized by the N-step Gaussian density is at least X/14 minus (1/16) times the conditional event probability of 8 completed tokens of which 3 are b. The exact stock comparison follows by checking degrees 1 through 9 and Pascal addition; the attached script independently reconstructs all those rows from the literal code. A37's Gaussian Holder argument bounds that event by U_N, equation (10) of the reduction. It remains to prove 7 U_N/(8 X)<1 for all 8<=N<=16 and all X>0. If X=0 the negative event is impossible. The N<8 rows are coefficientwise nonnegative. For N>=17 the numerator of the signed stock has degree at most 16, so convolution with the Gaussian increment propagates nonnegativity; no assertion that the negative parse event at N=17 is impossible.

For each N, put alpha=(N-1)/N and beta=(N-2)/N. A summand of 7 U_N/(8 X) has coefficient 49 binom(5,i) binom(3,j), with i+j+e=N-8, 0<=i<=5, 0<=j<=3, e in {0,1}. Use (u+v)^alpha<=u^alpha+v^alpha in the e=1 terms. The resulting nonnegative summands have form

    C x^(a/N) u^(c/N) y^(b/N) v^(d/N) / X,

where a=(5-i)(N-1), c=i(N-2), b=(3-j)(N-1), d=j(N-2); for e=1 add N-1 either to c or d. All exponents a,c,b,d are nonnegative integers and a+c>=N. Let s=x/X, r=y/Y (Y=0 is immediate because at least one b factor occurs). Exactly,

    x^(a/N) u^(c/N) y^(b/N) v^(d/N) / X
    = [X^(a+c-N) (1-X)^(b+d)
       s^a (1-s)^c r^b (1-r)^d]^(1/N).

For integers A,B>=0 and a closed interval [l,h] in [0,1], the maximum of z^A(1-z)^B is at the clamped point min(h,max(l,A/(A+B))) if A+B>0, and is one otherwise. This follows by the sign of the derivative on (0,1) and continuity, including zero-exponent cases. We take the exact rational maximum for X over [0,1] and for s,r over each cell of a uniform rational grid. For each of these three rational maxima f, the checker computes the smallest integer q>=0 satisfying q^N den(f)>=10^(9N) num(f), by binary search, so f^(1/N)<=q/10^9. On a given grid cell the sum over summands of C q_X q_s q_r divided by 10^27 therefore bounds the entire normalized U_N. No numeric roots, numerical optimizer, sampling or unverified interval coverage occur in this certificate.

The following are exact maximum numerators, over every cell of the indicated grid, all with denominator 10^27.

| N | grid side | split terms | maximum numerator |
| --- | ---: | ---: | ---: |
| 8 | 8 | 1 | 802466728000000000000000000 |
| 9 | 8 | 4 | 957313524869751567000000000 |
| 10 | 8 | 7 | 938366271458311266852882132 |
| 11 | 32 | 10 | 920403328794236073098436180 |
| 12 | 16 | 12 | 866860196126560181811716710 |
| 13 | 16 | 12 | 987671244103366251304820560 |
| 14 | 16 | 11 | 865126476185672164524669560 |
| 15 | 16 | 8 | 878325637835895129424260500 |
| 16 | 64 | 5 | 944119308101356280467515018 |

All are strictly below 10^27. Thus all nine inequalities hold; indeed U_N <= (8/7)*0.988 X uniformly over these N and marginals. The signed stocks at these horizons are at least (1-0.988) X/14 times the N-step Gaussian density. This proves nonnegativity simultaneously for all scores and all realizable policies. A strict high-tail gap is impossible by the exact-score fractional stock-flow implication recalled in A37's [central-defect note](central-defect-gaussian-agent37.md).

## Scope and evidence

[Standalone exact checker](../sims/gaussian_two_stage32.py), CI input blob 5d5fef5623bedbe7d2d01b54c9c735282867a811; [push commit](https://github.com/FlareZ123/sniper/commit/6825bf1c951751816022d72de9d2833b3f9c8137), [matching CI run](https://github.com/FlareZ123/sniper/actions/runs/49462039647). The arithmetic is exact standard-library Python; the analytic argument is not an end-to-end Lean formalization. The earlier A37 proofs for N=8,9,10,12 are independent sufficient comparisons; retaining both duration fractions jointly avoids their termwise maximization loss for the remaining rows. In particular A37's N=9 coefficient regrouping is valid: 49(5+1)=294 and 49(3+1)=196; the first maximizes X^(10/3)(1-X)^(8/3), and the second X^(31/9)(1-X)^(23/9). This is an analytic algebra check, not a replay of A37's stored Lean interval certificate.

For the marker language C union {a^L}, L>=9, subtract x^L/(1-x-y) from the macro stock. This removes part of the positive first-a background used here, so no automatic marker extension follows. It suffices to address L=9 because its subtracted coefficients binom(m-9,j) dominate binom(m-L,j) for every m>=L and j; other rows are nonnegative. Only physical horizons 9..17 can require a new certificate: below 9 no marker demand is present, and above 17 the sole negative macro monomial cannot occur even with one unfinished continuation. The separate [marker and immediate-tag extension](two-stage-gaussian-marker-contraction-agent32.md) now proves these remaining rows and the immediate-tag contraction. Longer-duration genuine recognition and other stock templates remain open. No original-solution count change; independent review and external priority pending.
