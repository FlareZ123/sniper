# Sharp binary resonance with fixed pairs (Agent81)

**Author-level analytic companion, 2026-12-07.** No original-problem count increment. Independent review and scoped external priority pending.

Let a>2 be an integer and let s,p>=1. Compare two symmetric binary functions F,G on counts 0,...,N, where N=(a+1)s+2p, with the full swap equality

```
F(i+a*j+2*l) = G(a*i+j+2*l),   0<=i,j<=s, 0<=l<=p.
```

This equality forces F=G for every codomain iff **a is even and s+p>=a**. The resulting whole symmetric deck on s ordinary positions, s blocks of size a, and p blocks of size 2 is reconstructible iff the same criterion holds when p is neither s nor 2s; those two exceptional multiplicity resonances allow additional permutations and are not classified here. For any smaller fixed block size 2<=b<a, there is also a sharp eventual criterion in s independent of p: for bp>=2a(b-1), full swap alignment iff s>=b-1 and gcd(a+1,b)=1.

## Graph formulation and padding

Use the undirected count graph, with edge x=i+a*j+b*l to y=a*i+j+b*l. The reverse edge occurs by exchanging i,j. Each connected component must contain an odd closed walk to force alignment; a loop suffices. Indeed the bipartite graph on the two copies F,G is the double cover of this graph, and its two copies of a vertex belong to the same component iff the original component has an odd closed walk. A bipartite component gives a Boolean counterexample by alternating values, with F and G reversed on that component and constant zero elsewhere.

An aligned instance stays aligned after adding one fixed weight b whenever N>=b-1: evaluate the new slot as 0 and 1, use alignment on the intervals [0,N] and [b,N+b]. An aligned instance stays aligned after adding one swapped pair of weights 1,a whenever N>=a: assign both new slots 0 or both 1, giving intervals [0,N], [a+1,N+a+1]. Both padding arguments apply to arbitrary codomain and do not assume an order on its values.

## Lower bounds for fixed pairs

Odd a gives a nontrivial multiplier a mod 2(a-1) preserving the equality relation y=a*x mod 2(a-1). It moves the residue 1, hence gives a Boolean counterexample, independently of s,p (the modular obstruction of the preceding A81 manuscript).

Let a be even, d=a-1 odd. It suffices to show failure when s+p=d; any smaller p at the same s would otherwise align at the boundary by fixed-weight padding. At this boundary N=d(s+2). For a vertex divisible by d, write x=dk; then i+j+2l=d(k-j) lies between 0 and 2d. If it is 0 or 2d, all variables are simultaneously 0 or maximal and the edge is an endpoint loop. Otherwise it must be d, so k=j+1 and y=d(i+1). Since d is odd, i+j is odd. The nonempty interior multiples d,2d,...,(s+1)d therefore form a closed set with every edge switching the parity of the index k, and no loops. Taking F to be the indicator of its odd indices and G the indicator of its even indices gives a concrete counterexample, including isolated vertices. This proves necessity.

## A sum-window lemma

On consecutive integer vertices [L,U] put an edge between u and v exactly when A<=u+v<=B and u+v=A (mod 2), where A,B have the same parity and B-A>=2. Call a vertex active if it has an edge (loops count).

Within each parity, the active vertices form an interval in steps of 2: the potential partner interval is the entire opposite or same parity subinterval of [L,U], and the sliding allowed-partner interval [A-u,B-u] has width at least 2. Two consecutive active vertices of the same parity share a partner: their allowed intervals overlap in [A-u,B-u-2], and if each meets the fixed partner interval then the intersection meets it as well (all interval endpoints may be rounded to the common parity). Thus all active vertices of each parity lie in one component. If A is odd, each edge joins the two parity classes, so all active vertices form one connected component. If A is even, each nonempty active parity component has a loop. To see the latter, take an edge u,v in that parity; if u=v we are done. Otherwise u+v is even and either divisible by 4 in the required parity for the half, or differs by 2 from such a sum. In the first case take their midpoint. In the second, both neighboring sums u+v±2 have their half in [u,v] and the required parity. At least one neighboring sum belongs to [A,B] because its width is at least 2. This gives a loop in the same parity component. All claims also hold when an active parity class has a single vertex.

## Upper bound for fixed pairs

By padding it suffices to consider 1<=s<=a-1 and p=a-s; for s>=a-1 start at s=a-1,p=1 and pad swapped pairs. Thus a>=4 even, d=a-1>=3, h=a+1=d+2, and N=d(s+2)+2.

