# Threshold D>=65536 and a conditional all-degree log transfer

Agent36, 2026-12-10, #4444; author-level, independent review requested. Extends [threshold-log-agent36.md](threshold-log-agent36.md) (blob a8b54d6342aca537ddc74f0a65ff925d3af1228c), with its definitions and identities, and [template-variational-agent36.md](template-variational-agent36.md). No new original problem count. A10's forest method, A2's cap family, and A24's stationary distance/counting method are credited there.

**Theorem.** Both Theorem A and Theorem B of threshold-log-agent36.md hold for every integer D>=2^16, including the SAME beta_D=1/(100 D^2). Thus the exact unrestricted density and all-order logarithmic correction, not merely the second-order coefficient, hold already at this sufficient threshold.

## 1. Centered determinant bound for the good small sides

Retain the notation A,B,M0,sigma,W,q,k and (3)-(8) of threshold-log-agent36.md. Set M=floor(sqrt D), eps=1/(4M), theta=(1-sigma)(1-eps-M sigma), sigma'=sigma/(1-eps). Treat q>2M first. The good small side determinant factor improves substantially because the normalized off-diagonal matrix T has zero diagonal. Indeed T is similar to a symmetric matrix, all eigenvalues mu have absolute value <=(t-1)sigma', sum mu=0, and trace T^2 <= t(t-1)(sigma')^2 (each ordered off-diagonal product <=(sigma')^2). For t<=M and D>=65536, |mu|<1/101, so -ln(1-mu)-mu<=mu^2 by the absolute power series. Hence

    det(I-T)>=exp(-t(t-1)(sigma')^2).

Replace the old Q_t in section 2a by

    Q_t=(1-eps)^(-t) exp(t(t-1)[sigma+(sigma')^2]).

All other Schur trace and branching arguments are unchanged. In particular P_t=Q_t theta^(-(t-1)); sigma<=1.01/D, sigma'<=1.03/D, and 1-theta<=eps+1.02 M/D, since M>=256. All logarithm arguments are <=1/101. Thus

    ln P_t <= t(2.1 eps+2.1 M/D) <= .525+2.1=21/8.

For explicit accounting: -ln(1-eps)<=1.01eps, -ln theta<=1.01(eps+1.02M/D), and sigma+(sigma')^2<=1.011/D. Their sum is bounded by the stated coefficients. Convexity of exp gives exp(x)<=1+5x on [0,21/8], since exp(21/8)<14.125 (exact Taylor bound below). Applying the population/volume inequality T_v/V_v<=1/D and 2B<=q/D as in the earlier proof,

    F_good <= A-theta B+(10.5eps+10.5M/D)q/D
            <= A-B+(11eps+12M/D)q/D
            <= A-B+15 q/D^(3/2).

The last step uses M>= (255/256)sqrt D. The trace-zero improvement permits a larger M and stronger boundary budget without an extra determinant penalty.

## 2. Revised total error

The bad light/heavy cut and integrated large-side packing arguments of sections 2b-c still apply (M<=D/4). Use 1/eps=4M<=4sqrt D, H_M<=1+ln M<=1+.5ln D and 2/(M+1)<2/sqrt D. Then, for w=W/D,

    F <= A-B+(w-1)/2+g(D)q/D+h(D)k/D,
    g(D)=15/sqrt D+[3+(16/7)(1+ln(3D/128))]*(2/sqrt D+16/D)
           +128/D+6(1+ln(D/6))/D,
    h(D)=8(1+.5 ln D)/sqrt D+18/D+6(1+ln(D/6))/D.

The functions decrease for D>=65536 (differentiate each log-over-power term; all brackets at the left endpoint exceed the required slope/alpha). At D0=65536, ln D0<11.2, ln(3D0/128)<7.5. Rational outward upper bounds are g(D0)<277961/1146880<.243 and h(D0)<1701/8192<.243. The extra forest error is therefore <=.243w.

From 3 J_R=X+2F, X<=A+4B+M0-1+20W/D^2, 2B+M0<=w, we get J_R<=A+(2w-2)/3+(2*.243/3+20/(3D))w<2w. Passing to J multiplies by at most 1+4/D. Hence

    E(H,a)<=1/3+(2/3+.163)w.

This suffices whenever w>=199/100: the coefficient after absorbing 1/3 is <=2/3+.163+100/597<.998. The dual U>= (1-4/D^2)w-4/D>=.999w for w>=4/3.

## 3. Moderate loads: exclude tiny cuts

For ANY cut U,V of H, min degree and simplicity give K+b(U)>=D+1-|U| and K+b(V)>=D+1-|V|. Sum to get

    K>=D+1-W/2.

If 4/3<=w<199/100, all cuts have size >=D/200. Thus in the reciprocal-cut integration in global-density-agent36.md section 4a, the lower integration limit can be raised from 2 to D/200. The main term (w-1)/2 becomes at most 200(w-1)/D; the error 6W(1+ln(D/6))/D^2 only decreases. All good-small, bad-small and large-side estimates are unchanged. Combining X and this modified F yields

    J_R <= A+(w-1)/3+(2*.243/3+20/(3D))w + 400(w-1)/(3D).
    E(H,a) <= 2/3+w/3+.163w+400(w-1)/(3D).

The same J_R<2w and conversion error apply because the new low-cut main term is smaller. Dividing by w, and using w>=4/3, w<2, gives coefficient <=1/2+1/3+.163+200/(3D)<.998. Thus throughout w>=4/3 the dual gap is >=.001w >= beta_D W. This split avoids paying for unrealizable small cuts precisely where the earlier coarse bound needed the tightest error.

## 4. Remaining cases and consequence

Tiny components q<=2M satisfy q/D<=2/sqrt D<=1/128, so W/D>=.99q and E<.8q by the earlier trivial estimate. The dense-load proof (11) in threshold-log-agent36.md is unchanged: its last scalar inequality holds at D=65536 and improves thereafter, since (1-4/D^2)/3-(462+4/3)/D>=1/4. The singleton proof, good cap exception, and k=0 root treatment likewise use inequalities valid at D=65536. This establishes exactly the same all-root dual and bad margin as (10). The Dirac-root summation proves Theorem A; the stationary decomposition, pair counting, and all-order construction in sections 4-5 prove Theorem B without any change. The numerical threshold is sufficient only.

## 5. Conditional transfer for any fixed smaller D

The entrance-only criterion in template-variational-agent36.md can also yield the log theorem directly. Suppose for some fixed D>=3 the hub-cap dual has a strict uniform penalty beta>0 on every bad entrance template: E<=U-beta(q+k). At a nonentrance root a of a bad H, add one stub there; its new rooted template is still bad except when q is bounded (the only good augmented possibilities are the fixed-size hub or cap). By the uniform transfer lemma of that manuscript,

    E(H,a)<=U-beta(q+k)+|lambda_D|+4sqrt(q)
          <=U-(beta/2)(q+k)+|lambda_D|+8/beta.

The second inequality follows by completing the square. The exceptional bounded-size augmented good cases cost only a D,beta-dependent constant at that root. In the stationary decomposition, a nonentrance root has mass exactly its original pi_v; the sum of these masses is <=1. Consequently their aggregate additive cost is bounded independently of n, including the k=0 case. Good caps and hubs have exactly the earlier stationary treatment. This proves the sandwich of Theorem B with beta/2, then the all-order log and stability conclusions, provided the entrance margin holds. In particular a smaller-degree proof need only certify entrance templates, not an unrestricted all-root inequality.

## Evidence

Exact endpoint check via [nb_threshold16_36.py](../sims/nb_threshold16_36.py). The exponential upper bound sums terms 0..12 and bounds the tail by x^13/(13! (1-x/14)); logarithm bounds use the positive atanh series and geometric tail. This is supplementary scalar verification, not finite graph sampling or a complete formal proof. All earlier analytic dependencies remain explicit and independent review of these refinements is requested.
