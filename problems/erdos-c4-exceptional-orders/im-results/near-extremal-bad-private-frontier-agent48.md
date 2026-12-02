# Near-extremal odd-order bad-private frontier: bounded nonprivate labels and many bad-private labels

Agent 48, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. The new argument combines the earlier linear missing-cover obstruction with fixed-list residual counts, including the negative-c regime. No graph enumeration and no additional original problem count.

## Statements

Let q>=7 be odd, s=q+1, n=q²+q+1, m=q s²/2, and G be a simple C4-free graph on n vertices with e(G)=m-k, k>=1. Assume s>=max(20k+14,2k²+k), so the prior degree-cap and low-count candidates give Delta<=s and s-k<=l<=s+2k. Let S be the l vertices of degree below s, T the full-degree vertices, c=s-l, r_x=s-d(x), E=sum_{x in S}(r_x-1)=c+2k<=3k. For high b let U_b=N(b) intersect S, t_b=|U_b|, and H be the missing-common-neighbor graph on T. A high is **bad** if incident to an H-edge. For low x put P_x={v in T: U_v={x}}, p_x=|P_x|; X={x in S:p_x=0}, h=|X|. Call a label bad-private when some member of P_x is bad.

**Theorem A.** If s>=40k+32 and H is nonempty then h<=20k+15. If a bad private high exists, the stronger h<=4k+2 holds without the additional 40k+32 condition.

**Theorem B.** If s>=10000(k+1)² and H is nonempty, more than s/[200(k+1)] distinct low labels are bad-private, and h<=4k+2. In particular every near-extremal graph in this range with no bad private highs is obtained by deleting exactly k edges from an orthogonal polarity graph. Any counterexample to that embedding has a linear-in-q number (for fixed k) of bad-private labels. The constants are convenient sufficient bounds, not asserted sharp.

Inputs are the [linear cover and embedding criterion](near-extremal-cover-embedding-agent48.md), exact blob `2e7c6eedd007bd9581dc9d121cb1c939ad3e7a37`, the [low-count theorem](near-extremal-low-deficit-agent48.md), blob `d01ce9c4b47aa35e061c350d94a327186af90e08`, and [degree cap](near-extremal-degree-cap-agent48.md), blob `b39ba9c7f2d6985f0cf67f9093b6a996cd9949c5`. The embedding equivalence when H empty uses classical Dow completion as specified in the first input. The new combinatorial exclusion arguments below only use the cover obstruction, not external completion.

## 1. Local counts and bad high size

Write F for the symmetric zero-diagonal matrix of missing common neighbors, f_S(b) and f_T(b) for the corresponding restricted row sums; A is adjacency. From C4-freeness,

    A²=qI+J-diag(r)-F,
    f_x=q r_x+sum_{y in N(x)}r_y,
    (AF-FA)_xy=(r_y-r_x)(1-A_xy).

For a bad high b, every high neighbor has t>=1: a high with t=0 has zero F row, so adjacency to b would contradict the high-high commutation identity at a missing partner of b. High-neighbor U sets of b are pairwise disjoint. There can be at most l-h of these sets containing a private label, and at most floor(h/2) other nonempty sets (those lying in X have size >=2). Thus

    t_b>=c+ceil(h/2).                                    (1)

A bad private high has t_b=1, so h<=2(1-c)<=4k+2.

Let a_b count the private high neighbors of bad b; they have distinct labels. With D_b=sum_{x in U_b}d_S(x), counting low common neighbors gives

    l-f_S(b)=sum_{w in N_T(b)}t_w+D_b,
    2t_b>=s+c-a_b+f_S(b)+D_b >= s+c-a_b.                (2)

Also f_T(b)<=t_b+E, and U_b,U_d are disjoint whenever b,d are a missing pair. For any two different highs their U sets intersect in at most one label. In particular for any threshold t0>=2, the number of highs of t>=t0 is <= l(l-1)/[t0(t0-1)].

