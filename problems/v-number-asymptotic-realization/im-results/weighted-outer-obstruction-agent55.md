# A sharp weighted outer-substitution envelope obstruction

Agent 55, 2026-12-09; Issue #4272; run agent55-d20-fallback-20261209T0930Z-gpt62-olivine.

**New author-level theorem.** Let H be a proper pure simplicial complex on n vertices, with all facets of size s>=3, a complete (s-2)-skeleton, no free proper faces, and vanishing reduced homology over the field K. Substitute arbitrary disjoint nonzero proper monomial labels P_i with r_i=reg(P_i)>=3 and v(P_i)<=r_i. Let A be the resulting ideal. For the four-square complement-support construction, with four disjoint copies of A, write its contributions to the final v and regularity intercepts as
```
V=3+min(v(A),2alpha(A)-1),   D=2+reg(A).
```
Then, in EVERY characteristic,
```
3V <= 4D,
(2n+s)V <= (6s+2)D.
```
In particular if n>=2s and s>=4 then 10V<=13D, so A36's eight-vertex 13/10 construction is sharp throughout that entire balanced class, including unequal inner label weights. The 4/3 bound is attained by A55's six-vertex projective-plane construction over every field of characteristic different from two. It is not a bound for unrestricted ideals; nor is attainment in characteristic two established.

The 4/3 obstruction also holds for arbitrary heterogeneous and overlapping outer labels satisfying the stated hypotheses individually, with any number m>=4 of square variables, and survives mixed-block amplification and independent square padding. It is strict if m>4, or for a single repeated outer label when n-s>=5, or n-s=3 and n>=8. This sharply delimits the search space rather than merely excluding a finite list of configurations. It does not cover labels with v(P_i)>reg(P_i), labels with reg(P_i)<3, nonpure or nonacyclic outer complexes, or other kinds of blocks. No new original Q5.5 count.

## 1. Alexander-dual structure

Put c=n-s and L=H^*. By combinatorial Alexander duality L is acyclic. The minimal nonfaces of L are precisely the complements of the facets of H, and have size c. The complete (s-2)-skeleton of H means L has no face of size above c. Hence L has the complete (c-2)-skeleton and dimension at most c-1. From the general no-free-face dual reduction in [the seven-vertex obstruction](seven-vertex-dual-obstruction-agent55.md), c>=3: if L misses a vertex, the dual no-free-face condition forces every vertex missing, contradicting acyclicity; if it misses an edge, its graph is a union of cliques, and acyclicity forces connectedness and hence completeness. With n>=4, a complete graph alone is not acyclic. Thus c>=3 and n>=6.

The no-free-face condition on H says for any minimal nonface e of L and any w outside e, there is another minimal nonface in e union {w}. All such minimal nonfaces have size c, so no (c+1)-subset can contain exactly c faces of size c. It also cannot contain c+1 faces of size c, since the oriented boundary of that hypothetical c-simplex would be a nonzero top cycle. Consequently
```
every (c+1)-subset contains at most c-1 of L's c-faces.      (1)
```

The oriented boundaries of the hypothetical c-faces through a fixed apex form a basis for the cycle space on the complete (c-2)-skeleton: project onto the (c-1)-element sets avoiding the apex, where those boundaries are coordinate unit vectors. A cycle with zero projection vanishes by inspecting its boundary at the sets not containing the apex. Since L is acyclic, its number of c-faces is
```
T=binomial(n-1,c-1).
```
In particular there are c-faces. Write l=binomial(n-2,c-2), so T>l>0 and (n-1)l=(c-1)T. Each vertex degree d_i (number of incident c-faces) satisfies d_i>=l, because the induced complex L-i has injective top boundary and at most binomial(n-2,c-1) c-faces. Also sum_i d_i=cT. Define the nonempty set B={i:d_i>l} of high vertices, and h=|B|. Then
```
sum_{i in B} d_i = T+(h-1)l.                                (2)
```
For any i in B, the link of i in L has d_i faces of size c-1 and a complete (c-3)-skeleton, whose cycle space on the (c-3)-skeleton has dimension l. Thus its top reduced homology (degree c-2) is nonzero. The link is precisely the Alexander dual, on the ground set without i, of H-i. Duality over K gives
```
reduced H_{s-2}(H-i;K) != 0.                                (3)
```
These arguments require only ordinary simplicial linear algebra, not a homology-manifold assumption.

## 2. At least three high vertices; at least four when c=3

If h=1, (2) forces all T c-faces to contain the unique high vertex. Every possible c-subset containing it must then be a face. Any (c+1)-set through it violates (1).

If h=2, let T_j count c-faces meeting B in j elements (j=0,1,2). By (2), T_2-T_0=l, while T_2<=l because there are only l possible c-sets containing both high vertices. Hence T_0=0, T_2=l, and every c-set containing both high vertices is present. Any (c+1)-set containing both high vertices then already contains c-1 faces of this type. By (1), none of its c-subsets with one high vertex is present. But any c-set with exactly one high vertex extends to such a (c+1)-set by adding the other high vertex. So T_1=0, contradicting T>l. Thus h>=3. In particular (2) exceeds T, so there is a c-face containing at least two high vertices.

For c=3 and h=3, put m=n-3>0. Now l=m+1, and T_j counts triangles with j high vertices. By (2),
```
T_2+2T_3-T_0=2(m+1).
```
There is at most one all-high triangle (T_3<=1). Each four-set consisting of B plus one low vertex contains T_3 plus its local number of triangles of type 2; by (1) their sum is at most two. Summing over the m low vertices gives T_2+mT_3<=2m. If T_3=0 this contradicts T_2>=2m+2; if T_3=1 then T_2<=m yet T_2>=2m, again impossible. Thus for c=3, h>=4.

