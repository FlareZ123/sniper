# Singleton-trace pair repairs: b=6 at n=36 and n=38, uniform cutoff 36

**Author-level theorem, conditional on inherited frontier lemmas:** the exact
maximum dual-server Nordhaus–Gaddum product is 3(n−1) at every order n≥36.
The b=6, n=36 and n=38 gaps are closed by the new saving and mixture
lemmas below. The exact numerical checker is
[b6_singleton_saving_agent23.py](../sims/b6_singleton_saving_agent23.py).
No original all-order solution or independent review is claimed.

Let G,H be complementary simple graphs with a=r(G)≥b=r(H)=6.
Write A=floor((n−1)/2); the objective is a≤A. Assume for contradiction
that a>A. The inherited asymmetric six-server certificate handles
global minimum pair-common size 0 or ≥2 at n=36,38.
We treat minimum pair-common size exactly 1, so every pair
has at least one common G-neighbor. The inherited singleton-pair
degree-sum lemma says that if |N(u)∩N(v)|=1 then
a≤deg(u)+deg(v)+1, hence deg(u)+deg(v)≥A in a counterexample.
In particular d=δ(G)≥2. Fix a reference u of degree d, T=N(u),
and W=V(G)−(T∪{u}), p=|W|=n−d−1.

## 1. A previously unused pair-repair saving

For x∈T put S_x={w∈W : N(w)∩T={x}} and m_x=|S_x|.
If m_x≥3, every two distinct w1,w2 in S_x have a common neighbor
outside T. Indeed choose w3∈S_x distinct from both.
The pairs {w1,w2} and {u,w3} are disjoint, and the latter has
common neighborhood exactly {x}. If the first also had common
neighborhood {x}, selecting these pairs as the two H colors and
repairing x would give r(H)≤5, contradiction. (Their common
neighborhood contains x and cannot contain any other T vertex.)
The additional common neighbor lies in W, since u has no neighbors
in W.

Select all T, color a uniformly chosen x red and T−{x} blue.
Independently choose a uniformly random k-subset of W and color
it red. The reference u sees both colors and is never sampled.
Every white w∈W sees at least one color in T. Its blue deficit
occurs exactly when w∈S_x. If |N(w)∩T|=h=1, then w has at least
max(d,A−d)−1 neighbors in W; if h≥2 it has at least d−h.
Conditional on w remaining white, its failure probability is at most
  f1 = 1/d + (d−1)/d H(p−1,k,max(d,A−d)−1)
for h=1, and
  f2 = max_{2≤h≤d} (d−h)/d H(p−1,k,d−h)
for h≥2, where H(N,k,j)=C(N−k,j)/C(N,j).

Repair blue-deficient vertices more efficiently than individually:
when m_x≥3 choose floor(m_x/2) disjoint pairs in S_x and, before
the random k-subset is sampled, fix for each pair one common neighbor
in W. If both pair vertices and this common neighbor remain white,
select the latter blue instead of the two failed vertices.
The probability is H(p,k,3). Each such successful pair saves at
least one addition; simultaneous successful pairs are disjoint,
and shared common-neighbor repairs can only reduce the number
of additions. A repair vertex already among the failed vertices
also does not increase cost. All other failures are selected
individually. This construction always leaves every remaining
white vertex served by both colors.

Write m=sum_x m_x for the total singleton-trace count. Since
floor(m_x/2) for m_x≥3, and zero otherwise, is always at least
(m_x−2)/2, the sum of available pair repairs is at least
max(0,ceil((m−2d)/2)). The expected final selection size is thus at most

 d+k + (p−k)/p [m f1 + (p−m) f2]
     − H(p,k,3)/d max(0,ceil((m−2d)/2)).

This depends only on the integer m. Maximize over 0≤m≤p.
At (n,d,k)=(36,8,6) the maximum is
42247219/2368080 < 18 (attained in the relaxation at m=16).
At (38,9,6) the maximum is 2297866/121095 < 19
(at m=28). Since selection sizes are integers, each strict
expected bound proves a≤A.

## 2. Final n=36,d=9 case: exclude the reference from the sample

For a uniform selection of r red and s blue vertices in T and
x red and y blue vertices in W, choose both allocations independently
and keep u white (r,s>0, so u is served). A regular vertex has h
neighbors in T, j in W. Conditional on remaining white, the
neighborhood universe sizes are (d−1,p) if it is in T, and
(d,p−1) if it is in W. Denote these by (N_T,N_W). Its failure
probability is
 F=H(N_T,r,h)H(N_W,x,j)+H(N_T,s,h)H(N_W,y,j)
   −H(N_T,r+s,h)H(N_W,x+y,j).
Including the probability of being sampled, its contribution to
expected size after individual repair is
 k_g/m_g + (1−k_g/m_g) F
where m_g=d or p and k_g=r+s or x+y.

Every vertex other than u has h≥1. Its degree is h+j+1 for T
and h+j for W. Thus enumerate the finite profile ranges with
degree at least max(d,A−d if h=1 else 0). In addition
sum_{v∈T} j_v=sum_{v∈W} h_v, the exact cross-edge incidence identity.
For any rational θ, add θ j to each T contribution, subtract θ h
from each W contribution, and maximize separately over the profiles
without changing the total expected size bound.

Use the following two allocation strategies:
 (r,s,x,y)=(2,2,5,5) with probability 777/1000;
 (r,s,x,y)=(8,1,0,6) with probability 223/1000.
Take θ=−29/5000. The exact rational maxima of the mixture
contribution plus the cross-incidence terms, multiplied by d=9
and p=26 respectively, sum to
 404864809/22496760 < 18.
The individual costs, and both regional maxima, are evaluated
by exact binomial rational arithmetic. This proves a≤17.
The mixture was discovered numerically, but these explicit
small-denominator rational weights are the certificate.

## 3. Complete finite closure at these two orders

The inherited asymmetric singleton-reference lemma plus new
explicit allocations in the checker covers d=2..7 for n=36 and
d=2..8 for n=38. For d≥10 the inherited dense bound works at
both orders. Sections 1–2 settle the remaining three cases.
The inherited b=6 zero/≥2 common-neighborhood branch is replayed.
Thus b=6 is covered at n=36,38 as well as all other n≥35
(previous results). The residual-witness certificate settles
all b≥7 at n=36..40 and the preceding certificates settle n≥41.
The b≤5 bounds are inherited at n≥36. Stars achieve 3(n−1).
This yields conditional uniform cutoff 36, closing eleven
consecutive additional orders relative to the prior cutoff 47.
The exact original finite frontier is now confined to n=12..35,
modulo the previously resolved parameter cells and known
exceptions at orders 14,18,22. At n=35 the residual higher-b
gap is b=9. Independent review and external priority remain open.