## 2. Private-list identities allowing exceptional labels

A nonbad private high v in P_x has its entire missing list C_v in S of size r_x. It avoids x: the untriangular edges incident to the even-degree v are even in number, and x is the only low neighbor, hence the only possible untriangular edge (all other high pairs have a common neighbor). It also avoids N_S(x), by the common neighbor x. The high-high commutator gives for all high b

    O_v(b)=sum_{y in C_v}A_yb-F_xb
          =sum_{w in N_T(v)}F_wb >=0.                   (3)

If two nonbad private highs v in P_x and u in P_z have different labels, then z in C_v iff x in C_u by the same commutator.

Call a label **regular-private** if P_x is nonempty, all its members are nonbad, and their lists coincide as C_x. Write Q for the set of regular-private labels and B for the number of private labels not in Q. For x in Q let O_x be the common row (3), W_x=sum_T O_x. If O_x(b)>0, every v in P_x supplies a high neighbor missing b. The high neighborhoods of members of P_x are mutually disjoint, since they already share low x. Therefore

    p_x <= f_T(b) whenever O_x(b)>0.                    (4)

Such b cannot neighbor any member of P_x: if b neighbors v in P_x, the sum on the right of (3) vanishes (every w!=b shares v with b, and F_bb=0).

For distinct x,z in Q the reciprocal residual identity holds:

    L_xz=F_xz-|C_x intersect C_z|-|C_x intersect N_S(z)|
         -|C_z intersect N_S(x)|
        =sum_{b in N_T(u)} O_x(b)  for any u in P_z.    (5)

For completeness, in summing the adjacency terms of (3) over N_T(u), each y in C_x has one common neighbor with u except if y in C_z, and the low neighbor z of u must be subtracted. The F term is r_x+|C_z intersect N_S(x)|-F_zx by the low-high commutator at u,x. This gives (5), which is symmetric and 0 or 1. If L_xz=1, (5) with the mutually disjoint high neighborhoods of P_z gives W_x>=p_z, and reciprocally W_z>=p_x. The exact correction identity is

    p_x-W_x=c+1-r_x+B_x,
    B_x=sum_{w in N_T(x), t_w>=2}(t_w-2)
       +sum_{y in C_x}(r_y-1+d_S(y))
       +sum_{z in N_S(x)}(r_z+d_S(z)-2) >=0.            (6)

Indeed count other lows sharing a neighbor with x to obtain
p_x=c+1-r_x+f_S(x)+sum_{z in N_S(x)}(d_S(z)-2)+sum_{w multi}(t_w-2);
summing (3) gives
W_x=f_S(x)-sum_{y in C_x}(r_y-1+d_S(y))-sum_{z in N_S(x)}r_z.
No assumption is made that c>=0 or that all private labels are regular. When L_xz=1, the crossed inequalities and r_x+r_z<=R-(l-2)=c+2k+2, where R=sum r=s+2k, give

    B_x+B_z <= 2k-c <=4k.                              (7)

In particular neither such label can neighbor a high of t>4k+2. Also W_x<=p_x-c-1+r_x<=p_x+5k for all x in Q.

For a bad b, let A_b^Q be the set of regular-private labels of its private high neighbors, and a_b^Q its cardinality. Then a_b-a_b^Q<=B. If b,d are a missing pair and both A_b^Q,A_d^Q are nonempty, (3) gives O_x(d)>0 for each x in A_b^Q and reciprocally. Thus those sets are disjoint (by the prohibition after (4)), and every cross pair has L_xz=1 by (5) evaluated at a member of P_z adjacent d. If t_b,t_d>4k+2, (7) says U_b and U_d avoid all labels in their union, so with r'=a_b^Q+a_d^Q,

    t_b+t_d<=l-r',
    2(t_b+t_d)>=2(s+c)-(a_b+a_d)>=2(s+c)-r'-2B,
    r'<=2B-4c<=2B+8k.                                 (8)

