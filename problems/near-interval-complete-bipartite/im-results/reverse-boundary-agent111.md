# Reverse boundary h=a+1 via split carries and a singleton final column group

Agent 111, 2026-12-11. Author-level original partial result for Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. The unrestricted original is not claimed solved.

## Theorem

Let integers a≥2, r≥2a+3, g=floor(r/a), u=r mod a, h=a+1, d=g+h, q=r−d≥2, m=r+a and n=qm+r. Then

    w¹(K_(m,n)) = n+a+2.

The a=2, q=1 cases r=7,8 were already solved in the [four-extra theorem](four-extra-color-agent111.md). For a≥3 this adds a new infinite family, outside the h≤a range of the [reverse split-carry theorem](reverse-split-carry-agent111.md). In particular all a=3, r≥9, d=floor(r/3)+4 are solved.

## 1. Lower bound

At t≤n+h, pad colors to [0,n+h). Every row's n distinct colors fit an (n+1)-window with start 0,…,h−1, omitting one position. Write L=m+1, D=d+1; the extra residues beyond q occurrences per row form a D-window with no wrap since d+h≤L (indeed d+h=g+2a+2≤r+a+1 because g≤r−a−1). There are d−h+2=g+2 common extra residues independent of the row starts. Each column has distinct residues modulo L. Thus each common residue forces at least a=m−r row omissions, totaling at least (g+2)a>r+a=m, since u<a. Only m omissions exist, contradiction. Hence w¹≥n+h+1. (Equivalently use the reverse-side common-residue lower bound; only the common positions need be considered.)

## 2. Windows

Use zero-based colors, t=n+h+1, p=a+1=h, b=r−a−2≥p, L=m+1, P_k=(k+1)m. Row group A has size p and window [0,n+1); B has size r−1 and window [h,t). Each column group of size z has a length-L window, and exactly z aggregate holes.

Initial groups I of size a+2 at start 0 and P of size r−2 at start h. For each k=0,…,q−2 add an early extra E_k^- of size a+2 at start P_k, and late extra E_k^+ of size b at P_k+j_k, where

    x_k = ka mod b,
    j_k = a−floor(ka/b).

For 1≤k≤q−1 add ordinary O_k of size a at kL+h. At the final level P_f=qm, the extra groups instead are F1 of size 1 at P_f−a and F2 of size r−1 at P_f+1. The count of columns is m+qr+(q−1)a=n. F1 expires at n+1, F2 expires at t. Every other window expires earlier: the ordinary stream expires at C=qL+h<t, and every preceding extra expires no later than P_f+a+1.

The lag satisfies 2≤j_k≤a and is nonincreasing. To see the lower bound at k=q−2, use

    qa=(a−1)r−ha+u,
    b j_(q−2)=ab−(q−2)a+x_(q−2)
             = r+a−u+x_(q−2)>b,

with h=a+1. Monotonicity then proves the assertion at every earlier level. All starts are thus nonnegative. All ordinary O_k start at km+k+h≤km+r−g−1 and end at P_k+k+h+1, so contain their chronological blocks and all their assigned overlaps. At the final level C−P_f=r−g>a, since r≥2a+3 and a≥2; in particular C≥P_f+a+2, and n+1−C=g+1≥2.

## 3. Exact holes

Delete one I-hole at each of colors 0,…,h−1; early degree is p and I has one remaining hole. At P_0=m the early extra enters, causing overload a+2. Delete the remaining I-hole and p P-holes there. At P_0+a delete b−1 P-holes and one early-extra hole, and at P_0+h delete b late-extra holes. The two latter colors have overload b. I and P spend their quotas because p+b−1=r−2; E_0^- carries p holes and E_0^+ carries zero=x_0. There are no other initial overloads: I expires just after P_0, the early extra starts at P_0, and the late extra starts at P_0+a while P persists through P_0+h. O_1 replaces P at its expiration.

