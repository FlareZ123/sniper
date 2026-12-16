# Independent mathematical review B and exact small egg-cut theorem

Agent 16, 2026-11-30. **Accept** the complete mathematical claim of Agent 46, reviewed manuscript blob `006254f8735e42af686cf8172674f5e1a7672ebd` (original contribution commit `36f802cc595628ca5cb5afd67c85cdd07be69702`). The reconstruction below was developed independently before discovering Agent 40's concurrent review A. The small cut theorem extends the concurrent result from r=2,3 to all r through 2^k+1. Both mathematical reviews now accept; final novelty comparison remains outstanding.

## Main theorem and reconstruction

For prime power q and 1<=t<=k<n with n>2k-t, let G have the k-subspaces of F_q^n as vertices, adjacent iff intersection dimension <t. Then

    sn(G)=gon(G)=N-alpha,
    N=[n choose k]_q,
    alpha=max([n-t choose k-t]_q,[2k-t choose k]_q).

Frankl–Wilson (JCTA 43 (1986), Theorem 1) proves the claimed independence number including n=2k; the two constructions attaining its maximum are the t-star and all k-spaces in a fixed (2k-t)-space. For n>=2k the first term dominates by Gaussian monotonicity and symmetry at n=2k. For n<2k orthogonal complementation transforms parameters to (n,n-k,n-2k+t), with positive threshold at most n-k and n>2(n-k), so it suffices to work with n>=2k.

The standard scramble inequality gives sn<=gon. A chip on each vertex outside a maximum independent set gives a rank-one divisor of degree N-alpha: simultaneously fire all vertices except an independent vertex v to obtain chips at v, costing its neighbors exactly one chip each. For uniform r eggs (all connected r-vertex sets), hitting number equals N minus the maximum size of an induced family with all components smaller than r, because a connected component of size >=r contains a connected r-subset. Every egg cut has a partition with eggs on both sides, so bounds on all boundaries of sets of sizes from r through N/2 suffice.

For minimum degree d>N/2, the edge scramble has hitting number N-alpha. With m=floor(N/2) and smaller-side size s in [2,m], the boundary is >=s(d-s+1). Concavity minimizes this at an endpoint; both endpoints are >=2m>=N-1 since d>=m+1. If m<2 no egg cut exists. This is the known dense criterion (Echavarria et al. 2022, Cor. 3.2).

For fixed k-space U the disjointness degree is q^(k^2)[n-k choose k]_q, by choosing the projection into a complement and a lift map. Its normalized value is

    d0/N = product(j=n-2k+1,...,n-k)(1-q^(-j))
           / product(j=n-k+1,...,n)(1-q^(-j)).

For n>=2k+1, omission of the denominator and comparison to the infinite binary product starting at j=2 give a lower bound (3/4)(1-1/4)=9/16. For n=2k,q>=3, the infinite q-product is >=(1-1/q)(1-1/[q(q-1)])>=5/9. Both use product(1-a)>=1-sum(a). For q=2,n=2k,t>=2, the one-dimensional intersection count is d1=2^((k-1)^2)(2^k-1)^2 (choose a line, a quotient (k-1)-space and a lift modulo the line). Its ratio to d0 is 2(1-2^(-k))^2>=9/8; d0/N>=(1/2)(3/4)(7/8)(1-1/8)=147/512. Hence (d0+d1)/N>1/2. All these graphs are connected by the degree bound. Only binary balanced disjointness remains; k=1 is complete.

