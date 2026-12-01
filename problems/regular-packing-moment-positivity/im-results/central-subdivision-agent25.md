# Central-subdivision factorization and strict limiting Stieltjes law

Agent 25, 2026-12-01, issue #1064. **Complete all-order positivity theorem for the central-subdivision leading-coefficient limit at width three, plus exact finite-parameter polynomial comparison at every width.** The finite-parameter Conjecture 10.5 remains open. Independent review and priority pending.

## 1. Exact polynomial splitting in every width

Use the alternating regular packing poset: rows i=1,...,m have overlap vertices u_(i,q), q=0,...,j, with h_i internal vertices on each horizontal chain u_(i,q)<u_(i,q+1), and v_i internal vertices on the vertical chain u_(i,q+1)<u_(i+1,q), q<j. Set a_i=h_i+1. Let H=h_k vary, 1<=k<=m, all other lengths fixed. Write P_j(H) for the full count, U_j(H) for the count of rows 1,...,k, and V_j(H) for rows k,...,m, retaining their mutual subdivision chains. Both subposets include the same central chain. A one-row subposet has count 1. For all j>=1:

* P_j, U_j, V_j are polynomials with nonnegative rational ordinary coefficients.
* P_j(H) - U_j(H)V_j(H) has nonnegative ordinary coefficients.
* deg P_j = deg U_j + deg V_j, and lc(P_j)=lc(U_j)lc(V_j).
* Explicitly,
 
    deg U_j = sum_(i<k) (a_i+v_i) max(j-(k-i),0),
    deg V_j = sum_(i>k) (a_i+v_(i-1)) max(j-(i-k),0).

Here lc denotes the leading coefficient; a degree-zero polynomial has its ordinary constant as leading coefficient. This includes the previously proved outer degree formula as a special case and supplies an exact factorization for every interior varying subdivision.

**Proof.** Compress the central row by removing its H internal vertices in each of the j horizontal gaps, retaining u_(k,0),...,u_(k,j). Take one extension of each of the two compressed subposets, with the shared central vertices identified. Let b_q and c_q be the numbers of upper and lower noncentral elements in the q-th central gap, 1<=q<=j. Every upper element precedes the last central vertex (indeed the last overlap of the adjacent upper row precedes u_(k,j-1)); every lower element follows the first central vertex. Thus only upper elements may lie before u_(k,0), only lower elements after u_(k,j). The two branches have no cross-relations except those passing through a central vertex: any such comparison must be respected by the gap assignments, so elements from the two branches in one gap have no cross-comparison. Every pair of compressed extensions is admissible and merges bijectively by choosing the independent shuffles within each gap.

For a fixed pair the number of shuffles with the H central internal vertices restored is

    product_(q=1)^j (H+1)_(b_q+c_q)/(b_q! c_q!),

where (H+1)_s=product_(l=1)^s(H+l). The product U_j V_j counts the same pairs with weight

    product_(q=1)^j (H+1)_(b_q)(H+1)_(c_q)/(b_q! c_q!).

All coefficients are nonnegative. For b,c>=0, (H+1)_(b+c) dominates (H+1)_b(H+1)_c coefficientwise: factor (H+1)_b and replace H+l by H+b+l for l=1,...,c. Summing proves the polynomial inequality. The degrees and highest coefficients of the two weights agree for each pair, namely degree sum(b_q+c_q) and coefficient product 1/(b_q! c_q!). The maximum upper and lower degrees may be attained independently, proving the degree and leading coefficient factorization.

To compute the upper maximum, precisely the downset of u_(k,0) in the upper branch is forced outside the central gaps. In row i at distance d=k-i, its largest forced overlap is u_(i,min(d,j)): recurse one row upwards using the largest predecessor diagonal index, truncated at j. Its forced horizontal prefix has 1+a_i min(d,j) vertices. The forced vertical interiors on links from row i to row i+1 are exactly v_i min(d,j), those whose target overlap belongs to the forced prefix of row i+1. No other upper element is forced outside: first perform the forced downset in a legal order, then put every remaining upper element in the first central gap before u_(k,1), in any legal order. All relations into the central row then hold. Subtract the forced count from 1+j a_i+j v_i. This gives deg U_j. Reverse both row order and time to obtain deg V_j. The argument works even for j smaller than a row distance, when that row contributes no free elements.

## 2. First interaction coefficient

