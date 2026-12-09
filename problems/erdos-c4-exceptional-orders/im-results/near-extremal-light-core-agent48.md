# Near-extremal light-core theorem: all but O(k) lows are bad-private and pairwise missing

Agent 48, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending. The theorem reduces the many-bad-private regime of the previous result to an almost all-light low set. No enumeration and no extra original problem count.

## Statement

Let q>=7 be odd, s=q+1, n=q²+q+1, m=q s²/2. Suppose G is a simple C4-free graph on n vertices with e(G)=m-k, k>=1, and

    s >= 10000(k+1)².

Use the notation of the [bad-private frontier](near-extremal-bad-private-frontier-agent48.md), exact blob `68ed2027d151db858e0141c4bd7f95a474c8a571`: S the l lows, T full-degree highs, r_x=s-d(x), c=s-l in [-2k,k], E=sum_{x in S}(r_x-1)=c+2k<=3k; U_b=N(b) intersect S, t_b=|U_b|; P_x the private highs of low x, p_x=|P_x|; H the missing-high graph. The prior theorem implies Delta<=s, and if H nonempty, more than s/[200(k+1)] labels have bad private members and h=|{x:p_x=0}|<=4k+2.

Let L consist of the **ordinary bad-private labels**, meaning lows x with r_x=1 for which some v in P_x has a missing high partner. If H nonempty, then:

1. Every x in L satisfies f_T(x)<=1 and q-2k-1<=p_x<=q-1. Thus c<=0, and a_x=q-p_x lies in [1,1-c].
2. Every two distinct x,z in L have no common neighbor in G. Consequently no vertex neighbors two members of L.
3. At most 24k+9 low labels lie outside L. In particular l>=s and almost all low labels are ordinary bad-private light labels.
4. At most q(26k+9) high vertices lie outside the union of private groups P_x for x in L. Each member of such a group has at most 2(24k+9)+1 high neighbors outside this union. Between any two distinct groups the graph edges form a matching, and the number of missing high pairs between the groups is at most (2k+1)².

Thus a nonembedding near-extremal graph in this range would have an almost-all-light, nearly complete private-group core of order q²-O(kq), with low labels pairwise missing. This does not yet exclude that core or prove full embedding. The remaining exceptional high set may still have size O(kq), not O(k).

## 1. Commutator identities for ordinary private highs, including bad ones

For an ordinary private v in P_x (r_x=1), its missing-common-neighbor row consists of exactly one target a (high if v is bad, low otherwise). The even degree s implies that every edge incident to v is triangular, since any untriangular adjacent vertex would belong to the singleton F row, whereas the number of untriangular incident edges is even. For all b in T the high-high commutation identity gives

    A_ab-F_xb = sum_{w in N_T(v)} F_wb >=0.            (1)

This holds whether a is high or low. If a is high, summing over T yields

    sum_{w in N_T(v)} f_T(w)=s-t_a-f_T(x).              (2)

The low-row identity from the previous paper is

    f_T(x)=q(r_x-1)+c
            +sum_{w in N_T(x)}(t_w-1)
            +sum_{y in N_S(x)}(r_y+d_S(y)-1).          (3)

For ordinary x this is >=c+q-p_x, since all its low and multi-high neighbors contribute at least one. For an ordinary bad private v of x, its high neighbors all have t>=1 and distinct low sets U (pairwise disjoint). Since f_T(v)=1, the exact bad-high row count gives

    d_S(x)+sum_{w in N_T(v)}(t_w-1)=1-c<=2k+1.         (4)

Thus v has at most 2k+1 multi-high neighbors, and all its other high neighbors are private with distinct labels.

## 2. A multiplicity bound on low targets among the private neighbors of a bad private high

Fix any ordinary bad private v with high target a. Let U consist of its ordinary nonbad private high neighbors. Each such u has a unique low target y(u), which belongs to U_a: the commutator at (u,a) has A_{y(u),a}=(AF)_{u,a}>=F_{va}=1. The labels of these u are distinct. For y in U_a put m_y=|{u in U:y(u)=y}|.

We claim

    m_y <=5k+1+sqrt(l).                                 (5)