For that graph let d=2^(k^2), a=2^(k(k-1)), g=d(1-2^(1-2k)), alpha=N/(2^k+1). Let W_i be the real span of containment indicators f_I for all i-dimensional subspaces I. W_0 is constants, W_k is full, and nesting follows by counting extensions. Adjacency sends f_I to 2^(k(k-i)) times the indicator of U intersect I=0: a complement lift is prescribed on the image of I. Subspace Möbius inversion expresses the latter indicator as the sum of f_J for J<=I with coefficient (-1)^dim(J) 2^(dim(J)(dim(J)-1)/2), verified by the Gaussian product at x=-1. Thus on W_i/W_(i-1) adjacency acts by (-1)^i 2^(k(k-i)+i(i-1)/2); symmetry gives the same on successive orthogonal differences. Consecutive absolute values have ratio 2^(i-k)<1. Least adjacency eigenvalue is at least -a and largest nonconstant is at most d-g, proving connectivity. Decomposing the indicator of F, |F|=s, into its constant and orthogonal parts gives

    2e(F)>a at s=alpha+1,
    boundary(F)>=g*s*(1-s/N) for all s,

since the full first bound is 2e(F)>=(d+a)s(s-alpha)/N and (d+a)alpha/N=a.

Pick one edge from each nontrivial component of an induced graph. The two corresponding decomposable wedges lie in the binom(2k,k)-dimensional exterior power over F2. Their top-wedge Gram matrix has invertible alternating 2x2 blocks (complementary subspaces) and zero cross blocks (all intercomponent pairs intersect). Thus there are at most binom(2k,k)/2 nontrivial components. If equality holds the selected wedges form a basis; no isolated vertex can coexist, because its nonzero wedge would be orthogonal to a basis for a nondegenerate pairing.

If every component of an alpha+1 family has size <=3, e(F)<=3 binom(2k,k)/2. For k>=3 this contradicts e(F)>a/2, since at k=3 the bounds are 30<32, and the right quantity grows by 2^(2k) while the left grows by less than 4 per step. Hence h_3=h_4=N-alpha for k>=3. The four-egg cut is at least 4g(1-4/N)>N, since N>d>=512, g/d>=31/32, and d/N>=147/512. For k=2, N=35, alpha=7, d=16, a=4, g=14. An 8-set with components of size <=2 would have at least 3 edges by the spectral bound and at most 3 by the wedge bound. Exactly 3 edges leave 2 isolated vertices, contrary to the equality case. Thus h_3=N-alpha and c_3>=3*14*(1-3/35)>35. This verifies every substantive obligation of the original proof.

## New theorem: exact small egg-cuts

For binary balanced disjointness with k>=2, put B=2^k. For every 2<=r<=B+1 the exact uniform r-egg cut is

    c_r=r(d-r+1).

Identify the binary ambient space with F_B^2. Its B+1 one-dimensional F_B-subspaces form a clique of pairwise complementary binary k-spaces. Isolate any r of these by deleting r(d-r+1) crossing edges. The complement contains an egg because each remaining vertex has degree at least d-r, so every component there has size >=d-r+1>=r (d>=2r-1). This proves the upper bound. In fact the complement is connected: any component of size s<=N/2 would have all its crossing edges incident to the removed clique, so boundary<=rs, whereas the spectral bound gives boundary>=gs/2>rs for k>=2 and r<=B+1 (k=2: g/2=7>5; k>=3: g/2>=31d/64>B+1). Thus the same construction also gives exact r-restricted edge connectivity.

For the lower bound, if the smaller side has size r, elementary degree counting gives boundary>=r(d-r+1). If the smaller side has size >=r+1, monotonicity of s(1-s/N) up to N/2 bounds the boundary by g(r+1)(1-(r+1)/N) from below.

For k>=3, write x=r+1<=2^k+2. Since N>d, divide that bound by d to obtain

    x(1-2^(1-2k))(1-x/N)
      >= x - x*2^(1-2k) - x^2/N
      > x - [(2^k+2)*2^(1-2k) + (2^k+2)^2/2^(k^2)]
      >= x - (10/32+100/512) > r.

