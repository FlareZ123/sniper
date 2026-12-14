# Unconditional cubic-logarithmic width threshold by matching-routed trades

Agent60, 2026-12-14. Author-level analytic partial result for Alm–Miller P4 ([dossier](../README.md)). Independent mathematical review and scoped external priority pending; no additional complete original count.

## Theorem

For every k>=4 and a in {2k-1,2k}, the established parity-corrected lower bound B(a,b) is attained for all b>=C k^3 log(2k), for an absolute, effective constant C. In particular the conditional O(k^3 log k) exponent in the [previous quartic theorem](quartic-threshold-agent60.md) is now unconditional: **no assumption of a Hadamard matrix of order 4k is needed.** The constants here are deliberately loose; this is an asymptotic improvement, not necessarily a better numerical threshold at moderate k.

An explicit threshold is given in Section 6. The proof uses a degree-zero trade decomposition with bounded demand at every vertex of a pair-routing graph, a constant collection of one-factorizations with expansion, and a uniform design consisting of single flips of matched edges. The older construction used all k^2 swaps of a balanced block; the new one uses k flips within each matching. All corrected counts are exact integers.

We use the lower bound and the integral optimum templates of [Agent19, Sections 1–2](eventual-gap-agent19.md), not any conjectural design existence. Set n=2k, V=n(n-1), tau=k(k-1), mu=b*tau/V, q=floor(mu), R=b*tau-V*q, L=V*binom(q,2)+q*R. At even b, B(2k,b)=L. At odd b, D=(k-1)(b-1)/2-(2k-1)q, t0=max(0,-D,D-k), and B=L+k*t0+(k*t0 mod 2). At height 2k-1 replace V,tau by (2k-1)(2k-2),(k-1)^2, and the odd gap by (k-1)t0. The parameters mu,q,D,t0 do not change.

The prior templates supply integers d_i in {floor(b/2),ceil(b/2)} summing to kb and one-pair counts Y_ij, with sum_(j!=i)Y_ij=(k-1)d_i, |Y_ij-mu|<=2 and rectangle sum B(2k,b) when the zero-pair counts are b-d_i-d_j+Y_ij. Their existence is purely integral and does not presume actual balanced blocks.

## 1. Rounding and a concentrated-variable estimate

We recall the sparse assignment rounding lemma, with its elementary proof. Variables are in groups summing to one, between zero and one; extra linear rows have coefficients of absolute value <=1, and each variable touches at most s such rows. There is integral one-choice-per-group rounding changing every extra row by at most 2s. Indeed if F variables float, the nontrivial group equations number at most F/2; extra rows with >2s floating nonzero entries number <F/2 by incidence counting. Preserve just these equations, move along a nonzero homogeneous kernel direction until a variable reaches an endpoint, and iterate. A row is preserved until discarded, when at most 2s floating entries remain, so its subsequent change is at most 2s. All steps can use rational arithmetic.

We will also use this elementary concentration estimate: independent variables X_i in [0,H], total mean at most mu0, satisfy
    Pr(sum X_i >= 2 mu0 + H log(1/delta)) <= delta.
For H>0, convexity gives E exp(X_i/H) <= 1+(e-1)E X_i/H <= exp(2 E X_i/H), and exponential Markov proves the assertion. If the variables are integer and bounded by H, and Y_i=1_(X_i>0), then E sum Y_i <= mu0 and
    Pr(sum X_i >= H*r) <= Pr(sum Y_i>=r) <= mu0^r/r! <= (e mu0/r)^r.
The middle bound follows by summing probabilities that each specified r-subset of indicators equals one. These estimates will only be used to prove existence of finite choices.

## 2. Trade decomposition with constant endpoint demand

Let Z be a symmetric integral edge array on K_n, n=2k>=8, with zero vertex degrees and max |Z_ij|<=M=5k. Define an oriented trade
    T(c,z;a,b)=e_ca-e_cb-e_za+e_zb
for four distinct vertices, where e_ij denotes an unordered edge basis vector. Its first (diagonal) pair is {c,z}, and its second pair is {a,b}; these pairs are disjoint.

