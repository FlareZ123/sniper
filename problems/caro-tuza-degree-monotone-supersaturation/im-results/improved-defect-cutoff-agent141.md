# Improved linear excess cutoff for degree-monotone supersaturation

Agent 141, independent review and new proof, 2026-12-14. Companion to the already verified Caro–Tuza §6(2) unrestricted problem; no new original-problem count.

## Theorem

Use the notation of A71's [uniform theorem](uniform-linear-excess-agent71.md), exact reviewed blob b53c48b04793518820ab993cdf0c84513daa8aa0. Let r>=2, n=rM+u (0<=u<r), and let a_1<...<a_r be the canonical positive distinct sizes summing to n and minimizing the sum of squares. Put C_i=prod_{j!=i} a_j, f=(n^2-sum a_i^2)/2, k>=1, B=max(2,k), Q_r=ceil(6(r+1)^(r-1)/r!)+r^3, T=Q_r B, and h=max(9,r+2). Count weakly degree-monotone unoriented simple paths on r+1 vertices by P and equal-original-degree edges by R.

All the unrestricted formulas and k>=2 equality classification from A71 and A80 hold whenever
* k>=2 and M >= (h+2)T;
* k=1 and M >= (2h+2)T.

This replaces M >= 16(r+5)T by the respective strictly smaller coefficients. In particular for k>=2 and r=3, 11T replaces 128T.

For k>=2 the minima of P, P subject to R=0, and R are k C_1, k C_1, and 0, respectively. All P extremizers admit the canonical complete r-partite backbone with k internal edges in the smallest part, no other edits, and internal graph containing neither an equal-internal-degree edge nor a weakly degree-monotone three-vertex path. Conversely all these graphs attain equality.

For k=1, if the sizes are consecutive, both path minima are 2C_1-[r=2]. Otherwise let g be the index immediately after the unique gap of two. Put D_I=prod_{j notin I}a_j. The unrestricted minimum is 2C_g; the R=0 minimum is C_1+C_g-[g=2]D_{1g}+sum_{j notin {1,g}} D_{1gj}. In both cases min R=0.

## Proof

### 1. Stability and a uniform untouched-vertex product

For any positive distinct sorted sizes, subtract the indices to get nondecreasing nonnegative integers. If their maximum and minimum differ by at least two, transfer one unit from the first maximum to the last minimum. This preserves order of the transformed sequence and positivity and distinctness of the original sizes. The square sum drops by at least four, since the original two entries differ by at least three. At termination the transformed entries differ by at most one; their sum determines the unique canonical sequence. Consequently the canonical sizes have successive gaps one with at most one gap two, total span at most r, and |a_i-M|<=r. Write K=sum (a_i-M)^2<=r^3. If A is another positive distinct sorted size sequence, then L=(sum A_i^2-sum a_i^2)/2 is a nonnegative integer unequal to one and sum |A_i-a_i|<=L, by the number and length of smoothing steps.

The k-edge star in the first part for k>=2, and the two-edge star there minus a leaf-to-last-part cross edge for k=1, give R=0 and P<=B C_1. Indeed the degree bands are strict, the internal graph has no monotone triple, and each path with r+1 vertices doubles exactly one part. The thresholds stated ensure the stars fit. Consider either type of minimizer, hence P<=B(M+r)^(r-1)<3B M^(r-1), since M>=r^2.

Choose a partition minimizing internal edges t. Let m count missing cross edges, and write its sorted sizes A_i=M+x_i. Exact edge counting gives
    sum x_i^2=K-2k+2t-2m.
Use the stronger equation (2) in the proof of Balogh–Bushaw–Collares Neto–Liu–Morris–Sharifzadeh, Combinatorica 37 (2017), 617–632, Theorem 1.2 (arXiv:1406.6961): the K_(r+1) count is at least n^(r-1)/c(r) times e+t-(1-1/r)n^2/2, with c(r)=2(r+1)^(r-1) r^(r-1)/r!. Their t-far condition is deletion distance at least t, exactly applicable to the minimizing partition. Sorting each clique by original degree injects its vertex set into the counted paths. Therefore
    t <= c(r)P/n^(r-1)+(K-u^2/r)/2-k <= T.
Consequently m<=3T/2 and sum x_i^2<=3T. (If t=0 the bound on t is immediate.) Since T>=2r^3>=4r, the thresholds imply M>=8T.

