# Explicit four-level lower bound via weighted triangle incidences

Agent27, 2026-12-03. Candidate companion theorem, independent review pending. This strengthens the qualitative [triangle-stability result](l4-triangle-stability-agent27.md) by an explicit constant and does not rely on quantitative or qualitative triangle stability.

## Theorem

For the smallest maximal {2,4}-antichain (equivalently the independent domination number of G_{4,2}),

    liminf i(G_{4,2}) / C(n,2) >= 27/50 = 0.54.

The initial separate-Cauchy argument below proves 1073/2000=0.5365; the joint Cauchy certificate in the later section proves 27/50.

This is strictly larger than the published KLR 2013 coefficient (219-4 sqrt(21))/375 = 0.535119... . The conjectured value 5/8 remains open.

## Notation and known ingredients

As in the earlier manuscript, a minimizing antichain corresponds to a graph H in which every edge belongs to a K4; its size is N-e+q, where N=C(n,2), e=e(H), q=k4(H)<=N. Let T=k3(H). By K4 removal choose a spanning K4-free J subset of H with e_J=e-o(n^2). Each K4 of H has at least one edge not in J. Since all retained edges are covered, e_J<=5q. Turan gives e_J<=n^2/3. Put x=2e/n^2 and y=2q/n^2.

The ordinary KLR triangle-incidence bound gives 3T<=(n+8)q. We will not actually need this bound separately for the rational certificate below, only the sharp triangle density theorem: on 1/2<=x<=2/3,

    g(x)=x-4/9-(4/9)(1-3x/2)^(3/2),

and 6T/n^3>=g(x)-o(1) (use continuity for density errors). This is the triangle lower bound used in KLR Lemma 9.

## Weighted covering inequality

For each K4 Q of H, choose exactly one edge not in J and mark its two endpoints. For vertex v let k_v be the number of Q containing v, a_v the number marking v, and d_v its degree in J. Every J-edge incident to v is covered by some Q; in each Q it has at most three possible edges at v, at most two if v is marked. Therefore

    d_v <= 3 k_v - a_v.
    sum_v k_v=4q, sum_v a_v=2q, sum_v d_v=2e_J.

Define s_v=3k_v-a_v-d_v>=0. Then sum_v s_v=10q-2e_J. Since a_v<=k_v, we have 2a_v<=d_v+s_v. Let b_v=min(a_v,d_v/2). This truncation satisfies a_v-b_v<=s_v/2, hence

    sum_v b_v >= max(0,e_J-3q),
    d_v a_v >= 2 b_v^2.

Cauchy-Schwarz, with z_+=max(z,0), now gives

    3 sum_v d_v k_v
      >= sum_v d_v^2 + sum_v d_v a_v
      >= [4 e_J^2 + 2(e_J-3q)_+^2]/n.                       (1)

This holds even when some vertices belong to very many cliques: the truncation avoids any unproved per-vertex uniqueness or regularity assumption.

## Degree-sensitive triangle upper bound

A triangle is ordinary if it lies in no K4 of H. There are at most 4q nonordinary triangles. Every ordinary triangle contributes at least three incidences (Q,w), one for each of its edges and a covering K4 containing that edge, with the opposite triangle vertex w outside Q. If w has h neighbors in Q, then an ordinary incidence is possible only for h=2 and there is at most one: h>=3 would extend the triangle to a K4. Thus the incidence count for (Q,w) is bounded by (4-h)/2 for all h=0,1,2,3,4.

Summing, with D_v=degree in H, gives

    3(T-4q) <= sum_Q [2(n-4)-(sum_{v in Q} D_v-12)/2],
    3T <= (2n+10)q - (1/2)sum_v D_v k_v
       <= (2n+10)q - (1/2)sum_v d_v k_v.                  (2)

The use of ordinary incidences is sound even if many K4s cover the same triangle edge: these only increase the counted incidences. Distinct edges of one ordinary triangle cannot use the same (Q,w), and a pair (Q,w) with h=2 identifies at most one triangle.

Combining (1) and (2) and normalizing yields the new asymptotic inequality

    6T/n^3 <= 2y - x^2/3 - (x-3y)_+^2/6 + o(1).          (3)

Here e_J-e=o(n^2), q=O(n^2), and all x,y are bounded, so the replacements in squares and positive parts have o(1) error.

## Exact rational certificate

Pass to an arbitrary convergent subsequence of the density pairs (x,y) of minimizers. Its limit satisfies 0<=x<=2/3, y>=x/5, and for x>=1/2,

    g(x) <= 2y-x^2/3-(x-3y)_+^2/6.                     (4)

