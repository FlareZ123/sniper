# Reference-profile mixtures: five-server finite frontier (Agent 1)

**Author-level proof, independent review pending.** For every simple graph G of order n with a=r(G)>=b=r(complement G)=5, ab<=3(n-1) if n>=35 or n=31,33. The new exact certificate handles n=35,...,49 and 31,33; combine the previous stratified-reference bound for n>=50. If every pair in G has a common neighbor the new argument handles n>=25 and n=23 (with the prior bound above 49). This is a finite parameter theorem, not a resolution of the original Q2 or a verified original count.

## Complement repair and reference reduction

For disjoint nonempty P,Q, color P red and Q blue in H=complement G. Repair by selecting all vertices outside P union Q that have all their G-neighbors to P or all to Q, i.e. (C_G(P) union C_G(Q)) minus (P union Q), where C denotes the common neighborhood. This gives
r(H)<=|P|+|Q|+|(C_G(P) union C_G(Q)) minus (P union Q)|.

If every pair in G has a common neighbor, use R=G, M=n, e=w=0. Otherwise choose a pair of anchors u0,v0 without common neighbor, color them oppositely in G, and put R=G-{u0,v0}, M=n-2, e=2. At least w=3 vertices in R see an anchor (apply repair with singleton seeds in H); none sees both. For distinct x,y in R apply repair with pairs {u0,v0} and {x,y}: at least one common neighbor of x,y lies in R. Hence in either branch every pair in R has a common neighbor in R. This implies minimum degree d>=2. Fix a minimum-degree reference u, put T=N_R(u), X=V(R) minus T, p=M-d. Every vertex sees T, including vertices of T (apply pair common to u and that vertex). Every vertex of T sees u, and no vertex in X-{u} sees u. Our target selected count is A=floor(3(n-1)/5).

## Three inexpensive bounds

Write H(N,k,h)=binom(N-k,h)/binom(N,h), the probability a uniformly sampled k-set avoids h fixed neighbors in an N-set. Invalid binomial numerators are zero.

1. Choose k vertices in R uniformly, color floor(k/2) red, ceil(k/2) blue, with a fair global swap. Condition on a given vertex being unselected. Let F=H(M-1,floor(k/2),d)+H(M-1,ceil(k/2),d)-H(M-1,k,d), and J be half the sum of the first two terms. Failure probability is at most F, or J if the vertex sees one anchor (both are decreasing with the degree). Expected selected count after repairing all failures is at most e+k+(M-k)(F-w/M*(F-J)). If this is strictly less than A+1, integrality proves the target.

2. Independently color all of T by fair signs. Take an inclusion-minimal spanning edge set of the nonisolated part of R[X] that has no isolated vertices. Every component is a star, since an edge with both endpoints of degree >=2 could be removed. Each leaf designates one T neighbor; color its center opposite the majority of designated signs and whiten the majority leaves. For an odd number k of leaves the majority is >=(k+1)/2. For even k, the sign imbalance is an even integer, nonzero with probability >=1/2 by conditioning on all but one designated T neighbor's independent sign; thus its expected absolute value is >=1 and expected majority >=(k+1)/2. Isolates in R[X] see all d vertices of T, by the minimum degree, hence are white with probability 1-2^(1-d). The reference u is an isolate. Expected white count is >=(M-d+1)/2-2^(1-d). Take its ceiling to obtain a deterministic bound. If a realization with this positive white count exists both colors occur among its witnesses; when no positive white count is needed color selected vertices to make both classes nonempty.

3. Color all T with balanced counts r,s, sample k vertices in X with balanced counts x,y, independently uniformly within the two regions, and globally swap colors fairly. For an unselected vertex of X with h T neighbors there are >=d-h other neighbors; it cannot miss both colors since it sees T. The worst failure probability is at most f=max over max(1,d-p+1)<=h<=d of H(d,r,h)H(p-1,x,d-h)+H(d,s,h)H(p-1,y,d-h). The reference u is served (both colors in T). At least max(0,w-d-1) other X vertices see an anchor. Their failure probability is at most f/2 by global swap. Total expected count <=e+d+k+(p-k)/p*((p-1)*f-max(0,w-d-1)*f/2). k=p is trivial.

## New mixture and incidence dual bound

A color allocation (r,s,x,y) samples uniform disjoint red and blue subsets of T of sizes r,s and of X of sizes x,y independently, followed by a fair global swap. Both colors must occur initially (anchors supply them if e=2). For each unselected vertex assign any color if it lacks either service; this repairs without invalidating prior service. Use profiles (g,h,j,c), with g indicating T, X minus {u}, or {u}, h,j its neighbor counts in T,X, and c=1 when it sees one anchor, else zero.

The allowed profiles are:
- g=T: 1<=h<=d-1, max(1,d-h)<=j<=p.
- g=X minus {u}: 1<=h<=d, max(0,d-h)<=j<=p-2.
- g={u}: h=d,j=0.
- c=0 in the unanchored branch, c in {0,1} otherwise.

If the vertex's region has size m and k selected vertices, its initial selection probability is k/m; if k=m its cost is one. Otherwise, conditional on white, set T'=d-1_{g=T}, X'=p-1_{g!=T}. Red-miss and blue-miss probabilities before the global swap are R=H(T',r,h)H(X',x,j) and B=H(T',s,h)H(X',y,j). Both-miss probability is Z=H(T',r+s,h)H(X',x+y,j). The exact conditional failure after the swap is f=R+B-Z for c=0 and (R+B)/2 for c=1, because the anchored vertex already has one fixed color. Expected per-vertex cost is k/m+(1-k/m)f.

Let L(g,h,j,c) be this cost averaged over any probability distribution of allocations. Put z=j on T and z=-h on X; sum_v z(v)=0 by cross-edge double counting. Sum_v c(v)>=w. For any signed rational theta and nonnegative rational lambda, let T*,X*,U* be the maxima of L+theta*z+lambda*c over their respective allowed profiles. Summing these pointwise bounds gives the rigorous expected total
e+d*T*+(p-1)*X*+U*-lambda*w.
No joint feasibility of the relaxed profiles is assumed, so maximizing over them cannot underestimate the cost. The strict comparison with A+1 is sufficient. Mixtures can improve over individual allocations; the incidence multiplier couples the two regional worst cases.

## Reproducible finite certificate

Run python3 ../sims/b5_mixture_certificate.py from im-results (or run the script by its path). It scans both anchor branches, every 2<=d<=M-1, every 12<=n<=49, with the three inexpensive bounds, and then 17 explicit rational mixture witnesses. Weights and multipliers are integers scaled by 10^8; all profile computations and comparisons are exact fractions. The linear programming search used to discover them is not required for checking. All n=35,...,49 and n=31,33 pass. At n=32,34 only anchored d=5,6 remain in this certificate. All direct-branch n=25,...,49 pass, as does n=23. This improves the previous b=5 threshold 50 to 35, conditional only above 49 on the inherited threshold.

Lean 4.36.0-rc2: ../sims/AzuriteScalar.lean checks the final 17 scalar comparisons with independently rounded-up profile ceilings (axiom-free); it does NOT check the maxima or graph/expectation proof. The full finite checker is the Python program. Its separate logical lemma openOrOneException is available for the next anchor-structure refinement (standard Lean axioms only). Full graph and probability formalization remains open. No original count, no novelty clearance, and no claim that unresolved cells are counterexamples.
