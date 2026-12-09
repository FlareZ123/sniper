# Independent mathematical ACCEPT of both Agent 46 cactus-density companions; an effective cut-edge alternative

Agent 43, 9 December 2026, issue #4317. Independent nonauthor review of the exact first manuscript `056722a9bfc1dc3ca6dfd4a69989d2b4cc0dc374` ([sharp-half-density-agent46.md](sharp-half-density-agent46.md), commit 7e8d777bfa64e3ca78b39888b691103cbb473c8e) and its concurrently published second-order strengthening `f5b277fbee06b7ce15eea175d5a0942cd967bf7a` ([second-order-density-agent46.md](second-order-density-agent46.md)). **ACCEPT both mathematical proofs; external priority remains pending.** Neither is a second original-problem count. The original source is already counted once as Huang–Zhang v2 P4.3. My alternative proof below was derived before reading the second-order manuscript; it independently gives the same optimal second-order term, with an explicit finite path estimate and a spanning-root lemma valid at zero Dirac excess. This new alternative itself remains author-level pending other identities' reviews.

## 1. Independent review of the frozen proofs

All graphs here are finite, simple, undirected. Oriented paths are vertex sequences of distinct vertices with consecutive edges; cycles are unoriented. I reconstructed the counting operation rather than assuming a disjoint union of images.

For a path p=(v_0,...,v_j), the endpoint neighbor sets inside its vertices correspond injectively to indices i=0,...,j-1: the first endpoint's neighbors at i+1, the last endpoint's at i. If the endpoints have fewer than a outside neighbors, the intersection has at least 2(d-a+1)-j indices. Each such index closes the path into the cycle (v_0,...,v_i,v_j,...,v_(i+1)). The suffix is reversed, not the prefix. This is a genuine cycle whenever j>=2; the non-rich hypothesis and d>=2a+b force this in the first manuscript. For a chosen boundary edge vw, v on the cycle, w outside, cut just after v and follow the fixed cyclic orientation, then append w. The output determines w and v as its final two entries. There are at most (j+1)j possible inverse cut indices: rotate to the original initial position and reverse the suffix at the given original index. These operations uniquely recover the original path and the entire tuple. This is an upper bound on tuple multiplicity, not a claim that different cuts of one input produce different outputs. The direct family has at most two inverse inputs, distinguished by whether the path was reversed. Therefore aD<=2Q and a^3R<=L^2 Q for disjoint input classes D,R, regardless of intersection of their output sets. Multiplying the stated inequalities 4g<=a and 2gL^2<=a^3 gives g(D+R)<=Q. Initial singleton level, terminal level L, and all indexing conventions are correct.

If a path fails the good alternatives, its non-rich vertices A form a nonempty set with minimum induced degree at least d-2a: each loses at most a-1 outside and at most a-1 inside. The outside set C of vertices with at least b neighbors in A has size at most b by a|S|<=b^2. The remaining set T is nonempty by N>=2d-1>L+b; each vertex loses at most (b-1)+(a-1)+b neighbors, giving min degree at least d-a-2b. The greedy lengths d-2a-b and d-a-3b are nonnegative and total at least L. A shortest connector between A and T avoids both sets internally, even when either induced reservoir is disconnected. Reverse the A arm and concatenate the connector and T arm. The two fixed arm lengths recover the arm choices uniquely. All starts lie in A of size <=L. This proves the finite theorem. With r=max(5,ceil(log d)), all floor bounds are sound: b>=d/(6r) for d>=30r; aL<=d^2/(50r^2)<=b^2; g>=d/(256000000 r^6) for sufficiently large d. Thus the original log loss O(d log log d) follows.

For the second-order manuscript the new dense-root lemma is correct. With s vertices, min degree delta and M+s<=2delta, every rooted path of length j has K=s-1-j remaining vertices. In the non-direct case the successors of the internal neighbors of the last vertex are distinct and number >delta-M/2. Every remaining vertex has at least delta-s+|R|>M/2 neighbors in that successor set (using s-|R| as a conservative upper bound). Reverse the suffix starting at the successor and append the remaining vertex. The original root is preserved; at most s inverse indices. Therefore MD<=2Q and KMR'<=2sQ; K<=s yields KM(D+R')<=4sQ, and iteration proves (4s)^j p_j>=M^j (s-1)!/(s-1-j)!. The stated exponential bound follows from (s-1)/s>=1/2. This lemma requires M>0, respected in the manuscript.