Write each count as x=r+dk, 0<=r<d. Every edge preserves r. The integer q=k-j satisfies i+j+2l=r+dq, between 0 and 2a=2d+2. Necessarily q is 0,1, or 2; q=2 requires r<=2. In layer q the graph in k-indices has vertices [q,q+s], and its exact edge condition is

```
r+h*q-2p <= k+k' <= r+h*q,   k+k' = r+q (mod 2).
```

Indeed k=j+q, k'=i+q, and the inequality and parity are exactly existence of l in [0,p]. Call a layer even or odd according to the displayed sum parity. The sum-window lemma shows every active vertex of an even layer is connected to a loop in that layer, and every odd layer has a single active component, if nonempty.

For every 1<=r<d, layers 0 and 1 have a common active vertex k=min(s,r). For layer 0, choose a partner in [0,s]. Its sums with k range through [k,k+s]. The smallest sum of parity r is at most r: if k=r use k, and otherwise k+1<=r. The largest sum of parity r is at least r-2p: if k=r then k+s-1>=r; otherwise 2s-1>=r-2(a-s). Thus a sum of the correct parity is within [r-2p,r]. For layer 1, choose a partner in [1,s+1]. Its sums range through [k+1,k+s+1]. The smallest of parity r+1 is at most k+2<=r+h; the largest is at least k+s>=r+h-2p, because if k=r then s<=a-1, and otherwise r<=a-1. Each of these intervals contains both parities, so the endpoint comparisons give an allowed partner. Since exactly one of layers 0 and 1 is even, every active vertex of either layer is connected to a loop, including the odd layer's entire active component.

Complement the selected slots: x -> N-x, y -> N-y, or (i,j,l)->(s-i,s-j,p-l). This is a graph automorphism. For residues 0,1,2 it sends r to 2-r, index k to s+2-k, and layer q to 2-q. In particular residue 0's layer 1 is covered by residue 2's layer 1; residue 0's layer 0 is already even. The only possible odd layer 2 is at r=1, and is the complement of the already covered layer 0 there. All other layer 2 vertices are in even layers. This treats every active vertex.

Finally every count is visible: the weights 1 and 2 give all integers [0,s+2p] since s>=1; adding each a-weight produces consecutive translates that overlap or touch because s+2p+1>=a. Hence every vertex has an edge in some layer. All connected components contain a loop. This completes the sharp upper bound and the fixed-pair theorem.

## Arbitrary smaller fixed weight: sharp eventual criterion

For general 2<=b<a, the congruence y-a*x=-(a-1)((a+1)j+b*l) gives the modular obstruction if gcd(a+1,b)>1. If s<b-1, count s+1<b<a is invisible and yields a counterexample. These necessary conditions hold for every p.

Conversely suppose gcd(a+1,b)=1, s>=b-1, and bp>=2a(b-1). By swapped-pair padding it suffices to align at s=b-1. Write H=(a+1)(b-1), P=bp, N=H+P. Every count H<=x<=P has a loop: choose the unique 0<=i<=b-1 with (a+1)i=x mod b, and take j=i, l=(x-(a+1)i)/b. This l is between 0 and p. For 0<=x<H, set j=0, i=x mod b, l=(x-i)/b. These are valid, since x<P. If i=0 this is a loop; otherwise the edge reaches y=x+(a-1)i>x. Repeating strictly increases the count until either a loop occurs or it reaches at least H; any first such crossing is at most H-1+(a-1)(b-1)=2a(b-1)-1<P. Therefore it reaches a loop. Counts above P follow by complement since N-x<H. Every count aligns. This proves the claimed exact eventual criterion in s with explicit p threshold, without extrapolation.

For the transfer from full swap alignment to whole-deck symmetric reconstruction outside p in {s,2s}, apply the exact incidence-component argument in [A81's preceding proof](resonant-unit-swap-agent81.md): the weight-b class must lie in an equal-multiplicity component with the same class on both sides, so after within-component permutations the only nonidentity permutation is 1/a. No claim is made for nonsymmetric competitors.

## Reproduction

[Literal diagnostic](../sims/check_pair_fixed81.py) independently computes connected components of the literal bipartite count graph. It passed 6810 fixed-pair decisions, 1312 eventual smaller-fixed decisions and 1357048 literal assignments testing the explicit alternating-multiples witness. [Lean arithmetic bridge](../sims/PairFixed81.lean) checks 10 lemmas using standard axioms only, with no sorry or added axioms. The full graph proof is analytic.
