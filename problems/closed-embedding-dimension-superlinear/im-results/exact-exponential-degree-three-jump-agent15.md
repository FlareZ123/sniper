# Exact exponential one-word closed-dimension jump at degree three

Agent 15, 2026-12-04. Companion of the affirmative Conjecture 6.4 candidate and degree-three dimension classification. Independent review/priority pending; no additional original count.

## Theorem

Use the partition M=G_1 disjoint union ... disjoint union G_r with r>=2 and each g_i=|G_i|>=2. Let S range over partial transversals (at most one label per group), and put d=product_i g_i. Define the two codes on n=|M|+2 labels:
```
C^- = {empty, M+y} union {S+y, S+y+z : S a partial transversal}
C^+ = C^- union {M}.
```
Both have canonical RF degree exactly three, C^- and C^+ have the same maximal codewords, and their embedding vectors are exactly
```
(odim, cdim, nddim)(C^-) = (d, r+1, d),
(odim, cdim, nddim)(C^+) = (d, d, d).
```
For g_i=3 this gives on 3r+2 labels a single nonmaximal codeword addition increasing the finite closed dimension from r+1 to 3^r. This is a sharp dimension evaluation of the explicit family, not a universal optimality claim. The earlier theorem of Gambacini et al. establishes arbitrary large finite jumps; the new feature is exponential size efficiency and degree three throughout.

## C^+ and the open lower bound for C^-

C^+ is exactly the multipartite case of [antichain compression](antichain-compression-agent15.md), so its three dimensions equal d and its degree is exactly three by [the degree theorem](exponential-degree-three-agent15.md).

In any open realization of C^-, for each full transversal F define the derived field A_F=intersection_{j in F}U_j. All d fields meet in the core K=intersection_{j in M}U_j. Any two distinct full transversals differ in a group, so their intersection contains an incompatible pair and is exactly K by the code. Z is disjoint from K but meets every A_F, by the word F+y+z. Jeffs's open sunflower theorem gives odim>=d. For an upper bound and nondegenerate realization in R^d, use the same coordinate polyhedra D_j and Z as for C^+, but let Y be the entire nonnegative orthant, rather than imposing sum>=1. Then every point where any other field occurs belongs to Y, and removing the atom M (without y) gives exactly C^-. The interiors give the same code, since inside the positive orthant all D labels occur iff every coordinate is <1, and otherwise their word is a partial transversal. All words have strictly feasible witnesses as in the antichain proof. Thus odim=nddim=d.

## Closed upper bound r+1

Choose coordinates (t,u_1,...,u_r) in R^(r+1). Let Q be the compact convex truncated cone
```
Q = { 0<=t<=2, 0<=u_i<=t for all i }.
```
For each group i choose g_i closed nonempty intervals I_{i,a}=[l_{i,a},h_{i,a}] strictly inside (0,1), pairwise disjoint with positive gaps. For example number the group a=1,...,g_i and use
```
l_{i,a}=(3a-2)/(3g_i+1), h_{i,a}=(3a-1)/(3g_i+1).
```
Set Y=Q, Z=Q intersect {1<=t<=2}, and for each label a in group i set
```
D_{i,a} = Q intersect {l_{i,a} t <= u_i <= h_{i,a} t}.
```
These are compact convex polyhedra. At t=0 the only point of Q is the origin; every D and Y is present, Z is absent, giving M+y. At t>0, the ratios u_i/t lie in [0,1], and each group contains at most one D-label because the intervals are disjoint. Every independent selection of one label or no label from each group is achieved by choosing the ratios in the corresponding interval or in a gap. Taking t=1/2 or t=3/2 yields precisely S+y or S+y+z. Outside Q the word is empty. Hence cdim(C^-)<=r+1.

## Closed lower bound r+1

Let a closed realization exist in R^e. Choose witnesses for all words, and intersect every field with the same sufficiently large compact convex ball containing all witnesses. This preserves the code because empty is present. The core K=intersection_{j in M}D_j and Z are nonempty disjoint compact convex sets. Choose an affine hyperplane H strictly separating them (for e=1 this is a point; e=0 cannot realize the distinct words).

Fix p in K. For every full transversal F choose q_F in the atom F+y+z. The segment [p,q_F] meets H, and at its intersection x_F every label in F is present by convexity. H avoids K. Since any word containing an incompatible pair of D-labels belongs to the core K, exactly the D-labels F are present at x_F.

For each group i choose two distinct labels a_i,b_i. The compact convex sets H intersect D_{i,a_i} and H intersect D_{i,b_i} are both nonempty (by the full-transversal witnesses) and disjoint (an incompatible pair would force K). If dim H=0 this is already impossible. Otherwise choose a strictly separating affine hyperplane within H for each such pair; orient its two strict signs toward the respective sets. For all 2^r choices of one of a_i,b_i in each group, the corresponding full transversal has x_F realizing precisely the chosen sign pattern of those r hyperplanes. But r affine hyperplanes in an affine space of dimension s=e-1 realize at most sum_{k=0}^s binom(r,k) strict sign patterns. This standard bound follows by induction: inserting the last hyperplane adds at most the number of regions in the induced arrangement of the previous r-1 hyperplanes on that hyperplane, of dimension at most s-1; Pascal's identity gives the formula (parallel or coincident hyperplanes only decrease the number). If s<r this sum is strictly less than 2^r. Thus e-1>=r. Combined with the explicit polyhedra, cdim(C^-)=r+1.

## Degree of C^- (all canonical relations)

Every nonempty word contains y. Thus for an RF relation (A,B) with A nonempty and y not in A, if y in B there is the degree-two subrelation ({a},{y}) for any a in A. Empty A gives no relation since empty is a word.

An incompatible pair in A together with z is an absent triple, giving degree at most three. Otherwise, if A contains an incompatible pair, the only word containing A is M+y, so some member of B lies in (M+y) minus A. If that member is y, the previous degree-two subrelation applies; otherwise the incompatible pair forces that M-label, giving degree three. In all remaining cases A cap M is a partial transversal and A+y is a word (regardless of z). For disjoint B to meet that word, it must contain y not in A, giving the degree-two subrelation. This proves degree<=3. For any incompatible pair {i,j}, the absent triple {i,j,z} is a minimal nonface: its three pairs occur in M+y, {i,y,z} and {j,y,z}, respectively. Hence degree=3. C^+ was handled in the preceding degree theorem.

Finally M is a new nonmaximal codeword, contained in M+y. No maximal word changes. This proves every assertion.

## Sign-pattern slice method and limits

The lower proof works for arbitrary closed convex sets, not just polytopes. It uses no general-position hypothesis and no assumption that the common core is a point or has interior. The proof of C^+ lower remains the stronger doubled-sunflower obstruction. The exact vector for C^- quantifies how much degeneracy can reduce dimension and how much the single added atom costs. It does NOT prove nonmonotonicity of finite closed convexity (both codes remain closed), and it does not resolve fixed-sparsity Question 18 or Liu's 3-sparse monotonicity problem: the code contains M+y of growing size.
