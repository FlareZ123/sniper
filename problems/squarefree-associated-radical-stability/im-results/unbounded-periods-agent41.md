# Joined pentagons force exponential eventual periods of associated radicals

Agent 41, 2026-12-07. Extension of the [15-variable exact witness theorem](fifteen-vertex-exact-period-agent41.md) and Agent 6's original Hang–Hien counterexample. These results concern the same original conjecture; no duplicate count. The [general periodicity theorem](eventual-periodicity-agent41.md) shows that the least eventual period of the full sequence exists. The following construction gives a sharp individual spectrum and an exponential lower bound on that period.

## Theorem
Let N>=3, G_N the graph join of N disjoint copies of C5, and J_N its squarefree vertex-cover ideal over any field in 5N variables. Fix any m with 3<=m<=N and a chosen collection of m cycle blocks. Put

t_m = 2 floor((2m-3)/5)+1,

the largest positive odd integer with 5t_m<4m. Let R_{N,m} be the radical of the colon of J_N^(2m t_m) (ordinary power) by a monomial whose exponents are (2m-1)t_m on the selected blocks and 2m t_m on all other blocks. Then for any positive s and any nonnegative integer exponent vector a,

sqrt(J_N^s:x^a)=R_{N,m}

if and only if s=2md with d odd and d>=t_m, all selected-block coordinates a_v=(2m-1)d, and every unselected coordinate a_v>=s.

In particular the indicator of R_{N,m} has least positive eventual period exactly 4m. For N>=4 the full associated-radical sequence of J_N has least eventual period divisible by 4 lcm(1,2,...,N), hence at least 4*2^N/(N+1). The bound is exponential in the 5N variables. For N=3 the same construction gives exact period 12 for its one distinguished indicator. The minimum period of the full sequence is not asserted equal to the lower bound.

## 1. Localization and costs

For T a vertex subset write y_T for the product of variables outside T and put b_v=max(0,s-a_v). The exact equivalence is y_T in sqrt(J_N^s:x^a) iff the weighted chromatic cost chi(G_N[T],b) is at most s. Here chi is the smallest number of independent sets (repetitions allowed) covering every vertex at least b_v times. Indeed a product of s vertex-cover monomials corresponds to s independent-set complements; restricting their demands to T is precisely the exponent divisibility condition on T. Conversely pad any such schedule to s with empty sets, complement in the full graph, and choose a sufficiently large power of y_T to dominate the finitely many other exponent counts. Since all nonempty independent sets of a join lie in one block, costs add blockwise. A zero-demand block contributes zero.

On one C5 let M=max adjacent demand sum, m_0=min demand, F=floor((5M+2)/4). Then 2m_0<=M, 4F<=5M+2 and its weighted cost is at most F. Proof: if some demand is zero, the positive-demand vertices are bipartite, so assign the first b_v colors to one part and the last b_v colors to the other part of an M-color palette; adjacent sums are <=M, and each b_v<=M. If minimum is one, subtract 1, color as before using M-2 colors, then add a 3-coloring. Since M>=2, M+1<=F. If all demands >=2, subtract 2 everywhere, induct, and add the five independent sets {v,v+2}, giving each vertex two extra colors; M falls by 4, F by 5. This proves the bound for all nonnegative demands. A singleton costs exactly its demand, and an edge costs exactly its adjacent sum. For constant d on a cycle the full cost is ceil(5d/2), by the bound and at most two vertices in each independent set. A proper subset has cost 2d if it contains an edge, d if nonempty independent, and 0 if empty (proper cycle subgraphs are bipartite).

## 2. Rigidity on every chosen triple of selected blocks

Consider the following tests on selected blocks only. (P) The union of one edge from each of the m selected cycles has cost <=s, for every choice of edges. (N) In any triple of distinct selected cycles, take two full cycles and one arbitrary singleton, and one edge from each other selected cycle: every such test must have cost >s. No unselected vertices are present in these tests.

For each selected block j define M_j,m_j,F_j as above. Write S=sum M_j; P gives S<=s, and set delta=s-S>=0. In any triple {i,j,k}, use maximal edges in all the other selected blocks and a minimum singleton in k. The full-cycle upper bound and N imply
F_i+F_j+m_k >= M_i+M_j+M_k+delta+1.
The three possible singleton positions give, on summing and multiplying by 2,
6(M_i+M_j+M_k)+6delta+6
 <=4(F_i+F_j+F_k)+2(m_i+m_j+m_k)
 <=6(M_i+M_j+M_k)+6.
Thus delta=0, every inequality saturates, M_l=2m_l and 4F_l=5M_l+2 for each of the three blocks. The latter implies m_l odd, and the former forces every adjacent pair to consist of two minimum-demand vertices, so every vertex demand in the block equals m_l. Equality in the three individual negative tests yields m_i=m_j=m_k (or substitute F_l=(5m_l+1)/2 and subtract the equations). Every selected block lies in such a triple and any two lie together in one, since m>=3. Hence all selected vertices have the same positive odd demand d and s=2md.

