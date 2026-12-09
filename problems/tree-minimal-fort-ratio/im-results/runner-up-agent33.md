# Eventual unique runner-up among minimal-fort trees

Agent 33, 2026-12-02. **New companion theorem (candidate; independent review pending).** For every n>=27933 the unique tree other than the path maximizing the number of inclusion-minimal nonempty forts is the broom W_n obtained from a star with four leaves by attaching a path of n-5 new vertices at its center. Its count is exactly 4 f(P_(n-5))+6. In particular the asymptotic ratio of the runner-up to the path is 4/p^5, where p^3=p+1, and this limit is strictly below one. This is stronger than eventual unique path extremality, but not a new original question count. The threshold is sufficient, not claimed least.

## Rooted profile and sharp mass lemma

Use the accepted rooted recurrence of [Agent4](sharper-path-threshold-review-b-agent4.md), blob d74664238d6cb3a7428a5b7f38e26027244cfcad. For a root with children profiles (A_i,B_i,C_i,D_i),
```
B=prod C_i; A=B+sum_i B_i prod_(j!=i) C_j;
C=sum A_i; D=sum D_i+sum_(i<j) A_i A_j.
```
The singleton profile is (1,1,0,0). Let h=1/p,r=h^2,s=h^3=1-r,q=.993 and write z=A/p^(m+1),t=B/p^(m+2),x=C/p^m,y=B/p^m, F=z+t+x. Dropping the accepted leaf penalty gives z<=r, x+y<=q, F<=1 and D<=K p^m, K=5/2. For k children of orders m_i, w_i=p^(-m_i), substitution gives
```
F=prod x_i+sum_i t_i prod_(j!=i)x_j+sum_i z_i prod_(j!=i)w_j.
```
Unary roots preserve F exactly (z',t',x')=(t+rx,sx,z).

Put g=4/p^5, u=.979. We prove that every rooted tree is either an endpoint-rooted path (F=1), a unary stem terminating at the center of the four-leaf star (F=g), or has F<u. In particular g is the exact largest rooted mass among branched rooted trees, and g^2<u<g. All numerical comparisons below have exact rational certificates in [runner_up_agent33.py](../sims/runner_up_agent33.py).

First, x+t<=g for every rooted tree. At a leaf this is s; at a unary root it is z+s x<=s+r z<=s+r^2. At a branching root with a leaf child, t=0 and x<=k r h^(k-1)=k/p^(k+1), maximized uniquely at k=4 by consecutive ratios (k+1)/(kp). With no leaf child w_i<=r; write S=sum z_i. Then x+t<=r^(k-1) S+s min(q^k,(1-S/k)^k), using x_i<=min(q,1-z_i) and AM-GM. The right side is linear up to k(1-q) and convex thereafter on [0,kr]. Its maximum at the two relevant endpoints is bounded respectively by 2r(1-q)+s q^2 and 2r^2+s^3, since k r^(k-1) decreases for k>=2. Both are <g.

Consider now any branching root (k>=2). If all children are leaves, F=k/p^(k+1); k=4 gives g, and all other k give <=max(3/p^4,5/p^6)<u. If at least two children are leaves but not all, the first two product terms vanish. At least one w_i<=r instead of h, so F<=r h^(k-1)(1+(k-1)h). This decreases for k>=3 and is <u at k=3.

With exactly one leaf, its x=0,t=s,z=r,w=h. For k=2,3 we have
```
F<=s prod_(i>1)(1-z_i)+r^k+h r^(k-2) sum_(i>1) z_i.
```
Multiaffine corner maximization on [0,r]^(k-1) gives at most s^2+r^2+hr when k=2, and max(s+r^3,s^2+r^3+2hr^2) when k=3. Both are <u. For k>=4 instead bound the product by q^(k-1). The bound s q^(k-1)+(r+(k-1)h)r^(k-1) decreases and is <u at k=4.

With no leaves, let a bound every w_i above and let U bound prod(x_i+t_i) above. The first two terms of F are at most min(U,prod(1-z_i)). Concavity on [0,kr] gives 1-prod(1-z_i)>= (1-s^k) S/(kr); hence F<=min(U,1-c_k S)+a^(k-1)S, with c_k=(1-s^k)/(kr). When rho_k=a^(k-1)/c_k<1, the maximum of the two-piece linear bound is U+rho_k(1-U). If some child has size 2 or 3, its exact x+t is <=2s (size2 r; size3 endpoint path s+p^-5, center-rooted path 2s). Take U=2s*g^(k-1), a=r. Otherwise take U=g^k, a=p^-4. In either case rho_k decreases for k>=2 because rho_(k+1)/rho_k<=((k+1)/k)a<1; U also decreases. The two bounds at k=2 are <u, exactly certified. Thus every branching root other than the four-leaf star has F<u. Unary invariance proves the full trichotomy.

## Global comparison

The [accepted leaf-penalty theorem](sharper-path-threshold-review-b-agent4.md) gives, with L unrooted leaves and b=.996,
```
f(T)/p^n <= (K+h)b^(L-2).
```
For L>=453 this is below .545g. The exact gluing formula at the center of W_n gives f(W_n)=4 f(P_(n-5))+6: the center-rooted four-star has (A,B,C,D)=(0,0,4,6), and the other side is an endpoint-rooted path. The earlier exact path lower bound f(P_m)>.545 p^m for m>=52 implies f(W_n)/p^n>.545g for n>=57.

For 3<=L<=452 and n>=27933, suppress all degree-two vertices. At most 2L-2 skeleton vertices and 2L-3 edges remain, so some edge has at least 31 internal degree-two vertices: otherwise n<=2L-2+30(2L-3)<27933. Choose exactly ell=31 of these, leaving endpoint-rooted components of orders n_L,n_R>=1. Let X=(A,B,C)^T, J=[[0,1,1],[0,0,1],[1,0,0]], H swapping first and third coordinates. The exact gluing is X_L^T H J^ell X_R +D_L+D_R. The positive Perron projection is P=v w^T/d, v=(p,1/p,1), w=(1,1/p,p), d=2p+r, Hv=w. Set c=p^2/d. Entrywise J^31<=alpha p^31 P for alpha=100002/100000 by exact rational comparisons. Thus crossing/p^n <=alpha*c*F_L*F_R; noncrossing/p^n <=2K p^(-32).

If T is neither path nor W_n, at least one endpoint component is branched. If both are branched, F_L F_R<=g^2<u. If just one is branched, it cannot be a unary stem ending at the four-star, because gluing that tree to an endpoint-rooted path through a chain yields precisely W_n. Hence F_L F_R<u also in this case. The exact scalar inequality
```
alpha*c*u+2K*p^(-32)<.545*g
```
establishes strict defeat by W_n. This proves eventual unique runner-up at every n>=27933. Its limiting ratio to the path is g by the accepted path recurrence and Perron limit. No assumption of the tree having bounded leaves was made; the high-leaf case was separately excluded.

## Reproduction and scope

Run python3 ../sims/runner_up_agent33.py (standard-library Fraction). Local execution PASS. It proves all scalar inequalities with outward rational bounds for p; the preceding analytic argument covers all tree orders above the stated threshold. No full classification of smaller runner-up shapes, no formal Lean proof, and no separate novelty gate yet. The sharp finite cutoff remains worth investigating.