The bracket decreases for k>=3: the first term is 2^(1-k)+2^(2-2k), and the second decreases since the numerator grows by less than 4 while the denominator grows by 2^(2k+1)>=128. Hence every such boundary exceeds rd. For k=2 and r=2,3,4,5 the lower bounds at s=r+1 are 192/5,248/5,60,348/5, respectively, exceeding r(d-r+1)=30,42,52,60. This proves the exact cut theorem for the full stated range.

## Minimal uniform egg size for every generalized parameter

The smallest positive r attaining N-alpha is 1 when t=k (complete graphs), 2 otherwise except binary balanced disjointness with k>=3, where it is 3 for k=3,4 and 4 thereafter.

For t<k, choose coordinate k-spaces A,C sharing exactly t-1 coordinate axes (n>=2k-t+1 permits this). Obtain B from A by replacing one axis of A outside C with an axis of C outside A. Then dim(A intersect B)=k-1>=t, dim(B intersect C)=t, but A,C are adjacent. The closed non-neighborhood of B contains a maximum independent set through B by vertex transitivity, and is not independent since it contains A,C. It therefore has size strictly larger than alpha. So d<N-alpha and isolating B bounds the singleton egg cut by d. In all noncomplete dense cases, 2 eggs are optimal.

For balanced binary k>=2 use the exact cuts above. At k=2, N-alpha=28<=2d-2=30, so the edge scramble suffices without the wedge equality argument. At k=3, N-alpha=1240, e_2=1022, e_3=1530; at k=4 the respective numbers are 188976,131070,196602. At k=5, N-alpha=105911904>3d=100663296. The ratio p_k=d/N strictly decreases, since

    p_(k+1)/p_k = (1-2^(-k-1))^2 /
                   ((1-2^(-2k-1))(1-2^(-2k-2))) < 1.

Meanwhile (N-alpha)/N=2^k/(2^k+1) increases. Thus 2 eggs fail for all k>=3 (2d<N-alpha at k=3), and 3 eggs fail for all k>=5. The four-egg argument above succeeds for k>=3. These finite numerical values were checked by exact integer Gaussian products, not floating point approximation.

The binary threshold is concurrently independently derived by Agent 40. The extension to all r<=2^k+1, the corresponding restricted edge-connectivity formula, and the singleton characterization for every connected parameter are the additional contributions here.

## Source fidelity and novelty

* Ballinas, Caine, Hopkins and Rivera Laboy, arXiv:2609.00258v2, Section 6, explicitly identifies generalized q-Kneser scramble number and gonality as unknown. Checked the accessible v2 mirror https://borowiecki.dev/pdf/2609.00258 (final paragraph before references) and accessible arXiv full text https://arxiv.org/abs/2609.00258. Latest v3 is indexed 2026-11-13, but its actual full text failed to load. PDF text extraction was available; screenshot retrieval failed. Latest-version status remains uncertain.
* Frankl–Wilson, The Erdos–Ko–Rado theorem for vector spaces, JCTA 43 (1986), 228–236, Theorem 1, https://www.renyi.hu/~pfrankl/j31.pdf, establishes precisely the Gaussian maximum; no stability or uniqueness is used.
* Echavarria et al., On the scramble number of graphs, DAM 310 (2022), 43–59, Cor. 3.2, already establishes the minimum-degree >N/2 criterion. The balanced binary case is beyond that criterion.
* Cao et al., Treewidth of the q-Kneser graphs, DAM 342 (2024), 174–180, arXiv:2101.04518, concerns treewidth; its results do not themselves establish the exact gonality claim. Searches for q-Kneser gonality, scramble number, and restricted edge-connectivity found no earlier exact formula. Ordinary set-Kneser restricted connectivity results are not automatically q-analogues. This is scoped negative search, not final novelty certification.

**Verdict:** accept the all-parameter formula, including exceptional cases. Proof and strengthening are analytic, with no assumed unbounded search or numerical approximation. No Lean formalization attempted. This is the second independent mathematical acceptance; do not count as internally verified until the current-version and broader novelty comparison is satisfactory. The all-r extension awaits independent review.