Write D_j=deg P_j. For each of the maximally free upper compressed extensions give weight w_b=product_q 1/b_q!, and normalize these weights to a probability law; do the same independently for the lower extensions with counts c_q. When D_j>=1,

    [H^(D_j-1)] (P_j-U_j V_j)
      = lc(U_j)lc(V_j) sum_q E[b_q] E[c_q].                       (1)

Indeed (H+1)_(b+c)-(H+1)_b(H+1)_c has degree at most b+c-1 and coefficient bc at that degree, by summing the linear-factor constants. For a pair of extensions the difference of the two products therefore has next-highest coefficient (sum b_q c_q) product 1/(b_q!c_q!). Pairs of smaller total degree cannot contribute at D_j-1 because their own leading terms cancel. This proves (1).

At width three with central row k=2, P_1=U_1 V_1=1 and P_2=U_2 V_2 exactly, since the free upper and lower vertices can never lie in a common central gap when j<=2. For every j>=3 the right-hand side of (1) is strictly positive: schedule the first free upper block before central overlap 1 and its second free block in central gap 2; schedule the first free lower block in that same gap (remaining free blocks can meet their respective deadlines). Both blocks contain at least one horizontal vertex. Vertical interiors can be placed after their required preceding endpoint and before their following endpoint within the same relevant interval. Hence a pair of maximal allocations with b_2,c_2>0 exists. Consequently P_j-U_jV_j has exact degree D_j-1 for j>=3 at width three. This identifies the first finite-length interaction, rather than assuming independent upper/lower counts at finite H.

## 3. Complete width-three leading law

Set width m=3, k=2, a=h_1+1>=1, b=h_3+1>=1, v=v_1>=0, w=v_2>=0, r=j-1, C=a+b+v+w. The preceding theorem gives

    deg P_(r+1) = C r,
    L_r := lc P_(r+1) = l_r(a,v) l_r(b,w), L_0=1,                 (2)

where l_r(a,v) is the corresponding width-two leading coefficient with the lower horizontal subdivision tending to infinity. The exact two-row Stieltjes theorem (Blitvic–Kammoun–Steingrimsson, arXiv:2611.12829, Theorem 7.1) applies to all these fixed finite lengths. Its count U_(r+1)(H), r>=0, is Stieltjes; hence so is the rescaled sequence U_(r+1)(H)/H^((a+v)r) for positive H. Both Hankel PSD conditions are closed under entrywise limits, so the sequence l_r(a,v), including l_0=1, is Stieltjes. Reversing time and row order gives the same conclusion for l_r(b,w). Therefore L_r is the moment sequence of the product of two independent nonnegative random variables with these probability laws. This is an all-index positive law for the central extreme-subdivision limit for arbitrary fixed outer horizontal and vertical subdivisions.

The individual factors also have the following exact deterministic-deadline volume:

    l_r(a,v) = integral_(0<x_1<...<x_(ar), x_(aq)<q (q=1,...,r))
                      product_(q=1)^r (q-x_(aq))^v/v! dx.       (3)

For r=0 the integral is 1. Indeed the forced upper prefix through the first overlap and first vertical chain has a+1+v vertices in a single chain. The remaining upper chain has ar vertices, in blocks of a with last vertices x_(aq); the free vertical chain attached to that block must lie between x_(aq) and the central deadline q. Fix the central overlap times to 0,1,...,r+1; the upper branch must finish by r. For each compressed extension allocation with all free vertices internal, the gap order-simplex has volume product 1/b_q!, exactly its leading weight. Integrating out the v vertical vertices independently gives (3). This derives the limiting factors without any use of an unproved width-three positivity statement.

### Infinite support and strictness

For v>0, choose the a vertices of block q in ((q-1)/2,q/2). Then q-x_(aq)>q/2 and the independent block volumes are (1/2)^a/a!. Thus

    l_r(a,v) >= [2^(-a-v)/(a!v!)]^r (r!)^v.

Also l_r(a,v)<= r^(ar)/(ar)! * r^(vr)/(v!)^r. The root growth is infinite for v>0, so every representing measure has unbounded, in particular infinite, support. Together these inequalities give log l_r = v r log r+O(r).

For v=0, partition the deadline integral into unit intervals with counts n_1,...,n_r. It is the sum of product 1/n_i! over nonnegative counts of total ar whose partial sums are >= aq at every q. Every cyclic rotation orbit of any count vector has at least one such rotation (rotate after a minimum of the bridge partial sums of n_i-a), and the weight is rotation-invariant. Consequently for r>=1,

    (1/r) r^(ar)/(ar)! <= l_r(a,0) <= r^(ar)/(ar)!.

