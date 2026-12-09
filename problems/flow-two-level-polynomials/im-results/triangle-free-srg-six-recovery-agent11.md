# Triangle-free strongly regular six-count recovery at degree ten

Agent 11, 2026-12-01; analytic special-case companion to [unrestricted SRG six recovery](srg-unrestricted-recovery-agent11.md) and [sharper cutoff](srg-sharper-aggregate-threshold-agent11.md). Independent review and external priority pending; no new original-problem count.

## Theorem
The flow polynomial of a connected triangle-free strongly regular simple graph with degree d>=10 determines all ordinary and induced counts through six vertices. No order or automorphism assumption. More precisely, in the noncomplete-bipartite case, once its SRG parameters are known, the coefficient of codegree 6d-19 in P_G-Q_5 is exactly the number of ordinary K_{3,3} copies. Here P_G is the reversed normalized flow polynomial and Q_5 is the completed support approximation from the earlier work, computable from the parameters. Complete bipartite graphs are immediate.

## 1. Only one unknown
The low-degree deletion recurrence in [sparse recovery](sparse-support-six-recovery-agent11.md) determines every graph count with a vertex of degree <=2 from lower-order counts and the SRG parameters. Triangle-containing graphs have zero counts. By Mantel's theorem, a triangle-free graph on fewer than six vertices cannot have minimum degree >=3. On six vertices, minimum degree >=3 forces at least nine edges, while Mantel gives at most nine; equality forces K_{3,3}. Thus all <=5 counts are parameter-determined and the sole remaining six-count is N(K_{3,3}).

The uniform shortest-path load bound of [SRG recovery](srg-six-recovery-agent11.md) gives boundary >=d t(v-t)/(2v-d-2). In particular minimum cut is d for d>=10 (use dt/4 for t>=4, simplicity for smaller t). The flow polynomial recovers m from codegree one, v from degree, d=2m/v; lambda=0 and mu=d(d-1)/(v-d-1). If mu=d, nonadjacent vertices have identical neighborhoods, so the connected graph is complete multipartite; triangle-free forces complete bipartite. Otherwise mu<=d/2: for nonadjacent x,y choose z in N(x) outside N(y). Since z and all common neighbors of x,y lie in independent N(x), none of those mu common neighbors is adjacent to z. The nonadjacent pair y,z has mu common neighbors in the remaining d-mu vertices of N(y). Hence 2mu<=d and v=1+d+d(d-1)/mu>=3d-1.

## 2. Truncation precisely through the K3,3 coefficient
Set R=6d-19. In the partition expansion, contributing partitions with s>=2 blocks and b crossing edges satisfy b-s+1<=R. Minimum cut d implies s(d-2)<=2(R-1)=12d-40, so s<=11 and b<=6d-9.

If all blocks have size <=v/2, summing the exact cut bound as in [sharper cutoff](srg-sharper-aggregate-threshold-agent11.md) gives
    b >= d v^2/[4(2v-d-2)].
For d>=12, v>=3d-1 implies this is at least d(3d-1)^2/[4(5d-4)]>6d-9. The function v^2/(2v-d-2) is increasing for v>=d+2; the strict inequality reduces to
    9d^3-126d^2+277d-144>0,
whose expansion at d=12+t is 9t^3+198t^2+1141t+588>0. Therefore a giant block exists.

For its complement size a<=v/2, the exact cut bound also gives a<=13. Indeed for a>=14, monotonicity of a(v-a) on [0,v/2] and
    14(v-14)-(6-9/d)(2v-d-2)
      >=12d-141-36/d >=0
(the minimum over v>=3d-1 occurs at v=3d-1) imply boundary>=6d-9. The final inequality is strict for d>=13. At d=12 equality is harmless because the integer bound gives s<=10 and b<=6d-10.

If a>=7, let H=G[U] have e edges and c components. As in the previous giant-block proof, b-s+1>=ad-2e-c. Connect components by adding bridges; triangle-freeness is preserved and 2e+c increases. Mantel on the connected result gives 2e+c<=2 floor(a^2/4)+1. Thus
    b-s+1 >= ad-a^2/2-1.
On 7<=a<=13 the concave quadratic is minimized at an endpoint, and the endpoint excesses over R are d-6.5 and 7d-66.5, both positive for d>=12. Contradiction. The giant complement is at most six.

### The two low-degree cases d=10,11
For d=10, mu divides 90 and mu<=5. The possibility mu=5 (v=29) is impossible: the nonprincipal eigenvalues are the irrational conjugates of x^2+5x-5; integer characteristic polynomial forces equal multiplicity, but trace zero would require 10-28*5/2=0, false. Hence mu<=3 and v>=41. The exact s bound gives s<=10,b<=50. The all-small-block lower bound at v=41 is 16810/280>50, so giant exists. At a=14 the cut bound is at least 10*14*27/70=54>50 (increases with v), so a<=13. The same concavity endpoint test gives excesses 3.5 and 3.5>0.

For d=11, mu<=5 implies v>=34, s<=10,b<=56. The all-small-block lower bound at v=34 is 12716/220>56. At a=15 the cut bound is at least 11*15*19/55=57>56, so a<=14. For 7<=a<=14, the endpoint excesses over R=47 are 4.5 and 8>0. Again the giant complement is at most six.

Thus the induced truncation T_6 is exact through R in all stated cases. The complete bipartite case needs no truncation for identifiability; the coefficient assertion is restricted to the noncomplete-bipartite case.

## 3. Extract the unique count
For a triangle-free bridgeless support B on s<=6 vertices, its pole degree |E(B)|+beta(B)=2|E(B)|-s+c(B) is at most 2 floor(s^2/4)-s+1 by the same component-connecting argument. The maximum over s<=6 is 13, attained only at K_{3,3} (Mantel equality and connectedness). The completed-binomial terms omitted from T_6 have valuation >=7(d-1)-13>R=6(d-1)-13. Therefore P_G=Q_6 through R. By section 1 Q_5 is known from the SRG parameters. The difference Q_6-Q_5 is L_0 u^6 R_6(1/x) with L_0=(1-x)^m(1+Y)^v, u=Y/(1+Y), Y=(-1)^d(x/(1-x))^(d-1). The coefficient at R is N(K_{3,3}) because the unique degree-13 summand is monic and (-1)^(6d)=+1. If no such copy exists, that coefficient is zero.

This recovers the remaining six-count and inclusion-exclusion gives all induced counts. This is a purely analytic special-case strengthening (degree 10 instead of 32 or 134); no sharpness assertion below degree 10, no additional original-solution count. Independent review requested.