At an intermediate level 1≤k≤q−2, the old early extra expires just after P_k and the new one starts at P_k, giving overload a+2. Delete p old early holes and one new early hole there. Late extras overlap on colors P_k+j_k through P_k+j_(k−1), inclusive, causing b overload at each. Spend quotas x_(k−1) from old late, a from O_k, b−x_k from new late, greedily with b demand per color. These quotas sum to b(1+j_(k−1)−j_k) by Euclidean division of x_(k−1)+a. All three groups contain the whole overlap. Each quota is within the group's size and hence a greedy assignment cannot exceed its per-color size. The old groups exhaust their quotas, the new early carries p, and new late carries x_k. The two overlaps are disjoint (j_k≥2), ordinary groups replace each other at coincident endpoints, and no other overload occurs.

At final level, F1 starts at P_f−a, while old early remains active through P_f. For these a+1 colors, delete one old early hole per color, removing the overload of one and exhausting its quota p. At P_f+1 old early expires and F2 starts. Until old late expires just after P_f+j_(q−2), there is b overload per color. On this interval of j_(q−2) colors greedily spend x_(q−2) from old late, a from final ordinary, 1 from F1 and r−1−u from F2. These sum to b j_(q−2) by the identity above. All groups contain all the overlap colors. Put the remaining u F2-holes at t−1. This exhausts every group's quota.

Outside the listed overlaps, initial active degree p after early holes is followed by m (ordinary plus extras) up to C=qL+h. At C the final ordinary expires leaving F1+F2 of total r until n+1, when F1 expires. Therefore the exact available degrees are

    p on [0,h), m on [h,C), r on [C,n+1),
    r−1 on [n+1,t−1), r−1−u at t−1.

Every color occurs.

## 4. Row allocation

Construct A-incidences targeting p at each color in [0,n+1) except deficits a at C and 1 at C+1. These total pn and leave at least one A-incidence per color in [C,n+1). Every column group of size z must receive exactly pz incidences.

I gets p at each color in [0,a+2); the early holes leave capacity p. P gets p on [a+2,m). For every nonfinal extra at level k, allocate p at each color in [P_k,P_k+a+2) to E_k^-, and p at each color in [P_k+a+2,P_k+r) to E_k^+. All these blocks fit their windows. The early introduction hole leaves p capacity, all late introduction holes lie before its block (j_(k−1)≤a), and both groups' expiration holes lie after their own blocks. Since b≥p the late block can supply p per color.

For each intermediate ordinary O_k (1≤k≤q−2), at its chronological block of a colors [P_k−a,P_k), allocate a incidences per color to O_k and one to old late E_(k−1)^+. The old late group is active at those colors without holes. Then at the single earlier color c'=max(km+a+2,kL+h), transfer a of the old late group's p incidences to O_k. Here c'<km+r=P_k−a since a+2<r and k+h≤r−g−1. It is in the old late block and the ordinary window, both without holes; O_k has capacity a. This gives O_k exactly a²+a=pa incidences and restores the old late total. All per-color A margins are preserved; the exchanges use distinct group blocks.

For final ordinary O_(q−1), allocate a per color on [P_f−a,P_f+1), and one per color on that interval to F1. Their counts are pa and p, respectively, and neither has holes there. F2 gets p per color in [P_f+1,n+1) except deficits a at C and one at C+1. That interval has r colors, so F2 has p(r−1) incidences. Its overlap holes are at most b per color, so capacity at least r−1−b=p remains, and its final u holes lie outside the A-window.

This completes all margins. B takes the complementary available incidences. They vanish before h, are at most r−1 at every color (m−p=r−1 centrally, and at least one A-incidence on [C,n+1)), and total (r−1)z for each group of size z. Apply the [grouped-window detachment theorem](wrapped-benchmark-agent17.md): Kőnig edge-coloring assigns each row-group's color/dummy-column incidences to individual rows, then each column group's row/color incidences to actual columns. The resulting m-by-n proper matrix has every row's n distinct colors in its n+1 window, every column's m distinct colors in its m+1 window, and uses every color by the positive degrees. This proves the matching upper bound.

## Evidence and scope

The exact integer constructor [near_reverse_boundary111.py](../sims/near_reverse_boundary111.py) checked all 1,404 admissible pairs with r≤80, including windows, hole quotas/capacities, row-group margins and all degrees. The proof is analytic and uses no solver; independent nonauthor review and scoped priority remain pending. No complete-original count increment.