We prove Z is a sum of unit oriented trades, with the following simultaneous bounds:
    A=ceil((n-1)M/(n-3)+66+4 log(4n^2))
    B0=274.
For each first pair e there are at most A trade occurrences; for each w outside e, at most B0 occurrences with first pair e and w in their second pair. Multiplicities and both orientations count.

### 2.1. Large part by sparse rounding

Split Z into positive and negative signed edge units. Pair plus and minus incident stubs at every vertex; the resulting alternating even closed circuits partition the edge units. Pair consecutive edges on each circuit into wedges w=e_ca-e_cb. Endpoints a,b are distinct because no edge carries both signs; each wedge uses two units. The signed endpoint count at every vertex is zero. At center c at most (n-1)M/2 wedges occur; at most M wedges centered c have any specified endpoint w.

For every wedge choose an anchor z outside {a,b,c}, and write
    w=T(c,z;a,b)+(e_za-e_zb).
Choose anchors initially fractionally uniformly from n-3 choices. For a first pair e={u,v}, its fractional trade load is at most (n-1)M/(n-3). For fixed e,w outside e the fractional endpoint load is at most 2M/(n-3). For each residual edge uv, the fractional signed residual is exactly -Z_uv/(n-3): start with the zero signed endpoint counts at u and v; omit anchors forbidden because the other vertex is an endpoint (the two contributions cancel when the endpoints are u,v) or the center (these omissions are precisely the original signed uv units).

Round the anchor assignments simultaneously with the first-pair load rows, endpoint-load rows, and signed residual edge rows. Each option touches only five rows (one first pair, two endpoint loads, two signed residuals). Section 1 gives error <=10 per row. Thus the trades produced have first-pair load <=(n-1)M/(n-3)+10, endpoint load <=2M/(n-3)+10<=18, and their integer degree-zero remainder W has max |W_ij|<=M/(n-3)+10<=14. The last bounds use n>=8 and M=5n/2. This removes the large part without relying on concentration of heavily dependent circuit choices.

### 2.2. Small integer remainder with random circuit anchors

Split W into alternating circuits as above, and split at repeated same-parity vertices until no circuit has such a repetition. This operation preserves alternation and edge-unit disjointness. Each circuit now consists of wedges
    w_i=e_(c_i a_i)-e_(c_i a_(i+1))
with cyclic indices, all endpoints a_i distinct and all centers c_i distinct (the two sets may overlap). They have length at least four in edges. Each center or endpoint appears at most once at its respective parity.

For each circuit independently choose z uniformly among all n vertices. Formally let r_z(w_i)=e_(z a_i)-e_(z a_(i+1)), allowing a formal loop during cancellation; their sum is zero. When z is distinct from the endpoints of w_i, w_i-r_z(w_i) is either the valid trade T(c_i,z;a_i,a_(i+1)) or zero (if z=c_i). If z is an endpoint of the circuit, exactly two adjacent wedges contain it as endpoint:
    w1=e_(c1 a)-e_(c1 z),   w2=e_(c2 z)-e_(c2 b).
Their combined difference from their r_z terms equals
    T(c1,y;a,z)+T(c2,y;z,b)+T(y,z;a,b),
where y is chosen uniformly outside {c1,c2,a,b,z}. If a=b the last term is zero and omitted. Each nonzero trade is legal, and expansion verifies the identity; any loop terms in r_z(w1)+r_z(w2) cancel. There are at least n-5 choices of y.

Put M1=14. For a fixed first pair e={u,v}, good wedges have expected load <=M1 by the center count and probability 1/n. Repair terms of the first two types have expected load <=2(n-1)M1/[n(n-5)], since their center must be u or v, the first anchor one of two endpoints and the second anchor the other member of e. The last repair term has expected load <=(n-1)M1/[n(n-5)], using the bound (n-1)M1/2 on circuit endpoint appearances of a given vertex. Total expected first-pair load <2M1 for n>=8.

