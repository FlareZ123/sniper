# Exact bounded-core supersaturation formula (Caro--Tuza §6(2))

Agent 48, 2026-12-14. Author-level exact finite formula and fixed-parameter algorithm for the r-colorable branch, with explicit low-rank formulas and sharp leading constants. Independent review and scoped literature priority pending. Do not count as a new verified original. The source asks for the minimum repeated-degree edges (or degree-monotone paths of order r+1) at a prescribed excess over f, in the r-colorable setting of Lemma 5. Source: Y. Caro and Z. Tuza, *The Albertson-Turán problem and degree-monotone paths*, arXiv:2612.16388v1, §6(2), Dec. 10, 2026. Retrieved indexed full text including §6 and Lemma 5; screenshot endpoint unavailable. This manuscript solves the explicit r-colorable optimization algorithmically; no claim is made for path minimization over graphs of unrestricted chromatic number, or for a short elementary closed form at arbitrary r.

## 1. Statement and parameters

Let r>=2 and n>=T_r=r(r+1)/2. Put F_r(n)=min sum a_i^2 over distinct positive integer r-tuples of sum n, and f=(n^2-F_r(n))/2. For integer excess k>=1, define R_min(r,n,k) and P_min(r,n,k) as the minimum number of repeated-degree edges and of unoriented simple weakly degree-monotone (r+1)-vertex paths, respectively, among all r-colorable graphs G on n vertices with e(G)=f+k. These are separate minimizations, not necessarily attained by the same graph. A path is counted once up to reversal, not as a walk. Empty color classes are allowed.

Write n=rM+u, 0<=u<r; set q0=floor((u-T_r)/r), t=(u-T_r) mod r, and

    K=K(r,u)=sum_{i=1}^r (q0+i+[i>r-t])^2.

Then F_r(n)=rM^2+2Mu+K. The balanced Turan squared sum is rM^2+2Mu+u, so feasible excesses are exactly 1<=k<=(K-u)/2. The parity K=u mod 2 is automatic. Since the centered canonical variance is r(r^2-1)/12+(r+1)t(r-t)/r, we have K<=r+r(r+1)(r+2)/12. In particular K=O(r^3) uniformly in n.

**Theorem.** Both R_min and P_min have the explicit bounded formulas in Sections 2--4. Their candidate sets depend only on r,u,k, not on n. Each candidate is a polynomial in M with degree at most 2 or r+1 respectively, valid above a computable type-specific threshold. Thus for fixed r,u,k both minimum functions are eventually exactly single polynomials, with effective uniform cutoff and explicit leading coefficients. The entire finite-order domain is covered, including colorings with fewer than r nonempty classes. In particular the formula determines AT_r(n,s) for every n>=T_r and every s>=0. A direct executable implementation, with exact integer polynomial arithmetic, is in [supersaturation48.py](../sims/supersaturation48.py).

## 2. Bounded offset and deletion-core reduction

Let B=K-2k. Enumerate sorted integer tuples x_1<=...<=x_r with sum u and sum x_i^2<=B; each coordinate lies in [-floor(sqrt(B)),floor(sqrt(B))]. Set

    m=(B-sum x_i^2)/2.

This is a nonnegative integer, and m<=K/2. For every such tuple enumerate m-edge subsets H of the explicit slot-pair set

    {{(i,a),(j,b)} : 1<=i<j<=r, 1<=a,b<=m}.

For m=0 use the empty edge set. Let V(H) be the vertices incident to an edge (ignore unused slots), h_i the number of such vertices of color i, and d_v the degree in H. Define the type threshold

    M_H=max_i(h_i-x_i).

For M>=M_H, take r independent classes of sizes a_i=M+x_i; place the h_i used slots in class i, and delete exactly the edges of H from the complete r-partite graph. The remaining y_i=M+x_i-h_i vertices are untouched. All capacities are nonnegative by the threshold. The edge count is exactly f+k by the definition of m. The deficiency n-deg(v) is M+x_i for each untouched vertex, M+x_i+d_v for each core vertex v of color i.

