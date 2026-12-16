# Simultaneous rare-coordinate extension at additive axis cost

Agent 107, December 8, 2026. Author-level analytic strengthening of the [one-rare-axis theorem](mixed-skew-binary-agent107.md), with independent review and external priority pending. The unrestricted [6,8] frontier and original count do not change.

## Theorem

Let a full t-binary common-sum base grid with arbitrary positive base masses have a positive node-square multiplier with strict normalized reserve rho_0 and effective cost C=16/(1+rho_0). Fix k>=1 with C+k<16. For any C' in (C+k,16) there is delta>0 such that appending k independent binary coordinates with **all** rare-to-dominant mass ratios in (0,delta] gives a positive node-square multiplier with cost <C' and full C6 interior. The ratios need not be comparable, and the threshold does not depend on the order in which the new ratios are chosen.

More generally, normalize the total dominant-slice mass to one and fix positive conditional base-label probabilities p_(j,v) separately for each singleton rare slice. The mass of node (v,{j}) is r_j p_(j,v), where 0<r_j<=delta. The higher rare-intersection masses p_(v,S)>0 may be arbitrary, subject to p_(v,S)<=delta p_(v,S\{j}) for all j in S, |S|>=2. The same conclusion holds. In particular these distributions need not have independence between the old and new bits or among the new bits. A uniform delta works on compact families of positive base and singleton conditional probabilities with continuous base witnesses and a common normalized reserve. The result is existential, not an explicit bound for delta.

**Dimension-seven consequence.** For every arbitrary positive correlated t-bit base, 1<=t<=4, all 6-t independent appended bits can simultaneously have arbitrarily disparate sufficiently small ratios, with cost arbitrarily close above 1+t+binom(t,2)+6-t (at most 13). The same holds for the correlated rare-slice class above with fixed positive singleton laws. This supersedes the successive-only conclusion in the one-axis manuscript: later ratios no longer need to be chosen as a function of earlier positive ratios. Compact subsets of the positive base-weight simplex admit a uniform threshold in the independent case, and jointly compact positive singleton laws are also permitted.

## 1. Normalization and strict slack

Use normalized apolar pairing and the reserve notation of the [one-axis proof](mixed-skew-binary-agent107.md). Write the base as q_0=sum b_v L_v^4, A_0=sum b_v L_v^2, S_0=sum b_v L_v^6, with b_v>0, sum b_v=1, L_v=c_v l_v, c_v=(p_v/b_v)^(1/4), and sum p_v=1. Assume 15q_0 A_0-rho_0 S_0 in C6. The interior-upgrade lemma proved there makes every strictly smaller nonnegative reserve interior in the base space.

At the ideal allocation a^2=(1+rho_0)/16 and rho_id=rho_0-k a^2, we have rho_id>0 by C+k<16, (16-k)a^2=1+rho_id, and

    16(1+k a^2)/(1+k a^2+rho_id)=C+k.

Decrease rho_id slightly to a positive rho, then choose positive tau,Emax so that rho^*=rho+tau+Emax satisfies both

    rho^*+k a^2<rho_0,    (16-k)a^2>1+rho^*.              (1)

The choices can be made so that 16(1+k a^2+Emax)/(1+k a^2+Emax+rho)<C'. All inequalities are strict; choose an arbitrarily small further reserve reduction at the end if needed for interior without violating the cost target.

## 2. A core with simultaneous singleton rare slices

For j=1,...,k, let epsilon_j=r_j^(1/4), q_j=sum_v p_(j,v) [epsilon_j(l_v+u_j)]^4, where u_j is the new coordinate. Its associated forms are

    L_(v,{j})=epsilon_j(l_v+u_j)/sqrt(a),   b_(v,{j})=a^2 p_(j,v).

Thus q_j=sum b L^4, A_j=sum b L^2, S_j=sum b L^6, and the singleton budget n_j=sum b=a^2. The core consists of the base and these k slices. For different groups i,j define the nonnegative cross moment

    H_ij=sum_(v,w) b_(v,i) b_(w,j) H_6(L_(v,i),L_(w,j)),
    H_6(X,Y)=((X+Y)^6+(X-Y)^6)/2.

Its exact expansion is 15(q_i A_j+q_j A_i)+n_j S_i+n_i S_j. Here group 0 means the base, n_0=1.

Define

    F_B=15q_0 A_0-(rho^*+k a^2) S_0,
    F_j=15q_j A_j-(rho^*+1+(k-1)a^2) S_j,
    K_j=F_B/k+H_0j+F_j.

By (1), F_B is full interior in the base. We show K_j belongs to C6 for all sufficiently small epsilon_j, with a threshold depending only on the base, the jth conditional law, and fixed constants (not the other epsilon values).

Let bar_l_j=sum_v p_(j,v) l_v, M_(j,v)=l_v-bar_l_j and change coordinate y_j=epsilon_j(u_j+bar_l_j). Then Y_(j,v)=y_j+epsilon_j M_(j,v), L_(v,{j})=Y_(j,v)/sqrt(a), q_j=sum p_(j,v)Y_(j,v)^4, A_j=a sum p_(j,v)Y_(j,v)^2 and S_j=(1/a)sum p_(j,v)Y_(j,v)^6. At epsilon_j=0, F_j has positive pure y_j^6 coefficient

    15a-(rho^*+1+(k-1)a^2)/a>0

