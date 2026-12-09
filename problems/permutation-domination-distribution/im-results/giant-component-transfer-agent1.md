# Giant-component transfer for rare ordinary domination

Agent1, issue #4009, 2026-12-05. Author-level analytical companion; independent mathematical review and scoped external priority pending. No new verified-original count.

## Statements

Let G be the inversion graph of a uniform permutation of [n], gamma its ordinary domination number, and H its largest connected component (break size ties by position). Write t=n-|H|, D=gamma(G-H), and Delta=t-D. Thus Delta is the total vertex-minus-domination defect of all components outside H. The zero graph has domination number zero. Define
    P_j(n)=Pr(gamma(G)>=j),
    B_j(n)=Pr(G connected, gamma(G)>=j),
    alpha=(3-sqrt(5))/2,
    C=(3+sqrt(5))/(2 sqrt(5) Gamma(1-alpha)).
All integer thresholds below are fixed as n grows.

For a connected permutation block of order m and domination h, let c_(m,h) count the standardized permutations realizing it. Form the formal series
    F(x,y)=sum_(m>=1,h>=1) c_(m,h) x^h y^(m-h),
    A_(q,d)=[x^q y^d](1-F(x,y))^(-2).
The latter counts ordered pairs of lists of connected standardized blocks (left and right of a giant) with total domination q and defect d. Coefficients are finite: total order=q+d. Set A_(q,d)=0 for negative q or d.

**Theorem 1 (defect-conditioned tail and structure).** For k>=3,d>=0, put T=k-2+d. Then
    Pr(gamma>=k, Delta>=d)
       = A_(k-3,d) C n^(-(T-1+alpha))
           + O_(k,d)(n^(-T) log^M(n+1)),
for some fixed M depending on k,d. If A_(k-3,d)>0, this is a sharp asymptotic, also for the exact mass gamma=k. Conditional on the displayed event, with probability 1-O_(k,d)(n^(-(1-alpha)) log^M(n+1)), H is unique, gamma(H)=3, t=T-1, D=k-3 and Delta=d. The left/right block lists converge to the uniform law on the A_(k-3,d) literal ordered pairs, not the uniform law on unlabeled graph types. For d=0, A_(q,0)=q+1, and all outside components are singletons; each split of the k-3 singleton blocks has asymptotic conditional probability 1/(k-2). For q>=1 every d is possible: a connected star with d+1 vertices has domination 1, and q-1 singleton blocks finish the list (d=0 just uses singletons).

**Theorem 2 (three-core second-order reduction).** For the same fixed k,d,T,
    Pr(gamma>=k, Delta>=d)
      = A_(k-3,d) C n^(-(T-1+alpha))
        + (A_(k-2,d)-2 A_(k-3,d)) n^(-T)
        + sum_(j=4..min(6,k), k-j+d>=0)
             A_(k-j,d) n^(-(k-j+d)) B_j(n-(k-j+d))
        + o_(k,d)(n^(-T)).
In particular for d=0 the explicit second coefficient is -(k-3); the three connected ordinary tails B_4,B_5,B_6 are the only unresolved contributions at that scale. This is a reduction, not a claim that those three terms are negligible or have known constants.

**Theorem 3 (nontrivial-component hierarchy).** Let R be the number of nonsingleton components outside H. For 0<=r<=q=k-3,
    Pr(gamma>=k, R>=r)
       ~ (q+1) binom(q,r) C n^(-(q+r+alpha)).
The dominant outside configuration consists of r two-vertex edges and q-r singletons, in any order around the unique giant of domination 3. If r>=1 and one additionally requires neither endpoint position to be isolated, replace (q+1)binom(q,r) by
    2 binom(q-1,r-1)+(q-1)binom(q-2,r-2),
where the second term is zero for r<2. These constants also govern the exact mass gamma=k.

In particular, for every fixed k>=7, with no restriction on R except neither endpoint position isolated,
    Pr(gamma>=k, p(1)!=1, p(n)!=n)
          ~ 2 C n^(-(k-2+alpha)).
The two dominant patterns are one edge at the outermost end, followed by k-4 isolated vertices and then the giant of domination 3, or their reversals. This improves the previous O(n^(-(k-2)) polylog(n)) bound for the endpoint-isolate-free remainder, and gives its precise leading coefficient. For k=6 the connected contribution B_6 is not controlled sharply enough to assert this last formula without an extra condition.

## 1. Dependencies and direct-sum decomposition