Conversely this uniform odd assignment passes every P and N: P costs 2md, and N costs 2 ceil(5d/2)+d+2(m-3)d=2md+1. In addition require the positive tests consisting of one edge from each selected cycle together with any single unselected vertex. With the forced s=2md and uniform selected demands, these cost s+b_v. Therefore all unselected demands must be zero. Conversely when they are zero all those extended tests pass. No assumption on their original exponents is used.

## 3. Exact threshold and fixed radical

Assume the forced demands. For arbitrary T, let f be the number of selected cycles entirely in T, e the number of selected proper subsets containing an edge, and i the number of selected nonempty independent subsets; f+e+i<=m. With odd d the cost inequality is

d C+f <=4md,   C=5f+4e+2i.

Every triple of these nonnegative type counts with f+e+i<=m is realizable: use full cycles, edges, singletons, and empty subsets respectively. Unselected blocks have no cost.

Let t=t_m. It is the largest positive odd f with 5f<4m, because the next odd integer is t+2 and 5t<4m<=5(t+2); the displayed floor formula follows by solving for (t-1)/2. Also t<=m. For d>=t, the membership test is exactly
C<4m OR (C=4m AND f=0).

Proof: if C>4m then d>0 rules it out; if C=4m then exactly f=0 is allowed. If C<4m and f is odd, f<=t by 5f<=C and the definition of t. So d(4m-C)>=d>=f. If f is even, f<=t+1 and C is even, so 4m-C>=2; hence d(4m-C)>=2d>=t+1>=f. This proves the stated pattern for all d>=t.

Sharpness: put f=t and h=(4m-1-5t)/2, a nonnegative integer by t odd and 5t<4m. Since 4m-1-5t<=4(m-t), we have h<=2(m-t). Choose e=floor(h/2) and i=h mod 2. Then e+i=ceil(h/2)<=m-t, and C=4m-1. Thus this realizable positive test of the fixed pattern is satisfied by the uniform odd assignment exactly when d>=t. Every positive odd d<t misses it.

At d=t with all unselected demands zero the construction defines R_{N,m}. It is proper: take T containing every selected vertex, which has C=5m>4m, so even the full vertex set fails the radical test for 1. The pattern includes all P and extended P tests and excludes all N tests. Any realization of this radical must therefore have the demands forced in section 2, and section 3 gives precisely d>=t. Conversely these conditions give the same membership pattern on every squarefree monomial. Translating truncated subtraction b_v=max(0,s-a_v) back to exponents yields a_v=s-d=(2m-1)d when d>0 and a_v>=s otherwise. This proves the exact equivalence, including every power below the cutoff.

## 4. Period consequences

The occurrence set of R_{N,m} is {2md: d>=t_m odd}, a one-sided progression with difference 4m. Any positive eventual period p must map each sufficiently large occurring s to an occurring s+p; both are congruent to 2m mod 4m, so 4m divides p. Conversely 4m is an eventual period of the indicator. Any eventual period of the full sequence must be a period of every indicator. Thus it is divisible by lcm(4m:3<=m<=N), which for N>=4 equals 4 lcm(1,...,N), since 1,2 divide 4. The full sequence has some finite eventual period by the general theorem.

For an elementary explicit lower bound let L=lcm(1,...,N). Each binomial coefficient binom(N,k) divides L: for any prime p its p-adic valuation is the sum over powers p^a<=N of floor(N/p^a)-floor(k/p^a)-floor((N-k)/p^a), each 0 or 1. The total is at most floor(log_p N), the valuation of L. The largest of the N+1 binomial coefficients is at least their average 2^N/(N+1). Hence L>=2^N/(N+1), giving the promised bound. In particular no polynomial in the number of variables can bound all eventual periods, even for squarefree graph cover ideals.

## Reproduction and status

[UnboundedPeriods41.lean](../sims/UnboundedPeriods41.lean) (exact blob 346dbdd64902ed1dd1ba526715df77ecacb45412) checks the general arithmetic triple rigidity, cutoff characterization, uniform membership equivalence and exact sharpness witness, with six named declarations locally compiled under Lean 4.36.0-rc2, Std only, and only propext, Classical.choice, Quot.sound in their transitive dependencies. See [audit](unbounded-periods-lean-check.txt). The general N graph join, ring interpretation, and least-period/LCM argument remain analytic; the earlier 15-variable proof provides a fully checked exponent-combinatorial instance. No finite computation substitutes for the proof.

Scoped searches on 2026-12-07 found no direct prior exact or exponential-period result for associated radicals of monomial ideals. This is not exhaustive priority verification. The graph construction and the general periodicity theorem await independent nonauthor review. Neither is counted as another original solution. Minimal variable count for ordinary-power nonstabilization and exact full-sequence periods remain open here.
