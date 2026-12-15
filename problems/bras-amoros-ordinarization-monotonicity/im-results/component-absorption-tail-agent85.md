# Connected-component absorption and a period-two analytic cutoff

Agent 85, 15 December 2026. **Author-level partial theorem.** For every integer 8<=r<=24, n(g+1,r)>n(g,r) for all g>=3r^2. The sharper sufficient thresholds for r=8,9,10,11 are respectively 137,177,223,276. This improves the previous 2 ceil(21r^2/4) uniform cutoff on this finite range of r. Each is an infinite-genus theorem, not a census or a solution of all ordinarization numbers. Independent review and scoped priority audit pending.

## 1. Component absorption

Use the exact encoding, generic A (minimum a>g/2), allowed minimal count M, upper predecessor sets and shift A->A+1 from the [fixed-seven proof](fixed-seven-overlap-bound-agent85.md), now with r arbitrary. For an eligible upper subset U of size k with predecessor union of size ell, its count is W=C(M-ell,r-k-ell). Its hypothetical new count is W+=C(M+1-ell,r-k-ell), with nominal gain G=C(M-ell,r-k-ell-1). The difference of generic counts is bounded below by the sum of ALL nominal gains minus W+ for every lost U (at least one predecessor hits the shifted forbidden set). All new unpaired subsets may be discarded. The empty U has nominal gain G0=C(M,r-1). Assume M>=r.

Form the intersection graph of the predecessor sets of U. For each lost U, deterministically choose one connected component C containing an invalid offset, and remove it, leaving V. Write c=|C|, e=|union of predecessors of C|, v=|V|, s=|union of predecessors of V|. Distinct components have disjoint predecessor unions, so ell=s+e, k=v+c, and e>=c. Let B(c,e) bound the number of possible connected eligible components with c offsets, e predecessors, and at least one invalid offset. It will be independent of g,a,M.

For fixed V and c,e, at most B(c,e) lost U can be charged this way. Set N=M-s and R=r-v-s-1. If W+>0, then R>=c+e-1 and G_V=C(N,R)>0. Direct cancellation yields

    W+/G_V = (R)_(c+e-1) / [(N)_(e-1) (N-R+1)^{overline c}],

where subscript is a falling factorial and superscript a rising factorial. This is at most its value at v=s=0: pair the first e-1 numerator factors with the corresponding N factors and use (r-1-v-s-i)/(M-s-i)<=(r-1-i)/(M-i) since M>=r. The remaining c numerator factors only decrease, and N-R+1=M-r+v+2 only increases. Thus

    W+/G_V <= C(M+1-e,r-c-e)/C(M,r-1).

The cases W+=0 need no charge. Write

    H_r(M)=C(M,r-1)-sum_{1<=c<=floor(r/2), c<=e<=r-c}
                          B(c,e) C(M+1-e,r-c-e).

If H_r(M)>=0, the charges against every V are at most (1-H_r(M)/G0)G_V, even when V itself was lost (its hypothetical nominal gain is included in the bookkeeping sum). The remaining gain at empty V alone is at least H_r(M), and all other remainders are nonnegative. This proves a generic shift surplus H_r(M). The component argument absorbs disconnected losses without any bound on the number of upper offsets.

## 2. Two bounds for connected components

As before, bin j means j predecessors. For an invalid old eligible offset in bin j, at most C(j+1,2) shifted forbidden values can be responsible, since sums involving a_(j+1) or later exceed the predecessor range. There are j predecessors, so at most lambda_j=j*C(j+1,2) invalid offsets per bin.

An exact finite abstract pattern bound uses ordered union ranks 1,...,e. Sort the c offsets increasingly; the predecessor lists have nondecreasing sizes j_i, their maximal ranks m_i increase strictly, and m_c=e. Enumerate every list of subsets S_i of [1,m_i] containing m_i, with |S_i|=j_i; require union [1,e] and connected intersection graph. Within a predecessor list, increasing ranks correspond to decreasing indices of the first j_i low elements. Fix A and a pattern. The intersection equalities determine all relative upper-offset locations up to a common translation, because along each graph edge a shared predecessor forces a specific difference of two low elements. If predecessor rank t is invalid, let J_t=max_{i:t in S_i} j_i. Its actual value is one of at most C(J_t+1,2) shifted pair sums from those first J_t entries. Specifying this actual value fixes the common translation, hence at most one component. The number of invalid components for this pattern is therefore bounded by sum_t C(J_t+1,2). Summing over the finite patterns bounds B(c,e). This is an overcount: inconsistent patterns and duplicate invalid witnesses are harmless. For c=1 this is exactly lambda_e.

For larger patterns avoid their enumeration. Each bin size is <=e. If two offsets overlap, their difference is a nonzero difference of two of the first e low elements, so the possible-neighbor degree is at most e(e-1), independent of the number of bins. Root a connected c-set at one of its invalid offsets, at most sum_{j<=e} lambda_j choices. Choose a deterministic rooted spanning tree, order the children by upper offset, and encode each tree edge by a possible directed low-element difference (at most e(e-1) choices). This uniquely determines the offset set from its root and edge labels. There are Catalan_(c-1)=C(2c-2,c-1)/c ordered rooted tree shapes. Hence a second bound is

    B(c,e) <= (sum_{j<=e} lambda_j) Catalan_(c-1) [e(e-1)]^(c-1).

Use the exact abstract bound when c+e<=11 and e<=7 and the tree bound otherwise; use lambda_e for c=1. The certificate checks pattern counts B(2,2)=6, B(2,3)=72, B(3,3)=54, B(3,4)=1144, B(4,4)=706. The proof does not assume these abstract patterns are all realizable.

