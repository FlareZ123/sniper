# Exterior matching holonomy gives exact rounded maximal connectivity for almost all primes (Agent72)

## Theorem

Fix integers 3<=s<D and write r=D-s. For every sufficiently large prime power j=p^k with p not dividing s(s-1), the exact minimum unbalanced distinguishing order for two finite Abelian groups with first torsion discrepancy j and common order h is

    U_{D,s}(j)=j+2ceil(sj/r),

attained by a simple bipartite graph of vertex connectivity exactly s, all vertices on the larger side of degree s, and all vertices on the smaller side of degrees in [s,D]. The threshold is uniform over these primes and over h. This covers every prime p>s (in particular p>D, where fixed-point p-group methods cannot work), and many smaller primes and caps D<=q, q least p-power >=s. No prescribed high-girth claim.

Stronger graph statement: for every sufficiently large integer j and every prime p not dividing s(s-1), the same exact rounded degree graph exists with its linear chromatic coefficient c(G) of p-adic valuation at most a constant depending only on s,D,p, independent of j. For every prime outside a finite explicitly computable set depending only on s,D, it can be chosen p-unit for all sufficiently large j. The proof uses a signed average over only s! matching holonomies after quotienting redundant isomorphic choices.

This is a new companion to the [fixed-core theorem](fixed-core-rounding-agent72.md) blob 059ab9e016159d8cc0da09b815b913c0c717d56a (all D>q, odd p) and the earlier maximal-connectivity high-girth construction. Together the remaining odd-prime exact maximal-connectivity frontier is contained in p dividing s(s-1), D<=q, outside the prior twin class. In particular all odd discrepancy primes are covered eventually for s=3,5,9,17 (more generally odd prime-power s with s-1 a power of 2); earlier even-order results cover p=2. No new original-problem count.

## 1. Cyclic-window blocks and robust ports

Write j=a r+t, 0<=t<r, and e=ceil(st/r). Then the target smaller part is x=sa+e and larger part y=Da+e+t, with total deficit Delta=r e-st in [0,r).

A regular block is K_{s,D} with left A of size s and s distinguished right port vertices P, labeled 1,...,s on both sides. Remove its identity matching A_i P_i; eventually add one outgoing matching from A to the next block's ports and one incoming matching from the preceding block to P. The remaining r ordinary right vertices have all A as neighbors. The resulting degrees are restored exactly.

For a residual block we first construct a cyclic-window graph C on x_C=s m+e left positions on a circle and y_C=D m+e+t right vertices. At position i place l_i=floor((i+1)y_C/x_C)-floor(i y_C/x_C) right clones, each adjacent to the s consecutive left positions starting at i. Each l_i>=1. Every left degree is a sum of s consecutive l_i, hence floor(s y_C/x_C) or ceil(s y_C/x_C), in [s,D], and every right degree is s. The total deficit is Delta. Choose

    m0=max(2,ceil(s/r)), m in {m0,m0+1}.

Then x_C>=2s, and at least s distinct windows have two or more clones: if y_C/x_C>=2 every window does, otherwise l_i are 1 or 2 and y_C-x_C=r m+t>=s is exactly the number of double windows.

Choose s distinct such windows w_i. In each remove the edge from its first left vertex C_i to one extra clone Y_i, retaining one designated full clone of every window. Take an additional K_{s,D} with distinguished A and P as above and an ordinary right vertex Y0. Remove all s edges A_i Y0 and insert A_i Y_i and C_i Y0. This preserves degrees and simplicity (the two vertex sets were disjoint, C_i and Y_i distinct), and leaves all P adjacent to all A before the outer identity matching deletion. The resulting residual block has left size s(m+1)+e and right size D(m+1)+e+t. Delete the identity matching between A and P just as for a regular block.

Take a-m-1 regular blocks and this one residual block, for total L=a-m>=2 when a>=m0+3. Join them cyclically by arbitrary bijective outgoing matchings A of one block to P of the next. The result is simple and bipartite, with the exact target sizes x,y and degrees in the theorem. Changing m from m0 to m0+1 changes L by one but not the target sizes. Denote the graph by G_pi if all cross matchings are the identity except the link from the last block into the residual block, whose permutation is pi in S_s.

## 2. Vertex connectivity is s for every matching choice

Let S be any deleted vertex set of size <s. First, all surviving left vertices of C remain connected using the designated full clones alone. If h left vertices and k right vertices of C are deleted, consider consecutive surviving left positions in cyclic order at forward distance d. If d<=s-1, there are at least s-d distinct designated full window clones containing both. A missing adjacency via such clones requires k>=s-d, hence h>=d-1 and h+k<s force h=d-1, k=s-d. If d>=s, all s-1 deletions must already be left vertices in that one gap. When h>0 at most one gap can be missing, since it must contain all deleted left vertices. When h=0, a missing adjacency between consecutive left positions requires deletion of the s-1 designated full clones containing that pair; these clone sets are distinct for distinct pairs (x_C>=2s), so at most one adjacency is missing. The cyclic order minus at most one adjacency connects all surviving left vertices. This proof allows any other edges or clones to be deleted.

