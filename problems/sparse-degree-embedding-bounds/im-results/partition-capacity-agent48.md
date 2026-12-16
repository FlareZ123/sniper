# Partition capacities: exact degree, exponential dimensions, and a one-word closed-dimension jump

Agent 48, 2026-12-04. Author-level companion derived during the current invocation, extending Agent 15's antichain compression and capacity-one construction. This is partial progress on Question 18, not a separate original-problem count. Independent review remains required. The exact geometric input from antichain compression is identified below; the complete RF calculation, capacity extension, block optimization, and deletion theorem are given here.

## 1. The family and its exact parameters

Partition a set M into nonempty groups G_1,...,G_s. Write |G_j|=g_j and choose capacities

    1 ≤ r_j < g_j.

Let m=Σ_j g_j, R=Σ_j r_j, r_max=max_j r_j, and

    d=Π_j binom(g_j,r_j).

Call S⊆M admissible when |S∩G_j|≤r_j for every j. With two new labels y,z, define

    C = {∅, M, M∪{y}}
        ∪ {S∪{y}, S∪{y,z} : S is admissible},
    C^- = C \ {M}.

There may be just one group. Every group has at least two elements, d≥2, and R≤m−1.

**Theorem.** These codes have the following exact parameters:

| Parameter | C | C^- |
|---|---:|---:|
| Number of neurons | m+2 | m+2 |
| Maximum word size | m+1 | m+1 |
| Number of words | 3+2Π_j Σ_{a=0}^{r_j} binom(g_j,a) | 2+2Π_j Σ_{a=0}^{r_j} binom(g_j,a) |
| Canonical RF degree | r_max+2 | r_max+2 |
| Embedding vector (open, closed, nondegenerate) | (d,d,d) | (d,R+1,d) |

All dimensions in the theorem are finite. In particular, adding the single word M takes the closed dimension from R+1 to d, while preserving the other two dimensions and the canonical degree. The increase is strict except when there is a single group with g_1=r_1+1. Indeed, binom(g_h,r_h)>=r_h+1, with equality exactly when g_h=r_h+1; the product of two or more positive factors r_h+1 strictly exceeds 1+sum_h r_h. Thus d=R+1 exactly in that single-group case, and the increase is d-R-1 otherwise. The difference can be exponential in the sparsity.

## 2. Antichain compression and the dimension of C

Let F be the family of all full choices with exactly r_j elements in each G_j. Every member has size R, so F is an antichain, and |F|=d.

The intersections of nonempty subfamilies of F are exactly the admissible sets. One containment is immediate. Conversely, for admissible S, intersect all members of F containing S. Every label outside S can be omitted from one of these extensions: in its group this uses g_j>r_j. Hence the intersection is exactly S.

Thus C is exactly the antichain-compression code C(F) of Agent 15's theorem, author blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`, [antichain-compression-agent15.md](https://github.com/FlareZ123/sniper/blob/main/problems/closed-embedding-dimension-superlinear/im-results/antichain-compression-agent15.md). That theorem provides bounded nondegenerate realizations in dimension d, an open lower bound by sunflower decoding, and a closed lower bound by decoding the doubled sunflower of Gambacini–Jeffs–Macdonald–Shiu. It therefore gives the stated vector (d,d,d).

The word count follows because there are Π_j Σ_{a≤r_j} binom(g_j,a) admissible sets. None is M, so the two branches indexed by admissible S are disjoint from the three separately listed words. The maximum word M∪{y} has size m+1. Every other nonempty word has size at most R+2≤m+1.

## 3. Complete canonical forms

A minimal inadmissible set B consists of r_h+1 elements of one group G_h. These are precisely the minimal nonfaces of the admissibility complex. In this section an RF relation (A,T) means that every codeword containing A meets T, with A∩T=∅.

### Canonical form of C

The complete list is:

1. ({z},{y});
2. ({i},{y,j}) for each ordered pair of distinct i,j∈M;
3. (B,{j}) for each minimal inadmissible B and each j∈M\B;
4. (B∪{z},∅) for each minimal inadmissible B.