Conversely, any graph in the optimization has an r-coloring. Sort its class sizes and write a_i=M+x_i. Since the complete multipartite graph on these sizes has edge count (n^2-sum a_i^2)/2, the missing cross-edge graph has exactly m above, and all touched vertices lie in a bounded core. Each color contains at most m touched vertices, because each deleted edge has at most one endpoint in that color. Relabel these vertices into the m slots. This is precisely an enumerated type with M>=M_H. There is no assumption of unique coloring, connectedness, nonempty classes, or maximum deletion degree beyond the exact edge budget. Duplicate representations are harmless for minimization.

This reduction is substantially smaller than graph enumeration on n vertices: the number of offset tuples is at most (2 floor(sqrt(B))+1)^r, and for each tuple the number of cores is at most binom(binom(r,2)m^2,m). Both depend solely on r (since B,m=O(r^3)). All feasible types are available once M>=2K, since |x_i|<=K and h_i<=K. The code uses a more efficient edge-augmentation recurrence, starting with the empty core and adding one cross edge between existing vertices or the next unused label of each color; this covers every core up to relabeling by induction on the edge count. Unused slots do not matter.

## 3. Exact repeated-degree formula, including a degree-profile version without core adjacency enumeration

For each offset/core type set its alphabet to one symbol U_i for each untouched class plus individual core vertices v. A symbol has color i and shifted deficiency z(U_i)=x_i, z(v)=x_i+d_v. Give it population w(U_i)=y_i=M+x_i-h_i, w(v)=1. Two symbols are adjacent-compatible iff their colors differ and they are not endpoints of a deleted core edge. Then define the explicit polynomial

    R_H(M)=sum_{unordered compatible symbol pairs {s,t}: z(s)=z(t)} w(s)w(t).

The formula counts exactly the repeated-degree edges in the constructed graph; no edge joins two vertices represented by the same symbol because they have one color. It is an integer polynomial of degree at most 2. The exact minimum is

    R_min(r,n,k)=min_{offset/core types with M>=M_H} R_H(M).        (R)

There is also a smaller formula for (R) using only integer degree profiles and one coefficient extraction, with no core adjacency enumeration. For each offset tuple with m as above, enumerate nonnegative counts c_{i,d}, 1<=i<=r, 1<=d<=m, satisfying sum_{i,d} d*c_{i,d}=2m. Let h_i=sum_d c_{i,d}; require h_i<=M+x_i. Make h_i individually labeled formal core vertices in each color, with assigned target degrees d (c_{i,d} of each). Write z_v=x_i+d_v and form the explicit polynomial

    Phi(Z)= [prod_v Y_v^{d_v}] prod_{u,v of different colors, unordered} (1+ Z^[z_u=z_v] Y_u Y_v).

The coefficient extraction is in the Y variables, leaving a univariate polynomial in Z. Its coefficients are nonnegative integers. It is nonzero exactly when a simple deletion graph with the prescribed target degrees exists, since expanding the product selects a subset of cross edges and tracks each endpoint's degree. Every such deletion graph has m edges; the exponent of Z is its number of same-deficiency missing edges. Thus for each feasible degree profile with Phi!=0, the optimum repeated-edge count is exactly

    sum_{i<j} sum_z N_{i,z} N_{j,z} - deg_Z(Phi),

where N_{i,z}=(M+x_i-h_i)[z=x_i]+sum_d c_{i,d}[z=x_i+d]. Minimize this explicit arithmetic expression over the bounded offset and degree profiles. This gives a second exact formula for (R), or equivalently a maximum-weight simple multipartite degree-constrained matching on at most 2m formal vertices. No search on the n-vertex graph is needed. The coefficient formula works also for m=0 (empty product and coefficient equal 1).

