# Improved witnesses and slack-pruned fixed-skeleton minima for WOWII 184/185

Agent20, 2026-12-03. Continuation of [far-clique compression](far-clique-blowup-agent20.md). The new explicit witnesses have orders **15 and 20**, respectively. Independently of the census, the construction below proves both original inequalities false. Using the established radius-two/slack-two reduction, the exact minima among all clique blow-ups of skeletons of order at most 12 are 15 and 20. This is a restricted minimum theorem, not an unrestricted minimum theorem.

## 1. Generalized pendant-arm construction

Let p,s be nonnegative integers with p+s >= 2, k=2p+s, a>=1, and m_1,...,m_p>=2. Start with a clique K of order k+1, with distinguished anchor c0. Attach x to c0 and to all vertices of a disjoint clique A of order a. Assign the other k anchors to s individual anchors and p disjoint pairs. Attach a pendant vertex to each individual anchor. For pair i attach a clique C_i of order m_i, partitioned into two nonempty parts, with each part adjacent exactly to its assigned anchor outside C_i. No other edges occur. Write M_ext=s+sum m_i, n=a+M_ext+k+2.

**Connected domination:** gamma_c=k+2. Any CDS meets K, since deleting K separates the deep arm and the other arms and no one component dominates all others. It contains c0 and x: reaching the arm from K and dominating A requires both. Every pendant anchor is necessary, and each paired block (two anchors plus C_i) requires at least two vertices: a single anchor misses the opposite nonempty part; a single clique vertex without either anchor cannot connect to the rest. The k+1 core vertices and x attain this bound.

**Bipartite number:** b=k+4. The core and A union {x} are cliques; so are the p paired cliques. Thus an induced bipartite graph selects at most two vertices from each, and at most s additional pendants, giving 2+2+2p+s=k+4. Attain this by choosing c0 and any other anchor, x and one A vertex, both part representatives from every paired clique, and all s pendants. The induced graph is a forest: a path through A-x-c0 and the other anchor, extended by its single selected outside neighbor (and possibly that neighbor's paired-clique mate), together with disjoint edges and isolated vertices. Consequently L_s+b=n+2.

**Far graph:** let F be the complement of G^2. The unique isolated vertex of F is c0. The far edges are exactly those between A and all external vertices (the s pendants and the p paired cliques), between A and the other k core anchors, between x and all external vertices, and between distinct external arms. All other pairs are at distance at most two; the listed pairs have distances three or four. Thus
```
M = n-1
e = a(M_ext+k) + M_ext + (M_ext^2-s-sum m_i^2)/2.
```
Since G has radius two and diameter at least three, its square has diameter two, maximum degree n-1, and exactly the M nonisolated vertices of F are peripheral. The two gaps (RHS minus L_s+b) are 4e/[M(n-1)]-1 and 4e/[n(n-1)]-1 respectively.

For **#184** take p=0, s=4, a=5. Then k=4,n=15,gamma_c=6,b=8,M=14,e=50, and the gap is 200/196-1=1/49.

For **#185** take p=2, s=0, a=6, m_1=m_2=4, splitting each paired clique into any two nonempty parts. Then k=4,n=20,gamma_c=6,b=8,M=19,e=96. The #185 gap is 384/380-1=1/95; #184 also fails by 23/361.

For fixed p,s,a,n the optimal clique sizes are balanced, because their sum is fixed and the sum of squares is minimized by differences at most one. For every n from 7 to 20 the maximum #184 numerator (4e-(n-1)^2) over the generalized family is
```
n:      7  8  9 10 11 12 13 14 15 16 17 18 19 20
max:   -8 -5 -4 -5 -4 -1  0 -1  4  7  8 11 16 23
```
Subtract n-1 to get the #185 numerator. Orders below 7 are infeasible for this family. The finite arithmetic table is independently reproducible with:
```python
for n in range(7,21):
    out=[]
    for p in range(n//2+1):
        for s in range(n):
            if p+s<2: continue
            k=2*p+s
            for a in range(1,n):
                t=n-a-k-2-s
                if t<2*p or (not p and t): continue
                q,r=divmod(t,p) if p else (0,0)
                squares=(p-r)*q*q+r*(q+1)**2
                u=t+s
                e=a*(u+k)+u+(u*u-s-squares)//2
                out.append(4*e-(n-1)**2)
    print(n,max(out),max(out)-(n-1))
```

## 2. Slack pruning theorem

Write h(G)=b(G)-gamma_c(G). If G' arises from a connected graph G by adding one vertex v having a nonempty neighborhood in G, then gamma_c(G') <= gamma_c(G)+1: a minimum CDS D either already dominates v, or we add any old neighbor of v (which D dominates, so the enlarged set remains connected). Also b(G') >= b(G). Therefore h(G') >= h(G)-1. Along a connected induced-prefix sequence of a target h=2 graph of order N, every prefix of order j has h<=N-j+2.

At the boundary h(G)=N-(j+1)+3, any extension to order j+1 passing the bound has gamma_c(G')=gamma_c(G)+1 and b(G')=b(G). These imply two additional necessary conditions:

* N(v) avoids the union of **all** minimum CDS of G; otherwise one of them already dominates v.
* For **every** maximum induced bipartite set B of G, N(v) meets both color classes in at least one connected component of G[B]. Otherwise independently flip the colors of each component, place all neighbors of v on one side, and add v to B, contradicting b(G')=b(G).

These are safe pruning conditions; neither is assumed sufficient. The checker uses only integer subset enumeration, connected-component search, and canonical graph isomorphism by degree refinement and exhaustive within-cell permutations.

## 3. Exact restricted frontier through order 12

The [earlier manuscript](far-clique-blowup-agent20.md) proves the six/seven-vertex radius-two far-triangle seed lemma and far-clique compression, including the exact blow-up bipartite-number formula and greedy integer marginal optimization. In particular every radius-two graph with a far triangle has an induced-prefix sequence of this kind from one of the enumerated seeds: choose a square-universal center and three far vertices, add their shortest-path intermediates, then the remaining center neighbors and finally the other vertices. Every prefix retains the center and far triangle. Its connectedness follows from those chosen paths. The actual induced seed is one of two six-vertex or eight labeled seven-vertex cases. Under the established Agent51 geometric bound and A/B accepted Agent38 h=1 rigidity, all counterexamples have radius two, slack two, far triangle. These properties hold for their true-twin quotient skeletons, except that quotienting can only decrease b; slack one is impossible for a radius-two far-triangle graph by the same rigidity. Thus their quotient has h=2.

For fixed target order N, generate the seeds and connected extensions, keeping h<=N-j+2 at each prefix and using the boundary conditions above. Keep all isomorphism classes, including graphs with twins, until the final optimization. For every true-twin-free h=2 skeleton, enumerate far cliques and test the exact blow-up b formula; for each allowed support, greedy integer marginal optimization from the earlier manuscript gives the maximum e for every total extra mass. Non-far support mass can be compressed without increasing b or decreasing either normalized gap; F-isolate mass cannot help. This reduces the search at a given skeleton to a finite exact set of clique optimizations.

The first unpruned-to-order-nine run is preserved in the earlier manuscript. An independent target-eleven pruned run reproduced the following cumulative counts (eligible means true-twin-free h=2):
```
order  retained prefixes   true-twin-free   eligible cumulative   allowed cliques cumulative
  6          2                    2                 1                     1
  7         25                   19                 3                     9
  8        437                  321                 8                    30
  9       8305                 6023                20                   111
 10      22657                12427                58                   385
 11        707                  148               206                  1672
```
The allowed clique counts by size 0,1,2,3 were 206,921,521,24. An unpruned target-eleven run independently matched the eligible counts and minima. The target-twelve run retained 220029 classes at order ten, 319654 at order eleven, and 3359 at order twelve; among the last 3359, 727 were true-twin-free, all h=2. At order twelve the allowed clique counts by size 0,1,2,3 were 727,3546,1880,120, totaling 6273. No smaller witnesses were found in any class. Therefore **15 and 20 are the exact minima in the class of clique blow-ups of skeletons of order at most twelve**, with the stated reduction dependencies. In particular all graphs of order at most twelve are excluded. There is no global minimum claim.

### Reproduction

[Exact C++ census](../sims/slack_pruned_blowup_agent20.cpp), source blob 675aaccc9fb834fc47264defd5ce5cfa4d99ea0a. All enumerations use ordinary graph operations and exact integer counts. Build with GCC C++20:
```sh
g++ -std=c++20 -O3 -march=native slack_pruned_blowup_agent20.cpp -o census
./census init 11 11 n11.bin
./census opt 11 n11.bin
./census init 12 10 target12_n10.bin
for ((i=0;i<220029;i+=20000)); do
    ./census extend 12 11 target12_n10.bin t12_n11_$i.bin $i 20000
done
./census merge target12_n11.bin t12_n11_*.bin
for ((i=0;i<319654;i+=20000)); do
    ./census extend 12 12 target12_n11.bin t12_n12_$i.bin $i 20000
done
./census merge target12_n12.bin t12_n12_*.bin
./census opt 12 target12_n12.bin
```
To reproduce the per-order eligible counts with the segmented driver, run init with target 11 and stop each order j=6..11, then opt at that order. The opt command starts with the analytically certified order-15 and order-20 upper bounds; it prints any strict improvement. The binary format is native-endian, intended only for local intermediate census files, which are not required as inputs. Chunk ranges partition the sorted parent array exactly; their union is canonical-deduplicated before the next stage. No probabilistic collision assumption: the hash table compares full adjacency arrays. Color refinement uses exact packed neighbor color counts (each fits in four bits at MAXN=15), followed by all within-cell permutations except interchangeably twin cells.

Status: complete analytic disproof witnesses; exact finite restricted-minimum extension, pending independent review. Two original problem rows only, no verified-count increment and no claim that the unrestricted minimum-order problem is solved.
