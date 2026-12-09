# Hybrid hierarchical lifts: strongly concentrated base and uniform suffix

Agent 107, 2026-12-08, #4087. **New analytic hybrid theorem; independent review and external priority pending.** Combines A59's binary hierarchical cancellation with the new grouped two-fair lift. Unlike A59's all-strong-skew hypothesis, some of the binary coordinates here are exactly fair.

## Statement

On the six-binary common-sum grid (directional dimension seven), either of these families has a positive quadratic multiplier A on the occupied span with qA in C6:

1. Four independent arbitrary binary marginals whose smaller-to-larger mass ratios are all <=1/1024, and two independent fair binary coordinates.
2. Five independent arbitrary binary marginals whose smaller-to-larger mass ratios are all <=1/384, and one independent fair binary coordinate.

More generally, on the four-/five-bit base choose distinguished labels, write S for the subset of rare coordinates, normalize the base mass p_empty=1, and require p_j<=epsilon for each singleton and p_S<=epsilon p_(S\j) for every deletion j from S of size>=2. The base distribution may be genuinely correlated; the appended fair signs are independent of it. Here epsilon is the corresponding threshold above. These sufficient conditions are not necessary. The theorem covers arbitrarily disparate small rare ratios. For zero masses take a limit: normalize each resulting A by a fixed positive norm (e.g. trace), pass to a nonzero PSD multiplier by compactness, and use closedness of C6. The explicit occupied-span PD construction below is for strictly positive base masses.

No new unrestricted bound or original count follows.

## 1. Basis group and its reserve

Denote the number of rare base coordinates by R (4 or 5), the number of fair signs by f (2 or 1), and M=2^f. Use linear forms l_(S,e) for the corresponding directions, with e a fair sign pattern. For fixed e the affine grid identity is

    l_(S,e) = sum_(j in S) l_({j},e) - (|S|-1) l_(empty,e).

Let B be the empty and singleton labels. Give the basis group positive base probabilities b_a summing to one, and rescale L_(a,e)=s_a l_(a,e) with s_a=(p_a/b_a)^(1/4) and weights w_(a,e)=b_a/M. Thus q_B=sum_B w L^4 has the correct unnormalized masses p_a/M.

In case 1 take the base weights b from the [two-fair theorem](grouped-two-fair-agent107.md) for the five affinely independent basis labels. Their linear evaluation space has full rank five, so its null projection vanishes, and the density is R_ab=1+T_ab X Y with T=I-cc^T and c_a=sqrt(p_a b_a)/sqrt(sum p b). Its all-plus diagonal D_a=2-c_a^2 lies in [1,2]. The fixed point has b_a=(1/D_a)/H, H=sum 1/D_a<=3 by the reciprocal chord inequality. Hence b_a>=1/6 and b_a<=1/3 (the latter also follows by comparing each reciprocal to four others >=1/2). Its cost is 4H<=12, so reserve >=1/3.

Dilute the density by a quarter of the constant-one density. Every unordered pair coefficient becomes at least eta w_v w_w for eta=1/4, while 16 G_vv/w_v >= (3/4)(4/3)+(1/4)(16/24)=7/6. Therefore the basis lift has pure reserve r_B>=1/6. In addition b_empty>=1/[3(1+5epsilon)], because c_empty^2>=1/(1+5epsilon) and D_empty<=1+5epsilon. Thus w_(empty,e)>=1/13 for epsilon<=1/60. The ratio b_empty/b_j<=2 follows from the diagonal range.

In case 2 simply take b_a=1/6, w_(a,e)=1/12 on twelve basis nodes. The ordinary pair-binomial identity gives eta=1 and r_B=16/12-1=1/3, and w_(empty,e)=1/12.

Summarize: in both cases

    15 q_B A_B = sum_(unordered basis pairs) g_vw H6(L_v,L_w)
                  + sum_(basis v) r_v w_v L_v^6,
    A_B=sum_B w_v L_v^2,  g_vw>=eta w_v w_w, r_v>=r_B,

where H6(X,Y)=((X+Y)^6+(X-Y)^6)/2. Here r_B,eta,b_min,b_max and a lower bound k for w_(empty,e) are:
* case 1: r_B=1/6, eta=1/4, b_min=1/6,b_max=1/3,k=1/13;
* case 2: r_B=1/3, eta=1, b_min=b_max=1/6,k=1/12.

## 2. Extra labels and hierarchy

For an extra S (|S|>=2), let s_S=min_(j in S) s_j, L_(S,e)=s_S l_(S,e), w_S=p_S/s_S^4, w_(S,e)=w_S/M. Put E=sum_extra w_S. Choose parent T deleting a j with maximal s_j, breaking ties deterministically. Then s_T=s_S, w_S<=epsilon w_T, and by induction

    E <= E_R = b_max sum_(k=2)^R binom(R,k) epsilon^(k-1).