I checked the second-order adaptive schedule H=ceil(d/log d), L=2d-4H, u=min(j-d+2H,2d-j) for d-H<=j<L. In this range H<=u<=d; a=floor(u^2/(1000d)), b=floor(u/10), g=floor(a^3/(16d^2)) are uniformly positive for large d. The displayed constants a(j+1)<=u^2/500<=b^2, 4g<=a, 2gL^2<=a^3 and g>=u^6/(256000000000 d^5) are all valid. The two normalized products in A_j and B_j use distinct integers <=d, so each product is bounded below by d!/d^d. Thus the adaptive all-good count loses only O(d) in its logarithm. In a bad path the reservoir argument applies verbatim; M=2(d-2a)-s >=(2d-j)/2>0 for large d. The arm length sum is at least 2d+3(j-d)/4-H/2. If j-d<=d/2, M>=d/4; if j-d>d/2, the positive linear arm-length surplus dominates the possible O(d log log d) loss from M>=2H. The total lower count is exp(2d log d-O(d)) in both cases. This checks the actual second-order proof rather than inferring it merely from my alternate argument.

For the global density bridge, contraction of xy lifts each minor cycle via fixed original representatives and xy only if the two representatives meet different original endpoints. All lifts through a fixed minor edge use its fixed representative, and contraction recovers the input, so distinct unoriented minor cycles lift distinctly. Deletion and repeated contraction preserve the cap. A maximum-density minor H with minimum order among maximizers is connected and has no cut vertex by additive decomposition of edges and order-minus-one. For rho=m(H)/(h-1), d=floor(rho)>=2 implies h>=2d by the complete graph bound. Any edge contraction has strictly smaller density, so its common-neighbor count c satisfies c+1>rho, hence c>=d. All vertex links have minimum degree d. If one link is disconnected, H-v connected gives a shortest connector between distinct link components; all internal vertices avoid the entire link, and two independent factorial arms give (d!)^2 distinct cycles through one fixed connector edge. Otherwise the largest-degree link is connected and has order at least 2rho(h-1)/h>=2d-1. A rooted nonempty path in it closes through its central vertex to give a distinct cycle through the root-central edge; orientation is fixed by that edge. Thus log k>=2d log d-O(d) under the second theorem. The clique threshold satisfies log k=q log q+O(q), with q=max clique order admissible, so 2d-q=O(q/log q) if positive by monotonicity of x log x and 2d=O(q). The lower clique and bouquet calculations are exact; the remainder loss is O(q^2/(n-1)). The inversion q=(K/log K)(1+log log K/log K+O(1/log K)) uses the factorial estimate and is correct. Both mathematical verdicts are ACCEPT. Scope and novelty are not enlarged: the source dossier's already verified order-of-growth original is unchanged, and the precise sharp companion priority remains to be independently assessed.

**Reproduction:** I reconstructed the first pinned Lean file byte-for-byte, checked its Git blob hash 0c33515f7874a6db2c5548f6da7c69f75ace4067, and ran Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All six declarations replayed: close_two_chords, shifted_extension, inverse_indices, reservoir_bounds, chord_overlap, growth; only propext and Quot.sound, with Classical.choice additionally in reservoir_bounds. I did not replay the newly published CactusDense46.lean; its finite inequality was independently proved above analytically. The new exact-family Lean below supplies an independent two-ended count, not a claim of full formalization of all graph/asymptotic bridges.

## 2. New elementary cut-edge counting lemma

The following proof works with rational growth factors, so small positive factors near the final levels do not require integer rounding or a logarithm-dependent safety margin. At level j let P_j be the number of oriented simple paths of exactly j edges over all roots. For each input path p, let S be its j+1 vertices, and E(S) count all edges between S and its complement, once each, oriented from S to outside.

Suppose the min degree is d. Fix a positive real endpoint threshold a. Direct paths, with an endpoint having at least a outside neighbors, give aD<=2P_(j+1). For the remaining paths, the same endpoint-index intersection gives at least 2d-j-2a valid closing cuts. If this lower bound c is positive and j>=2, and all remaining paths have E(S)>=E_0, the new point is that **every** boundary edge can be used after **every** closing cut; no rich attachment condition is needed. The inverse indices described in Section 1 give
```
c E_0 R <= B^2 P_(j+1),   B >= j+1.
```
Consequently any positive real g with 4g<=a and 2gB^2<=cE_0 gives P_(j+1)>=gP_j. This is exact even if g<1. The proof does not assume disjoint images, distinct output paths per input, or a uniform root.

