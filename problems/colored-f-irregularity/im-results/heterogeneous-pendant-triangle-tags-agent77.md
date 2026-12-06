# Removing the pendant-triangle obstruction when every color sees degree two

Agent77 — issue #4033, run agent77-d9-directed-2026-12-06T02:27:14.076Z-spectral, 2026-12-06 UTC. Author-level analytic partial result for Dovzhenok [arXiv:2612.05704v1](https://arxiv.org/abs/2612.05704), Problem 1(1),(3), strict-palette version. Builds on A81's [sparse tags](tag-codes-agent81.md) and A77's [multistage theorem](multistage-triangle-free-tags-agent77.md), exact blob d39cd74a46dbb82e3ebf33310dcb879f4785d670. New mechanisms: smaller fibers for the problematic colors; a growing integer slope, with color-dependent normalization; balanced codes excluding near-colliding scores rather than merely identical words; simultaneous generic separation of tag spectra even when their asymptotic scales overlap; termwise replacement bounds for all multiple-tag errors. Independent review and external priority pending. No new complete-original count.

## 1. Statement

Let F be a connected totally vertex-and-edge-colored simple graph, or weakly connected totally colored orientation, of order k>=4 and minimum underlying degree at least two. Suppose that **for every actual vertex color c there is a source vertex x of color c adjacent to a source vertex y of underlying degree two**. There is no restriction on the location of such an incidence: in particular, all its occurrences for a color may be pendant triangles.

Then F has connected strict-palette hosts of unbounded order with all literal non-induced F-copy degrees positive and pairwise distinct; their minimum copy-degree tends to infinity. The underlying degree, adjacency, triangle and connectedness conditions always refer to the undirected graph. All color and arc requirements are retained.

The additional class beyond the prior multistage theorem is nonempty even among noncores: take a path of three red centers and attach one blue-blue pendant triangle to each center, all edges the same color. Red fails the old witness condition; blue satisfies it; the two end triangles and centers can be folded together. There is no universal vertex. More generally one may use arbitrary connected cores of red vertices with attached pendant triangles whose peripheral colors occur also in other parts, provided every actual color has the stated degree-two incidence. The claim here is an extension of the earlier sparse-tag hypothesis, not a claim that every illustrative example was previously unsolved by every other construction.

Call a color *bad* if every incidence x~y with color(x)=c and deg(y)=2 belongs to a pendant triangle at x, i.e. the second neighbor z of y is adjacent to x and has degree two. All other colors are *good*. Since F is connected and k>=4, in such a pendant triangle x has degree >=3. Consequently both peripheral colors are good: at z, the incidence with y has second neighbor x of degree >=3, and symmetrically at y. This elementary observation is the key to shrinking the bad-color bulk fibers while leaving the leading degree-two signals large. A bad color may also appear at other vertices; we do not require its entire color class to consist of high-degree centers.

If there are no bad colors, the earlier theorem already applies. The proof below also works in that case.

## 2. Template and polynomial data

Write A for the order of the colored automorphism group of F. A literal copy consists of its vertices and required colored edges/arcs, so it has exactly A embeddings.

Use the finite block template R of the earlier theorem. To construct it, take independent generators for each pair (source role, layer in {1,2}) and a finite group with no nonempty reduced word of length <=6 equal to the identity (extend each partial right multiplication on the finite set of reduced words of length <=6 to a permutation). Blocks have indices (layer, group element), vertices have indices (actual color, group element), and the vertex of a block in a source role is the group element multiplied by the corresponding layer-role generator. Insert precisely the colored edges/arcs of F in each block. Restrict to a connected incidence component. Each vertex occurs twice in every source role of its own color. The block incidence graph has no cycles of length four or six: any such cycle would give a nonempty reduced relation, since successive distinct block incidences use distinct generator labels (cancellation would require the same layer and same role at the same vertex, hence the same block). Thus blocks intersect in at most one vertex, their induced graphs are exactly F, and an external vertex has at most one underlying neighbor in a block. If two blocks S,T meet at i, a vertex of T minus i has no neighbors in S minus i, since such an edge through a third block would give an incidence six-cycle. All edges lie in blocks.

Index the m vertices of R by l=1,...,m. Put b_l=1 for bad colors and b_l=0 otherwise, and let s_i be the minimum underlying degree of a source role of the color of i. Throughout all sums over phi are over the colored homomorphisms F -> R; no injectivity in R is assumed.