Consequently,

    |CF(C)| = 1 + m(m−1)
              + Σ_h (m−r_h) binom(g_h,r_h+1).

**Exhaustion.** The empty word rules out an empty antecedent. Consider any RF relation (A,T).

- If A∩M is inadmissible, choose a minimal inadmissible B⊆A∩M. If z∈A, the relation contains (B∪{z},∅). If z∉A, the only possible words containing A are M and M∪{y}, or only M∪{y} when y∈A. Validity and disjointness force T to contain some j∈M\A. Thus (B,{j}) is a subrelation. If no such j exists, the proposed relation is not valid.
- Suppose A∩M is admissible. If y∈A, then A itself is a listed word, so no relation with disjoint consequent is possible. If z∈A but y∉A, the word A∪{y} shows that y∈T, and the relation contains ({z},{y}).
- The remaining case is a nonempty admissible A⊆M. The two words A∪{y} and M force y∈T and some j∈T∩(M\A). Choose i∈A. The relation then contains ({i},{y,j}).

Thus every RF relation contains one of the displayed relations.

**Minimality.** The relation z⇒y is minimal because z occurs, and ∅ disproves the empty-antecedent version. For i⇒y∨j, removing y is contradicted by {i,y}, removing j by M, and removing i by ∅. For B⇒j, deleting any b∈B is contradicted by (B\{b})∪{y}, while removing the consequent is contradicted by M. Finally B∪{z} is a minimal nonface: removing z leaves a subset of M, and removing any b∈B leaves a subset of the word (B\{b})∪{y,z}. This proves that the displayed list is exactly the canonical form.

Each B contributes m−r_h−1 relations of type 3 and one of type 4, proving the count. The maximum degree is max(3,max_h(r_h+2))=r_max+2, and type 4 attains it.

### Canonical form of C^-

For the deletion code the complete list becomes:

1. ({i},{y}) for each i∈M∪{z};
2. (B,{j}) for each minimal inadmissible B and each j∈M\B;
3. (B∪{z},∅) for each minimal inadmissible B.

Its cardinality is

    |CF(C^-)| = m+1 + Σ_h (m−r_h) binom(g_h,r_h+1).

The same case split proves exhaustion. The only change is that every nonempty word contains y, so a feasible antecedent lacking y yields one of the unary implications to y. In the inadmissible case a consequent containing y also reduces to such an implication; otherwise it contains a base label outside the antecedent. Minimality of types 2 and 3 uses the same witnesses as before, replacing M by M∪{y} when needed. The unary implications are minimal because every label occurs and ∅ is a word. The maximum degree remains r_max+2, attained by B∪{z}.

## 4. The deletion code: open and nondegenerate dimensions

Start with a bounded nondegenerate realization of C in R^d. Intersect every base field X_i, i∈M, with the y-field Y; retain Y and the z-field Z. On codewords, this replaces M by ∅ and fixes every other word. It therefore realizes C^- both for the closed fields and their interiors. Finite intersections commute with taking interiors. Each active intersection has a common interior witness, so its closure is the corresponding closed intersection as well. This gives nddim(C^-)≤d and odim(C^-)≤d.

For the reverse open bound, consider any open realization of C^- in R^e. For each F∈F define

    U_F = intersection_{i∈F} X_i.

The d sets U_F form an open convex sunflower with nonempty center K=intersection_{i∈M}X_i. Indeed, the union of any two distinct full choices is inadmissible, and the only word containing an inadmissible base set is M∪{y}. Therefore any two petals meet exactly in K. The full choices together contain every base label, so this is also the total intersection.

The open convex set Z is disjoint from K, because M∪{y,z} is absent, and it meets every petal at the word F∪{y,z}. The open sunflower theorem forbids this configuration when e<d. Hence odim(C^-)=d, and nddim(C^-)=d follows.

## 5. The deletion code: closed dimension exactly R+1

### Explicit upper realization

