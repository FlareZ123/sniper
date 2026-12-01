# Uniform top-slice real-rootedness for arbitrary multiset Schett polynomials

Agent 23, 2026-12-01. Partial theorem towards Lin--Ma Conjecture 5.1; not a complete solution. Independent mathematical review and scoped priority pending.

## 1. Statement

Let M have ordered positive multiplicities (k_1,...,k_l), total size n, and let S_M(x,y,z) enumerate weakly increasing plane trees with a root labelled 0 by the statistics ee (even degree, even level), oe (even degree, odd level), odd (odd degree). The reduced slice in Conjecture 5.1 is the polynomial in t with exponent floor(oe/2) and fixed floor(ee/2). See [Lin--Ma, arXiv:2104.10539v2, Sec. 5](https://arxiv.org/abs/2104.10539), published JCTA 213 (2025), 106010. The three statistics sum to n+1 and have parities (n+1,n,n) modulo 2.

Index slices by h=(n+1-ee)/2, so h=1,2,...,floor((n+1)/2). Let P_{M,h}(t) be the slice and p_{M,h}(B) the probability of oe=B in it after normalization at t=1. Its degree is at most h for even n and h-1 for odd n. Put epsilon=n mod 2. Define
\[
 q_{h,\epsilon}(B)=2^{-(2h-1)}\binom{2h}{B},\qquad 0\le B\le 2h,\quad B\equiv\epsilon\pmod2.
\]

**Theorem A (uniform binomial approximation and real-rootedness).** For every composition M, every h>=1 and n>=6000 h^(3/2),
\[
 \left|p_{M,h}(B)/q_{h,\epsilon}(B)-1\right|\le 16000000h^3/n^2.
\]
Moreover all zeros of the slice are simple and negative (the degree-zero case is vacuous). Write a root as -tan^2(theta), 0<theta<pi/2. For even n the roots have angles within 13000000h^2/n^2 of (2j-1)pi/(4h), j=1,...,h. For odd n they have angles within the same distance of j pi/(2h), j=1,...,h-1. Thus the fixed-h normalized polynomials converge uniformly over *all* multiplicity compositions to the even/odd binomial polynomials. If n>=7000(h+1)^2, slices h,h+1 strictly interlace.

This proves a growing O(n^(2/3)) range of top slices regardless of block structure (and O(n^(1/2)) for consecutive-slice interlacing), including arbitrary mixtures of small blocks. The constants are deliberately crude. This strengthened proof supersedes the earlier n>=500000h^3 bound at commit 8e7e18fe4b6f0c463b1ea69274e26dc399b3be0d.

**Theorem B (finite exact range; extended through 26 by [Theorem D](rank-cone-agent23.md)).** Every nonzero reduced slice for every ordered multiplicity composition of n<=24 has only simple negative zeros. The exact census uses 16,777,215 compositions and 195,734,187 slices, with 366,488,960 strict integer gamma-coefficient inequalities and no failures or zero gamma coefficients. This verifies slices, not full joint stability.

**Theorem C (all fixed birth histories).** Fix any ordered multiplicity composition and any feasible sequence specifying the number of X internal vertices (births) in every successive block, in the binary expansion model of Section 2. The corresponding nonzero reduced endpoint slice has only real nonpositive zeros, without any restriction on n or h. More generally, the transition for a fixed number of births in a new block preserves real-rootedness of an individual input slice. However arbitrary nonnegative combinations of histories need not be real-rooted: already for eight distinct labels and h=4, two explicit histories have a positive combination with no real roots. The missing step for Conjecture 5.1 is therefore specific to the actual sum over histories, not the conditional transitions.

Prior work: Lin--Ma establish parity, y/z symmetry, gamma-positivity and four-state insertion substitutions (3.14)--(3.17). Schubr's [public preprint abstract, 27 Nov 2026](https://research.luminaryoddities.org/all-research?edition=1&paper=real-stability-real-rooted-slices-multiset-schett-polynomials) claims joint stability for (K,1,...,1) and (1,K,1,...,1), real-rootedness with <=3 labels preceding the last block, joint stability through total size 15, and real-rooted top slices if the *final* block K>=256h^(3/2). The present uniform arbitrary-composition range removes that last-block hypothesis with the same growth exponent, though a larger constant. Full preprint unavailable in this environment; novelty assessment is scoped to the public statement, not an assertion of priority. The [open-problem tracker](https://github.com/PerAlexandersson/RealRooted/issues/1077) lists the original conjecture.

## 2. Three-type expansion forests and exact kernels

We use the original four-state plane-tree substitution in a form exposing a binary branching model. In a block of equal greatest labels, let A,B be the series obtained by attaching an arbitrary ordered forest to an old even-degree vertex on an even/odd level, respectively. Let C_e,C_o be the corresponding old odd-degree series, identifying the odd-degree weights as z. The variable t marks newly attached vertices. Ordered forests give
\[
 A=(x+ztB)/(1-t^2B^2),\quad C_e=(z+xtB)/(1-t^2B^2),
\]
\[
 B=(y+ztA)/(1-t^2A^2),\quad C_o=(z+ytA)/(1-t^2A^2).
\]
The two equations in the first pair imply A=x+tBC_e, C_e=z+tAB; the second similarly implies B=y+tAC_o, C_o=z+tAB. In particular C_e=C_o=C, and the substitution closes:
\[
 A=x+tBC,\qquad B=y+tAC,\qquad C=z+tAB. \tag{1}
\]
Starting with x, replace (x,y,z) by (A,B,C) and extract [t^K] for each block K. This is precisely greatest-label insertion: old vertices have independent forests of new greatest-label children, uniquely removed to recover the previous tree; the degree parity of the old vertex is toggled by an odd number of new children. Thus (1) counts the original statistic, not merely a surrogate.

Equivalently start with one X leaf. Expanding a leaf of type X gives a binary vertex with two distinguishable children of types Y,Z; expanding Y gives X,Z; expanding Z gives X,Y. Internal vertices carry labels with weak increase along paths, and prescribed multiplicities. In each block append a forest of such expansions at all existing leaves, with all new internal labels equal. The leaves mark (x,y,z) exactly by (1). When Y,Z are collapsed to a single type T, an X expansion creates two distinguishable T children (ordered by their original starting types Y,Z); a T expansion creates one X child and one T continuation. Every collapsed typed-slot tree has a unique restoration of Y/Z types. Each X expansion starts two alternating terminal threads; every T expansion continues exactly one of these threads and creates one X child. The current terminal leaves are the ends of the 2h threads, where h is the number of X internal vertices. With total n expansions, X leaf count is n+1-2h. This also proves the parities directly.

For a forest rooted at a X, b Y, c Z leaves, prescribe numbers (r,v,w) of X,Y,Z expansions, K=r+v+w. The final leaf counts are (a+K-2r,b+K-2v,c+K-2w). Set
\[
 d_x=a+v+w,\ d_y=b+r+w,\ d_z=c+r+v,\quad
 L_i=\binom{d_i}{u_i},\quad M_i=\binom{d_i-1}{u_i-1},
\]
where u=(r,v,w); out-of-range binomials are zero. The exact kernel is
\[
 F_{a,b,c}(r,v,w)=L_xL_yL_z-M_xM_yL_z-M_xL_yM_z-L_xM_yM_z-2M_xM_yM_z. \tag{2}
\]
For proof introduce H_i=q_i prod_{j != i}(1+H_j), recording internal vertices by type rather than leaves. A forest has series prod_i(1+H_i)^{a_i}. The multivariate Lagrange--Good coefficient formula extracts [q^u] as [s^u] of prod_i(1+s_i)^{d_i} times the determinant of the matrix with diagonal 1 and off-diagonal entries -s_j/(1+s_j). Its determinant is 1-p_xp_y-p_xp_z-p_yp_z-2p_xp_yp_z, with p_i=s_i/(1+s_i); extracting coefficients gives (2). This standard formal inversion requires only phi_i(0)=1, as here. Formula (2) also follows by ordinary multiplication of the three coupled tree recursions, independently checked in the small exact regression.

When all d_i>0, (2) is prod_i L_i times D/(d_x d_y d_z). Crucially, expanding that determinant gives the positive expression
\[
 D=abc+ab(r+v)+ac(r+w)+bc(v+w)+K(ar+bv+cw). \tag{3}
\]
Indeed multiply the determinant of the matrix with diagonal (d_x,d_y,d_z) and off-diagonals -u_j, and expand by powers of a,b,c; its constant term is zero and the linear coefficient of a is rK, etc.

For collapsed counts let j be the old number of X births, h=j+r the new number, a the old X leaf count, and s=K-r. The root T count is 2j. Collapsing the forest gives H_X=q_X(1+H_T)^2, H_T=q_T(1+H_X)(1+H_T), hence determinant 1-p_T-2p_Xp_T. For h>=1 and a+s>0 its kernel summed over endpoint colors simplifies to
\[
 T_{a,j}(r,K)=
 \binom{a+s}{r}\binom{s+2h-1}{2h-1}
 \left(1-\frac{rs}{h(a+s)}\right). \tag{4}
\]
If a+s=0 and r>0 no such extension exists. The empty extension is understood separately. Formula (4) follows by subtracting
\[
 \binom{a+s}{r}\binom{2h+s-1}{s-1}
 +2\binom{a+s-1}{r-1}\binom{2h+s-1}{s-1}
\]
from \(\binom{a+s}{r}\binom{2h+s}{s}\). In particular no X births (r=0, j>=1) gives exactly binom(K+2j-1,2j-1): each of the 2j terminal threads independently extends by a nonnegative length with total K. This number is independent of every previous shape or color.

## 3. A three-cut birth injection

Let N_{M,h} count collapsed typed-slot trees with total n and h X internal vertices (equivalently the total of slice h). Every feasible h is represented: starting with the root X expansion, alternate a T expansion and expansion of its new X child h-1 times, then use remaining expansions on T threads. Assign labels in the order of expansions according to M. For every h>=2 and n>=16h we prove
\[
 N_{M,h}/N_{M,h-1}\ge n^3/(1944h^3). \tag{5}
\]

In a tree with h-1 X internal vertices, there are 2(h-1) terminal threads. A T vertex is called free if its X child is an unexpanded leaf. Exactly h-2 T vertices are not free: every X internal vertex except the root is the X child of one T vertex. Hence n-2h+3 free T internal vertices lie in at most 3h-4 contiguous runs, separated by the nonfree T vertices. Runs of length less than 3 contain at most 2(3h-4) nodes; runs of length >=3 therefore contain at least n-8h+11>=n/2 nodes.

In any free run with positions 1,...,L, choose i<j<k. At position i expand its X child using the label of the T vertex at i+1. Delete that original T vertex. Move the successive T expansions from i+2 through j to the new Y thread (possibly empty), and those from j+1 through k to the new Z thread. The old thread continues from i directly to k+1, or to the original successor of the run if k=L. All moved nodes had unexpanded X children. Colors are determined by alternation on each thread, and the labels remain weakly increasing: the new X label is >= the label at i and <= all moved labels, and the original continuation was later in the same run. Total labels are unchanged; X births increase by one.

Given the output and the marked new X internal vertex, recover the original tree uniquely: erase that X expansion, insert a T vertex of its label immediately after its T parent on the parent's continuation, then concatenate the two moved threads in Y-start/Z-start order, then the original continuation. This reconstructs the three cut positions as well, even with repeated labels. At most h possible marks exist per output. Since binom(L,3)>=L^3/27 for L>=3 and the sum of long-run lengths is >=n/2, Jensen's inequality gives at least
\[
 \sum_{\text{runs }L\ge3}\binom L3\ \ge\ (n/2)^3/(27(3h)^2)=n^3/(1944h^2)
\]
choices per input. Dividing by h proves (5). This is a label-preserving combinatorial injection/counting inequality, not an assumption that all compositions are comparable to the single-block case.

## 4. Exact weighted-composition transition and paired Fourier modes

The decisive simplification is a positive probabilistic representation of each transition conditional on its X-birth count r. Insert a marker q for X expansions in (1), so A=x+qtBC, B=y+tAC, C=z+tAB. Set u=tA, and
\[
 T_y(u)=\frac{y+uz}{1-u^2},\quad T_z(u)=\frac{z+uy}{1-u^2},
 \quad R=T_yT_z,\quad G=T_y^bT_z^c.
\]
Then B=T_y(u), C=T_z(u), u=tx+qt^2R(u). For r>=1 the univariate Lagrange--Bürmann formula (around u_0=tx) gives
\[
 [q^r]A^aB^bC^c=\frac{t^{2r-a}}{r!}
 \left(\frac{d}{du}\right)^{r-1}[(u^aG)'R^r]\bigg|_{u=tx}.
\]
Put K=r+s and extract t^K. If a+s<r the transition is impossible. Otherwise,
\[
 [q^rt^K]A^aB^bC^c=
 x^{a+s-r}\frac1r\binom{a+s-1}{r-1}
 [u^s](aG+uG')R^r. \tag{6}
\]
Indeed the derivative selects exponent a+s-1, and its coefficient is multiplied by (a+s-1)!/(a+s-r)!/r!. This formula is valid also when a=0, provided the displayed transition is feasible. For r=0, simply evaluate u=tx, giving x^a[u^K]G times x^K.

The expansion of T_y(u) is y+uz+u^2y+..., and T_z is the same with y,z exchanged. Consequently (6) gives the following exact model for the *endpoint count distribution*. Keep the old 2j ordered terminal bits (a Y bit is 1, Z is 0), append r pairs of opposite bits (1,0), and choose a weak composition (l_1,...,l_m) of s into m=2(j+r) slots with weight
\[
 a+\sum_{i=1}^{2j}l_i
\]
when r>=1; flip each bit by the parity of its slot length. For r=0 take the uniform weak composition of K into 2j slots. The scalar in (6) and the normalizing constant of the length law do not depend on old colors. A transition of zero total weight is omitted. At the root j=0 the first nonempty block must have r>=1. We may independently randomize the orientation of every new opposite pair, because the length law is invariant under exchanges of new slots; this leaves the distribution of the final number of Y bits unchanged. Iterate without permuting or re-pairing slots. Although this is a distributional representation, not a labeling of the original tree, its count transitions agree exactly with (1). Conditioning on a future sequence of birth counts does not bias the earlier count law: each transition's total count (4) depends only on size and number of births, not on colors.

For a fixed birth history or any mixture ending with the same h pairs, write p for the final probability law of V in {0,1}^(2h), and define
\[
 \widehat p(I)=\mathbb E(-1)^{\sum_{i\in I}V_i},\quad
 E(p)=\sum_{\varnothing\ne I\ne[2h]}|\widehat p(I)|.
\]
Its support has parity n mod 2. In particular ||hat p||_1=2+E(p). Appending an independently randomized opposite pair has Fourier transform zero on either singleton and modulus one on the empty or full pair. The subsequent independent parity flips multiply each Fourier coefficient by the length-law characteristic expectation. By induction only subsets which are unions of complete pairs can have nonzero Fourier coefficients. This reduces both the number of modes and the leading degree of the mixing error; in particular each nontrivial subset has at least two slots on either side. Adding r pairs and then flipping increases the Fourier norm by at most 2^r.

### 4.1. Mixing in an arbitrary block

Under a uniform weak composition of s into m slots, for a subset I put d=min(|I|,m-|I|). Pair d selected slots with d unselected slots. After conditioning on each pair sum and the remaining singleton lengths, the signed sum over the allocations in each pair has modulus <=1 by alternation. Therefore
\[
 \left|\mathbb E(-1)^{\sum_{i\in I}l_i}\right|
 \le\frac{\binom{s+m-d-1}{m-d-1}}{\binom{s+m-1}{m-1}}
 \le\left(\frac{m-1}{s+m-1}\right)^d. \tag{7}
\]
Here d=0 is trivial.

For the weight a+sum_old l_i, decompose the law into a positive mixture of the uniform law and laws weighted by a single l_i. In the latter, mark one of the l_i positions, equivalently replace that slot by two lengths with l_i=1+l'_i+l''_i. This is a uniform weak composition of s-1 into m+1 slots, both replacement slots having the same selected status as i. The new min-size d' is >=d and the extra fixed sign is harmless. By (7) the bound becomes (m/(s+m-1))^d when s>=1. At s=0 use bound 1. Hence for any block with r births and terminal count m, the Fourier multiplier has modulus at most (1+L/m)^(-d), where L=s for r=0 and L=max(0,s-1) for r>=1. In a suffix of total length S containing r births, the sum of effective lengths L is >=S-2r.

Consider a suffix starting with v pairs and ending with h=v+r pairs. For any final mode which is a union of pairs, let k be the number of its selected old pairs. At each block, d>=2min(k,v-k), since those old selected and unselected slots persist. Multiplying the above bounds (using m<=2h) gives
\[
 \lambda^{2\min(k,v-k)},\qquad
 \lambda=\frac{1}{1+\max(0,S-2r)/(2h)}.
\]
This holds even if some of the new pairs are selected and some are not. Since each old coefficient has modulus <=1, summing over modes gives the useful history-wise bound
\[
 ||\widehat p_{\rm final}||_1
 \le 2^r\sum_{k=0}^v\binom vk\lambda^{2\min(k,v-k)}
 \le 2^r[2+2((1+\lambda^2)^v-1)]. \tag{8}
\]
For a suffix with no births, E<=2((1+lambda^2)^h-1)<=4h lambda^2 whenever h lambda^2<=1. Also for a *single* block (even with births), apply the multiplier bound to all final subsets after the pairs have been appended. This gives E<=4h lambda^2 when h lambda^2<=1, with lambda=1/(1+L/(2h)), independent of the preceding distribution. These estimates apply to arbitrary mixtures of admissible histories by convexity.

## 5. Refined late-birth mass bound

Take a prefix of length L>=n/4>=16h, followed by any suffix of blocks of sizes K_i. Compare all final slice-h trees having exactly r>=1 births in the suffix against the trees whose prefix already has h births and whose suffix has no births. The good class is nonempty by the construction in Section 3. From (5) its prefix ratio is
\[
 N_{\text{prefix},h-r}/N_{\text{prefix},h}\le(1944h^3/L^3)^r.
\]
The case h-r=0 is impossible for a positive prefix. Fix an admissible suffix birth sequence r_i summing to r, let w_i be the total number of births through block i, and d_i=h-w_i. Define q_i=(2h-1)/(K_i+2h-1). The old X leaf count a_i satisfies a_i+K_i-r_i<=n+1. By (4), dropping its correction factor,
\[
 \frac{T_{a_i,w_i-r_i}(r_i,K_i)}{T_{*,h}(0,K_i)}
 \le \frac{(n+1)^{r_i}}{r_i!}\,
 q_i^{2d_i}\left(\frac{K_i}{K_i+2w_i-1}\right)^{r_i}. \tag{9}
\]
Indeed decreasing the thread count from 2h to 2w_i gives the product of factors j/(K_i+j) for j=2w_i,...,2h-1, each <=q_i; decreasing length K_i by r_i gives factors (K_i-j)/(K_i-j+2w_i-1) each <=K_i/(K_i+2w_i-1). Since w_i>=h-r>=1,
\[
 \frac{K_i}{K_i+2w_i-1}\le(2r+1)(1-q_i).
\]
Now d_i=sum_{j>i}r_j. Put p_i=(1-q_i)prod_{j<i}q_j, so sum_i p_i<=1 (telescoping). Then
\[
 \prod_i q_i^{2d_i}(1-q_i)^{r_i}\le\prod_i p_i^{r_i}.
\]
This is the crucial improvement over bounding the number of eligible blocks by the suffix length: summing by the multinomial identity gives sum prod_i p_i^{r_i}/r_i! <=1/r!. Combining with the prefix ratio and n+1<=2n proves that the ratio of the r-birth class to the good class, and hence its probability in the full slice, is <=
\[
 \left(\frac{248832h^3}{n^2}\right)^r
 \frac{(2r+1)^r}{r!}
 \le A^r,\qquad A=\frac{2500000h^3}{n^2}. \tag{10}
\]
We used L>=n/4, r!>=(r/e)^r (from the integral of log), 2r+1<=3r, and e<3. Impossible histories can be included in the upper bound without changing the inequality.

## 6. Uniform theorem, with exponent 3/2

Suppose n>=6000h^(3/2). Then n>=64h and 2A<=1/2. Read blocks backwards until their total first reaches n/2. Let K be the crossing block, R the total after it (<n/2).

If K>=n/4, choose the prefix ending just after that block, hence length >=n/2. Conditional on the prefix slice v=h-r for a suffix history with r births, the crossing block has effective length >=K-v-1>=n/8. The single-block bound from Section 4.1 gives E_prefix<=4v(16h/n)^2<=1024h^3/n^2, so the prefix norm is <=3. Its law is unchanged by conditioning on the suffix birth history, as explained in Section 4. In the good class r=0, subsequent no-birth blocks cannot increase E, so E_good<=1024h^3/n^2. For every bad history r>=1, appending pairs and flipping increases the prefix norm by at most 2^r, so E_bad<=3*2^r.

If K<n/4, choose the prefix just before the crossing block. Its length is >=n/4, and suffix length S>=n/2. For the good class, (8) gives lambda<=4h/n and E_good<=64h^3/n^2. For each bad history, S-2r>=n/4, so lambda<=8h/n and the bracket in (8) is <=2+4v lambda^2<=3. Hence E_bad<=3*2^r again.

Both choices have prefix length >=n/4. The mass bound (10) and convexity now give
\[
 E(p_{M,h})\le1024h^3/n^2+3\sum_{r\ge1}(2A)^r
 \le1024h^3/n^2+12A<32000000h^3/n^2<1. \tag{11}
\]
Indeed h^3/n^2<=1/36000000. No induction on h or assumption about a largest block is required.

Fourier inversion on the parity class gives |p(V)/u(V)-1|<=E/2 for the uniform parity law u. Summing over |V|=B proves the relative binomial coefficient bound.

For the root claim, let t=-r^2, r=tan(theta)>0. Then the univariate polynomial in the complex variable z=i r of endpoint counts satisfies
\[
 \mathbb E z^{|V|}
 = 2^{-m}\sum_{I\subseteq[m]}\widehat p(I)
       (1+z)^{m-|I|}(1-z)^{|I|}.
\]
All summands have equal modulus after removal of their Walsh coefficients. The empty/full terms give 2^{-(m-1)}(1+r^2)^{m/2} times cos(m theta) for even n, or i sin(m theta) for odd n. For odd n the endpoint polynomial equals i r times the reduced slice at -r^2; for even n it equals the slice. Therefore the appropriately positively normalized real slice differs from cos(2h theta) or sin(2h theta) by at most E/2<=1/2. At the reference zero angles theta_j and the points theta_j +/- pi/(8h) the two values on either side have opposite signs: the reference modulus there is sin(pi/4)>1/2. The disjoint intervals are all strictly in (0,pi/2). There are h such intervals for even n and h-1 for odd n, exactly the maximum possible degree. The intermediate value theorem implies one simple negative root in each, and no other roots. At any of them, |sin(2h(theta-theta_j))|<=E/2 yields
\[
 |\theta-\theta_j|\le\arcsin(E/2)/(2h)\le \pi E/(8h)<13000000h^2/n^2.
\]
Consecutive reference angle sets strictly interlace; their minimum cross-gap is at least pi/(4h(h+1)) (even case; the odd case is larger). If n>=7000(h+1)^2 the sum of the two error bounds is at most 26000000/(49000000(h+1)^2), smaller than that gap. This proves strict consecutive-slice interlacing and Theorem A.

## 7. Exact finite range and reproducibility

The C++ census iterates every ordered composition, with prefix sharing, starting from the single X leaf. It applies the precomputed exact kernel (2), verifies total count against the Lin--Ma product \(1/(n+1)\prod_i\binom{N_i+k_i}{k_i}\), where N_i=sum_{j<=i} k_j, and checks y/z symmetry. For a slice of degree d, extract gamma coefficients by triangular subtraction in
\[
 P(t)=\sum_{j=0}^{\lfloor d/2\rfloor}\gamma_j t^j(1+t)^{d-2j}.
\]
Every coefficient is strictly positive in this census, and every internal j satisfies gamma_j^2>4 gamma_{j-1} gamma_{j+1}. This is sufficient for simple negative roots of G(s)=sum gamma_j s^j. Here is an elementary proof of the criterion: at s=-sqrt(gamma_{j-1}/gamma_{j+1}), the j-th absolute term exceeds the sum of its adjacent terms (each is <half). Ratios of successive terms strictly decrease, so the two alternating outward tails each have magnitude at most their first adjacent term and oppose the central sign. The sign of G is (-1)^j; these test magnitudes strictly increase with j, and together with 0 and infinity force all degree-many distinct negative roots. Degrees 0,1 are immediate. The substitution s=t/(1+t)^2 maps each negative root to two distinct reciprocal negative roots; an odd d contributes additionally the simple root -1. Thus every checked slice is strictly real-rooted, proving Theorem B.

The checker uses 128-bit unsigned coefficients and exact 256-bit products for the strict inequalities. For n<=24 there is no overflow: any weakly increasing tree can be labelled increasingly with n distinct labels according to a deterministic topological ordering refining the given labels, so the count is <=n!; n!*binom(2n+2,n+1)<2^128 for n<=24, and individual kernel products <=2^(2n+1). The 256-bit comparisons are far below 2^256. The deterministic total-count check also guards enumeration. The separate Python forest-recursion checker matches all 7,680 kernel entries from 512 initial forest-size/block-size cases, and the collapsed formula at every r. All computations were run locally on 1 Dec 2026. See [census source](../sims/schett-census-agent23.cpp), [census output](../im-results/census24-agent23.txt), and [independent kernel checker](../sims/schett-kernel-check-agent23.py). Reproduce with g++ -O3 -std=c++17 -fopenmp and executable argument 24; Boost.Multiprecision headers are required.

The separate [paired transition regression](../sims/schett-paired-check-agent23.py) independently verifies the polynomial identity (6), including r=0, against (2) for 10,395 coefficients, using exact integer arithmetic over initial sizes a,b,c in 0..3, K in 0..8 and all r and endpoint counts.

## 8. Exact real-rootedness-preserving conditional operators

This section establishes Theorem C, independently of the size threshold. The approach avoids the stronger false claim that the full homogeneous block operator universally preserves joint real stability: Schubr's public abstract explicitly reports a two-copy obstruction to that claim. Here we retain the number of new X births, and use the exact weighted-composition representation (6).

### 8.1. Circle transform of a single slice

For any symmetric endpoint count polynomial \(p(z)=\sum_B p_B z^B\) at h pairs, its palindromicity \(z^{2h}p(1/z)=p(z)\) implies the existence of a unique polynomial F of degree at most h satisfying
\[
 p(z)=2^{-2h}(1+z)^{2h}F(((1-z)/(1+z))^2).
\]
Indeed the homogeneous Cayley transform \((1+v)^{2h}p((1-v)/(1+v))\) is even in v; set v^2=w. If p is a probability law from Section 4, then \(F(w)=\sum_{S\subseteq[h]}\widehat p(I(S))w^{|S|}\), where I(S) is the union of those pairs. The constant term is 1 and the leading coefficient is \((-1)^n\). More generally if p has nonnegative coefficients and all its exponents have parity n, these two coefficients are \(p(1)\) and \((-1)^n p(1)\). Also \(w^hF(1/w)=(-1)^nF(w)\). This follows either from complementary Fourier subsets or the parity identity for p.

All zeros of the reduced slice are nonpositive real if and only if all zeros of F are on the unit circle. To see the forward implication, the zeros of p are purely imaginary, and any w off the circle has a square root v off the circle, with \(z=(1-v)/(1+v)\) off the imaginary axis. Conversely any zero of p other than -1 comes from a zero of F by the transform, hence is imaginary. At z=-1 the nonzero leading term of F excludes a zero. Degree drops or zeros at z=0 present no difficulty (the circle root w=1 is allowed).

Thus
\[
 f_h(\theta)=i^{-n}e^{-ih\theta/2}F(e^{i\theta})
\]
is real for real theta by reciprocal symmetry. It has only real complex zeros iff the slice is real-rooted. In that case it is a nonzero real constant times a finite product \(\prod_{\ell=1}^h\sin((\theta-\alpha_\ell)/2)\) with real alpha_l, by factoring F on the unit circle. In particular it is a locally uniform limit of real-rooted real polynomials, by the usual infinite product for sine. This argument includes repeated roots and h=0.

### 8.2. Orthogonal multiplier and stable two-variable symbol

Fix a new block of size K, with r births and s=K-r. Old pair count j, final pair count h=j+r, old X leaves a. Write \(m_0=2j,m_1=2r,m=m_0+m_1\). For any subset of pair slots let p_0 and p_1 be the numbers of selected *individual slots* among old and new, and set \(x_0=m_0-2p_0,\ x_1=m_1-2p_1,\ x=x_0+x_1\). For an integer m>0 introduce the polynomial \(C_s^{(m)}(x)\) by the formal generating function
\[
 \sum_{s\ge0}C_s^{(m)}(x)u^s=(1-u)^{-(m+x)/2}(1+u)^{-(m-x)/2}.
\]
It is the unnormalized uniform length-composition Fourier multiplier. Put C_s=0 when s<0. Logarithmic differentiation gives two exact identities:
\[
 sC_s^{(m)}=xC_{s-1}^{(m)}+(m+s-2)C_{s-2}^{(m)}
 =xC_{s-1}^{(m+2)}+mC_{s-2}^{(m+2)}. \tag{12}
\]
For \(P_s^{(m)}(v)=i^{-s}C_s^{(m)}(iv)\), P_s is real with leading coefficient 1/s!, and its monic form satisfies
\[
 s!P_s=v(s-1)!P_{s-1}-(s-1)(m+s-2)(s-2)!P_{s-2}.
\]
Consequently consecutive P_s have simple real zeros with strict interlacing (standard three-term induction, starting 1,v). The ratio P_{s-2}/P_{s-1} has positive residues at the zeros of P_{s-1}, and maps the open upper half-plane into the lower half-plane for s>=2. For s=1 the numerator is zero.

In the weighted length model of (6), the extra weight \(a+\sum_{\rm old} l_i\) changes the multiplier to
\[
 W_s(x_0,x_1)
 =a C_s^{(m)}(x)+x_0 C_{s-1}^{(m+2)}(x)+m_0 C_{s-2}^{(m+2)}(x).
\]
Indeed the old-length derivative of the generating function contributes \((x_0 u+m_0 u^2)/(1-u^2)\). Rotate the two inputs: \(Q_s(v_0,v_1)=i^{-s}W_s(iv_0,iv_1)\), \(v=v_0+v_1\). Using (12), for s>=1,
\[
 Q_s=P_{s-1}^{(m+2)}(v)
 \left[
 v_0+\frac{a}{s}v-
 \left(m_0+\frac{am}{s}\right)
 \frac{P_{s-2}^{(m+2)}(v)}{P_{s-1}^{(m+2)}(v)}
 \right]. \tag{13}
\]
If both v_0,v_1 have positive imaginary parts, then so does v; the prefactor is nonzero and the bracket has strictly positive imaginary part. Here a,m_0>=0, and the final negative multiple of the adjacent ratio has nonnegative imaginary part. Thus Q_s is real stable. At s=0 the symbol is the constant a (a zero transition is excluded). For r=0 the unweighted symbol is simply the real-rooted P_s^{(m)}(v). The same proof even allows nonnegative length weights \(a+\sum_g\alpha_g\sum_{i\in g}l_i\) on any number of slot groups: the bracket is \(\sum_g\alpha_g v_g+(a/s)\sum_g v_g-(\sum_g\alpha_g m_g+am/s)P_{s-2}/P_{s-1}\), which is stable whenever the weight is not identically zero.

### 8.3. Apply the symbol to real trigonometric polynomials

Before flips, appending r independently randomized opposite pairs multiplies F_j(w) by (1-w)^r. Use separate angle variables theta_0,theta_1 for the old and new factors. On \(e^{-ij\theta_0/2}w_0^k\), the operator \(4i\partial_{\theta_0}\) acts by \(2j-4k=x_0\); similarly for the r new pairs. The weighted multiplier depends only on k and the selected-pair count among the new slots, not on their identities. Therefore after multiplying by the fixed nonzero normalization factor of the transition, the output real trigonometric polynomial is exactly
\[
 Q_s(4\partial_{\theta_0},4\partial_{\theta_1})
 [f_j(\theta_0)g_r(\theta_1)]\big|_{\theta_0=\theta_1=\theta}, \tag{14}
\]
where \(g_r(\theta)=i^{-r}e^{-ir\theta/2}(1-e^{i\theta})^r=(-2)^r\sin^r(\theta/2)\). The scalar phases cancel because n_new=n_old+r+s. Formula (14) is an algebraic identity also for arbitrary palindromic parity input polynomials: the Cayley coefficients transform by the same count-dependent length multipliers. For r=0 use P_s(4D) directly.

We use the standard multivariate Hermite--Poulain/Lieb--Sokal stability preserver: if Q and H are real stable polynomials, then Q(partial)H is real stable or identically zero. See Lieb--Sokal (1981) and the formulation in [Ravichandran, An analytical Lieb--Sokal lemma, arXiv:1704.06195](https://arxiv.org/abs/1704.06195). Positive scaling of derivative variables preserves stability of the symbol. By Section 8.1 both f_j and g_r, when the input slice is real-rooted, are locally uniform limits of real-rooted real polynomials. Products of such polynomials in independent variables are real stable. Apply the stable constant-coefficient differential operator (13) and then set the two variables equal, preserving real stability or zero. The resulting univariate real-rooted polynomials converge locally uniformly to (14), since finite derivatives converge locally uniformly. The limit is not identically zero for a feasible transition with nonnegative nonzero input. Hurwitz's theorem gives absence of nonreal zeros. Section 8.1 converts this back to real nonpositive zeros of the output slice. Starting with x, induct over any specified birth history. This proves Theorem C. The [strict differential lemma in the rank-marginal companion](rank-marginal-agent23.md#strict-conditional-preservation) strengthens the statement: every strictly negative root of a fixed feasible birth-history slice is simple. Roots at zero and degree drops may still occur.

The polynomial recurrence (12), interlacing sign proof, and exact weighted-composition identity constitute the all-size argument; no finite empirical stability test is assumed.

### 8.4. Why summing histories is a genuine remaining difficulty

For eight distinct labels (each block has size one), write 1 for an X expansion and 0 for a T expansion. Both histories
\[
 (1,0,1,0,1,0,1,0),\qquad (1,0,0,0,0,1,1,1)
\]
are feasible and end at h=4. Direct singleton expansion, with multiplicity equal to the number of leaves of the chosen type, gives their unnormalized reduced rows
\[
 p(t)=1+76t+230t^2+76t^3+t^4,\qquad q(t)=384t^2.
\]
Both are real-rooted by Theorem C (or direct checking). But for all real t!=0,
\[
 \frac{p(t)+4q(t)}{t^2}=(t+t^{-1})^2+76(t+t^{-1})+1764>0,
\]
because the discriminant of the quadratic is -1280. The value at t=0 is 1, so this positive combination has no real roots. Hence the family of all conditional histories does not have the universal nonnegative-combination real-rootedness property. This is not a counterexample to the original equal-weight tree sum, which has its prescribed history weights.

[Exact regression](../sims/schett-conditional-check-agent23.py) independently verifies 2,600 multiplier recurrence equalities by direct binomial coefficient extraction and the two explicit rows by elementary singleton expansion; no floating-point root claims enter the proof.

## 9. Remaining gap

The conjecture is about *every* slice of *every* multiset. The proof covers all slices in a finite range and a uniform growing band near the highest slice, not the intermediate or lowest slices for arbitrary large multisets. The paired Fourier and hazard estimates prove the arbitrary-composition n^(2/3) band. The [rank-cone theorem](rank-cone-agent23.md) now additionally proves all h<=8 at every size and all slices through n=26, but these results do not reach all h=Theta(n). Section 8 proves real-rootedness of every conditional birth history but also disproves unrestricted compatibility of the histories. The exact weighted sum over histories remains the core open step. Seek compatibility with the actual coefficients, or a more refined family of interlacing polynomials that survives summation. The recent Schubr preprint's abstract already claims several special families and a closed insertion formula; no novelty claim is made for those. Neither the finite census nor the partial analytic range should increment the verified-original-problem count. Request independent review of the new arbitrary-composition theorem and the explicit computations.
