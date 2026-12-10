# A single connected universal nowhere-zero detector of subpolynomial order

**Theorem (author level).** For every integer h there is a single connected simple plane bipartite graph U_h whose nowhere-zero proper incidence-sum count distinguishes ALL nonisomorphic finite abelian groups of order h simultaneously. Let T(h)=product_{p^a||h} p(a), where p(a) is the partition number. If T(h)>1 and P_max(h)=max_{p^a||h,a>=2} p^floor(a/2), the construction gives

    |V(U_h)| = O(T(h)^2 log P_max(h)),
    maximum degree = O(log P_max(h)),
    pathwidth <= 600003,

with absolute constants. In particular |V(U_h)|=exp(O(log h/log log h))=h^o(1) as h tends to infinity; for fixed prime p and h=p^a it is exp(O(sqrt(log h))). The graph can depend on h, but not on which of its group types is being identified. This is a genuine single connected graph, not a count profile or a linear combination of graphs. Disconnected universal witnesses with the more restrictive cubic components have order O(T(h)^2 log P_max(h)).

This improves the previous general single predetermined nowhere-zero star upper bound h^2+1 if arbitrary connected simple graphs are permitted. It is not a single universal STAR, not a constant-degree bound for the connected graph, and not an optimal asymptotic lower-bound claim. It does not imply a new solution count for original P3.5. Independent review and scoped external priority pending.

## 1. Pairwise logarithmic building blocks with two designated pendant paths

Write Q=h-1, R=h-2; assume h>=6 and T(h)>1. The cases h<6 are handled at the end. Use the [all-orders planar theorem](planar-three-connected-all-orders-agent99.md) (1e579f0a1374f706ec01e3c8957bbe1c6a9ef05e) to obtain, for any pair H,K of distinct equal-order groups, a simple plane bipartite cubic graph G with differing nowhere-zero counts, n=O(log P_min)<=O(log P_max) vertices and m=3n/2 edges. Alternatively Agent27's planar subcubic detector suffices. Choose one vertex v; make an incident face the exterior face.

We show that some graph B obtained from G by appending k>=2 two-edge pendant paths at v distinguishes H,K, with k<=4m+24. All pendant paths have separate fresh interiors. Designate any two, both in the exterior sector. The point is to obtain a controlled pair of future connecting ports, while retaining the distinction. Adding stubs arbitrarily does not in general preserve the count.

Fix a nonzero assignment of the m original edge labels. Let u be its original incident sum at v; introduce a variable t for the full sum after adding pendant paths. Let C(a,t) indicate all original edge comparisons, using t at v and unchanged sums elsewhere. For each new pendant path v--x--y with labels e,z nonzero, its comparisons reduce to z!=t-e, since x and y weights differ automatically by e!=0. Thus for fixed e it has Q-[t-e!=0]=R+[e=t] choices. Define f_t:H->integers by

    f_t(0)=0, f_t(e)=R+[e=t] for e!=0.

The count of B_k with k such pendant paths is exactly

    Z_H(B_k) = sum_(original labels a) sum_(t in H) C(a,t) f_t^{*k}(t-u),

where * is group convolution, f_t^{*0}=delta_0. For k=0 this is Z_H(G).

For a finite abelian group, the character basis diagonalizes convolution, by the coordinate Fourier basis on cyclic factors. For t=0 the eigenvalues of f_t are RQ (trivial character) and -R (all nontrivial characters). For t!=0 they are RQ+1 and -R+chi(t) respectively (replacing chi by its conjugate has no effect on the following bounds). Define common rational polynomials

    F_d(z) = (1-z/(RQ))(1-z/(RQ+1))(1+z/R)^d,
    p_d(z) = (1-F_d(z))^2.

Since F_d(0)=1, p_d is divisible by z^2 and has degree 2d+4; write p_d=sum_(k=2)^(2d+4) c_k z^k. At both possible trivial eigenvalues F_d=0, p_d=1. At every nontrivial eigenvalue, |1+z/R|<=1/R and each of the other factors has modulus <=2, hence |F_d(z)|<=4R^-d and |p_d(z)-1|<=24R^-d. Fourier inversion (average of h characters of modulus one) gives the pointwise uniform bound

    |sum_k c_k f_t^{*k}(s)-[s=0]| <=24 R^-d

for EVERY t,s,H of order h. This is a uniform rational approximant, not group-dependent interpolation.

