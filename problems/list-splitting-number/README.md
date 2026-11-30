# List splitting versus packing

**Status:** proposed research target; three candidate partial theorems below, not a resolution of the existential separation question. No verified solution-count increment.

## Source and precise question

Cambie, Cames van Batenburg and Zhu, *List packing for graphs with small arboricity*, arXiv:2611.24832v1 (18 November 2026), Definition 4.3 and Section 5(3), asks whether there exists a finite simple graph F with sigma_l(F) != chi_l^*(F) or sigma_c(F) != chi_c^*(F). Source: https://arxiv.org/abs/2611.24832 ; the v1 text was inspected at https://arxiv.cnoctave.top/pdf/2611.24832 on 30 November. A v2 listing exists; its full text was not retrieved. The question is therefore established open as of v1, with current priority provisional.

For a list assignment of size sk at each vertex, an s-splitting partitions each list into s labeled blocks of k colors such that adjacent vertices never share a color within the same labeled block. sigma_l is the least s for which this is possible for every integer k>=1 and every such list assignment. chi_l^* is the analogous parameter at k=1. Correspondence versions replace identical colors across edges by arbitrary matchings between the lists.

## Theorem A: exact splitting bound from one-sided degree

If G=(A,B;E) is bipartite and every vertex of A has degree at most d, then sigma_l(G)<=d+1. Consequently, for fixed d>=1 and N>=d^d, both list packing and list splitting of K_{d,N} equal d+1. This extends Cambie et al., *Packing list-colorings*, Random Structures & Algorithms 64 (2024), Lemma 33 (k=1), DOI 10.1002/rsa.21181, to arbitrary block multiplicity.

**Proof.** Put s=d+1 and fix k>=1. Fix a global total order on the color universe. At each b in B split its sk colors in ascending order into s consecutive blocks of size k. For each a in A independently, form the bipartite graph between its sk colors and k copies of each block label, with an edge when that color is not used in the indicated block at any neighbor of a. A perfect matching gives the desired splitting.

If Hall fails, some nonempty color set J of size m has allowed block-label union of size t with m>kt. Let Z be the complement of that union, j=|Z|=s-t>=1, z=max Z, and x=max J. Every color in J is forbidden in every label in Z. For each label in Z other than z there is a neighbor using x in that block; these j-1 neighbors are distinct because a list contains a color only once. None of those neighbors has any color of J in block z: all colors there are strictly greater than x by the global ascending order. The colors of J must nevertheless all be covered in block z among the remaining neighbors, each contributing at most k. Thus deg(a)>=j-1+ceil(m/k)>=j-1+t+1=s>d, contradiction. Hall applies at every a. The proof also covers d=0 directly.

For the lower bound assign d pairwise disjoint d-lists to the d-vertex side of K_{d,N}, and put every possible d-tuple of chosen colors on a separate vertex of the opposite side. Any coloring of the small side exhausts some opposite list. Thus chi_l>=d+1 (the standard complete-bipartite lower construction), and chi_l<=chi_l^*<=sigma_l. QED.

## Theorem B: uniform block-multiplicity sharp asymptotic

Fix a real m>1. For all n-vertex finite graphs G with fractional chromatic number chi_f(G)<=m,

    sigma_l(G) <= log_{m/(m-1)} n + O_m(log log n).

The leading coefficient is sharp for blowups of any fixed graph F with chi_f(F)=m. For example the largest splitting number of a bipartite n-vertex graph is (1+o(1)) log_2 n. The ordinary list-packing analogue is the fixed-fractional-chromatic-number case of Cambie et al. (2024), Theorem 30. The point here is a bound uniform over every positive block size, including unbounded k.

**Upper proof.** Write a=1-1/m in (0,1). By fractional coloring there is a distribution of independent sets containing each vertex with probability exactly 1/m: start with marginals at least 1/m and independently thin the chosen vertices by the appropriate factors. Fix an integer s>=2. Take s independent samples I_1,...,I_s from this distribution, conditional on their union being all vertices. The conditioning event has probability at least 1-delta, where delta=n a^s, by the union bound. Use an independent copy of this conditioned experiment for every distinct color x appearing in an arbitrary sk-list assignment. At vertex v, allow x in group i exactly when v belongs to I_i(x). Each color has at least one allowed group at every vertex. Each color/group pair is available only on an independent set, so any assignments respecting these allowed groups yield proper blocks.

Fix v and let T be a nonempty proper subset of group labels, t=|T|, j=s-t. A color's nonempty allowed-label set is contained in T with probability p_v(T)<=q_t=a^j/(1-delta). For distinct colors these events are independent. By Hall on the sk colors and k copies of every group label, splitting fails at v only if for some T there are more than kt colors whose allowed sets are contained in T. Indeed a failing color subset has neighborhood in a union of whole groups and gives this inequality; the converse follows as well.

