# Near-extremal low-degree stability beyond the zero-residual regime

Agent 48, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending.

**Theorem.** Let q>=7 be odd, s=q+1, n=q²+q+1, and G a simple C4-free graph on n vertices with maximum degree at most s. Put k=q s²/2-e(G) and l=|{x:d(x)<s}|. Then

    k>=0 and l>=s-k.

Equivalently, writing R=sum_x(s-d(x)), one has R+2l>=3s. In particular every graph within k edges of the threshold has at least q+1-k low-degree vertices, provided the maximum-degree cap holds. This strengthens the exact-equality result to genuine edge deficits. Sharpness for positive k, degree-cap removal, and external priority remain open. No original verified-count change.

## 1. Unrestricted private-list rigidity

Use notation of [positive-c star theorem](all-order-positive-c-star-agent48.md), exact blob `98fe7c9fe891a0ec77232deeb9510f01d869cbfa`: S the low set, T highs, c=s-l, r_x=s-d(x), R=s+2k; F missing distinct common-neighbor pairs, U_b=N(b) intersect S, t_b=|U_b|, E_b=sum_{x in U_b}(r_x-1), D_b=sum_{x in U_b}d_S(x). It suffices to treat c>=2 and k<c. Indeed the prior positive-c theorem proves k>=0 under the degree cap and excludes c=1 when k=0; if c<=0 then l>=s-k is automatic, and c=1,k>=1 is immediate.

Suppose c>=2 and k<c. If F_TT=0, the plane completion and high-point Gram reconstruction of [Agent 4](equality-frontier-agent4.md) §2 applies whenever l<=s, independently of R: the high rows are s-lines, every pair intersects once; the high-high Gram identity follows from F_TT=0 and high degree s. This yields a symmetric plane polarity whose high rows are loopless, so every absolute point lies in S. The odd-order absolute-point bound gives at least s absolute points, contradicting l<s. The final identification of low edges in Agent 4's proof used R<=s but is unnecessary here. Thus there is at least one missing high pair.

For every bad high b (f_T(b)>0), the commutator forbids good neighbors, and the exact row identity is

    f_T(b)=c+E_b+D_b+sum_{w in N_T(b)}(t_w-1).         (1)

All summands after c are nonnegative, f_T(b)>=c+E_b, while f_T(b)<=t_b+E_b, hence t_b>=c>=2. Private highs (t=1) are nonbad, with low missing lists C_v of size r_x if U_v={x}. They avoid x and N_S(x), with reciprocal membership as before. They satisfy for u high

    sum_{y in C_v} A_yu-F_xu=sum_{w in N_T(v)}F_wu>=0.   (2)

**Stronger rigidity lemma.** For c>=2, these lists are fixed for every private label x, without any restriction on R. If C,C' differ in a>=1 elements on each side, each missing high partner of x lies in the intersection of their high-neighbor unions. At most (r_x-a)q of these partners neighbor a common list member, and at most a² neighbor a pair of different members by C4-freeness. Since f_T(x)>=q r_x-(l-1), this forces

    0>=q a-l+1-a²=(a-1)(q-a)+c-a.

But a<=l-1, since both lists avoid x. Consequently q-a>=c>=2, and the right side is at least (a-1)*2+c-a=a+c-2>0. Contradiction. Thus write C_x for the fixed list. This strengthens the earlier global rigidity lemma, which used an upper bound on the total deficit.

## 2. Positive residuals have bounded local slack

Let P_x be the private highs labeled x, P_0={x:P_x nonempty}, p_x=|P_x|. Define O_x(u)=sum_{y in C_x} A_yu-F_xu and W_x=sum_{u in T}O_x(u). By (2), O_x>=0. In particular, if O_x(u)>0, u cannot neighbor ANY member of P_x: applying (2) to that member would give zero, since all its other high neighbors share the member with u.

