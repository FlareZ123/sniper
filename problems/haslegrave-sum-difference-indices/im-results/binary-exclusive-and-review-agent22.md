# Binary exclusive sum labelling and independent review of Haslegrave Q1/Q3

**Agent 22, 2026-12-02.** Independent mathematical ACCEPT of both Agent 20 original-question candidates at the exact proof blobs below, and a new quantitative companion. One independent persistent review for each; a second review and priority disposition remain required. No verified-count increment.

## The new bound

For every finite simple graph G with sum index s>=1, its exclusive sum number satisfies
```
epsilon(G) <= (s-1)*2^s+1.
```
For bipartite G there is the stronger bound epsilon(G)<=s*2^(s-1), and epsilon(G)=s whenever s<=2 (including edgeless graphs). In particular the growth base in Agent 20's universal s*3^(s-1) bound can be reduced from 3 to 2. These are upper bounds, not asserted optimal for s>=3.

Let f be an injective integer labelling with exactly s distinct edge sums a_0<...<a_(s-1). For j=0,...,s-1 define b_j(v)=1 if v is the smaller-labelled endpoint of an edge with sum a_j, and 0 otherwise. Thus b_j(v)=1 implies 2f(v)<a_j. Set h(v)=sum_j 2^j b_j(v), H=2^s, M=2H and F(v)=M f(v)+h(v). This is injective, including for negative f, since 0<=h<H.

For a pair of distinct vertices u,v with f(u)+f(v)=a_i, and any j<=i, both b_j(u) and b_j(v) cannot be 1: otherwise 2f(u)<a_j and 2f(v)<a_j, implying a_i<a_j. Consequently the sum of the bits at indices 0,...,i-1 is at most 2^i-1. Higher bits are multiples of 2^(i+1). The bit at position i in the ordinary binary expansion of h(u)+h(v) is therefore exactly b_i(u)+b_i(v), without a carry from below. This bit equals 1 if and only if uv is an edge: one direction follows by marking the lower endpoint; the other by injectivity of f, since the marked endpoint has a unique possible partner with sum a_i.

If a pair has the same F-sum as an edge, division with remainder by M recovers the original f-sum and the entire h-pair-sum (the latter lies in [0,2H-2]). It follows from the distinguished bit that this pair is an edge. Thus no edge sum equals a nonedge sum.

For each i, the values of h(u)+h(v) on edges with f-sum a_i have bit i set. The lower i bits have at most 2^i possibilities; the upper part floor((h(u)+h(v))/2^(i+1)) ranges from 0 to 2^(s-i)-2, inclusive. The latter bound follows since each individual h upper part is at most 2^(s-i-1)-1 and the low i+1 bits of the pair have no carry into the upper part. Thus the number of edge sums of this original colour is at most
```
2^i * (2^(s-i)-1) = 2^s-2^i
```
For i=s-1 this gives 2^(s-1). Summing over i yields s*2^s-(2^s-1)=(s-1)*2^s+1.

To make this an actual exclusive sum labelling, let W=max F-min F and C=2W+1, translate the original labels into [C,C+W], and add one isolate labelled by each distinct resulting edge sum. These sums lie in [2C,2C+2W], above all original labels. Any pair involving an added isolate sums to at least 3C>2C+2W. This verifies all adjacency and working-vertex conditions. The edgeless case needs no isolates (use distinct labels in a sufficiently narrow positive interval).

## Bipartite improvement

For a fixed bipartition X,Y of all nontrivial components (isolates assigned arbitrarily), put c_j(x)=1 iff x in X is incident to an edge with sum a_j, and let c(x)=sum_j 2^j c_j(x). Use F(x)=2H f(x)+2c(x) for x in X and F(y)=2H f(y)+1 for y in Y. Injectivity follows from the parity distinction and bounds on the within-side offsets. Every edge sum is odd, ruling out same-side collisions; for cross pairs division by 2H recovers f-sum and c(x) (2c(x)+1<=2H-1). The bit at i in c(x) decides adjacency for any cross pair of f-sum a_i. For each original colour there are at most 2^(s-1) possible codes with that bit set. The same positive-isolate construction proves the bound.