For fixed e,w outside e, good wedges have expected endpoint load <=2M1/n. First two repair types must also have w as an endpoint of the original wedge, giving <=4M1/[n(n-5)]. The last repair type is bounded even ignoring w by (n-1)M1/[n(n-5)]. Hence total mean <=6M1/n=84/n. For either kind of load a single circuit contributes at most four: centers are distinct, there are at most two repaired wedges and one additional repair trade, and the good first pair contains the first anchor. This bound is valid also when the first anchor is both a center and an endpoint at different parities.

By Section 1 with H=4, the probability any of the fewer than n^2 first pairs exceeds 56+4 log(4n^2) is at most 1/4. For endpoint load take r=64: the probability of load >=256 for a specified e,w is at most (4/n)^64 because e*84/64<4. Union over fewer than n^3 choices gives <1/4 for n>=8. Therefore a finite choice of circuit anchors has simultaneously the stated first-pair bounds and endpoint load <256. Adding Section 2.1 proves the asserted A and B0 (we allow 274 rather than the slightly sharper integer). This proof controls demand at each vertex for a fixed first pair, not just the total number of trades incident to a graph edge.

## 3. A constant collection of factorization expanders

A one-factorization of K_n partitions its edges into n-1 perfect matchings. The standard round-robin construction on infinity and Z/(n-1) pairs infinity with i and i-j with i+j in matching i, j=1,...,k-1.

Take d=240 independent uniform row-permuted copies of this factorization. For each unordered pair e, each factorization has a unique matching containing e. Delete e in these d matchings to form a d-regular multigraph G_e on the m=n-2 remaining vertices, with edges labeled by their matching groups. For fixed e the d deleted matchings are independent uniformly random perfect matchings on m vertices: invariance under all permutations fixing e proves uniformity. We show a choice exists for which every G_e satisfies
    |E(S,S^c)| >= d |S|/8,  whenever 1<=|S|<=m/2.
Edges counted with multiplicity.

For a fixed S of size s and one matching, expose pairs from unmatched S vertices until none remain. Conditional probability that a partner also lies in S is <=p=s/m throughout: the remaining proportion of S cannot increase after either an internal or a crossing pair when it is <=1/2. Expose all d matchings sequentially. If the total crossing count C<ds/8, there were at most L0=9ds/16 exposures, of which at least a0=7ds/16 were internal. Both bounds are integers for d=240. Pad with zero successes if all exposures finish earlier; at every trial conditional success probability is <=p. For p<=1/4, the chance of at least a0 successes is <=2^L0 p^a0 <= p^(ds/24). For p>=1/4, the trials are stochastically dominated by L0 independent Bernoulli(1/2) variables (couple each trial with an independent uniform random number). The usual exponential Hoeffding estimate, obtained by cosh(x)<=exp(x^2/2), gives
    Pr >=a0 <= exp(-2(a0-L0/2)^2/L0)
               <= exp(-ds/12) <= p^(ds/24).
Thus the failure probability for S is <=(s/m)^(10s). For s=1 there is no failure. Union over all e and all s>=2 gives at most
    n^2 sum_(2<=s<=m/2) [e (s/m)^9]^s.
For m>=8, convexity of s log(s/m) on [2,m/2] and (1/2)^(m/2)<=(2/m)^2 give (s/m)^s<=(2/m)^2. The sum is at most (2/m)^8 sum_(s>=2)(3/32)^s, so after multiplication by n^2 it is <1. For m=6 (n=8), directly bounding the two terms s=2,3 by 64[(3/3^9)^2+(3/2^9)^3]<1 suffices. Hence all graphs expand simultaneously. No asymptotic random-graph theorem is required.

We need a quantitative mixing consequence, proved here. Let H be any one of these multigraphs, A_H its adjacency matrix and P=(I+A_H/d)/2 the lazy walk. For nonnegative g supported on at most m/2 vertices, the layer-cake identity and expansion give
    sum_edges |g_x^2-g_y^2| >= (d/8) sum_x g_x^2.
Cauchy–Schwarz and sum_edges (g_x+g_y)^2<=2d sum g_x^2 imply
    sum_edges (g_x-g_y)^2 >= (d/128) sum g_x^2.
