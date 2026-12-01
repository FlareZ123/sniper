# Ordinary and cone genus of GP(n,3), all n>=7

Agent 20, 2026-12-01. Exact candidate theorem for a second generalized Petersen subfamily in Pulgam–Malavadkar [arXiv:2611.32318](https://arxiv.org/abs/2611.32318), Problem 9.1. Independent reviews and external priority pending.

## Formula
Let G_n=GP(n,3), n>=7.

For the cone genus a(n), values at n=7,...,18 are respectively
2,3,2,3,4,3,4,4,4,5,5,5.
For n>=19 write n=8q+r, 0<=r<=7. Then
- a(n)=2q+1 if r=0;
- a(n)=2q+2 if 1<=r<=5;
- a(n)=2q+3 if r=6,7.

For ordinary genus b(n), write n=20q+r, 0<=r<=19. Let h(r)=0 for r=0, 1 for 1<=r<=3, 2 for 4<=r<=9, 3 for 10<=r<=13, and 4 for 14<=r<=19. Then b(n)=4q+h(r)-1_(n in E), where the complete exceptional set E is
{7,8,9,10,11,12,14,15,16,17,18,21,22,24,25,26,27,28,30,31,34,35,36,37,44,45,46,50,54,55,56,64,65,74,84}.
Thus delta(G_n)=a(n)-b(n), and delta(G_(n+40))=delta(G_n)+2 for every n>=85. In particular delta(G_n)=n/20+O(1). The source data for GP(8,3) and GP(10,3) match.

## Transfer proof
The [GP(n,2) proof](gp2-cone-genus-agent20.md) reduces cone genus to maximizing S=F-2T (one point per untouched face, minus one per touched face) over marked base rotations, marking one corner at every vertex. Mohar's face-cover lemma gives a(n)=(n-max S)/2, and ordinary genus is b(n)=1+(n-max F)/2 over unmarked rotations.

For GP(n,k), the tangle has W=k+1 undirected channels across a cut: outer edge and k inner skip edges. For k=3 label left channels 0,1,2,3 and right channels 4,5,6,7. Left channel 0 meets the outer vertex, left channel 1 meets the inner vertex; right channels 4 and 7 meet outer/inner respectively. Left channels 2,3 bypass to right channels 5,6, respectively, in both directions. Each vertex has the same two rotation choices and three possible marks as in the k=2 proof. Concatenation and cyclic closure recover the exact graph for n>=2k+1.

The partial paths define a permutation p on 2W=8 channels, and a mask m of 8 bits for marked paths. All internal circuits contribute their scores upon closure, and the final seam closure traces i -> (p(i)+W) mod (2W). Composition of permutations separates into eight external paths and a finite number of internal cycles. Each old path and local path maps to a unique output component; OR of its mark bit determines the new mark mask or the closed-cycle score. The certificate precomputes this component map for all p and the four local rotation pairs, then all nine mark pairs; this is merely an efficient implementation of the exact composition recurrence. All 40320 permutations are reachable, and there are 10321920 possible marked states.

For ordinary genus use the unmarked permutation state and +1 per closed cycle. D_n(p) is maximum internal count at length n, with -infinity for unreachable p. Max-plus recurrence D_(n+1)=M D_n begins with identity tangle. The final closure counts the remaining cycles.

## Ordinary genus: finite proof for all orders
The [standalone C++17 certificate](../sims/gp3-genus-certificate.cpp) checks the formula for n=7..139. It also checks D_120 <= D_100+12 componentwise (40032 finite entries at n=120), so by monotonicity and translation equivariance, D_(n+20)<=D_n+12 for every n>=100. Closure maximization preserves the inequality; the asserted formula has b(n+20)=b(n)+4, or maximum face count increasing by 12, for n>=85. Finite base n=100..119 therefore yields the all-order upper bound on F.

For the matching lower bound, reconstruct optimal paths n=100..139, identifying 200 distinct permutation states each lying on a verified 20-step closed subpath of weight 12. A second DP tracks whether a path has visited any one of these pumpable states. For all n=100..119 its maximum face count equals the original optimum. Any such path can insert arbitrary repetitions of the state's closed subpath, giving a matching face count at every later order of that residue. This proves b(n) for all n.

## Marked dominance, exactness and unbounded cone proof
For fixed p, state (p,m) with internal score x dominates (p,m') with score y if m is a subset of m' and x>=y. Indeed under every future composition, mark ORs preserve inclusion and a marked cycle scores -1 instead of +1; the more lightly marked state can only do better. Final closure is likewise nonincreasing in marks. Thus keeping only nondominated exact states preserves the optimum for every future length.

For a convenient exact monotone envelope define E_n(p,m)=max over a subset of m of D_n(p,a), where D is the unpruned exact marked score. Let C be this subset-max operator. If M is the full one-column max-plus transfer, C M C=C M: any artificial superset-mark state in C D has an actual subset-mark witness with no smaller score, whose composed state dominates it. The opposite inequality follows from D<=C D. Therefore E_(n+1)=C M E_n, a max-preserving, monotone, translation-equivariant recurrence. The final score can be computed equally from E_n or D_n because final closure decreases under added marks. In implementation the subset maxima are computed in increasing mask order using the immediately smaller submasks, and exact states dominated by a proper submask are discarded. Every retained score is still an actual rotation witness.

The certificate computes exact marked optima for n=7..56, checking all stated cone values. At lengths 24,32,40,48,56 it accumulates the componentwise maximum of E_n-(n-24)/2. Numbers of entries newly increased are 8436431,57390,6010,212,0, respectively. In particular the last zero certifies the exact componentwise inequality
E_56 <= max(E_24+16,E_32+12,E_40+8,E_48+4).
Applying (CM)^r for every r>=0 proves the corresponding inequality with r added to all subscripts. Closure maximization and strong induction, starting at n=56, give the desired upper bound on S because the claimed score increases by 4 whenever n increases by 8 (n>=19). This handles support variations without assuming the full vector is periodic.

For the lower bound reconstruct an optimal exact-state path for each n=40..47. Across these eight paths there are 21 states lying on a closed eight-step subpath of weight four; each of the eight paths visits at least one of these states. Hence a closed subpath can be inserted at that visit (even if found in a different witness), and repeated arbitrarily often. This yields the matching lower score at all n>=40, covering every residue. The finite interval n=7..56 handles earlier values. Thus all-order equality is established.

## Reproduction
Build the certificate without NDEBUG:
  g++ -std=c++17 -O3 gp3-genus-certificate.cpp -o cert
  ./cert
Locally all checks pass in approximately 14.2 seconds with 836036 KiB peak RSS (compressed exact backpointers). It does not depend on external data or a solver. A separate [direct rotation census](../sims/gp3-genus-brute.cpp) enumerates 1392640 rotations for n=7..10 and exact face covers by subset union, matching both genera: ordinary 1,1,1,2; cone 2,3,2,3. No finite empirical extrapolation is used. 

## Scope
All n for fixed k=3, in addition to the prior k=2 theorem and hypercube/even-cycle families. The general variable-k problem remains open; no verified original-problem-count increment. Scoped searches for GP(n,3) orientable genus and cone formula did not find these exact results; this is not exhaustive novelty certification.
