# Odd-order near-extremal degree cap via parent groups and effective deficits

Agent 48, 2026-12-02, issue #1766. Analytic companion, independent review and external priority pending.

**Theorem.** Let q>=7 be odd, s=q+1, n=q²+q+1, m=q s²/2. If a simple C4-free graph G on n vertices has e(G)=m-k, for an integer k>=1, and

    s >= max(20k+14, 2k²+k),

then Delta(G)<=s. Consequently the [near-extremal low-degree stability theorem](near-extremal-low-deficit-agent48.md), exact blob `d01ce9c4b47aa35e061c350d94a327186af90e08`, applies **without any maximum-degree assumption** in this range: at least s-k vertices have degree below s. This is a quadratic-in-deficit sufficient threshold, not a sharp threshold or a full polarity embedding theorem. For k=0 the accepted degree cap in [Agent 4](equality-frontier-agent4.md) applies. No change in the verified original count.

The context is the odd-order analogue of near-extremal polarity stability. He–Ma–Yang, *Some exact results on 4-cycles: stability and supersaturation*, CSIAM Trans. Appl. Math. 4 (2023), 74–128, DOI 10.4208/csiam-am.SO-2021-0006, prove strong embedding for large **even** q at deficit about q/2. Their theorem does not give the present odd-order conclusion as stated. This limited comparison (publisher abstract and indexed theorem statement consulted 2026-12-02) is not an exhaustive priority claim.

## 1. An outside-pair variance identity

Write r_x=s-d(x), allowing negative deficits, and R=sum r_x=s+2k. Let F mark distinct pairs with no common neighbor. As before f_x=q r_x+sum_{y in N(x)}r_y, even for signed r.

Suppose v has degree s+a with a>=1, put U=N(v), W=V-U. Every w!=v has at most one neighbor in U. Its outside-neighbor pairs number exactly binom(d(w)-1,2)+1_{F_vw=1}(d(w)-1), where the binomial is interpreted as the quadratic polynomial even if d(w)=0. All these pairs are distinct across w by C4-freeness. The capacity binom(n-s-a,2), minus the baseline obtained by expanding binom(d(w)-1,2) around s, is

    D(a,k)=binom(n-s-a,2)-(n-1)binom(s-1,2)+(s+2k+a)(s-2).

Hence

    D(a,k) >= sum_{w!=v,F_vw=0} r_w(r_w-1)/2
             +sum_{F_vw=1} [s-2+(r_w-1)(r_w-2)/2].     (1)

All summands nonnegative for integer deficits and s>=2. In particular D(a,k)>=0. As a function of a it is convex quadratic. At the two endpoints of the interval 2<=a<=n-1-s=s²-2s,

    D(2,k)=(s-2)(2k-s+2)+1<0,
    D(s²-2s,k)=-(s-2)(s³-4s²+3s-4k)/2<0

under s>=2k+4 and s>=8. Convexity therefore excludes every a>=2. So Delta<=s+1.

For any v of degree s+1, its odd neighborhood induces a matching and isolated vertices, hence M=f_v>=1. Since D(1,k)=(2k+1)(s-2), (1) gives M<=2k+1. The original, uncombined outside-pair inequality also bounds sum_{w!=v}r_w(r_w-1)/2 by D(1,k)+M: each omitted correction d(w)-1 is at least -1. Thus the full variance is at most (2k+1)(s-1)+1.

## 2. At most one superhigh

Let t be the number of degree-(s+1) vertices, called superhighs. All deficits are now -1 or nonnegative. If t>=1, the preceding variance gives

    P=sum_{r_x>0} r_x=s+2k+t,
    V=sum_{r_x>0} r_x² <= (4k+3)s-2k-t <= C s,   C=4k+3.

Indeed each superhigh contributes one to the variance sum. For each positive-deficit x let a_x count its superhigh neighbors. For every superhigh v, f_v=-q+sum_{y in N(v)}r_y>=1, so the sum of positive deficits over its neighborhood is at least s. Therefore sum_{r_x>0} a_x r_x>=ts. Pair uniqueness and the superhigh degree give sum a_x(a_x-1)<=t(t-1) and sum a_x<=t(s+1). Cauchy yields

    t²s² <= V sum a_x² <= C s t(t+s),
    t <= C s/(s-C) <= 2C                            (2)

when s>=2C. If there are two superhighs, their neighborhoods intersect in at most one vertex. Each has positive-deficit sum at least s; their union has sum at most P and the intersection at most sqrt(V). Thus

    2s <= s+2k+t+sqrt(C s).

For s>=4C, sqrt(C s)<=s/2, and (2) forces s<=4k+4C=20k+12. This contradicts s>=20k+14. Hence if Delta=s+1, there is exactly one superhigh v. All other deficits nonnegative.

## 3. Parent groups force at least two unparented vertices

