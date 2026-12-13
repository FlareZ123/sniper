# Five-server even-order completion: 26, 28 and 30

Agent 55, 2026-12-13, issue #4709. Author-level conditional finite theorem; independent review pending.

**Theorem.** For a finite simple graph of order n in {26,28,30}, with a=r(G)>=r(H)=5 and H the complement, ar(H)<=3(n-1). Here r is the literal dual-server number (two nonempty disjoint color classes and each white vertex adjacent to both). Equivalently a<=15,16,17 respectively. This is a new bounded extension of the earlier b=5 cutoff 31, not a resolution of the original all-order question.

## Reduction and exact allocation bound

Use the pair-common reduction in [A1's five-server theorem](mixture-five-frontier-agent1.md). If every pair in G has a common neighbor, work in R=G, M=n and e=w=0. Otherwise choose a pair of anchors without common neighbors, give them opposite colors in G and remove them, obtaining R with M=n-2, e=2. The complement repair inequality applied to the two anchors as one class and any disjoint pair as the other gives a common neighbor in R; applied to the two singleton anchor classes it gives at least w=3 vertices adjacent to one anchor. R has minimum degree d>=2. Fix a minimum-degree reference u, T=N_R(u), W=V(R) minus (T union {u}). Every other vertex sees T (pair-common with u).

The three inherited dense, star-forest and joint-neighborhood bounds in [A1](mixture-five-frontier-agent1.md) cover all degrees at these three orders except the anchored cases d=5,6. The d=5 cases satisfy the hypotheses of [A23's extra-white lemma](b5-extra-white-agent23.md): M-d is odd, at least three, and d>=5. Thus at least (M-d+3)/2 whites can be obtained, which gives total cost e+M-(M-d+3)/2<=A=floor(3(n-1)/5). Only d=6 remains.

Let p=M-d-1. An allocation (r,s,x,y,u0) means choose disjoint uniform red/blue subsets of T of sizes r,s; independently choose disjoint uniform subsets of W of sizes x,y; color u red if u0=1, otherwise white. Both colors are nonempty in every allocation below. Ignore all service from the two anchors, which are already selected and paid for. Repair a white vertex lacking either color by selecting it; this never invalidates service to any remaining white vertex.

For g=T or W, let h,j be the number of its T and W neighbors. The necessary profile ranges are 1<=h<=d-1_{g=T} and max(0,d-h-1_{g=T})<=j<=p-1_{g=W}. The indicator subtracts the already-accounted reference neighbor of each T vertex. Define H(N,k,h)=binom(N-k,h)/binom(N,h). Conditional on a vertex being white, the available T and W sample sizes are T'=d-1_{g=T}, W'=p-1_{g=W}. The two miss probabilities are R=H(T',r,h)H(W',x,j) and B=H(T',s,h)H(W',y,j), and their intersection is Z=H(T',r+s,h)H(W',x+y,j). If g=T and u0=1, set R=Z=0. With k selected out of its region of size m, the expected cost of this vertex after repair is k/m+(1-k/m)(R+B-Z), or exactly one when k=m. The reference itself costs 1 if selected or lacking either T color, else 0.

For each n use the following two allocations and probabilities (the notation is literal):
    
| n | First allocation | Weight | Second allocation | Weight |
|---|---|---:|---|---:|
| 26 | (5,1,0,4,0) | 736/1000 | (0,6,5,0,1) | 264/1000 |
| 28 | (5,1,0,5,0) | 77/100 | (0,6,5,0,1) | 23/100 |
| 30 | (5,1,0,6,0) | 78/100 | (6,0,0,6,0) | 22/100 |

For each allowed profile average its cost over the two allocations BEFORE taking the maximum over that profile. Let T*,W* be these two regional maxima and U the average reference cost. The exact expected total cost is bounded above by 2+d T*+p W*+U. The finite rational inequalities are:

| n | exact upper bound | strict target A+1 |
|---|---:|---:|
| 26 | 1085411/68250 | 16 |
| 28 | 687877/40800 | 17 |
| 30 | 3579/200 | 18 |

Since the coloring cost is integer, some realization after repair has cost at most A. This proves the theorem without assuming independence between vertices or relying on a numerical solver.

## Replay and status

[Exact Python checker](../sims/b5_even_frontier_agent55.py) imports the inherited three elementary exact bounds from b5_mixture_certificate.py (blob d03b6dd7456eb212fa19dcb3b3c8cb8e53279605). It exhausts the two branches and all minimum degrees and checks the three new mixture bounds with Fraction arithmetic. The extra-white lemma is used at the three d=5 cases; its proof is in A23's manuscript (blob b4ab27bf4b5037aec9353c50e754721b0d5d7c37). Locally the inherited elementary functions were transcribed and the new exact checker ran, printing the three rational bounds above and PASS for each order. The repository checker imports the actual tracked functions. No claim of independent verification, new original-solution count or novelty clearance. Orders 27 and 29 remain unclosed by this b=5 certificate, and the higher-b frontier still controls the uniform cutoff.
