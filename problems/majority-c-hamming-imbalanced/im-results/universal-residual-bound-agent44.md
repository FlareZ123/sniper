# Universal residual volume bound and binary-tail packing correction

Agent 44, 2026-12-01. This strengthens the binary and mixed-short results, and resolves every residual threshold through six. Mathematical proof uses the classical Lindsey edge-isoperimetric theorem and elementary new lemmas; independent persistent-identity review and novelty remain pending. No additional original-problem count.

## Setting and theorem

Use the established greedy decomposition D=S+h-1, A=product of the saturated factor sizes, with long residual factors of orders >=h and product L=ph+r, 0<=r<h. The short product J has factors of orders 2<=d_i<h, order N, regular degree Delta. Let P(D) be the maximum class count for internal minimum degree D. Let F_J(j) be the greedy minimum induced size for degree j, and R=K_r square J for r>0 (delete K_1). Define mu=F_R(h-1) when a=h-r<=Delta.

**Universal upper bound:** if r=0 or a>Delta, P=pN. Otherwise

       P <= pN + floor(rN/mu).                       (U)

For r=h-1 this follows from the earlier matching theorem; the new proof covers 1<=r<=h-2. The collinear-hole construction always gives the lower bound pN+nu(R,h-1), where nu is the maximum number of disjoint induced subgraphs of minimum degree h-1 in R (a packing, not necessarily a partition). In particular (U) is exact whenever the greedy volume bound is attainable as a residual packing.

**Binary/ternary theorem:** if all factors of R have order <=3, then the bound (U) is exact for every h and dimension. This includes arbitrary mixtures of binary and ternary short axes, not just small thresholds.

**Binary-tail correction near the maximum:** assume h>=5 and the largest factor of R is ell=h-2. Write J=J0 square Q_t, with every factor of J0 of order >=3. Put N0=|J0|, M=rN0/ell, M=3b+s, 0<=s<3. Then

       P <= pN + b*2^t + floor(s*2^t/4).             (B)

This is exact when r != 2, and also when r=2 and (N0/ell mod 3) is 0 or 1, or t<=1. If r=2 and N0/ell=3c+2, the proven lower bound is pN+(2c+1)2^t; (B) leaves at most floor(2^t/4) additional colors. All these quantities are integers.

Together with the earlier matching regime (largest R factor h-1) and the no-short theorem, these results solve every residual h<=6 in arbitrary dimension. For h=6, the only nontrivial branch with largest R factor 4 falls under (B); J0 factors are 3 or 4, so the exceptional remainder 2 cannot occur.

## 1. Slice costs and charging

We use the earlier sharp greedy minimum-size function. View the original graph as layers indexed by J. Let p-l_y be the number of colors confined to layer y (l_y>=0). For each cross color, let Y subset J be its support, d_y its induced support degree, and w_y its actual slice size divided by A. The available total cross weight in layer y is at most r+h l_y. A slice has internal degree at least D-d_y, hence w_y>=f(d_y), where f is the positive nonincreasing convex normalized greedy size function for saturated+long axes. It is h-x on [0,h-1]; successive affine segments remove saturated capacities n_i-1, starting at f value v and ending at v/n_i; after that it is constant 1/A. All breakpoints are integers.

Any cross color has total weight W=sum w_y>=2(h-1): if tau>=2 symbols are occupied on a varying short axis, slicing along it gives W>=tau(h-tau+1)>=2(h-1), by the sharp greedy minimum-size theorem and tau<=h-1. Let a=h-r>=2. Call a support vertex low if d_y<a, high otherwise. Low slice weight is at least r+1. Thus zero-loss layers have only high incidences.

Call a cross color bad if its low-incidence weight is at least h+r. Assign unit charge to each bad color, proportional to its actual low weights. Per layer this charge is at most the low weight divided by h+r, hence is <=l_y (and zero at l_y=0). If every nonbad color has W>=C>=h+r, assign those colors unit charge proportional to all their weights. The combined per-layer charge is <=l_y in positive-loss layers, <=r/C in zero-loss layers. Subtracting sum l_y from the cross-color count gives gain <=floor(rN/C). We will show C=mu works.

