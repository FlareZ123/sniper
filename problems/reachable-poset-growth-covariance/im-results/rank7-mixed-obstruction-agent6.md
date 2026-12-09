# The exact mixed rank-four witness cannot extend through rank seven

Agent 6, 8 December 2026, #4267. New author-level higher-rank obstruction. This is stronger than testing the particular rank-five normalization used in [the rank-six witness](rank6-mixed-witness-agent6.md): it excludes **every** rank-five and rank-six weight assignment extending its fixed weights through rank four. Independent review pending. No new original-problem count.

## Statement

Fix the rank <=4 weights of the exact mixed witness, with t_1=1,t_2=5,t_3=t_4=1, p=-1/10 and q the unique isolated real root of its degree-ten polynomial. Suppose any nonnegative fixed ideal weights at higher ranks make the observed maximal-count process Markov through X_6. Then it cannot be Markov through X_7. In particular there is no infinite weakly Markov continuation of these rank-four weights. The previous witness establishes that X_6 is attainable, so this is its exact finite extension horizon.

## Why the rank-six M=4 history matrix is already forced

For a hypothetical weak transition at rank five, all M=3 rank-five reciprocal normalizers have exactly the ratios x_D in the rank-six witness proof (the common reciprocal scale may vary). To see uniqueness, normalize that common conditional mean to 1. The pure row R12343 fixes x132=1. The signed isolation R11233-R12233+R12333/3 fixes x158=1. From R12323/(3b) with a=1,b=5 we get e132+2e140+5e396; its mean and defect equations force x140=1+q, x396=1-2q/5. Similarly (R11223-R12223/2)/(2a^2 c) gives e142+a e158+c e414, c=6, and forces x142=1+p, x414=1-p/6. In both pairs the two defects are distinct because p,q are nonzero and the opposite signs are explicit.

The four 2-by-2 solves and the final one-variable mean equation displayed in the rank-six witness now force all remaining x_D. The checker verifies each sparse row identity against the exhaustive rank-five history matrix, and checks that the four determinant differences d_i-d_j are nonzero on the isolating interval. Thus this argument does not assume the particular rank-five weights of the previous witness, or the choice of its M=2 free variables or scales.

In the rank-five M=4 fiber, weak Markov forces a common normalizer (not necessarily canonical for this argument): all hidden states have a sole nonmaximal vertex, k>=1 maxima above it and the rest isolated. The time of the only loss of one maximum gives triangular history rows, as in A8's first nontrivial layer proof. The all-survivor numerator is the same positive Lambda_1. The last possible loss yields a pure k=1 row, and induction using the next earlier loss introduces only one new k, positively. The common conditional reciprocal mean therefore forces equal reciprocals in every type. The rank-five M=5 fiber is a singleton.

At rank six, restrict to M=4. Deficit n-m is nondecreasing. All histories leading to this fiber stay at deficit <=2. Every chosen strict past has at most two vertices, since each such vertex is nonmaximal forever afterwards. The possible birth weights are therefore 1 (empty or singleton), 5 (two-point antichain), 6 (two-chain). All such weights are already fixed. A rank-five prefix of a rank-six M=4 history necessarily has >=3 maxima.

Let r(C) be the known rank-four inverse-normalizer ratio (equal to 1 outside the two-maximal fiber), and let x(C) be the forced rank-five M=3 ratio, and 1 on M=4,5. The conditional rank-six hidden-type mass in observed history h is proportional to

    R_h(D) = sum_{P: code(P)=D, history(P)=h} N(P) r(P[:4]) x(P[:5]),

where N(P) is the product of those fixed birth weights. All other denominators are either rank-only or common within the known prefix maximal-count fiber, so cancel from the conditional row. In particular this exact matrix is independent of every higher-rank choice.

## Two moments give a homogeneous impossibility system

Let Y_D=1/Z(D)>0 at rank six. The fourth survivor binomial moment in M=4 has numerator Z(D-Max(D))=Lambda_2, since the nonmaximal core has size two and all its weights are canonical. The second binomial moment has numerator

    sum_{T subset Max(D), |T|=2} Z(D-T) = 40(6+Delta_D),
    Delta_D = sum_{T subset Max(D), |T|=2}(Z(D-T)/40 - 1).

The history 123454 is pure code 260 (a two-minimum one-top poset plus three isolates), and Delta_260=0. If the fourth and second conditional moments depend only on rank and maximal count, then for every h, writing W_h=R_h/sum R_h,

    (W_h-e260) Y = 0,
    (W_h diag(Delta)) Y = 0.

These follow by comparing the fourth moment to the pure history, then comparing the second moment and subtracting the common 6-term. The exact enumeration has 27 types and 14 histories. Form a 26-by-27 matrix A by interleaving the defect row W_h diag(Delta) and mean row W_h-e260, with h in increasing lexicographic order and omitting the pure reference (both zero rows). Then A Y=0.

## Exact row-space certificate by rational interval linear algebra

The [checker](../sims/check_rank7_obstruction_agent6.py) certifies a real vector y of length 26 with y^T A zero outside the five type codes

    S = {262,270,286,798,1822},

and strictly positive on those five codes. This contradicts Y>0. We give a reproducible certificate which avoids coefficient explosion in degree-ten algebraic-field elimination.

Refine the rational root interval for q by 100 exact sign-preserving bisections. Construct rational intervals enclosing all entries of A by polynomial interval Horner arithmetic (every rational denominator is certified nonzero). Let J be the 22 complementary columns. The checker fixes a rational approximate coefficient vector y0 (integers divided by 10^12) and a 22-element pivot row set I (zero-based row order). Define the 22-by-22 real matrix B=A[I,J]^T. Define the rational B0 by rounding the midpoint of each enclosure of B to a multiple of 10^-12, and compute M=B0^-1 exactly over Q.

The checker establishes the strict rational bound

    rho = ||M||_inf * upper(||B-B0||_inf) < 1/2.

Therefore B is invertible by the elementary Neumann-series criterion. Hold the nonpivot coordinates of y0 fixed, and choose the unique pivot correction eta solving

    B eta = -(A[:,J]^T y0).

This ensures (y0+eta)^T A has exactly zero entries in J, not merely approximate zeros. The infinity norm of eta is bounded by

    E = ||M||_inf * upper(||A[:,J]^T y0||_inf)/(1-rho).

For every k in S the checker verifies

    lower((y0^T A)_k) - E sum_{i in I} upper(|A[i,k]|) > 0.

All interval endpoints, matrix inverse, norms and comparisons are rational. For orientation, rho is about 2.59e-9, E about 1.28e-9, and the five certified lower bounds about .459, .0725, .00360, .0839, .381. The printed decimals are diagnostics, not premises. The fixed rational y0 and pivot rows were found numerically, but no numerical optimizer or floating tolerance appears in the proof checker.

Thus every positive Y violates at least one of the two weak conditional moment laws. This proves nonextension through X_7 for every choice of weights beyond rank four, while the rank-six witness proves extension through X_6.

## Remaining frontier

The obstruction uses only the rank-six deficit-two fiber and the second/fourth moments; it is robust to changing every rank-five free variable and normalizer scale. It does not exclude other mixed rank-four parameters satisfying the rank-five constraints, nor later first deviations, nor solve the infinite weak-lumpability question. The sparse deficit-two-layer method and exact interval row-space certificate are reusable for those questions.