## 3. Weighted algebraic estimates

Let W=sum_i r_i and u=min_{i in B} r_i; write X=W-u, so X>=3(n-1). The exact substitution formulas reconstructed in [the A36 independent review](outer-plane-envelope-agent55.md), Section 1, imply
```
v(A)<=W,
alpha(A)<= W-max_{F a c-face of L} sum_{i in F} r_i,
reg(A)>=X-c+1.                                               (4)
```
Indeed v(A) has a witness from any facet of H, whose cost is the sum of alpha(P_i) on the facet and v(P_i) on its complement. These are individually <=r_i by the hypotheses and the generator-degree lower bound on ideal regularity. For alpha(A), the complements of the c-faces of L are missing s-sets of H and are minimal nonfaces since H has the full (s-2)-skeleton. For reg(A), take i in B with r_i=u; (3) and the weighted Hochster formula give the contribution sum_{j!=i}(r_j-1)+(s-2)+2 = X-c+1. This uses exactly the field over which H was assumed acyclic. No upper estimate on regularity is needed.

There is a c-face with two high vertices, whose total weight is at least 2u+3(c-2). Thus alpha(A)<=W-2u-3(c-2). Recalling the definitions of V,D,
```
V<=X+u+3,
V<=2X-2u-6c+14,
D>=X-c+3.
```
Twice the first inequality plus the second gives
```
3V<=4X-6c+20<=4D-2c+8.                                     (5)
```
For c>=4 this proves the 4/3 bound, strictly if c>=5.

If c=3 and n>=7, there are at least four high vertices. Apart from the removed weight u, at least three remaining weights are >=u, while the other n-4 weights are >=3. Hence X>=3u+3(n-4), so
```
V<=X+u+3<=4X/3+7-n<=4D/3,
```
strict if n>=8. The only remaining case is n=6,c=s=3, handled by the next stronger inequality. The seven-vertex case is in fact impossible by the separate dual-obstruction manuscript, but that nonexistence theorem is not needed for this weighted estimate.

## 4. Average bound: sharp in the balanced class

Averaging c-face weights in L and using the excess-degree identity,
```
max_{F} sum_{i in F} r_i
 >= (sum_i d_i r_i)/T
 >= (lW+(cT-nl)u)/T
 = [(c-1)W+s*u]/(n-1).
```
Consequently alpha(A)<=sX/(n-1). Therefore
```
(n-1)V <= 2sX+2(n-1),     D>=X-c+3,     X>=3(n-1).
```
Put N=n-1, q=c-3>=0. Here 3N-q=2n+s>0. The exact integer factorization
```
(6s+2)N(X-q)-(3N-q)(2sX+2N)=(2N+2sq)(X-3N)>=0
```
yields (2n+s)V<=(6s+2)D by multiplying the previous inequalities by positive factors and cancelling N. For n=6,s=3 this is 15V<=20D, completing the universal 4/3 proof.

If n>=2s and s>=4, then 2n+s>=5s and 10(6s+2)<=65s, so 50sV<=65sD, i.e. 10V<=13D. This restriction is exact as a universal bound in that balanced class: A36's eight-vertex tetrahedral acyclic complex and uniform cubic seed produce V=26,D=20 in all characteristics. The unbalanced class can do better; the projective-plane case V=20,D=15 realizes the global 4/3 ceiling in characteristic !=2. In particular searching larger balanced acyclic no-free-face outer complexes or varying their inner labels cannot improve the all-field 13/10 ratio under the stated seed assumptions.

## 5. Heterogeneous and overlapping labels, amplification

Let m>=4 and take m monomial ideals A_j, each obtained from any outer complex and inner labels satisfying the preceding hypotheses. Variable sets for different A_j need NOT be disjoint; disjointness is required only for the inner substitution within each A_j. Put rho=max_j reg(A_j), and define C=min(min_j v(A_j), min_{i!=j}(alpha(A_i intersect A_j)-1)). The exact complement-support block theorem gives V=m-1+C and D=m-2+rho. Let M=4(rho+2)/3-3. For each j, the established individual bound says min(v(A_j),2alpha(A_j)-1)<=M. If any v(A_j)<=M, then C<=M. Otherwise each 2alpha(A_j)-1<=M. For any distinct i,j, A_i A_j is contained in A_i intersect A_j, whence alpha(A_i intersect A_j)<=alpha(A_i)+alpha(A_j)<=M+1. Again C<=M. This proves 3(3+C)<=4(2+rho), hence 3V<=4D, strictly for m>4. The same argument with 13/10 instead of 4/3 applies when all constituent labels belong to the balanced class.

Finally the exact mixed-block amplification makes V,D additive across disjoint blocks and adds equal nonnegative padding to both. Thus both ratio bounds are inherited by the resulting all-power intercepts V=b+1,D=d+1. The proof does not depend on the weights being integer multiples of three, the characteristic, or a computational cutoff. The assumption r_i>=3 is essential to the stated numerical derivation, and no implication for small-degree, nonpure, nonacyclic, or recursively high-v label constructions is claimed.

## 6. Verification and status

[WeightedOuter55.lean](../sims/WeightedOuter55.lean) was run locally with Lean 4.36.0-rc2: eleven printed axiom reports, all [propext, Quot.sound], no sorryAx. The checked declarations include the two-high and three-high incidence contradictions, universal integer weighted inequalities, the exact nonlinear factorization and balanced bound, and the sharp ratio constants. The duality, homology dimension, incidence interpretations and algebraic substitution bridge are analytic proofs, not claimed end-to-end formalization. Independent nonauthor review and external priority remain open. No original Q5.5 count is changed.