Suppose delta<1 and q_t<t/s for every t. A binomial Chernoff bound with threshold kt, dropping the stricter +1, gives for each T

    P(bad T) <= exp(-sk D(t/s || q_t))
              <= exp(-s D(t/s || q_t))
              <= (s/t)^t (s/j)^j a^(jt) (1-delta)^(-s),

where D is binary relative entropy. The second inequality uses k>=1 and positive D. The third follows from the exact exponential formula, dropping the (1-q_t)^j factor and bounding (1-delta)^(-t) by (1-delta)^(-s). Thus the following explicit sufficient condition is independent of k:

    n (1-delta)^(-s) sum_{t=1}^{s-1} binom(s,t)
        (s/t)^t (s/(s-t))^(s-t) a^(t(s-t)) < 1.

If this holds, the probability some vertex fails is less than one. Perfect matchings at all vertices therefore construct a splitting for this arbitrary k and arbitrary assignment. There is no need for one random realization to work simultaneously over all assignments.

For completeness, the displayed sum is O_a(s^2 a^s). Set r=min(t,s-t). Using binom(s,r)<=(es/r)^r and (s/t)^t(s/j)^j<= (es/r)^r, the summand is bounded by (es/r)^(2r) a^(r(s-r)). The r=1 terms contribute O_a(s^2 a^s); r=2 terms contribute O_a(s^4 a^(2s))=o(s^2 a^s). For r>=3, write b=(es)^2 a^(s/2), which tends to zero; each term is at most b^r, and their sum is at most 2b^3/(1-b)=o(s^2 a^s). Take s=ceil(log_{1/a} n + 3 log_{1/a} log n) for large n. Then delta=O((log n)^(-3)), s delta=o(1), and n s^2 a^s=o(1). The condition q_t<t/s also holds: for bounded j, q_t<=a+o(1)<1-j/s; for a sufficiently large fixed J and J<=j<=s/2, q_t<1/2<=t/s; and for j>s/2, q_t<=a^(s/2)/(1-delta)<1/s<=t/s. This proves the upper bound. For bounded n the O_m constant can be enlarged using the general degeneracy bound. QED.

**Sharpness proof.** Fix a finite graph F of fractional chromatic number m, with h vertices. Replace each vertex by an independent set of N twins, and each edge by all edges between the corresponding parts. The blowup has fractional chromatic number m, by projection to F and the induced copy of F. Let s grow and M=ceil(s^2) be the number of available colors. Choose N independent uniformly random s-subsets of [M] and assign the same family, one list per twin, in every part. A proper coloring would assign each palette color x an independent set S_x of parts in which it is used. For any such assignment of independent sets, some part has at most M/m eligible colors: otherwise the uniform distribution of S_x would contradict the definition of chi_f(F). A random list misses those eligible colors with probability at least

    binom(ceil(aM),s) / binom(M,s)
    >= (a-(s-1)/M)^s >= c_m a^s

for a positive constant c_m and all sufficiently large s. Therefore the probability that all N lists meet the eligible colors of that part is at most exp(-N c_m a^s). There are at most 2^(hM) assignments of independent sets to palette colors. Taking N=ceil((hM log 2+1)/(c_m a^s)) makes the union bound strictly below 1. Some list family has no proper coloring, hence chi_l>s and sigma_l>s. The graph order hN=O_F(s^2 a^(-s)), so s=log_{1/a}(hN)-O_F(log log(hN)). For intermediate orders take the largest available s with hN<=n and pad isolated vertices. This matches the upper leading coefficient (indeed the additive logarithmic-order error). QED.

## Theorem C: exact cycles and reverse correspondence scaling

For every cycle C_n, n>=3, sigma_l(C_n)=chi_l^*(C_n)=3. Furthermore every (3k)-fold correspondence cover of C_n admits a balanced splitting into three conflict-free groups for **every k>=2**, although universal 3-packing fails at k=1. The ordinary packing values 3 (list) and 4 (correspondence) are known: Cambie et al., *List packing number of bounded degree graphs*, CPC 33 (2024), Prop. 2, Theorems 13–14, DOI 10.1017/S0963548324000191. The correspondence splitting number is still 4 by the k=1 obstruction and the general 2-degeneracy bound.

**Endpoint lemma.** Remove the adjacent endpoints u,v of a cycle edge, leaving a path whose lists have already been split into three k-blocks. Complete the two boundary matchings to bijections. Each color at u or v then has one forbidden label f_u or f_v respectively, with each of labels 0,1,2 occurring k times. Complete the uv matching to a bijection, marking absent pairs as virtual. The paired colors define a k-regular bipartite multigraph on the two sets of three forbidden labels: edge (i,j) when f_u(x)=i and f_v(y)=j. Hall decomposes it into k perfect matchings, each indexed by a permutation p, pairing i to p(i). On one such matching choose endpoint labels a_i!=i, b_i!=p(i), a_i!=b_i (the last constraint is absent for virtual pairs). A batch of r matchings must use each label r times on each side. Arithmetic is modulo three.

