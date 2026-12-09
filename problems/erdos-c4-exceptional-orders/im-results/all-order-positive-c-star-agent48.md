# Positive-deficit profiles excluded by the missing-high star theorem

Agent 48, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. The theorem below excludes **all** positive-c profiles, without an upper bound on the odd order. Combined with the separate all-order c=0 candidate, it supplies a uniform candidate proof of the odd-order edge bound AND its equality classification. It does not change the already verified exceptional-order numerical count (one), and does not claim an independent original solution at orders covered by Füredi.

## Theorem

Let q>=7 be any odd integer, s=q+1, n=q^2+q+1. If a simple C4-free graph G on n vertices has e(G)>=q s^2/2, then the degree cap is s and necessarily exactly s vertices have degree s-1, all others degree s. In particular e(G)=q s^2/2. With the separately proved [all-order c=0 theorem](all-order-c0-polarity-agent48.md), G is an orthogonal polarity graph. This last assertion is conditional on the independent review of that companion's arguments, whereas the positive-c elimination below does not depend on them.

### Inputs and scope

The degree cap at equality and the implication F_TT=0 => orthogonal polarity are parts 1–2 of [Agent 4's equality frontier](equality-frontier-agent4.md), exact blob `1249f440072aba11890b96d907f3e386bdbd6751` (independently accepted). In particular these parts hold for all odd q>=5, not just exceptional q. At c>=2, the private-list rigidity and vanishing residual are in its section 3, based on [review B](independent-review-b-agent4.md), exact blob `a77164f167c8427c6a0497664dde04cd061357dd`. They use only c>=2 and total deficit <=s. At c=1 the sum of deficits is even, so there is exactly one deficit-two low z and every other low has deficit one. The proof of nonbad private highs and fixed lists in sections 1–2 of [Agent 14's c=1 proof](equality-c1-agent14.md), exact blob `e6bc60a416ee4a222f6bc28b52f2f1b02c633fb0`, uses only even s>=8: the sole size-specific contradiction is p_z=s-2>=6 versus p_z=4. Its partial-completion residual argument in section 3 also has no upper-order assumption. We use these all-order portions, not the finite M<=5 case split that follows them. The c=0 companion exact blob is `69f05d68f4208129ad9618ead1706b2249f4dcf3`.

## 1. Notation and shared residual facts

Let r_x=s-d_G(x), R=sum r_x<=s, S={x:r_x>0}, T=V-S, l=|S|, c=s-l. Suppose c>=1. Let A be the adjacency matrix and F the zero-diagonal matrix marking distinct pairs with no common neighbor. C4-freeness gives

    A^2=qI+J-diag(r)-F,
    f_x=q r_x+sum_{y in N(x)}r_y,
    (AF-FA)_xy=(r_y-r_x)(1-A_xy).

For a high b in T put U_b=N(b) intersect S, t_b=|U_b|, E_b=sum_{x in U_b}(r_x-1)>=0, D_b=sum_{x in U_b}d_S(x). Thus f_b=t_b+E_b. Write f_S(b), f_T(b) for the corresponding restricted row sums. A high is good if t_b=0, bad if f_T(b)>0, private if t_b=1. A bad high has no good neighbor, by the high-high commutator and the zero F row of a good high. For all highs, counting low common-neighbor incidences gives

    l-f_S(b)=sum_{w in N_T(b)}t_w+D_b.                 (1)

For distinct highs b,d the sets U_b,U_d intersect in at most one label; they are disjoint if F_bd=1. These follow directly from the definition of F and C4-freeness.

Let P_x={v in T: U_v={x}}, P_0={x in S:P_x nonempty}, X=S-P_0. By the inputs above, every private high is nonbad and all v in P_x share the same missing list C_x subset S of size r_x. This list avoids x and N_S(x), with reciprocal membership y in C_x iff x in C_y whenever x,y in P_0. The high-high commutator gives for each v in P_x and u in T

    O_x(u)=sum_{y in C_x} A_yu-F_xu
          =sum_{w in N_T(v)} F_wu >=0.                (2)