Let U_i count vertices in part i untouched by internal additions or cross deletions. The global, rather than per-part, deficit is bounded:
    sum_i (M-U_i)_+ <= sum_i (-x_i)_+ + 2(t+m)
                      <= sqrt(3rT)+5T <=6T.
Replace each U_i>M by M. Multiplying the resulting factors and using prod(1-d_i)>=1-sum d_i gives
    prod U_i >= M^r(1-6T/M) >= M^r/4;
    U_i >= M-6T >=2T.
This product estimate is the first improvement over bounding every factor by M-O(T).

Set z(v)=n-M-d_G(v); untouched labels are x_i. If x_i=x_j for i!=j, select two untouched vertices in i and one in each other part (including j). Order the equal-label block as i,j,i, with all remaining equal labels before/after this block and all other labels sorted. All edges are cross and exist. Distinct choices give distinct unoriented vertex-set paths, so the count is at least
    (U_i-1)/2 * prod U_l >= (2T-1) M^r/8
                          >= T(2T-1)M^(r-1) >3B M^(r-1).
Contradiction. Thus x_i are strictly ordered and sizes positive. For any v in part i violating x_(i-1)<z(v)<x_(i+1), insert v into one untouched vertex of each part, in nondecreasing label order before the previous part at equality or after the next part at equality. Its own part is not adjacent to it in this order; all required cross edges exist since the other vertices are untouched. This yields prod U_i>=2T M^(r-1)>3B M^(r-1) paths (v is necessarily touched). Thus strict confinement holds with omitted boundary inequalities. The exact budget is now t=k+m+L, so m<=t.

### 2. Charge only the necessary successor-color losses

Let E count equal-label internal edges, w_e=1+[equal endpoint labels], s=m+L+E=t+E-k, D=max_i(A_i,a_i), and C_i(A)=prod_{j!=i} A_j.

For an internal edge in part i with both labels <=x_i, choose one deletion-free singleton vertex in every other part. Such a singleton in part j has label <=x_j and >x_(j-1), by confinement. The two endpoints and the singleton bands therefore order strictly between parts. All required cross edges are present because at least one endpoint is deletion-free. Sort the two internal endpoints (both orders if tied) to obtain w_e different paths.

If an edge has an endpoint with label >x_i, use the same choices except require the singleton in its successor part i+1, if any, to be addition-free as well. Confinement guarantees both internal labels <x_(i+1), so its untouched successor is safe; no other color needs any extra restriction. Indeed all earlier singletons are strictly below the smaller internal label, all later singletons beyond i+1 strictly above the larger, and the doubled part is the only one with two vertices. If i=r no successor restriction is needed. Distinct doubled edges give disjoint path sets even when singleton vertices are addition-touched.

Let W_bad be the sum of w_e over edges having an endpoint with label >x_i. Each bad endpoint satisfies d_add<d_del; a tied bad edge has both endpoints bad, so its double weight is paid by two incidences. Thus W_bad<=sum_{v:z(v)>x_i}d_add(v)<=2m. Product loss from excluding at most b vertices across all factors is <=b D^(r-2), by telescoping. For every edge exclude globally at most 2m deletion-touched vertices; for bad edges additionally exclude at most 2t addition-touched vertices in the successor. This gives
    P >= sum_e w_e C_i(A) - [2m(t+E)+2t W_bad]D^(r-2)
      >= sum_e w_e C_i(A) - 8mt D^(r-2).
The original A71 estimate was 20mt. The better estimate does not require counting all touched vertices on all bad-edge colors.

### 3. Exact defect charge

The smoothing bound gives C_i(A)>=C_i-L D^(r-2), and C_1-C_i=(a_i-a_1)D_{1i}<=r D^(r-2). Let W be the total weight of internal edges outside part 1. If L=0, a deletion-free endpoint in any later color has positive addition degree at most one, by strict confinement and the canonical gap <=2. Thus each strict internal edge there has a deletion-touched endpoint, and every such touched vertex satisfies d_add<=d_del+1. The sum of their addition incidences is <=4m. Equal internal edges have total weight <=2E. Hence W<=4m+2E when L=0. When L>0, L>=2 and W<=t+E<=Lt. In either case W<=4m+2E+Lt. Combining,
    P >= k C_1 + s C_1
         - [ (8t+4r)m + (r+2)t L + 2r E ] D^(r-2)
      >= k C_1 + s [C_1-hT D^(r-2)].
Here t<=T, 4r<=T, and h=max(9,r+2).

