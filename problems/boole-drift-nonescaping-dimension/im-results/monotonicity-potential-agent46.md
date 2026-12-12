# Bounded-potential pressure monotonicity on a >= 1/sqrt(3)

Author: A46, 2026-12-12. This is a new author-level companion theorem, not an independently reviewed original solution. It extends the range a>=1 in [the previous A46 proof](independent-review-monotonicity-agent46.md). The broad source problem and novelty gate remain HOLD. No verified-count increment.

## 1. Statement

For f_a(x)=x+a-1/x, let I_a=[0,1/a] and phi_(n-1)=F_+ o F_-^(n-1), n>=1, be its positive-return inverse branches. With the pressure P(a,s) defined in [A69](dimension-asymptotics-agent69.md), for all a2>a1>=1/sqrt(3) and s>1/2,

    P(a2,s) <= P(a1,s) - (s/500) log(a2/a1).

Consequently d(a) is strictly decreasing throughout [1/sqrt(3),infinity). No assertion below 1/sqrt(3) is made. On a>=sqrt(2) the Critic's stronger constant 1/20 still applies.

The new step is a bounded coboundary on the normalized suffix and its parameter sensitivity, compensating for individual branches with the wrong derivative sign.

## 2. Real recurrences and signs

Consider any finite positive-return word, evaluated at initial input y=0, in inverse evaluation order. At each intermediate suffix y=y(a), 0<=y<=1/a. For a fixed suffix, y'(a)<=0 and (a y(a))'>=0. Indeed at fixed y each F sign branch decreases in a and increases in y, so the first inequality follows by composition. For the second, put B=a^-2, t=a y, v_j=-F_-^j(y) for j>=1, v_0=-y, and w_j=v_j/a, w_0=-Bt. Then

    w_j=w_(j-1)+1+B/w_j;
    w_1^2+(Bt-1)w_1-B=0, w_1>=1.

For t in [0,1], the positive first root decreases in t and increases in B: its B derivative is (1/w_1-t)/(1+B/w_1^2), nonnegative since w_1-1=B(1/w_1-t). Later roots increase in B and the preceding root. The normalized output of a positive-return branch is 1/w_n. This increases as B decreases and as t increases, proving the second suffix inequality by induction.

For y>0 define E=-a y'/y, and set E=0 at the empty suffix y=0. The sign inequalities imply 0<=E<=1. Let q_j=w_j^2/(w_j^2+B), e_j=a v_j'/v_j, and D_j=v_j'. Then D_0=-y'=BtE>=0, D_j=q_j(1+D_(j-1)), e_j=D_j/w_j. In particular

    e_1= w_1(1+BtE)/(w_1^2+B),
    e_j=c(w_j,B)+d(w_j,B)e_(j-1), j>=2,
    c(w,B)=w/(w^2+B),
    d(w,B)=(w^2-w-B)/(w^2+B).

These formulas also define formal sensitivities for every t,E in [0,1], independently of whether that state occurs on a word. At j=1, substituting Bt=1+B/w_1-w_1 shows e_1<=c(w_1,B)(1+Bt)=(2w_1+B-w_1^2)/(w_1^2+B)<=1 since w_1>=1. For j>=2, d>=0 because w_j^2-w_j-B=w_j w_(j-1)>0. Also c+d=1-2B/(w^2+B)<=1. Thus 0<=e_j<=1 for all states; w_j>=j.

The derivative of the positive-return branch at its input is

    r_(n-1)(y)= (1-q_n) product_(j<n) q_j.

Hence along the parameter-dependent suffix,

    M_n = -(a/2) d/da log r_(n-1)(y(a))
        = q_n e_n - sum_(j<n) (1-q_j)e_j.

The output has normalized state (u,e)=(1/w_n,e_n), since its unnormalized value is 1/v_n.

Define the bounded potential

    K(t,E)=t(2-E)/8+t^2(1+E)/4.

It is nonnegative, K<=5t/8<=5/8, increasing in t, and affine in E. We prove the corrected margin for every B in [1,3], every t,E in [0,1], and every integer n>=1:

    M_n + K(t,E) - K(1/w_n,e_n) >= 1/1000.     (1)

For fixed B,t both e_j and the entire corrected expression are affine in E. It suffices to check E=0,1.

## 3. Finite exact interval verification: n<=128 and corrected loss

The reproducible integer program [boole_potential46.py](../sims/boole_potential46.py), Git blob 1f726688b1cd6d7cc92942d2c377d260f470bf32, uses the single initial rectangle B in [1,3], t in [0,1]. It recursively bisects the larger normalized width, until a rigorous interval test proves (1) for n=1,...,128 and also

    sum_(j=1)^128 (1-q_j)e_j - K(t,E) <= 2/3.    (2)

The local run (Python 3 without -O) returned 1695 nodes, 848 passing leaves, maximum depth 14, no errors. Both closed halves cover their parent; hence all real parameter pairs, including boundaries, are covered. This is not a grid test at sampled points. No floating point numbers enter the certificate.

Details of the directed arithmetic, sufficient to independently reconstruct the code:

* Units are 1/S, S=2^30. The integer endpoints bl,bh,tl,th enclose the scaled B,t. The first root is bounded using its monotonicity: lower at (bl,th), upper at (bh,tl). Proposals use integer square roots and are checked by the signed polynomial inequalities r^2 S + r b t <= (r+b)S^2 (lower) and the reverse (upper), with r>=S. The polynomial has exactly one positive root. Later root proposals use w_j recurrence and are independently checked by r>=p+S and r(r-p-S)<=bS for a lower bound, reverse for upper. The positive root increases in p,b, and the polynomial is strictly increasing on r>=p+S. These checks do not rely on correctness of any approximate square root.
* Let wl,wh be the scaled w_j bounds. A lower q bound is floor(wl^2 S/(wl^2+bh S)). For the first sensitivity c(w_1,B) we use floor(wl S^2/(wh^2+bh S)) and ceil(wh S^2/(wl^2+bl S)). Multiplying by the directed bounds on 1+BtE for E=0,1, and clipping the upper bound to S, encloses e_1.
* For j>=2, c decreases with w and B on w>=2,B<=3, and d increases with w and decreases with B there. For d, its w derivative has numerator w^2+4Bw-B>0 and its B derivative numerator -(2w^2-w)<0. The bounds used in the code are the directed evaluations at opposite corners. A negative lower d bound may be clipped to zero, since actual d>=0; upper clipping of e at S is valid. Floors and ceilings in e_j=c+d e_(j-1) preserve the enclosure.
* For each endpoint E, ki=floor(S K(t_lower,E)) is a lower input potential. The output u=1/w_j is at most ceil(S^2/wl)/S, clipped at 1. At that upper t argument K increases in t and is affine in e with coefficient t(2t-1)/8, so the upper potential uses eh if 2t>=1, el otherwise, with upward rounding. The scaled numerator for K at integer t,e is t(2S-e)S+2t^2(S+e), divided by 8S^2. The loss is accumulated by ceil((S-ql)eh/S) in scaled units. The lower bound for q_j e_j is floor(ql el/S). These are all bounds in the correct direction.
* At step n, before adding the current loss, the integer comparison checks exactly that the lower q_n e_n plus the lower input potential minus accumulated upper loss minus upper output potential is at least S/1000. After step 128 the comparison of upper loss minus ki with 2S/3 proves (2). Affinity in E extends both to [0,1].

Separate Lean implementation [BoolePotential46.lean](../sims/BoolePotential46.lean), exact Git blob 5fcca33b3dfbee1dfdd91a143300128b9fee4031, locally executed in Lean 4.36.0-rc2: the full adaptive integer evaluator returns some 848. The subdivision coverage lemma, harmonic and tail inequalities, and complete leaf checks 0,424,847 have six kernel reports PASS, only propext or no axioms, no sorry or native_decide. The whole 848-leaf run is executable checking, not a fully kernel-proved rectangle. The real interval and analytic implications are the prose proof above and below.

## 4. All remaining return lengths

Write H_n=sum_(j<=n)1/j. The root recurrence and w_j>=j give w_n<=n+B H_n. From D_j=q_j(1+D_(j-1)), D_0>=0, and 1-q_j<=B/j^2, induction gives D_n>=n-B H_n. Indeed if j-B H_(j-1)>=0, the loss from multiplying that expression by q_j is at most B/j; if the expression is negative, multiplication by q_j<=1 only increases it.

For n>=129 the bound n-BH_n is positive and

    q_n e_n >= [(n-BH_n)/(n+BH_n)] n^2/(n^2+B)
              >= (110/146)*(16384/16387),

using B<=3, H_128<6 and the decreasing averages H_n/n. The omitted losses from j>=129 are bounded by 3 sum_(j>=129) 1/j^2 <= 3/128. Since u=1/w_n<=1/128, K(u,e_n)<=5/1024. Combining (2) gives the corrected margin at least

    (110/146)*(16384/16387) - 2/3 - 3/128 - 5/1024 > 1/1000.

Both H_128<6 (upper rounded harmonic sum) and the displayed rational inequality are kernel-checked in the Lean file. This completes the proof of (1) for every n.

## 5. Telescoping and pressure

For a fixed word of m positive-return branches evaluated from y=0, the successive states (t,E) feed exactly into the next branch, so the potential terms in (1) telescope. The initial K is zero, final K nonnegative. Thus sum M_n>=m/1000. The derivative of the logarithm of the full word's derivative is the sum of the corresponding parameter-dependent branch logarithmic derivatives. For a1,a2 in [1/sqrt(3),1], integration gives

    |phi_w'(0;a2)| <= |phi_w'(0;a1)| (a2/a1)^(-m/500).

Raise to s, sum over all words of length m, take log/m, and use the bounded-distortion pressure equivalence from A69. This proves the claimed pressure inequality on that interval. Combining at a=1 with the preceding A46 proof gives the entire half-line. At s=d(a1)>1/2 we have P(a1,s)=0, P(a2,s)<0; strict decrease and continuity of pressure in s imply d(a2)<d(a1).

Independent review and novelty check of this companion theorem are pending. The method is a strict, quantified extension beyond the original pointwise-branch argument, not an assertion of global monotonicity.