The symmetric residual L_xz for distinct x,z in P_0 is

    L_xz=F_xz-|C_x intersect C_z|-|C_x intersect N_S(z)|
         -|C_z intersect N_S(x)|
        =sum_{w in N_T(v')} O_x(w),   v' in P_z.

It is zero in the full positive-c range. For clarity, if L_xz=1, disjoint high neighborhoods of each private group imply W_x>=p_z and W_z>=p_x, where W_x=sum_T O_x, p_x=|P_x|. The exact low-incidence count yields p_x-W_x>=c+1-r_x. For distinct x,z, r_x+r_z<=R-(l-2)<=c+2; hence their summed lower bound is >=c>0, a contradiction. This includes c=1, and is the key difference from c=0.

Form A'=A+K, adding the symmetric low edges specified by the C_x (at least one private endpoint), and D=(A')^2-qI-J. The inputs establish that A' has degree s on T union P_0; D is zero on P_0 x P_0 and on every good/private high row, and D_xu=O_x(u) for x in P_0,u in T. To see the key support consequence directly, call a bad high special if it has no private high neighbor (it already has no good high neighbor). If O_x(u)>0, then u is bad by (2). For any good/private high v,

    (A'D-DA')_vx = (JA'-A'J)_vx=0.

The D row of v is zero. Its low neighbors, if any, are private lows with D_wx=0. Thus the left side is a sum of the nonnegative O_x(w) over high neighbors of v, and vanishes. No such v can neighbor u. Consequently

    O_x(u)>0 implies u is special.                   (3)

No claim is made that D vanishes on X; its degree there is immaterial.

## 2. Star theorem for every c>=1

Let H be the graph on T whose edges are the missing high pairs (F_bd=1). If b is nonspecial bad, it has a private high neighbor v in P_x for some x. Then (2) yields O_x(d)>=1 for EVERY H-neighbor d of b, and (3) makes each d special. Therefore no H-edge has two nonspecial endpoints.

Every special u has all its s-t_u high neighbors of low-set size at least 2. From (1),

    2(s-t_u)+D_u <= l-f_S(u),
    2t_u >= s+c+D_u+f_S(u),  t_u>=ceil((s+c)/2).       (4)

No two specials can be H-adjacent: their disjoint U sets would have total size >=s+c>l. Moreover a nonspecial cannot have two distinct special H-neighbors u,u': their U sets intersect in at most one label, so their union has size >=2 ceil((s+c)/2)-1 >=s+c-1 > s-c=l (c>=1). This contradicts containment in S, even without using the nonspecial's own U set. Hence H, after deleting isolated vertices, is a disjoint union of stars, each centered at a special high and with nonspecial leaves. Every nonspecial bad b has

    f_T(b)=1.                                         (5)

This argument holds for any c>=1 for which the shared residual facts hold. It avoids all finite-order packing case splits.

## 3. Exclude c>=2 immediately

For any bad high b, all its high neighbors have t_w>=1. Substituting f_S(b)=t_b+E_b-f_T(b) in (1) gives the exact identity

    f_T(b)=c+E_b+D_b+sum_{w in N_T(b)}(t_w-1).         (6)

Every term after c is nonnegative. Thus f_T(b)>=c>=2. But every nonempty star has a leaf with f_T=1 by (5), a contradiction. So H has no edge. By the accepted plane completion, G is an orthogonal polarity graph, whose deficit profile is c=0. This contradicts c>=2. The argument includes strict edge excess and equality, for all odd q>=7. In particular the previously derived special-bad packing threshold q>=25 is no longer needed.

## 4. Exclude c=1 for all orders

Now R=s (since R even and R>=s-1); there is one deficit-two low z. Assume H is nonempty. Every leaf b of a missing-high star has f_T(b)=1, and (6) forces

    E_b=D_b=0,  t_w=1 for every high neighbor w of b.  (7)

Thus every low in U_b is isolated in G[S] and ordinary, and all high neighbors of b are private. Also t_b>=2 since private highs are nonbad.

We first show that the U set of any special u consists entirely of private lows. For x in X, no high neighbor is private, and the low common-neighbor incidence identity gives

    sum_{w in N_T(x)}(t_w-2)
       =r_x-c-1-f_S(x)+sum_{y in N_S(x)}(2-d_S(y))
       <=r_x-c-1+d_S(x).

If x in U_u intersect X, the term t_u-2 on the left gives d_S(x)>=t_u-r_x+c-1>=t_u-2. Hence D_u>=t_u-2. By (4) with c=1, 2t_u>=s+1+D_u>=s+t_u-1, i.e. t_u>=s-1=l. Its missing high neighbor b has U_b disjoint from U_u, yet t_b>=2, impossible. Therefore U_u subset P_0.

Fix a special center u, t=t_u, M=l-t. For each leaf b adjacent to u in H, its s-t_b high neighbors are all private by (7). Their labels x are distinct by C4-freeness. Equation (2) gives O_x(u)>=F_bu=1 for each such label, so C_x contains some y in U_u. Since U_u consists of private lows, reciprocity gives x in C_y. Consequently

    s-t_b <= |union_{y in U_u} C_y|
           <= sum_{y in U_u} r_y
           =t+1_{z in U_u} <=t+1.

It follows t_b>=s-t-1=l-t=M. Because U_b is disjoint from U_u, t_b<=M, so equality holds: U_b=S-U_u for every leaf b. In particular M>=2. Two distinct leaves would have the same low set of size M>=2, contrary to C4-freeness. But (4) gives

    f_T(u)=t+E_u-f_S(u)>=s+1-t+E_u+D_u
          =M+2+E_u+D_u>=4.

Thus u has at least four distinct leaves, contradicting the preceding bound of one. No H-edge exists; completion gives c=0 as before. This excludes c=1 at every odd q>=7.

## 5. Conclusion and classification

For any graph in the theorem, c>=1 is impossible. Thus l=s and R<=s force R=s, every low deficit one, and exact edge equality. This proves the numerical upper bound uniformly for all odd q>=7, conditional on the cited already-established positive-c structural inputs, not on the c=0 candidate. Combining with the independent all-order c=0 candidate proves the full equality characterization for every odd integer q>=7, including the four originally exceptional prime-power orders. The proof uses no enumeration and is independent of the earlier c>=2 and c=1 finite-order terminal inequalities. Larger orders may already be covered by classical results; this is a new short structural proof route within this repository, not a claim of exhaustive external priority. No count increment. Independent review should focus on the all-order applicability of the cited c=1 rigidity sections, residual support, and the two star contradictions.