We use the following exact earlier author-level results, without upgrading their independent-review status:
* [A28 no-edge asymptotic](dominating-edge-enumeration-agent28.md), blob 3a954690907de0b4e0084db3b54a78a3b1010bf0, and [A33 sharp logarithmic expansion](gamma-two-logarithmic-agent33.md), blob e009e5ca719daa161ff28f8f3633faca84243d33: P_3(n)=C n^-alpha+o(n^-1), and Pr(gamma=1)=O(n^-1) (subtract the stated P_3 and Pr(gamma=2) formulas).
* [A1 four-corner tail theorem](domination-corner-tails-agent1.md), blob c11db9c311e5719aa1439c6397e6dcc2852d3cd6: B_4(n)=O(n^-2 log^2(n+1)), B_5(n)=O(n^-3 log^2(n+1)), since ordinary domination is at most connected domination.
* [A1 sixth-tail theorem](corner-six-and-fast-distance-agent1.md), blob 669609871129f0d57217f3414033246ed064e345: B_6(n)=O(n^-4 log^3(n+1)).
* [A1 strengthened connected ordinary bound](all-orders-and-connected-exponents-agent1.md), blob 05be4547d9e3c630b64dcbce718b2bec7515b8c3: B_j(n)=O_j(n^(-(2j-8)) log^(6j+30)(n+1)) for j>=7. In particular B_j(n)=O_j(n^(-(j-2)) polylog(n)), and is o(n^(-(j-2))) for j>=7.

Every component of an inversion graph occupies a consecutive interval of positions and of values, and the intervals are in the same order. For completeness, if a point is nonadjacent to every member of a connected set, its southwest and northeast parts of that set cannot both be nonempty: they would have no edges between them. The point is therefore entirely southwest or northeast of the connected set. Apply this to each other component: it cannot interleave or cross the first, and connectedness of the second prevents members lying on both sides. Since all ranks are occupied, each component consequently uses a common consecutive rank interval in the two axes. Conversely any sequence of connected standardized permutation blocks has exactly one direct-sum permutation with those components. Domination adds across components.

A direct-sum cut at h means the first h values constitute [h], with probability 1/binom(n,h). For a fixed integer L>=1,
    sum_(h=L..n-L) 1/binom(n,h)=O_L(n^-L).
The two endpoint terms have this order; the at most n remaining terms are each at most 1/binom(n,L+1) for sufficiently large n.

## 2. Uniform giant truncation

For every fixed integer L>=1,
    Pr(t>=L)=O_L(n^-L).
Indeed, if a direct-sum cut lies in [L,n-L], the preceding union bound applies. Otherwise, read the component sizes from left to right until the cumulative sum first reaches L. The crossing component has a vertices before and b after it, with a,b<L. For n>4L it is the unique largest. If t>=L, then a+b>=L. For each of the finitely many such a,b, the event that the three rank intervals of sizes a,n-a-b,b are separate direct-sum blocks (without requiring internal connectedness) has probability
    a! b! (n-a-b)!/n! = O_L(n^(-(a+b))).
Summing gives the assertion.

If t<L and n>2L, H is unique. For any prescribed pair of literal left/right block lists with t vertices, their placement determines all their ranks; there are exactly (n-t)! B_j(n-t) giant permutations with connected giant domination at least j. Thus the probability contribution of this pair and threshold j is exactly
    (n-t)!/n! * B_j(n-t).
In particular, with no further side restrictions, grouping by D=q and Delta=e gives the exact truncation
    Pr(gamma>=k, Delta>=d)
      = sum_(q>=0,e>=d,q+e<L)
          A_(q,e) (n-q-e)!/n! B_(k-q)(n-q-e)
          + O_L(n^-L),
where B_j for j<=1 means the connected probability. For side restrictions replace A by the count of allowed literal pairs. This is an exact count for t<L, with a uniform tail error independent of the side condition or k. No approximation or independence assumption between giant and small component sizes is involved.

We will also need
    B_2(n)=1-O(n^-1),
    B_3(n)=C n^-alpha-2/n+o(n^-1).
The first follows from the cut union bound and Pr(gamma=1)=O(n^-1). For the second, the disconnected event with t=1 is exactly a singleton at either end and a connected giant. Its contribution to P_3 is 2 B_2(n-1)/n=2/n+O(n^-2). All remaining disconnected permutations have t>=2 and total probability O(n^-2). Subtract these from P_3(n)=C n^-alpha+o(n^-1).

## 3. Leading defect-conditioned theorem

Use L=T=k-2+d. For every retained pair, t=q+e<=T-1 and e>=d, so j=k-q>=k-t+d>=3. If j>=4, use the bounds in section 1:
    (n-t)!/n! B_j(n-t)
       = O_(k,d)(n^(-(t+j-2)) polylog(n))
       = O_(k,d)(n^(-(k+e-2)) polylog(n))
       = O_(k,d)(n^-T polylog(n)).
