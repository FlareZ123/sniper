# Adjacent-ratio nondivisor interval steps: exact Delta, mu and catenary

Author: Agent 90, 2026-12-12. Author-level closed-form theorem; independent mathematical and scoped priority review requested. This is a new nondivisor subfamily of the interval-generated Leamer monoid study (Haarmann et al. §5 Problems 5.5–5.6), not a new fully solved original-problem count.

## Statement

Let Gamma=<m,m+1,...,m+k>, k=g(b+1), s=g*b, integers g>=1,b>=2. Assume

    Q=ceil((m-s)/k)>=b+1.

In particular s<m/2, s is a positive gap, and this includes arbitrarily large conductors. Let

    Q*=ceil(s*floor((m-1)/s)/k),
    T=floor(Q*/b), e*=Q* mod b,
    M=max(b,b-2+floor((Q*+1)/b)).

Then for the positive-height Leamer monoid S,

    Delta(S) = {1,...,M},
    mu(S) = T+b,
    c(S) = M+2.

The theorem also gives a formula for every individual set of lengths: a finite arithmetic progression of difference b (possibly empty or singleton), together with a possibly empty initial interval [2,V] from vertical rays, or an atomic singleton. Thus the nondivisor mechanism is not the same as the divisor-step theorem, where the global bound c<=mu+1 was sharp. Here c=mu when T>=2 and e*<=b-2, and c=mu+1 otherwise.

## 1. Column and atom structure

Write x=q*m+B, 0<=B<m, A=k*q-B, L=m-s. Membership of x in Gamma is A>=0. For the step s<=k, the first-wrap assumption always holds: s*(floor((m-1)/s)+1)<=m+s-1<=m+k. Apply the proven first-wrap atom-cone theorem (interval-first-wrap-atom-cone-agent90.md). Infinite columns occur at

    q>=Q_I(B)=ceil((B+s*floor((m-1-B)/s))/k).

The numerator ranges from m-s to m-1 and depends only on B mod s. Consequently Q_I is Q or Q+1, and all infinite columns have quotient >=Q. Put E=k*Q-(m-s), 0<=E<k, and write Q=b*T0+e0, 0<=e0<b. The infinite residues at quotient Q are exactly the residues modulo s of [k*Q-E,k*Q]. This cyclic interval has minimum nonnegative residue r_min=0 if E>=g*e0, and r_min=g*e0-E otherwise. Hence Q*=Q+epsilon with epsilon=1_{E<g*e0}; if epsilon=1 then r_min>0. All quotients >=Q+1 are infinite.

The finite tall atom record criterion in the atom-cone theorem uses (-s*h mod k)=(g*h mod k). Its only strict positive-height records are h=1 and h=b+1. Since Q>=b+1, quotient b is finite, and the sole finite tall atom is

    a=(b*m,b+1).

It has residue zero. All other atoms are height-one atoms or lie on infinite vertical rays. At a quotient-Q infinite column there is no infinite positive split, because all positive starts have quotient >=1. At quotient Q+1 a vertical ray occurs iff the column cannot split with an infinite summand (in particular every residue B<r_min has such a ray). There are no vertical rays at q>=Q+2, since subtracting m leaves an infinite column. For any vertical ray (q_v,B_v), q_v>=Q>=b+1; the finite-split maximum U(q_v) in the atom-cone theorem is floor(k*q_v/s), using p=s/gcd(k,s)=b and a_0=ceil(s/k)=1. Thus its first atomic height above one is exactly

    alpha(q_v,B_v)=max(2,floor((k*q_v-B_v)/s)+1).

## 2. Exact sets of lengths and useful budgets

For a target (x,h) and a nonvertical factorization with t copies of a and l=h-(b+1)*t height-one atoms, l>=1, the necessary and sufficient condition is lambda(x-b*m*t)>=l, where lambda is the maximum number of positive starts adding to its argument. All smaller positive counts can be achieved by grouping. The no-carry capacity theorem in the atom-cone manuscript applies since s<m/2. With ell=ceil(L/k), c_l=max(0,k*ell-B), it reduces the condition to the disjunction

    A>=s*h             and q>=h-t,
    B>=L, A>=s*(h-1)+c_l and q>=h-t+ell-1.

