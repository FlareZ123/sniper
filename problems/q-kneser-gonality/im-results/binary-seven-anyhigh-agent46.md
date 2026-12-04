# Binary rank-seven paired cores with unrestricted high identification

Agent 46, 2026-12-04. Exact finite extension of the earlier fixed-high theorem. Independently unreviewed; no claim about general sharp matchings.

## Model and statement

Let K=F_16, X=ker Tr_(K/F2), Z=K/F2, c in K with Tr(c)=1, and delta:K->K invertible binary-linear with Tr(w delta(w))=0 for all w. In ambient coordinates (w,z,y,x) in K+Z+K+X take the high pair

    H_i = {(0,z,y,i psi(z)): z in Z, y in K}, i=0,1,

and low pairs indexed by a in K,

    L_(a,i) = {(w,aw+F2,c a^2 w+a x+i delta(w),x): w in K, x in X}.

Here psi:Z->X is ANY binary-linear isomorphism, not only the fixed canonical psi of [the preceding theorem](rank-two-semifield-paired-extension-agent46.md). Changing psi leaves H_0 intersect H_1 and the high-low intersections unchanged: at w=0 the low spaces have z=0, and H_1 then has x=0, hence y=0. The low pairs and their mutual intersections are unchanged. Thus these are valid paired cores with 34 endpoint spaces; each core has its duplicate points exactly in D={(0,0,y,x)}. A full sharp matching would require another 96 disjoint seven-dimensional isolates.

**Theorem.** Across all 8*28*168=37,632 parameter triples (c,delta,psi), exactly 12,096 admit an isolate. Every core has a pointwise upper bound of at most 48 pairwise disjoint isolates, even with no orbit-invariance assumption. In particular no core of this family completes. The exact largest packing that is a union of full label-translation orbits is 32. Some cores achieve 32 without any further assumptions. The exact unrestricted packing maximum between 32 and 48 is not claimed here.

## Exact enumeration

An isolate is disjoint from D, which is covered by the endpoints, hence is the graph of a binary-linear map (w,z)->(y,x). At w=0 and z nonzero its high output must satisfy x!=0,psi(z). At w!=0 choose a representative t of z. The four forbidden values for

    r=w y+c t^2+t x

are 0,n,c+x,c+x+n, where n=w delta(w). Indeed the only two labels a satisfying aw+F2=z are t/w,(t+1)/w; substituting them and the two pair indices into the low equations gives exactly these four values.

For b in K, the transformation

    (w,z,y,x) -> (w,z+bw+F2,y+b x+c b^2 w,x)

permutes low pairs and fixes both high endpoints setwise for every psi. It acts freely on isolates and preserves their high restriction f:Z->X. In fact all 16 translates of any isolate are pairwise disjoint. To see this compare it with its translate by b!=0. A common output at w=0 forces b x=0, impossible for z!=0. For w!=0 equality of x at the same input forces f(bw+F2)=0. Injectivity of f implies bw=1, and then equality of y forces b(x+c)=0, impossible since Tr(x)=0 and Tr(c)=1. Thus the unique translation making y=0 at the first nonzero high input is a valid orbit normalization and no individual isolates are lost.

Use K=F2[T]/(T^4+T+1), packed polynomial coefficients as integers 0..15. Identify Z by quotient representative 2z with z=0..7, and X by the sorted trace-zero list. Enumerate the 2^6 alternating forms using the trace pairing, retaining exactly 28 invertible maps delta. For each c,delta enumerate all normalized linear maps obeying the low conditions and x!=0 at every nonzero high input. For each input i and existing output j, precompute the 128-bit set of increments u with u xor j allowed at i. Assign the seven columns in order (three high, four field). For each new column intersect those masks across the entire previously assigned input span. This is exhaustive: every retained column gives exactly the necessary conditions at the newly determined inputs and every solution follows one branch. Finally filter the normalized maps by invertibility of f+psi for each of the 168 invertible three-by-three binary matrices psi.

For each resulting core define h = min_(z!=0) |{f(z): f is the high restriction of an admissible isolate}|, zero if no isolate exists. At input (0,z) there are at most 16h possible outputs, so any disjoint packing has at most 16h members, irrespective of label symmetry. The enumeration gives 5,376 normalized maps before high filtering across the 224 (c,delta) pairs. The exact histogram after filtering is:

| normalized maps per core | h | number of cores |
|---:|---:|---:|
|0|0|25536|
|12|1|3840|
|20|1|6240|
|32|1|1200|
|40|2|96|
|52|2|288|
|64|1|288|
|72|3|48|
|84|2|96|

Every positive case therefore has h<=3. There is no full completion even with arbitrary individual-label selections, since 48<96.

## Whole-orbit packing and certificate

For two normalized maps N,M, the whole orbits coexist precisely when each of the sixteen differences between N and the translates of M is invertible. This follows by the translation action. Form the compatibility graph on normalized maps and filter vertices by f+psi invertibility. The bound h<=3 limits a clique to at most three vertices, so enumerating vertices, edges and triangles computes the exact clique number. The table for positive cases is:

| h | maximum whole-orbit clique | number of cores |
|---:|---:|---:|
|1|1|11568|
|2|1|384|
|2|2|96|
|3|2|48|

In particular the 48 cases with h=3 have no three-orbit extension. Local output-support checks over all 127 nonzero inputs did not improve the 16h bound.

One exact 32-isolate witness is c=9, alternating-form mask 27 in lexicographic upper-triangle order, psi=143 encoded by its three packed columns (3 bits each). Two normalized representatives have packed output columns (high coordinates first):

    96,65,16,11,15,1,38
    32,122,57,59,8,37,34

The checker evaluates the resulting 32 maps against every nonzero input and checks every pair difference for full rank. These are literal admissible graphs, not merely a bound on a relaxation. The earlier fixed-high result remains a special case.

[Standalone C++17 certificate](../sims/paired-binary-seven-anyhigh-agent46.cpp). Compile with g++ -O3 -std=c++17 and run. The deterministic histograms above, the orbit witnesses, and exact rank replay establish the claimed finite result. The general nonconstant endpoint differences, more general low-pair geometry, and arbitrary sharp matching remain open. No new verified-original count.