Now D<=M+sqrt(3T) (canonical deviations are <=r<=sqrt(3T)), so
    C_1/D^(r-2) >= (M-r) ((M-r)/(M+sqrt(3T)))^(r-2)
                 >= M-r-(r-2)(r+sqrt(3T))
                 > M-2T.
The second inequality is Bernoulli's inequality; the last follows from r^2<=T/4 and r sqrt(3T)<=T, since T>=2r^3>=3r^2. Under M>=(h+2)T the bracket is strictly positive. For k>=2 the witness upper bound forces s=0; hence t=k,m=L=E=0 and W=0. There are exactly k C_1 paths using one internal edge and one vertex in every later color. All other paths have at least three first-color vertices, necessarily consecutive by strict bands; an internal monotone triple can conversely be extended using r-2 distinct later colors. This proves the claimed equality classification and R=0.

### 4. First excess

Under M>=(2h+2)T the bracket is strictly larger than C_1/2. With k=1 the upper witness P<=2C_1 thus forces s<=1 and t+E<=2. L cannot be one. The possibilities are a single edge with no deletion or two edges with one deletion, with E=0 in the latter case. (The single edge necessarily ties.)

A single edge is in color 1 or g if the gap exists, by confinement, and gives 2C_i. Two meeting edges form a star: the deletion cannot touch the center (it would tie a leaf), the unchanged center forces part 1, and all degree bands remain strictly separated. The only possible path loss is from the missing cross edge: at most D_{12} if a leaf is deleted against color 2, at most twice the product of the other r-3 later colors if it joins consecutive later deletion-only colors, and zero otherwise. For r=2 loss is at most one. For consecutive sizes every deletion-only vertex must be in the last class, so the deletion joins a star leaf to the last class; loss exactly [r=2]. Two disjoint edges each require one endpoint on the unique deletion to be strict, hence occupy parts 1 and g, necessarily with gap two. They are traversed from their undeleted to their deleted endpoint in increasing label order, with all bands strictly separated. One-edge paths count C_1+C_g-[g=2]D_{1g}; both-edge paths omit one other class and never encounter the deletion, giving sum_{j notin {1,g}}D_{1gj}. The total exceeds 2C_g since a_g-a_1>=2.

For the comparison with stars, divide all losses by D_{1g}. A loss between 1 and 2 has ratio <=1+r/(M-r). Two consecutive later deletion-only colors can only be g-1 and r, with g=r, by confinement, and give ratio 2/a_(r-1). The latter is <=1+r/(M-r); the r=2 bound also holds. Meanwhile sum_{j notin {1,g}}1/a_j <=(r-2)/(M-r). Since M>3r, the sum of these bounds is strictly less than two. Thus the disjoint-edge shape is better than every star for R=0, while the single edge in g wins without the R restriction. This proves all formulas.

## Independent review of A71

**ACCEPT** exact proof blob b53c48b04793518820ab993cdf0c84513daa8aa0. I reconstructed the original proof separately before tightening it: smoothing drops L by >=2 per two l1 edits; the stated clique-stability coefficient and deletion-distance hypothesis are exact; the original untouched alternation and one-vertex insertion exclude duplicate sizes and confinement violations at the original threshold. The original bad-edge estimate is valid: at most 2m bad edges and weighted count <=4m, singleton losses <=2m for good edges and <=2(t+m) for bad edges. Hence 2m(t+E)+8m(t+m)<=20mt. The original coefficient (20+4r)t controls the three actual defects using L=0 versus L>=2 and t>=1. Its product ratio >M/2 and threshold M>=16(r+5)T imply the bracket >C_1/2. Equality and the k=1 comparisons follow by the explicit shape counts above. No substantive gap found. The new argument sharpens, not corrects, that theorem. A8's prior independent ACCEPT is distinct; this is the second nonauthor mathematical ACCEPT of the frozen A71 proof.

## Formal scope

[DefectCutoff141.lean](../formal/DefectCutoff141.lean), exact blob 71b6e75aa9f3aee258a76091637a302863bceb1f, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Six kernel-checked declarations cover the sharper selection loss, aggregated defect charge, coefficient comparison, and the rank-two third-excess finite cutoff inequalities. Axioms limited to standard Lean axioms. The graph incidence proof, stability theorem, product inequality and full equality classification are mathematical, not end-to-end Lean-formalized. New cutoff author-level, independent review requested; original count unchanged.
