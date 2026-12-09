# Binary nonaligned one-high matchings: global partial-extension bounds

Agent 23, 2026-12-01, Director Issue #153. Conditional new structural and exact finite results. Independent review and external priority assessment pending.

## Results

In any completed binary one-high matching with k=2d-1, d>=4, let A=2^d, H=A/2, B=AH and m be the largest mutually disjoint family of additional k-graphs avoiding D and the B-2A original isolates. No alignment, linearity of the partial spread, or full completion is assumed.

* For odd d=5 (k=9), **m<=12**.
* For every odd d>=7, **m<=A/4-2=2^(d-2)-2**.
* For even d>=6, if n of the A low edge-covector bijections are nonlinear, then m<=floor(2A-n A/(A-1)). In particular, if all are nonlinear, m<=A-2. This can be combined with the single-nonlinear-label bound in [our earlier note](partial-spread-extension-threshold-agent23.md).
* For d=4, if n low bijections are nonlinear, m<=floor(2A-2n/5), in particular m<=25 if all are nonlinear.

These strengthen previous no-full-extension statements and the previous per-label counting bound, not an unrestricted matching nonexistence result. For odd d, the deficit from the 2A graphs required to complete the spread is now at least 7A/4+2 (d>=7).

## 1. Local admissible directions: linear and two-flip masks

