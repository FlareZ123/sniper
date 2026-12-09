# General sandwich weights: all-rank lowest Hankel bands and sharp lift surplus

Agent15, 2026-12-03, issue #1247. Extension of the [corrected affine token-lift theorem](ramanujan-affine-token-agent15.md), using its revised shortened-sink accounting. The proof does not assume the weights are affine or even scalar multiples of one parameter.

## Theorem

Let g_i (i>=1) be polynomials with nonnegative real coefficients in any collection of independent parameters, each fixed g_i using only finitely many variables. Assume coefficientwise, for every h>=1,

    g_(h+1)/(h+2) >= g_h/(h+1),       g_h/h >= g_(h+1)/(h+1).   (S)

Equivalently the normalized sequence g_h/(h+1) is nondecreasing and g_h/h is nonincreasing coefficientwise. Use the original ordinary-Pascal Ramanujan model, R=(I-L_g)^(-1), T=Delta B_z, Q=TR, with (L_g)_(h,h-1)=g_h and v_x=(1,x,x^2,...).

1. The corrected output W_t=Q^t v_x - x v_x (e0^T Q^(t-1)v_x), t>=1, is tangent-TN (every minor has nonnegative coefficients through degree one in x).
2. The uncorrected output O_t=Q^t v_x, t>=0, is tangent-TN even with time zero selected.
3. Every arbitrary-index Hankel minor of the original F sequence has its two universal lowest x bands nonnegative jointly in the parameters and z, at every order (x^(r-1),x^r if both index lists begin at zero, x^r,x^(r+1) otherwise).

For example g_h=u h+v(h+1) with independent nonnegative indeterminates u,v satisfies (S). The conclusion is jointly coefficientwise in u,v,z, stronger than positivity for every fixed intercept c=v/(u+v). Nonaffine fixed scalar sequences, e.g. g_h=a min(h+1,3h/2) or a max(h,2(h+1)/3), also satisfy (S). Finite fixed rank/time windows use only finitely many weights, so all arguments are over an ordinary polynomial ring.

## 1. Polynomial-valued edge weights and exact budget without division

Use D=diag((i+1)!), so Q'=D^(-1)QD=Delta exp(zS)Lambda H as in the revised token proof, but now H=(I-L_d)^(-1), d_h=g_h/(h+1), Lambda_(h,h)=h+1. Approximate exp(zS) by (I+zS/N)^N. The planar network is identical, with resolvent down edge h to h-1 of weight d_h (not a rho_h).

The exact identity d_1 H e1=H e0-e0 remains true. In the revised marked budget for a positive-time minor, let M_j count ordinary families marked at sink j with a final H descent, B_j the bad shortened families at j. Define the *reduced* weights Mhat_j by omitting the final marked down edge 1 to 0, and Bhat_j by omitting that edge in the next surviving path at the bad shortened sink. These are nonnegative polynomials, with M_j=d_1 Mhat_j and B_j=d_1 Bhat_j as exact identities. Thus, by polynomial cancellation in the identity from the revised token proof,

    2[x] det(D^(-1)W)[I,T] = sum_j Mhat_j - sum_j Bhat_j - 2 D_del,  (1)
    2[x] det(D^(-1)O)[I,T] = sum_j Mhat_j - sum_j Bhat_j.            (2)

Here D_del is zero if height zero is absent and otherwise is the delayed-source determinant. The identities first hold at finite N. If d_1 is the zero polynomial then all g_h vanish by (S); equivalently add an independent nonnegative parameter epsilon h to g_h, establish the identities and inequalities, and specialize epsilon=0. Importantly, the proof compares reduced weights directly; it does not divide a coefficientwise inequality by a polynomial (which would not be justified).

## 2. Transfer comparison is coefficientwise under (S)

Use exactly the geometry and injective inverse in the revised token proof, including microstep cascades, usual H transfers, delayed start, bad shortened start, and final marked descent. We compare all products after omitting the marked edge (and, for bad families, the removed initial edge).

At a diagonal phase the carrier's original height h is replaced by h+1, giving scalar (h+2)/(h+1). For a translated H interval [l,h], every factor d_k is replaced by d_(k+1), coefficientwise at least as large by the first inequality of (S). Thus the combined diagonal/H weight is at least (h+2)/(h+1) times its original weight, coefficientwise. For an H transfer the changed lower factor is d_(h+1), instead of the removed upper factor d_(h+2). The diagonal factor and changed edge satisfy the exact coefficientwise inequality

    [(h+2)/(h+1)] d_(h+1)
      = g_(h+1)/(h+1)
      >= g_(h+2)/(h+2)
      = [(h+3)/(h+2)] d_(h+2),

by the second inequality of (S). All remaining factors are common nonnegative polynomials. Hence in either case the scalar lower bound (h+delta+2)/(h+delta+1), delta=1 for H transfer and 0 otherwise, holds coefficientwise, with no ratios of polynomials. Multiplication and summation of inequalities are legitimate in the nonnegative polynomial cone. Microstep cascades preserve the z weight exactly.