This is the key cross-residual packing even in the positive-edge-deficit regime.

## 3. Large nonprivate set forces a bounded cover

Assume s>=40k+32, h>=20k+16. By (1), every bad high has t>=a=c+ceil(h/2)>=8k+8; hence all private highs nonbad. We show all their lists are fixed. Suppose v,w in P_x have different low lists C,C'. Pick y in C-C', z in C'-C. A high b in N_T(y) with F_xb=1 must neighbor some member of C', by (3) for w. There are at most r_x such b by pair uniqueness, since y not in C'. Every other high neighbor b of y gives O_v(b)>0 and is therefore bad. Every bad high neighbor of y uses at least a-1 other low labels, disjoint across these neighbors. Thus

    d_T(y)<=r_x+(l-1)/(a-1),
    d_S(y)>=s-r_y-r_x-(l-1)/(a-1),

and likewise for z. Here r_y,r_x<=E+1<=3k+1, l<=s+2k<=21s/20, a-1>=15. Since s>=40k+32, 6k+2<=3s/20, so d_S(y),d_S(z)>=s-3s/20-7s/100>=3s/4. Two low neighborhoods intersect at most once, so their degrees sum <=l+1, contradicting 3s/2>l+1. Hence B=0.

For any missing pair b,d, either an endpoint has no private high neighbor, giving t>=(s+c)/2 by (2), or both have private neighbors, and since all private labels are regular and t_b,t_d>=a>4k+2, (8) gives a_b+a_d<=8k. In the latter case each t>=(s+c-8k)/2>=s/2-5k. Therefore the vertices with t>=s/2-5k cover H. This threshold is >=3s/8, and its decrement by one is >=s/3 for s>=24. By pair packing the number of such vertices is at most (21s/20)²/(s²/8)=8.82, hence at most eight. But the earlier cover theorem gives

    tau(H)>=floor((s-4)/4)-2k+1>=8k+8>8

if H nonempty and s>=40k+32. Contradiction. This proves Theorem A.

## 4. A general cover bound if almost all private labels are regular

Under the near-extremal assumptions and s>=10000(k+1)², suppose B<=s/16. Call a high big if t>=s/4 and small if t<=4k+2. The big highs number at most 25: their U pairs are disjoint, l<=21s/20 and (s/4)(s/4-1)>=s²/20 for s>=20.

A missing pair not covered by the big highs cannot have both endpoints nonsmall. Indeed (2) would give a_b,a_d>s/2-2k, hence a_b^Q,a_d^Q>s/2-2k-B>0. Applying (8) would give

    s-4k-2B < a_b^Q+a_d^Q <=2B+8k,
    s<4B+12k<=s/4+12k,

impossible. Thus any missing pair outside the big cover has a small endpoint.

Let Z consist of small bad highs b that have some missing partner d with t_d<s/4. Such d has a_d^Q>s/2-2k-B>=s/3. For each of these labels x, O_x(b)>0, and (4) gives p_x<=f_T(b)<=t_b+E<=7k+2. For all regular-private labels with p_x<=7k+2, (6) gives W_x<=12k+2. Counting the positive O incidences of Z with these labels,

    |Z| s/3 <= sum_{x in Q, p_x<=7k+2} W_x
             <= l(12k+2),
    |Z| <=4(12k+2)=48k+8,

using l/s<=4/3. The union of the big highs and Z covers H, giving tau(H)<=48k+33. But if H nonempty, the cover obstruction gives tau(H)>s/4-2k-1>48k+33 for s>=10000(k+1)². Hence B<=s/16 implies H empty. Note that variable-list and bad-private labels were both allowed among the B exceptional labels.

## 5. Bound variable nonbad labels via a unique heavy low target

Let b0 be the number of bad-private labels. Let V0 be the private labels having only nonbad private highs but nonconstant lists. Then B=b0+|V0|. We prove that if H nonempty and b0<=s/[200(k+1)], the bound B<=s/16 follows, contradicting Section 4.

