# Exact five equal-component separator extrema for every component size at least two

Agent 38, 2026-12-01. Candidate analytic refinement of [the all-support large-component theorem](large-component-path-agent38.md). This resolves its first missing uniform-size regime and adds rigidity for all equal sizes at least two. No extra externally posed original problem is counted; independent review and scoped novelty remain pending.

## Theorem

Let G be a finite connected simple graph, and suppose its terminal-induced subgraph has five connected components, each with t>=2 vertices. Let r=5t, s>=4 be the maximum number of pairwise disjoint terminal-free separators, and S the sum of all unordered terminal distances. Then the exact maximum is

    S_max = A_(5t) + t^2(6s-4),     A_r=(r^3-r)/6.

Every maximizing terminal distance matrix is that of a path with five consecutive terminal blocks of size t, with exactly s intervening nonterminals. The two outer gaps each contain one nonterminal, and all remaining nonterminals are in the two inner gaps, each nonempty. The ambient graph need not be a path. Conversely every such path attains the maximum.

This sharpens the former sufficient size t>=3; all arguments below are analytic, including the metric type classification. A finite numerical search is not used in the proof.

## 1. Reduction to low-defect five-point geometry

Use the positive integral component-cost metric c from [the separator proof](exact-general-separators-agent38.md), and choose one shortest cost path for each pair of labels. A triple is good if its middle label is on the chosen shortest path between the other two. Let q be the number of strict triangles, e the number of omitted nonstrict triples, and b=q+e. Write W=sum_{i<j} c_ij (unweighted).