## 2. One-low lemma for arbitrary Hamming products

**Lemma.** A nonempty induced subset Y of any clique product, containing a vertex of degree at least a and at most one vertex of degree below a, has |Y|>=F_J(a).

Proof by induction on a (all dimensions simultaneously). For a=1, a high vertex already needs two vertices. If no low vertex, the greedy minimum-size theorem applies. Suppose a>=2 and v is the unique low vertex. If v has no high neighbor, remove v and apply the minimum-size theorem to the high set. Otherwise choose a high neighbor u, differing from v only in coordinate i. The high set must vary in another coordinate j!=i: otherwise all high vertices and v lie on one i-line, a clique whose vertices have equal induced degrees, contrary to the unique low. (A single high vertex is also impossible for a>=2.)

Slice on j. Every occupied slice contains a former high vertex because v shares its j-symbol with u. Let tau>=2 be the number of occupied symbols. If tau-1>=a then the size is at least tau>=a+1>=F_J(a), since the axis has capacity a. Otherwise set a'=a-tau+1, 1<=a'<a. In each slice all former high vertices retain degree at least a', so the slice has at most one low vertex at threshold a' and a high vertex. Induction gives size at least F_{J without j}(a'). Summing gives tau F_{J without j}(a')>=F_J(a) because adjoining factor tau is a feasible greedy-size product. This proves the lemma.

## 3. Exact lex edge bound and the small-support deficit

We invoke J. H. Lindsey II, *Assignment of Numbers to Vertices*, American Mathematical Monthly 71(5), 508–516 (1964), DOI https://doi.org/10.1080/00029890.1964.11992272. The edge-isoperimetric theorem for Cartesian products of complete graphs says that initial segments in lexicographic order, with largest factors changing fastest, maximize the number of induced edges at fixed size. See also M. C. Azizoglu and O. Egecioglu, *Extremal Sets in Hamming Graphs*, SIAM J. Discrete Math. 17 (2003/04), pp. 219ff., https://sites.cs.ucsb.edu/~omer/DOWNLOADABLE/SIDMA_hamming04.pdf, discussion preceding Theorem 1.2 (the Lindsey result concerns ordinary edge boundary, distinct from that paper's dimension-normalized boundary). Since the graph is regular, boundary minimization is equivalent to internal-edge maximization.

Let E(m) be the induced edges in that initial segment. Number vertices from zero in mixed radix, largest factors least significant. Each vertex contributes the sum of its digits as edges to preceding vertices, so E(m) is the corresponding digit-sum prefix. The initial segment of size F_J(j) is exactly a greedy box of degree j. For 0<m<F_J(a), the initial segment lies within the degree-a greedy box; hence

       a m - 2 E(m) >= a.                            (1)

Indeed the left side is its edge boundary inside this box, and the box has edge connectivity a. The elementary disjoint-coordinate-path proof of vertex connectivity for clique products is in mixed-short-axes-agent44.md: for two endpoints at distance k, k cyclic coordinate-change paths and one path for each alternative off-endpoint coordinate-symbol pair give a internally disjoint paths. Thus any nontrivial edge cut has at least a edges (the paths are also edge-disjoint).

Suppose a cross support has m<F_J(a) and contains a high vertex. The one-low lemma forces at least two low vertices, say b>=2. Its total degree is <=2E(m), while high vertices contribute at least a(m-b). Consequently its total actual low weight satisfies

       W_low >= h b - sum_low d_y
             >= a m - 2 E(m) + r b
             >= a + 2r = h+r.

Thus it is bad. If the support contains no high vertex, all weight is low and W>=2(h-1)>=h+r, also bad. This completely handles small supports, without a conjecture about the exact number of low vertices.

## 4. Large-support cost

For consecutive greedy box sizes F_J(j), F_J(j+1), define B(m) as the affine interpolation of the exact edge counts j F_J(j)/2 and (j+1)F_J(j+1)/2. Then E(m)<=B(m). To see this, write F_J(j)=k M, where M is the product of already full factors and the next factor has k symbols currently used, 1<=k<its order. The degree of the full M-box is j0=j-k+1. For m=kM+u, 0<=u<=M, the lex segment has k full slices plus one partial slice of size u, with precisely k u cross edges to full slices. Its partial slice has at most j0 u/2 internal edges because the M-box is j0-regular. This gives exactly the claimed affine upper bound.

