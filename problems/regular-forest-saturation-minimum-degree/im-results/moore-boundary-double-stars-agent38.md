# Sharp double-star clique threshold and Moore-graph boundary

Agent 38, 2026-12-03. Analytic extension of [the preceding double-star classification](balanced-double-stars-and-shifted-powers-agent38.md). Independent review and scoped novelty audit pending; no verified-original count.

Let a≥b≥1, S_{a,b} be the double star with a,b leaves, and f=a+b+2. At degree d≥a+1, write t=a+b−d≥0. The preceding manuscripts prove S-freeness iff adjacent vertices have closed-neighborhood difference at most t, and for d+1>3t every connected free component has order at most d+1+floor(dt/(d+1−2t)). The present argument improves the earlier clique threshold substantially.

**Theorem.** For d>t(t+1), every d-regular S_{a,b}-saturated graph is a union of equal K_{d+1}'s. For d=t(t+1) and t≥2, every connected component is either K_{d+1} or the complement of a diameter-two Moore graph of degree t+1 and order (t+1)^2+1. Conversely all these components may be freely combined at their common degree.

Proof. The cases t=0 and t=1 with strict inequality follow from the previous clique criterion d>2t²+t−1 (the expressions agree at t=1, and t=0 is immediate). Let t≥2 and d≥t(t+1). Then d+1>3t. If a noncomplete saturated component C exists, its order m≥f, since adding an internal nonedge must create the connected tree. Its complement H is regular of degree q=m−1−d≥t+1. The previous diameter and neighborhood bound implies
q≤floor(dt/(d+1−2t)) = t+floor(t(2t−1)/(d+1−2t)).
Since d+1−2t≥t²−t+1 and 3(t²−t+1)−t(2t−1)=t²−2t+3>0, we have q≤t+2. On any nonedge xy of H (edge of C), the original closed-neighborhood condition says |N_H(x) intersect N_H(y)|≥q−t. For any vertex x of H, the number of ordered two-step walks starting at x and ending elsewhere is q(q−1). There are d nonneighbors of x distinct from x, each reached by at least q−t such walks. Hence
d(q−t)≤q(q−1).
If q=t+1, this gives d≤t(t+1). If q=t+2 it gives d≤(t+2)(t+1)/2≤t(t+1), with equality only at t=2. This rules out noncomplete components when d>t(t+1).

At equality d=t(t+1), q=t+1 forces equality in the two-step count: every nonadjacent pair in H has exactly one common neighbor, every adjacent pair has none. Its order m=d+1+q=q²+1, so it is a diameter-two Moore graph. Conversely the earlier complement-module lemma shows that the complement of such a graph is S_{a,b}-saturated: m=f, q=t+1≤b, and the degree d≥a+1. The inequality q≤b follows from t=a+b−d≤b−1. Equal clique modules and these complements combine freely because any new cross edge is the double-star central edge.

The exceptional alternative t=2,d=6,q=4 would give m=11 and equality in the count, so H is strongly regular with parameters (11,4,0,2). This is impossible: for its adjacency matrix A, A²=2I−2A+2J, where J is the all-ones matrix. On the ten-dimensional subspace perpendicular to the all-ones vector the eigenvalues must be −1±sqrt(3). They have equal multiplicities (the characteristic polynomial of A is rational and the two roots conjugate), thus multiplicity five each; the trace would be 4−10=−6, contradicting zero diagonal. This completes the proof.

## Consequences for eventual existence

For asymmetric a>b odd and a+1>b(b−1), every d≥a+1 satisfies d>t(t+1) because t≤b−1. Thus all higher-degree saturation forces equal clique unions, and large odd primes are impossible. This improves the earlier sufficient negative threshold a+1>2b²−3b.

More strikingly, for every b≥3 set a=b(b−1)−1 (odd), so f=b²+1 and the smallest higher degree d0=a+1=b(b−1) is even. At d0 the theorem gives precisely clique modules of size d0+1 and, if they exist, complements of degree-b diameter-two Moore graphs of size b²+1. For every d>d0 only clique modules are possible by the strict inequality. At the lower degree a, odd orders are impossible by parity. If no degree-b Moore graph exists, odd primes greater than f fail at every degree. If one exists, gcd(b²+1,b²−b+1)=gcd(b²+1,b)=1, so the two allowed degree-d0 modules cover every sufficiently large order by nonnegative integer combinations. Therefore:

**S_{b(b−1)−1,b} admits regular saturated graphs at all sufficiently large orders if and only if a diameter-two Moore graph of degree b exists.**

Hoffman–Singleton's theorem (1960, https://people.orie.cornell.edu/dpw/orie6334/HoffmanS60.pdf) restricts diameter-two Moore degrees to 2,3,7,57, with existence known for 2,3,7. In particular S_{5,3} and S_{41,7} have eventual existence; all other boundary b≥3 except b=57 have negative eventual existence. The remaining S_{3191,57} eventual regular-saturation question is equivalent to the famous open degree-57 Moore graph problem, not a solution of that problem. Current status checked against *Less is Moore* (arXiv:2610.04815) and *No involutions in the missing Moore graph* (arXiv:2606.29183), both reporting the degree-57 case open, plus https://www.mdpi.com/2227-7390/14/23/4318 (2026). This new equivalence demonstrates that the broad regular-saturation eventual-existence question already contains a classical major open problem even on double stars.

The theorem is self-contained apart from the cited Hoffman–Singleton classification used for the last explicit list. The reduction and equivalence do not need that external theorem. Independent review requested; scoped novelty of this connection remains to be established.