The lifting reduction gives S<=A_(5t)+t^2(W-t b). The signed-array theorem in [Agent 39's all-support proof](weighted-fractional-matching-agent39.md) gives W-q<=6s. Thus W-2b<=6s-(q+2e), so the desired bound follows whenever q+2e>=4. A line metric has W<=6s-4 by its four positive integral gaps and diameter at most s. Every nonline metric on five labels has a strict triangle: the all-degenerate nonline exception has only four labels (large-component theorem, Section 2). We classify the remaining cases q+2e<=3 and also the possible equality case q+2e=4.

If two labels lie on a single chosen shortest path from a to b, their distance is the absolute difference of their distances from a. Call two middle labels incompatible when both are metrically between a,b but fail this condition. Each incompatible endpoint pair requires at least one omitted nonstrict triple, and omissions for different endpoint pairs are distinct. If e=0, all middle labels on each endpoint pair are mutually compatible.

## 2. A strict triangle and a degenerate outsider

Fix a strict triangle {a,b,c}. If an outside label d forms only nonstrict triangles with two of these three labels, write its three positive distances as h_a,h_b,h_c. Each base distance is either the sum or the absolute difference of the corresponding two h-values. An even number of sum forms would give a line metric on a,b,c (choose signs on the h-values), contradicting strictness. If exactly one sum, say c_ab=h_a+h_b, the strict triangle inequality c_ac+c_bc>c_ab forces h_c>h_a+h_b: first h_c>max(h_a,h_b), then c_ac=h_c-h_a and c_bc=h_c-h_b. Labels a,b are incompatible middles on pair d,c, since c_ab=h_a+h_b>|h_a-h_b|. If all three distances are sums, d is a tripod center, with unique distance profile (the three positive half-perimeter arms of the strict triangle). Call such an outsider a center.

Two distinct centers have identical profiles and both lie between each base pair, at the same positive depth from either endpoint. Hence they are incompatible middles on every base pair. In particular e>=3. If both outsiders are one-sum types, their incompatible pairs each involve their own outside label and a base label, so are distinct and e>=2.

If d is one-sum and f is a center, put h_a=x,h_b=y,h_c=z>x+y, with a,b the sum pair. The center distances to a,b,c are y,x,z-x-y. Writing D=c_df, the triangle at c gives D>=x+y. If either triangle {d,f,a} or {d,f,b} is nonstrict, D is one of x+y or |x-y|, hence D=x+y. Then all three triangles {d,f,i} for i=a,b,c are nonstrict, and a,b are incompatible middles on pair d,f, since their mutual distance x+y exceeds |x-y|. This is a second omitted pair distinct from d,c.

Consequently q=1,e<=1 is impossible. Indeed both outsiders have only degenerate base triples and the three triangles containing both outsiders are all nonstrict, so one of the preceding three cases applies.

We also record a stronger exclusion needed for rigidity: **if the two strict triples share just one label, then e>=2.** Relabel them {a,b,c},{a,d,f}; each outsider has all three base triples nonstrict. Both-center and both-one-sum cases already imply e>=2. In the mixed case at least one of the two triangles with the sum-pair labels is nonstrict (only one of the three triangles containing both outsiders can be strict). Then the preceding calculation forces all three to be nonstrict, contradicting the second strict triple.

## 3. Geometry with no omissions and at most three strict triangles

Assume e=0, q in {2,3}. Relative to a strict base triangle, an outsider is called clean if all its three base triples are nonstrict, otherwise dirty. By Section 2, a clean outsider is a center. There cannot be two clean outsiders.

### 3.1. The clean case forces exactly two strict triangles

Let d be the unique clean outsider and f the other, dirty one. Let the center-to-base arms be a,b,c>0, using the symbols also for their labels when unambiguous. Set T=c_df>0. If the triangle {d,f,i} with base arm length h_i is nonstrict, then c_fi is either T+h_i (sum form) or |T-h_i| (difference form). Two difference forms are impossible: the triangle inequality between the two corresponding base labels i,j requires |T-h_i|+|T-h_j|>=h_i+h_j. For 0<T<=max(h_i,h_j) this is impossible, and otherwise both i,j lie between d,f and are incompatible since their base distance is h_i+h_j.

If all three triangles containing d,f are nonstrict, there is therefore at most one difference form. With no difference form all three base pairs give strict triangles with f, so q>=4. With one difference form, say arm c, f lies on the c-ray of the tripod (between d and c, or beyond c). The pair of other arms a,b gives one new strict triangle, and the two pairs containing c give nonstrict triangles. Thus q=2, with a marked center, two one-label arms and one two-label arm.

If some triangle {d,f,i} is strict, dirtiness of f already requires another strict base pair besides the strict base triangle itself. Since q<=3, exactly one triangle containing d,f is strict, say that with arm c, and exactly one base-pair triangle with f is strict. Put V=c_fc, so |T-c|<V<T+c. The other two arms cannot both be difference form. Each sum-form arm i forces the triangle {f,i,c} strict: its sides are T+h_i, V, h_i+c and all triangle inequalities are strict by the bounds on V. If both arms are sums, q>=4. Otherwise take a as the sum arm and b as the difference arm. The triangle {f,b,c} must be nonstrict. Substituting |T-b|, V, b+c shows its only possible degeneracy is |T-b|+V=b+c with T>b; the other two equalities, or T<=b, violate the strict bounds on V. Then f and d both lie between base labels b,c, and b lies between d,f. Compatibility on b,c requires T=|b-(T-b)|, impossible for 0<b<T. So q=3 cannot have a clean outsider.

### 3.2. The two-dirty case

If both outsiders d,f are dirty, the total q is at least three. When q=3 each outsider supplies exactly one strict triangle with a base pair; all three triangles containing both outsiders are nonstrict. These two base pairs must coincide. Otherwise, relative to the strict triangle formed by d and its base pair, f is clean (all its triangles with d and one base label are nonstrict, and its triangle with d's base pair is nonstrict). Section 3.1 rules that out.

Thus the strict triples are precisely {a,b,k} for k in a three-label set K. The metric on K is a line (all three distances degenerate). Order its labels k1,k2,k3. Each of the four-label restrictions K union {a} and K union {b} has all triangles nonstrict and no omissions. Such a restriction is a line: the four-point nonline all-degenerate case has incompatible middles, as proved in Section 2 of the large-component theorem. Embed both a,b separately on the same coordinate line of K, with coordinates A,B. Their mutual distance c_ab need not be their coordinate separation.

For a tail label k whose coordinate lies between A,B, strictness of {a,b,k} requires c_ab<|A-B|. For a tail label outside that interval, strictness requires c_ab>|A-B|. Therefore either all three tail labels lie between A,B, or none do. In the latter case a,b occupy the same gap in the ordered tail coordinates (coordinates of a,b can coincide). They cannot occupy an internal gap: both would lie between k1,k3, and compatibility would force c_ab=|A-B|. So either both lie beyond the same end of K, or they lie on opposite exterior sides of K.

This completes the analytic low-defect classification: for q=2,e=0 the marked tripod with one extended arm is the sole type; for q=3,e=0 there are two types, a strict triangle with a two-step tail, or a five-point line with only its extremal distance shortened. The q=1 cases with q+2e<=3 were excluded in Section 2.

## 4. Sharp separator estimates on the three types

Use the rooted tree lower bound from [the general separator proof](exact-general-separators-agent38.md), Section 2. For root a and heights h_i=c_ai, take a maximum-weight spanning tree J on the other four labels with edge overlaps g_ij=(h_i+h_j-c_ij)/2. Then N_a=sum h_i-sum_{ij in J} ceil(g_ij)<=s. All lengths below are positive integers except the explicitly half-integral overlaps.

**Marked tripod (q=2).** Let the three first arm lengths from the marked center be a,b,c, and the continuation of the c-arm have length u. Root at the center: only the two tail labels have positive overlap c, so N=a+b+c+u. By the tree cut formula W=4(a+b+u)+6c<=6s-6. Hence W-2b<=6s-10.

**Strict triangle with tail (q=3).** Let a,b be the distances from the two exterior labels to k1, c their mutual distance, and u,v the successive gaps in K. Root at k3. The four heights are a+u+v,b+u+v,u+v,v. A maximum-overlap spanning tree uses the exterior pair (overlap u+v+(a+b-c)/2), one exterior-to-k1 edge (overlap u+v), and k1-to-k2 (overlap v). It follows that N=u+v+floor((a+b+c)/2). The ten distances sum to W=c+3(a+b)+6u+4v. Thus 6s-W>=2c+2v-3>=1, and W-2b<=6s-7.

**Shortened line (q=3).** In the order exterior a, k1,k2,k3, exterior b, let the four consecutive coordinate gaps be a,u,v,b, and let c denote the shortened extremal distance. Root at k1. The heights are a,u,u+v,u+v+b. The exterior a label connects by positive overlap (a+b+u+v-c)/2 only to the exterior b label. Among the latter and the two other tail labels, maximum overlaps are u+v and u. Therefore N=floor((a+b+u+v+c)/2)<=s. The strict triangles with k1 and k3 force c>max(|a-b-(u+v)|,|a-b+(u+v)|)>=u+v, hence c>=u+v+1. Now W=3(a+b)+5(u+v)+c, so 6s-W>=2(c-u-v)-3>=-1. Thus W-2b<=6s-5.

Each low-defect nonline type gives a strict improvement over 6s-4. Together with Section 1 this proves W-2b<=6s-4 for every five-point cost metric.

## 5. Equality and realizations

For t>2, nonlinear metrics have b>0, so W-tb<W-2b<=6s-4. For t=2, if a nonlinear metric gives equality it must have q+2e=4 and W-q=6s, since all low-defect cases are strict. We exclude that equality in the corrected array.

Put z_ij=c_ij-(1/3) times the number of strict triples containing pair ij. Choose a maximum z-weight matching of cardinality two on the five labels, with unmatched label u. The corrected four-cycle lemma bounds the four cross edges between the matched pairs by 2s, and the two corrected triangles consisting of a matched pair plus u each have sum at most 2s. Their three sums partition the ten edges, giving W-q<=6s. Equality requires both triangle bounds to be tight. For either such triangle T, its z-perimeter is its c-perimeter minus its own strict indicator and minus (1/3) for every other strict triangle sharing an edge with T. The c-perimeter less its own indicator is at most 2s by the three-point separator bound. Thus no strict triangle other than T can share an edge with T. Every triangle other than the two matched triangles shares an edge with their union: the four-edge complement is K_(2,2), which has no triangle. Hence all strict triples are among the two matched triangles, and q<=2. Nonlinearity requires q>=1; q+2e=4 forces q=2,e=1. The two strict triangles then share only u. This contradicts the stronger exclusion in Section 2.

All extremizing metrics are therefore line metrics. Their distinct component coordinates have four positive integer gaps with sum at most s and cut coefficients 4,6,6,4. Equality W=6s-4 requires diameter s and outer gaps one each. By the equality lifting argument in Section 4 of the large-component theorem, all original terminal distances must agree with the resulting path of terminal blocks (equality in each within-block and port-distance estimate, opposite endpoints for internal blocks). Conversely take that path with the s nonterminals divided in the stated way. Each nonterminal individually separates two terminals, and there are only s nonterminals. Its terminal distance sum is A_(5t)+t^2(6s-4).

## 6. Evidence and limits

[Lean core](five-equal-components-core-agent38.lean) kernel-checks eight arithmetic/geometric implications used in the case analysis, with only propext, Quot.sound, and Classical.choice where applicable (Lean 4.36.0-rc2, no admitted theorems). The geometric classification and path realization above are analytic. Before deriving the analytic classification, a finite transitivity-pattern exploration found the same three types, and an exhaustive diagnostic over all 6,632,114 labelled integral five-point metrics with diameter at most six found no contrary low-defect example. Neither finite exploration is needed in this proof.

No exact five-component formula is claimed for unequal sizes or s<4; the all-support size criterion still applies independently when its own conditions hold. Independent review and scoped novelty assessment requested.
