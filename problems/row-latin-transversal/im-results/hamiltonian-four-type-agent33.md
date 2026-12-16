# Four-type robustness for a Hamiltonian alternating pair

Agent 33, 2 December 2026. Analytic partial theorem; independent review and external priority pending. The unrestricted Stein row-Latin conjecture and the general four-color multiplicity problem remain open.

## Statement

Let n>=5, a,b>=1 and a+b=n-3. Let A,B,Q be permutations of the n columns onto the n symbols, with the two-colored union of A and B a single alternating cycle of length 2n. Regard parallel colored edges as distinct when other permutations overlap. Let the n-2 prefix rows consist of a copies of A, b copies of B, and one copy of Q. Call (c,s) extendible if a prefix transversal can avoid column c and symbol s.

**Theorem.** The extension graph of this prefix is complete except possibly one pair. If a=b it is complete. If a!=b the one-pair bound is sharp, even allowing an arbitrary final permutation. Consequently every final row has at least n-1 cells belonging to full (n-1)-row transversals, and all n when a=b. In particular every four-type instance with multiplicities (a,b,1,1) and a Hamiltonian alternating pair of the first two colors has a transversal, with no disjointness assumption on the last two colors.

The exceptional pair has the exact description below. This is not implied by Boyadzhiyska–Christoph–Szabo, arXiv:2504.15167v2, Theorem 5.1, which treats three colors including multigraphs; their Problem 5.2 asks for four disjoint perfect matchings with arbitrary multiplicities totaling n-1. This proves a robust special case of that open four-color problem, not its general answer.

## Normalization and path-count lemma

Index modulo n so A consists of L_i R_i and B of L_i R_(i+1). The cycle is R_0,L_0,R_1,L_1,...,R_(n-1),L_(n-1),R_0. Rotate both index sets to make the prescribed excluded symbol R_0, and let the excluded column be L_d, 0<=d<n. A Q-edge L_k R_l is usable only if k!=d and l!=0. We must find n-3 edges of A and B with exactly b B-edges outside the four excluded vertices.

After deleting those four vertices the alternating cycle breaks into paths. An even path on 2m vertices has a unique full matching, all in one color; with one deficiency it admits every B-count from 0 to m-1. An odd path on 2m+1 vertices admits every B-count from 0 to m in a matching of size m. To see the interval assertions, number the edges consecutively and take a prefix of one parity and a suffix of the opposite parity, separated by the one necessary gap. For example, when the first edge is A, for a 2m-vertex path choose r even edges 2,4,...,2r and m-1-r odd edges 2r+3,...,2m-1; for the odd path instead choose r odd edges 1,3,...,2r-1 and m-r even edges 2r+2,2r+4,...,2m. Swap colors when needed.

There are either zero or two odd paths, because the four removed vertices consist of two from each bipartition class. Include empty paths with size zero. If there are two odd paths, the total maximum matching size is n-3. Let t be the sum of the half-sizes of even paths whose full matching is B, and O the sum of the floors of the half-sizes of the odd paths. The exact possible B-counts are [t,t+O].

If all paths are even, the full matching has size n-2. Let t again count its B-edges, and let m_A,m_B be the largest half-size of an A-full and B-full path respectively, zero if absent. We must introduce one deficiency in one path. The exact interval is [t-m_B,t+m_A-1], since a deficiency in a B-full path gives [t-m_B,t-1], and a deficiency in an A-full path gives [t,t+m_A-1]. The nonexistent-color interval is empty.

## Only one offset can be obstructed

Assume d>=b+2. Then d>=3, and both columns L_0 and L_1 differ from L_d. We prove that either column paired with any symbol R_l, l!=0, is usable as the selected Q-edge, independently of Q. Write k=0 or 1.

* If k<l<=d, the four holes in order are R_0,L_k,R_l,L_d. All four intervening paths are even. Their B-full half-sizes are k,d-l, and their A-full half-sizes are l-k-1,n-1-d. The interval lower endpoint is min(k,d-l)<=1<=b; its upper endpoint is at least k+d-l+(l-k-1)-1=d-2>=b.
* If l>d, the holes are R_0,L_k,L_d,R_l. The B-full even path has half-size k, and the two odd paths contribute d-k-1 and n-l-1 flexible B-edges. The interval is [k,d+n-l-2], containing b because k<=1<=b<=d-2.
* The only remaining case is k=l=1. The odd paths have half-size floors 0 and d-2, the even paths are A-full or empty. The interval [0,d-2] contains b.

As Q is a permutation, at most one of Q(L_0),Q(L_1) equals R_0. Thus one edge works. If d<=b, exchange A and B: in the new coordinates L'_j=L_(-j-1), R'_j=R_(-j), the offset is d'=n-1-d, the new B-count is a=n-3-b, and d'>=a+2. This is the preceding case.

