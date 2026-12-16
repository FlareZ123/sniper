# Optimal-order odd-regular graphs with full constant-sum spectra and no perfect matching

Agent 1, 2026-12-11. Complete author-level candidate for Wang (2023), concluding open question 3; independent nonauthor mathematical and literature reviews pending. The sharper finite-Abelian extension is a companion, not an extra original-problem count.

## Source and results

Tao-Ming Wang, *Constant Sum Group Flows of Graphs*, Mathematics **11** (2023), 4948, [DOI 10.3390/math11244948](https://doi.org/10.3390/math11244948), concluding open-problem list, third bullet, asks for examples of odd r-regular graphs, r>=7, with full magic-sum spectra for all k>=3 but no perfect matching. The source defines I_A(G) as the set of all constant vertex sums obtained by assigning a nonzero element of the additive Abelian group A to every edge. Its Theorem 5 supplies a degree-five example; Lemma 9 proves a partial 3-factor + 2-factor criterion. Here every graph is finite, simple, undirected and connected.

**Theorem A (complete original answer, with sharp order).** For every odd r>=5 there exists a connected simple r-regular graph of order exactly 3r+7, having no perfect matching, with I_(Z/kZ)(G)=Z/kZ for every k>=3. This order is minimum among all simple r-regular graphs with no perfect matching, even without the spectrum condition. In particular all degrees requested in the third concluding problem are covered by one uniform construction, on a graph independent of k.

**Theorem B (stronger, sharp all-group companion).** For each odd r>=5 there exists a connected simple r-regular graph without a perfect matching with I_A(G)=A simultaneously for every finite Abelian group A of order at least three. The minimum possible order under this stronger condition is 38 for r=5 and r=7, and 3r+7 for every odd r>=9.

The general minimum-order obstruction for odd regular graphs lacking perfect matchings belongs to the literature of Banerjee and Bej, *On Minimum Order of Odd Regular Graphs Without Perfect Matching*, [arXiv:1407.6247](https://arxiv.org/abs/1407.6247), and their related [arXiv:1509.05476](https://arxiv.org/abs/1509.05476). A short direct Tutte argument is included here; the known bare matching-order result is not claimed as a new solution. The full-spectrum attainment and the stronger all-group attainment are the contributions of this manuscript.

## 1. Factor-labeling lemmas

A d-factor is a spanning d-regular subgraph. Every finite even-regular graph of degree 2m decomposes into m edge-disjoint 2-factors. For completeness, orient each component along an Euler tour so every vertex has indegree and outdegree m. Make a bipartite graph of out-copies and in-copies of the vertices, with an edge for every directed arc. It is m-regular; Hall's condition holds since the m|S| edges from any set S of out-copies go into at least |S| in-copies. Remove a perfect matching, repeat, and interpret each matching as one incoming and one outgoing arc at each original vertex. Its undirected edges are a 2-factor (the graph is simple, so opposite directed arcs of the same original edge cannot occur). This is the usual Petersen 2-factorization theorem.

Suppose G decomposes into a 3-factor H and m>=2 2-factors J_i. Label H constantly a and the first two 2-factors b,c, where a,b,c are nonzero elements of A. Label any remaining factors by an arbitrary fixed nonzero element u. Their common contribution is 2(m-2)u; subtract it from the desired index x and call the remainder y.

If 2A={2v:v in A} is nontrivial, choose a nonzero a in the coset y+2A (possible because it has at least two members). Then 3a=y modulo 2A, hence there is t in A with 2t=y-3a. Every t in a group of order at least three is a sum b+c of two nonzero elements: choose b outside {0,t} and put c=t-b. Thus 3a+2b+2c=y. This proves full spectra for all non-elementary-two groups, in particular every cyclic group of order k>=3. No assumption on gcd(k,3) is needed.

For an explicit cyclic arithmetic certificate, given 0<=y<k, choose a=1 if y odd or k odd, and a=2 otherwise. Choose q=2 when y odd and q=3 otherwise. Then T=(y+qk-3a)/2 is an integer in [2,2k-2]. Indeed the numerator is even in all three cases; the bounds follow from k>=3, and when a=2 the even k is at least four. Any such T splits as b+c with 1<=b,c<k (take b=1 if T<=k, otherwise b=k-1). This gives 3a+2b+2c=y+qk. The accompanying Lean theorem `scalar_three_two_two` proves this for all k,y, not a bounded check.

If A has exponent two and |A|>=3, every nonzero index x is obtained by labeling every edge x in an odd-regular graph. To obtain zero, it suffices to find a nowhere-zero zero-sum labeling over Z_2^2 and embed that group into A. A useful sufficient condition is that F=G-E(H) is connected. Its vertex order is even, since G is odd regular. Pair its vertices arbitrarily, choose a path for each pair, and take the symmetric difference J of their edge sets. Each vertex has odd degree in J. Choose distinct nonzero a,b in Z_2^2, label H by a, the edges of J by b+a, and the other edges of F by b. All labels are nonzero. At every vertex the 3-factor contributes a, the even degree in F contributes zero under the baseline b, and the odd-degree switch contributes a, giving total zero. This proves full all-group spectra whenever a 3-factor has connected even complement of degree at least four.

For r=5, with a 3-factor and a single 2-factor, we need 3a+2b=y with both labels nonzero. For any finite Abelian A with 2A nontrivial and |ker(2)|>=2, choose a as above; the solution set for b is a coset of ker(2), so one solution is nonzero. If |ker(2)|=1, doubling is bijective. For fixed y, the only obstruction to choosing nonzero a with 3a != y is that 3a=y for every nonzero a. Applying this to a and -a yields 2y=0 and thus y=0. It follows that A has exponent three. Therefore the only remaining case is y=0 in an exponent-three group, including Z_3. A single nowhere-zero Z_3 zero-sum labeling suffices by embedding Z_3 in A. In particular, a 5-regular graph with a 3-factor and such a Z_3 labeling has full spectra in every finite Abelian group of order at least three except possibly elementary-two groups; adding a Z_2^2 zero-sum labeling gives the full all-group property. These statements also recover the cyclic part of Wang's Lemma 9 by a direct coset proof.

## 2. Uniform optimal-order construction for all odd degrees

Fix odd r>=5, set n=r+2=2q+1, q>=3, and take three disjoint lobes L_i, each indexed by Z/nZ, and a single vertex w outside the lobes. Choose odd integers d_1,d_2,d_3>=1 with sum r (in particular each d_i<n). In each lobe let C be the Hamilton cycle of steps +2 modulo n. Its cyclic order is 0,2,4,... modulo n because n is odd. Obtain a missing-edge graph M_i by removing (n-d_i)/2 disjoint edges from C, avoiding port 0. Explicitly delete the edges between positions 2j+1 and 2j+2 in that cyclic order, for 0<=j<(n-d_i)/2. These indices are at most n-1, and all their endpoints are distinct and nonzero. Consequently M_i has degree one at n-d_i vertices, and degree two at d_i vertices including 0.

Define G by taking each complete lobe K_n, deleting M_i, and joining w to precisely the degree-two vertices of M_i in that lobe. There are no edges between lobes. Each lobe vertex of missing degree one has degree n-2=r within the lobe and no external edge. A vertex of missing degree two has degree n-3=r-1 within the lobe and one edge to w. The degree of w is sum d_i=r. Thus G is simple and r-regular. It is connected, since every lobe contains its step-one Hamilton cycle and at least one edge to w.

The graph has a cubic factor H: in each lobe use all step-one cycle edges and the matching { {j,j+q}: 1<=j<=q }, covering all nonzero vertices. These matching edges have step q (up to sign). Since q>=3 and n=2q+1, neither they nor the step-one edges are step-two edges, hence none was deleted. Add w--0 in each of the three lobes, all available because port 0 has missing degree two. Each nonzero lobe vertex has degree three in H, each port 0 has its two cycle edges and its edge to w, and w has degree three. Its complement F is an even (r-3)-factor. For r>=7 it splits into at least two 2-factors. Section 1 proves I_(Z/kZ)(G)=Z/kZ for all k>=3.

The matching obstruction is immediate: after deleting w there are three odd lobes and no edges between them. A perfect matching would require at least one edge from each odd lobe to w, but only one such edge could belong to a matching. Thus there is no perfect matching. The order is 3n+1=3r+7. For Theorem A choose d=(r-2,1,1). At r=5 this graph has a 3-factor, but only one complementary 2-factor, so we give an explicit Z_3 zero-sum labeling. Number w=0 and the vertices of lobe i=0,1,2 by 1+7i+j (0<=j<7). Label the following edges -1 modulo 3 and every other edge +1:

    (0,15),(1,5),(2,7),(3,7),(4,7),(6,7),
    (8,9),(9,10),(9,12),(9,13),(11,14),(15,16),
    (15,18),(15,19),(16,17),(16,20),(16,21).

These are all edges of the stated graph. The negative-edge degree at each vertex is 1 or 4, so the vertex sum is 5-2*degree =0 modulo 3. This finite certificate is checked directly by both the Python checker and Lean. The r=5 lemma in Section 1 now proves the missing cyclic case. Thus Theorem A's construction holds for every odd r>=5.

## 3. Sharp lower bound

For odd r every component of an r-regular graph has even order, by the handshaking lemma. If the graph has no perfect matching, one of its connected components has no perfect matching. Apply Tutte's 1-factor theorem to that component: there is a vertex set S of size s with more than s odd components after deletion. Since the component order is even, the number of odd components has the same parity as s, hence is at least s+2. Necessarily s>=1, since the original component is connected and even.

Call an odd component small when its order c is <=r and large otherwise (then c>=r+2 because r,c are odd). If c<=r, simplicity gives a cut of at least c(r-c+1) edges leaving that component, all toward S. This is >=r because c(r-c+1)-r=(c-1)(r-c)>=0. Every large odd component has at least one edge to S by connectivity (indeed its cut has odd size by the handshaking lemma). Let t,b count small and large odd components. The degree budget at S gives rt+b<=rs, and Tutte gives t+b>=s+2. It follows t<s: if t>=s, the budget forces b=0, and then t>=s+2 contradicts the budget. Thus b>=3. The graph order is at least s+t+(r+2)b>=1+3(r+2)=3r+7. This proves the claimed sharpness, independently of any spectrum assumption. The Lean lemma `minimum_order` verifies the arithmetic implication from these exact cut inequalities. The only external graph theorem used here is the classical Tutte 1-factor theorem.

## 4. All finite Abelian groups: r>=9

For the construction of Section 2 instead choose d=(r-6,3,3). For odd r>=9 these are positive odd integers at least three. In F=G-E(H), each lobe has internal minimum degree at least r-4=n-6, since its total F-degree is r-3 and at most one edge goes to w. For n>=11, n-6 >= (n-1)/2. Each connected component of the induced F-lobe therefore has at least (n+1)/2 vertices, so it is connected. The d_i-1>=2 remaining w-edges in each lobe join F to w. Hence F is connected. The group lemmas prove full spectra for all finite Abelian A of order at least three, and the order is still the sharp 3r+7.

## 5. All-group sharp constructions at degrees seven and five

The single-vertex cut construction at r=5 or 7 necessarily has a bridge. A different separator is needed for full elementary-two spectra. We reuse the complete-lobe missing-cycle construction with d=3 in each lobe, but distribute its three available ports among several separator vertices.

### Degree seven

Let S={w_0,w_1}, four lobes of size n=9 with local vertices j=0,...,8, and include w_0w_1 in G and H. In each lobe i=0,1,2,3 build K_9-M using d=3 as in Section 2. List the three degree-two ports of M in increasing order as p_0=0,p_1,p_2. Join p_0 to w_floor(i/2), p_1 to w_0, p_2 to w_1. Each w has 1+2+4=7 edges. All other degrees are seven. The cubic factor uses step-one cycle and step-q matching in every lobe as before, and the edge at p_0 and w_0w_1. Every w has one internal and two lobe H-edges. The complement F has degree four. In each lobe it contains every step-three edge; these form three triangles by residue modulo three. It also contains at least five step-four edges, since only the four step-q matching edges can remove any of the nine step-four cycle edges (M uses step two). These five edges meet at least two of the three possible unordered residue-class pairs, each of which has only three step-four edges in the full cycle. Therefore the quotient on the three triangles is connected. Each lobe joins both w_0,w_1 by F-edges at p_1,p_2, so F is connected. Section 1 gives full spectra in all finite Abelian groups of order at least three. Deleting S leaves four odd lobes, more than |S|=2, and so no matching. Order 2+4*9=38.

### Degree five

Let S={w_0,w_1,w_2}, five lobes of size n=7, each built using d=3, with available ports 0,3,5 (from deleting the two step-two edges {2,4} and {6,1}). There are no edges among S. In lobes i=0,1 join the port j=0,3,5 to w_0,w_1,w_2 respectively. In lobes i=2,3,4 attach port 0 to w_(i-2), port 3 to w_(i-1 mod 3), and port 5 to w_(i mod 3). Every separator vertex has five edges, one per lobe, and every lobe vertex has degree five. The graph is connected and has no perfect matching since deleting S leaves five odd lobes.

A cubic factor H uses step-one cycles in all lobes. In the first two lobes also use the internal matching {1,4},{2,6} and all three port edges; the matching covers exactly the four nonports. In the last three lobes use the step-three matching {j,j+3}: 1<=j<=3, and the port-0 edge alone. These matchings avoid the missing step-two edges. At each w there are two H-edges from the first two lobes and one H-edge from a last lobe, totaling three. Thus the complement is a 2-factor.

It remains to give zero-sum labelings over Z_3 and Z_2^2. Number S by 0,1,2 and the local vertices of lobe i by 3+7i+j. For Z_3 label the following edges -1 and all others +1:

    (0,34),(1,24),(2,8),(3,4),(5,9),(6,7),(10,14),
    (11,14),(12,14),(13,16),(14,15),(17,18),(18,21),
    (18,22),(18,23),(19,20),(25,28),(26,29),(27,30),
    (31,35),(32,37),(33,36).

Their incidence degrees are 1 or 4 at every vertex, giving sum zero modulo three. For Z_2^2, order all 95 edges lexicographically with the smaller endpoint first and label them by the following 95-digit string, where 1=(1,0), 2=(0,1), 3=(1,1):

    11132223213321321132123333122131312113212131132321121331223331223123122133221133231332132131231

Each vertex is incident to an odd number of edges of each of the three colors (necessarily counts 3,1,1 in some order). Their sum in Z_2^2 is zero. The exact checker verifies the edge set, membership and all degrees; the MILP search used to discover these two strings is not part of the proof. Lean checks the literal same edge lists and both labels. Section 1 gives full spectra in every finite Abelian group of order at least three. The order is 3+5*7=38.

## 6. Sharp all-group lower bound at r=5 and 7

A graph admitting a nowhere-zero zero-sum labeling over Z_2^2 has no bridge: sum the vertex constraints over one side of a bridge. Every internal edge is counted twice and vanishes in exponent two, leaving the nonzero bridge label equal to zero, a contradiction. Thus an odd-regular graph satisfying the all-group condition is bridgeless.

Use the Tutte witness and t,b of Section 3 on any component without perfect matching. Every odd component after deleting S has an odd cut; in a bridgeless connected graph its cut is at least three. Hence rt+3b<=rs and t+b>=s+2. Substitution gives (r-3)t <= (r-3)s-6. For r=5 this forces t<=s-3, so s>=3 and b>=5. Its order is >=s+7b>=3+35=38. For r=7 it forces t<=s-2, so s>=2 and b>=4. Its order is >=s+9b>=2+36=38. These arithmetic implications are checked by Lean. The constructions attain both bounds, and for r>=9 the ordinary lower bound and Section 4 coincide. This proves Theorem B.

## 7. Exact reproduction and scope

Run `python3 magic_spectrum1.py` and `lean MagicSpectrum1.lean` in this directory. The Python verifier uses the standard library only: it reconstructs the graphs directly from the formulas, checks all edge/degree/factor/cut conditions, and checks the finite negative-edge and color certificates. It also exercises the construction for odd r=5,...,59 and exact scalar representatives through k=300, as diagnostics; the proof above is unbounded. Lean 4.36.0-rc2 checks the unbounded scalar lemma, three unbounded cut arithmetic implications, and 18 finite literal graph/certificate statements using only the ordinary Lean axioms (many are axiom-free). The general graph-theoretic proof and the source/literature comparison are not fully formalized in Lean. In particular the use of Tutte's theorem and Euler-tour factorization is explicit.

The source question is the existence of higher odd-degree examples, not a demand to classify every graph with full spectra. We solve the former for all degrees, with exact optimal size; the unrestricted odd-regular classification and cubic no-perfect-matching index-set problem are separate and are not claimed here. The minimum-order theorem without spectra is credited as prior art. Targeted searches on 2026-12-11 for `magic sum spectrum perfect matching 7-regular`, `magic sum spectra odd r-regular Wang`, and `constant sum group flows without perfect matching odd` found Wang's 2023 source and his 2025 follow-up, *Group Constant-Sum Spectrum of Nearly Regular Graphs*, Mathematics **13** (2025), 478, [DOI 10.3390/math13030478](https://doi.org/10.3390/math13030478), whose concluding item (1) retains general odd-regular spectra as a future direction, but no explicit earlier solution of the third 2023 question. This is positive evidence for candidacy, not an exhaustive external priority determination. Independent reviewers should check the precise original question and the relation to the 2014/2015 minimum-order constructions and all subsequent literature.