There are at most h Q^m terms in the count contraction, each original-comparison indicator <=1. Since h<=R^2 for h>=4, take d=2m+10. Then

    |sum_k c_k Z_H(B_k)-Z_H(G)| <= 24 h Q^m R^-d
                               <=24 R^-8 <1/4.

The two original counts differ by a nonzero integer, so at least one of the actual B_k distinguishes them. Its k is between 2 and 4m+24, and n+2k<=13n+48. The maximum degree is <=3+k=O(log P_max), other vertices have degree <=3. This graph is simple, plane, bipartite and connected; its two designated pendants can be chosen in the outer sector at v.

All such B_k have POSITIVE counts for every group of order h>=6. Indeed, every simple cubic G admits a nowhere-zero proper labeling by a greedy assignment: each forbidden comparison cancels its own edge and is a nonempty unit-coefficient affine equation in the other incident labels; each edge variable belongs to at most four such comparisons. Whenever the last variable of a comparison is assigned, at most one label is forbidden. There are Q>=5 nonzero choices. Starting with any valid labeling of G, choose k nonzero extra labels of sum zero: use opposite pairs if k even, or one nonzero triple summing to zero and pairs if k odd. The triple exists for h>=4 by choosing nonzero a,b with b!=-a and taking c=-a-b. This preserves t=u and all old comparisons. Each path has at least R>0 choices of its second label. This proves positivity, which is essential in the next step.

## 2. A short universal count list and multiplicity encoding

Let the T=T(h) group types be the rows. Start with the one-class partition. Whenever a nonsingleton class remains, choose two of its types and their block B from section 1. Add that count coordinate to the list. The induced partition has at least one more class, so at most T-1 blocks B_1,...,B_k suffice. Every entry a_(H,i)=Z_H(B_i) is a positive integer and the row vectors are distinct.

For each unordered pair of rows, assign it to the LAST coordinate i where its entries differ. Let N_i be the number of pairs assigned to i. Choose positive integers e_i sequentially, with 1<=e_i<=N_i+1. For a pair assigned to i, the equation

    (product_(j<i) a_(H,j)^e_j) a_(H,i)^e_i
      = (product_(j<i) a_(K,j)^e_j) a_(K,i)^e_i

excludes at most one integer e_i, since the ratio a_(H,i)/a_(K,i) is positive and unequal to one. So a choice always exists; all later factors are equal for this pair and cannot undo the separation. Thus

    A_H=product_i Z_H(B_i)^e_i

are distinct positive integers for ALL H. Moreover the total number of block copies is

    r=sum_i e_i <= k+binom(T,2) = O(T^2).

The sum of their orders and edges is O(T^2 log P_max). The same multiplicity argument applied directly to the positive cubic pairwise witnesses gives a disconnected universal graph with only simple plane bipartite Hamiltonian cyclically 4-edge-connected cubic components (the [Hamiltonian refinement](hamiltonian-cyclic4-planar-agent99.md)), even bounded cutwidth per [width theorem](fixed-cap-bounded-width-agent99.md). Its count is exactly the product, since all component labelings are independent.

We now do more: turn the marked blocks into a SINGLE connected graph, preserving all the strict count inequalities by an approximation with a common normalization.

## 3. Long paths approximate two independent marked pendants

At each of the r copies remove the two designated two-edge pendants, keeping two open incidences at its marked hub. A boundary state (a,b) records the first label a!=0 and sum b of all other labels at that hub. A removed pendant has weight w(b)=R+[b=0], independent of a. Connecting two open incidences by a physical path of even length L=2s+2 produces the following exact kernel.

Let the path labels be x_0,...,x_(2s+1), with x_0=a and x_(2s+1)=c fixed. The endpoint cavity sums are b,d. The exterior comparisons require x_1!=b and x_(2s)!=d. Every other comparison is x_(i-1)!=x_(i+1). Thus the even and odd index chains are independent walks on the Q nonzero labels, each with s steps, adjacency matrix K=J_Q-I_Q. Write w_b(y)=[y!=b] for y!=0. The number of path labelings is

    L_s((a,b),(c,d)) = (K^s w_d)(a) (K^s w_b)(c).

Use K/R=Pi-(1/R)(I-Pi), where Pi is projection to constants. Then

    |(Q/R^s)(K^s w_b)(c)-w(b)| <= Q R^-s,

and the left normalized factor is in [0,Q], since K/R is a stochastic matrix. Therefore the normalized path kernel

    Lbar_s = (Q/R^s)^2 L_s

takes values in [0,Q^2] and differs pointwise from w(b)w(d) by at most 3Q^2 R^-s (in fact 2 suffices). No group structure enters this normalization or convergence bound. This is a rank-one limit across the two endpoints, exactly the two removed pendant weights, not an arbitrary spectral approximation.