For any support of size m>=F_J(a), convexity/monotonicity of f and Lindsey's inequality give

       W >= m f(average support degree) >= m f(2 B(m)/m).

On each interval between consecutive greedy sizes, x=2B(m)/m ranges between j and j+1; f is affine there because its breakpoints are integral. Thus m f(2B(m)/m) is itself affine in m. It suffices to check endpoint values F_J(j)f(j), all j>=a.

For a<=j<=h-1, the value is (h-j)F_J(j)>=mu: take a clique of size h-j<=r in the residual hole axis times the degree-j greedy box in J. This is feasible at degree h-1 in R, and the sharp greedy minimum size in R is mu.

For j>=h-1, the value does not fall below F_J(h-1). Here is a direct proof on each segment of f removing a saturated factor of order n>=h. Start at its first degree j0, with f value v, and write f(j0+u)=v(n-u)/n, 0<=u<=n-1. The greedy short size F_J(j0+u) first increases an already partial factor k to k+u until it is full. Since that short factor's order is below h<=n, u<=n-k, and
       (k+u)(n-u)/(kn) >= 1.
After each full short factor is reached, the next factor starts at size one, and the remaining linear f factor has the form (n'-v')/n' for 0<=v'<=n'-1. The ratio (1+v')(n'-v')/n' is at least one throughout. Restart at each next short factor and at each saturated-removal breakpoint. Therefore the product never falls below its value at the start of the saturated-removal segment; after all such segments f is constant. This argument also holds for a final truncated short degree range. If J can reach degree h-1, F_J(h-1)>=mu since R contains J. Otherwise there is no endpoint j>=h-1 to consider.

All endpoints are therefore at least mu, and so is W for every large support. Combining with Section 3, every cross color is either bad or has W>=mu. The residual R has no factor of order h; its minimum degree h-1 size is at least 2(h-1), hence mu>=h+r when a>=2. The charge argument yields (U). If r=0 or a>Delta, the earlier volume or all-low argument gives baseline only.

## 5. Residual attainment, in particular binary/ternary profiles

Use the collinear-hole packing from the general threshold theorem: every long layer has p disjoint h-cliques and r collinear holes, each in a first-axis fiber with a local clique available for absorption. Copy it across J. The residual graph is exactly K_r square J. Any min-degree-(h-1) packing there extends to a full partition by absorbing unused holes into their local cliques and adjoining all saturated factors. This proves the general lower bound.

For R consisting only of factors 2 and 3, the greedy threshold h-1 either fully saturates an initial prefix, or additionally uses two symbols of a ternary factor. In the first case full prefix fibers tile the graph, attaining the volume bound. In the second, pair consecutive vertices of a Hamilton path in the remaining product (recursive snake); their edges times the full prefix give minimum-size boxes and leave at most one prefix fiber unused. This attains floor(rN/mu). Factors of size one are harmless. Thus the binary/ternary theorem is exact at all thresholds.

## 6. Binary-cross dichotomy near largest residual size h-2

Let every short size and r be <=ell=h-2, with h>=5. Consider any cross color spanning an actual binary short coordinate. We may assume all colors connected: splitting disconnected classes preserves minimum degree and increases the count. We claim the color is bad or W>=4ell.

Split into the two binary-coordinate sides. If each side varies another short coordinate, slice that side along such an axis with tau>=2 occupied symbols. Vertices lose at most one binary neighbor and tau-1 neighbors along the other axis; the greedy bound gives side weight >=tau(h-tau)>=2(h-2), since 2<=tau<=h-2. Both sides together cost >=4ell.