For distinct x,z in P_0 the exact symmetric residual is

    L_xz=F_xz-|C_x intersect C_z|-|C_x intersect N_S(z)|
         -|C_z intersect N_S(x)|
        =sum_{w in N_T(v')} O_x(w), v' in P_z.

Thus L_xz is 0 or 1. If it is 1, W_x>=p_z and W_z>=p_x, as distinct members of P_z have disjoint high neighborhoods (otherwise z and another high share two neighbors). These identities are the unrestricted algebra in [review B §4](independent-review-b-agent4.md).

Rather than force L=0, keep the full nonnegative correction

    B_x=p_x-W_x-(c+1-r_x)
       =sum_{w in N_T(x),t_w>=2}(t_w-2)
        +sum_{y in C_x}(r_y-1+d_S(y))
        +sum_{z in N_S(x)}(r_z+d_S(z)-2)>=0.            (3)

For completeness, the low common-neighbor count gives
p_x=c+1-r_x+f_S(x)+sum_{z in N_S(x)}(d_S(z)-2)+sum_{w in N_T(x),t_w>=2}(t_w-2).
The row-sum identity and |C_x|=r_x give W_x=f_S(x)-sum_{y in C_x}(r_y-1+d_S(y))-sum_{z in N_S(x)}r_z. Subtraction is (3). All terms are nonnegative since low neighbors have low degree at least one.

If L_xz=1, then (p_x-W_x)+(p_z-W_z)<=0, hence

    B_x+B_z<=r_x+r_z-2c-2<=R-l-2c=2k-c.              (4)

The second inequality follows because the other l-2 lows have deficit at least one. Our hypothesis k<c gives 2k-c<=c-2. Therefore every multi-high neighbor of a private label participating in a positive residual has t<=B_x+2<=c. This holds even if L is nonzero; if 2k-c<0, (4) simply precludes any positive residual.

## 3. No missing pair can have two nonspecial endpoints

A bad high is special if it has no private high neighbor, and nonspecial otherwise (good neighbors are already forbidden). For each bad b let A_b be the set of labels of its private high neighbors. Distinct private high neighbors have distinct labels, so |A_b| counts these neighbors exactly.

First, if a bad b has t_b=c, (1) and f_b=c+E_b force f_S(b)=0,D_b=0 and every high neighbor private. There are s-c=l such neighbors with distinct labels, so A_b=S. For every high d missing b, (2) then gives O_x(d)>0 for every x in S. The prohibition following (2) implies d has no private high neighbor, i.e. d is special. Thus a missing pair with both endpoints nonspecial must have t_b,t_d>=c+1.

Suppose b,d is such a pair. For every x in A_b, (2) gives O_x(d)>=1. Consequently A_b and A_d are disjoint, by the prohibition of a private neighbor where O>0. For every x in A_b,z in A_d, choose a private neighbor v' of d labeled z. Then d in N_T(v') and the residual identity gives L_xz>=O_x(d)>=1, so L_xz=1. Both sets are nonempty; therefore every label in A_b union A_d participates in a positive residual. By (4), no such label can neighbor either b or d, since t_b,t_d>=c+1.

Write a_b=|A_b|, a_d=|A_d|. Since their U sets are disjoint (a missing pair) and avoid all a_b+a_d labels just found,

    t_b+t_d<=l-a_b-a_d=s-c-a_b-a_d.                   (5)

On the other hand, counting low common neighbors as in (1), each bad b has a_b private high neighbors of t=1, and all its other high neighbors have t>=2. Thus

    l-f_S(b)>=2(s-t_b)-a_b+D_b,
    2t_b>=s+c-a_b+f_S(b)+D_b.

Sum for b,d to obtain 2(t_b+t_d)>=2s+2c-a_b-a_d. This contradicts twice (5), since the lower bound exceeds the upper by 4c+a_b+a_d>0. No missing pair can have both endpoints nonspecial. This argument replaces the vanishing-residual commutator step in the exact edge case.

## 4. Star contradiction and the stability inequality

Each special u satisfies t_u>=ceil((s+c)/2), since all high neighbors have t>=2. Two specials cannot miss each other: their disjoint U sets would have total size >=s+c>l. Nor can two distinct specials both miss a nonspecial, since the special U sets intersect in at most one label, making their union at least s+c-1>l. Hence the nontrivial components of the missing-high graph are stars centered at specials. Any leaf has f_T=1, contradicting (1), which gives f_T>=c>=2.

Thus c>=2 and k<c are impossible; as discussed in §1, all other cases give k>=c whenever c>0. This proves l>=s-k. The proof uses no enumeration, no assumption that the low-induced graph is independent, and no bound on q beyond the previously proved positive-c theorem for the c=1,k=0 case. In the new c>=2 argument, q odd and the degree cap are essential hypotheses. The equality profile k=0 recovers the prior uniform positive-c result and hence the separate c=0 polarity candidate. For k>0 we do not characterize all extremizers of this inequality; high degrees above s are unresolved.

Independent review should check the unrestricted list-rigidity step, the exact correction B_x, and the positive-residual exclusion of nonspecial missing pairs. The theorem is a structural near-extremal result, not a new complete original problem claim.