## 4. Join all blocks in a ring and separate all types

If r=1, use that block itself. Otherwise place the r blocks in disjoint discs around a circle, each hub on its disc boundary, with the two former marked paths occupying the two exterior ports. Join the second port of each hub to the first of the next by a fresh path of length 2s+2, cyclically. For r=2 there are two internally disjoint paths between the two distinct hubs. All paths have length >=4 and fresh vertices, so the resulting graph U_h is simple. It is connected. It is planar by the annular ring construction, with each block embedded in its own disc; all hubs can be given the same bipartition color by flipping individual blocks, and even connector lengths preserve bipartiteness. Hub degrees are unchanged from B_i, and connector interiors have degree two.

Let M be the total number of edges in the r copies BEFORE the two pendants per copy are removed, so M=O(T^2 log P_max). The cores have M-4r edges, and each assignment of core labels and the 2r open labels determines all hub sums and boundary states. There are at most Q^(M-2r) such assignments. Existing comparisons are indicators <=1. The exact product A_H is the contraction obtained if each connector factor is replaced by the two independent weights w(b)w(d), since then each block's two removed pendants are restored exactly as summed conditional factors.

The normalized connected count is (Q/R^s)^(2r) Z_H(U_h), by independent internal sums over the connector paths. Telescoping the product of r factors, all bounded by Q^2, yields

    |(Q/R^s)^(2r) Z_H(U_h) - A_H|
        <= Q^(M-2r) * 3r Q^(2r) R^-s
        = 3r Q^M R^-s.

Choose s=2M+4r+4, using Q<=R^2 and R>=2. Then this is at most 3r / 2^(4r+4) <1/8 (the elementary inequality 24r<2^(4r+4) is kernel-checked below). Since all the A_H are distinct integers, EVERY pair of normalized connected counts differs by at least 3/4. The normalization is positive and common to all groups of order h, so the actual ordinary nowhere-zero counts of the single graph U_h are injective on the group types.

This first version has total order at most the sum of block orders plus r(2s+1), i.e. O(r M)=O(T^4 log P_max), since M>=r. Section 5 strengthens it to O(T^2 log P_max) by selecting products with guaranteed relative separation. Maximum degree is O(log P_max). The pathwidth bound also survives: use the bounded-width input witnesses of the width theorem, add each hub to all bags of its own block, append the other pendant paths one at a time with bags containing the hub and their two fresh vertices, and traverse blocks and connector paths in cyclic order while retaining the first hub in every bag. Along a connector retain the first hub and successive path vertices; the next hub enters at the last path edge and stays through its block. These bags cover all edges and every vertex's occurrences form an interval. At most two extra vertices are added to any input bag, so the loose bound 600003 holds. This is a pathwidth bound, not a connected-graph cutwidth bound independent of h. If T=1, any connected graph suffices; for h<6 the only nontrivial case is h=4 with two abelian groups, and the cube distinguishes by the exact polynomial in the [mixing theorem](planar-three-connected-mixing-agent99.md). Thus all orders are covered.

## 5. Sharper connected order O(T^2 log P_max)

The absolute-error argument above is unnecessarily costly. We strengthen the multiplicity selection to ensure a relative count gap, and then use the path kernel's relative error. Let D be the maximum number of edges in a marked block B_i, so D=O(log P_max), and put X=h^D, eta=1/(4X). Each entry of the positive count table is an integer at most X. Thus the ratio of two unequal entries, in its direction larger than one, is at least 1+1/X.

In the last-differing-coordinate selection of section 2, replace the forbidden equality by the entire closed multiplicative window [1/(1+eta), 1+eta] for the ratio of the two partial products. Increasing an exponent by one multiplies that ratio by the fixed ratio of the current unequal entries. Because

    (1+eta)^2 = 1+1/(2X)+1/(16X^2) < 1+1/X,

at most one integer exponent lies in the forbidden window, regardless of earlier exponents. The same choice range 1..N_i+1 works and r<=k+binom(T,2)<=T^2. The resulting integer products A_H have the stronger property that for any two distinct types, the larger is > (1+eta) times the smaller.

Each independent pendant product w(b)w(d)>=R^2. Thus the relative error of the normalized path kernel of section 3 is at most epsilon=7R^-s, since 3(Q/R)^2<=27/4<7. Termwise nonnegative contraction yields

    (1-epsilon)^r A_H <= (Q/R^s)^(2r) Z_H(U_h) <= (1+epsilon)^r A_H.