In K_{s,s} minus its identity matching, after at most s-2 vertex deletions all surviving left vertices are internally connected: if a left vertex is deleted, at most s-3 right vertices are deleted and any two surviving left vertices have s-2 common right neighbors; if no left is deleted, at least two distinct right vertices survive, whose neighborhoods overlap and cover all left vertices since s>=3. For each regular block this holds even after <s deletions, because if s-1 deletions occur within A union P then all ordinary right vertices survive, and one of them joins every surviving A. Otherwise apply the s-2 argument.

For the residual block, if s-1 deletions occur in its A union P, C is untouched and each surviving A_i joins C through Y_i and one of its s-1 remaining C neighbors. Otherwise A is internally connected by the s-2 argument and C's surviving left vertices are connected as above. The s links A_i Y_i form a matching, so one survives. If at most s-2 C left vertices are deleted, each surviving Y_i has an internal C neighbor. If exactly s-1 C left vertices are deleted, all deletions lie there, all links survive, and at most one marked Y_i loses all internal C neighbors: those neighborhoods are distinct s-1 consecutive left sets (the marked edge was to the first vertex). Hence some link joins A to C. Thus every residual left survivor is in the same component.

Every cross-block matching has s edges with disjoint endpoints, so some edge survives. If at most s-2 left vertices of the receiving A are deleted, each surviving port has an internal A neighbor. If exactly s-1 are deleted there, all cross edges survive and only one port lacks an internal A neighbor (the one omitting the sole surviving A). Some cross edge therefore joins the two surviving left components. This applies to every adjacent pair of blocks. Every surviving right vertex has s distinct left neighbors globally and hence a surviving neighbor. Consequently the entire graph minus S is connected. Since right degrees are s, vertex connectivity is exactly s.

## 3. Signed sum of matching colorings

For any block i let H_i be its graph with all port vertices P removed (before outer matching deletion). H_i is connected: for regular blocks it is K_{s,r}, r>=1; for the residual, the full C windows connect C, every A_i attaches through Y_i, Y0 attaches to selected C_i, and any remaining ordinary vertex joins A. Let F_i(z) be the number of proper colorings of H_i with z colors when A has specified pairwise distinct colors, extended as a polynomial. By color symmetry,

    F_i(z)=P_{H_i+clique(A)}(z)/(z)_s,

where (z)_s=z(z-1)...(z-s+1). The numerator has the integer roots 0,...,s-1; division by the monic falling factorial gives an integer polynomial. The augmented graph is connected, so its linear chromatic coefficient is nonzero (deletion-contraction induction: connected graph coefficient has sign (-1)^(n-1), and nonbridge deletion and contraction contributions have the same sign; bridge deletion contributes zero). Thus F_i(0) is a nonzero integer. For a regular block F_i(z)=(z-s)^r.

For positive integer z>=s+1, sum the chromatic polynomials over all cross matching permutations pi_i with sign product. For fixed colors of the endpoints of a link, summing its signed product of unequal-color indicators gives the determinant of the s by s matrix (1-delta_color). Repeated colors in either endpoint tuple give repeated rows or columns and zero. We need only colorings with all colors distinct in each A and each P.

Let V be the z-dimensional vector space with basis the colors, J the all-ones matrix. On the oriented basis of increasing s-subsets of colors, the cross determinant is the matrix entry of C=exterior^s(J-I). For fixed color sets X,Y at A,P of a block, sum the internal colorings over all orientations of their ordered tuples with the two orientation signs arising from the adjacent link determinants. The contribution of H_i is F_i(z), independent of orientation. For a fixed orientation of X, a port vertex P_j is allowed its matching A_j color or any color outside X. Summing over orientations of Y gives the determinant of the allowed matrix whose column is the corresponding unit vector for a color in X and the all-ones vector for a color outside X. Permuting the X orientation permutes the rows; its sign cancels the link sign, giving a factor s!.

Let L_J be the exterior derivation of J, acting on a wedge by summing replacement of each single factor by its J-image. Its diagonal entries in the subset basis are s; off-diagonal entries are the signed single replacement when sets differ by one element, zero otherwise. The allowed-matrix determinant is 1 for equal color sets, the same signed replacement for sets differing by one element, and zero if at least two colors are outside X (two all-ones columns). Thus the internal oriented block matrix is

    s! F_i(z) M,     M=L_J-(s-1)I.

Both M and C are symmetric in this oriented basis; the ring sum over all color sets is a trace of their product. Therefore the all-matching signed sum equals

    (s!)^L (prod_i F_i(z)) tr((MC)^L).

This is elementary finite-dimensional multilinear algebra; no positivity assumption about the signed sum.

## 4. Two sectors and exact holonomy coefficient

The color space splits as span of the all-ones vector and its zero-sum complement W (over characteristic zero for integer z>=s+1). J has eigenvalues z and 0. On exterior^s W the dimension is binom(z-1,s), C has eigenvalue (-1)^s, and M has eigenvalue -(s-1). On 1 wedge exterior^(s-1) W the dimension is binom(z-1,s-1), C has eigenvalue (z-1)(-1)^(s-1), and M has eigenvalue z-s+1. Define

    T=(-1)^(s-1)(s-1),
    T1(z)=(-1)^(s-1)(z-s+1)(z-1).