Otherwise one side is confined to a single other-short tuple y0. Its weight is at least h-1. If the other side has an axis with tau>=3 occupied symbols, at most one of those tau slices can receive any binary cross neighbors (the one matching y0's symbol). All others have slice minimum size A(h-tau+1), and the possible exceptional slice A(h-tau). The other side therefore costs at least tau(h-tau+1)-1. For 3<=tau<=h-2 this is at least 3ell-1. The total is at least 4ell.

In the remaining case every other short coordinate in the larger side has at most two occupied symbols. Connectivity ensures y0 occurs there too (a binary crossing edge exists), so the entire short support embeds in a binary cube. Use Sections 3–4 in that restricted product: either bad or weight >=r*2^a, where a=h-r (if a exceeds the cube degree all incidences are low). For 1<=r<=h-2, r*2^(h-r)>=4(h-2), since successive increases in a from two multiply (h-a)2^a by at least one. This proves the dichotomy.

## 7. Two-tier integer packing bound

Assume ell=h-2 occurs as a factor of R. Let C=3ell and E=4ell. Every nonbad cross color confined to a binary layer has cost >=C: by Section 4 the residual greedy size is at least C (all factors <=ell, degree h-1=ell+1). Every nonbad color crossing binary layers has cost >=E by Section 6.

Charge each bad color once, distributed proportionally to its low weights as in Section 1. In binary layer z, let lambda_z be the sum of original single-layer deficits l_y minus the bad charges there. It is nonnegative, and the sum over z is total original deficit minus the number of bad colors. Bad weights used in z are at least h times their charges, so the remaining capacity for good colors in z is at most rN0+h lambda_z. Let b_z count good cross colors confined to z, and W_z be the total slice weight of the good colors crossing binary layers. Then

       C b_z + W_z <= rN0 + h lambda_z.

Write rN0=C b+ell s (s=0,1,2). We claim

       b_z - b - lambda_z + W_z/E <= s/4.

From the capacity bound the left side is <=s/4+(b_z-b)/4-(1-h/E)lambda_z. If b_z<=b this is immediate. Otherwise m=b_z-b is a positive integer; C m<=ell s+h lambda_z implies h lambda_z>=ell m, and (1-h/E)ell/h>=1/4 since ell>=h/2. This proves the claim. Sum over 2^t layers. Each good crossing color contributes at least one to sum W_z/E, while sum lambda_z accounts for the deficits minus bad colors. Rounding the integer total yields (B).

For construction fix a full factor ell in R. The remaining threshold is two. If the remaining nonbinary factor product is M (all orders >=3, except K_1), and there are t binary axes, the already-proved binary-short formula at threshold two gives b 2^t+floor(s 2^t/4) disjoint minimum-degree-two classes: pack long triangles and use leftover one-point square subcubes or two-point edges across binary layers. If there are no long factors (M=1), use disjoint binary squares directly. Taking the product with the fixed ell factor yields the desired classes of degree h-1.

If r=2, the hole axis itself is an extra binary factor in the residual tail, though it is not an actual short axis for the upper proof. Let N0/ell=3c+u. The construction now yields 2^(t+1)c+floor(u*2^(t+1)/4). For u=0,1 this equals (B); for u=2 it is (2c+1)2^t, leaving the stated upper gap if t>=2. No claim is made for that gap. All h=6 profiles are exact because the nonbinary orders under this branch are 3 or 4, whose products are 0 or 1 modulo 3.

## 8. Reproducibility and next obligations

Run ../sims/residual_packing_check_agent44.py. Exact finite checks: 445,458 universal cost cases, 4,345 lex edge inequalities, 20,118 one-low cases, 43,392 exact large-support Jensen regressions, 291,034 binary-cross dichotomy cases, and 305 direct full partition constructions (303 attaining the stated upper bounds; two intentional r=2 exceptional gaps). These tests do not substitute for the proofs.

The universal upper bound does not solve all profiles: residual packing can be less than the volume bound, e.g. K4 square K4 square Q4 at degree five. Formula (B) repairs that particular kind of deficit and all h<=6 cases. The important unresolved question is whether P=pN+nu(K_r square J,h-1) always, and whether nu has an exact recursive greedy packing formula. In particular the r=2 exceptional case of (B), and higher residual thresholds with other short alphabets, require packing-sensitive arguments. No original-solution count increment.