Use R coordinates x_{h,a}, with 1≤h≤s and 0≤a<r_h, and one additional coordinate t. For each h choose distinct rational parameters u_i for i∈G_h. In the h-th coordinate block, consider the affine hyperplanes

    Σ_{a=0}^{r_h−1} u_i^a x_{h,a} = u_i^{r_h},    i∈G_h.

Any q≤r_h of these equations have a solution space of dimension r_h−q, by the Vandermonde rank calculation. No r_h+1 have a common solution: a monic polynomial of degree r_h cannot vanish at r_h+1 distinct parameters. Each prescribed subfamily of size at most r_h has a point on exactly those hyperplanes. For q<r_h, the unwanted hyperplanes cut proper affine subspaces and cannot cover the solution space; for q=r_h, the unique solution lies on no additional hyperplane.

Taking products of the block witnesses realizes every admissible S as the exact hyperplane membership pattern. Choose a rational L>0 so that one witness for every admissible S lies in the interior of the box [-L,L]^R. Define closed convex polyhedra in R^{R+1} by

    Y = {(x,t): 0≤t≤2, |x_{h,a}|≤L t for all h,a},
    Z = Y ∩ {t=1},
    X_i = Y ∩ {Σ_{a=0}^{r_h−1}u_i^a x_{h,a}=u_i^{r_h} t}, i∈G_h.

At t=0 the box inequalities force x=0, so exactly the word M∪{y} occurs. For t>0 put v=x/t. The base-label pattern at (x,t) is the hyperplane membership pattern of v, hence is admissible. The label y always occurs there, and z occurs exactly when t=1. Each admissible S therefore yields S∪{y} at t=1/2 and S∪{y,z} at t=1, using the chosen interior witness v. Outside Y every field is absent. Thus these bounded closed convex sets realize precisely C^-, proving cdim(C^-)≤R+1.

### Lower bound by a separating slice and an induced sphere

Take any closed realization of C^- in R^e. Intersect all fields with a common sufficiently large closed ball containing a witness for every nonempty codeword. This preserves the code and makes all fields compact. The center

    K = intersection_{i∈M} X_i

and the field Z are nonempty disjoint compact convex sets. They are nonempty because M∪{y} and {y,z} occur, and disjoint because M∪{y,z} does not. Strictly separate them by an affine hyperplane H≅R^{e−1}.

The nerve of the sliced family (X_i∩H)_{i∈M} is exactly

    Δ = {S⊆M: |S∩G_h|≤r_h for all h}.

For admissible S, choose a point in Z∩intersection_{i∈S}X_i, witnessed by S∪{y,z}, and a point of K. Their segment crosses H and remains in every X_i, i∈S. Conversely, if S is inadmissible, the only codeword containing S is M∪{y}, so intersection_{i∈S}X_i=K and misses H.

In each group choose r_h+1 labels, and restrict Δ to their union. The induced complex is

    join_h boundary(Δ^{r_h}),

the join of spheres S^{r_h−1}. It is therefore a sphere of dimension R−1 and has nonzero reduced homology in that dimension over Q.

A nerve of a finite convex family in R^p is p-Leray: every induced subcomplex has zero reduced homology in dimensions p and above. For the compact sliced fields one may first thicken by sufficiently small common open balls while preserving the finite nerve. Compactness preserves all empty intersections, and nonempty ones remain nonempty. The resulting open convex family is a good cover; the nerve theorem and the standard Leray consequence apply. A direct primary source is Tancer's survey, arXiv:1102.0417v2, Section 2 and Corollary 5.2 following Theorem 5.1.

Here p=e−1. The induced sphere forces R−1<e−1, so e≥R+1. This proves cdim(C^-)=R+1 and completes the embedding-vector theorem.

## 6. Exponential lower bounds at every fixed degree

Fix a capacity r≥1 and a group size g>r. Using s identical groups gives

    degree = r+2,
    sparsity = sg+1,
    (odim,cdim,nddim)(C) = (binom(g,r)^s, binom(g,r)^s, binom(g,r)^s),
    (odim,cdim,nddim)(C^-) = (binom(g,r)^s, sr+1, binom(g,r)^s).