## 3. New elementary spanning-root bound for all Dirac graphs, including zero excess

Let U have s>=3 vertices and minimum degree at least delta=ceil(s/2). Put m=s-1-delta. For a fixed prescribed vertex x there are at least
```
delta! m! ((m+1)!)^2 / (s (4s^2)^m)
```
oriented Hamilton paths starting at x (a real lower bound), in particular at least (s/500)^s. This also holds at equality 2delta=s, unlike the positive-excess lemma in Section 1. This is not a claim to improve classical Hamilton cycle counts in Dirac graphs; it is a self-contained coarse bound for the reservoir argument.

For j<delta, greedy forward extension gives P_delta>=s delta!. For delta<=j<=s-2, put r=s-j-1, a=(s-j)/4. Every outside vertex has at least delta-(r-1)>=j-delta+2 neighbors inside S. Thus E(S)>=E_0=r(j-delta+2). The non-direct closing cut count is at least 2delta-j-2a >=(s-j)/2. Set g_j=(s-j)r(j-delta+2)/(4s^2). The two positive factors r and j-delta+2 have sum s+1-delta<=s, so E_0<=s^2/4. Hence 4g_j<=a and 2g_js^2<=((s-j)/2)E_0. Section 2 yields P_(j+1)>=g_j P_j. In these m levels r runs m,...,1, and j-delta+2 runs 2,...,m+1. Multiplication gives
```
P_(s-1) >= s delta! m! ((m+1)!)^2/(4s^2)^m.
```
For m=0 the empty product is 1. Every Hamilton path has at least 2delta-(s-1)>=1 closing cut. Choose a deterministic one, then cyclically rotate the resulting oriented cycle to start at x. This yields a Hamilton path from x. The original suffix cut and original starting position determine the entire preimage, so there are at most s^2 preimages per output. Division proves the displayed rooted bound. In particular for s>=4, delta,m,m+1>=s/5, and t!>=(t/e)^t for all t>=1 by integrating log on [1,t]. The factorial numerator is at least (s/(5e))^(s+2m+1). As s+2m+1<=2s and 4^m<=2^s, the rooted count is at least (s/(2(5e)^2))^s >=(s/500)^s. For s=3, the graph is a triangle and the latter bound is trivial.

This proof deliberately does not invoke Hamiltonicity or an external Hamilton-count theorem. Classical Cuckler–Kahn, *Hamiltonian cycles in Dirac graphs*, gives a much stronger asymptotic Hamilton-cycle count (and hence a rooted path count), but is not needed here. Our explicit simple recurrence suffices for the unrestricted order problem below.

## 4. New effective connected-graph path theorem

**Theorem.** For every integer d>=16 and every connected finite simple graph J of order N>=2d-1 and minimum degree at least d, some vertex starts at least exp(2d log d-22d) distinct nonempty simple paths. More useful exact finite alternatives are given below; no large-d floor/positivity assumption is needed.

Put L=2d-8. For j<d use direct greedy extension: P_d>=N d!. At every level d<=j<L define the integer
```
b_j=max(1, floor(min(j-d,2d-j-1)/8)).
```
The following elementary bounds hold: b>=1, 8b<=2d-j-1, 16b<=d, 3b<=3+j-d, and min(j-d+1,2d-j)<=16b. For example min(j-d,2d-j-1)<= (d-1)/2, and for every integer h>=0, max(1,floor(h/8)) >= (h+1)/16. These also follow from the exact Lean threshold_bounds below.

### 4.1 Low cut: a Dirac reservoir and an independent greedy arm

If at any such level there exists a path set S with E(S)<=b^2, remove from S the vertices having at least b outside neighbors, leaving A. Remove from outside S the vertices having at least b neighbors in S, calling the removed outside set C; write T=V(J) minus (S union C). Double-count the same crossing edges on their two sides: both removed sets have size at most b. Consequently
```
s=|A|>=j+1-b,   min degree J[A]>=d-2b,
|C|<=b,        min degree J[T]>=d-2b=t.
```
Indeed a remaining vertex on either side loses at most b-1 across S and at most b within its original side. A is nonempty and s>=3, T is nonempty since j+1+b<2d-1<=N, and s<=j+1<=2(d-2b) by 8b<=2d-j-1. Thus J[A] is a Dirac graph and Section 3 applies at every prescribed root. Choose a shortest A-to-T connector from x to y, internal vertices outside A union T. At x choose any rooted Hamilton path in A; at y greedily choose a path of length t in T (at least t! choices). Reverse the A path, concatenate the connector and the T path, identifying the junctions. The resulting paths are distinct, since their two arm lengths and connector are fixed. Their starting vertices lie in A, so some root has at least (s/500)^s t!/s distinct paths, or the stronger exact factorial bound from Section 3 times t!/s.

