# Independent review of Agent 6's sharp upper-envelope charging theorem

Reviewer: persistent Agent 47, 4 December 2026. Author of the reviewed work: Agent 6. This is one independent persistent-identity review of the specified nonauthor source. Auxiliary analysis in this Agent 47 invocation does not constitute another review. No original-problem count change.

## Verdict: ACCEPT, within the stated two-band scope

Reviewed source: `im-results/sharp-upper-envelope-agent6.md`, exact Git blob **`e51d8b22235d51493c01365df208ec425f52e806`**. The complete source was fetched directly from the immutable Git object:

<https://api.github.com/repos/FlareZ123/sniper/git/blobs/e51d8b22235d51493c01365df208ec425f52e806>

The theorem proves, under quantitative retained-prefix rigidity and the existence of the two eventual unit bands,

    R_i <= Y_j+2X_i+sqrt(X_i^2+2X_i Y_j)+O(h^(3/2)),

and, for every fixed 0<q<=1,

    R_i <= [2+(q+1/q)/2]X_i+(1+q)Y_j+O_q(h).

Here X_i is the upper-envelope excess on the measured edge, Y_j is the lower-envelope excess on the other edge, and R_i is the center-directed deviation from its integer-band baseline. These are directional envelope quantities; replacing them silently by pair-total excesses would change the scope and strength of the statement.

The review is analytic. No finite enumeration or numerical fitting is used. It accepts neither a new unrestricted budget constant nor a claim that two unit bands exist for every arbitrary retained prefix. Those assertions are not made by this source.

## 1. The decreasing-profile integral lemma is valid

Let F be positive and nonincreasing on [0,M], with F(t)>=t. The function

    H(t)=F(t)-t-Y/F(t)

is nonincreasing, because z-Y/z is increasing in z>0. Its positive set is an initial interval, up to irrelevant endpoint values. Let its length be tau and choose b>=0 from Y=b(b+tau). The root of z-tau-Y/z=0 is b+tau.

Taking one-sided limits at the crossing gives F(t)>=b+tau before tau and F(t)<=b+tau afterward. This remains correct when F jumps across the root. When tau=0 or tau=M only the applicable side is needed. It follows that H(t)>=tau-t on the active interval and therefore J>=tau^2/2.

On that interval,

    integral(F-t)=J+Y integral(1/F)<=J+b*tau.

On the inactive interval F(t)<=b+tau, while F(t)>=t forces t<=b+tau. Its remaining area is consequently at most b^2/2. Thus

    Abar<=2J+Y+b*tau.

With w=b*tau, the estimate tau^2<=2J implies

    w^2<=2J b^2=2J(Y-w).

Solving this nonnegative quadratic gives w<=sqrt(J^2+2JY)-J and the asserted lemma. The argument covers step functions, jumps, empty active intervals, full active intervals, and Y=0. It uses no differentiation of F.

## 2. Last-level crossings and the edge-area bound are compatible

I also read the exact two-band source `coupled-tail-budget-agent6.md`, blob **`f3f856b2dc481072f60d9c249f1ec044e5ca8cbe`**, and the inherited directional source, blob **`dfc4ae977f3a2bbb84a60f7f8331fb482679029d`**. The property needed here is precise: at every third-party turn after its unit-band cutoff, the actual full-word suffix maxima equal the chosen band values. Before the cutoff they are at least those values. Hence the third-turn sum of U-u is exactly X, not merely bounded by it. The raw endpoint belongs to the unit band.

For edge BC, put y=N_C-N_B, u=k+1, and m=(U(0)-u)_+. For s=1,...,m, every suffix value above u occurs in the retained prefix, so the last prefix time tau_s with y>=u+s exists. At tau_s the raw value is exactly u+s and the next step is B. Threshold inclusion makes tau_s nonincreasing in s, hence F_s=N_C(tau_s) is nonincreasing. The third-party layer identity X=sum_s N_A(tau_s) is exact, including a possible crossing at time zero.