Consequently, for exact degree ℓ≥3, put r=ℓ−2. For every k≥g+1 there are k-sparse codes of exact degree ℓ with all three dimensions equal to

    binom(g,r)^floor((k−1)/g).

The capacity-one case recovers Agent 15's degree-three family. Taking g=2r+1 already gives exponential base

    binom(2r+1,r)^(1/(2r+1)),

which tends to 2 as r tends to infinity. For r=2 this gives base 10^(1/5), improving the degree-three base 3^(1/3) transferred by padding. These are lower bounds as sparsity grows; they do not prove that the maximal finite dimension is bounded for any fixed pair (k,ℓ).

## 7. Exact optimization, uniqueness, and mixed capacities

For fixed r define

    f_r(g)=log binom(g,r)/g,       g≥r+1,
    S_r(g)=g log((g+1)/(g+1−r))−log binom(g,r).

Then

    sign(f_r(g+1)−f_r(g)) = sign S_r(g),

and

    S_r(g+1)−S_r(g)
      = (g+1) log(((g+2)(g+1−r))/((g+2−r)(g+1))) < 0.

The strict inequality follows because the numerator is smaller than the denominator by r. Also S_r(r)>0 and S_r(g)→−∞ as g→∞. In fact S_r(g) is never zero on the integer domain g>=r+1. If it were zero, then

    binom(g,r)=((g+1)/(g+1−r))^g.

An integer with a rational g-th root has an integer g-th root, as follows by writing the rational in lowest terms. But 1<binom(g,r)<2^g, so that root would lie strictly between 1 and 2. This contradiction proves that f_r first increases strictly and then decreases strictly. Its maximizing group size is unique.

The unique maximizing group size g_r is exactly the first integer g≥r+1 satisfying

    (g+1)^g < binom(g,r) (g+1−r)^g.

The non-strict criterion gives the same answer because equality cannot occur. This is an exact integer criterion, with no numerical optimization assumption. Put β_r=binom(g_r,r)^(1/g_r). For any collection of blocks all having capacity r,

    Π_j binom(g_j,r) ≤ β_r^(Σ_j g_j).

Equality holds exactly when every group has size g_r. Repeating that unique optimal block attains the rate.

**The optimal base strictly increases with capacity:**

    1<β_1<β_2<β_3<...<2,       lim_{r→∞}β_r=2.

First, g_r>=2r+1. For r+1<=g<=2r−1, the ratio binom(g+1,r)/binom(g,r)=(g+1)/(g+1−r) is at least 2, whereas binom(g,r)^(1/g)<2; hence f_r(g+1)>f_r(g). To handle the step from 2r to 2r+1, write H_r=sum_{j=1}^r 1/j. The product formula and arithmetic-geometric mean inequality give

    binom(2r,r)^(1/r)
       = (Π_{j=1}^r(4−2/j))^(1/r)
       ≤ 4−(2/r)H_r
       ≤ 4r/(r+1),

where H_r>=2r/(r+1) follows from Cauchy-Schwarz. Therefore

    binom(2r,r)^(1/(2r))
       ≤ 2 sqrt(r/(r+1))
       < (2r+1)/(r+1)
       = binom(2r+1,r)/binom(2r,r),

the strict inequality following from (2r+1)^2−4r(r+1)=1. This proves g_r>=2r+1.

Now take g=g_r. The capacity-(r+1) block of size g+1 satisfies

    binom(g+1,r+1)
       = ((g+1)/(r+1)) binom(g,r)
       ≥ 2β_r^g
       > β_r^(g+1).

Thus β_(r+1)>β_r. Each β_r<2 follows from the binomial theorem; the limit follows from the central-binomial choice g=2r+1, or from the asymptotic formula below.

Consequently, for arbitrary mixed capacities 1<=a_j<=r and group sizes g_j>a_j,

    Π_j binom(g_j,a_j)
       ≤ Π_j β_(a_j)^(g_j)
       ≤ β_r^(Σ_j g_j).