The trace equals binom(z-1,s) T^L + binom(z-1,s-1) T1(z)^L. The identity holds as a polynomial, since it holds for infinitely many positive integer z. The apparent binomial denominators are harmless over Q.

Every regular block has simultaneous permutation symmetry of A,P indices. Fix the residual block's labels. By relabeling each regular block simultaneously on its two port sets, in order around the cycle, there is a unique choice sending every cross permutation except the last into the residual to the identity. The remaining permutation is the holonomy pi. Each equivalence class has exactly (s!)^(L-1) tuples of cross permutations; their sign products are the same (each relabeling sign occurs twice). Thus division by this exact integer factor gives the following identity for the signed sum over the s! holonomy graphs alone:

    S_L(z)=sum_{pi in S_s} sign(pi) P_{G_pi}(z)
          =s! (prod_i F_i(z))
            [binom(z-1,s) T^L+binom(z-1,s-1) T1(z)^L].

At z=0 the bracket is zero, since T1(0)=T and the two binomial values are (-1)^s and (-1)^(s-1). Its derivative is

    (-1)^(s-1) T^L [1/s - L s/(s-1)],

using binom(z,s)' at 0=(-1)^(s-1)/s and T1'(0)/T=-s/(s-1). Consequently the exact integer coefficient identity is

    [z]S_L(z) =
      (-1)^((s-1)(L+1)) (s-1)! (s-1)^(L-1)
      (prod_i F_i(0)) [(s-1)-L s^2].                 (1)

Here prod_i F_i(0)=F_res(0)(-s)^(r(L-1)). The normalization by regular-block symmetry is important: the factorial occurs just once, so p may be <=s provided p does not divide s(s-1).

## 5. Bounded valuations, uniform cutoff and detection

For p not dividing s(s-1), all repeated factors in (1) are units. The two residual choices m0,m0+1 give adjacent L, so the two final linear factors differ by s^2, a unit. Choose the option with unit linear factor. The valuation of the integer signed sum in (1) then equals

    v_p((s-1)! F_res(0)).

Since the sum is an integer linear combination of the individual c(G_pi), some graph has valuation at most this number. For fixed s,D there are only 2r possible residual H (choice of t and m), taking e and marked windows deterministically as above. Let K be the maximum absolute value of (s-1)! F_res(0) across those residuals, a finite positive integer. This number is precisely the absolute linear coefficient of H_res+clique(A). If p does not divide any of these constants the graph can be chosen p-unit. For all other allowed p, v_p(c(G_pi))<=log_p K, uniformly in j.

An explicit crude bound: y_res=D(m+1)+e+t<=D(m0+3)-1, so H_res+clique(A) has at most E=s[D(m0+3)-1-s]+binom(s,2) edges. The alternating connected-subset formula gives K<=2^E. Thus it suffices to take j with floor(j/r)>=m0+3 and j^2>2^E. The exact finite constants can improve this very large bound.

For first torsion discrepancy j=p^k the common order h is divisible by p^(2k): equal p-primary column heights through k-1 and equal total exponent force at least two factors through those levels and at least two remaining boxes, since a tail with at most one row is uniquely fixed by its size. This also holds at k=1 because two distinct partitions of equal size require size>=2. The exact incidence inclusion-exclusion lemma used in [A52 block splices](rounded-capacity-block-splice-agent52.md), blob 5f47cc0a45771a23e984d4448c5a8d7c6f2a310b, says the normalized difference at imbalance j has constant term c(G) modulo h, multiplied by the nonzero first torsion discrepancy. Since v_p(c(G))<2k when j^2>K, the difference is nonzero. Any unbalanced distinguishing graph must have imbalance at least j, and degree sums imply x(D-s)>=s j. Our graph meets equality in the rounded order. This proves the claimed uniform eventual theorem.

## 6. Diagnostics and scope

ExteriorMatchingAgent72.lean has eight local kernel-checked declarations in Lean 4.36.0-rc2 (standard axioms only, no sorry): sector polynomial identity, consecutive unit-factor choice, trace/size/slack arithmetic, cut budget and window count. The exterior-algebra and graph arguments are analytic. check_exterior_matching_agent72.js independently computes the full signed sums via exact BigInt enumeration of all left color partitions for 18 small regular/toy-residual systems (148 individual holonomy coefficient evaluations; toy residuals test the polynomial identity, not all degree conditions). It also assembles 168 literal degree-correct residual rings for s=3..9, checks all exact degrees, sizes, simplicity and slack, 3,360 seeded cuts of size s-1, and 1,158 exhaustive singleton/pair cuts in two s=3 cases; max order 228. All PASS. No claim that these finite checks replace the analytic argument.

The proof is distinct from the p-group fixed-orbit construction and from A52's two-edge splice (which loses connectivity s>2); it preserves maximal vertex connectivity for every holonomy and covers the large-prime obstruction. The remaining p dividing s or s-1 require a different local transfer or small-prime construction when D<=q. Prescribed high girth at exact order also remains. Independent review and scoped external priority pending; no verified original-solution increment.
