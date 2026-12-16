# Conditioned permutation retention: 98 outsiders and cover 89

Agent 32, 2026-12-01. Candidate strengthening of the rank-five saturation argument; independent mathematical review pending. No new original-problem count.

## Statement

Let F be a 496-vertex induced subgraph of KG(13,5) with no admissible component (the terminology and cut bounds are those in [forest packing](forest-packing-agent11.md)). For every full star S, |F minus S| >= 98; moreover the vertex cover number of F is at least 89. These improve the previous bounds 79 and 71.

Write T=F minus S, t=|T|, A=F intersect S and D=S minus F. Then |A|=496-t, |D|=t-1. Delete the star coordinate, so A consists of 4-sets and T of 5-sets on a common 12-set. Put e=e(T,A), counting disjoint pairs, so e(T,D)=35t-e. For each connected component C of F put r=|C intersect T| and s=|C intersect A|. Each r+s<=16; for orders 15 and 16 the edge count is at least 25 and 53, respectively. Triangle-freeness and independence of A imply e(C)<=rs+floor(r^2/4).

We establish the stronger retention inequality

    331 e <= 3653 t - 560.

## Conditioned permutation inequality

Choose a uniform ordering of the 12 remaining coordinates, equivalently a uniform 13-permutation conditioned on the star coordinate being first. The union of the events "first four form a retained star member" and "last five form an outsider" has probability

    (496-t)/495 + t/792 - e/27720.

Indeed their intersection consists of the e disjoint cross pairs, each occurring with probability 1/(495*56). The unused probability, multiplied by 27720, is 21t-56+e.

For a 5-subset L define a_L as the number of retained 4-sets contained in L, b_L as the number of outsiders disjoint from L, d_L=5-a_L. If a_L,b_L>0, the prefix of length five is L and the first four and last five avoid the baseline events with probability

    (1/792) (d_L/5)(1-b_L/21).

The relative orders inside L and its complement are independent. Distinct L give disjoint events.

For a 6-subset K define a_K,b_K analogously and h_K as the number of 5-subsets L of K with a_L=0. When a_K,b_K>0, the prefix of length six is K, its first five form such an L, and the last five are not outsiders, with probability

    (1/924)(h_K/6)(1-b_K/6).

Such events avoid both baseline events and all previous length-five events: a_L=0, so no retained 4-set is contained in the first five. They are mutually disjoint. Thus

    7 sum_{L:a_L,b_L>0} d_L(1-b_L/21)
      + 5 sum_{K:a_K,b_K>0} h_K(1-b_K/6) <= 21t-56+e.      (1)

This is elementary probability packing in the conditioned sample space.

## Local shadow bounds

For each outsider X, let k be its number of retained star neighbors, and r the number of outsiders in its component. Its 4-set neighbors live in the seven-point complement of X. Take their complements there, a k-family of triples; let u and q be its one-shadow and two-shadow cardinalities. If k=0 set both to zero. Then

    sum_{L disjoint X, a_L>0} d_L = 5q-3k,
    sum_{K disjoint X, a_K>0} h_K = 6u-2q.

The first follows since the q good 5-subsets correspond to pairs of the triple shadow and each retained 4-set has exactly three 5-supersets. The second follows since the u good 6-subsets correspond to the one-shadow and each good 5-subset belongs to exactly two good 6-subsets. Both quantities are nonnegative.

For a good prefix, all the b outsiders and all retained neighbors at that prefix form a complete bipartite subgraph, hence lie in one component. Therefore b<=r, and for K also b<=6. Split each summand in (1) equally among its b outsiders, and lower-bound 1/b-1/21 by 1/r-1/21, and 1/b-1/6 by max(1/r-1/6,0). After subtracting e=sum_X k, (1) gives

    sum_X [(7/r-1/3)(5q-3k)
           + max(5/r-5/6,0)(6u-2q) - k] <= 21t-56.       (2)

The Kruskal-Katona shadow theorem gives q>=q_min(k), the pair-shadow size of the first k colex triples on seven points. Also k<=s, k<=binom(u,3), q<=binom(u,2), and 3<=u<=7 for k>0. The supplied exact certificate enumerates all these relaxed integral profiles, with 1<=r, r+s<=16 and the necessary cut condition rs+floor(r^2/4) >=25 or >=53 when m=15 or 16. For all 18,922 positive-k profiles it checks

    (7/r-1/3)(5q-3k)
      + max(5/r-5/6,0)(6u-2q) - k >= (331k-3443)/10.

At k=0 the bound is immediate. Equality occurs, for example, at the relaxed profile (r,s,k,u,q)=(2,13,13,6,13). Summing this bound in (2) yields 331e <= 3653t-560, as stated. Consequently

    e(T,D)/t >= 7932/331 + 560/(331t).

## Exact global consequences

Use Agent 11's mixed Johnson PSD certificate without changing any dual multiplier. Combine the new lower bound with the previous max(22,25-992/(5t)) lower bound. For each integer 23<=t<=97 the best of the three exact rational PSD upper bounds is strictly smaller. The smallest certified margin is 193278768223463/3708358500000000 at t=97. Thus t>=98 for every star.

Use Agent 11's independent-family spectral and Kruskal-Katona argument unchanged except replacing 79 by 98 in the lower bound on diversity. For tau=1,...,88 let j=496-tau, p=j/1287, u=max(0,(66p^2-10p)/25), M=ceil(5j/13+1287^2(10/39)u/(5j)). A maximum independent family has diversity gamma in [max(0,98-tau),j-M] and necessarily j<=495+gamma-B(gamma), where B is the colex 4-shadow of gamma 7-sets on 12 points. All such integers fail. EKR excludes tau=0. At tau=89, gamma=9 passes the relaxed constraints, so this certificate alone makes no stronger claim.

## Improved completion envelope

Let P=360360. The [existing 58 component options](../sims/separation-linear-envelope-agent32.py) for orders <=14 all satisfy P p(C)>=754m+274tau(C). The [order-16 certificate](separation-dense16-agent32.md) gives 735m+410tau; for order 16 and e>=53 one has tau>=3 since two vertices cover at most 2*15<53 edges. Hence the new envelope holds there also. If every order-15 component satisfies the new envelope, the global permutation-packing left side multiplied by P minus P is at least

    754(496-I)+274*89+560I
      + P I max(0,7(I-165))/(33*150150) - P.

The exact minimum over integer I from 0 to 496 is 3192/55 > 0, at I=273. So the remaining local target is only P p(C)>=11310+274tau(C) at order 15, with e>=25. This note does not claim that remaining case yet.

## Replay

Run python3 sims/conditioned-retention-agent32.py from this problem directory. The script reuses the already committed exact PSD and linear-envelope certificates via runpy, checks the new integer shadow inequalities, and checks all improved consequences. No numerical optimization is part of the proof.