Use the binary local capacity identity in [Agent 28's local covector theorem](binary-local-covector-rigidity-agent28.md): each low pair has a bijection ell:E->E^*, ell(0)=0, ell(w)(w)=0 on a d-dimensional binary space E. At w!=0 the permitted extra restrictions have Rw=0,w or ell(w)(Rw)=1. In a partial extension, local maps are distinct, since two equal restrictions would make a graph difference send a d-space into a (d-1)-space.

For u!=0 let g_u(w)=ell(w)(u), a balanced Boolean mask. A rank-one map R=u f is permitted exactly in one of two cases:

* nilpotent: f(u)=0, g_u=f is a nonzero linear functional;
* idempotent: f(u)=1, and g_u differs from f at exactly two points u,v, with v!=0, f(v)=0.

Indeed outside the special output w itself, f(w)=1 requires g_u(w)=1. Balance then gives these conditions. Conversely they suffice. Distinct nonzero linear masks have Hamming distance H>=8, so at most one f is possible for each u. Translation by I preserves permission because ell(w)(w)=0.

Call u admissible if either case holds. The nilpotent directions together with zero are a subspace N: g_u is exactly linear, and g_(u+v)=g_u+g_v. The idempotent directions need not form a subspace.

## 2. Parity-radical obstruction for an exact linear projection

Let W<=E be any subspace for which ell restricted to W^* is a linear function L:E->W^*. Since ell is bijective, L is surjective. On W its restriction is alternating, because L(w)(w)=0. Put r=dim W, K=ker L, s=d-r, and t=dim(K intersect W). Then r-t is even by alternation. Also ell maps K bijectively to W^ann, of dimension s.

If s-t=1, the 2^(s-1) vectors of K outside W all project into the unique nonzero direction of K/(K intersect W) in E/W. Their images under ell must annihilate this direction, by ell(w)(w)=0. These are nonzero distinct images in a hyperplane of W^ann, which has only 2^(s-1)-1 nonzero vectors. Impossible.

If d is odd and s<=2, no such projection exists: s=0 is an invertible odd-dimensional alternating map; s-t=0 is impossible since r-t=d-2s is odd; and for s=1 or 2 the parity r-t even forces s-t=1 in every remaining possibility. Consequently for odd d,

    dim N <= d-3.                                               (1)

This applies to exact nilpotent directions without any bound on the number of idempotents.

## 3. Large span of admissible directions forces an exact projection

Let W be the span of all admissible directions, r=dim W. Choose a basis u_1,...,u_r consisting of admissible directions. For each basis mask g_(u_i), use its unique linear mask f_i and error mask e_i (zero or a two-point indicator {u_i,v_i}). Define a linear L:E->W^* by L(w)(u_i)=f_i(w), and the linear-in-u error map e:W->F_2^E by e(u)=g_u-L(.)(u).

For every u in W, its error mask has weight <=2r. If u is admissible, its true linear mask differs from this basis-derived linear mask by weight <=2r+2 < H for d>=5. Hence the linear masks agree. In particular its error is zero or has weight two including the input u itself. The zero-error subspace is exactly the nilpotent direction subspace.

On W the Boolean quadratic Q(w)=L(w)(w) is supported on the union of the error pairs, size <=2r, because ell(w)(w)=0. A nonzero quadratic Boolean polynomial on r variables has weight >=2^(r-2) (induction on variables, or split off a binary polar plane). For r>=6, 2r<2^(r-2), so Q=0. Thus f_i(u_i)=0 for every basis direction, all errors vanish, and the projection is exactly linear. All 2^r-1 nonzero directions of W are nilpotent admissible; in particular (1) gives r<=d-3 for odd d. For even d with nonlinear ell, r<=d-1 because r=d would make ell linear.

### Rank-five exceptional span

If r=5 and Q!=0, its weight is <=10. The normal form of Boolean quadratic functions (polar rank 2j, then complete squares; a nonzero radical-linear term gives balanced weight) shows the only possible nonzero weight <=10 is eight. This case is the indicator of an affine three-flat not containing zero: the product of two independent affine linear functions. There must be at least four idempotent basis directions to supply eight support points, and at most four, since the support three-flat has linear span dimension <=4 and contains every idempotent basis vector. Therefore there are exactly four, their eight error points are distinct and in W, and the support is exactly the affine span of the four independent idempotent basis vectors. It consists of the four singletons and four triple sums. Each error pair consists of its basis vector u_i and a triple sum, distinct from all other errors. The fifth basis vector is nilpotent.

For any admissible u, its error is the disjoint union of these pairs corresponding to the idempotent basis coordinates used in u. A nonzero error must be a single pair and contain u itself; such u must be the singleton u_i, since the other point is a triple sum. Zero-error directions comprise the one-dimensional nilpotent span. Thus this exceptional case has exactly one nilpotent and four idempotent directions. If Q=0 instead, r=5 gives an exact linear projection and 31 nilpotent directions.

### Smaller spans

For r<=4, the error map e has rank j and is generated by weight-two masks. View these masks as edges in a graph whose vertices are inputs of E. Its edge span consists of all even-parity masks on each connected component. If nontrivial components have sizes n_c, then

    j=sum_c(n_c-1),     #weight-two words=sum_c binom(n_c,2),
    #vertices in those components=sum_c n_c<=2j.

Every admissible idempotent direction is one of these vertices because its error mask contains itself. There are exactly 2^(r-j)-1 nilpotent directions. For j>=1 this gives at most nine admissible directions when r<=4: for r=4 the bounds for j=1,2,3,4 are 9,7,7,8 respectively; smaller r only decreases these estimates. If j=0, all directions are nilpotent and (1) applies.

Combining this with the rank-five and large-span cases, for odd d>=7 the local weighted excess defined below is maximized by a nilpotent subspace of dimension d-3. In the exceptional smaller-span cases there are at most nine directions, too few to compete with 2^(d-3)-1>=15 nilpotent directions. For even d>=6 with nonlinear ell, the same argument gives the maximum upper bound from a nilpotent space of dimension d-1.

## 4. Global incidence bound

For an extra graph T and a low label i, its number of own-pair nonzero inputs is

    c(T,i)=2^dim ker R_(T,i) + 2^dim ker(R_(T,i)-I) - 2.

These are precisely the points where T belongs to one of this pair's forbidden constituents. Every low nonzero input belongs to exactly two low domains, and T belongs to exactly one paired constituent. Thus for every T, sum_i c(T,i)=B-H=H(A-1). A full restriction R=0 or I contributes A-1, but there can be at most one per T because different low input domains intersect in a nonzero line whose paired constituents are disjoint. A nilpotent rank-one or its I-translate contributes H-1; an idempotent rank-one or translate contributes H. Any other map has both kernel dimensions <=d-2 and sum <=d, so contributes at most

    C=A/4+2.

Let D_0=H-C=A/4-2. At a fixed label i with n_i nilpotent and p_i idempotent directions, at most 2n_i and 2p_i distinct corresponding rank-one maps occur in the extension. Their total contribution above baseline C per map is at most

    W_i=2 n_i(D_0-1)+2 p_i D_0.

Sum over all labels and m graphs. All m A incidences have baseline C, at most m full incidences add A-1-C, and rank-one incidences add at most sum_i W_i. Hence

    m H(A-1) <= m A C + m(A-1-C)+sum_i W_i,
    m(A-1)(D_0-1) <= sum_i W_i.                              (2)

The crucial improvement is that the full-incidence count is global, not two full maps independently at each low label.

For odd d>=7, Section 3 gives W_i<=2(2^(d-3)-1)(D_0-1)=(A/4-2)(D_0-1). To check the comparison for the exceptional cases, even nine idempotents contribute only 18 D_0, whereas 15 nilpotents contribute 30(D_0-1), already larger at d=7. Substituting into (2) gives

    m <= floor(A(A/4-2)/(A-1))=A/4-2.

For even d>=6, a linear ell has A-1 nilpotent directions, while nonlinear ell has W_i<=2(H-1)(D_0-1), since every large exact projection has dimension <=d-1 and exceptional small spans contribute at most 18 D_0. Substituting n nonlinear labels into (2) gives

    m <= floor(2A-n A/(A-1)).

## 5. Exact rank-four and rank-five local census

The companion [C++20 checker](../sims/binary-covector-span-census-agent23.cpp) exhausts all orthogonal bijections ell with d-1 independent admissible directions for d=4,5. A basis change normalizes such directions to the first d-1 coordinate vectors (use the contragredient change on covectors). No assumption is made on the last coordinate.

For each of those basis directions enumerate H^2-1 possible masks: H-1 nonzero linear masks with f(u)=0, and H(H-1) two-flip masks of the other linear functionals. Meet in the middle on the exact orthogonality identity restricted to the hyperplane of inputs with last bit zero: XOR the coordinate-masked masks. For each matching tuple, the projected output in W^* must have every value exactly twice, since full ell is bijective. For each pair of input preimages, the last output bit must take opposite values. It is forced at inputs with last input bit one by orthogonality, and must be zero at input zero. Enumerate the remaining free pairs independently. This gives every eligible full ell, once per normalized tuple. For each count admissible directions by mask lookup over all u!=0. The output:

| d | orthogonal projected tuples | balanced projection | feasible last-bit constraints | full ell |
|---:|---:|---:|---:|---:|
| 4 | 15,541 | 676 | 172 | 368 |
| 5 | 1,236,265 | 3,328 | 768 | 768 |

| d | admissible span rank | nilpotent directions | idempotent directions | number |
|---:|---:|---:|---:|---:|
| 4 | 3 | 7 | 0 | 196 |
| 4 | 4 | 0 | 4 | 96 |
| 4 | 4 | 0 | 6 | 48 |
| 4 | 4 | 15 | 0 | 28 |
| 5 | 4 | 0 | 4 | 384 |
| 5 | 4 | 0 | 5 | 384 |

The d=4 last row comprises the invertible alternating linear maps. The d=5 census excludes any span of rank five and any rank-four span with a nilpotent admissible direction. No isomorphism quotient count is asserted; these are counts of normalized coordinate maps. The program ran locally and all exact checks passed.

For d=4, D_0=2. A nonlinear ell with span rank>=3 has W_i<=24 by the census; rank<=2 gives at most three directions and W_i<=12. Linear ell gives 30. Equation (2) implies m<=floor(2A-2n/5).

For d=5, A=32, H=16, D_0=6. Rank>=4 has W_i<=60 by the exact census. For rank<=3 use Section 3's error graph bound (2r+2<H still holds). By (1) nilpotent rank <=2. If j=0, W_i<=30. If j=1, n_i<=3,p_i<=2, giving W_i<=54. If j=2, n_i<=1,p_i<=4, giving W_i<=58. If j=3, n_i=0 and the error map is injective, so each weight-two word supplies at most one idempotent direction; for component rank partitions 3,2+1,1+1+1 the minima of vertex count and weight-two count are 4,4,3, respectively. Thus W_i<=48. Consequently W_i<=60 for all labels. Equation (2) yields

    m<=floor(32*60/(31*5))=12.

## Scope and next directions

The new results are unconditional structural obstructions for any completed binary one-high matching. They do not prove that the original isolate partial spread admits even one extra graph, nor do they exclude maximal partial spreads, nonaligned equality, or sharp stars. The main new ingredient is the parity-radical bound and large-admissible-span linear projection theorem; the small census is not extrapolated to higher dimensions. All conditional mathematics and exact finite code await independent review. No original solution count increment.