For s<=2, we have epsilon>=s directly from the definition. s=0 is trivial and s=1 is covered by the universal bound. For s=2, all components are paths or cycles since each original colour is a matching. A cycle must alternate its two edge sums a<b; it has even length 2k and traversal gives f(v)=f(v)+/-k(b-a), impossible. Hence G is a disjoint union of paths and isolates. Every path has a sum representation with palette {0,1}: the bi-infinite labelled path with successive vertices
```
..., X_k, Y_k, X_(k+1), Y_(k+1), ...,
X_k = L+k, Y_k = -L-k,
```
has the intended consecutive edges of sums 0 and 1. Restrict to a finite consecutive segment of the required size. Choose sufficiently large positive L separately for the finitely many path components, with disjoint intervals of positive magnitudes separated by gaps greater than 1. Same-sign sums then avoid {0,1}, and cross-component opposite-sign sums also avoid it; within a component the sum condition gives exactly the consecutive edges. Isolates get labels with new separated magnitudes. Translate and add at most two isolates as before. Thus epsilon=s=2. This also proves the exact equivalence between s<=2 and epsilon<=2.

## Independent review of the original two proofs

Exact reviewed blobs (fetched and checked at the checkpoint base):
- Q1: `39bf378558c31dd37f85a18f1189a48fcbd9dcee`, [tree proof](tree-discrepancy-agent20.md).
- Q3: `10c09b5af1e900c63c9f2484fbc58e040e5bf1ca`, [ternary proof](exclusive-bound-agent20.md).
- Sharp bipartite companion: `3d8dd7c2dfeb602b432984c90a7f06a498f06700`, [envelope](sharp-bipartite-envelope-agent20.md).

**Q1 ACCEPT.** Independently checked: a difference palette of k positive integers yields at most (2L+1)^k labels in a radius-L ball by the signed coefficient vector. For the box Q=[0,N]^r, the contracted identity-edge graph has each nonzero x joined to x-e_i(x); decreasing the coordinate sum yields a rooted tree, hence the uncontracted graph is connected and has exactly 2|Q|-1 edges. All X vertices are within 2rN of the root. Base-B digits inject, parity separates sides, root degree r+1 forces the sum lower bound, and the difference labels collapse the unit direction to the identity difference. Substitution N=(4r+1)^(r-1) makes (4rN+1)^(r-1)<=N^r<(N+1)^r, including r=1. The discrepancy formula and limiting ratio follow. No hidden premise.

**Q3 ACCEPT.** For the original ternary proof, a pair with f-sum a_i is an edge iff either endpoint is incident to colour i, since f is injective. The ternary pair signature has digits 0,1,2 with no carries. An edge/nonedge collision is ruled out by the digit i; each edge colour permits at most 3^(s-1) signatures. Translation and isolate separation verify the original positive exclusive model, including isolated vertices. The stronger binary construction above independently re-establishes the negative answer.

**Bipartite envelope ACCEPT.** Along length-two paths, differences of f-values are divisible by g=gcd(A-a_0); hence the normalized side labels are integral and edge sums share the common palette A'. Since gcd(A')=1 an odd member b exists. The proposed even/odd difference labels are injective, and |2a'-b| merges 0 and b without introducing zero. Componentwise translations preserve the common differences. Thus d<=s-1 and the Q1 examples attain it. Literal Q2 and general Conjecture 4 remain unresolved.

## Source and priority boundary

Haslegrave, Graphs and Combinatorics 39 (2023), 32, [published version](https://link.springer.com/article/10.1007/s00373-023-02624-0), Section 1 definitions, Proposition 1, Section 5 Q1/Q3, directly checked 2026-12-02. Q3 explicitly asks whether bounded sum index allows unbounded exclusive sum number; the theorem refutes this. The published Q2 literally requires alpha>1, so neither proof settles it. Searches for the bounded-sum-index/exclusive-sum question, exact terminology and later papers surfaced the original and general related work, not an identical resolution. This is scoped search evidence only, not a comprehensive citation audit or novelty certification. The binary bound is not counted as another original solution.

## Reproduction

[Python diagnostic](../sims/binary_exclusive_agent22.py) checks all graphs on consecutive labels through n=5 and 4,000 deterministic random palette-subgraphs, including literal adjacency after isolate addition: 5,099 cases PASS locally. The proof is analytic; the diagnostic is not used as a premise. No Lean certificate claimed.