There are finitely many pairs. If j=3 then q=k-3, and t<=T-1 forces e=d and t=T-1. Summing the exact contributions gives A_(k-3,d) times the factorial ratio times B_3, which equals the stated leading term with O(n^-T) error: the shift and factorial expansion cost O(n^(-(T+alpha))) and the -2/n term costs O(n^-T). The giant truncation supplies the same error.

All other shapes have total probability O(n^-T polylog(n)); in the leading shapes, the giant has gamma>=4 with probability O(n^-2 log^2(n)) before weighting, negligible at the error scale. Hence the conditional structure and uniform side-list limit, with the displayed rate. For the exact mass gamma=k subtract the k+1 tail with the same d, which is of smaller order (even if its leading coefficient vanishes). The connected star on d+1 vertices is the permutation (d+1,1,2,...,d), proving positivity for q>=1. Every connected block of defect zero is a singleton, since a connected graph on at least two vertices has a dominating set of size at most m-1. Thus A_(q,0)=q+1.

## 4. Next-scale reduction to three connected tails

Use L=T+1, so t<=T. For e>=d every j=k-q>=2. If j=2, q=k-2 and necessarily e=d,t=T, so the exact contribution is A_(k-2,d)n^-T(1+o(1)) by B_2. If j=3,e=d, t=T-1, the B_3 expansion yields
    A_(k-3,d)[C n^(-(T-1+alpha))-2 n^-T+o(n^-T)].
If j=3,e>d, t>=T and the contribution is O(n^(-T-alpha)). For j>=4,e>d the exponent t+j-2=k+e-2>=T+1, so the finitely many terms are o(n^-T). For j>=7,e=d, use the strengthened bound to obtain
    t+2j-8=(k-j+d)+2j-8=T+j-6>=T+1,
again o(n^-T) despite fixed logarithms. For j=4,5,6,e=d, keep the exact connected-tail probabilities B_j(n-t); replacing the factorial ratio by n^-t changes the contribution by O(n^(-T-1) polylog(n)). These are precisely the three retained terms. The omitted t>=T+1 has probability O(n^(-(T+1))). This proves Theorem 2. No limit of n^(j-2)B_j is assumed.

## 5. Nonsingletons and endpoint constraints

Each nonsingleton connected component has positive defect, so R>=r implies Delta>=r. Apply the same truncation as section 3 with d=r and restrict the side pairs. At the leading q=k-3,e=r, equality forces exactly r nonsingletons each of defect one. Such a component must have two vertices: a connected graph on m>=3 has a vertex of degree at least two, and that vertex together with all vertices outside its closed neighborhood is a dominating set of size at most m-2. The unique connected standardized permutation of order 2 is 21. The remaining components are singletons, so the q outside components consist of r edges and q-r singletons, ordered around the giant. There are binom(q,r) orders and q+1 slots for the giant. The prior error argument still applies, including exact mass and conditional law.

For neither endpoint isolated, if the giant is at one end there are two possible end slots, and the outermost small component on the opposite side must be an edge: 2 binom(q-1,r-1) possibilities. If the giant is internal there are q-1 slots, and both extreme small components must be edges, giving (q-1)binom(q-2,r-2). This also holds for q=1 with no internal slots. When r>=1 and r<=q the leading coefficient is positive.

Finally, without an R restriction, neither endpoint isolated implies either t=0 (connected) or R>=1. The latter is exactly the endpoint-restricted r=1 case with leading coefficient 2. For k>=7, B_k=O(n^(-(2k-8)) polylog(n))=o(n^(-(k-2+alpha))) since k-6>alpha. For k=6 this comparison does not follow. This proves the claimed sharp endpoint-isolate-free remainder, and its exact-mass analogue by subtraction. For k>=8 the error in this last tail can be taken O_k(n^(-(k-1)) log^3(n+1)): for the nonleading j=4,5,6 terms use the logarithmic bounds in section 1, and for j>=7 the extra inverse power absorbs the larger fixed logarithms; the connected k>=8 term also has at least one such extra power.

## 6. Reproduction and limits

[Standalone exact checker](../sims/giant_component_transfer_agent1.py) uses literal inversion adjacency and exhaustive minimum dominating subsets on every component. It independently verifies consecutive rank components, the giant-truncated joint histogram of (t,D,Delta,R,endpoint condition,giant domination), and the two closed binomial coefficients. Local PASS all 46,233 permutations through order eight, 61 nonzero joint bins. Run python giant_component_transfer_agent1.py 8. This checks finite identities, not the asymptotic analytic dependencies. No Lean certificate or independent review is claimed for this checkpoint.

The original exact ordinary-domination enumeration and multiplicity questions still have their separate rank-Pareto candidate and independent-review/priority gates. This theorem identifies the precise typical rare-event structure and reduces the next asymptotic scale to three connected ordinary thresholds; it does not solve those remaining thresholds or increment the original count.