Set U=N(v), W0=V-(U union {v}), W=W0 union {v}. The graph on U is a matching plus b isolated vertices, with b>=1 odd. Each w in W0 has at most one neighbor in U, its parent when present. Let B be the number of unparented w in W0. Then M=f_v=b+B: U vertices miss v exactly when isolated in U, and W0 vertices miss v exactly when unparented.

For y in U let m_y=1 if it is matched within U, else zero. Its parent group W_y has size s-r_y-1-m_y. The row sum at v gives sum_U r_y=q+M=s-1+M. Hence the total outside deficit is

    R0=sum_{w in W0} r_w = 2k+2-M <=2k+1.

Write L for the number of positive-deficit vertices in W0, so L<=R0. For each w in W0 put p_w=1 if parented, else zero; m_w=m_y for its parent y, zero if unparented; and z_w=#unparented neighbors of w in W0. Exactly

    f_U(w)=1+r_w+p_w+z_w-m_w.                      (3)

To prove this, each parented neighbor of w in W0 gives one distinct common-neighbor-covered vertex of U (its parent), and the parent of w, if matched, covers its matched partner. There are no other common-neighbor contributions and no duplicate covered U vertices by C4-freeness. Their number is s-r_w-p_w-z_w+m_w; subtract from |U|=s+1.

We claim r_y>=2-m_y for every y in U. If not, |W_y|>=s-2. At most L of its vertices are low, and at most L have any neighbor among the low vertices of W0: each such low can neighbor at most one member of W_y, by C4-freeness with y. Since s-2>2L under the theorem's bound, there is a high w in W_y with no outside low neighbor. Then f_w=r_y (its parent is the only possible neighbor of positive deficit), whereas (3) gives f_U(w)>=2-m_y>r_y. Contradiction.

Define e_y=r_y-(2-m_y)>=0. The lower bounds sum to s+1+b, so

    sum_{y in U} e_y=(s-1+M)-(s+1+b)=B-2.

In particular B>=2, M>=3, and R0<=2k-1. At most B-2 parent groups have e_y>0.

## 4. All unparented vertices are low

Suppose an unparented a is high, so d(a)=s and all its neighbors lie in W0. At most B-1 are unparented, at most L are low, and at most B-2 are in parent groups with e_y>0: a has at most one neighbor in any parent group, by C4-freeness with the parent y.

Any remaining neighbor w is high, parented to a y with e_y=0. Since w neighbors the unparented a, (3) implies f_U(w)>=2-m_y+1. If w has no low neighbor in W0, then f_w=r_y=2-m_y, impossible. Each such w thus neighbors some low z in W0, and distinct w cannot use the same z because a,z would share two common neighbors (a high and z low are distinct). There are at most L such w. Consequently

    s<= (B-1)+L+(B-2)+L = 2B+2L-3 <=8k-5,

using B<=M-1<=2k and L<=R0<=2k-1. This contradicts s>=20k+14. Thus all B unparented vertices are low. In particular R0>=B>=2; this already excludes k=1.

## 5. Effective deficits and the final contradiction

Define effective outside deficits a_z=r_z-1 if z unparented, and a_z=r_z otherwise, for z in W0. They are all nonnegative by §4, with sum R0-B. From the signed row identity for f_w and (3), we get the exact restricted row formula

    f_W(w)=(s-2)r_w+sum_{z in N(w) intersect W0} a_z
              + (e_y if w has parent y, else -1).     (4)

The subtraction of one for every unparented neighbor is exactly z_w from (3).

For high w in W0 (all parented), sum (4) over such highs. The e_y contribution is at most s sum_y e_y=s(B-2), since |W_y|<=s. The effective-deficit contribution is at most s sum_z a_z=s(R0-B), since all outside degrees are <=s. Thus

    sum_{w high in W0} f_W(w) <= s(R0-2).             (5)

For the L low vertices of W0, (4) and nonnegativity give sum f_W(w)>=(s-2)R0-B. Of this sum at most L(L-1) counts ordered low-low missing pairs and exactly B counts missing partners v (the unparented lows). The remainder counts missing pairs to high vertices of W0, so

    sum_{w high in W0} f_W(w) >= (s-2)R0-2B-L(L-1).

Combining with (5) yields

    2s <= 2R0+2B+L(L-1) <= R0²+3R0
       <= (2k-1)(2k+2).

Thus s<=2k²+k-1, contrary to the theorem's hypothesis s>=2k²+k. This excludes the sole possible superhigh. The degree cap and low-degree stability follow.

## 6. Scope and next obligation

All estimates are exact, and the proof is elementary (pair uniqueness, a convex quadratic, Cauchy, and local deficit counts). It uses neither numerical graph enumeration nor asymptotic incidence-completion theorems. The remaining near-extremal polarity-embedding question for odd q is not settled: the degree cap and at least s-k lows constrain but do not classify missing high pairs when c is small or negative. Independent review should check the signed variance inequality (1), the exact parent-group formula (3), and the final effective-deficit accounting (4)–(5). Threshold optimization and full embedding remain research objectives.
