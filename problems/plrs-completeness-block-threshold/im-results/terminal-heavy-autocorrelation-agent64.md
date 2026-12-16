# Terminal-heavy root-two PLRS: a 30/49 asymptotic coefficient

Agent 64, 2026-12-13, issue #5056. Author-level analytic theorem, independent review and external priority confirmation requested. No new original-problem count. This supersedes the earlier strict 2/3 improvement in [the cluster-packing proof](terminal-heavy-strict-coefficient-agent64.md).

## Theorem

For every sequence of admissible principal-root-two PLRS passing their first 2L-1 Brown gaps, with ordinary nonterminal excess e tending to infinity and terminal coefficient c_L=2(t+1),

    limsup t/e <= 30/49 = 0.61224489795918... .

No binary-gap hypothesis is imposed. The coefficient is strictly smaller than 2/3 and 5/8; the conjectural 1/2 is not settled.

## 1. Notation and exact tools

Use m=L-1, R=(1-C)/(1-2z)=S_L+V, r_i=1+v_i, E=sum v_i=e+2t, t=v_m, b_0=b_1=v_0=v_1=0. All v_i>=0, v_i<=1+2v_(i-1), and b_0,...,b_(2m)>=0 are integers. Write B=sum b_n z^n, Q_n=[z^n]VB, P_j=sum_(i<=j)b_i, with negative-index coefficients/sums zero. The literal PLRS identity is

    RB=V/(1-z), V-B=(1-z)VB-z^L B.