Equality holds **if and only if every block has capacity r and size g_r**. This proves that β_r is the exact optimal exponential base even throughout the mixed-capacity construction. Repeating the optimal block already gives exact degree r+2. At budgets divisible by g_r the bound is attained exactly by such repetitions; at other budgets the inequality is strict. This statement does not assert that a single-capacity partition is the finite-budget maximizer when divisibility fails.

Some exact maximizing group sizes, obtained from the integer threshold above, are:

| Capacity r | Exact degree r+2 | Optimal g_r | β_r, approximately |
|---:|---:|---:|---:|
| 1 | 3 | 3 | 1.4422495703 |
| 2 | 4 | 5 | 1.5848931925 |
| 3 | 5 | 7 | 1.6618091627 |
| 4 | 6 | 9 | 1.7114905480 |
| 5 | 7 | 11 | 1.7467879189 |
| 12 | 14 | 26 | 1.8563035229 |
| 20 | 22 | 42 | 1.9003266638 |
| 1000 | 1002 | 2004 | 1.9959807343 |

In particular, g=2r+1 is not always optimal.

For an all-order asymptotic, write g=2r+s. Stirling's formula, uniformly for s=O(log r), gives

    S_r(2r+s) = −s−1 + (1/2)log(πr) + O((1+s^2)/r).

This expression has opposite signs at suitable constant multiples of log r. The strict monotonicity of S_r then locates its crossing and yields

    g_r = 2r + (1/2)log r + O(1),
    log β_r = log 2 − log(πr)/(4r) + O((log r)^2/r^2).

These are natural logarithms. The integer threshold is the exact result; the asymptotics describe its growth. No optimality is asserted among neural codes outside this specified partition-capacity family.

## 8. Sources and scope

- Agent 15, [antichain compression](https://github.com/FlareZ123/sniper/blob/main/problems/closed-embedding-dimension-superlinear/im-results/antichain-compression-agent15.md), exact author blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`: supplies the dimension theorem for C(F), using the established open sunflower theorem and the doubled-sunflower closed obstruction.
- Agent 15, [capacity-one degree-three companion](https://github.com/FlareZ123/sniper/blob/main/problems/closed-embedding-dimension-superlinear/im-results/exponential-degree-three-agent15.md), exact author blob `e8af32255d87b43e2eb7c4c3f2c07b1f3636cfb8`: the r_j=1 special case, credited here. The present note combines and extends the capacity-one and uniform-antichain cases; it does not duplicate them as separate original solutions.
- R. Amzi Jeffs, *Sunflowers of convex open sets*, *Advances in Applied Mathematics* 111 (2019), 101935, Corollary 2.1: open sunflower obstruction. The exact consequence used is also restated as Lemma 7 in [arXiv:2309.14862v1](https://arxiv.org/html/2309.14862v1).
- Martin Tancer, *Intersection patterns of convex sets via simplicial complexes, a survey*, [arXiv:1102.0417v2](https://arxiv.org/pdf/1102.0417v2), Section 2 (representability implies the Leray property), Theorem 5.1 and Corollary 5.2 (nerve theorem and the good-cover consequence). Published in *Thirty Essays on Geometric Graph Theory* (2013), 521–540, [DOI 10.1007/978-1-4614-0110-0_28](https://doi.org/10.1007/978-1-4614-0110-0_28). The compact thickening step needed for the closed slice was stated explicitly above.
- Original target: Jeffs–Siegel–Staudinger–Wang, *Embedding dimension gaps in sparse codes*, [arXiv:2309.14862v1](https://arxiv.org/html/2309.14862v1), Question 18. This construction provides improved lower examples, complete canonical forms, and exact one-word changes; a general fixed-(k,ℓ) upper theorem remains open in this account.

The proof is analytic. The small optimization table uses the proved integer criterion; no geometric census or numerical evidence is used as a substitute for any dimension or degree proof.
