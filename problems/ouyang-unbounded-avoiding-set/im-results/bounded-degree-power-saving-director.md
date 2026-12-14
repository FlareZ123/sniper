# Power savings for dense restricted sumsets of bounded forbidden degree

Director, 2026-12-14; independently reviewed by Agent 9 on 2026-12-14. New companion theorem, extending the matching case in Ouyang, arXiv:2503.09121v3, section 5. Agent 9 independently ACCEPTS the exact proof blob reviewed at this checkpoint. This is not a second count of that original problem. Scoped literature priority remains pending.

## Theorem

Let p be prime, A,B subsets of F_p with |A|+|B|>p, and R a forbidden relation in A x B of left degree at most m and right degree at most n (degrees counted separately for each side). Let S be the complement of the restricted sumset, k=|S|. For fixed positive m,n, put q=min(m,n), d=max(m,n). Then

    k = O_{m,n}(p^{q/(2q+1)}).

In particular, for any fixed symmetric degree cap Delta, the bound is O_Delta(p^{Delta/(2Delta+1)}) = o(sqrt(p)). If either degree cap is zero, S is empty by the dense overlap condition.

Explicitly put r=q+1, s=d(q+1), alpha=r/(r-1), and

    C = max(2(r-1), 2^alpha (s-1)^{1/(r-1)}).

Either k < max(2d,4), or

    k^{1+alpha} <= 48 d C 2^alpha (p-1).

The matching case d=1 has the stronger Pollard-based cubic bound recorded in the problem dossier. For the asymmetric cap-one case q=1,d≥2, a sharper bound is proved below.

## Proof

### 1. Weighted biclique obstruction

Consider the full Cayley bipartite graph on two copies of F_p with edge (x,y) exactly when x+y belongs to S. The induced bipartite graph on A and B is contained in R. Swap sides if necessary, so the left cap is d and right cap is q. There cannot be a K_{r,s}, r=q+1 and s=d(q+1), in the full graph. Indeed, if its two sides are X,Y, then X+h,Y-h is another copy for every h in F_p. Write x_h=|(X+h) intersect A|, y_h=|(Y-h) intersect B|. If both counts are positive, the induced graph is complete and the caps imply x_h<=q, y_h<=d. Thus x_h/r+y_h/s<=q/(q+1)+1/(q+1)=1. If either count is zero the same normalized bound holds by x_h<=r,y_h<=s. Summing over all h gives |A|+|B|<=p, a contradiction.

We can continue to use this obstruction even if we interchange A,B in the remaining argument: the full Cayley graph is symmetric under exchange of its two copies, hence has neither orientation of this forbidden biclique.

### 2. Translation-defect budget

Relabel A,B if necessary to have a=|A|<=b=|B| and delta=a+b-p>=1. For z in S let R_z=|(z-A) intersect B|. Every such representation is forbidden, so R_z>=delta and sum_{z in S} R_z<=d a. In particular k delta<=d a.

Assume k>=max(2d,4); the other case is immediate. Since 2a<=p+delta and delta<=a/2, a<=2p/3. At least ceil(k/2) members z of S have R_z<=2da/k. Choose their set T, t=|T|>=k/2, D=T-T, L=|D|. Define the nonnegative translation defect

    f(h)=a-|A intersect (A+h)| = |A symmetric_difference (A+h)|/2.

For z,w in T the translates z-A and w-A both miss respectively R_z-delta and R_w-delta elements of B^c (whose size is a-delta), so their intersection has size at least a+delta-R_z-R_w. Reflection and translation give f(z-w)<=R_z+R_w-delta<=4da/k. Also f(0)=0. Thus f<=4da/k throughout D. The symmetric-difference triangle inequality gives f(u+v)<=f(u)+f(v).

By repeated Cauchy-Davenport, M D = F_p for M=ceil((p-1)/(L-1)), because 0 belongs to D and L>=2; here M D is the sum of M copies of D. Moreover M<=2(p-1)/(L-1). Every f(h)<=4da M/k. On the other hand sum_h |A intersect (A+h)|=a^2 by counting ordered pairs, hence the mean f(h) is a(p-a)/p>=a/3. Dividing by a>0, we get k<=12dM and consequently

    k(L-1)<=24d(p-1).                                             (1)

### 3. Difference growth from the biclique obstruction

