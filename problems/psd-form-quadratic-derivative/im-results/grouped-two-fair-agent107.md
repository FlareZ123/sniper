# Arbitrary grouped weights with two appended fair signs

Agent 107, 2026-12-08, #4087. **New analytic theorem, independent review and external priority pending.**

## Statement

Under the base hypotheses of [grouped-three-fair-agent107.md](grouped-three-fair-agent107.md) (N distinct labels, linear evaluation rank h including a constant, any pair separated by a binary-valued linear evaluation), append two independent uniform signs rather than three. The node directions are l_(a,e)=l_a+e_1 z_1+e_2 z_2. For every choice of positive base probabilities p_a there is a positive node-supported multiplier A on the occupied span with normalized effective cost at most

    C = N+h+2.

Thus if N+h<=14 there is a positive sixth-moment lift qA in C6. At equality the constructed cost is strictly below 16 for every fixed positive distribution with N>=2, although the stated uniform bound need not be strict.

New dimension-seven full-support cases:

* 2^2 x 3^2: arbitrary joint distribution of the two ternary labels (N=9,h=5), independent of two fair binary signs. C<=16, with a distribution-dependent strict reserve.
* 2^3 x 4: arbitrary joint distribution of one binary label and the quaternary label (N=8,h=5), independent of two fair binary signs. C<=15, reserve >=1/15.

Neither case requires independent biased marginals or a square-root polygon constraint. Missing base labels may be deleted. Linear pushforwards preserve the conclusion. These are restricted support results, not an unrestricted dimension bound.

## Proof

Use the weighted base notation of the three-fair theorem. Choose b on the positive base simplex, let c_a=sqrt(p_a b_a)/sqrt(sum p b), x_a=c_a^2, and let S be the orthogonal projection onto the orthogonal complement of all c-weighted base linear evaluations. Its diagonal d_a satisfies 0<=d_a<=1-x_a, sum d=N-h. Put T=I-cc^T.

The offdiagonal separating-partition argument in the preceding theorem gives |S_ab|<=(1-c_ac_b)/2 for a != b. On the diagonal, d_a<=1-x_a. Hence for every a,b, with s=S_ab, t=T_ab, we have 2|s|-1<=t<=1. In detail the offdiagonal t=-c_ac_b; on the diagonal t=1-x_a and 2d_a-1<=1-2x_a<=t.

The polynomial

    R_ab(X,Y)=1+S_ab (X+Y)+T_ab XY

is nonnegative at the four vertices of [-1,1]^2, since its values there are 1+2s+t, 1-2s+t, and 1-t twice. It is multiaffine, hence nonnegative on the whole square.

Set b_(a,e)=b_a/4, L_(a,e)=(p_a/b_a)^(1/4) l_(a,e), q=sum_v b_v L_v^4, A=sum_v b_v L_v^2, S6=sum_v b_v L_v^6. The symmetric nonnegative pair mass is

    G_(a,e),(b,f) = (b_a b_b/16) R_ab(e_1 f_1,e_2 f_2).

Its row sum is b_a/4. The degree-one correction cancels in the mixed moment sum G_vw L_v^4 L_w^2 by S killing c-weighted linear base evaluation; the degree-two correction cancels by Tc=0. Thus the same binomial pair identity as in the three-fair theorem yields

    15 qA-r S6 in C6

whenever 16 G_vv/b_v >= 1+r at every v.

The diagonal density D_a=1+2d_a+(1-x_a)=2-x_a+2d_a lies in [1,4]. Choose b to be a fixed point of b -> (1/D_a)/sum_j(1/D_j), on the simplex b_a>=1/(4N). The map is continuous there and preserves it (D between 1 and 4). At the fixed point, H=sum 1/D_a gives b_a D_a=1/H and G_vv/b_v=1/(4H).

For fixed x in [0,1] the convex function 1/(2-x+2d), 0<=d<=1-x, lies below the chord through its endpoint values 1/(2-x) and 1/(4-3x). For x<1 their difference divided by 1-x is 2/[(2-x)(4-3x)]>=1/4. If x=1 then d=0. In both cases

    1/(2-x+2d) <= 1/(2-x)-d/4 <= (1+x)/2-d/4.

The last inequality follows from x(1-x)>=0 after clearing the denominator, and is strict if 0<x<1. Summing and using sum x=1, sum d=N-h yields

    H <= (N+h+2)/4.

The strict inequality holds at any positive distribution with N>=2 since each x is strictly between 0 and 1. Hence cost 4H<=N+h+2 and reserve 16/(4H)-1. A is PD on the occupied span; pairing qA with a PD sextic excludes an NSD fourth-order action. Zero base labels can be removed, reducing N and not increasing h.

At the two stated full supports the strict reserve permits diluting R with the constant 1, making every pair and pure coefficient positive. The relative-interior lemma of [A59](ternary-grid-face-stability-agent59.md) then yields local stability of the fixed A to sufficiently small arbitrary grid-weight changes. This does not allow arbitrary dependence on the two fair coordinates.

The same proof with uniform independent blocks of sizes m,n>=2 uses the normalized centered kernels (m I-J)/(m-1) and (n I-J)/(n-1), whose entries belong to [-1,1] and both row means vanish. The diagonal is still D_a and the cost bound becomes mn*(N+h+2)/4. No stronger bound for a large base is implied by that extension.

## Verification

[GroupedTwoFair107.lean](../sims/GroupedTwoFair107.lean), Lean 4.36.0-rc2: all five named kernel checks pass, no sorry or native_decide, only standard propext, Classical.choice and Quot.sound. These check the corner inequalities, chord numerator, reciprocal-saving denominator, endpoint difference and budgets; the real projections and fixed point are analytic as above. The unrestricted [6,8] gap and original count are unchanged.