For variables W_l>0 define the homogeneous polynomials
```
U_i(W) = (1/A) sum_{phi,x: phi(x)=i} prod_{v != x} W_{phi(v)}
V_i(W) = same sum restricted to deg(x)=s_i
P_{i,l}(W) = (1/A) sum_{phi,x~y~z: phi(x)=i, phi(z)=l,
                            z!=x, deg(y)=2}
                    prod_{v notin {x,y,z}} W_{phi(v)} .
```
They have nonnegative coefficients. U_i,V_i and J_i=sum_l P_{i,l} are positive on the positive orthant, using template blocks and the assumed degree-two incidence for every color. U_i,V_i have degree k-1; the P have degree k-3.

Two useful witness properties:

* For i!=j, choose a block S through i in a minimum-degree source role and not containing j. Such a block exists using the two copies of that role, which intersect only at i. The squarefree monomial over S minus i appears in V_i and U_i, but in no rooted homomorphism monomial at j: all other source positions would map bijectively to S minus i, whereas j has at most one neighbor there and F has minimum degree at least two. Thus V_i,V_j are nonproportional. This witness remains absent at j even if its rooted homomorphisms are given different positive weights depending on source root degree.
* For good i the nonzero P_{i,l} are not all proportional. Choose a good witness x~y~z with deg(y)=2, and two blocks S,T through i in role x. Let j,l be the images of y,z in S and l' the image of z in T. The squarefree monomial M over S minus {i,j,l} occurs in P_{i,l}; P_{i,l'} is nonzero. If M occurred in P_{i,l'}, all source positions other than the marked x',y',z' map bijectively to S minus {i,j,l}, and x' maps to i. If x,z are nonadjacent, l' has no neighbors in S, including i, whereas z' has a neighbor other than y', a contradiction. Otherwise x,z are adjacent and deg(z)>=3. Since l' has no neighbors in S minus i, z' has degree exactly two with other neighbor x'; y',z' form a pendant triangle. Deleting them removes exactly three underlying edges, but the remaining injective image lies in S minus {j,l}, which has lost at least four edges. This is impossible. Hence M is absent from P_{i,l'}. For bad i, on the other hand, P_{i,l} is identically zero whenever b_l=1, by the peripheral-color observation in Section 1.

Choose fixed positive integer slopes a_l so that sum_l a_l P_{i,l} is not proportional to J_i for every good i. For each such i the excluded vectors are a proper linear subspace by the witness property; finitely many proper linear subspaces do not cover the positive integer lattice (take a product of nonzero linear equations vanishing on them).

We shall use the following elementary genericity observation. If polynomials G(t,w),H(t,w) are positive for t>0,w>0, and their ratio is nonconstant in w at t=1, then for some coordinate a the polynomial
```
(∂_a G) H - G (∂_a H)
```
is nonzero. Its first nonzero coefficient in t is a nonzero polynomial in w. On a sufficiently small closed positive rectangle K of nonzero volume, avoiding that coefficient's zeros, the absolute value of this numerator is bounded below by a positive constant times t^e for all sufficiently small t, where e is its first exponent. We can do this for finitely many ratios simultaneously by avoiding the product of those coefficient polynomials, then enlarging K slightly to K+ with the same strict properties.

Apply the observation to all distinct pairs V_i(t^b w)/V_j(t^b w), where (t^b w)_l=t^{b_l}w_l; and, for every good i, to
```
D_i(t,w)/J_i(t^b w),
D_i(t,w)=sum_l a_l t^{b_l} P_{i,l}(t^b w).
```
At t=1 nonconstancy was proved above. The t-degree of the derivative numerators is at most 2(k-1) for the first family and at most 2(k-3)+1 for the second. On the chosen K+, denominators are bounded above, and all positive homogeneous polynomials in question are bounded below by a constant times t to their degree (for D an extra t may be needed). Thus the first ratio has some coordinate derivative of absolute value >=c t^{2(k-1)}, and the second >=c t^{2k}, with constant sign on K+. All ratios and their first derivatives have upper bounds by fixed powers of t^{-1}. Every constant may depend on the fixed pattern and template, never on n.

## 3. Scales and exact margins