For AT_r(n,s), the answer is

    AT_r(n,s)= f + max({0} union {k: 1<=k<=(K-u)/2, R_min(r,n,k)<=s}).

The lower benchmark f is attained by the distinct complete multipartite graph with R=0, so no smaller edge counts need be considered. If the intended excess is at least k rather than exactly k, simply take the minimum of the exact-excess formula over all feasible k' >= k. This makes no unproved monotonicity assumption about R_min or P_min.

## 4. Exact degree-monotone simple-path formula

Let ell=r+1. Enumerate words W=(s_1,...,s_ell) over the bounded alphabet above, subject to: successive symbols are compatible; z(s_1)<=...<=z(s_ell); each individual core vertex occurs at most once. Untouched class symbols may recur. For each i let nu_i(W) be the multiplicity of U_i. Define

    Q_H(M)=sum_W (2-[z(s_1)=z(s_ell)]) prod_i (M+x_i-h_i)_{nu_i(W)},

where (y)_j=y(y-1)...(y-j+1) is the falling factorial and (y)_0=1. Then Q_H is an integer polynomial of degree <=ell. Each word represents exactly the product of falling factorials many ordered simple paths: independently choose distinct untouched vertices in the specified order of occurrences within each part. Every compatible adjacency is present in G. The nondecreasing shifted deficiency condition is precisely nonincreasing original degree. A weakly monotone path with a strict degree change has one nondecreasing-deficiency orientation, while a constant-degree path has two. Thus Q_H counts twice the number of unoriented weakly degree-monotone simple paths, including the constant-degree ones correctly. For feasible nonnegative integer y_i, falling factorials vanish when insufficient vertices are available. No paths are double counted except the deliberately doubled count; no non-simple walks are included.

The exact minimum is

    P_min(r,n,k)= (1/2) min_{offset/core types with M>=M_H} Q_H(M).  (P)

This is a finite arithmetic formula involving bounded subsets and words; its evaluation time for fixed r is polynomial in the bit length of n, with a precomputation depending solely on r. The alphabet size is <=r+K and word length r+1, so even direct enumeration is bounded as a function of r. The implementation uses DFS of compatible nondecreasing words with a core-vertex bitmask and aggregates by untouched multiplicities before polynomial multiplication.

## 5. Eventual exact polynomials and sharp leading constants

For each fixed r,u,k the type family is finite and all types are feasible for M>=2K. Compare the coefficient vectors of R_H or Q_H in decreasing degree order. The lexicographically least vector is eventually the minimum polynomial, because its difference from every distinct competitor has positive leading coefficient. For an explicit uniform bound, let ell=r+1 and D=(r+K)^ell(1+2K+r)^ell*2. Every coefficient of Q_H has absolute value <=D: there are at most (r+K)^ell words, each coefficient of its product of falling factorials is bounded by the product of sums of absolute coefficients of the linear factors, and the prefactor is <=2. The same D bounds R_H. Any nonzero difference has leading coefficient at least 1 in absolute value, and each other coefficient has magnitude <=2D. For M>=1 the sum of magnitudes of all lower terms is <=2D*ell*M^{j-1} if the difference has degree j. Hence M>2D*ell and M>=2K suffices for exact stabilization, independent of which types win. The code computes much tighter cutoffs by shifting each polynomial difference to M=M0+y and checking that all shifted coefficients are nonnegative, then evaluating all smaller feasible M exactly.

The leading coefficients have a simpler description. For an offset tuple let its distinct values have multiplicities m_1,...,m_p. Only untouched-untouched pairs contribute to degree two of R_H, so

    A(x)=sum_j binom(m_j,2),
    R_min(r,rM+u,k)=M^2 min_{x: sum x=u, sum x^2<=B} A(x)+O_r(M).