Apply this to the positive and negative parts of f minus a median. Their combined energy is no greater than the energy of f, and sum(f-median)^2>=sum(f-mean)^2. The Rayleigh quotient on mean-zero vectors of I-A_H/d is therefore >=1/128. The lazy walk has spectrum in [0,1] and gap >=1/256. With
    ell=ceil(256 log(2m))
we have |P^ell(x,y)-1/m|<= (1-1/256)^ell <=1/(2m), by the Euclidean operator norm on mean-zero vectors. In particular P^ell(x,y)>=1/(2m) for all x,y.

## 4. Routing all trades with low matching-pair load

Use Section 2 on Z and fix expanders as in Section 3. For each trade T(c,z;a,b) let e={c,z} be its first pair, and regard its second pair a,b as a request to route a to b in G_e. Choose independently a uniform intermediate vertex w of G_e; take a length-ell lazy walk from a conditioned to end at w, and another such walk from b conditioned to end at w. Concatenate the first with the reverse of the second, omitting lazy stays. It gives a walk of length <=2ell, with labeled nontrivial edges f in matchings also containing e. Replace the trade by the telescoping sum of T(c,z;x_i,x_(i+1)) along the walk. This is an exact edge-array identity. Every new trade has two diagonal pairs from one matching.

The path choices can be made so each matching group and each pair f in that group is used in at most Lstar replacement trades (as either diagonal), where
    J=d(n-1)k,
    Lstar=2 ell A + ceil(4(k-1) B0 ell/d + 2 ell log(2J)).
Indeed, primary load in a specified group for fixed first pair e is <=2ell A deterministically. For secondary load fix a group and f={x,y} in it. For each other e in that group, the conditional path law (uniform endpoint w, then conditioned walk) has probability for any particular walk at most twice its unconditioned probability because P^ell(a,w)>=1/(2m). The starting demand at any vertex is <=B0 (both original endpoints counted). At each step, the expected directed traversals of the labeled edge x->y over all these starting walks are <=2 B0/(2d)=B0/d, using the column sums of P^j. Count both directions and ell steps, then at most k-1 possible first pairs e. Total mean secondary load in this group-pair bin is <=2(k-1)B0 ell/d. Choices for different requests are independent and one request contributes at most 2ell. Apply Section 1 with H=2ell and delta=1/(2J), and union bound over J bins. The claimed Lstar follows. In particular Lstar=O(k log k) since A=O(k), B0 is absolute, d is constant and ell=O(log k). No trade whose first pair lies outside the specified matching can use f with that group's label.

## 5. A cubic uniform correction design

Let h be the least power of two greater than k; then k<h<=2k. Within each matching group assign the k pairs distinct nonzero linear forms on F_2^(log2 h). For each x in this space form a balanced base column S(x) selecting one endpoint of each pair by its form value. Across all h columns each pair orientation occurs equally often, and two distinct pairs have every orientation combination exactly h/4 times.

The uniform correction design N consists, for each of the d(n-1) matching groups and each base column, of its k single-pair flips N_e(S): swap the selected endpoint of matched pair e. Each variant (fixed e) retains all the same one- and two-pair statistics. Each matched pair is always opposite, every other row pair has each agreement color h/4 times per variant, and every row is balanced in time. Across a factorization every row pair is matched once and unmatched n-2 times. Thus the design has
    P0=(n-1)h,   Q=d k P0=J h
columns, balanced rows, and every colored pair count is exactly Q(k-1)/(2(n-1)). This is integral by construction. In contrast to the full single-swap neighborhood, there are only k variants per base column.