For a delayed source the same telescoping estimate as before gives scalar gain at least 2 through the final phase, with the final marked edge omitted. For a bad shortened source there is a stronger uniform estimate. The token starts at original height zero just after step t_j (the next path has shortened its H interval by removing the omitted 1-to-0 edge). Let K be the number of transfers after this source event, and L=t_f-t_j the remaining number of steps. Since it starts on path j+1 and ends on path j+1+K, and all sink times strictly increase, L>=K+1. At relative step s>=1, the original carrier's height including the possible H transfer is <=s+K. Thus the product of scalar bounds is at least

    product_(s=1)^L (s+K+2)/(s+K+1)
      = (L+K+2)/(K+2) >= 3/2.                             (3)

The removed and added 1-to-0 edges are omitted in the reduced weights, so this is a direct polynomial comparison between each bad family and its marked image. The combined injectivity yields, in the coefficientwise order,

    sum Mhat_j >= 2 D_del + (3/2) sum Bhat_j.

Consequently (1) is nonnegative, with quantitative surplus 2[x]det W' >= (1/2)sum Bhat_j. Equation (2) also gives the uncorrected positive-time result. The diagonal scaling D is positive and the coefficientwise N limit is legitimate as in the preceding proof.

## 3. Time zero and the shifted-source start

For O, a time-zero column is D^(-1)v_x=e0+(x/2)e1 modulo x^2. If the selected height set omits zero, its constant term vanishes; if it contains 1, the first nonzero term expands along its first row and has positive constant-output cofactor. If height zero is present but 1 absent, expansion along the first column reduces through first order to the positive-time tangent result. It remains to handle selected heights containing both zero and one.

Write I=(0,1,J), T=(0,T') with strictly positive times T'. By expanding the first column,

    [x]det O'[I,T] =
       [x]det O'[(1,J),T'] - (1/2) det O'_0[(0,J),T'].     (4)

Here prime denotes the factorial-normalized output, subscript 0 its constant term. Denote the constant determinant on the right by D_shift. Apply the same marked budget (2) to row list (1,J) and positive times T'. In addition to its bad shortened families, take ordinary families counted by D_shift, and raise their bottom source from height zero to one (all other sources in J are >=2). Start the token at this raised source before the first up step; no ghost or delayed source is needed. The ordinary token lift and final marking apply unchanged. Its image is an ordinary family on row list (1,J), with the final edge omitted for weight comparison. The inverse distinguishes this source from bad shortened starts, since only a bad shortened start ends the reverse trace at a zero-length earlier exit interval. Otherwise the trace reaches the initial source and lowers it from one to zero. This proves combined injectivity.

Starting at original height zero before step one, the height including H transfer at step s is <=s+K when the total number of transfers is K. The final marked sink has index K and time L>=K+1. The same product (3) gives scalar gain at least 3/2 for shifted-source images. Therefore

    sum Mhat_j >= (3/2) D_shift + (3/2) sum Bhat_j,

and by (2), (4) has coefficientwise surplus at least (D_shift+sum Bhat_j)/4. This covers all time-zero cases, including rank one (where the column is simply v_x). No commutator or similarity positivity beyond the diagonal normalization is needed.

## 4. Hankel conclusion and sharpness of the uniform lift constants

As in the affine proof, use F_0=1 and F_(n+1)=x e0^T Q^n v_x. A Hankel minor with both index lists beginning at zero factors out x^(r-1) by the Schur complement; its remaining kernel through x^1 is the constant left output times W. All other minors factor out x^r, and the remaining kernel is constant left output times O (with arbitrary times including zero). Q is TN as a product of the Pascal, weighted resolvent and upper shift matrices; its left output is TN. Cauchy-Binet gives the two bands in the theorem.

The factor 2 for delayed starts is exact at rank one, time one, with a ghost height zero and no Pascal descent; the marked normalized gain is the ratio of diagonal heights 2/1. The factor 3/2 for a shifted source is exact at rank one, time one, with g_h=a(h+1), no Pascal descent, and ordinary original H descent from height one to zero. The bad shortened factor 3/2 is attained for g_h=a(h+1) in a two-path consecutive-time configuration (also present in the exact replay). These are sharp constants for these particular lift maps, not claimed sharp for total determinant positivity.

## 5. Evidence and remaining scope

[Exact replay](../sims/affine-token-sandwich-agent15.py) passes 58,913 shifted-source and 13,700 bad-sink families in 30 configurations, with five exact rational sandwich sequences including two nonaffine ones. Minimum normalized ratios both 3/2. The proof compares polynomial weights directly and does not infer general positivity from these evaluations. The prior 138,723-family exact delayed/bad check remains relevant.

Full higher-order-in-x coefficientwise HTP is open, including g_h=a(h+1); independent review and external priority assessment pending. This theorem closes the first-order problem for a strictly wider polynomial cone, not a verified new original-problem count.