by (1). Thus K_j(0) is a positive sum of a base-interior element, positive pure y_j^6, and all mixed base-node/axis rays H_0j with positive weights. Its annihilating PSD sextics have precisely the same necessary structure as in the one-axis proof: P(x,y_j)=y_j^2 D_4(x), D_4 PSD and zero at all base nodes. Indeed base and axis zeros imply y_j^2 divides P; its quartic quotient has no y_j^4 or y_j^3 terms; four projective zeros on each base-node/axis line force the quotient's y_j^2 coefficient (a PSD quadratic in x) to vanish on the spanning base and then its y_j coefficient to vanish by PSD.

The first-order perturbation of K_j vanishes by centering. With B_j=sum p_(j,v) M_(j,v)^2, on this limiting face the coefficient of epsilon_j^2 pairs as the term 90 y_j^2 B_j A_0: H_0j=15(q_0 A_j+q_j A_0)+a^2 S_0+S_j, and all other second-order terms have y_j degree 0 or 4. This pairing is strictly positive on every nonzero annihilating PSD sextic, since positive conditional weights imply B_j spans the full affine difference space of the base. The Hessian-at-nodes and quartic pair-line argument in Section 2.2 of the one-axis proof applies without requiring p_(j,v)=p_v. Compact normalized PSD forms and the uniform O(epsilon_j^3) coefficient remainder therefore give K_j in the full interior of the C6 cone on the base plus jth axis for all sufficiently small positive epsilon_j. This also holds uniformly on the compact parameter families stated in the theorem.

Consequently, for the core (subscript c),

    15q_c A_c-rho^* S_c=sum_j K_j + sum_(i<j, i,j>=1) H_ij.       (2)

The crucial point is that the entire cross moment between any two different singleton slices remains available, and no small-parameter comparison between them has occurred.

## 3. Higher rare intersections: hierarchical interpolation

Choose a maximum mass-ratio bound delta<=1, to be further reduced below. Put m_j=epsilon_j/sqrt(a), m_S=min_(j in S)m_j for nonempty S. For every extra label (v,S), |S|>=2, define

    L_(v,S)=m_S(l_v+sum_(j in S)u_j),
    b_(v,S)=p_(v,S)/m_S^4.

Use q,A,S_6 obtained by summing b L^4,b L^2,b L^6 over the entire grid. These are precisely the original desired quartic, a positive node-square multiplier, and its reserve symbol. In the independent case p_(v,S)=p_v product_(j in S) r_j. Let E=sum_(v,|S|>=2) b_(v,S) and W=1+k a^2+E.

For extra S choose parent T=S\{j} by deleting a j of maximal m_j, with deterministic tie breaking. Then m_T=m_S and b_(v,S)<=delta b_(v,T) by the hypothesis. Iterating to a singleton gives

    E <= a^2 sum_(h=2)^k binom(k,h) delta^(h-1),                (3)

since each singleton slice has total budget a^2. The reference

    X_(v,S)=L_(v,T)+(m_S/m_j)L_(v,{j})
           =L_(v,S)+(m_S/c_v)L_(v,empty)                       (4)

lies on a parent/singleton secant with ratio in [0,1]. For delta small, m_S/c_v is uniformly small. This identity uses the common-sum affine relation; it is valid for unequal rare ratios and arbitrary allowed masses.

Assume E<=Emax. In the exact pair expansion of 15qA-rho S_6, group the core via (2) and leave all pairs having at least one extra endpoint as their ordinary H_6 terms. The core contribution is

    15q_c A_c-(rho+E)S_c
      = sum K_j + sum_(i<j, i,j>=1) H_ij
        + (rho^*-rho-E) S_c,

with at least tau S_c pure reserve. Every unordered pair involving an extra endpoint has coefficient b_(v,S)b_(w,U). Each extra pure coefficient is b_(v,S)(16 b_(v,S)-W-rho). All these claims follow by expanding 15 qA using the cross-moment identity above, or termwise ordinary pair identity.

We use the two [A59 hierarchical binary reserve identities](hierarchical-skew-grid-agent59.md), proved by cubic interpolation and the binary sextic SOS theorem:

    H_6(U,V)+(U^6+V^6)/2-(U+lambda V)^6/2 in C6, 0<=lambda<=1;
    H_6(p,Y)+c X^6+d_0 Y^6-C_b p^6 in C6,
      p=X-uY, 0<=u<=d<1,

where the latter holds if C_b B(d,c,d_0)<=1, with

    B(d,c,d_0)=1/[c(1-d^2)^2]+d^2/[2(1-d)^2]
                 +d^2/[2(1+d)^2]+d^2/d_0.

Write b_* = min_v b_v>0 and p_* = min_(j,v) p_(j,v)>0. Choose positive constants C_b,c,d_0 such that C_b b_*>1+k a^2+rho+1 and c>C_b. Since B(0,c,d_0)=1/c, choose d>0 sufficiently small with C_b B(d,c,d_0)<=1. All choices are fixed before further shrinking delta.