Set epsilon=1/1000, alpha=1/4-epsilon, beta=1/4+2 epsilon. Choose a sufficiently small fixed delta>0 below, and put
```
t=n^{-delta},    theta=1-2 beta-alpha-delta/4,
S=floor(n^theta),    L=nearest positive odd integer to n^alpha.
```
Thus 0<theta<alpha<beta<0.27. Choose a finite increasing sequence 0<beta_1<...<beta_q=beta, beta_{j+1}>2 beta_j, with B=sum beta_j>2 beta-delta/4. This is possible by taking a geometric ratio sufficiently close to 2 from above and a sufficiently long sequence; the sum tends to 2 beta in this limit. Let L_j=floor(n^{beta_j}). The two fine stages have sizes L and cL, c=3. In particular
```
B+2 alpha>1,              B+alpha+theta>1-delta/2,
2 beta+alpha+theta=1-delta/4<1,
theta+3 alpha<1-5 epsilon,
2 theta+2 alpha<1-7 epsilon,
theta+2 alpha<1/2+1/4.
```
The last three strict inequalities have slack independent of small delta (the exact left sides are 1-6 epsilon-delta/4, 1-8 epsilon-delta/2, and 3/4-5 epsilon-delta/4).

We use weights w in K, chosen later, and round each n t^{b_l} w_l to the nearest positive multiple of cL, denoted N_l. Write w'_l=N_l/(n t^{b_l}). Then w' lies in K+ for large n, N_min=min N_l=Omega(nt), N_max=O(n), and ||w'-w||=O(L/(nt)). In each role l prescribe the following label class sizes, with every coordinate's margins summing exactly to N_l.

For coarse stage j, use the ideal real margins
```
d^0_{l,j,h}= (N_l/L_j) (1+eta (h-(L_j-1)/2)/L_j),
0<=h<L_j,
```
where eta=1/10. Round each down and add 1 to an arbitrary number of entries to restore the sum; each error is at most 1, all margins positive, adjacent gaps Omega(N_l/L_j^2) uniformly. This direct rounding, not rounding the slope first, is important in the tag spectrum argument.

For fine stages g=1,2, let L_1*=L, L_2*=cL and take integer slopes
```
A_{l,1}=1,  A_{l,2}=floor(S a_l t^{b_l}),
d_{l,g,h}=N_l/L_g*+A_{l,g}(h-(L_g*-1)/2).
```
All slopes positive for large n; margins are positive integers, sum to N_l, and uniformly equal N_l/L_g* times 1+O(S L^2/(nt)). Every stage has d_{l,g,h}=Theta(N_l/L_g) with constants independent of n (write L_g for its size, including cL).

The smallness conditions on delta used below depend only on k and finitely many fixed polynomial-degree bounds, not on beta_1. This point matters because beta_1 must be very small to achieve the capacity inequality. We will not assume that t-decay is slower than the first coarse stage. For clarity, one can take delta arbitrarily small after fixing k, the constants M=2k, d=k-1, K0=10k, D0=(d(K0+1)+4), and the generic rectangle. All inequalities of the form n^{-fixed positive slack} t^{-C}=o(1) below then hold for the finitely many fixed exponents C. The coarse comparisons will be termwise and require no smallness relative to beta_1.

## 4. Host and replacement bounds

For each role l create N_l bulk vertices, with the full colored blowup of R on bulk roles. Assign to each bulk vertex one digit in each of the q+2 stages, with the prescribed margins. For each template role j, stage g, and its label h create a tag T_{j,g,h} of the actual color of j. Tags are independent. If i~j in R, join T_{j,g,h} to precisely the bulk vertices of role i with digit h at g, preserving edge label and direction. The projection of the host to R is a colored homomorphism. Each bulk vertex has at most Q=m(q+2) tag neighbors, independently of n.

We repeatedly use a termwise *replacement bound*. Fix marked source positions for a root (bulk or tag) and, when needed, a specified incident tag with its required root edge. Count injective embeddings with these fixed vertices, optionally excluding another specified bulk vertex, and with a prescribed nonempty subset of other source positions mapped to tags. Those other tag positions are independent in F. Replace each by a distinct bulk vertex of the same role. All its original neighbors are bulk positions which stay fixed, so the full bulk blowup supplies all required edges; any fixed tag has no required edge to these replaced positions. There are at least (N_min-k-2)^a choices for a replaced positions. Conversely, for a resulting embedding and the same marked positions, each original extra tag has at most Q choices, using any one of its unchanged bulk neighbors (F has no isolated vertices). Thus the original count is at most (Q/(N_min-k-2))^a times the corresponding count with no extra tags. Summing over the finitely many subsets and source markings gives an O(1/N_min) relative bound for the total extra-tag contribution compared to the appropriate no-extra-tag count. This applies with any fixed homomorphism into R as well; exclusions of the other root are preserved by replacement. Dividing by A gives the same bounds for literal counts. It does not require independence of digits across stages, any joint-class bound, or injectivity of projected homomorphisms.