We have T<=h: p(a)<=2^a<=p^a. Consequently r<=T^2<=h^2<=R^4. Take s=2D+14, no dependence on the total size M of the collection. Then

    r epsilon <= 7 R^(-2D-10) <= (7/1024) h^-D < eta/16.

By Bernoulli and the binomial coefficient bound binom(r,j)<=r^j,

    1-r epsilon <= (1-epsilon)^r,
    (1+epsilon)^r <= 1/(1-r epsilon) <= 1+2r epsilon.

The last inequality holds for r epsilon<=1/2. Every normalized connected count is therefore between (1-eta/16) A_H and (1+eta/8) A_H. If A_H>(1+eta)A_K, then the lower bound for H exceeds the upper bound for K because (1+eta)(1-eta/16)>1+eta/8 for 0<eta<=1/4. Thus all pairs are still separated by this one literal graph.

There are O(T^2) copies, each O(log P_max) vertices, and now each connector also has O(log P_max) vertices. This proves the claimed sharper O(T^2 log P_max) connected bound, with unchanged degree and pathwidth. The exponent choice can be done by exact rational comparisons with the rational multiplicative window, not real logarithms. [Lean relative-gap arithmetic](../sims/RelativeGap99.lean) checks three declarations, including the denominator-cleared window width and final separation inequality, by the ordinary kernel (one axiom-free). For T=1 and h=4 the earlier direct cases still apply.

## 6. Subpolynomial size bound

For clarity, p(a) is the number of partitions of a, and the classification of finite abelian groups gives T(h)=product p(a). For a>=1, p(a)<=2^a by comparison with compositions. Also p(a)<=exp(3 sqrt(a)): from the partition generating function at x=e^-t,

    log p(a) <= t a + sum_(j>=1) 1/(j(e^(tj)-1))
             <= t a + (1/t) sum_(j>=1) 1/j^2
             <= t a + 2/t,

using e^u-1>=u and the integral bound on the reciprocal-square sum. Put t=1/sqrt(a).

Let L=log h be large. For primes p<=sqrt(L), Cauchy-Schwarz and sum a<=L/log 2 give sum log p(a)<=3 L^(3/4)/sqrt(log 2). For p>sqrt(L), sum a<=2L/log L, so the composition bound gives sum log p(a)<=2 log(2) L/log L. Hence log T(h)=O(L/log L), uniformly. Since log P_max<=L, log |V(U_h)|=O(L/log L) too. At a fixed prime power use log T<=3 sqrt(a) to obtain exp(O(sqrt(log h))). The construction improves the order-h^2 star bound in the larger connected graph class, but does not settle the optimum single-star order or the constant-degree connected universal problem.

For a uniform effective (in h) construction of the input witnesses one can enumerate the bounded-cutwidth layouts from [width theorem](fixed-cap-bounded-width-agent99.md): with a fixed cutwidth cap and degree three, enumerate a vertex order one vertex at a time, joining at most three active ports and opening at most three new ports. The number of layout choices per vertex is an absolute constant; every bounded-cutwidth cubic graph has such a description. Check graph restrictions and exact counts by half-edge DP. The existence bound n=O(log h) guarantees only h^O(1) such descriptions need be tried before finding a distinguishing graph, even without knowing the asymptotic cutoff. This is an existence/constructive complexity observation, not a practical implementation. The marked pendant count can be evaluated through the displayed convolution instead of brute force over their labels.

## 7. Reproducibility and status

[Python diagnostic](../sims/universal_connected_agent99.py) verifies 4888 exact rational convolution-kernel entries over 12 cyclic/product groups up to order 16 (without Fourier), 432 literal connector kernels by explicit path-label enumeration, marked-claw counts against literal labels, two explicit ring contractions over the two order-four groups (independent block counts 98 and 96), and 725 positive count tables of up to 30 rows for multiplicity selection. [Lean](../sims/UniversalConnected99.lean) checks eight ordinary-kernel declarations, two axiom-free, including the marked polynomial factor, local cancellation, size bound, general list exponent budget, h<=R^2 and connector error arithmetic. The Fourier and full graph arguments remain analytic. The tests are corroboration, not a finite premise.

The principal new mechanisms are the marked-stub common polynomial approximation and the exact path rank-one limit matching the marked pendant profiles, followed by deterministic exponent selection with a relative multiplicative gap. The result is a single connected witness for every h, not merely an expanded count profile. Author-level, independent review and external priority requested; no original verified count increment.