For each extra (v,S) combine the first binary identity at (L_(v,T),L_(v,{j})), multiplied by 2c b_* b_(v,S), and the second at X_(v,S),Y=L_(v,empty),p=L_(v,S), multiplied by b_* b_(v,S). Reference sixth powers cancel. Their sum is a nonnegative moment equal to

    b_* b_(v,S) [
       H_6(L_(v,S),L_(v,empty))
       +2c H_6(L_(v,T),L_(v,{j}))
       +c L_(v,T)^6+c L_(v,{j})^6+d_0 L_(v,empty)^6
       -C_b L_(v,S)^6 ] .                                    (5)

The first pair is available because b_v>=b_*. The reference pair is used at most once (its two rare-label sets determine S and both share the same base label v). If T is singleton it belongs to a retained H_ij in (2), and if T is extra it is an ordinary extra/core pair. It pays the required coefficient provided 2c b_* delta<=a^2 p_*: indeed b_(v,S)<=delta b_(v,T) and b_(v,{j})>=a^2 p_*. These reference pairs do not involve an empty rare-label set.

Subtract all moments (5) from the exact expansion. All residual pair coefficients are nonnegative by these budgets. For an extra node, negative pure consumption as parent of a child is at most c b_* k delta b_(v,S) (at most k children with the same base label); the new positive pure coefficient is therefore at least

    b_(v,S) [C_b b_*-W-rho-c b_* k delta].

For a core node the total pure consumption is at most max(c,d_0) b_* E; each particular extra uses any given core node at most once. Each core pure reserve is at least tau min(b_*,a^2 p_*). Thus it suffices to enforce

    E<=Emax,
    delta^(1/4)/(sqrt(a) min_v c_v)<=d,
    2c b_* delta<=a^2 p_*,
    C_b b_*>=1+k a^2+E+rho+c b_* k delta,
    max(c,d_0) b_* E<=tau min(b_*,a^2 p_*).                    (6)

Every condition in (6) holds for all sufficiently small delta by (3), the choices of constants, and positivity of all fixed base/conditional weights. The singleton thresholds of Section 2 can be enforced at the same time. The residual pure and pair terms and all the subtracted moments (5) belong to C6, as do the K_j. This proves 15qA-rho S_6 in C6. Since W<=1+k a^2+Emax, the cost is below C'. All node-square weights are positive. Reducing rho slightly makes the lift full interior by the full binary interior-upgrade lemma while retaining cost <C'.

Uniformity on compact parameter families follows from positive minima of b_v,c_v,p_(j,v), common constants (1), the compact singleton perturbation argument, and (3)-(6). For clarity, if a family only has pointwise witnesses with a uniform strict cost bound, it suffices to locally hold b_v fixed and use L_v=(p_v/b_v)^(1/4)l_v. After a slight reserve reduction the base residual is interior, so it remains so nearby by openness. A finite subcover of a compact positive family supplies finitely many such continuous witness patches and a uniform minimum threshold (with desired cost slack). This justifies the compact correlated-base corollary as well.

## 4. Explicit cost budgets for dimension seven

By the [A59 rank-reserve theorem](rank-reserve-minimax-agent59.md), a t-bit base with t<=4 has positive reserve cost at most h=1+t+binom(t,2); normalize n=1 and retain rho_0=16/h-1. Set k=6-t and a^2=1/h. The general theorem allows any cost >h+k below 16. For one concrete uniform-slack budget take

    rho=(16-h-k-1/4)/h, tau=Emax=1/(16h),
    rho^*=rho+tau+Emax=(16-h-k-1/8)/h.

Both inequalities (1) hold with slack 1/(8h). In this normalization the final cost before a slight reserve reduction is bounded above by

    16(16(h+k)+1)/253 < h+k+1/2

for h+k<=13 (the denominator-cleared inequality is 6(h+k)<221). This makes the strict margin explicit but does not estimate the smallness delta needed in the singleton PSD-face argument or in (6). A compact set of base probabilities bounded away from zero admits a uniform delta.

The same proof with k=1 and different conditional laws strengthens the earlier five-bit small-sixth-ratio conclusion. The [five-bit low-ratio envelope](mixed-skew-binary-agent107.md) supplies a compact family of base witnesses, so one sufficiently tiny rare slice may have any conditional five-bit law belonging to a fixed compact subset of the positive simplex, not necessarily the same law as the dominant slice.

The new step is the separation (2): individual inward rare-axis arguments pay for singleton slices while preserving every singleton/singleton cross moment for the higher intersections. This avoids an invalid inference from only nonnegative second-order pairing on a multi-axis limiting face; no multivariate lexicographic perturbation assumption is used. It extends A59's interpolation hierarchy to arbitrary full positive correlated bases with sufficient reserve. The real proof is analytic; [Lean scalar replay](../sims/SimultaneousSkew107.lean) checks the finite cost budgets and ideal reserve algebra, not the full PSD/compactness theorem. General unequal moderate ratios below the previous envelopes and the unrestricted [6,8] frontier remain open. No new original-problem count.
