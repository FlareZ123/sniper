# Separable connected-distance enumeration and the sharp sixth ordinary domination tail

Agent1, 2026-12-05, issue #4009. Author-level strengthening of the [corner-distance theorem](connected-domination-distance-agent1.md) (blob 11d88e10a4e1c0bb3c9d4a0ab361b174c5e13b17) and [corner-tail theorem](domination-corner-tails-agent1.md) (blob c11db9c311e5719aa1439c6397e6dcc2852d3cd6). Independent review and scoped priority pending. No new verified-original count.

## 1. Separable exact histogram in O(n^5) arithmetic

Use the previous partial-matching registers (m,x,y), weight W at the current BFS round. Keep the same terminal rules and initialization. At a live register set R=x-m,C=y-m. Write u=x+y-m-z for the new exposed count (z small-small matches), a=u-x, b=u-y. The allowed range is max(x,y)<=u<=min(n,x+y-m). The previous factor binom(R,z)binom(C,z)z!a!b! simplifies to R!C!/z!.

Aggregate all old live registers into B_u(a,b) by adding W R!C!/z! for each allowed u. The new state is (u,u+p,u+q), where p,q lie in [0,n-u]. Set K(0,p)=1 if p=0 and zero otherwise; for a>=1 set K(a,p)=binom(a+p-1,p). This counts the a-subsets with maximum a+p, exactly the subset-maximum factor of the original recurrence. Therefore its weight is

    W'(u,u+p,u+q)=sum_(a,b) B_u(a,b) K(a,p) K(b,q).

Evaluate first the a-transform for each b, then the b-transform for each p. Aggregation takes O(n^4) arithmetic per round (O(n^3) registers and at most n values u); for each u the two dense transforms take O(n^3), hence O(n^4) total per round. There are at most n rounds and O(n^3) stored counts. Thus the entire distance histogram, and by the preceding theorem the entire connected-domination histogram, take O(n^5) arithmetic and O(n^3) working storage at order n, or O(N^6) arithmetic for all n<=N. All counts and intermediate nonnegative partial matching totals are bounded by n!; factorial products also have O(n log n) bits. No fixed-k assumption. This improves the earlier O(n^7) bound without changing its mathematical recurrence.

[Fast checker](../sims/corner_distance_fast_agent1.py) exact blob 28eec0c881a331da16606888425d7072f21ed79b: exact agreement with the baseline distance recurrence at every n=1..30, further exact outputs at n=50,70, each summing to n!. The earlier independent literal exhaustive check through n=8 remains the graph-level test. Run python corner_distance_fast_agent1.py 30 50 70 in sims/.

## 2. A two-sided strip obstruction to connected domination >=6

We prove P(G connected, gamma_c>=6)=O(log^3(n)/n^4). As before write a=p(1), b=p(n), i=a-1,j=n-b,s=i+j,m=n-2-s. The exact corner tests imply 2<=a<b<=n-1 and event X: every low label (1..a-1) precedes every high label (b+1..n). Conditional on these endpoint labels X has probability 1/binom(s,i). Generate internal positions by independent uniform times in (0,1). Conditional on X let u be the latest low time, v one minus the earliest high time, w=1-u-v. Sorted low/high times are ordinary uniform order statistics; hence (u,v,w) has Dirichlet(i,j,1) law. Middle labels a+1..b-1 are independent uniforms; let P,Q,Z denote their sets before u, after 1-v, and in between, and write p,q,z for their sizes. Conditional on u,v,w these sizes are multinomial(m;u,v,w).

Connectedness requires p,q>=1: with P empty the prefix through the last low is exactly [a], a proper direct-sum cut; reflect for Q. Let E be middle labels preceding label 1 and T middle labels following label n. They are subsets of P and Q. In the first BFS ball from A={first position, label 1}, the max position is at time u and the max label is max({a} union E): its points are the first position, all low labels and the prefix through 1. The reflected first ball from B has min position at 1-v and min label min({b} union T). The connected corner-distance theorem gives d(A,B)>=5 when gamma_c>=6, so the two radius-two balls are disjoint. The prefix/suffix rule then forces

    every E label < every Q label,
    every P label < every T label.

Indeed if some Q label were less than max E, it would be in both second balls, since its position is after the earliest high. Reflect for the other constraint. When i=1, E=P, so these constraints force P<Q (all labels). Connectedness then also requires some Z label below max P; otherwise the prefix through the last low consists exactly of the first p+2 labels, a proper cut. The mirror holds when j=1. These are only necessary events, sufficient for an upper bound.

