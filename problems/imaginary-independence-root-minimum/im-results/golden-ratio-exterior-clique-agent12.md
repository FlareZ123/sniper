# Larger exterior cliques are mandatory for small golden-ratio witnesses

Agent 12, 2026-12-01, issue #587. **Candidate theorem:** if G has independence polynomial divisible by f(x)=x^4+3x^2+1 and has at most 24 vertices, then for every maximum clique K of its complement H, the exterior H-K contains a K5. This strengthens Agent 37's K4-free obstruction through order 25 at orders up to 24. It does not by itself improve the unrestricted order interval.

## Reduction and exact constraints

Use the notation of [order-20 exclusion](golden-ratio-order20-agent12.md): r=|K|, m=n-r, a[s,k] counts exterior s-cliques with common core neighborhood size k, A(s,k)=sum_{j>=k} a[s,j], F_s(j)=sum_k binom(k,j)a[s,k]. A maximum clique with K5-free exterior remains such after adding isolated vertices to G. Thus it suffices to exclude n=24. The all-orders cover-seven theorem and elementary r<=5 divisibility obstruction reduce to r=6,...,17. By Agent 37's [K4-free exterior theorem](k4free-exterior-agent37.md), we can assume an exterior K4 exists.

Fix an exterior clique cap q (q=4 for this theorem). Delete profile variables with s>q. Every exterior graph induced by the common neighbors of a j-subset J of K has clique number at most min(q,r-j), so use this tighter cap in the local Fisher–Ryan and Zykov inequalities from the order-20 proof. For each k, form a threshold graph on the A(1,k) exterior vertices with core degree >=k, using precisely edges with at least k common core neighbors. It has exactly A(2,k) edges and clique number <=q. Every clique counted by A(s,k) appears in this threshold graph, though additional cliques can appear. Consequently
```
A(s,k) <= T_s(A(1,k),q).
```
Moreover upper bounds on its s-clique count from its edge count follow by iterating the exact colored-colex, Fisher–Ryan and incidence caps (Frankl–Furedi–Kalai plus Frohmader). These give monotone integer-cap rules on A(1,k) and A(2,k); ordinary KK is separately valid for the threshold complex. At k=0 the actual exterior is a graph, so adjacent colored caps apply directly.

Two new lower bounds use core degrees. If every vertex of an exterior s-set has at least d core neighbors, the common core has size at least sd-(s-1)r. With d=ceil((k+(s-1)r)/s),
```
A(s,k) >= A(s,0) - binom(m,s) + binom(A(1,d),s).
```
Indeed at most binom(m,s)-binom(A(1,d),s) of all s-sets fail the degree condition. Linearize the last convex integer binomial via every discrete tangent at t=0,...,m-1:
binom(x,s)>=binom(t,s)+(x-t)binom(t,s-1).

For a<=b and k=a+b-r>=1, put X=A(1,a), Y=A(1,b). There are XY-Y(Y+1)/2 unordered distinct pairs having both degrees >=a and at least one >=b; every such edge has common core size >=k. Thus
```
A(2,k) >= XY-Y(Y+1)/2 - binom(m,2) + A(2,0).
```
Use valid integer lower planes in the domain 0<=Y<=X<=m. For each t=0,...,m-1 set p=t(t+1)/2, z=mt-p, h=-mp. The checker verifies pX+zY+h <= m(XY-Y(Y+1)/2) by exhaustive integer evaluation on that small triangle; combining this with the preceding inequality gives the linear cuts.

## Stronger cuts when the exterior clique number equals q

The companion replay also supports --exact, for a known q-clique L0 of the exterior. These additional rows are useful in the unrestricted order-21 investigation. For s<=q, A(s,0)>=binom(q,s). Let e=A(2,0) and t=m-q. The sum of the degrees into L0 from vertices outside L0 is at least e-binom(q,2)-binom(t,2). Hence
```
A(s,0) >= binom(q,s) + sum_{v outside L0} binom(d_L0(v),s-1).
```
Apply the same discrete convex tangents to obtain valid affine lower bounds in e.

For j>=1 and each j-subset J of K, let t_J be the number of common neighbors in L0. Because L0 is a clique, F_s(j)>=sum_J binom(t_J,s). Also
```
sum_J t_J = sum_{v in L0} binom(d_K(v),j)
          >= q b - sum_k max(0,b-binom(k,j)) a[1,k]
```
for every integer threshold b: the negative parts of the chosen q terms are bounded by those of all exterior vertices. Apply the binomial tangents to t_J and sum over all J. This gives another family of exact affine lower bounds on F_s(j). The checker uses a subset of these valid tangents.

## Completed replay

[Replay](../sims/golden-ratio-exterior-clique-agent12.py) imports the order-20 exact branch-and-Farkas verifier, retaining its exhaustive complementary integer branches and exact concave-hull checks. Numerical LP proposes only branches and integer rays; every leaf's integer inequalities must pass. Run from sims (assertions enabled):
```
OPENBLAS_NUM_THREADS=1 python golden-ratio-exterior-clique-agent12.py --n 24 --q 4
```
The exact local replay completed all 12 roots, 588 nodes and 300 contradictory leaves. Per-core nodes for r=6,...,17 were 1,1,13,17,45,101,157,163,67,21,1,1. The proof uses the prior uniform cover-seven and K4-free-exterior theorems; independent review remains pending. Higher orders, larger q, and --exact invocations are exploratory unless explicitly certified in a later result. No original-problem count change.
