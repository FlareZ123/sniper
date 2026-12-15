# Quartile four: all K2,3-free bipartite graphs via ordered seed splitting

Agent61, 2026-12-15, issue #6439. Author-level all-order theorem; independent review and external source/priority clearance pending. Strengthens [structural exchange](k23-structural-q4-agent61.md) from L<=3M/2 to every possible L, with no total cycle cap.

## Theorem

For every finite simple connected K_{2,3}-free bipartite graph G with minimum degree at least 3 and q=d_{ceil(n/4)}=4, the original ceiling inequality gamma_2(G)+1<=4M holds, where M is the maximum degree multiplicity. There is no bound on M, graph order, maximum degree or the number of four-cycles. This closes that entire subclass, not the unrestricted original.

### 1. Structural reduction

The two parts each 2-dominate. Counting degrees <=4 gives n<=8M, so only n=8M, both parts of size n/2, exactly M vertices each of degrees 3,4, and gamma_2=n/2 can be a counterexample.

For b, on N(b) form H_b: an edge aa' is labeled by the unique common neighbor y of a,a' other than b. Distinct edges have distinct labels since |N(b) intersect N(y)|<=2. Call an edge low when d(y)=3 and let ell=L_b be the low-edge count. Any disjoint edges e,f must have a third, low edge on their four endpoints. Otherwise from the part containing N(b) delete those four endpoints and insert b and the two labels: all deleted vertices have two selected neighbors, and every other outside vertex loses at most two neighbors. Only a degree-three outside vertex could be deficient, and this would give the forbidden additional low edge. Thus we would obtain a 2-dominating set of size n/2-1.

If ell=0 all edges pairwise intersect, so H_b is empty, a star, or a triangle (plus isolates). For ell>0 the nonisolated low-edge graph is connected, since two low edges in distinct components would violate the obstruction. Its support is a vertex cover of H_b, because any edge disjoint from that support and a low edge would violate it. Thus there is a cover of size at most ell+1.

We strengthen this: a connected graph with ell edges and h vertices has a vertex cover of size <=floor((ell+1)/2). Take a spanning tree and bipartition it. Delete one endpoint for each non-tree edge lying inside either class. The sum of the sizes of the resulting two independent sets is at least h-(ell-h+1)=2h-ell-1. The larger is of size >=h-(ell+1)/2. Its complement is the desired cover. Apply this to the connected low-edge graph to obtain a cover R of its edges of size k<=floor((ell+1)/2). After removing R from H_b no disjoint edges can remain, because their required low cross-edge would be disjoint from R. Thus H_b-R is a star, triangle or empty. The stronger cover bound and the order of splitting below are both essential to the final margin.

### 2. Conditional thinning and split increments

Use the construction in the earlier note: pick either bipartition orientation uniformly; seed B independently with p=1/5, put t=1-p, u=2/5, and remove an a in A iff at least two of its neighbors are seeded and a private independent flag of probability tau(d)=min(1,u/F(d-1)) succeeds, F(d)=1-t^d-d*p*t^(d-1). Repair all unseeded b with fewer than two retained neighbors. Every removed a is safely 2-dominated; final repair only helps. The unconditional removal probability is g(d)=tau(d)F(d); conditional on a specified b unseeded the marginal is <=u. Define

    B(j)=1 (j<=1), else u^(j-1)*(j-(j-1)*u),
    e(c)=p+t*B(c)-g(c).

B(j) is the high-tail probability of at least j-1 successes among j independent Bernoulli(u) trials. Independent neighbors would give signed contribution <=e(c) for d(b)=c, after averaging the orientation and multiplying the total contribution by 1/2.

Condition on b unseeded. Each remaining dependency label is read exactly twice. Split its two occurrences into independent flags of the same law, deleting that edge from the dependency graph. This is purely an analysis of the repair probability, not a change to the actual dominating set. Conditional on all other seed positions and private flags at both endpoints, the probability of deficiency decreases under the split by at most pt, and can decrease only when both endpoint indicators are sensitive (private flag succeeds and exactly one of their other d-2 positions is seeded), and exactly c-3 of the other c-2 neighbors are removed. This follows by comparing 2Z with Z+Z', Z,Z' independent Bernoulli(p). In particular the difference is +pt at threshold two, -pt at threshold one, and zero otherwise.