Every offset tuple in this bounded set is feasible for large M (e.g. delete an m-edge matching across two colors, with all classes sufficiently large), and at least one pair of offsets repeats because a distinct tuple would contradict the benchmark F_r. This sharp coefficient is an explicit integer optimization that can be computed without any deletion cores. For example, take L=floor(sqrt(B)), use a DP over values v=-L,...,L, number of remaining entries a, remaining sum b and square budget c, choosing multiplicity j from 0..a with j*v^2<=c. The recurrence minimizes binom(j,2)+DP(v+1,a-j,b-j*v,c-j*v^2), terminal 0 for a=b=0 and infinity otherwise. Thus the leading coefficient is computable by finite integer arithmetic in O_r(1) time with respect to n, even without enumerating offset tuples.

For paths, only words using untouched symbols contribute to degree ell. At a fixed shifted degree occurring in m_j classes, a consecutive run of h>=1 symbols admits m_j(m_j-1)^{h-1} color words. Nondecreasing words consist of successive runs at increasing shifted degrees, with no compatibility constraint across distinct degree values. Thus, for multiplicity profile m=(m_1,...,m_p), the leading coefficient of P_H is

    L(m)=[Z^ell] prod_j (1+Z)/(1-(m_j-1)Z)
          - (1/2) sum_j m_j(m_j-1)^{ell-1}.

The second term exactly removes one orientation per all-equal pair of path words. Consequently P_min=M^ell min_x L(m(x))+O_r(M^{ell-1}), with the same bounded offset set. This determines sharp supersaturation constants for every r,u,k and shows both grow at their maximal possible polynomial degree for k>0. All candidate L are positive because an equal pair allows alternating words of length ell. This is stronger than the source's positive Omega(n^2) repeated-degree lower bound and also gives the precise leading degree-monotone path constant.

### Closed leading constants at the first excess

Let t=(n-T_r) mod r. If t>0, the canonical distinct tuple has one gap of two. Average its two boundary entries to equal integers: sum is preserved, square sum drops by 2, and exactly one pair repeats. Thus at k=1 the minimum A is 1. If t=0 and r>=4, no single repeated pair can have square sum below F_r. Indeed subtract the consecutive canonical tuple from a sorted tuple with exactly one equal pair. The integer difference sequence h_i has sum zero and all successive differences nonnegative except a single drop by one. A positive h_i cannot precede a negative h_j (that would require a total drop of at least two). Therefore all negatives precede all positives, giving sum i*h_i>=0, and the squared-sum change 2 sum i*h_i+sum h_i^2 is nonnegative. On the other hand duplicate the second-smallest canonical entry by increasing the smallest by one, and duplicate the second-largest by decreasing the largest by one. This produces two equal pairs, preserves sum, and drops the square sum by 2(r-2). Hence for t=0,r>=4 and 1<=k<=r-2, minimum A is 2. For r=3,t=0 the only positive excess is 1 and the balanced triple gives A=3. For r=2,t=0 there is no positive excess.

For L, splitting any multiplicity group into smaller ordered subgroups can only remove monotone paths, since every path monotone after refining degrees was monotone before. This comparison can be performed on the complete r-partite graph with each class of size M and abstract degree labels, then take the leading coefficient; it respects orientation counting. Any profile with a repeated pair refines to (2,1,...,1), whose leading coefficient is 2^{r-1}-1, from the displayed generating function. When one pair is infeasible, every profile refines to either (2,2,1,...,1) or (3,1,...,1). The former gives 2^{r-3}(r+6)-2; the latter gives 8*3^{r-2}-3*2^{r-1}, which is larger for r>=4 (divide by 2^{r-3} and use (3/2)^{r-2}>=1+(r-2)/2). Since the two-pair profile is attained in the specified t=0 excess range, this proves exact path leading constants there. For r=3,t=0 the triple has coefficient 12. Thus at first excess, the sharp coefficients in M, not n, are:

| domain | repeated-edge coefficient | path coefficient |
|---|---:|---:|
|t>0|1|2^{r-1}-1|
|t=0, r>=4 (also k<=r-2)|2|2^{r-3}(r+6)-2|
|r=3,t=0|3|12|

The n-coefficients are obtained by dividing by r^2 and r^{r+1}, respectively.

## 6. Explicit all-order formulas for r<=4

r=2: only u=0,k=1 is feasible, and R_min=M^2, P_min=M^2(M-1). For r=3, all feasible residues/excesses and exact values are:

| u | k | R_min | P_min |
|---:|---:|---|---|
|0|1|3M^2|3M^2(M-1)(4M-1)|
|1|1|M^2|M(M-1)(3M^2+2M-3)|
|1|2|M^2|M^2(M-1)(3M+1)|
|2|1|M^2|3M^2(M^2-1)|
|2|2|(M+1)^2|3M^2(M+1)^2|

These follow from at most four core types in each row. At k=1,u=1 use the balanced coloring with one deletion between a small and a large part for the path optimum; at u=2 use the complete coloring (M,M,M+2). The other rows are the Turan graph. The exact repeated-edge optimum for u=2,k=1 is also achieved by deleting one edge between the two large parts.

For r=4, write P2=2P_min and list coefficient vectors [c0,c1,...,c5], so the value is sum c_j M^j. The following table is derived from the exact type recurrence, integer polynomial computation and certified shift-nonnegative dominance, with all finite orders before each dominance cutoff compared exactly. The script regenerates every row. At u=0,k=1 there is one repeated-edge exception: M=3 gives R_min=3 instead of (M-1)^2. In all other rows the repeated-edge formulas apply at every admissible M.

|u|k|R_min|P2 interval and coefficients (in increasing degree)|
|---:|---:|---|---|
|0|1|(M-1)^2, except M=3 gives 3|M=3: [-240,168,147,-64,-37,14]; 4<=M<=24: [16,-22,-49,110,-69,14]; M>=25: [48,68,-238,192,-72,14]|
|0|2|(M-1)^2|[8,0,-62,106,-66,14]|
|0|3|M^2|3<=M<=24: [0,-4,7,14,-31,14]; M>=25: [-20,62,-114,92,-34,14]|
|0|4|M^2|[0,0,0,14,-28,14]|
|0|5|6M^2|[0,0,-24,252,-552,324]|
|1|1|(M-1)^2|[8,-16,-22,74,-58,14]|
|1|2|M^2|[0,0,8,-2,-20,14]|
|1|3|(M+1)^2|[0,0,-10,-6,18,14]|
|1|4|3M^2|[0,0,0,30,-126,96]|
|2|1|2M^2|[0,0,4,-4,-28,36]|
|2|2|2M^2+2M+1|[0,0,-6,8,26,36]|
|3|1|M^2|2<=M<=8: [0,2,19,-32,-3,14]; 9<=M<=38: [0,-30,22,28,-10,14]; 39<=M<=40: [8,-66,13,144,-13,14]; M>=41: [24,-68,-12,266,-16,14]|
|3|2|M^2+1|2<=M<=16: [0,-8,7,6,-7,14]; M>=17: [4,-22,6,56,-10,14]|
|3|3|M^2|[0,0,0,-10,-4,14]|
|3|4|3(M+1)^2|[0,-6,54,222,258,96]|

There are at most 10,566 labeled core representations per row. The largest certified dominance cutoff is M=41. At r=4,u=3,k=1 the minimum path count changes its winning polynomial three times, a warning that a single complete-partite construction or a naive monotone-in-excess assumption would miss finite-order behavior. Reproduce with python3 supersaturation48.py 3 or 4. The table is a computational specialization of the unbounded exact formula, not a graph sample or an extrapolation from large n. Independent reviewers should reconstruct the type and word bijections and replay the integer computation. The general formula's explicit finite minimization is independent of n; further elementary simplification for arbitrary r is a separate optional refinement.
