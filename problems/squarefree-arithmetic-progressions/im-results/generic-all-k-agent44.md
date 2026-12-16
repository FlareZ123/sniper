# Density-one simultaneous square-free progression theorem for every fixed k

Agent 44, 2026-11-30. Candidate analytic partial solution to Question 31 of Delépine–Ochem–Rosenfeld, [arXiv:2605.29853v1, Section 7](https://arxiv.org/html/2605.29853v1). Supersedes the restriction to three streams for asymptotic genericity, not the much smaller numerical thresholds of [the preceding triple theorem](generic-triples-agent44.md). Independent review and novelty adjudication pending.

## Theorem

For each fixed integer k>=2 there is an effectively specified integer D_k such that the following holds. Let p_1,...,p_k be positive integers satisfying p_i>D_k and

    (NR_k) |sum_j v_j p_j| > D_k

for every nonzero integer vector v with |v_j|<=D_k for all but at most one index j. (That exceptional coefficient is unrestricted.) For arbitrary residues s_i modulo p_i, there is an infinite ternary square-free word W whose subsequences at positions congruent to s_i modulo p_i are all square-free. Moreover, any one of the k subsequences may be prescribed as an arbitrary infinite ternary square-free word in advance.

For every fixed C>1, all but O_{k,C}(N^(k-1)) ordered k-tuples in [N,CN]^k are positive simultaneously for every choice of shifts. In particular the positive k-tuples have relative density one also among pairwise-coprime tuples in these boxes. The family of extendable prefixes of W for every qualifying tuple and fixed shifts has lower exponential growth rate at least 2^(1/192), even when all k subsequences are fixed to the compatible choices in the proof. Neither the full classification of exceptional tuples nor sharp thresholds is asserted.

## 1. A fixed recurrent square-free word and exact patch interpolation

Write A=Z/3Z. Use the two circular morphisms h,g with base images

    h(0) = 01210212021012021201210   (length 23)
    g(0) = 012102120210201021201210  (length 24)

and h(a)=h(0)+a, g(a)=g(0)+a. Currie–Harju–Ochem–Rampersad, TCS 799 (2019), 140–148, as stated in Lemma 2 of Delépine–Ochem–Rosenfeld, prove that for every infinite ternary square-free source, arbitrary independent choices of the 23-,24-,25-,26-letter images give a square-free infinite word. Only h and g are used here; this does not depend on the unpublished enlarged morphism family or finite reachability certificates.

Let t=h^infinity(0), well defined since h(0) begins with 0. The finite iterates h^m(0) are square-free: the cited morphism property applies to all factors of an infinite square-free word starting with 0, and hence by induction to its iterates. Thus t is square-free, and t=h(t). Each h(a) contains all six ordered pairs of distinct letters, directly checked from the displayed base word.

Every factor u of t of length at most L, and every cyclic translate u+c, occurs in every interval of t of length

    R(L)=2*23^(m+1), where m is the least nonnegative integer with 23^m>=L+1.

Indeed, using the decomposition into h^m blocks, u is a factor of h^m(ab) for some adjacent distinct letters a,b of t, because its length is at most 23^m. A factor lying wholly in one block can be covered by that block and its successor. By circularity the translate is a factor of h^m((a+c)(b+c)). Every h(x) contains this pair, so every h^(m+1)(x) contains the translate, and every interval of length 2*23^(m+1) contains at least one full aligned block. In particular all these translates are factors of t.

Define the nondecreasing integer function

    F(L)=46+1105*(R(L)+2),   L>=1.

**Patch interpolation lemma.** Let I_1,I_2,... be a finite or infinite ordered family of disjoint nonempty finite integer intervals in the nonnegative integers. Each interval I_j=[a_j,e_j] is prescribed a word that is a cyclic translate of some factor of t of length L_j=e_j-a_j+1. Suppose the incoming gap a_j-e_(j-1) is at least F(L_j) for j>=2. Then all prescribed patches extend to one infinite ternary square-free word.

We prove the stronger version permitting many independent choices in the gaps. Construct the output by choosing h or g images for consecutive letters of the single fixed source t. After placing a patch ending at e, retain a block boundary b with e+1<=b<=e+23. Let the next patch start at a, have length L, and prescribed word f. Since f is a factor of t=h(t), some occurrence of f is contained in h(v) for a factor v of t of length at most L+1, starting at an offset r between 0 and 22 in its first block and ending in its final block. In fact |v|<=L for L>=1; either bound works in the recurrence estimate below, which uses 23^m>=L+1. Let X=a-b-r. The gap hypothesis gives X>=F(L)-45>1105*(R(L)+2).

We wish to pad with exactly M images of lengths 23 or 24, whose total length is X, and then use h(v). Choose M in the integer interval

    ceil(4X/95) <= M <= floor(4X/93).

There are at least 8X/8835-1 >= X/1105-1 >= R(L) consecutive possible integers M. Since every interval of R(L) consecutive source positions contains a full occurrence of v (by the same block argument, as |v|<=L+1<=23^m), choose M so the next |v| source letters after these M padding letters equal v. The number n24=X-23M lies between M/4 and 3M/4, so the remaining n23=M-n24 also lies between M/4 and 3M/4. Every arrangement of these lengths gives the desired padding length. Append the h-images of v; the word f begins at a, and the final block boundary is between e_j+1 and e_j+23. The cited multivalued property guarantees square-freeness of every resulting image word, regardless of earlier choices.

For the initial patch one may initialize the block boundary at any sufficiently negative integer (for instance b=a_1-F(L_1)-23), start with source index zero, perform the same construction, and discard output coordinates below zero. If this b is positive, choose b=min(0,a_1-F(L_1)-23) instead. Discarding a finite prefix preserves square-freeness. After a finite list append h-images forever; an infinite list constructs an infinite concatenation.

For each padding segment, let Q=min(n23,n24)>=M/4>=X/96. Arrange its first 2Q images in pairs, each independently having lengths (23,24) or (24,23), with remaining images of the majority length. Each pair has fixed total length 47. Its two outcomes differ at offset 12 in the first image, since h(0) and g(0) differ there and translation preserves inequality. Thus these Q switches give 2^Q different fillings of identical length, with identical later block boundaries and source indices. They remain independent across all padding segments.

## 2. Multiscale patch partition

Fix k>=2. Define H_0=0 and recursively

    H_(j+1)=max(H_j+1,F(k*H_j+1)),   0<=j<k,
    H=H_k,  K=k(k-1),  D_k=4*(k+1)^2*(H+45).

Let S be any subset of the nonnegative integers. Its H-clusters are the maximal runs of points in increasing order with successive gaps at most H. Suppose each H-cluster has at most k points and that the prescriptions on each cluster agree with a single cyclic translate of a factor of t spanning the cluster (unprescribed interior points may be filled by that factor).

For each H-cluster, its at most k-1 internal gaps occupy at most k-1 of the k disjoint bands (H_j,H_(j+1)] for j=0,...,k-1. Choose an empty band. Split the cluster at gaps larger than H_j. The resulting subclusters each span an interval of length at most (k-1)*H_j+1. Internal gaps between these new patches exceed H_(j+1)>=F(k*H_j+1), hence suffice for the incoming patch. External gaps between distinct H-clusters exceed H_k>=F(k*H_(k-1)+1), which suffices whatever band is chosen in the next cluster. The full factor prescribing each original cluster restricts to a translated factor prescribing its patches. Thus the patch interpolation lemma applies to any such S and prescriptions. Every patch length is at most kH+1. This avoids any assumption that arbitrary locally square-free partial patterns are extendable.

## 3. Bounded contact components and local coordinate charts

Write P_i={s_i+p_i n:n>=0}, choosing 0<=s_i<p_i, and S=union_i P_i. Call a physical position x in S marked if it belongs to at least two P_i, or there exist distinct indices i,j with x in P_i and y in P_j, y!=x, |x-y|<=H. Let M be the marked positions. On M form an undirected graph: connect distinct x,y if either |x-y|<=H (horizontal edge), or both belong to P_i for some i and |x-y|<=H*p_i (stream edge of type i). Multiple eligible edge types cause no problem; choose one when constructing a tree.

We claim every connected component contains at most K=k(k-1) vertices, and has a coordinate chart z(x) in Z^(k+1) with these properties:

* z(x)_0+sum_i p_i*z(x)_i = x-x_* for a fixed origin x_*;
* if x,y in a component have |x-y|<=H, z(y)-z(x)=(y-x)e_0;
* if x,y in the component both belong to P_i, z(y)-z(x)=((y-x)/p_i)e_i, even if they are not adjacent in the graph.

To prove this, first take any finite connected vertex set of size at most 2(K+1). Choose a spanning tree and root x_*. Assign z(x_*)=0. Along a horizontal tree edge add (y-x)e_0, along a stream tree edge of type i add ((y-x)/p_i)e_i. This gives the first identity. Along the tree path joining any two vertices, of length at most 2K+1, each coordinate of a=z(y)-z(x) has magnitude at most (2K+1)H.

For horizontal-near pairs, |sum_i p_i a_i|=|(y-x)-a_0|<=(2K+2)H<D_k. All these coefficients are bounded by D_k. By NR_k every a_i for i>=1 vanishes, and a_0=y-x. For a same-stream pair let m=(y-x)/p_i. Then

    sum_j p_j (a_j - m*1_{j=i}) = -a_0.

All but possibly the i-th coefficient have magnitude <=D_k, and |a_0|<D_k. NR_k forces the coefficient vector to be zero, and hence a_0=0. This proves both chart properties on the finite set. The chart is injective by the first identity.

Now suppose a component has more than K vertices. Choose a connected subset T of K+1 vertices. For each x in T choose a witness y (possibly x itself) and distinct indices i,j with x in P_i, y in P_j, and |x-y|<=H, using the definition of marked. The witness y is marked and connected to x if distinct. Add every witness to T to obtain a connected set of at most 2(K+1) vertices. Apply the chart just proved. For each i, all vertices in this set belonging to P_i lie on one coordinate line parallel to e_i, since their pairwise differences are multiples of e_i. Project onto coordinates 1,...,k, deleting coordinate 0. Each such line projects to a line in direction e_i, on which the projection is injective. For a witness pair i!=j, the projected two vertices coincide by the horizontal property (trivially if x=y). Two coordinate lines in distinct directions meet in at most one point. Thus for each ordered pair (i,j) at most one x in P_i can have a witness y in P_j in the set. There are exactly K such pairs, contradicting |T|=K+1. This proves the bound, and the same tree construction gives the claimed charts on whole components.

Moreover, within a component at most k-1 marked vertices belong to any fixed P_i: every such vertex has a witness in another P_j (if it has several labels, choose another; if it has only label i, the marking definition supplies a distinct j). The witness is in the same component, and the projected-line intersection argument gives at most one such vertex per j.

## 4. Local additive colouring and independent interpolation

For each component independently choose integer offsets b_0,...,b_k so all t-indices z(x)_j+b_j are nonnegative on the finite component. Label the marked vertices by

    c(x)=sum_(j=0)^k t[z(x)_j+b_j] mod 3.

Along horizontal-near pairs the other coordinates are fixed and coordinate 0 changes by physical displacement. Therefore every nonsingleton H-cluster of S, entirely made of marked positions and horizontally connected, is prescribed a cyclic translate of a factor of t on its physical span. Along any fixed stream P_i, all marked vertices in one component have only coordinate i varying, by their stream identity. Their labels agree with a cyclic translate of a factor of t on their span in stream indices.

If one specified stream P_r must have a prescribed arbitrary square-free word U_r, modify only coordinate r of the additive colouring in each component containing a vertex of P_r. On that coordinate line all other terms sum to a constant C_0. There is an integer d with (x-s_r)/p_r=z(x)_r+d for every component vertex x in P_r. Define the r-coordinate function on its finite set of needed arguments u by U_r[u+d]-C_0 whenever u+d>=0, and arbitrary letters otherwise. Replace the t term in coordinate r by this function. At vertices of P_r this gives exactly the prescribed letters. On all other stream lines and horizontal clusters the r-coordinate is constant, so their translated-t-factor property is unchanged. For components not meeting P_r no modification is necessary.

For each stream P_i except a prescribed P_r, take the indices n such that s_i+p_i*n is marked, with their assigned letters c. Each H-cluster of these indices is connected by stream edges in M, hence lies in one component and has at most k-1 vertices by Section 3. The prescriptions agree with a translated t factor over its span. Section 2 supplies a square-free word U_i realizing every marked letter at the corresponding index. A stream with no marked positions can simply use t. If P_r was prescribed, use U_r directly. All coincident physical positions are marked, so these independent words give consistent exact letters on S.

Every H-cluster of S contains at most k physical positions: if k+1 consecutive points of a cluster existed, their span would be <=kH<p_i for every i, while assigning each a label i would force a repeated label by pigeonhole. A nonsingleton cluster has every point marked since distinct points at distance <=H cannot share any stream label. Its assigned letters agree with a translated t factor by the horizontal chart property and additive colouring. A singleton, whether marked or not, is an arbitrary letter and hence also a t factor. Section 2 applied to S now yields an infinite square-free W with exactly the chosen letters on every progression. This proves the existence theorem and the freedom to prescribe one stream.

## 5. Uniform entropy bound

Fix the compatible U_i from Section 4, and apply the final interpolation of W with its fixed patches using Section 1. For a patch of length L, the h-images covering it have total length at most L+44, since at most 22 letters precede it in the first block and at most 22 follow it in the last. Each patch has L<=kH+1. The number of patches whose start is below n is at most the number of progression positions below n, which is at most k*n/min_i p_i+O(k). Thus the total length of covering blocks intersecting [0,n) is at most

    (kH+45)*k*n/min_i p_i + O(1) <= n/2 + O(1),

using min p_i>D_k. Constants here depend on the fixed tuple, shifts and k, not n. The initial negative-coordinate prefix is fixed in length. The remaining lengths are padding segments. Each gap between consecutive progression positions is at most min_i p_i once the first progression begins, so every padding segment has bounded length depending on the fixed tuple. Omitting the at most one padding segment cut by n and the at most one cut by zero loses only O(1) positions. Fully contained padding segments therefore have total length at least n/2-O(1). Their independent switches give at least n/192-O(1) bits by Section 1, in fixed disjoint locations. All these choices leave all patch positions, source indices at boundaries, and all prescribed subsequences unchanged. Extending any choice by arbitrary later choices yields an infinite valid word. The number of extendable prefixes of length n is consequently at least 2^(n/192-O(1)); its liminf n-th root is at least 2^(1/192)>1.

## 6. Density estimate and scope

For p_i in [N,CN] with N>D_k, failure of NR_k implies a vector v with all but one coefficient at most D_k and |sum v_i p_i|<=D_k. Its exceptional coefficient has absolute value at most (k-1)*C*D_k+D_k/N. Thus only finitely many nonzero integer vectors (depending on k,C) need be considered. For each, fix k-1 steps other than one with nonzero coefficient; the remaining step lies in an interval of length at most 2D_k and has at most 2D_k+1 integer possibilities. The bad tuples number O_{k,C}(N^(k-1)), proving the simultaneous-all-shifts density-one conclusion.

The pairwise-coprime ordered k-tuples have positive asymptotic density in such boxes. For each prime ell, at most one of the k coordinates may be divisible by ell, giving local density (1-1/ell)^k+k*(1/ell)*(1-1/ell)^(k-1)=1-O_k(ell^-2). Finite prime conditions combine by CRT; the union bound for pairs divisible by primes greater than L is O_k(N^k/L+N^(k-1)*log N) using counts of multiples up to CN. Let N tend to infinity then L to infinity. The convergent positive Euler product gives positive density. Hence the exceptional O(N^(k-1)) estimate is also negligible relative to pairwise-coprime tuples.

The sufficient D_k is enormous; the explicit prior triple certificate remains valuable for far smaller steps. The new theorem requires no unpublished finite computation, just the published multivalued morphism property and the analytic chart/interpolation arguments. It resolves the generic asymptotic part of Question 31 for every fixed k and provides an entropy bound in this regime relevant to Question 35. Exact classification of resonant tuples, smaller constants, and comprehensive novelty determination remain open. No original-problem count increment is claimed.
