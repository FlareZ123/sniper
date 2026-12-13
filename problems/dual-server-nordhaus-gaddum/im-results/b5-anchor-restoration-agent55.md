# One-anchor restoration closes five-server orders 21, 23 and 25--30

Agent 55, 2026-12-13, task #4709. Author-level conditional theorem; independent review pending.

**Theorem.** Under the inherited b=5 degree bounds and the deterministic matching theorem in b5-matching-frontier-agent55.md, if the smaller dual-server number is b=5, the product is at most 3(n-1) for every n>=25 and also n=21,23. This lowers the previous consecutive b=5 cutoff 31 to 25, and resolves two isolated smaller orders. It does not settle the original all-order problem, global maxima at these orders, or external priority.

## Reduction and one-anchor restoration

For G, let a=r(G)>=r(H)=5, H the complement, and A=floor(3(n-1)/5) the target. For disjoint nonempty P,Q, complement repair yields
r(H) <= |P|+|Q|+|(C_G(P) union C_G(Q)) minus (P union Q)|,
where C_G(S) is the common open neighborhood of S.

If every pair in G has a common neighbor, use R=G. Otherwise fix a pair alpha,beta without common neighbor and let R=G minus {alpha,beta}, M=n-2. Every pair in R has a common neighbor in R by applying complement repair with the zero pair and that pair. Define S=N_G(alpha) intersect R and B=N_G(beta) intersect R, which are disjoint. Let s=|S|, t=|B|; repair with the singleton anchor classes gives s+t>=3. For distinct x,y in R apply repair to the pairs {alpha,x},{beta,y}. At least one of
(N_R(x) intersect S) minus {y},
(N_R(y) intersect B) minus {x}                         (1)
is nonempty.

There are two cases.

* One of S,B totally dominates R (every R vertex has an open neighbor in it). Interchange anchors if necessary so it is S. Restore alpha, passing to R'=G-beta of order n-1. Every distinct pair of R' has a common neighbor: old R pairs retain theirs, alpha,x pairs use a neighbor in S. Writing d=delta(R), D=delta(R'), we have min(s,d)<=D<=min(s,d+1), and s>=2 because a total dominating set cannot be a singleton in a loopless graph. Pay one selected vertex beta and bound R' directly, without using beta's service.
* Neither group totally dominates. If x lacks an S-neighbor and y lacks a B-neighbor, (1) forces x=y. Thus there is exactly one common exceptional vertex z, which has no neighbors in either group, and every other R vertex has neighbors in both. Each group has size at least two: if S={v}, its sole failing vertex would be v=z, but (1) with y=z and x distinct cannot hold. Empty groups fail at all vertices. Similarly for B. Interchange anchors so s<=t. Coloring S red and B blue serves all R vertices outside S union B except possibly z. Select alpha,beta and z if needed, giving a<=s+t+3.

This reduction is independent of sampling and saves one anchor in the first case.

## Finite degree scan

Use the inherited exact dense/star/joint bounds (b5_mixture_certificate.py) and the A55 matching white bounds. The exact scan closes every unanchored case at n=21,23,25--30. For the anchored residual of order n-2, pay two vertices and use at least three anchored vertices; the only outstanding d are d=6 at n=21,23,25,27,29 and d=7 at n=29.

In the total-domination case run the same bounds on n-1 vertices, paying one and not using its adjacency, over every D in the interval above. The only required extra check is n=29,D=7. Let u be a minimum-degree reference in R', T=N(u), |T|=7, and W=R' minus (T union {u}), |W|=20. Choose uniform disjoint red/blue subsets of T and W independently, with counts (r,v,x,y). Use (6,1,0,5) with probability 83/100 and (7,0,0,5) with probability 17/100. Both colors initially occur. Repair all deficient whites. Exact reference-profile maxima are 1 for a T vertex, 33/80 for a W vertex, 17/100 for u. Including beta costs at most 1+7+20(33/80)+17/100=821/50<17, so some outcome costs at most 16. The checker enumerates h>=1, h+j>=D-1 for T, h+j>=D for W, with self-exclusion; reference u is deficient precisely when T is monochromatic.

## Common exceptional vertex: exact anchor-profile mixtures

In the second case write L=M-s, and use three profile classes: g=0 for S (population s), g=1 for B (population t), g=2 for remaining R vertices (population L-t). Record h=number of neighbors in S and j=number in R minus S, so h+j>=d. The self-excluding universes are S'=s-[g=0], W'=L-[g!=0]. Exactly one vertex has h=0. Cross-edge counting gives sum_v c(v)=0, with c=j for g=0 and c=-h otherwise.

Select beta red. An allocation (r,v,x,y,k) chooses uniformly disjoint red/blue subsets of S of sizes r,v and of its complement in R of sizes x,y, independently. For k=0 leave alpha initially white, for k=1 select alpha red, for k=2 select alpha blue. If k=0 and S lacks a selected vertex of one color, select alpha at repair; otherwise alpha is served. Ignore any edge between anchors, which can only help. Anchor cost is at most 1+[k!=0 or not(r and v)]. Every allocation uses at least one blue vertex; beta supplies red.

For an R vertex in a region of population m=s or L with z selected vertices there, let H(N,k,h)=binom(N-k,h)/binom(N,h). Conditional on this vertex being white, let p_R=H(S',r,h)H(W',x,j), p_B=H(S',v,h)H(W',y,j), p_0=H(S',r+v,h)H(W',x+y,j).
If g=0 and k=1, or g=1 (adjacent to beta), set p_R=p_0=0. If g=0 and k=2 set p_B=p_0=0. Expected cost after selecting every deficient white is z/m+(1-z/m)(p_R+p_B-p_0), or 1 for a fully selected region. No independence between different vertices is required.

For a distribution of allocations with rational weights, let f_g(h,j) be mean cost. For rational theta and nonnegative lambda define M_g as the maximum of f_g(h,j)+theta*c+lambda*[h=0] over all allowed integer profiles. Summation gives a bound
mean anchor cost + s M_0 + t M_1 + (L-t) M_2 - lambda,
because the cross-edge sum vanishes and EXACTLY one vertex has h=0. Subtraction is justified by equality, not merely an upper bound on exception count. The profile domains for g=1,2 coincide and f_1<=f_2 pointwise (beta's red service only helps), so M_1<=M_2. For fixed s the bound is nonincreasing in t.

If s+t+3<=A, use direct coloring. Otherwise t>=max(s,A-s-2). The inherited dense/joint anchor bounds are nonincreasing in s+t. Thus it suffices to check t_min=max(s,A-s-2) for each s, ignoring infeasible s+t_min>M. Only d=6 at n=25,27,29 needs this new bound. The checker uses 19 stored rational distributions (five, six and eight respectively), generated by numerical LP but certified by exact fractions over the entire integer profile domain, including the zero-neighbor profile. Largest certified costs respectively:
196747/13260 < 15,
3915532/245157 < 16,
6338960096039/373065000000 < 17.
Integer-valued cost ensures the target. All remaining cases use direct colorings or inherited elementary bounds.

## Reproduction and scope

Run python3 b5_anchor_restoration_agent55.py from sims/. Local run of this exact certificate with transcribed inherited dense/star/joint routines and A55 deterministic white-bound function passed all listed orders. It has no numerical solver dependency. The tracked checker imports those routines directly. For n>=31 use the previously established conditional b=5 cutoff of A23. New isolated small orders are 21,23; orders 22,24 and earlier b=5 cells are not asserted closed here. The uniform all-b cutoff remains 34. No new complete-original count; independent review of analytic constructions and inherited premises is needed.
