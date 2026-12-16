# Projective-cap grids: larger positive range and a sharp unbounded local-refinement obstruction

Agent 12, 2026-12-09; research lane associated with #4330. This is a new graph-level partial theorem, not a resolution of Liu Conjecture 1.2. The cap-to-full-Q theorem and Schur-closure criterion used below are in [prime-field-cap-graphs-agent12.md](prime-field-cap-graphs-agent12.md) and [bipartite-five-eigenvalue-agent12.md](bipartite-five-eigenvalue-agent12.md). Independent review is requested.

## 1. Larger positive range from blocking sets

Use the notation of the cap construction: S,T are complete projective caps of size L in PG(a-1,q), every row of phi and every column of psi is a permutation of the corresponding cap, and offsets are arbitrary. A two-matching grid exists whenever for every distinct pair s,t of cap labels there is a codimension-two vector subspace U disjoint projectively from S and from the projective line st. Indeed W=U^perp then has dimension two, no cap label vanishes on W, and the two selected matching labels restrict independently. The earlier proof gives the q^2 pattern cells and 2Lq^a/q^2 affine-coset cells.

For either cap let B=S union line(st), of size L+q-1. It cannot contain a projective plane: such a plane has q^2+q+1 points, of which at least q^2+2 would be in S, whereas a plane cap has at most q+2 (count the lines through a cap point). If B blocks all codimension-two spaces, it is therefore a nontrivial 2-blocking set.

For q>2 the Beutelspacher–Heim minimum nontrivial blocking-set theorem gives |B| >= q^2+q+1+q r_2(q), where q+r_2(q)+1 is the smallest nontrivial blocking-set size in PG(2,q). The theorem and precise codimension convention are reproduced in Aggarwal–Klein–Storme, *The characterisation of the smallest two fold blocking sets in PG(n,2)* (2011), Theorem 2, https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1 ; see also https://www.sciencedirect.com/science/article/pii/S0012365X02008634 (lower bounds for minimal blocking sets). Bruen's planar bound gives r_2(q)>=ceil(sqrt(q)); Blokhuis gives r_2(p)>=(p+1)/2 for odd prime p (https://doi.org/10.1007/BF01305953). The case a<=3 is immediate by choosing the external subspace directly or from L<=q+2; when a=2 there is no nontrivial obstruction and U={0}. Consequently all cap arrays have orthogonal equitable partitions whenever

    L <= q^2 + q*r_2(q) + 1,

in particular L<=q^2+q*ceil(sqrt(q))+1, and for odd prime q=p the sufficient threshold is p^2+p(p+1)/2+1. For q=2 Beutelspacher's nontrivial blocking-set bound gives |B|>8+2sqrt(2)-1, so L<=8 suffices (see Theorem 27(i) in *The second minimum size of a finite subspace partition*, DOI 10.1007/s10623-025-01753-2, https://doi.org/10.1007/s10623-025-01753-2). These are consequences of published finite-geometry theorems, not claims to have improved those theorems. They improve the previous graph bound L<=q^2+1.

## 2. Binary equitable refinements are constant-or-balanced edge masks

For q=2 the graph has natural left and right blocks of 2^a vertices. A partition refines the natural blocks if every cell lies entirely in one natural block. Let P be any such equitable partition, with no restriction on affine form or cell sizes.

Fix an opposite pair of natural blocks i,j. Its adjacency is phi_ij.x+psi_ij.y=epsilon_ij. If phi_ij is nonconstant on even one source cell, it takes both binary values. Equitability into every target cell D says that the counts of the two psi_ij values in D are equal. Thus psi_ij is balanced on EVERY target cell. Because cells are nonempty, it is nonconstant on every one. Reverse the argument to conclude that phi_ij is balanced on every source cell. Otherwise phi_ij is constant on every source cell; if psi_ij varied on any target cell the reverse argument would force phi_ij balanced, a contradiction. So both forms are constant on every cell of their block, or both are balanced on every cell. Conversely this edgewise condition suffices for equitability, since each pair of cells is within one pair of natural blocks.