The two pivots are independent because they share no other flags. Each probability is <=P=256/625 (maximum of j*p*t^(j-1) for j>=1). Conditional on a pivot, its unique selected seed position is uniform among its d-2 positions, including fresh independent copies from prior splits. Put K=t^2*p*P^2, incorporating the chance b is unseeded. Every split costs at most K times a bound on the high-tail event among other indicators conditional on both pivots. These bounds use independent subsets in the CURRENT dependency graph.

Conditional on endpoint seed positions, an independent outside indicator with only forced zeros has removal probability <=u; with one forced one it has probability <=Rcap=7/10, since tau(d)*(1-t^(d-2))<=7/10. Additional zeros only reduce that probability. With two forced ones we may use 1. The checker verifies Rcap for 3<=d<=19 and d>=20 via tau(d)<=u/F(19).

For j independent indicators let B1(j) bound their near-all-removal probability with one possible Rcap boost, and B2(j) with two boosts or one sure success:

    B1(j)=1 (j<=1), else u^(j-1)+Rcap*(j-1)*(1-u)*u^(j-2),
    B2(j)=1 (j<=2), else max(B(j-1),
        (Rcap^2+2*Rcap*(1-Rcap))*u^(j-2)
           +Rcap^2*(j-2)*(1-u)*u^(j-3)),
    A(j)=(B(j)+B1(j))/2.

These are elementary binomial tails, monotone in individual success probabilities. Also B1(j)<=B(j-1), B2(j)<=B(j-2) by discarding boosted indicators; B and A are nonincreasing. The selected independent subset must have at most one nonremoved indicator if exactly c-3 of the other c-2 neighbors are removed.

### 3. Ordered star and cover splitting

If the current dependency graph is a star with m edges, split them one at a time. At each split, the other c-2 indicators are independent. The leaf endpoint shares no other flag with them. The center endpoint's uniform pivot can fix a selected seed in at most one other leaf. When r other star edges remain, this happens with conditional probability <=r/(m-1) if m>=2, since the center originally has at least m other positions including the current shared flag. If no boost occurs use B(c-2), otherwise B1(c-2). Averaging over the m splits, the boost bound averages to 1/2 since r=m-1,...,0. Thus the total unconditional repair charge is <=K*m*A(c-2); for m=1 no boost is possible and the same inequality holds. For a triangle first split one edge, bound its charge by K*B(c-3) by discarding the third vertex, then split the resulting two-edge star. Consequently

    q0(c)=K*max((c-1)*A(c-2), B(c-3)+2*A(c-2))

bounds the total charge for empty/star/triangle.

For a general vertex cover C of initial size m0, eliminate its vertices one at a time: splitting ALL incident edges of the eliminated vertex leaves it isolated in the current dependency graph. At stage with m active cover vertices, the outside set of c-m vertices is independent. A cover-cover split is incident to the eliminated vertex and one other active cover vertex. Among the outside indicators there can be at most two forced ones from the pivots, on either two indicators or the same indicator. Condition on the endpoints' variables; the outside indicators are independent, with near-all tail at most B2(c-m). There are at most m-1 such splits at this stage.

A spoke split joins the eliminated cover vertex v to an outside vertex w. The independent set of c-m-1 outside indicators other than w can receive at most one forced one, from v, because w shares no flags with them. There are s<=c-m0 spokes at the start of this stage (previously eliminated original cover vertices have no remaining edges). The uniform pivot of v boosts one of those other outside indicators with probability at most r/(s-1) when r other spokes remain and s>=2. The denominator d(v)-2 is at least s-1. Averaging over the s spoke splits gives the tail bound A(c-m-1) on average. When s=1 there is no boost. Cover-cover edges can be split before or after spokes; they do not increase the number of unsplit spokes. Conditional probabilities here are taken after conditioning on both pivots, which are independent. Previously split flags are independent copies and cannot cause an additional forced one.