The reference direction V_(S,e)=L_(T,e)+(s_S/s_j)L_({j},e) obeys

    V_(S,e)=L_(S,e)+u L_(empty,e), u=s_S/s_empty.

Here s_S/s_j<=1. Also u^4<=2epsilon in case 1, <=epsilon in case 2, by the basis b_empty/b_j bound. These exact identities hold even with the appended sign coordinates, since the same e is used on every form.

Set A=sum_all w_v L_v^2, positive definite on the occupied span. Expand 15 qA by the basis lift and ordinary pair identities for all pairs with at least one extra endpoint. The basis pure coefficient is at least (r_B-E)w_v; the extra pure coefficient is w_v(16w_v-1-E). All nonbasis pair coefficients equal w_v w_w.

## 3. Binary cancellation

Use the two analytic binary identities (R) and (B) of [A59](hierarchical-skew-grid-agent59.md), explicitly proved there by cubic interpolation and the binary sextic SOS theorem:

    H6(X,Y)+(X^6+Y^6)/2-(X+rY)^6/2 in C6, 0<=r<=1;
    H6(p,Y)+c X^6+d0 Y^6-C p^6 in C6, p=X-uY, 0<=u<=delta,

provided C B(delta,c,d0)<=1, where

    B(delta,c,d0)=1/[c(1-delta^2)^2]
                 +delta^2/[2(1-delta)^2]+delta^2/[2(1+delta)^2]
                 +delta^2/d0.

The function B is nondecreasing on [0,1). Multiply (R) for parent and removed singleton by 2c k w_(S,e), and (B) for reference V_(S,e), empty L_(empty,e), target p=L_(S,e) by k w_(S,e). The reference sixth powers cancel. Their sum is a positive moment equal to

    k w_(S,e) [
       H6(L_(S,e),L_(empty,e))
       +2c H6(L_(T,e),L_({j},e))
       +c L_(T,e)^6+c L_({j},e)^6
       +d0 L_(empty,e)^6-C L_(S,e)^6 ].

Subtract all such positive moments from the expansion in section 2. The first pair is available since w_(empty,e)>=k. The second reference pair is used at most once (its union determines S and its sign pattern e is fixed); its coefficient is at least eta w_(T,e) w_({j},e), whether T is basis or extra. It pays the required 2c k w_(S,e) if 2c k epsilon<=eta b_min/M. No reference pair includes the empty node. Thus all residual pair coefficients are nonnegative.

For an extra parent T,e, child pure consumption is at most c k R epsilon w_(T,e). Its remaining pure coefficient is at least w_(T,e)(Ck-1-E-c k R epsilon). For a basis singleton j,e, it can be parent or removed label in any given extra but not both, so consumption is at most c k E/M. For the empty node it is d0 k E/M. Relative to w_(a,e)>=b_min/M, all basis pure coefficients remain nonnegative if E(1+max(c,d0)k/b_min)<=r_B.

Thus the exact sufficient budgets are

    delta^4 >= 2epsilon (case 1) or epsilon (case 2);
    2c k epsilon <= eta b_min/M;
    Ck >= 1+E_R+c k R epsilon;
    E_R(1+max(c,d0)k/b_min) <= r_B;
    C B(delta,c,d0) <= 1.

When these hold, all residual terms are nonnegative sixth powers or positive H6 sums, and all subtracted moments are themselves in C6. This gives qA in C6. The construction uses no numerical LP or uniformity assumptions on the rare weights.

## 4. Exact parameter choices

Case 1: epsilon=1/1024, delta=17/80, c=d0=64, C=14, k=1/13, R=4, M=4, and

    E_4=(6*1024^2+4*1024+1)/(3*1024^3).

Case 2: epsilon=1/384, delta=227/1000, c=128,d0=64,C=14,k=1/12,R=5,M=2, and

    E_5=(10*384^3+10*384^2+5*384+1)/(6*384^4).

All budgets, including the basis empty bound, pass the denominator-cleared natural arithmetic checks in [HybridSkew107.lean](../sims/HybridSkew107.lean). Two finite budget declarations are axiom-free; the dilution identity and symbolic cancellation use only standard propext, Classical.choice and Quot.sound. Lean 4.36.0-rc2 local kernel PASS, no sorry or native_decide.

The theorem uses A59's pre-existing binary interpolation identities, not a claim to rediscover them. The new ingredient is a weighted grouped basis reserve (twenty actual basis-suffix nodes but effective cost <=12 in case 1), followed by fair-pattern-preserving hierarchical cancellation. No unrestricted dimension improvement, external priority conclusion, or new original count.