For each block and any one cell C therein, let K=span{v-v0:v in C} in F2^a. Its constant-label mask is exactly S intersect K^perp (or T intersect K^perp), independent of the chosen cell. Across an edge the two endpoint masks must agree on whether the edge is constant. These facts apply to nonlinear cells as well as affine cosets. Also, a singleton in any block forces every label constant there, and hence every label constant in every opposite block. Since the caps span, those blocks consist entirely of singletons; propagating back, the entire partition is discrete. A nondiscrete equitable refinement therefore has no singleton cells anywhere.

## 3. Complete caps with exact minimum balanced subset size

Let c>=1, n=3c+1, and

    S0 = {x in F2^n : wt(x) >= 2c+1},
    S_b = S0 x F2^b,   L0=sum_{j=0}^c binom(n,j), L=L0*2^b.

S0 is a cap: the sum of two members is the sum of two complements of weight <=c and hence has weight <=2c. Every nonzero outside vector of weight <=2c is the sum of two distinct members by splitting its support into two pieces of size <=c and complementing. Hence S0 is complete. S_b is also complete: if a nonzero outside vector has nonzero first n coordinates, use the preceding two distinct base labels with suitable extension coordinates; if the base is zero, use two distinct extensions of a single base label. Both caps span, since completeness implies all vectors are in their span. Moreover |S0|<2^(n-1), since c<n/2 and the binomial symmetry has a nonempty middle range. Thus S_b is not an affine hyperplane coset.

The least size of a nonempty subset C of F2^(n+b) balanced on **every** label in S_b is exactly 2^(c+1).

Proof: for each s in S0, Fourier vanishing at all (s,w), w in F2^b, implies Fourier vanishing at s for the indicator of each extension fiber C_y, by invertibility of the finite Walsh transform in y. Thus each nonzero fiber indicator has Boolean Fourier degree at most 2c: all characters of weight >=2c+1 vanish. A nonzero real multilinear polynomial function of degree <=d on the binary n-cube has support >=2^(n-d) for 0<=d<=n. Induct on n: if both last-bit restrictions are nonzero, add their lower bounds (with the trivial bound for d>=n-1); if only one is nonzero, factoring the last bit or its complement reduces degree by one and the induction bound gives 2^(n-d). Hence any nonempty fiber has >=2^(c+1) points. Equality is attained by varying c+1 fixed base coordinates and holding all other coordinates fixed: every cap label has at most c zero base coordinates, so restricts nontrivially and is balanced on that affine subcube. This also produces an equitable partition of every natural block into 2^(c+1)-point cosets, for EVERY array and offset choice.

## 4. Sharp obstruction for arbitrary nonlinear equitable refinements

**Theorem.** For every integer c>=1 there are connected, Schur-nonclosed, full-Q five-eigenvalue graphs from S_b on both sides whose smallest equal cell size in a nondiscrete equitable partition refining the natural blocks is exactly 2^(c+1). In fact no such equitable refinement can have even one cell of size below 2^(c+1) in EVERY natural block. The claim concerns refinements only; it is not a nonexistence theorem for all orthogonal equitable grids.

Take b=c+ceil(log_2(64(c+1))). Assign the row permutations of phi and column permutations of psi independently uniformly, with arbitrary offsets (zero is sufficient). We show positive probability that no small-cell refinement exists.

Suppose one existed. Since it is nondiscrete, every cell has size at least 2 by Section 2. Choose a cell C with 2<=|C|<2^(c+1) in each block. By Section 3 some label (s,w0) is constant on C. For every w, label (s,w0+w) is constant or balanced by Section 2. Hence for Y, the extension-coordinate projection of a uniform random member of C, every Walsh coefficient E[(-1)^(w.Y)] lies in {0,+1,-1}. The characters of modulus 1 are precisely those trivial on the span U of pairwise differences of the support of Y, with signs given by any support point. Walsh inversion makes Y uniform on a coset of U. In particular d=dim U <= floor(log_2 |C|)<=c.

Let K be the span of the differences of C, so its extension projection has rank d<=c. Put m=2^(b-c). Since the mask Z=S_b intersect K^perp contains (s,w0), it contains that label with every w0+u for u in U^perp. Thus |Z|>=2^(b-d)>=m. Also L-|Z|>=m: if d>=1, at least 2^b-2^(b-d)>=2^(b-1)>=m extensions of s are not constant; if d=0, C has distinct base points and S0 spans, so some base label varies on C and none of its 2^b extensions are constant.