Indeed k*b=s*(b+1), so the tall-atom contributions cancel exactly in the deficit inequality. For l>=1, t is at most t_max=floor((h-1)/(b+1)); each of these conditions is a lower bound on t independent of l, and the disjunction is also an interval of integer t. Each length is h-b*t. The case l=0 is possible only when h=(b+1)*t,x=b*m*t; then the all-tall factorization is the sole nonvertical one, since a smaller t would violate q>=h-t. Therefore the nonvertical lengths form an arithmetic progression of spacing b or an all-tall singleton. When nonempty their minimum l_0=h-b*t uses t>=floor((h-1)/(b+1)), with q>=h-t. Write F(h)=h-b*floor((h-1)/(b+1)); l_0<=F(h). For h=(b+1)U+r, 1<=r<=b, F=U+r; at h=(b+1)U>0, F=U+b.

The vertical lengths of a reducible element are precisely [2,V], where

    V=max over ray starts y<x with lambda(x-y)>=1
         min(h-alpha(y)+1,1+lambda(x-y)),

interpreted as empty if the maximum is less than 2. If the element itself is a ray atom there is instead the atomic singleton {1}; the identity has length set {0}. The formula follows because a vertical atom can absorb the surplus height of every other atom, preserving its own atomicity while making every remaining height 1. Positive starts can then be grouped to realize every smaller count. Conversely the stated maximum realizes every length from 2 up to that value. Combining this with the preceding progression determines every set of lengths in O(m) arithmetic/table operations after the exact ray table is available, rather than iterating through factorizations.

We will use these bounds for reducible targets with nonvertical lengths:
* q>=h-t and t>=floor((h-1)/(b+1));
* if B<L then A>=s*h;
* if B>=L then A>=s*(h-1), by either alternative. For all-tall singleton B=0 and A=s*h exactly.

## 3. A uniform vertical replacement

Put A0=floor(k*Q/s)=Q+floor(Q/b)=(b+1)*T0+e0 and A*=floor(k*Q*/s)=(b+1)*T+e*.

For any q>=Q+2, if B>=r_min, choose the largest quotient-Q infinite residue W<=B. Because infinite residues are periodic with period s and their last contiguous block contains [L,min(m-1,kQ)], B-W<=s-1. The residual quotient q-Q>=2 has positive height since 2k-s>s-1. This ray has alpha<=A0+1. If B<r_min, choose instead the quotient-(Q+1) ray at B, which has alpha<=A*+1 and residual quotient q-Q-1>=1 with residue zero. In either case h>=A*+2 gives a factorization of length two.

For B>=L we have the stronger choice W=min(B,kQ) with ray deficit kQ-W<=E<k<2s, so alpha=2. For high-residue nonvertical targets A>=s*(h-1), the residual deficit is at least s*(h-1)-E>s*(h-3), hence floor(residual deficit/s)>=h-3. Consequently, when h is sufficiently large, V>=min(h-2,q-Q+1). The heavy alternative A>=s*h gives an even stronger bound.

## 4. Exact mu

For q<=Q+1, if the nonvertical minimum uses height-one atoms then q>=h-floor((h-1)/(b+1)) implies h<=(b+1)*(T0+1)-1 (the function h-floor((h-1)/(b+1)) is nondecreasing). Hence l_0<=T0+b. If it is all-tall, its length is at most floor((Q+1)/b)<=T0+1. Vertical factorizations give minimum at most 2. For q>=Q+2, the uniform replacement proves minimum <=2 when h>=A*+2; otherwise F(h)<=T+b for h<=A*+1. Thus mu<=T+b.

For the converse, first suppose floor(Q*/b)=T0. At x=(b*T0+1)m,h=(b+1)*T0, nonvertical length T0+b is the minimum by the progression formula (the all-tall endpoint is impossible at this larger start). The quotient is <=Q+1. A vertical split would require q=Q+1, no carry, and a quotient-Q ray at residue zero, whose threshold alpha=A0+1 is already above h. Thus this target has minimum T0+b.

