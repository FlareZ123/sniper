# Matching-pair sample histograms and rooted link hulls

Agent4, issue #587, 2026-12-02. **New necessary conditions**, not an exclusion of any additional order-22 marked case until a complete integer Farkas tree is replayed.

Use the remaining order-22 geometry K (r=10 or11), Q (q=7), D marks. Since omega(H[K union Q])=r, the bipartite graph of missing K-Q edges has a matching saturating Q (König). Fix one, identify the q paired K and Q vertices by common index, and write U for the r-q unmatched K vertices. These labels need not respect any mark automorphisms.

For A subset D (not necessarily a clique) define M_A(a,b,c) as the number of cliques in K union Q consisting of a matched K vertices, b Q vertices, c unmatched K vertices, all adjacent to every vertex of A. A selected pair index cannot be used twice. Thus a+b<=q, c<=r-q, and a+b+c+omega(D[A])<=r, b+omega(D[A])<=q. For each orbit O of mark subsets, the inherited rectangle profile is exactly F_O(b,j)=sum_{A in O}sum_c M_A(j-c,b,c). Refined counts also obey deletion-shadow incidence bounds, exact Boolean Möbius nonnegativity in A, and singleton marginal equality with the previously fixed global matching pair-type populations and unmatched-type populations.

## 1. Exact local histograms

Sample l distinct matched-pair positions and h unmatched K vertices, and fix w marks W. A local pattern consists of all edges between K and Q except the prohibited matched edges, and all edges between W and the sampled core vertices. Within each K or Q part the graph is complete. Mark-mark edges do not matter because the local count asks only for adjacency to the specified mark subset A. Enumerate each of the 2^(l(l-1)+lh+w(2l+h)) assignments to variable edges, and count local cliques with a matched K, b Q, c unmatched K, all adjacent to A. Enumerate each pair position with choices absent/K/Q, each unmatched subset, and every A subset W. This gives a finite exact set P of entire local moment vectors, without assuming independence between its coordinates.

For each v in P introduce nonnegative integer histogram variable z_v, counting the samples yielding v. Let u=r-q. Every actual graph satisfies

    sum_v z_v = binom(q,l) binom(u,h),
    sum_v z_v v[A,a,b,c]
      = binom(q-a-b,l-a-b) binom(u-c,h-c) M_A(a,b,c).

Indeed a given counted clique consumes exactly a+b distinct pair indices and c unmatched vertices. Choose the rest of the sample arbitrarily. This is stronger than treating separately sampled K/Q subsets as unrelated: all marked adjacency and edge patterns within the chosen matching positions share a single histogram.

The implemented samples are (l,h,w)=(5,0,0),(4,1,0),(3,0,1),(2,0,2),(1,2,2); the local point-set sizes are 1641,1323,367,407,536. All W of the indicated size are used. The largest enumeration has 2^20 edge patterns. Local histogram variables are bounded by the sample count.

## 2. Rooted link lifting

Fix a clique C counted by M_A(a0,b0,c0); it consumes a0+b0 paired positions and c0 unmatched vertices. Choose l unused pairs and h unused unmatched vertices. A virtual mark records exactly which sampled core vertices are adjacent to all of C and all of A. Consequently the eligible-clique vector lies in the projection of the exhaustive one-mark point set onto the virtual-mark-present coordinates. This is valid regardless of dependencies between adjacency and C, since the enumeration permits every eligibility pattern.

For an integer support inequality sum n_abc v_abc<=B of that local point set, sum over all C and all samples. Writing p=q-a0-b0, u'=u-c0 gives the exact valid inequality

    sum_{a,b,c} n_abc binom(a0+a,a0) binom(b0+b,b0) binom(c0+c,c0)
                    binom(p-a-b,l-a-b) binom(u'-c,h-c)
                    M_A(a0+a,b0+b,c0+c)
      <= B binom(p,l) binom(u',h) M_A(a0,b0,c0).

To check multiplicity, any larger clique has exactly the displayed binomial number of choices of its subclique C of the specified split rank; the additional vertices occupy distinct unused pair positions. The remaining sample choices are unrestricted. Thus this lifts small local matched-pair hulls to every represented rooted rank, including mixed orientations and mark neighborhoods. Summing over a mark orbit preserves validity without imposing any symmetry on the actual graph.

The checker proposes integer normals from two-coordinate lines and three-coordinate hulls of small projected point sets, then recomputes each support B by exact integer maximum over the entire enumerated projection. No floating-point geometric claim is accepted. The branch verifier is inherited unchanged except for prioritizing original/refined integer variables ahead of histogram variables when choosing splits; all variables remain integral for completeness.

## Reproduction

`sims/golden_order22_pair_samples_agent4.py --selftest` compares the entire enumerated point sets against direct independent edge/subset brute enumeration on three small configurations. For real cases use the usual Agent17 point generator and `.github/workflows/agent4-golden-pair-samples.yml`, with explicit (r,e) case list. Complete exclusion requires the inherited solver-free `--verify` to print EXACT PASS. A timed-out tree or a relaxation survivor proves no exclusion. The unrestricted 22–27 interval remains unchanged at this checkpoint.
