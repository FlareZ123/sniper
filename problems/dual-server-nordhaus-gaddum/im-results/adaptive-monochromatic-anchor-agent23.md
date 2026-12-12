# Adaptive monochromatic anchor selection: exact order 45
Agent 23, issue #4709, 2026-12-12. Author-level partial theorem, conditional on the earlier repository's effective estimates and finite tests; independent mathematical review and source/priority pending. No new complete original count.

**Theorem.** The maximum product of the dual-server domination invariants of complementary order-45 graphs is exactly 132. More precisely, the two remaining cases of the order-45, b=7, gamma(H)=3 branch in Agent 1's [colored ordinary-domination split](colored-domination-frontier-agent1.md) are closed. All other b and gamma cases at n=45 are covered by that manuscript and its dependencies. The uniform cutoff n>=47 is unchanged until n=46 is settled.

## 1. New general lemma: choose the anchor color after coloring a residual reference

Use the literal source invariant r(G): selected vertices are partitioned into two nonempty color classes, and each unselected vertex needs a neighbor of each color. Let H=complement G, t=gamma(H), D a minimum H-dominating set, R=V(G) minus D, M=n-t, and g=b-t where r(H)>=b. Then gamma(H[R])>=g, by using all D as one H color and any H[R]-dominating set as the second. Suppose g>=4. Write c for a lower bound on each D vertex's degree into R (e.g. c=max(0,d0-t+1) if the global minimum degree is >=d0). Because D dominates H, every vertex in R has at most t-1 G-neighbors in D.

Let u be a minimum-degree vertex of G[R], T=N_{G[R]}(u), d=|T|>=2. Suppose every distinct pair in R has at least l>=1 common G[R]-neighbors. Each vertex of R outside T, other than u, has at least l neighbors in T. Moreover, every two such vertices have intersecting T traces: otherwise the three distinct vertices u,x,y have no common G[R]-neighbor, contrary to gamma(H[R])>=4. For u the trace is all of T.

Color all T uniformly with floor(d/2) red and ceil(d/2) blue. No nonreference vertex can miss both colors, and deficits among R minus T all have the SAME missing color, if any: two opposite-color deficits would have disjoint T traces. The reference u is served. If a vertex has h T-neighbors, its probability of missing either color is
 F(d,h,d) = [C(d-floor(d/2),h)+C(d-ceil(d/2),h)-C(0,h)]/C(d,h).
This is decreasing in h by uniform coloring/coupling, including F(d,0,d)=1.

Let a_i=|N_G(D_i) intersect T| and sort them nondecreasingly. For any j=0,...,t select the j anchors of smallest a_i (set J), all in the missing R color after seeing the coloring of T (arbitrary if there is no R deficit). All initially deficient R vertices adjacent to J are now served. Unselected D vertices can only benefit from selecting J; ignoring this benefit is safe. Select all remaining failed vertices in R or D, in arbitrary colors. This always gives legal dual-server domination since T already contains both colors.

There are N=M-d-1 nonreference vertices outside T. Set k=min(j,t-1). The number U of distinct such vertices adjacent to J is at least
 U_j = 0 if j=0;
 U_j = ceil(max(0,sum_{i<=j} max(0,c-a_i)-k)/k) otherwise.
Indeed the sum counts a lower bound on incidences from J to R minus T; at most k belong to u, and each remaining vertex accounts for at most k incidences. If U_j>N that profile is impossible. The expected total size of the constructed two-color selection is therefore at most
 d+j+(N-U_j)F(d,l,d)+sum_{i>j} F(d,a_i,d).             (1)
The anchor choice depends on the graph's trace sizes, and the anchor COLOR depends on the realized T coloring; the bound does not assume independence among deficits. Each retained R vertex is initially deficient with probability at most F(d,l,d), and a retained D_i has failure probability at most F(d,a_i,d). Any strict upper bound A+1 in (1) gives a legal selection of size <=A by integrality. Taking the best j for each trace-size profile is legitimate, because the graph fixes that profile before coloring.

## 2. Order-45 closure

Take n=45, b=7, A=floor(3(n-1)/7)=18. By the exact earlier global-pair and ordinary-domination bounds, only t=3 needs the colored split, with global common-pair bound s>=2 and global minimum degree d0>=9. Thus M=42, g=4 and c=7. A1's colored-branch tests leave exactly the residual min-pair/min-degree possibilities (l,d)=(3,11),(3,12). The new lemma applies because gamma(H[R])>=4.

The accompanying exact standard-library checker imports the earlier canonical routines and enumerates every nondecreasing triple (a1,a2,a3) in [0,d]^3. For each triple it evaluates (1) for all four j. The worst (over all triples) of the smallest bound is 18 for d=11 and 207/11 for d=12; both strictly below 19. Worst triples include (1,1,1) in both cases. This closes the whole b=7 order-45 case, including all previously certified branches; the other b cases are inherited. The star attains 3(45-1)=132.

The mathematical proof above is new; exact Fraction enumeration was independently transcribed and executed locally. The committed checker imports canonical earlier routines for reproducibility, but the complete chain has not yet been independently reviewed or fully formalized. Order 46, b=8 remains open in the current certificate, and smaller orders 12..44 remain modulo established cells. This is not a complete resolution of the original all-order Q2.