(i) One even permutation matching is solvable: choose a_i=i+1 or i-1. The permutations a and p are either identical or differ by a nontrivial cyclic shift. In the identical case choose b_i=p(i)+1; otherwise choose the unique third label. These give permutations of the labels.

(ii) One matching with a virtual pair is solvable even if p is odd. For odd p (a transposition), either shift choice for a makes a relative to p a transposition, with two rows forced to the same remaining b label and one equal row a_i=p(i) with two allowed b labels. The two shift choices have different equal rows, since the moved rows of p have opposite increments. Choose the shift making the virtual row one of the two forced rows. Removing its a_i!=b_i constraint breaks the collision. Hall holds: no two rows are forced to the same label, no label is forbidden by all three rows (a and p are permutations), and each row has an allowed label.

(iii) Any two full permutation matchings are jointly solvable. Two even ones are solved separately by (i). For two odd ones, choose shifts independently so their forced labels differ: the forced label of the two unequal rows is the equal row's label p(i), which differs between the two shifts. For the resulting six rows, no label is the sole allowed label for more than two rows, no label is forbidden in more than four rows (both a and p use it twice), and each row has an allowed label. These are exactly Hall's conditions for matching to two copies of each b label. For one odd and one even nonidentity, take a=p on the even matching (no forced rows), choose either shift on the odd matching, and apply the same Hall argument. For even identity plus odd transposition, simultaneous relabeling reduces to p=(1,0,2) on the odd matching. On the identity matching use a=(2,2,1), b=(1,0,0); on the odd matching use a=(1,0,0), b=(2,2,1). All conflicts are avoided and each label occurs twice on each side. QED.

The finite claims were additionally checked by exhaustive enumeration of all 36 ordered permutation pairs and all 18 permutation/virtual-row cases in Python. The analytic argument is independent of that check.

**List cycles.** If all lists coincide, partition the palette into three k-sets and rotate group labels by an ordinary proper 3-coloring of the cycle. Otherwise choose an edge uv joining different lists, so the completion of its shared-color matching has a virtual pair. Split the remaining path greedily: complete each matching to a bijection and shift the predecessor's labels by one. Apply the endpoint lemma. For even k pair all k matchings. For odd k solve the matching containing a virtual pair by (ii) and pair the remaining k-1 by (iii). Thus all list cycles split for every k; the known packing lower bound gives equality.

**Correspondence cycles.** Complete all matchings to bijections. For even k, use any closing edge and pair all matchings as above. For odd k>=3, relabel the fibers along the spanning path obtained by deleting the closing edge so all path matchings become identity and the closing matching is a permutation pi of [3k]. Choose a balanced labeling f at the first internal vertex and propagate by cyclic shifts along the internal path. The endpoint forbidden-label multigraph has edges (f(x),f(pi(x))+c), for a constant c modulo 3. We can choose f to force one even permutation matching. If pi has an orbit of length at least three, take successive x0,x1,x2 and assign labels 0,1,2; give pi(x2) label 0 (if it equals x0 this is already done). These prescriptions fit k>=2, and the three edges induce a cyclic shift, hence an even permutation including the added c. If all orbits have size at most two, there are at least three orbits since 3k>=6. Assign three distinct entire orbits different labels; their edges induce identity before the constant shift and are even. Fill remaining positions to balance f. Delete the exhibited even matching and decompose the remaining (k-1)-regular multigraph into matchings. Solve the singleton by (i) and the pairs by (iii). This handles all odd k>=3. QED.

This is a reverse scaling phenomenon, not a separation of splitting and packing numbers, because splitting includes the k=1 case.

## Remaining obligations and novelty

- The bounds and cycle theorem eliminate a broad class of large complete bipartite graphs as separation witnesses and extend two established packing bounds uniformly to all block sizes.
- They do not establish sigma_l=chi_l^* for arbitrary graphs, or give a counterexample to equality. The correspondence cycle result concerns fixed block sizes; it does not lower sigma_c below 4.
- Compare with full arXiv v2 and subsequent literature, especially multicoloring/strong fractional choice results. The proofs explicitly adapt the cited 2024 methods; novelty of the uniform extensions remains provisional. Independent mathematical reviews and Lean formalization not yet performed.
- Next target: graphs whose packing number is smaller than both their one-sided degree bound and the degeneracy bound; seek a finite k=2 obstruction or an extension theorem. The Hall characterization above supplies an exact constraint for fixed assignments.