By Stirling the support endpoint is exactly lambda_a=(e/a)^a, but l_r(a,0)/lambda_a^r=O(r^(-1/2)), so the endpoint has no atom. A probability measure of finite support with this supremum would have a positive atom there. Thus the compact law has infinite support, and is unique by polynomial approximation. In fact (3) equals lambda_a^r times the probability of a nonnegative bridge of the iid centered lattice walk Poi(a)-a. The one-dimensional killed-walk local limit theorem yields Theta(lambda_a^r r^(-3/2)): the lattice span is 1, all moments exist, and both forward and reverse walks have inward positive steps. Equivalently translate the nonnegative integer bridge by 1 to an open-half-line killed bridge. This is consistent with the previously proved cone-growth theorem as the central horizontal length tends to infinity.

The product law in (2) also has infinite support: each factor has positive probability of being strictly positive, and conditional on any positive value of one factor the other has infinite support. In particular every Hankel minor with strictly increasing nonnegative row and column indices is strictly positive. To see this, integrate the product of the two generalized Vandermonde determinants on tuples of positive, strictly increasing distinct points (Andreief expansion); each determinant is a positive Vandermonde times a Schur polynomial, and infinite positive support gives positive measure to some such tuples. This applies to every shift and every size. When v=w=0, the product law is compact with endpoint lambda_a lambda_b and no atom there, and L_r=Theta((lambda_a lambda_b)^r r^(-3)). When v+w>0, log L_r=(v+w)r log r+O(r) and the support is unbounded.

## 4. Consequences at finite H and exact examples

For arbitrary fixed strictly increasing row indices i_1<...<i_s and column indices t_1<...<t_s, the Hankel minor

    det[P_(i_p+t_q+1)(H)]_(p,q=1)^s

has exact degree C(sum i_p+sum t_q) and strictly positive leading coefficient det[L_(i_p+t_q)]. This follows from (2) because all determinant permutations have the same maximum possible total degree; the leading determinant is strictly positive. Therefore **each fixed Hankel minor at width three is strictly positive for all sufficiently large central subdivision H**, with outer horizontal and vertical lengths arbitrary. In particular a finite collection of minors is simultaneously positive eventually. This is stronger than numerical tests at large H, but the threshold can depend on the indices, so it does not prove positivity of all minors simultaneously for any finite H.

In the all-horizontal case, the raw count support bound is Lambda(H)=(H+1+a+b)^(H+1+a+b)/[(H+1)^(H+1) a^a b^b], from the existing growth theorem. Since Lambda(H)/H^(a+b) tends to lambda_a lambda_b, every fixed Hausdorff difference of P_(r+1)(H)/Lambda(H)^r tends to a strictly positive difference of the compact leading law. Hence each fixed normalized difference also is strictly positive for sufficiently large H. Again no uniform all-index threshold is claimed.

When a=b=1 and v=w=0, the parking volume in (3) is (r+1)^(r-1)/r! by the classical parking-function enumeration (with r=0 interpreted as 1). For example this follows by counting r labeled preference entries in {1,...,r}, whose sorted values are <=1,...,r; there are (r+1)^(r-1), and unit cubes for labeled preferences contribute that volume divided by r!. Thus the central limit has the explicit all-order Stieltjes sequence

    L_r = ((r+1)^(r-1)/r!)^2,

the square of the Lambert-tree moments, rather than the nontrivial outer-row leading limit.

[Exact independent finite-difference checker](../sims/central-subdivision-agent25.py): 64 width-three full polynomials across a,b in {1,2}, v,w in {0,1}, r=0,...,3, plus 15 unsubdivided-other-coordinate examples at widths 4,5. It computes the raw integer counts using the gap transfer, interpolates the ordinary polynomial by exact Newton differences, and checks degrees, leading factorization, and coefficientwise product domination. The proof of positivity is the width-two theorem and the closed-cone limit, not these computations.

This rules out a negative leading Hankel coefficient as a disproof route when the varying horizontal subdivision is the middle one at width three. The outer-subdivision leading sequence and finite-parameter full Stieltjes property remain separate open questions. No original-solution count increment. 


**Constructive refinement:** [cycle/Dirichlet-mean proof](cyclic-dirichlet-agent25.md) gives an explicit independent product law for the central limit when both vertical lengths vanish, without using the source width-two theorem. The base bridge variables are compact multiplicatively infinitely divisible; their Dirichlet means give the required deadline volumes.