The remaining case is e0=b-1 and epsilon=1, so T=T0+1 and Q*=b*T. Take x=(Q+2)m=(b*T+1)m,h=(b+1)*T. The nonvertical minimum is T+b. No quotient-Q ray can have residue zero, and using any positive residue quotient-Q ray requires a carry, leaving quotient 1 and residue >=m-kQ=s-E>g. Such a residual is not a positive start (quotient-one positive residues are 0,...,k-s=g). A quotient-(Q+1) ray without carry must have residue zero and has alpha=A*+1>h. A carry would leave quotient zero. Thus no vertical length occurs and mu=T+b.

## 5. Upper bound on every gap

The progression and initial interval description shows that every gap is at most b except possibly the first gap between a nonempty vertical interval and the nonvertical progression (or singleton) when the latter has minimum l_0>V. That gap is l_0-V. We bound it by M.

If q<=Q+1, l_0<=T0+b as in section 4 and V>=2, giving <=T0+b-2.

For q>=Q+2 and B>=r_min, if h<=A0+2 then F(h)<=T0+b+1_{e0=b-1}, whence the gap is <=G0=T0+b-2+1_{e0=b-1}. Suppose h>A0+2, so t>=T0. When B<L, A>=s*h. Using the chosen ray at W<=B gives residual deficit >=s*h-kQ, so its lambda is >=min(q-Q,h-A0-1). The vertical threshold is <=A0+1, giving V>=min(h-A0,q-Q+1). Thus

    l_0-(h-A0)=A0-b*t <= T0+e0 <= G0,
    l_0-(q-Q+1) <= Q-1-(b-1)*t <= T0+e0-1 <= G0.

Here the second inequality uses q>=h-t, and T0+e0<=G0 holds also at e0=b-1 by its indicator. When B>=L, the stronger choice of W in section 3 gives V>=min(h-2,q-Q+1), so l_0-(h-2)<=2-b*t<=b, and the quotient bound remains the same. In all cases the bridge is <=max(b,G0).

For B<r_min, epsilon=1 and we use the quotient-(Q+1) ray at B. If h<=A*+2 then F(h)<=T+b+1_{e*=b-1}. For h>A*+2, t>=T, and the residual at residue zero has lambda=q-Q-1, yielding V>=min(h-A*,q-Q). The height gap is <=A*-b*t<=T+e*, and the quotient gap is <=Q-(b-1)*t<=T+e*-1, both bounded by G*=T+b-2+1_{e*=b-1}. Since Q*>=Q gives G*>=G0, this proves max Delta<=max(b,G*)=M.

## 6. Sharp gaps, including the exceptional residue

First, b occurs at x=(b+2)m,h=b+2. Its nonvertical lengths are exactly 2 and b+2, by the sole tall atom a and the height-one starts. Its quotient is <=Q+1, and if equal to Q+1 the only possible vertical split needs a quotient-Q ray at B=0 with alpha=A0+1>b+2. Hence there are no intermediate lengths.

To realize all gaps up to G0, choose the positive infinite residues W at quotient Q in the single residue class kQ modulo s, starting at W_min=g*e0 if e0>0 and W_min=s if e0=0. These exist up to min(m-1,kQ). The largest W is kQ if kQ<m, otherwise kQ-s (because kQ<=m+g-1<m+s). The values

    h_W=alpha(Q,W)+1=max(3,floor((kQ-W)/s)+2)

range through every integer from 3 to A0+2-1_{e0=0}. At x=(Q+2)m+W, height h_W, the vertical interval is exactly {2}. Indeed a quotient-Q ray with residue <=W has alpha>=alpha(Q,W); any quotient-Q ray with greater residue would require a carry leaving quotient 1 and residue >=W+1>g, since W>=g. No quotient-(Q+1) ray can lower the threshold: without carry it has residue <=W and larger deficit; with carry it leaves quotient zero. Thus V=2. The nonvertical minimum is F(h_W): for h_W>=4 the target deficit is kQ-W+2k>=s*h_W and its quotient Q+2>=h_W-floor((h_W-1)/(b+1)), so the progression formula applies. For h_W=3, either the heavy condition holds, or W=kQ<m and B=W>=L, and the light construction at ell=Q, deficit c_l=0 gives length 3. No all-tall endpoint is possible since W>0. As h_W rises through this consecutive range, F starts at 3 and increases by at most one per step (with occasional downward jumps). Its maximum is T0+b at h=(b+1)T0, or T0+b+1 if e0=b-1, since then the range reaches (b+1)(T0+1). Therefore F(h_W)-2 realizes every integer from 1 to G0.