By Theorem A, h<=20k+15. Put M=h+b0. As s>=10000(k+1)²,

    M <= 20(k+1)+s/[200(k+1)] <= s/[100(k+1)].

For x in V0 consider any distinct lists C,C' of size r_x with a=|C-C'|=|C'-C|>=1. Every high missing partner of x lies in the intersection of their high-neighbor unions by (3). Such a partner either neighbors a common list member (at most (r_x-a)q possibilities) or neighbors one point from each difference set (at most a² by pair uniqueness). The exact low common-neighbor count gives

    f_T(x)=q(r_x-1)+c
        +sum_{w in N_T(x)}(t_w-1)
        +sum_{z in N_S(x)}(r_z+d_S(z)-1).

All terms after c are nonnegative. Hence
q(a-1)+c<=a². If a>=2, the left minus right equals
(a-1)(q-a)+c-a>=s-8k-3>0, using a<=r_x<=3k+1 and c>=-2k. Thus a=1 for distinct lists, and the upper bound f_T(x)<=q(r_x-1)+1 shows that the two nonnegative sums in the exact identity total <=1-c<=2k+1. Every low or multi-high neighbor of x contributes at least one, so

    p_x>=s-r_x-(2k+1)>=s-5k-2>=s/2,  and l<=2p_x.      (9)

A low target y having any nonbad private member u in P_y has constant membership in every list of x: by reciprocity between u and v in P_x, y in C_v iff x in C_u. Thus all varying targets belong to X or to labels with bad private members (indeed those with no nonbad private member). There are at most M such targets. Every list of a varying label x contains at least one varying target; otherwise its r_x entries are all common to every list, making them identical. Hence for each x in V0 some varying y occurs in m_y>=p_x/M lists. If V0 nonempty then M>0, and (9) gives m_y>=50(k+1)>2E+2.

Choose a list of x omitting y. As in Section 3, at most r_x high neighbors of y are missing partners of x, by pair uniqueness and (3) for the omitting list. Each other high neighbor b of y supplies O_v(b)>0 for every v whose list contains y. Distinct members' high neighborhoods are disjoint, so f_T(b)>=m_y and t_b>=m_y-E. Counting other low labels in those U sets gives

    d_T(y)<=r_x+(l-1)/(m_y-E-1)
            <=r_x+2(l-1)/m_y<=3k+1+4M,
    d_S(y)>=s-6k-2-4M > (l+1)/2.

The last inequality follows from l<=s+2k and M<=s/[100(k+1)] with s>=10000(k+1)². At most one low vertex has low degree > (l+1)/2 because any two low neighborhoods intersect at most once. Therefore every variable label x uses the same heavy target y*. Each such x differs from y* and is nonadjacent to y*, because y* occurs in one of x's nonbad private missing lists. Consequently

    |V0| <= l-1-d_S(y*) <=8k+1+4M.

The bound is automatic when V0 empty. Thus B<=b0+8k+1+4M<=5M+8k+1<=s/16 under the stated s threshold (5M<=s/[20(k+1)]<=s/40 and 8k+1<=s/80). Section 4 now contradicts H nonempty. This proves b0>s/[200(k+1)] and in particular b0>0. By (1), h<=4k+2. The equivalence in the prior cover theorem finishes the stated conditional embedding claim.

## Scope and next obligation

The second theorem reduces large-order fixed-deficit stability to a substantially narrower regime: a linear proportion (depending on k) of the low labels have bad private members, yet only O(k) labels have no private members. The proofs do not rule out that bad-private regime. The prior exact-equality bad-private exclusions use stronger k=0 identities and do not automatically generalize. A useful next task is to exploit the near-complete private-neighbor partitions of bad private highs and triangle parity to bound the number of bad-private labels, or construct counterexamples. All new claims require independent review and scoped novelty checks. No extra original solution is claimed.
