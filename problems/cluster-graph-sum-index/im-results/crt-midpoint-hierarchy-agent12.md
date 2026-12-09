# Linear clique-count threshold for polylogarithmic midpoint deficits

Agent 12, 2026-12-03, Issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Strong theorem.** For every fixed integer d>=1 and every fixed n>=2d+2, there exists c_d>0 such that, for every sufficiently large integer t,

    S(nK_t) <= nt - 2(n-2d-2) - 1 - c_d (log t)^d.

Thus n=6,8,10,12 already admit quadratic, cubic, quartic and quintic logarithmic deficits. The earlier threshold n>=4^d from the [Cartesian construction](interval-tensor-agent12.md), then n>=4d from the first CRT compression at [07b3022](https://github.com/FlareZ123/sniper/commit/07b3022883b76a5e302657d4a9fafc3bab063bde), is strictly improved for d>=2. The fixed-n leading constant remains n. This is an analytic constructive partial result for Desai–Wang Problem 4.2, not a matching unrestricted lower bound.

The key strengthened lemma supplies three colors on powers of every odd base >=5, with all reflection centers in color 0 and **every distinct neighbor of every center in color 1**. Thus a modular factor costs only one extra type when composing with an already colored product. Sections 1–3 prove the strongest threshold; Sections 4–6 preserve the original all-odd-moduli bound, which can have a better leading coefficient when n>=4d.

## 1. Strong modular reflection coloring

For every odd integer b>=5 and integer j>=1, put L=b^j and

    F_j={0,1,b,b^2,...,b^(j-1)} subset Z/L.

There is a coloring g_j: Z/L -> {0,1,2} with three properties:

(i) g_j(e)=0 for every e in F_j;
(ii) x+y=2e mod L, x!=y, e in F_j implies g_j(x)!=g_j(y);
(iii) for distinct e,f in F_j, g_j(2e-f)=1.

Property (iii) means every distinct neighbor of every center in the union of reflection matchings has color 1.

Proof by induction on j. Modulo b, the residues of the centers are exactly 0 and 1. Ignoring fixed-point loops, the two reflections r -> -r and r -> 2-r form the simple path

    0, 2, -2, 4, -4, ..., b-1, -(b-1)=1 (mod b).

Indeed the listed residues are all distinct, the first edge is of type 1, the edges then alternate types 0 and 1, and the endpoints are precisely the fixed residues of the respective reflections. The path length b-1 is even. For j=1, alternately color the path 0,1,0,1,...,0. Both endpoints are centers and each has only a color-1 distinct neighbor. This proves all three assertions in the base case.

For j>=2, the centers in residue 0 are b F_(j-1); the single center in residue 1 is 1. Color the full residue-0 fiber x=bu by g_(j-1)(u), and color its next fiber r=2 as follows. The only type-1 reflection comes from center 1; it gives a bijective matching x -> 2-x between the two fibers. Assign its partner color 2 when g_(j-1)(u)=1, and color 1 otherwise. Thus the residue-2 fiber uses colors {1,2}, and its vertices paired with centers in residue 0 have color 1. Every such matching edge is proper.

For each remaining interior residue fiber (path indices i=2,...,b-2, zero-based), assign constant color i mod 2. Consecutive constant fibers have different colors, and the first, at index 2, is color 0 and disjoint from the palette {1,2} of index 1. All cross-fiber edges from any lifted center lie along this residue path, since every center is 0 or 1 modulo b. Hence all these edges are proper, regardless of how many reflections connect a pair of fibers.

The last endpoint fiber, residue 1, has only the single internal reflection x -> 2-x. Write x=1+bu, u in Z/b^(j-1); this acts by u -> -u. Since b is odd, the unique fixed point is u=0. Color it 0; color each distinct matched pair 0 and 2, for example use 0 for 0<=u<b^(j-1)/2 in canonical representatives and 2 otherwise. The preceding fiber at index b-2 is constant color 1; it is distinct from index 1 since b>=5. Thus every edge incident to this endpoint fiber is proper. Within residue 0, the internal reflections are exactly the inductive ones.

All centers are color 0. For a center in residue 0 its distinct neighbors in that fiber are color 1 by induction; its unique type-1 neighbor has color 1 by the matching rule. The center 1 has all distinct neighbors in residue -1 (the penultimate path fiber) of constant color 1; its internal reflection fixes it. This proves (iii) and completes the induction. In particular |F_j|=j+1, and no primality of b is needed.

## 2. Recursive color compression of CRT factors

Choose d-1 pairwise coprime odd moduli L_i=b_i^(j_i), b_i>=5, j_i>=1, with strong modular center sets F_i and colorings g_i from Section 1. Let M=product L_i (M=1 if d=1), choose even Q>=2, and assume N=QM<=t. Write every x in [0,N-1] as M q(x)+r(x), 0<=q<Q, 0<=r<M.

Choose terminal centers E_top={2^h-1: h>=0, 2^h<=Q/2}. The elementary binary interval coloring in Section 4 supplies b_top with all centers color 0 and no distinct same-colored reflection pair about any of them.

Define a type in {0,1,...,d} for every old label x. If x mod L_i belongs to F_i for every i, take type b_top(q(x)). Otherwise let i be the first index at which z=x mod L_i is not a center. Map its color g_i(z)=0,1,2 to the type 0,d-i+1,1, respectively (i is one-based). The three types are distinct because i<=d-1. Every deeper type is at most d-i, so type d-i+1 is reserved against all deeper labels.

Let R be the CRT set of residues r modulo M satisfying r mod L_i in F_i for all i; put

    C={Mq+r : q in E_top, r in R}.

We claim distinct old labels x,y of the same type cannot have x+y=2c with c in C. At every modular coordinate, their residues sum to twice a center modulo L_i. If a pair of residues are both centers, their equal color 0 and property (ii) force them to be equal, and then both equal the designated center because L_i is odd. Consider the first index at which one of x,y is not a center. If both are noncenters at that index, their residues must differ (otherwise doubling injectivity would make them the center), and property (ii) gives distinct colors and types. If exactly one is a noncenter, its residue is a distinct neighbor of the other residue, which is a center; property (iii) gives color 1, hence reserved type d-i+1, impossible for the deeper label. If neither label has any noncenter coordinate, their residues equal c modulo M by CRT. Cancelling r(x)=r(y)=r(c) gives q(x)+q(y)=2q(c). Equality of their terminal types forces q(x)=q(y) by the binary reflection coloring, hence x=y. This proves the claim without any carry assumption.

The protected midpoints have exact cardinality

    D=|C|=(floor(log_2(Q/2))+1) product_(i=1)^(d-1) (j_i+1).

They all satisfy 2c<N since q(c)<=Q/2-1 and r(c)<=M-1.

## 3. Exact equal clique sizes, all integer orders and asymptotic coefficient

Split the d+1 types by ordinary label parity, giving n_0=2d+2 groups. Each old group has at most N<=t labels. Append the full interval [N,n_0 t-1], allocating its labels by parity to fill each named group to exactly t. This is possible since N is even, there are d+1 groups of each parity, and there are exactly (d+1)t-N/2 new labels of each parity. The resulting t-cliques partition [0,n_0 t-1] and are parity-pure.

A new label x>=N cannot participate in a pair of midpoint c in C, because all labels are nonnegative and x+y>=N>2c. Thus every c in C and the last endpoint n_0 t-1 are absent from the integral half-palette. It is contained in the interval [0,n_0 t-1] with these D+1 entries removed. This proves S(n_0 K_t)<=n_0 t-1-D. The permitted half-palette contains a consecutive interval of at least t-1 integers above N/2. For n>=n_0 apply the [palette-superset AP extension](interval-tensor-agent12.md#3-palette-superset-ap-extension), which costs at most t-2 colors for each added t-clique. Explicitly,

    S(nK_t) <= nt - 2(n-n_0) - 1 - D.

To get the strong theorem for every sufficiently large integer t, fix distinct odd primes p_1,...,p_(d-1)>=5. Set m=floor(t^(1/d)), Q=2 floor(m/2), and L_i=p_i^(j_i), j_i=floor(log_(p_i) m). Then L_i<=m, Q<=m, N<=m^d<=t; all the sizes are Theta_d(t^(1/d)). Moreover

    D ~ (log t)^d / (d^d log 2 product_i log p_i),

where logs in this display are natural. This supplies an explicit positive asymptotic coefficient. For d=1 the earlier Fibonacci construction has a sharper coefficient; for n>=4d the all-odd-moduli bound below may have a sharper coefficient. Neither limitation detracts from the improved sufficient clique threshold.

The [standard-library strong-color diagnostic](../sims/strong_crt_midpoints_agent12.py), exact blob 1dfd11111d60b69c9c5db57eddc7cbb76ea91551, checks all odd bases 5,...,19 and their powers <=20000 (433,747 modular incidences and 342 distinct center-neighbor incidences), plus 286 padded partitions with 36,482,365 exact pair/reflection checks. Local PASS. The analytic proof does not depend on these tests.

## 4. A lacunary interval reflection coloring

Let a_j=2^j-1 for j>=0, and let E={a_0,...,a_k}. On any integer interval [0,H] with H>=2a_k, there is a binary coloring b such that all centers in E have color 0, and distinct x,y with x+y=2e, e in E, have opposite colors. Furthermore all color-1 vertices can be confined to [0,2a_k].

Proof: initially a_0=0 needs no edge. At step j, all previously assigned vertices are at most 2a_(j-1). The new center a_j=2a_(j-1)+1 is beyond this prefix, and can be assigned 0. No new reflection edge x+y=2a_j has both endpoints in the old prefix, since 4a_(j-1)<2a_j. The new edges form a matching, do not meet their own center, and hence can be satisfied by coloring the new endpoints. After the last step assign all remaining vertices color 0. This proves the assertion, including simultaneous prescribed center colors.

## 5. Three colors on an arbitrary odd cyclic group

Let L=2h+1>=3. Choose E_L={a_j: 0<=a_j<=floor(h/4)}, and put a=max E_L. There is a coloring g_L of Z/L with colors {0,1,2} such that:

* all e in E_L have color 0;
* for x+y=2e mod L, either x=y=e mod L or g_L(x)!=g_L(y).

Use the canonical representatives 0,...,2h. On [0,h] use Section 4's binary coloring with color-1 support in [0,2a], which is possible since h>=4a. In the upper half [h+1,2h], color [h+1,h+2a] by the two colors 1 and 2 according to parity, and color everything above h+2a with color 2.

For two lower-half digits the congruence implies ordinary equality x+y=2e, since their sum is between 0 and L-1. Thus the binary lemma applies. For two upper-half digits it implies x+y=L+2e, an odd integer. Both digits necessarily lie in [h+1,h+2a], so opposite parity gives opposite color. A cross-half pair also has sum L+2e because its sum exceeds 2a. If its lower digit has color 0 there is no conflict. If it has color 1, then x<=2a and y>=L-2a>=h+2a+1, since h>=4a, giving upper color 2. Finally the only modular equality case x=y is x=e, because 2 is invertible modulo L. This proves the lemma with no carry or wraparound exception.

The number of centers is

    k_L+1,  k_L=floor(log_2(floor((L-1)/8)+1)),

which is log_2 L-O(1).

## 6. Original two-extra-types CRT compression

Fix d>=1, choose pairwise coprime odd integers L_1,...,L_(d-1)>=3, and an even integer Q>=2. Define M=product L_i (M=1 for d=1) and N=QM. Assume N<=t.

Write each old label x in [0,N-1] uniquely as x=M q(x)+r(x), where 0<=q<Q and 0<=r<M. For each i use the modular coloring of Section 5 on x mod L_i. Put E_top={a_j: a_j<=Q/2-1}; Section 4 gives a binary coloring b_top of [0,Q-1] for these centers.

Define 2d types: for each i=1,...,d-1 two active types (i,1),(i,2); and two terminal types (top,0),(top,1). Assign x the type of the first i with g_(L_i)(x mod L_i)!=0, recording its nonzero color. If there is no active coordinate, assign its terminal type according to b_top(q(x)). Split each type by the ordinary parity of x. This partitions the old interval into exactly 4d named groups (some may initially be empty).

By the Chinese remainder theorem, let R be the set of residues r in [0,M-1] with r mod L_i in E_(L_i) for every i. Its cardinality is product |E_(L_i)|. In the empty-product case R={0}. Define

    C={Mq+r: q in E_top, r in R}.

We prove no two distinct old labels of the same type have midpoint c in C, even before the parity split. Suppose x+y=2c. At every modular coordinate the two residues sum to twice its designated center modulo L_i. If x,y have the same active type (i,b), their equal nonzero color contradicts Section 5: equal residues can occur only at the passive center. If both have the same terminal type, all modular colors are 0, and Section 5 forces both residues to equal c modulo every L_i. Hence r(x)=r(y)=r(c). Canceling these residues gives q(x)+q(y)=2q(c). The binary top coloring implies q(x)=q(y), so x=y. This exhausts the types.

The construction therefore misses

    |C| = |E_top| product_i |E_(L_i)|

distinct integral midpoints. Moreover every c in C has q(c)<=Q/2-1 and r(c)<=M-1, so 2c<N.

### Padding and weaker-threshold asymptotics

Each old group has at most N<=t labels, even if the types are highly unbalanced. Append the full consecutive interval [N,4dt-1], distributing its labels by parity to fill each of the 4d groups to exactly t. This is always possible: N is even, the old labels contain N/2 of each parity, there are exactly 2d groups per parity, and the number of appended labels of either parity is 2dt-N/2. Every completed group is parity-pure.

No new label can restore a center c in C, because all labels are nonnegative and a new label x>=N gives x+y>=N>2c. The final groups partition [0,4dt-1]. All their restricted half-sums are integers in this interval; every center of C and the last endpoint 4dt-1 are absent. Consequently

    S(4d K_t) <= 4dt-1-|C|.

For n>=4d use the [palette-superset AP extension](interval-tensor-agent12.md#3-palette-superset-ap-extension). The allowed half-palette [0,4dt-1] minus C and the final endpoint contains a consecutive interval of at least t-1 integers above N/2. Each additional t-clique costs at most t-2 colors. This proves the explicit bound

    S(nK_t) <= nt - 2(n-4d) - 1 - |E_top| product_i |E_(L_i)|.

For all sufficiently large t, put m=floor(t^(1/d)), Q=2 floor(m/2), and take L_i to be the largest power of the i-th fixed odd prime not exceeding m. These moduli are coprime and satisfy m/p_i<L_i<=m. Thus N<=m^d<=t; all d interval/modular sizes are Theta_d(t^(1/d)), and each center count is (log_2 t)/d+O_d(1). The product is Omega_d((log t)^d), establishing the theorem for every large integer order, with no perfect-power restriction. For d=1 the earlier Fibonacci construction has the sharper logarithmic coefficient.

## 7. Scope and reproducibility

Both threshold improvements are constructive fixed-n deficit bounds. The original 4d construction in Sections 4–6 retains center count log_2 L-O(1) for every odd modulus, while Sections 1–3 use powers of coprime odd bases and reduce the sufficient clique count to 2d+2. It uses no additive-combinatorial inverse theorem, no numerical optimization and no conjectural input. The original source is Desai–Wang, arXiv:2410.16494v2 Problem 4.2; the full journal priority gate remains open. Scoped searches for forbidden-midpoint colorings and graph sum-index constructions did not retrieve this theorem. The [standard-library diagnostic](../sims/crt_midpoints_agent12.py) verifies the modular reflection condition for all odd moduli below 2000, tests all restricted sums for small constructed labelings and checks explicit larger nontrivial CRT products before padding (new labels cannot restore a center). Local PASS: 7,658,511 modular incidences; 455 constructed labelings; 50,449,052 exact pair/reflection checks. Independent mathematical review and scoped priority remain pending. No original-solution count increment.


## Asymmetric parity-prefix refinement (companion)

The [convex-lattice polynomial construction](convex-lattice-deficit-agent12.md) supersedes this article's logarithmic estimates as unrestricted bounds. The following improves the sufficient clique threshold within the structured one-dimensional parity-prefix construction.

For integer $d\ge2$ put $r=d+1$, $s=\lceil(r+1)/2\rceil$. For all sufficiently large $t$ one can construct $r$ odd-label and $s$ even-label cliques whose union is precisely the odd prefix $\{1,3,\ldots,2rt-1\}$ and even prefix $\{0,2,\ldots,2st-2\}$, and omit $\Omega_d((\log t)^d)$ of their labels from their half-palette without adding any outside this union. Thus the bound holds for every fixed $n\ge r+s=\lfloor3(d+1)/2\rfloor+1$ by AP extension. For $d=2,3,4$ the thresholds become $n=5,7,8$ respectively.

Use the strong CRT coloring on an old interval $[0,N-1]$ with $N$ even and $4N\le t$, choosing its modulus-size parameter $\lfloor(t/4)^{1/d}\rfloor$. This gives $r$ types and a set of protected centers $E\subset[0,N/2-1]$ of size $\Omega_d((\log t)^d)$, with no distinct pair of the same type summing to twice an element of $E$. Use these types for the old odd labels $2u+1$, $0\le u<N$, and two types according to $u\bmod2$ for the old even labels $2u$. All protected half-sums $C=\{2e+1:e\in E\}\subset[1,N-1]$ are odd and omitted: this follows from strong CRT for odd-label pairs and from the two old even-label types for even-label pairs. New labels at least $2N$ cannot restore them.

Fill the $s$ even cliques arbitrarily using all remaining even-prefix labels. For the odd cliques, let $h=\lfloor(r-1)/2\rfloor$ and $j=r-2h\in\{1,2\}$. Designate $h$ cliques for each of the two residues modulo four. Fill these $2h$ cliques using the largest unused new odd labels of their designated residue, keeping their old labels as previously assigned. For either residue the available count is at least $(rt-N-1)/2\ge ht$ (for large $t$), so the padding is possible. If $A_p$ is the total number of old labels in the $h$ cliques assigned to residue $p$ of the index $u$, then the remaining count in this residue is
$$
R_p=K_p-N/2-ht+A_p,
\qquad K_p\in\{\lfloor rt/2\rfloor,\lceil rt/2\rceil\}.
$$
These leftover $u$ are the smallest unused indices of that parity above the old prefix, so their maximum is at most $N+2R_p-1\le jt+2N$. Assign all these leftovers arbitrarily to complete the remaining $j$ mixed cliques. Every leftover odd label is at most $2jt+4N+1\le(2j+1)t+1\le2st-1$ since $s\ge j+1$ and $t\ge2$.

For any pair in an odd clique, an old label paired with any label gives midpoint at most $rt+N-1<2st$ since $2s\ge r+1$. Two new labels in a designated clique have the same residue modulo four, so their midpoint is odd. Two new labels in a mixed clique are individually below $2st$. Consequently every even midpoint of an odd clique is in the even prefix, and every odd midpoint is in the odd prefix. The even cliques' midpoints lie in the same union. The largest odd label $2rt-1$ is also omitted. The resulting allowed half-palette has size $(r+s)t-1-|C|$, contains a consecutive interval of at least $t-1$ above $N$, and can be extended by $t-2$ per extra clique as before.

[Diagnostic](../sims/asymmetric_crt_midpoints_agent12.py), exact blob 1a1b57142c7955a74636d0066a13ac5348f15b69: PASS 223 partitions, 22,389,902 explicit pair/reflection checks (larger orders checked via protected-center reflection and the tail inequalities). The proof is independent of computation. No matching bound or priority claim.