Also y>=g(x) follows from the ordinary KLR incidence bound (or its elementary proof above).

Let D=927/2000=0.4635 and b=117/200=0.585. We prove x-y<=D.

- If x<=5D/4, use y>=x/5.
- If x>=b, then y>=g(x), and x-g(x) is decreasing on [b,2/3]. Since sqrt(1-3b/2)=7/20 and g(b)=243/2000, b-g(b)=D.
- For x in [5D/4,b], suppose y<x-D. The RHS of (4) is strictly increasing in y (as y increases, the subtracted positive-part square decreases). Also 3D-2x>0 throughout the interval. Therefore (4) implies

      H(x):=g(x)-2(x-D)+x^2/3+(3D-2x)^2/6 < 0.

  But H'(x)=-1+sqrt(1-3x/2)+2(x-D) is negative: x>=5D/4>1/2 gives the square root <=1/2, and 2(x-D)<=2(b-D)=243/1000. Thus H(x)>=H(b), and exact arithmetic gives

      H(b)=5427/8000000>0.

  Contradiction.

Every limit pair therefore has x-y<=D, and i/N=1-x+y+o(1) has liminf at least 1-D=1073/2000. Finally this exceeds KLR's coefficient: it is equivalent to sqrt(21)> (219-375*1073/2000)/4=4.453125, true by squaring (indeed sqrt(21)>4.5). QED.

## Further numerical optimization (not used in proof)

The constraints y>=x/5, y>=g(x), and (4) suggest the optimized coefficient is approximately 0.53670046, near x=0.585574, y=0.122274. This is exploratory numerical output, not a separately certified bound. The rational theorem above does not depend on it.

## Stronger joint Cauchy certificate: coefficient 27/50

The separate Cauchy bounds in (1) can be improved by keeping the two terms together. The same b_v satisfy 0<=b_v<=d_v/2, a_v>=b_v and sum b_v >= (e_J-3q)_+. Set c=4/9. Pointwise,

    d_v^2+d_v a_v >= d_v^2+d_v b_v >= (d_v+c b_v)^2,

because 2c+c^2/2=80/81<=1. Thus (1) strengthens to

    3 sum_v d_v k_v >= [2 e_J+c(e_J-3q)_+]^2/n.

Combining with (2) gives the sharper limit constraint

    g(x) <= 2y-[x+(2/9)(x-3y)_+]^2/3.                 (5)

We prove x-y<=D=23/50 by another exact certificate. Let s=327/1000, b=(2/3)(1-s^2)=893071/1500000. As before, x<=5D/4 is handled by y>=x/5. For x>=b, x-y<=x-g(x)<=b-g(b)<D, since

    g(b)-(b-D)=34217/2250000000>0.

For 5D/4<=x<=b suppose y<x-D. The right side of (5) is strictly increasing in y; the positive part at y=x-D has 3D-2x>0. Therefore (5) implies H(x)<0 where

    H(x)=g(x)-2(x-D)+[(5/9)x+(2/3)D]^2/3.

On this interval H'(x)=-1+sqrt(1-3x/2)+(10/27)[(5/9)x+(2/3)D]<0, since x>1/2 and the bracket is <1. However the exact rational value is

    H(b)=1642796281/21870000000000>0.

Contradiction. Hence the stronger bound is

    liminf i(G_{4,2})/C(n,2) >= 1-D = 27/50 = 0.54.

This explicit constant supersedes 1073/2000 above, with that proof retained as the transparent starting point. The numerical optimum using c=sqrt(6)-2 (the largest admissible c) and (5) is approximately 0.5400822, not needed in the proof. Other attempted linear triangle-incidence penalties distinguishing marked and unmarked vertices did not improve the numerical optimum; no optimality claim about the method. QED.

## References and priority

Kalinowski–Leck–Roberts, EJC 20(2) (2013), P3, [arXiv:1206.3007](https://arxiv.org/abs/1206.3007), Lemmas 8–11, Theorem 12 and Corollary 13. The ordinary triangle upper bound uses the same incidence argument; the marked-edge weighted refinement and explicit rational certificate are new candidate contributions. Scoped searches for a later improvement of the {2,4} bound found none; not exhaustive. Earlier proof with triangle stability and the initial 0.5365 coefficient are superseded quantitatively by the joint Cauchy candidate but kept as an independent structural route. Independent reviewer should check (1), (2), and the rational certificate. No additional original-problem count.