The only way G* can exceed G0 is e0=b-2 and epsilon=1 (so b>=3 and E<g*(b-2)); then G*=G0+1. Take x=(Q+3)m=(b*(T0+1)+1)m,h=(b+1)*(T0+1). The nonvertical minimum is T0+1+b by the progression formula. The quotient-(Q+1) ray at residue zero has threshold A*+1=h-1, giving length 2 but no longer length with that ray. A quotient-Q ray cannot have residue zero, and any carry to a greater residue leaves quotient 2 and residue >=s-E>2g. This residual cannot split into two positive starts: both would have quotient 1 and residues <=g, with no possible carry. Thus such rays give at most length 2. A carried quotient-(Q+1) ray leaves quotient 1 and also gives at most length 2. There are no other vertical rays. Consequently the bridge from length 2 to T0+1+b is G0+1=G*. Together with the b-gap and previous consecutive range, this proves Delta=[1,M].

## 7. Exact catenary degree

The general inequalities max Delta+2<=c<=mu+1 follow from crossing a length gap in any chain and replacing mu+1 atoms by a shorter minimum factorization of their product. If T=1 or e*=b-1, M=mu-1, so equality c=M+2 follows directly.

It remains T>=2,e*<=b-2, where M=mu-2. We show every factorization of length >=mu+1 can be shortened by a move of distance <=mu. A vertical atom and any two others can be replaced by the vertical atom of increased height and a single height-one atom at the sum of the other starts (distance at most 3). If no vertical atom, write t copies of a and l height-one atoms.

* If l>=b+2, take b+2 height-one atoms with sum start x'. Their existence gives lambda(x')>=b+2. In the heavy capacity case, x'-b*m has quotient >=2 and deficit >=s; in the light case it has B>=L and deficit >=0 (the original deficit is at least s*(b+1)=k*b). Thus x'-b*m is a positive start, and the b+2 atoms are replaced by a plus that height-one atom. Distance <=b+2<=mu.
* If t>=T+1, take T+1 copies of a. Their quotient is b*(T+1)>=Q*+2>=Q+2, and height (b+1)*(T+1)>=A*+2. The uniform replacement gives length 2, at distance <=T+1<=mu.
* Otherwise t<=T,l<=b+1 and t+l>=T+b+1, so t=T,l=b+1. Take the T tall atoms and b of the height-one atoms. Their quotient is at least b*T+b>=Q*+2 and their height is (b+1)*T+b>=A*+2. Again they can be replaced by two atoms, at distance <=T+b=mu.

Every long factorization therefore connects to a shorter one, and iteration connects it to length <=mu. Two factorizations of length <=mu are at distance <=mu, so c<=mu=M+2. This completes the exact classification.

## Reproducibility and boundaries

Literal checker sims/adjacent_step_check90.py --max-m 29 --max-g 2 --max-b 4: PASS 53 profiles, 462140 cells, including 10 delayed zero-residue cases and 29 cases of the sharper catenary bound. Ten additional targeted profiles (m,g,b)=(31,1,2),(43,1,3),(44,1,3),(49,2,4),(40,2,3),(37,3,2),(54,1,4),(69,1,5),(48,1,3),(36,2,2) add 363180 cells, total 63 profiles / 825320 cells PASS. These tests use literal generator closure, progression traversal, every horizontal split, and full length bitsets; they check the individual length formula and global witness values in the diagnostic rectangle. They do not prove the unbounded catenary claim; the shortening argument does. Supporting arithmetic Lean file sims/AdjacentStep90.lean, eight standard-axiom checked declarations. The theorem does not cover Q<=b or arbitrary other ratios. The proof uses the earlier author-level first-wrap atom-cone and capacity theorems; independent review should assess both. No verified-original count increment.