For a bulk root of role i, the no-tag degree is the falling-factorial version of U_i(N); all tag contributions are O(1/N_min) relative to it. For a fixed tag at role i with neighbor margins d_l in adjacent roles, its one-tag degree is exactly
```
T_i(d;N)=(1/A) sum_{phi,y:phi(y)=i}
                  prod_l (d_l)_{a_l'} (N_l-a_l')_{b_l'},
```
where a_l' counts neighbors of y mapped to l and b_l' counts remaining source positions except y. The sums of these counts are deg(y) and k-1-deg(y); (x)_p is the falling factorial. The formula chooses neighbors first, then all remaining bulk positions injectively. All other tags contribute O(1/N_min) relative to this count, by replacement. We use a_l',b_l' only for these multiplicities, not for the fixed slopes or the bad-color indicators.

For distinct bulk roots u,v of the same role i, copies containing both cancel. Swapping the two roots matches copies containing exactly one unless a REQUIRED edge/arc to an asymmetric tag changes its validity. Non-induced copies with an asymmetric tag but no such required edge still match. No-tag copies match exactly. For a tag at role j adjacent to u and not v, the one-tag contribution with their required edge, excluding v, is
```
E_{i,j}(d;N)=(1/A) sum_{phi,x~y:phi(x)=i,phi(y)=j}
        prod_l (d_l-[l=i])_{a_l'} (N_l-2[l=i]-a_l')_{b_l'},
```
where a_l' now counts the neighbors of y other than x mapped to l, and b_l' all remaining source positions except x,y and those neighbors. Their sum r'=sum a_l'=deg(y)-1 is at least one; total degree k-2. The indicated subtractions exclude u, v and previously selected neighbors. Put E_i=sum_j E_{i,j}, using the same margin vector in all adjacent roles (nonneighbor coordinates do not appear in required neighbor factors). The exact one-tag root difference is the sum of E_i(d_{g,h_g(u)};N)-E_i(d_{g,h_g(v)};N) over differing digits g. All unmatched multiple-tag copies charge to a required root edge to one of at most 2Q asymmetric tags; replacement bounds this contribution by a constant times 1/N_min times the sum of the corresponding E terms.

## 5. Coarse comparisons without any minimum-stage restriction