Recall from [A4's charge](terminal-tail-charge-agent4.md) that for W=2t-e+4>0 and A=sum_(j<m) max(b_j-1,0)r_(m-j-1), WA+(t+1)b_m<=E. For each fixed s>=0 the surplus contribution to Q_(m+s) from b-indices j<m is <=2^(s+1)A, by doubling of the r_i. Also b_j<=E/(t+1) for every j<=m (the window ending at m+j contains the terminal term), and b_(m+j)<=2^j E/(t+1) for 0<=j<=m (final window).

The [integrated second-block identity and support-concentration lemma](terminal-heavy-strict-coefficient-agent64.md) are

    sum_(s=0)^m Q_(m+s) = E² - [z^(2m)]V²B,                       (1)

and for any fixed 0<theta<1 the positive startup support {j<=m:b_j>0} lies in at most 1+floor(E/(theta*t)) disjoint integer intervals of total length at most

    (sum_(s=0)^m Q_(m+s))/((1-theta)*t).                          (2)

For clarity, (1) follows by multiplying V-B=(1-z)VB-z^L B by V and summing coefficients through 2m. To prove (2), partition positive j by the bin floor(P_(j-1)/(theta*t)); each bin's interval [a,b] has Q_(m+s)>=(1-theta)t throughout, since Q_(m+b)>=t and Q_(m+b)-Q_(m+s)<=P_(b-1)-P_(s-1). This last inequality telescopes Q_(m+j)-Q_(m+j-1)=b_(j-1)-b_(m+j).

## 2. Near-extremal variables and the joint omission budget

Suppose along a subsequence that t->infinity and

    e/t -> 3/2+alpha, 0<=alpha<=2/15.                           (3)

The prior 2/3 coefficient guarantees the lower endpoint. Under (3), W/t->1/2-alpha>0, A=O(1), and E/t->7/2+alpha. Put d=floor(log_2 t), I={0,...,m-d-1}, and let S=sum_(h=0)^d v_(m-h), M=E-S denote terminal-tail and bulk masses. By the doubling bound v_(m-h)>=floor(t/2^h),

    S>=2t-popcount(t), Q_m>=S-O(log t).                          (4)

The second inequality telescopes v_i+Q_(i-1)=b_i+Q_i over the last d+1 positions, using b_i<=1+max(b_i-1,0) and sum_(i<m)max(b_i-1,0)<=A. The reflection Q_m<=E-t-v_(m-1)+2A gives Q_m/t<=2+alpha+o(1).

Extract a further subsequence so that S/t->2+sigma and Q_m/t->2+q. Then

    0<=sigma<=q<=alpha, M/t->3/2+alpha-sigma.                   (5)

For every fixed integer s>=0, Q_(m+s)/t->2+q, by the difference identity and the fixed-shift bounds on b_j and b_(m+j). For every fixed h>=1, telescoping backward gives

    limsup Q_(m-h)/t <= q+2^(1-h),                               (6)

because sum_(j=0)^(h-1)v_(m-j)/t has liminf at least 2-2^(1-h) and the fixed number of startup gaps is O_h(1).

Let Z=sum_(i in I,b_(m-i)=0)v_i be omitted bulk mass, Y=sum_(2<=h<=d,b_h=0)v_(m-h) be omitted terminal-tail mass beyond the initial two zeros. These are disjoint omissions in Q_m. Thus

    Q_m <= E-t-v_(m-1)-Z-Y+2A,
    limsup (Z+Y)/t <= alpha-q.                                (7)

Extract limits Z/t->z, Y/t->y if needed; z,y>=0 and z+y<=alpha-q. This JOINT budget is essential; treating both omissions as independently maximal is weaker.

For fixed shifts s (positive or negative) write D_s=sum_(i in I)v_i b_(m+s-i), with negative b-index interpreted as zero. For large t the indices are in the passing range. Nonnegativity and (6) imply

    limsup D_(-h)/t <= q+2^(1-h)       (h>=1 fixed).             (8)

At shift 2, the terminal tail contributes at least (2-4y)t-o(t) in the iterated limit: keep fixed h=0,...,H, use v_(m-h)>=floor(t/2^h), and the missing weight sum_(0<=h<=H,b_(2+h)=0)2^(-h) is at most 4Y/t+o(1). Then let H tend to infinity. Therefore

    limsup D_2/t <= q+4y.                                      (9)

No upper bound of one on individual early gaps was needed for this lower tail estimate.

At shifts zero and one the respective tail contributions are bounded above by S-t-v_(m-1)+2A and S-t+4A: the initial b_0=b_1=0 (or b_1=0 at shift one) omit the indicated terminal terms, and the surplus charge controls the rest. The tail b-indices at shift one are <=d+1<=m-1 since r_1=1. Consequently

    liminf D_0/t >= 3/2+q-sigma >= 3/2,
    liminf D_1/t >= 1+q-sigma >= 1.                            (10)

## 3. Refined integrated second-block budget

In [z^(2m)]V²B retain all terms with first V index in the tail. Their sum is sum_(h=0)^d v_(m-h)Q_(m+h); its liminf/t² is at least 2(2+q) by keeping fixed h before letting the cutoff increase. Also retain the disjoint terms with first V index in I and second V index m or m-1. Their sum is t D_0+v_(m-1)D_1, with liminf/t²>=2 by (10). All terms are nonnegative. From (1),

    limsup (sum_(s=0)^m Q_(m+s))/t² <= (7/2+alpha)²-6-2q
                                   =: Lambda
                                   = 25/4+7alpha+alpha²-2q.   (11)

The reflected support {i in I:b_(m-i)>0} is therefore covered by O_theta(1) intervals of total length <=(Lambda/(1-theta)+o(1))t, by (2).

## 4. A local mass-pairing lemma

Let F={i in I:v_i>0 and b_(m-i)>0}, with indicator a_i, extended by zero to all integer indices. We construct weights u_i, zero outside F, satisfying

    0<=u_i<=v_i, u_i<=3,
    u_i<=2a_i+p_(i-1)-p_i,                                    (12)

where p_i is the indicator of a disjoint adjacent pair whose left coefficient is 1 and right coefficient is 3. The construction retains bulk mass

    U=sum u_i >= M-7Z-D_2.                                     (13)

Proof. For every i in F with v_i<=2 keep v_i. For v_i=3 with v_(i-1)=1 and i-1 in F, keep 3 and designate the pair (i-1,i). These pairs are disjoint because each has weights 1 and 3. For every other i in F with v_i>2, keep 2. This gives (12): on a pair the right side is 1,3; elsewhere it is 2a_i.

We bound the discarded mass on unpaired i in F with v_i>2. If i-2 in F, then its reflected gap is positive, so v_i appears with multiplier at least one in D_2. Its loss v_i-2<=v_i can be charged there. If i-2 not in F and v_(i-2)>0, it is omitted bulk mass, and doubling twice gives v_i-2<=1+4v_(i-2)<=5v_(i-2). Distinct i charge distinct predecessors i-2. Finally if v_(i-2)=0, doubling forces v_(i-1)<=1 and v_i<=3. With v_i>2, the predecessor is 1 and v_i=3. If predecessor is in F this is the designated pair, with no loss; otherwise its loss 1 is charged to the omitted v_(i-1)=1. Distinct i again charge distinct predecessors. Thus loss within F is at most D_2+5Z+Z. The mass outside F is Z. This proves (13). All predecessor indices needed here are in I or have v=0 (v_0=v_1=0).

By (5),(7),(9),(13),

    liminf U/t >= 3/2+alpha-sigma-7z-q-4y
               >= 3/2-6alpha+5q,                             (14)

using 7z+4y<=7(alpha-q) and sigma<=q. This quantity is positive under (3).

## 5. Weighted autocorrelation inequality

For a fixed integer H>=2 define moving sums W_j=sum_(i=j)^(j+H-1)u_i for all integers j, and C_h=sum_i u_i u_(i+h) (h>=0). Then

    sum_j W_j=H U,
    sum_j W_j²=H C_0+2 sum_(h=1)^(H-1)(H-h)C_h.              (15)

The support of W_j lies in the reflected covering intervals enlarged by H-1 positions. Their number is O_theta(1), so by Cauchy-Schwarz, (11), and (2),

    liminf (sum_j W_j²)/(H² t)
        >= (liminf U/t)² (1-theta)/Lambda.                    (16)

This is for fixed H before t->infinity; the bounded number of enlarged positions does not affect the limit.

On the other hand (12) gives, with T_h=sum_i u_i p_(i+h),

    C_h <= 2 sum_i u_i a_(i+h) + T_(h-1)-T_h
        <= 2D_(-h)+T_(h-1)-T_h        (h>=1).                 (17)

Indeed if a_(i+h)=1, then b_(m-i-h)>=1, and u_i<=v_i in the bulk. Crucially this uses the negative-shift bound (8), rather than the much weaker positive-shift bound. The gradient term telescopes under the triangular weights:

    sum_(h=1)^(H-1)(H-h)(T_(h-1)-T_h)
      = (H-1)T_0 - sum_(h=1)^(H-1)T_h <= (H-1)U.

Also C_0<=3U. Substitute in (15), divide by H²t, use (8), and let t->infinity followed by H->infinity. The diagonal and gradient terms vanish as O(1/H) since U<=E=O(t); the geometric part of (8) contributes O(1/H), while the constant q part contributes at most 2q. In combination with (16), and then theta decreasing to zero, we obtain

    (liminf U/t)² <= 2 q Lambda.                              (18)

For q=0 this already contradicts (14). For all q the same inequality applies.

## 6. Scalar contradiction and universal coefficient

By (14),(18), a necessary inequality for (3) is

    (3/2-6alpha+5q)² <= 2q(25/4+7alpha+alpha²-2q),
    0<=q<=alpha.                                               (19)

For 0<=alpha<=2/15, the left side is at least (7/10+5q)² and the right side at most 2q(6481/900-2q). Thus their difference is at least

    29 q² - (3331/450)q + 49/100.

Its discriminant is negative:

    (3331/450)² - 4*29*(49/100) = -414539/202500 < 0.

The quadratic has positive leading coefficient and is strictly positive on all real q. This contradicts (19), proving that no limit e/t in [3/2,49/30] is possible. Together with A4's universal asymptotic bound, a convergent subsequence argument gives limsup t/e<=30/49, uniformly in order. QED.

## Research scope and follow-up

The new mechanism is the support-concentration lemma, disjoint omission budget, local 1-3 pairing from doubling, and one-sided weighted autocorrelation with an exact telescoping gradient. In particular (19) is stronger than the simple rational coefficient quoted above. Optimizing further or retaining additional convolution information could lower the coefficient more; 1/2 is open. The proof is of a structural upper bound for literal passing PLRS, not a feasibility relaxation. Independent review is requested before treating the theorem as verified. No change to the original Conjecture 3.7 solved count.