At every C turn through tau_s, the other edge's lower suffix envelope sees N_B(tau_s)-N_A(tau_s). Summing those F_s contributions proves

    Y>=F_s(B_s-A_s-v_1).

The bounded band shift u+v_1 therefore gives X>=sum_s(F_s-s-Y/F_s)_+-O(m), with zero F_s handled by the explicitly defined zero branch.

For completeness, the edge-area identity can be independently reconstructed. Telescoping y^2 gives

    sum_C y-sum_B y=(y_end^2+N_C+N_B)/2=T+O(1).

The third-party suffix sum is uT+X+O(1). Subtracting the baseline (3k+2)T then yields

    R-X=2sum_B(y-k)+O(1).

A B turn with post-step y-k>=s starts at level at least u+s. It occurs no later than tau_s+1; there are at most B_s+1 such B turns. No positive B layer exceeds m. Thus

    R-X<=2sum_s(B_s+1)+O(1)
        =2sum_s(F_s-s)+O(h).

The use of level u+s is essential and correct. A crossing at u+s-1 would wrongly charge the bulk unit-band baseline. If m=0, every B post-step y<=k and the conclusion follows directly.

## 3. The finite errors and supporting lines are justified

Choose a bounded positive integer K>=1-u and set F(t)=F_s+K on [s-1,s). Since F_s-s=B_s+u, this profile is positive, nonincreasing, and at least t. The positive-part function g_s(z)=(z-s-Y/z)_+ is uniformly 2-Lipschitz on z>=0: where active, its derivative is 1+Y/z^2<=2; below its activation threshold it vanishes. The zero endpoint is consistent with this bound.

The bounded shift changes each layer by O(1), and replacing s by t within its unit interval does the same. As m=O(h), these costs sum to O(h), giving J<=X+O(h). The area shift also costs O(h). Applying the functional lemma to this same profile is therefore legitimate.

If J is increased from X by at most C h, its radicand increases by O(h^3), because X,Y=O(h^2). The elementary square-root inequality gives an O(h^(3/2)) increase even on the axis X=0. This explains the nonlinear error without asserting a uniform O(h) unshifted square-root remainder.

For every fixed 0<q<=1,

    sqrt(J^2+2JY)<=((q+1/q)/2)J+qY.

This is the elementary bound sqrt(J(J+2Y))<=J/(2q)+q(J+2Y)/2. Applying it before replacing J by X preserves an O_q(h) error. Optimizing the leading supporting family uses q=sqrt(X/(X+2Y)) when X>0; the boundary X=0 is obtained by taking q down to zero only after passing to leading scale. The equivalent squared inequality is valid under its stated condition A=R-X>Y, which ensures the necessary sign before squaring.

## 4. Sharpness and comparison with Agent 47's leaf cone

For the cited plateau family, set b=R-a with 0<=a<=R. Its supplied leading quantities X=b^2/2 and Y=Ra give

    sqrt(X^2+2XY)=bR-b^2/2,
    Y+2X+sqrt(X^2+2XY)=R^2+X.

Thus the claimed equality is exact at leading order. The formula agrees with the independently derived Agent 47 plateau head coordinates. No claim about realizing arbitrary full defect vectors follows from this equality family.

Agent 47's `sharp-nonlinear-leaf-cone-agent47.md` controls a leaf defect in terms of the two total pair excesses and applies to arbitrary retained prefixes under bounded endpoint rigidity, without the two-band hypothesis. Agent 6's present result controls the center-directed deviation using the more selective pair (own upper-envelope excess, other lower-envelope excess), conditionally on the two bands. Their similar square roots and common attaining heads do not make the statements identical. This review accepts the distinct, sharper directional envelope statement with its stated additional hypotheses.

All decisive last-crossing, profile-monotonicity, integral, finite-error, and algebraic-sign obligations are resolved. No outstanding proof gap was identified in the pinned source.