In a summand of E_i with r' required neighbors besides the root, write M(N)=prod_l N_l^{a_l'+b_l'}. Uniformly on the margin ranges, that summand is Theta(M(N) L_g^{-r'}). At a coarse stage j its increase between consecutive digits is at least a constant times M(N) L_j^{-(r'+1)}: every d_l increases by Omega(N_l/L_j^2), and at least one required neighbor factor occurs. This follows directly by telescoping the products of positive falling-factorial factors. All summands increase, so no sign cancellation occurs. In a later coarse stage j'>j the whole summand is O(M(N) L_{j'}^{-r'}), hence little-o of that gap, since L_{j'}^{r'}/L_j^{r'+1}->infinity by beta_{j+1}>2 beta_j and r'>=1. Summing termwise gives the same dominance for the full E_i, even if a high-source-degree term with fewer bad-color factors dominates at a very early stage.

For the minimal r'=1 terms define, with homogeneous evaluation at N,
```
J_i(N)=sum_l P_{i,l}(N),    Q_i(N)=sum_l N_l P_{i,l}(N).
```
The latter equals the sum of the leading M(N) for these terms. In particular the coarse gap is at least c Q_i(N)/L_j^2. In a fine stage the whole E_i is O(Q_i(N)/L): the r'=1 terms have this bound, whereas r'>=2 terms contribute O(n^{k-2}/L^2) and Q_i>=c n^{k-2} t^{k-2}; choose delta so L t^{k-2}->infinity. Similarly the fine derivative in direction of slopes A_{l,2} is bounded by C (S/n) Q_i(N) throughout the fine margin box. Indeed the r'=1 leading derivative is sum_l A_{l,2} P_{i,l}(N), comparable to (S/n) Q_i(N) because A_{l,2}=Theta(S t^{b_l}), N_l=Theta(n t^{b_l}); higher r' terms have derivative O(S n^{k-3}/L), negligible relative to S n^{k-3} t^{k-2}. Falling-factorial corrections are negligible, uniformly. The direction of slopes 1 has derivative O(J_i(N)), which is O((S/n)Q_i(N)) since Q_i>=N_min J_i and S t->infinity.

Consequently the entire fine one-tag difference is O(S L Q_i(N)/n), little-o of the coarse gap by 2 beta+alpha+theta<1. The weighted slope normalization is essential: there is no n^delta loss in this coarse-vs-fine comparison, so the capacity slack delta/4 is sufficient.

If the first differing coarse stage is j, the multiple-tag error charged to any coarse stage j'>=j is little-o of the stage-j gap by replacement: termwise, the ratio is O(L_j/N_min). For fine charged stages the error is O(Q_i/(L N_min)), a ratio O(L_j^2/(L N_min)) to the gap, also tending to zero. Thus every such bulk-root pair is separated, no matter how small beta_1 is.

## 6. Fine-stage ratios and arithmetic score avoidance

For continuous N_l=n t^{b_l} w_l, define the exact derivatives at the mean margins
```
C_{i,g}(w,n)= sum_l A_{l,g} ∂_{d_l} E_i(N/L_g*;N),
rho_i(w,n)=C_{i,2}(w,n)/C_{i,1}(w,n).
```
Here the slopes are fixed integers at n, independent of w. Polynomial evaluation at real N is used only in the avoidance argument; actual counts use integer rounded N. Since r'=1 is the smallest source degree minus one, its derivative has leading polynomial P_{i,l}(N), independent of L_g*. All r'>=2 terms have an extra L^{-1}. More precisely, uniformly in C^1 on K+,
```
n^{-(k-3)} C_{i,1}=J_i(t^b w)+O(1/L+L/(nt)),
n^{-(k-3)} C_{i,2}/S=D_i(t,w)+O(1/L+L/(nt)+1/S).
```
To verify these bounds, expand each falling factorial into its leading monomial and fixed lower terms: mean neighbor variables are Theta(N_l/L), so lower terms give relative O(L/(nt)); after differentiation the r'=1 terms yield the marked-neighbor sum, and each higher r' term has L^{-(r'-1)}. w is bounded above and below, so the same estimate holds after one w-derivative of each finite monomial. Rounding A_{l,2}/S introduces O(1/S). Dividing by J_i>=c t^{k-3}, the ratios converge to D_i/J_i in C^1 up to errors bounded by a fixed power of t^{-1} times the displayed errors (e.g. t^{-4(k-3)} suffices for the division). Choosing delta sufficiently small, these errors are o(t^{2k}). By Section 2, for every good i, rho_i has a coordinate derivative of absolute value >=c S t^M, M=2k, with constant sign on K+. Its C^1 norm is O(S t^{-C}) for some fixed C. Positivity gives
```
c S t <= rho_i <= C S  (all i),
c S   <= rho_i <= C S  (bad i),
C_{i,1} >= c n^{k-3} t^{k-3}.
```
For the stronger bad lower bound use P_{i,l}=0 at every bad l, hence D_i>=min a_l J_i. These inequalities and the derivative lower bounds persist at w' after rounding.

Choose w to avoid, simultaneously for all good i and integers (p,q') != (0,0), |p|<=L, |q'|<=cL, the inequalities
```
|p+rho_i(w,n) q'| < Delta,
Delta=lambda (S/L) t^{M+1},
```
with fixed small lambda>0. If q'=0 the condition is automatic. Otherwise a violating pair has |q'|<=C L/(S t). For fixed q'!=0 there are O(S |q'|+1) possible p over the range of rho_i. For each, the forbidden interval of rho_i has length 2 Delta/|q'|. The nonvanishing coordinate derivative and Fubini bound its bad volume by C Delta/(S |q'| t^M). Summing p and q' gives O(lambda) bad volume uniformly in n, including all finitely many good roles. Choose lambda so this is less than one quarter the volume of K. We shall also avoid tag collisions (Section 8), whose bad volume tends to zero. Rounding w to w' changes p+rho_i q' by O(S L^2/(n t^{C+1})), little-o of Delta because 3 alpha<1 and delta is sufficiently small. Hence actual integer N satisfies the good gap >=Delta/2.

For bad i no nonproportionality is required: after w' is fixed, demand that the code of role i never has a pair with all coarse digits equal and |p+rho_i(w',n) q'|<1. Section 7 proves such balanced codes exist. Use ordinary injective full words for good roles.

The exact fine difference is
```
C_{i,1}(p+rho_i q') + O(n^{k-4} S^2 L^2)
```
when the coarse digits agree. Indeed E_i has total degree k-2; all its second d-derivatives throughout the fine box are O(n^{k-4}), and the largest margin displacement is O(SL). Taylor at the mean for each digit yields the formula. Its error divided by C_{i,1} Delta is O(S L^3/(n t^{k-3+M+1})), tending to zero by theta+3 alpha<1 with fixed slack. For bad i divide by C_{i,1} instead and use 2 theta+2 alpha<1. The replacement bound handles multiple-tag contributions: each asymmetric tag is in a fine stage, so the error is O(Q_i/(L N_min))=O(C_{i,1}/(L t)). Dividing by the good gap C_{i,1} Delta gives O(1/(S t^{M+2})), tending to zero; for a bad pair use L t->infinity. This proves all fine-only root comparisons, with no joint-class or same-stage cancellation condition.

## 7. Balanced codes forbidding dangerous scores

Here is the finite marginal lemma used above. In N positions, independently permute distinct stubs in each coordinate, partitioned into prescribed label groups of sizes at most C N/L_g. The total number of coordinates is fixed. For a good role declare a pair of positions forbidden if their entire words are equal. For a bad role declare it forbidden if all q coarse digits agree and the two fine differences p,q' satisfy |p+rho q'|<1, with fixed c S<=rho<=C S, 1<<S<<L, fine alphabet sizes L,cL. (We may instead forbid <=1, with the same estimate.) For either event, its probability for any two specified positions, even conditioned on one specified stub in one coordinate at one of the positions, is bounded by
```
O(1/H_good), H_good=(prod L_j) L^2,
O(1/H_bad),  H_bad =(prod L_j) L S .
```
To see this, condition on the first word's labels (and if applicable its specified stub; reorder positions so it is first). The second label in each coordinate has conditional point probabilities O(1/L_g), by the upper margin bound and sampling without replacement; coordinates remain independent. Matching coarse labels costs O(1/prod L_j). For ordinary equality the fine choices cost O(1/L^2). For the bad score, once the first fine word is fixed, |p|<=L forces |q'|<=C L/S; for each q' there are at most three p satisfying the inequality. There are O(L/S) allowed second words, giving O(1/(LS)). No lower margin or pairwise joint constraint is needed for this estimate.

Turn each forbidden pair into the disjoint union of canonical events specifying the two distinct stubs in each coordinate at those positions, subject to the forbidden-label relation. Each canonical event has probability p_0=(N)_2^{-(q+2)}. Two canonical events are neighbors if they share a position or a stub in any coordinate. This is a lopsided dependency graph: forcing one canonical event by swapping each specified stub into its specified position sends uniform independent permutations to their uniform distribution conditioned on the event, and preserves every occurring canonical event disjoint in positions and stubs. Uniformity follows because each successive swap has a constant number of preimages; a nonneighbor's prescribed assignments cannot be disturbed. Therefore conditioning on avoidance of nonneighbors cannot increase a canonical event's probability.

The sum of probabilities of forbidden canonical events touching one specified position in a coordinate is O(N/H), by the pair probability bound and O(N) other positions. For a specified stub in one coordinate sum over O(N^2) position pairs; the stub occupies one of those positions with probability 2/N, and the same conditional bound applies. Again O(N/H). Each canonical event has only a fixed number of specified positions and stubs, so its neighbor sum is O(N/H). If N/H->0, the lopsided local lemma applies with x_A=2p_0: the product over neighbors of (1-x) is >=1-o(1)>1/2, implying p_0<=x_A prod(1-x). For completeness the standard induction bounds the probability of one event conditional on avoiding any subfamily by x_A, splitting into its neighbors and nonneighbors, using the lopsided bound in the numerator and the inductive conditional bounds for the neighbors in the denominator. The product of (1-x_A) over all events is positive, so complete avoidance has positive probability.

For good roles N=Theta(n), H_good=n^{B+2 alpha+o(1)}>>n. For bad roles N=Theta(nt), H_bad=n^{B+alpha+theta+o(1)}>>nt by Section 3. Thus both code assignments exist with all margins exactly realized; the bad condition also excludes identical full words. This is the source of the extra capacity: the bad score need only separate the smaller fibers, while the good fibers can use the whole two-dimensional alphabet and analytic ratio gap. All codes may be chosen independently by role.

## 8. Distinguishing the tag vertices: simultaneous finite-scale avoidance

The color shrinkage can make leading tag spectra of different roles overlap, particularly in the earliest coarse stages. It would be incorrect to assume a fixed relative ramp automatically separates them. We establish separation without a hypothesis delta<beta_1.

For a tag with index (i,g,h) define the continuous normalized homogeneous model H_{i,g,h}(w) as n^{-(k-1)} times the one-tag formula in Section 4 with falling factorials replaced by ordinary powers and with *ideal* real margins. At coarse stages use the formula d^0 of Section 3, with N_l=n t^{b_l} w_l, and at fine stages use the exact affine formula with integer slopes and this continuous N. Include a dummy bulk index (i,0) with model H_{i,0}=U_i(t^b w) and size L_0=1, exponent gamma_0=0. The number of indices is O(n^beta). For all w in K+, the ideal margins are Theta(N_l/L_g), and replacing them by actual rounded N and margins changes every factor by a relative O(n^{beta-1}/t) at worst: rounding N has relative O(L/(nt)), rounding a coarse margin at most 1 has relative O(L_g/(nt)), and all falling-factorial lower corrections are of this latter order. Multiple-tag replacement contributes relative O(1/(nt)). Thus for any actual vertex with that index, its degree equals
```
n^{k-1} H_{i,g,h}(w) (1+O(n^{beta-1}/t)),
```
uniformly in the codes. In particular H bounded above by a constant; the same bound applies at the bulk index. For a tag at stage size exponent gamma, using a minimum-degree template block gives
```
c t^{k-1} L_g^{-s_i} <= H_{i,g,h} <= C L_g^{-s_i}.
```
The analogous bulk inequalities have L_0=1.

**Distinct roles, small scales.** Set d=k-1, K0=10k, D0=d(K0+1)+4. Consider pairs of distinct roles whose two scale exponents are both <=D0 delta. These stages are coarse or bulk for delta sufficiently small; their models are polynomials of degree d in w. Each pair difference has at least one squarefree coefficient of magnitude >=c n^{-(d+D0 d)delta}: take the witness monomial from Section 2 at the first role, whose coefficient is at least c t^d L_g^{-s_i}, absent at the other role for any stage. The coarse label factor is bounded away from zero.

We use the elementary polynomial sublevel bound on a fixed rectangle K: for degree <=d, if a coefficient has absolute value >=a>0, then the volume where |P|<e is at most C (e/a)^{1/d} for e/a small. Proof: equivalence of norms on the finite-dimensional polynomial space gives a point w0 in K with |P(w0)|>=c a. On any ray from w0 within K (K convex), the restriction is a univariate polynomial of degree <=d on an interval of bounded length, with value >=c a at 0. If its sublevel set has length ell, choose d+1 points in it separated by at least ell/(2d+2); the Lagrange interpolation formula at 0 gives c a<=C e ell^{-d}. Integrate the resulting length bound in polar coordinates about w0 (the radial Jacobian is bounded on K). Constant polynomials satisfy the same statement with empty sublevel for small e/a.

Take e=n^{-1/2}. There are O(n^{2D0 delta}) such pairs. The sum of their bad volumes is at most a constant times
```
n^{2D0 delta} n^{-(1/2-(d+D0 d)delta)/d}=o(1)
```
for sufficiently small delta. Thus all their model differences can be made >=n^{-1/2}. The actual absolute normalized error O(n^{beta-1}/t) is little-o of this. This covers bulk-role comparisons as well as very early tag stages. If one exponent is <=K0 delta and the other >D0 delta, the displayed scale inequalities separate them directly: even with s_i<=d and s_j>=2, the exponent gap exceeds d delta. All pairs involving the dummy bulk index are covered by these two arguments.

**Distinct roles, large scales.** It remains to compare pairs of distinct roles with both scale exponents gamma>K0 delta. For a coarse stage write f=1+eta(h-(L_g-1)/2)/L_g, and for fine stages f=1. Uniformly in C^1 on K+,
```
H_{i,g,h}=L_g^{-s_i} f^{s_i} (V_i(t^b w)+R_{i,g,h}),
||R||_{C^1} <= C (L_g^{-1}+S L^2/(nt)).
```
Indeed the minimum-root-degree terms give the leading expression; larger source degrees lose at least one factor L_g^{-1}. Fine affine perturbations are of relative O(S L^2/(nt)); the same bound holds after one w-derivative on the fixed positive rectangle, since the finite monomials have bounded degree and w bounded away from zero. For coarse stages the fine perturbation term may be omitted. Here L_g^{-1}=O(n^{-K0 delta}) and the other term decays with fixed positive exponent. As V_i>=c t^d and first derivatives bounded, dividing the two corrected polynomials changes the ratio and its derivative by at most C t^{-4d} max ||R||, which is o(t^{2d}) because K0>6d and delta is sufficiently small. By Section 2, for each distinct i,j, the corrected ratio has a coordinate derivative of absolute value >=c t^{2d}, with constant sign on K+.

The ratio H_{i,g,h}/H_{j,g',h'} is this corrected ratio times a positive scalar A_pair independent of w (the indicated size powers and label factors). The corrected ratio lies between c t^d and C t^{-d}. If A_pair lies outside [c' t^d,C' t^{-d}] with suitable fixed constants, the model ratio is uniformly bounded away from 1. Otherwise its same-coordinate derivative has absolute value >=c t^{3d}. Fubini and monotonicity bound the volume where the model ratio is within n^{-2/3} of 1 by C n^{-2/3} t^{-3d}. Summing over O(n^{2beta}) pairs gives o(1), since 2 beta<2/3 and delta can be chosen small. Actual relative error O(n^{beta-1}/t)=o(n^{-2/3}) since beta<1/3 and delta is small. This proves all distinct-role comparisons, even when gamma s_i and gamma' s_j happen to coincide. No separate generic exponent-avoidance assumption is required.

Together both tag bad-volume estimates tend to zero. Intersect their complements with the positive-volume good-ratio avoidance set of Section 6, choose w there, round N, and then choose the balanced codes of Section 7. All uniform estimates survive this order of choices.

**Same role.** For a fixed role, tags in different stages are separated by their margins: if the sizes have different exponents their ratio tends to infinity, uniformly across all adjacent roles; the two fine stages differ by the fixed factor c=3 up to 1+o(1). The positive homogeneous models have at least two neighbor factors in every summand, so these one-tag spectra are separated by a multiplicative factor bounded away from one, preserved by relative errors. The same-role bulk has larger degree because all tag margins are o(N_l). Within a role-stage, adjacent digits increase all margins. For the exact one-tag formula, every term has a required neighbor factor, so its relative increase is at least c/L_g at a coarse stage (margin increase Omega(N_l/L_g^2)), and at least c L/n at a fine stage (integer increase at least one, d_l=O(n/L)). Both dominate the replacement relative error O(1/N_min): L_g=o(N_min), and L t->infinity. Thus all consecutive tag degrees strictly increase, uniformly irrespective of codes.

This completes the comparison of tags, bulk roots of different roles, and tags with bulk roots. The remaining same-role bulk comparisons were proved in Sections 5–7.

## 9. Choice of small parameters and conclusion

For explicit consistency, the only estimates that use small delta are those with a fixed positive exponent slack independent of beta_1: positivity of margins (1-delta-2 beta>0), the polynomial approximation errors in Sections 6 and 8 (alpha, theta, 1-theta-2 alpha and 1-beta bounded away from zero), the Taylor errors (1-theta-3 alpha and 1-2 theta-2 alpha bounded below by fixed multiples of epsilon), the good ratio rounding and replacement errors (1-3 alpha, theta, alpha bounded away from zero), the small-scale union bound (choose 2D0 delta+(d+D0 d)delta/d < 1/(2d)), and the large-scale union bound (2 beta+3d delta<2/3, beta+delta<1/3). All exponents of t^{-1} in those estimates depend only on the finitely many polynomials of bounded degree; choose delta smaller than each positive slack divided by twice the corresponding exponent plus one. The coarse-vs-fine one-tag comparison with slack delta/4 uses *exactly* the weighted slope bound of Section 5, with no extra t factor. Later-coarse and early-coarse multiple-tag comparisons are termwise and require only strict doubling and L_j=o(N_min), not beta_1>constant*delta. Capacity follows independently from B>2 beta-delta/4. Thus there is no circular small-parameter requirement.

The bulk blowup of R is connected and every tag has positive margins in adjacent roles, so the whole host is connected. All colors and labels/directions come from F; every actual palette member occurs in its template blocks. Order tends to infinity, and all copy degrees are positive and tend to infinity uniformly: the least homogeneous tag bound is Omega(n^{k-1} t^{k-1} n^{-beta(k-1)}) and the least bulk bound at least as large, with vanishing relative errors. The proof counts literal copies throughout via the fixed factor A.

Combining this theorem with the prior A77 multistage theorem and A81's minimum-degree-three theorem leaves, among patterns of minimum underlying degree at least two, only those having **both** a bad color (all its degree-two incidences pendant triangles) **and** some actual color with no degree-two neighbor incidence. The latter colors have r_i>=2 in the prior notation. The present coarse-fine weighted dominance was specifically r'=1 at the minimal terms; the growing slope does not automatically dominate the mixed r_i>=2 comparison. Leaves also remain outside this proof. No full connected original is claimed. Independent review of the analytic proof, in particular the replacement inequality, dangerous-pair LLL and tag-spectrum avoidance, is requested. External priority assessment remains pending; prior uncolored connected and colored subclass results are credited as in the dossier.