For any b in N_T(y) other than a, each of these u of label z with F_zb=0 supplies a high neighbor w of u with F_wb=1 by (1). The u share v as a common high neighbor, so their high neighborhoods intersect pairwise only in v; and v cannot be used as witness since F_vb=0 for b!=a. Hence these witnesses are distinct. At most f_S(b) of the distinct labels z have F_zb=1. We get

    f_T(b)>=m_y-f_S(b),  f_b>=m_y,  t_b>=m_y-E.

If m_y>E+1, pair uniqueness of the other low labels in the high neighborhoods of y gives

    d_T(y)<=1+(l-1)/(m_y-E-1).

Every one of the m_y labels z differs from y and is nonadjacent to y, since u's low target avoids its own low label (all incident edges triangular) and that label's low neighbors. Therefore

    m_y<=l-1-d_S(y)=-c-1+r_y+d_T(y)<=5k+d_T(y).

If m_y>5k+1+sqrt(l), the two inequalities give
(m_y-5k-1)(m_y-E-1)<=l-1, impossible. This proves (5).

There is also a collision rule. If y is ordinary and private, and two distinct u,u' in U target y, choose p in P_y. If p is nonbad its unique low target must equal both distinct labels of u,u' by high-high commutation, impossible. If p is bad with unique high target b, the same commutation gives A_ub=A_{u'b}=1, because A_{y,p}=1. Since u,u' share v, b=v, and then p=a as v's only F target is a. Thus a is private. In particular, if a is multi-high, every ordinary private low target has multiplicity at most one.

## 3. No ordinary fixed bad label at large s

Suppose ordinary x has a bad private member and f_T(x)>=2. If two private members of x had different singleton targets, (1) would require every high missing partner of x to be adjacent to both targets, giving at most one such partner by C4-freeness. Thus all P_x members have the same high target a. Two bad private highs missing the same a cannot be adjacent: at (v,a), the high-high commutator has (FA)_{va}=A_{aa}=0, whereas such adjacency gives a positive (AF) entry. Every private member must have a triangular edge to x, whose triangle mate is a nonprivate high neighbor of x. The mates are distinct, because any two private members already share x. Thus p_x<=q-p_x, so p_x<=q/2.

Since a misses all P_x members, t_a+E>=f_T(a)>=p_x. Equations (2) and (3) now give, for every v in P_x,

    sum_{w in N_T(v)} f_T(w)
       <=s-(p_x-E)-(c+q-p_x)=1+E-c=2k+1,
    t_a<=s-f_T(x)<=p_x-c+1<=s/2+2k+1.

The number of bad high neighbors of v is at most 2k+1. By (4) it has at most 2k+1 multi-high neighbors, and at most E<=3k private neighbors with exceptional labels r>=2. Hence its set U in Section 2 has

    |U|>=s-7k-3.

If a is private, all members of U target its one low label; (5) contradicts this lower bound. If a is multi-high, the collision rule gives at most one member of U per ordinary private target, and at most h+E<=7k+2 other possible low targets (the nonprivate or exceptional ones). Applying (5) to these,

    |U|<=t_a+(7k+2)(5k+sqrt(l))
         <=s/2+2k+1+(7k+2)(5k+sqrt(s+2k)).

This contradicts |U|>=s-7k-3 at s>=10000(k+1)². For explicit bounds, sqrt(s+2k)<=2sqrt(s), 7k+2<=7(k+1), sqrt(s)>=100(k+1), so the square-root contribution is at most 0.14s; the constant quadratic term <=35(k+1)²<=0.0035s, and 9k+4<=0.01s. Thus the lower minus upper is positive. We conclude f_T(x)<=1 for every x in L.

By (3), a_x=q-p_x<=1-c<=2k+1. Also a_x>=1: if all q neighbors of x were private, every incident edge would be triangular, requiring the odd-size neighborhood of x to be partitioned into disjoint pairs, impossible. Thus c<=0 and the stated p_x bounds hold.

## 4. Pairwise missing light labels

For x in L let B_x be the union of the high neighborhoods of its private members, and Q_x=T-B_x. These high neighborhoods are mutually disjoint, since the private members already share x, and each has size q; hence |B_x|=q p_x. For two distinct x,z in L, any common neighbor of a member of P_x and a member of P_z must be high, and each b in B_x intersect B_z accounts for exactly one such pair. Pair uniqueness means no pair counted twice. Thus the number of missing high pairs between P_x,P_z is

    M_xz=p_x p_z-|B_x intersect B_z|
        =a_x a_z+c-|Q_x intersect Q_z|,               (6)

using |T|=q²+c and a_x=q-p_x. In particular

    |Q_x intersect Q_z|<=a_x a_z+c<=(2k+1)².

If x,z had a common neighbor y, it is not private for either. Its high neighborhood lies in Q_x intersect Q_z: y and any member of P_x already share x, so they have no common high neighbor, and likewise for z. If y is high, it has t_y>=2, and its contribution t_y-1 to (3) at x is <=1-c, so d_T(y)>=s-2+c>=s-2k-2. If y is low, the contribution r_y+d_S(y)-1 to (3) at x is <=1-c, again giving d_T(y)>=s-2k-2. This exceeds (2k+1)² at the stated s. Contradiction. Thus F_xz=1 for every distinct pair in L. This proves the claimed pairwise missing property, including the possibility of untriangular edges between L labels.

## 5. All but O(k) low labels lie in L

Put M=|L| and N=l-M. By the prior bad-private frontier and the <=E exceptional labels,

    M>s/[200(k+1)]-3k >=47k+50.

Fix any ordinary bad private v of label x in L, and its unique high target a. Its high neighbors of ordinary private bad type have distinct labels in L, at most M, and contribute one each to the sum in (2). Ordinary private nonbad neighbors contribute zero. All other high neighbors are either multi-high (at most 2k+1 by (4)) or exceptional-private (at most E). Their number is <=5k+1, and their total t is <=(5k+1)+(2k+1)=7k+2 by (4). Their total excess E_w=sum_{y in U_w}(r_y-1) is <=E because these U sets are disjoint. Consequently their total f_T is <=10k+2.

Since f_T(x)<=1, (2) gives

    d_T(a)<=M+10k+3,  t_a>=s-M-10k-3.

By Section 4, U_a contains at most one label of L. Hence

    |U_a intersect (S-L)|>=s-M-10k-4
                        =N+c-10k-4>=N-12k-4.

If there were two distinct high targets a,b of ordinary bad private members, their low sets intersect in at most one label, so
2(N-12k-4)-N<=1, i.e. N<=24k+9.

Suppose instead N>=24k+10. All ordinary bad private members throughout G must then share one global high target a. As in Section 3, no two such members can be adjacent. For any one of them v the ordinary private bad contribution to (2) vanishes, and hence d_T(a)<=10k+3, t_a>=s-10k-3. But t_a<=N+1=l-M+1, so M<=-c+10k+4<=12k+4. This contradicts M>47k+50. Thus N<=24k+9 as claimed.

## 6. High-group core and remaining obligation

Write P=union_{x in L} P_x. By the p_x bound and c<=0,

    |T-P|=q²+c-sum_{x in L}p_x
          <=q(q-M)+c+M(2k+1)
          <=q(26k+9).

For the last inequality, if M<=q then q-M=c+N-1<=N-1 and M(2k+1)<=q(2k+1), giving the bound. If M>q, write M=q+u with u>0; the expression is <=q(2k+1)-u(q-2k-1)+c<=q(2k+1). Both use q>2k+1.

For any v in P_x with x in L, whether bad or nonbad, f_S(v) is 0 or 1. Counting low common neighbors gives sum_{w in N_T(v)}t_w=l-f_S(v)-d_S(x)>=s-2, since d_S(x)<=1-c by (3). These U sets are disjoint and each contains at most one light label; at most N nonlight labels are present. Thus at least s-2-N of the high neighbors have a light label, and at most N of those are multi-high (each uses another nonlight label). At least s-2-2N high neighbors are in P, leaving at most 2N+1 outside. Also every vertex neighbors at most one member of a given P_x, because the group shares x, so between distinct P_x,P_z the graph edges form a matching. Equation (6) bounds missing pairs between them by (2k+1)².

The new theorem eliminates all but an almost-all-light bad-private core, a much more rigid obstruction than a generic near-extremal graph. At fixed k the low set is almost all ordinary bad-private labels, and these labels have no mutual common neighbors. The high core has q²-O(kq) vertices in q-O(k) groups of size q-O(k), with almost every high adjacency linking different private groups through matchings, and each ordinary bad private vertex having exactly one missing high partner. The open task is to exclude this core, possibly by extending the prior all-light reversal/trace obstruction with its O(kq) exceptional coordinates. The present paper does not claim that exclusion, full embedding, or external priority. Independent review remains pending.