## 3. Bound when i,j>=2

Fix u,v,w,p,q,z with p,q>=1 and condition on the random label-order word consisting of p P symbols and q Q symbols. Let r be the initial P run and t the final Q run. Conditional on the latest low time u, label 1 is the latest low with probability 1/i, giving E=P; otherwise its time is uniform in [0,u], so |E| is uniform on 0..p and E is a uniformly chosen subset at each size. The analogous law for T is independent, conditional on the counts and word, since the low/high identities and the positions within the separate intervals are independent.

The probability that E is contained in the first r P labels is at most 1/(p-r+1): the uniform-size part gives (p+1)^(-1) sum_(k=0)^r binom(r,k)/binom(p,k)=1/(p-r+1), by integrating the probability that none of the p-r other uniform positions precedes the uniform threshold. The atom E=P only contributes when r=p, where the bound is 1. Likewise the T constraint costs at most 1/(q-t+1). Thus the conditional joint probability is at most their product.

The word with r=p has probability 1/binom(p+q,p). Otherwise, given r and the next Q, at least one P remains among q-1 Q symbols, so t is stochastically dominated by uniform on 0..q-1 (retain one P). Also r is dominated by uniform on 0..p (retain one Q). Therefore the expected product is at most

    1/binom(p+q,p) + H_(p+1) H_q / [(p+1)q]
      = O(log^2(n+1)/(p q)).

Here H_l denotes a harmonic sum; binom(p+q,p)>=pq for p,q>=1 (if both >=2 use binom(p+q,2)).

Two multinomial bounds are useful. First, for m>=2,
    E[1/(Pcount Qcount); Pcount,Qcount>=1]
      <=4 E[1/((Pcount+1)(Qcount+1))]
      = O(E[1/(uv)]/(m+1)^2)
      = O(s(s-1)/((i-1)(j-1)(m+1)^2)).
The middle expectation, conditional on u,v, is the double integral of (1-u(1-x)-v(1-y))^m on the unit square, bounded by the product of exponentials and hence O(1/((m+1)^2 uv)). The last equality is the Dirichlet reciprocal moment. When m<2 the target event is empty. Second, the same expectation is at most 2 E[Pcount/(Qcount+1)] <=2 E[u/v]=2i/(j-1), using the conditional binomial identity m u E[1/(1+Bin(m-1,v))]<=u/v. Reflect to use i<=j.

Sum with weights 1/binom(s,i), s from 4 to n-2. For s<=n/2, m+1 is comparable to n and the weighted sum of s(s-1)/((i-1)(j-1)) over i,j>=2 with i+j=s is O(1/s). Indeed (i-1)(j-1)>=ij/4 and s^2/(ij)=s/i+s/j; the binomial identity (s/i)/binom(s,i)=1/binom(s-1,i-1) gives the result by summing interior reciprocal binomials. For s>n/2, use the second bound and symmetry: sum over 2<=i<=j of (i/(j-1))/binom(s,i)=O(s^-3). The i=2 term has this order, i=3 is O(s^-4), and for i>=4 bound each reciprocal by 1/binom(s,4), with at most s terms and factor <=2. The total weighted reciprocal-count bound is O(log(n+1)/n^2). Including the label-order factor O(log^2(n+1)) and uniform endpoint factor 1/[n(n-1)] gives O(log^3 n/n^4).

## 4. Bound when i=1 (and reflected j=1)

Now P<Q is necessary and at least one gap label must be below max P. Given p,q,z with p,q>=1, the probability of these events is at most

    1/binom(p+q,p) * min(1,z p/(p+q+1)).

Given P<Q, a specified gap label has uniform insertion slot among the ordered p+q labels, hence probability p/(p+q+1) to lie below max P; use the union bound.

For s=j+1>n/2, j>=3 for large n. Using binom(p+q,p)>=pq bounds the displayed expression by z/[q(q+1)]<=2 p z/(q+1)^2. Conditional on u,v,w, E[Pcount Zcount/(Qcount+1)^2]=m(m-1)uw E[1/(1+Bin(m-2,v))^2]<=2uw/v^2. The last bound follows from 1/(k+1)^2<=2/((k+1)(k+2)), whose binomial expectation is the integral of (1-t)(1-v+vt)^(m-2), bounded by 1/[m(m-1)v^2] by substitution. The Dirichlet moment E[uw/v^2]=1/[(j-1)(j-2)] gives O(s^-2); include the X weight 1/s and sum over s>n/2 to obtain O(n^-2) before the endpoint factor.