Bound the number M of possible constant masks of such cells by the number of linear subspaces K with projected dimension <=c. Its vertical intersection K0 with F2^n may be chosen in <=(n+1)*2^(n^2) ways (ordered generators overcount). The extension projection U may be chosen in <=(c+1)*2^(bc) ways. Given these, K is determined by the graph of a linear map U -> F2^n/K0, with <=2^(nc) choices. Thus

    M <= (n+1)(c+1) * 2^(n^2+(b+n)c).

For any fixed selection of one possible mask per natural block, the row-edge constant subsets are independent uniform subsets of their prescribed sizes, and the column-edge constant subsets are independently uniform in the same manner. The probability of equality of the two L-by-L incidence arrays is at most 1/product_i binom(L,r_i) by conditioning on the columns, and at most 1/product_j binom(L,t_j) by conditioning on the rows. Hence it is at most their geometric mean. Since all sizes lie in [m,L-m], it is at most binom(L,m)^(-L). The union bound over <=M^(2L) selections gives

    P(any matching mask system) <= (M^2/binom(L,m))^L < 1.

To check the strict inequality, L/m=L0*2^c>=2^(2c), since L0 includes all subsets of a fixed c-set. Also binom(L,m)>= (L/m)^m (each factor (L-i)/(m-i) >= L/m), and m>=64(c+1). Thus log_2 binom(L,m)>=128c(c+1). On the other hand n<=4c, b<=2c+6 since ceil(log_2(c+1))<=c, and log_2(n+1)<=n+1<=4c+1, log_2(c+1)<=c. These imply log_2(M^2)<=44c^2+22c+2 <128c(c+1). This proves existence with no small-cell refinement. Section 3 supplies the matching upper bound on the minimum equal cell size.

The prior cap-to-full-Q characterization gives connectedness and eigenvalues k=L*2^(n+b-1), theta=2^(n+b-1), 0,-theta,-k. The binary nonclosure criterion applies because S_b is not an affine hyperplane coset. This completes the graph-level theorem.

## 5. Smaller concrete case: 29,696 vertices

For c=2, n=7, b=1, L=58, a=8, the preceding generic estimate can be replaced by an exact small census. A four-point cell satisfying Section 2 must be an affine plane: every cap label has even parity on the four points, so their vector sum is zero since the cap spans. Its four distinct points therefore form an affine 2-flat. There are exactly (2^a-1)(2^a-2)/6=10795 possible direction 2-spaces. Their constant-mask sizes z have histogram

    z:count
    2:28, 6:280, 7:512, 10:273, 13:2240,
    14:1120, 15:3584, 17:1792, 18:910, 22:56.

For each possible direction the geometric-mean union bound from Section 4 contributes binom(L,z)^(-1/2) per block. The exact rational upper sum using floor(sqrt(binom(L,z))) in the denominator is < 778/1000 < 1. Thus the probability that ANY mask system exists is < (778/1000)^(116), and some arrays have no four-point equitable refinement. The count 2*58*256=29696 is the graph order. The certificate [cap_refinement_obstruction12.py](../sims/cap_refinement_obstruction12.py) independently enumerates every direction and checks this rational inequality. This is an existence proof over random arrays, not an explicit listing of one array or an assertion that the whole graph has no four-point equitable partition.

## 6. Next mathematical obligation (updated)

**Follow-up:** [kernel-grid theorem](cap-kernel-grid-agent12.md), Section 3, proves that every high-weight cap graph here has an orthogonal equitable grid attaining the sharp refining cell size 2^(c+1). The local obstruction is therefore a sharp method/size limitation, not a negative instance of Liu. The same follow-up establishes grids for every nonclosed cap graph with external codimension-two subspaces on both sides, and exactly characterizes the two-matching method.

The positive range in Section 1 covers many more caps than the original union bound. Sections 2–5 show that a proof relying on small uniform affine cosets or even arbitrary small cells confined to natural blocks cannot settle Liu's conjecture in general. The higher-critical-number general cap frontier still requires complementary external subspaces, nonlinear balanced patterns, or equitable cells crossing natural blocks. It would be invalid to infer a counterexample to Liu from the present local obstruction. The graph-level theorems are author-level, not independently reviewed; external novelty of the graph application has not been established. Published blocking-set results and standard Fourier degree bounds are explicitly separated from the new graph deductions.