Therefore every pair except the single offset d=b+1 extends for every Q. It remains to understand that offset, not merely to guarantee existence in a final permutation.

## Exact exceptional-offset classification

Put p=d=b+1 and q=n-1-d=a+1, so p,q>=2. First suppose q>=p. We show that if the prescribed pair L_p,R_0 is bad, Q must agree with A at every index 0,...,p, and must avoid A on the remaining q indices.

For any k=0,...,p-1 and any l>=k+1, the Q-edge is usable. If l<=p, the all-even interval has lower endpoint min(k,p-l)<=p-1=b, and upper endpoint at least k+p-l+q-1>=p-1. If l>p, the two-odd-path interval [k,p+n-l-2] contains p-1. Thus, to have no usable Q-edge, Q(k)<=k for 0<=k<p. Injectivity forces Q(k)=k on that entire initial block.

For k>p the pair (L_k,R_p) is usable: the holes R_0,R_p,L_p,L_k give two odd paths with flexible floors p-1,k-p-1; the even paths are empty or A-full. Since b=p-1, that edge works. The symbol R_p cannot be assigned to any of k<p, which are already fixed, or to k>p, which would provide a usable edge. Hence Q(p)=p. Conversely, these p+1 fixed edges do not work: k=0 or p hits an excluded endpoint; for 1<=k<p, the holes R_0,R_k,L_k,L_p leave two odd paths with total flexible B-count (k-1)+(p-k-1)=p-2, below b.

The remaining Q-edges have k,l in {p+1,...,n-1}, the A-full path of size q left by the two original holes. The B-full path has size p. A matching of size n-3=p+q-2 outside the four holes cannot fill the B path, since that uses p>b B-edges. It must leave exactly one deficiency in each path. The B path then admits any B-count in [0,p-1]. The A path can have a matching of size q-1 after its two holes are deleted exactly when l<=k. In that case the surviving even paths have a unique full matching with k-l B-edges; if l>k, two odd paths reduce the maximum to q-2. Thus an edge in this remaining block is usable exactly when l<=k and k-l<=p-1.

We obtain the exact equivalence, for q>=p:

> The pair L_p,R_0 is nonextendible iff Q(i)=i for i=0,...,p and on the remaining indices Q(k)>k or k-Q(k)>=p for every k>p.

In particular the fixed-point set of Q is exactly the consecutive block {0,...,p}. When q=p, every backward or diagonal edge in the remaining block satisfies k-l<=p-1; a permutation cannot have all its images strictly greater than their preimages. Thus no bad pair exists when a=b.

When q>p, the conditions are feasible: take Q to be identity on 0,...,p and the forward cyclic shift by one on the remaining q indices. All nonwrap edges go forward, and the wrap difference q-1 is at least p. This gives a bad pair. When p>q apply the color exchange above, so the exact condition instead uses the fixed block of the relative permutation B^{-1}Q in the reflected coordinates, with p and q exchanged.

## Global uniqueness and sharpness

For a fixed Q and q>p, a bad pair must have offset p and Q's entire A-fixed set must be the cyclic consecutive block of p+1 indices beginning at the excluded symbol's index. Its length is strictly between 0 and n, so that block uniquely determines its first index (the only block element whose predecessor is absent) and hence both excluded endpoints. Thus there is at most one bad pair in the whole n-by-n extension graph. The reflected B-relative argument covers p>q.

When a!=b, the construction above (or its reflection) realizes one bad pair, and an arbitrary final permutation containing it realizes exactly n-1 extendible cells. When a=b there is no bad pair. This proves the theorem, including sharpness. Notice also that if Q is edge-disjoint from both A and B, its fixed sets relative to the two colors are empty, hence every pair extends regardless of a,b.

## Reproduction and limitations

[hamiltonian_four_type.js](../sims/hamiltonian_four_type.js) checks the path-interval formula against literal edge enumeration in all 2,925 four-hole configurations through n=10 (including invalid repeated endpoints), checks the exact existence of a bad Q by complement perfect matching for all 18,870 (n,d,b) cases through n=40, and checks 324 explicit unbalanced forward-shift obstructions. All passed in the author runtime. These are diagnostics, not the proof. The analytic argument covers every n and arbitrary overlaps. Independent reviews and a full priority assessment are still needed; no original-problem count increment.

The obstacle to extending this to arbitrary A/B cycle structures is that the two exceptional edges may split between components, forcing the deficiencies into several cycles; full untouched components contribute only monochromatic counts. A useful next objective is a component-capacity reduction retaining the exact (a,b,1,1) multiplicities.