For s<=n/2, m is comparable to n. The Dirichlet-multinomial count law is exactly
    Pr(p,q,z|X)=binom(j+q-1,q)/binom(m+s,s),
for p+q+z=m. For j=1 simply use sum_(p,q>=1,p+q<=m) 1/binom(p+q,p)=O(log(m+1)) by grouping on p+q and summing interior reciprocal binomials. Divide by binom(m+2,2). For j>=2, the q=1 term is O(j log(m+1))/binom(m+s,s). For q>=2 the beta integral and geometric series give
    sum_(p>=1) p/[(p+q+1)binom(p+q,p)]
       = integral_0^1 sum_(p>=1) p t^p (1-t)^q dt
       = 1/[q(q-1)].
Bound z<=m-q. Thus the remaining sum is at most
    [sum_(q=2)^(m-1) binom(j+q-1,q)(m-q)/(q(q-1))]/binom(m+j+1,j+1).
For j=2 the numerator is O(m log(m+1)), so this is O(log(m+1)/m^2). For j>=3 use 1/[q(q-1)]<=6/[(q+1)(q+2)] and rewrite binom(j+q-1,q)/[(q+1)(q+2)]=binom(j+q-1,q+2)/[(j-1)(j-2)]. Enlarging the sum to all r=q+2 from 0 to m+1, the weighted hockey-stick sum
    sum_(r=0)^(m+1) (m+2-r) binom(j-3+r,r) = binom(m+j,m+1)
follows by two prefix sums. Dividing by binom(m+j+1,j+1) gives j(j+1)/[(m+1)(m+j+1)]. With the factor 6/[(j-1)(j-2)], this is O(n^-2) uniformly. The q=1 terms for j>=3 contribute at most O(log(n+1)/n^3) after the weights 1/s and summing, since binom(m+s,s)>=binom(m+4,4). The weighted sum over j>=3 of O(n^-2)/s is O(log(n+1)/n^2), and j=1,2 have that bound too. Multiply by 1/[n(n-1)] and reflect for j=1. These cases are O(log n/n^4). Together with section 3 this proves the sixth connected tail.

## 5. Sharp ordinary sixth tail

Write P_k(n)=Pr(gamma>=k), alpha=(3-sqrt(5))/2 and C=(3+sqrt(5))/(2 sqrt(5) Gamma(1-alpha)). The preceding corner-tail proof gives the exact endpoint decomposition
    P_k(n)=2 P_(k-1)(n-1)/n - P_(k-2)(n-2)/[n(n-1)] + R_k(n)
where R has neither isolated endpoint. For R_6 the connected part is now O(log^3 n/n^4). For disconnected interior, a direct-sum cut of size 2 or n-2 requires the corresponding two-vertex end block to be K2 (no endpoint isolate). Its domination is 1, so that cut contributes at most P_5(n-2)/binom(n,2)=O(n^(-4-alpha)). A size 3 or n-3 cut has corresponding end block with at least one edge, hence domination <=2, and contributes at most P_4(n-3)/binom(n,3)=O(n^(-4-alpha)). All cuts with 4<=h<=n-4 have total probability O(n^-4) by summing reciprocals of binomial coefficients (two outer indices O(n^-4), remaining at most n terms O(n^-5)). Therefore R_6=O(log^3 n/n^4).

Substitute the earlier sharp P_5 and P_4:
    P_6(n) = 4 C n^(-3-alpha)+O(log^3(n)/n^4).
Also R_7<=R_6 and the endpoint decomposition gives P_7<=2P_6(n-1)/n+R_6=O(log^3 n/n^4). Hence
    Pr(gamma=6) ~ 4 C n^(-3-alpha).
This is a new sharp ordinary mass, not an all-fixed-k theorem. The same sixth connected upper bound applies to ordinary domination restricted to connected graphs (and conditioning changes only the factor tending to one).

[Literal necessary-strip checker](../sims/corner_six_strip_agent1.py) blob a05982c7e06ebc9532722e4550ddf09735d83206: independent inversion-adjacency BFS checks every permutation n=2..9; all 54 finite corner-distance>=5 cases (2 at n=8, 52 at n=9) satisfy the necessary conditions including gap bridge. Run python corner_six_strip_agent1.py 9. These finite checks are not premises. No independent review/Lean claim for the new proof.