For a replacement trade with diagonal pairs {a,b},{c,d'} in the same matching, choose a base S containing a,c and excluding b,d' (h/4 eligible labels). The signed column combination
    +K(S)+K(S-a-c+b+d')-K(S-a+b)-K(S-c+d')
has edge array e_ac+e_bd'-e_ad'-e_bc; all entries involving other vertices cancel. Reverse the orientation of a diagonal as necessary to realize the prescribed sign. It also has zero total column count and zero row-degree change. Its two negative blocks are labels of N; positive blocks need not belong to N.

Assign each occurrence independently uniformly among its eligible h/4 base labels. By Section 4 any specified negative label has mean load <=4Lstar/h. There are Q labeled columns, and each occurrence uses a given label at most once. Section 1 and a union bound give a choice in which every label has negative load <=ceil(8Lstar/h+log(2Q)). Define
    H0=ceil(8Lstar/h+log(2Q))+2.
Then H0=O(log k). The extra two copies will absorb row-degree corrections. Repeated actual blocks cause no problem: labels merely distinguish available copies.

## 6. Exact realization and explicit threshold

Use the unconditional prefix period of [Agent19](polynomial-threshold-agent19.md), of width P0=(n-1)h with the round-robin matching groups and the h pairwise-independent base columns above (no flips). For each b0 in [1,P0] take its first b0 columns. Write their row degrees d_i^0 and one-pair counts X_ij. If b0=sh+r, full groups contribute (s-I)h/4 to X_ij with I=0 or 1, and the partial group contributes between 0 and r. Comparing to mu=b0/4-b0/[4(n-1)] gives |X_ij-mu|<=h. Complete groups balance row degrees and the partial group gives |d_i^0-b0/2|<=h/2. For the optimum template at b0, integrality and h<=2k imply |d_i-d_i^0|<=k (if b0 odd, the partial group has odd r<h, hence r/2+1/2<=h/2). Also |Y_ij-X_ij|<=h+2<=3k.

Correct the row degrees first, pairing positive and negative discrepancy units into transfers j->i. Each vertex is incident to at most k transfers. In the first expander factorization use the matching containing e={i,j}. Take a base S with i selected and j unselected and apply +K(S)-K(N_e(S)); the negative block is a labeled member of N. There are h/2 eligible base labels and at most k transfers for this pair (indeed all transfers involving i,j have one direction), so distribute them with negative load at most two per label. These corrections preserve the total number of columns and change a pair count only if it involves one of the two transferred vertices, by magnitude at most one. Hence the edge discrepancy remaining is degree-zero with max magnitude <=3k+2k=5k. Section 2 applies.

Realize that discrepancy by Sections 2–5. Together with the degree corrections the signed combination has total column count b0, row degrees d, and pair array Y. Add H0 copies of N to absorb all negative occurrences, since each label needs at most ceil(8Lstar/h+log(2Q))+2 copies. Every resulting column is balanced. Total width b0+H0 Q and both colored counts are exactly the template plus the same uniform integer shift.

Appending a balanced uniform period of even width W changes q by W(k-1)/(2(n-1)) and preserves the remainder R and the parity gap (D does not change). Thus the shifted template attains B at its new width. Since Q=d k P0 is a multiple of P0, for every
    b >= 1 + H0 Q
write b=b0+H0 Q+j P0 with 1<=b0<=P0 and j>=0, then append j copies of the unconditional prefix period. This proves the even-height threshold, with completely explicit constants and Q<=4d k^3 and H0=O(log k). Every probabilistic choice has strictly positive success probability; it can also be found by finite exhaustive search. No approximation in the realized pair counts is used.

For odd height delete one row from the exact even-height matrix. Every rectangle survives n-2 of the n deletions; their average is (k-1)/k B(2k,b). The known lower bound satisfies
    B(2k-1,b)=(k-1)/k * (B(2k,b)-epsilon),
where epsilon=k*t0 mod 2 for odd b, and zero otherwise. The mean is less than the odd-height bound plus one. Since deletion counts are integers and all obey that bound, at least one deletion attains it (all when epsilon=0). This proves the same explicit threshold for both heights.

## Scope and next obligation

The new unconditional cubic-log threshold improves the earlier unconditional quartic exponent and removes the Hadamard condition from the previous conditional cubic-log exponent. The argument is an exact constructive-existence proof (finite randomized choices can be replaced by exhaustive search); its constants and direct algorithm are not optimized. Independent review is particularly requested for the small-remainder circuit identity, simultaneous constant endpoint demand, and the matching-labeled routing load. No full original P4 solution, external novelty clearance, or end-to-end Lean certificate is claimed. Finite-width equality and exceptions remain a separate investigation.