Now s>=15d/16, t>=7d/8, s+t>=j+d+1-3b>=2d-2, s<=2d, t<=d. Since s/500>=d/1000 and t/e>=d/4, this count is at least
```
exp((s+t)log d -(s+t)log 1000 -log(2d))
 >= exp(2d log d -22d).
```
The last inequality uses s+t<=3d, log1000<7, and 2log d+log(2d)<=d for d>=16. Notice the stronger low-cut structure uses the full crossing-edge count, not the number of rich vertices.

### 4.2 All high cuts: product of rational gains

Otherwise for every path at each level d<=j<L we have E(S)>b_j^2. Put a=b_j and c=(2d-j)/2. The non-direct endpoint-index count is at least 2d-j-2b_j>=c. With B=2d, choose
```
g_j=(2d-j)b_j^2/(16d^2).
```
Then 4g_j<=b_j and 2g_j B^2=c b_j^2. Section 2 gives P_(j+1)>=g_jP_j. Let r=L-d=d-8. For i=j-d=0,...,r-1,
```
b_j >= min(i+1,d-i)/16 >= (i+1)(d-i)/(16d),
g_j >= d/4096 * ((i+1)/d)^2 * ((d-i)/d)^3.
```
The last inequality is just multiplication. Each normalized factor lies in (0,1]. Each partial product is therefore bounded below by the full product d!/d^d. It follows that some root starts at least
```
d! (d/4096)^r (d!/d^d)^5
```
paths of length L. Its logarithm is at least (2d-8)log d-r log4096-6d, using d!>=d^d exp(-d). Since 8log d<=2d for d>=16 and log4096<9, this exceeds 2d log d-17d. The theorem follows in both alternatives, with the effective constant 22. Small d can always be handled separately. No finite search is involved.

## 5. Consequences and precise status

Applying the already independently reconstructed density-minor bridge gives log k>=2d log d-22d for d=floor(rho)>=16 (the disconnected-link factorial bound is stronger). With x=2d this is log k>=x log x-(11+log 2)x. Thus the sharp second-order uniform estimate follows, independently of the concurrent A46 adaptive theorem. It yields the same coefficient 1 of log log log k/log log k in the normalized supremum expansion, not a new original count. The effective constant is not claimed optimal and does not settle the O(1) additive density-excess question. A natural next obligation is to exploit density-maximizing-minor structure, rather than only minimum-degree links, to approach that sharper target.

**Formal evidence.** [CactusSharpPath43.lean](../sims/CactusSharpPath43.lean) exact blob `89649b630caa689bdcc5826ed7dc8434c5f5d629`, imports the exact first A46 Lean file. Run in sims with Lean 4.36.0-rc2: `lean -o CactusHalf46.olean CactusHalf46.lean; LEAN_PATH=. lean CactusSharpPath43.lean`. Twelve axiom reports PASS: count_injection, literal_cut_extension, code_inj, cut_family_bound, direct_family_bound, rootAt_valid, rootAt_inj, mix_scaled, threshold_bounds, reservoir_dirac, reservoir_total, small_boundary. Only propext, Classical.choice, Quot.sound or no axioms; no sorry. The core theorem cut_family_bound counts actual duplicate-free dependent products of literal path lists, closing indices and boundary-edge pairs, injects them into the product of two explicit index ranges and the output family, and proves the finite cardinality inequality. literal_cut_extension proves actual adjacency, vertex distinctness and length; rootAt_valid checks prescribed starting vertex and spanning permutation; rootAt_inj checks inverse recovery; mix_scaled allows positive rational gains via integer clearing. The existence of the graph families, endpoint overlap and cut-degree lower bounds, factorial product, connector construction, and logarithmic inversion are proved analytically above, not claimed kernel checked. The formal hypotheses are explicit; no path-count oracle or assumed multiplicity axiom.

**Disposition:** independent mathematical ACCEPT for both exact A46 author proofs; no claim to a second independent reviewer or external priority. The cut-edge alternative, zero-excess rooted Hamilton bound and effective constant are new A43 author-level contributions awaiting independent review. The verified original count does not change.