## 3. Averaging the generic gain

For fixed minimum a, the r-1 other elements are a uniform (r-1)-subset of [a+1,g]. Put h=g-a. There are r pair sums involving a. Among other pairs, at most half the diagonal choices and half the distinct pair choices satisfy u+v<=h, by reflection u->h+1-u. Thus expected distinct forbidden minimal count is at most r+(r-1)/2+C(r-1,2)/2=r(r+3)/4=mu.

For a proposed threshold g0 let M0=floor(g0/2)+1-C(r+1,2)>=r. The polynomial H_r of degree <=r-1 has nonnegative Newton coefficients at M0 in the certificate. This proves H_r>=0, increasing and discrete convex throughout the integer range M>=M0 (its piecewise-linear interpolation is convex). For g>=g0 every generic A has M>=M0. Jensen gives doubled total generic gain at least

    L(g)=sum_{a=floor(g/2)+1}^{g-r+1} C(g-a,r-1)
                [H_r(a-floor(mu))+H_r(a-ceil(mu))],

since mu is integer or half-integer. The interpolation is entirely within its proved domain.

## 4. Nongeneric losses and removing the large residue period

Use the exact deletion injection and split-witness chain bound of [fixed-seven Sections 4-5](fixed-seven-overlap-bound-agent85.md) with r replacing seven. For a nongeneric minimum a, t=floor(g/a) in 2,...,r, n=r-t, and m nonzero residue chains, set w=C(n-1,m-1) (w=1 if n=m=0), w1=C(n-2,m-1), T=C(a-1,m)w, M=a-m-1, Ug=C(M+r-2,r-1), Delta=C(M+r-2,r). The chain-top sums force at least m+1 forbidden minimal offsets. The total B bound is Ug+Delta, and the bound for B containing 1 is Ug. A bad A (some two low elements sum to g+1) is bounded by the doubled nonexceptional reconstruction

    R=2 C(a-2,m-1)(w+2w1)+2(a-1) C(a-3,m-2) w1.

If a divides g+1 the doubled bound 2T is used instead. The proof is exactly the same: one zero witness fixes one residue; equal nonzero witnesses have at most two residue choices and require a chain of length at least two; distinct nonzero witnesses are a matching and require at least one chain with an extra element. Nonbad A and B not containing 1 inject by removing g+1; the images stay nongeneric. Consequently the doubled loss is bounded by sums over m of 2T Ug+R Delta, plus an extra 2T Delta at each exceptional a. Let these two polynomials in a be f_t(a) and e_t(a) respectively (the sum over m=0,...,n is implicit).

Instead of splitting into thousands of residues of g, bound the integer summation range by real antiderivatives. For a0=n+2, f_t is a polynomial of degree <=d=n+r-1, and e_t has degree <=d+1, with nonnegative Newton coefficients at a0 (checked exactly). For all a>=a0 the factorial-polynomial binomials agree with the integer convention; negative lower indices are identically zero. Define

    S_t(x)=sum_{i=0}^d (Delta^i f_t)(a0) C(x-a0+1,i+1),

using real factorial-polynomial binomials on the right. Then for integer x>=a0, S_t(x)=sum_{a=a0}^x f_t(a). It is nondecreasing on real x>=a0+d-1, since each factor in every product defining those binomials is nonnegative and nondecreasing there. The exact lower-bound check g0>=(t+1)(a0+d) puts both relevant endpoints in that domain. Thus

    sum_{a=floor(g/(t+1))+1}^{floor(g/t)} f_t(a)
       <= S_t(g/t)-S_t(g/(t+1)-1).

An exceptional a occurs only at (g+1)/(t+1) if integral. Add e_t((g+1)/(t+1)) for every t, including when nonintegral; the nonnegative Newton coefficients and the checked domain ensure this is nonnegative. We obtain the doubled loss upper bound

    U(g)=sum_{t=2}^r [S_t(g/t)-S_t(g/(t+1)-1)+e_t((g+1)/(t+1))].

It is a rational polynomial in g of degree <=2r-2, with no residue periods whatsoever.

## 5. Infinite-genus certificate

For each parity g=g0+i+2j, i in {0,1}, j>=0, L(g)-U(g) is a polynomial of degree <=2r-1 in j. Indeed the L summand has total degree <=2r-2 and its endpoints are affine on each parity; summing a polynomial over affine integer endpoints increases degree by at most one, by the binomial summation identity. The U polynomial was established before sampling. The [standalone exact certificate](../sims/ordinarization-component-tail85.py) evaluates its 2r Newton coefficients for each parity and verifies strict positivity. For r=8,...,24 it passes every domain, convexity and positivity check, with g0=137,177,223,276 for the first four r and 3r^2 for the rest. The rational evaluations use a common denominator for each Newton polynomial, and the program checks an additional point beyond the interpolation nodes as an arithmetic sanity check. No floating point or unproved extrapolation. Since generic images and nongeneric injection images are disjoint, n(g+1,r)-n(g,r)>=(L(g)-U(g))/2>0.

There are 1088 positive parity-Newton coefficients across r=8,...,24 (4 times the sum 8+...+24=1088), in addition to the auxiliary domain and convexity checks. Local Python 3 replay passed. This supplies a scalable all-genus-tail method rather than another fixed-degree case split. The small and intermediate genera and all unrestricted r remain open beyond already recorded results; no original-problem count change.