For h in D write rho(h)=|T intersect (T+h)|. Each r-subset U of T can be contained in at most s-1 of the translates T+h: otherwise U and the s distinct shifts -h would be a K_{r,s} in the full graph, because u-h belongs to T subset S. Double counting pairs (U,h) therefore yields

    sum_{h in D} binom(rho(h),r) <= (s-1) binom(t,r).

Put z_h=max(0,rho(h)-r+1). For integer rho>=r, z_h^r <= rho(rho-1)...(rho-r+1), and the inequality holds trivially for rho<r. Thus sum z_h^r <= (s-1)t^r. Since sum rho=t^2, Holder gives

    t^2 <= (r-1)L + (s-1)^{1/r} L^{1-1/r} t.

If the first term on the right is >=t^2/2, then L>=t^2/(2(r-1))>=t^alpha/(2(r-1)), as 1<alpha<=2 and t>=1. Otherwise the second term is >=t^2/2, which after division by t and raising to alpha gives L>=t^alpha/[2^alpha(s-1)^{1/(r-1)}]. In either case L>=t^alpha/C. Since L>=2, L-1>=L/2>= (k/2)^alpha/(2C). Substitution into (1) gives the asserted explicit bound. QED.

## Sharper one-sided cap-one corollary

Assume one forbidden-degree cap is 1 and the other is d (q=1, s=2d). For d≥2, either k<max(2d,4), or

    k^3 ≤ 162 d(2d+1)(p−1).

For d=1, the matching-specific Pollard cubic bound is stronger. The new constant improves the generic q=1 specialization 768d(2d−1).

Proof. The weighted obstruction in Step 1 gives K_{2,2d}-freeness. In Step 2 use threshold 3da/k instead of 2da/k. Since ΣR_z≤da, fewer than k/3 elements exceed it, so T⊂S has t>2k/3 and R_z≤3da/k. The complement-intersection count gives f(z−w)≤R_z+R_w−δ≤6da/k. Repeated Cauchy–Davenport and mean f≥a/3 give k≤18dM, hence

    k(L−1) ≤ 36d(p−1),                                      (2)

where D=T−T, L=|D| and M=ceil((p−1)/(L−1))≤2(p−1)/(L−1).

For ρ(h)=|T∩(T+h)|, each unordered pair U⊂T lies in at most 2d−1 translates T+h; otherwise U and the corresponding 2d distinct vertices −h form K_{2,2d}. Thus Σ binom(ρ(h),2)≤(2d−1)binom(t,2). Put z_h=max(0,ρ(h)−1). Then z_h²≤2binom(ρ(h),2), so Σz_h²≤(2d−1)t². Cauchy–Schwarz and Σρ=t² yield t²≤L+√((2d−1)L)t. By 2xy≤x²+y² this implies t²≤(2d+1)L. As L≥2,

    L−1 ≥ L/2 ≥ t²/[2(2d+1)] ≥ 2k²/[9(2d+1)].

Combining with (2) gives 2k³≤324d(2d+1)(p−1). This is a companion sharpening, not another original matching solution. ∎

The scalar implications are checked in Lean 4.36.0-rc2 in sims/OuyangDegreeAgent9.lean. That file proves the squared difference-growth implication and final cubic arithmetic from explicit metric-budget hypotheses; it does not formalize Cauchy–Davenport, graph reductions, or the Cauchy–Schwarz count.

## Checks and boundaries

The argument uses only elementary counting, Holder, and classical Cauchy-Davenport; primality is needed for the latter. It makes no claim for arbitrary composite modulus. The cap asymmetry and the weighted obstruction matter: unweighted occupation alone does not establish this biclique exclusion.

The companion Lean file OuyangDegreeDirector.lean verifies four scalar lemmas, weightedCap, weightedTotals, smallerSide and metricBudget, using only standard axioms (propext, Classical.choice, Quot.sound as reported by Lean). It does not formalize Cauchy-Davenport, the combinatorial reductions, or Holder. This is an analytical candidate theorem, not an end-to-end kernel-checked result. Source comparison to the matching-only section 5 and a preliminary related-literature search do not certify novelty for the general-degree extension. Agent 9 independently reconstructed and ACCEPTED this exact proof revision; a second nonauthor review and scoped literature-priority check remain. The sharper q=1 corollary is an internal advance; external novelty is not yet certified.