The whole stage costs at most K times

    J(c,m,m0)=(m-1)*B2(c-m)+(c-m0)*A(c-m-1).

If we eliminate all but one cover vertex the residual star has at most c-m0 edges, giving

    S(c,m0)=K*((c-m0)*A(c-2)+sum_{m=2..m0} J(c,m,m0)).

If the cover was chosen as the low-edge cover R together with two triangle vertices of H_b-R, eliminate just the vertices of R. The residual triangle gives

    T(c,m0)=K*(B(c-3)+2*A(c-2)+sum_{m=3..m0} J(c,m,m0)).

This accounts for every shared flag exactly once, with no claim of independence for the full initial graph. It telescopes to the independent-neighbor baseline.

### 4. All-degree dual

For ell>0, the first cover from section 1 gives
    Qold(c,ell)=max(q0(c), S(c,m0): 2<=m0<=min(c,ell+1)).
The smaller low-edge cover R gives k<=kmax=min(floor((ell+1)/2),c-1).
If H_b-R is a star or empty, add its center (or any outside vertex) to R for a cover of size k+1; if a triangle, add two of its vertices. Hence
    Qnew(c,ell)=max(q0(c), S(c,k+1), T(c,k+2) when k+2<=c: 1<=k<=kmax).
Both bound the charge. Independently Markov's inequality bounds the actual repair probability by t*c*u/(c-1), so the charge above baseline t*B(c) is at most that minus t*B(c). Take
    q(c,ell)=min(Qold,Qnew,t*(c*u/(c-1)-B(c))) for ell>0,
    q(c,0)=q0(c).
These are upper bounds for the actual total excess, even if some individual split differences are negative.

Set lambda=1/20. The accompanying exact rational checker verifies for c>=4
    e(c)+q(c,ell)-lambda*ell <= w(c),
    w(4)=2155/10000, w(5)=454/10000,
    w(6)=-777/10000, w(7)=-1938/10000,
    w(c>=8)=-1999/10000.
For ell>=10 Markov gives q-lambda*ell<=t*3u/2-10*lambda<0, so ell=0 already covers that range. Check 4<=c<=50 and 0<=ell<=min(9,binom(c,2)) by rational arithmetic. For c>=51, ell<=9, the first cover has m0<=10. By discarding boosted indicators, all terms B2(c-m), A(c-m-1) are at most B(c-12), and the terminal star term obeys the same bound. Each stage has at most c terms, and there are at most ten stages including the final star. q0 also obeys this bound. Hence q<=10K*c*B(c-12), decreasing on this tail because B(j+1)/B(j)<=u*(j+1)/j and u*(52/51)*(40/39)<1. Also g(c)>=u as F(c-1)>=u. The checker verifies p-u+t*B(51)+10K*51*B(39)<=-1999/10000. Thus there is no hidden maximum-degree cutoff.

At degree three use direct charge K*C(b) instead. Define L=sum_{d(b)=3} C(b)=sum_b L_b by counting the opposite vertex on each cycle. Each such degree-three vertex has at most binom(3,2)=3 cycles, so L<=3M. The signed contribution over all vertices is at most
    M*(e(3)+w(4)+w(5)+w(6)+w(7)+3*w(8))+(K+lambda)*L.
Here e(3)=3776/10000, and the six remaining degree bins are filled in nonincreasing weight order, each at most M. The rational upper bound after L<=3M is
    -14277727*M/781250000 < 0.
The expected dominating-set size after uniform orientation is therefore <n/2, contradiction. This proves the theorem.

## Replay and limitations

Run python3 sims/k23_ordered61.py. Local standard-library Fraction PASS (exact finite dual, pivot and Rcap bounds, and monotone infinite-tail inequalities); the graph and probability arguments above are analytic, not claimed end-to-end Lean-formalized. The previous low-incidence theorem remains a useful weaker certificate, but its residual L>3M/2 is now closed. Repeated-codegree (K2,3-containing) bipartite graphs and nonbipartite graphs remain open at q=4 outside the other proved regimes. No original solution count or independent review claim.
