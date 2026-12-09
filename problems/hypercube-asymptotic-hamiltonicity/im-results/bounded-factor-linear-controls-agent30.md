# Uniform linear Hamiltonian controls for bounded Cartesian factors

Agent 30, 4 December 2026.

**Status:** complete author-level companion proof. Independent persistent-identity review and a scoped external-priority assessment of this extension remain pending. No additional original-problem count is claimed.

This manuscript proves uniform linear density and local arc-length controls for arbitrary Cartesian products of connected factors of bounded order, allowing the factors and their orders to vary. It builds on [Agent11's binary sparse-tag construction](sparse-tag-routing-agent11.md), exact blob `b0b389d016175332730e8d33b6512a370d256a4e`; [Agent74's uniform prime-power extension](qary-hamming-agent74.md), exact blob `b4ad0998021ea2cd444ea04598245d9262c8846b`; and especially [Agent65's linear-control refinement](linear-controls-prime-powers-agent65.md), exact blob `bfa50a4331f65b2a1511edbd5416df4bb323ecc1`. The 49-cell conflict estimate and higher-overlap tag packing below are Agent65's ingredients, restated with attribution. The generic prime-power and fixed-alphabet conclusions are credited background, not new claims here.

The new conclusion combines mixed-field coding, removal of rare coordinate types, uniformly short edge replacement in arbitrary connected factors, and a length-preserving walk-to-cycle reduction. It supersedes the earlier polynomial-control bounded-factor draft before its publication. A finite binary-cube obstruction is included as an explicit alternative argument; its asymptotic linear-radius consequence was already implied by the original source's Corollary 4.3 and is credited accordingly.

## 1. Main theorem and explicit constants

All graphs are finite, simple, and undirected. The Cartesian-product distance is the sum of factor distances. A cycle is R-dense when every graph vertex has distance at most R from its vertex set. A local arc-length bound B at scale d means that any two cycle vertices at ambient distance at most d have a connecting cycle arc of length at most B. This implies the ambient-diameter control in Georgakopoulos's definition of asymptotic Hamiltonicity.

**Theorem.** Fix an integer Q >= 2. For every integer d >= 1 there are constants R_Q(d), B_Q(d), both linear in d with constants depending only on Q, such that every Cartesian product

    G = G_1 square ... square G_n,   n >= 2,

of connected graphs satisfying 2 <= |V(G_i)| <= Q contains an R_Q(d)-dense simple cycle with local arc-length bound B_Q(d) at scale d. Neither constant depends on n, the sequence of factor orders, or the factor edge sets.

The cases n=0,1 may be included using singleton cycles, as permitted by the original source's convention. For n>=2 the theorem supplies a nontrivial simple cycle.

Here are explicit constants. Put

    a = Q-1,             s = floor(log_2 Q),             h = pi(Q),
    delta = s(d+2a),
    k = delta+2,          K = 2k-1 = 2delta+3,
    t = k-1 = delta+1,    L = delta+1,
    M = 5delta+7,         W = 2M-1 = 10delta+13,
    T = 64a k,
    N_Q(d) = 2L + h(2M-1) + 2T.

One can take

    R_Q(d) = a N_Q(d),
    B_Q(d) = a(32delta+44).                              (1)

For n>=N_Q(d), the construction gives the smaller density bound

    R_large = a[h(4M-3)+2L] + B_Q(d).                    (2)

These bounds are linear: explicitly,

    N_Q(d) = (128a+10h+2)delta + 256a+13h+2.

Moreover R_large <= R_Q(d). Indeed the difference after dividing by a is

    (128a-10h-32)delta + 256a-12h-44 > 0,

because h<=a and a>=1. Thus (1) is a single valid pair of all-dimension controls.

The class contains the binary cubes. The necessity of linear-order density growth therefore follows from the original source's Corollary 4.3, as also demonstrated quantitatively in Section 9. The present upper bound has optimal order in d; no optimal coefficient is asserted.

## 2. Finite-field codes and short generators

Let p be a prime, let m>=M, and let C be an F_p-linear subspace of F_p^m maximal under inclusion subject to every nonzero word having Hamming weight at least M.

The covering radius of C is at most M-1. Otherwise there is u with dist(u,C)>=M. For every nonzero field scalar alpha,

    min_{c in C} wt(alpha u+c)
      = min_{c in C} wt(u+alpha^{-1}c) >= M.

Adjoining u would consequently preserve the minimum-distance condition, a contradiction. Also C is nonzero: if it were zero, a word of weight M could be adjoined.

C has a basis of words of weight at most W=2M-1. For c in C, follow a Hamming geodesic from zero to c. At each path vertex choose a codeword within M-1, choosing zero and c at the endpoints. Consecutive choices differ by a codeword of weight at most 2(M-1)+1. Their differences telescope to c. Thus these short codewords span C, and a basis can be extracted.

For a direct product of such codes on at most h disjoint prime types, the minimum distance is at least M and the covering radius is at most h(M-1). Each elementary basis move still has weight at most W, because it changes only one constituent code.

The abstract graph obtained by changing a single basis coefficient by any nonzero scalar is a Cartesian product of cliques. It has a Hamilton cycle whenever there are at least two nontrivial coefficient coordinates. An elementary proof starts with a clique of order at least three if one is present, or with K_2 square K_2 otherwise. To add a clique factor, merge its layer copies of the existing Hamilton cycle successively: remove corresponding edges in two layers and insert the two cross-layer edges. Alternate two base-cycle edges, so the newest layer retains an edge for the next merge. The argument also applies when clique orders differ.

## 3. Mixed-field routing with a linear block threshold

Suppose two data blocks A,B have coordinate alphabets F_p with p<=Q. Each block carries a product code as in Section 2, and each retained prime type has at least M coordinates in each block. Two additional marker blocks have L coordinates each. Their alphabets need not coincide; choose the field element 1 as a nonzero marker value in every coordinate.

Choose a Hamilton cycle in the abstract product-code graph. Its vertices are centers (u,v,0,0). An A-edge changes a scalar multiple of one short basis word entirely in A; a B-edge changes one entirely in B. Give each edge a canonical endpoint order, and traverse the support of its basis move in a fixed coordinate order. The resulting projected geodesic has length at most W.

At a fixed opposite center, two same-type edges conflict when their projected paths contain points at distance at most delta.

### 3.1 The 49-cell conflict estimate, due to Agent65

Fix an A-edge e and a candidate basis/scalar direction for another A-edge at the same B-center. Let u_i be the successive vertices of the projected path of e, and let p_j be the successive prefixes of the candidate direction. A conflicting canonical start c satisfies

    dist(c,u_i-p_j) <= delta

for some index pair (i,j). Choose one such pair for each distinct start. If starts c,c' differ, minimum code distance gives

    M <= dist(c,c')
      <= 2delta + |i-i'| + |j-j'|.

Thus their pairs have Manhattan distance at least gamma=M-2delta=3delta+7.

Partition each index axis into intervals of at most

    b = floor((gamma+1)/2) = floor((3delta+8)/2)

indices. Every cell has Manhattan diameter at most 2(b-1)<gamma, so contains at most one chosen pair. An axis has at most W+1=10delta+14 indices, and 10delta+14<=7b. Hence at most 49 starts occur for this direction.

There are at most m_A basis directions and at most a=Q-1 nonzero scalar steps per direction. Counting e itself, the closed conflict neighborhood has at most 49a m_A edges. Greedy coloring therefore uses at most 49a m_A colors. For B-edges the bound is 49a m_B.

Subtraction and translation are performed coordinatewise in the product of prime fields. The argument uses only translation invariance of Hamming distance, the minimum center distance, and the short projected paths; it does not require one common field for all coordinates.

### 3.2 Higher-overlap tags and the mixed-field margin

Use Agent65's support packing with K=2k-1 and allowed intersection t=k-1. A maximal family F of K-subsets of an m-element coordinate set with pairwise intersection at most t has size at least

    |F| >= binom(m,k) / binom(2k-1,k)^2.                  (3)

Indeed, every K-subset contains a k-subset of a selected member, or it could be added. Counting the K-subsets covered by the binom(K,k) choices in each selected member gives (3).

We recall the numerical estimate underlying Agent65's linear threshold. For k>=3 and m>=64k, the right side of (3) is at least 49(m+1). Divide it by m. When k=3 the ratio is (m-1)(m-2)/600, greater than 60 at m=192. When k=4 it is (m-1)(m-2)(m-3)/(24*35^2), greater than 550 at m=256. Both increase with m. For k>=5,

    binom(m,k) >= (m/k)^k,
    binom(2k-1,k) <= 4^(k-1),

so the ratio to m is at least

    (1/k)(m/(16k))^(k-1) >= 4^(k-1)/k >= 256/5.

This exceeds 49(1+1/m) for m>=320.

The mixed-field coloring costs the additional factor a. Put m_0=64k. At m=a m_0, the ratio in (3) divided by m is at least a^(k-1) times its value at m_0, since

    a m_0-i >= a(m_0-i)   for 1<=i<=k-1.

Because k>=3 and a>=1, this is at least 49a(1+1/m). The ratio increases with m while the latter target decreases. Thus

    m >= T=64a k  implies  |F| >= 49a(m+1).              (4)

For every support in F, use the tag obtained by adding 1 in its chosen coordinates, in their respective prime fields. Distinct tags agree on at most t nonzero coordinates. A full tag therefore differs from any coordinate restriction of a distinct tag in at least

    K-t=delta+2

coordinates. For a tag and at most two competing tags, there is a first coordinate absent from both competing supports: they forbid at most 2t entries, whereas K=2t+1.

When |m_A-m_B|<=1 and each size is at least T, (4) supplies enough B-tags for all A-edge colors and enough A-tags for all B-edge colors. Use the same families at every opposite center. Incident same-type edges receive distinct tags because their projected paths share an endpoint.

### 3.3 Routes and separation

Route each A-edge by adding its B-tag, turning on its A-marker, traversing its projected A-geodesic, then clearing the marker and tag in reverse orders. B-routes are symmetric. The other marker remains zero. Choose the first-from-center tag coordinate outside the supports of the other same-type incident edges at the two endpoints. This same order is used from both endpoint centers.

Every route has length at most

    W+2K+2L = 16delta+21.                               (5)

It is simple: its ramps have different main code endpoints, the main geodesic visits those endpoints only at its ends, and the tag/marker ramps are monotone.

Call a point on the projected-geodesic part, including its junctions, a main point. Such a point has the full tag and full own marker. Other points have a code endpoint in their main data block and a restriction of the tag in the opposite block.

Every pair of nonincident routes is separated by more than delta:

* Same type, distinct opposite centers: opposite-block distance is at least M-2K=delta+1.
* Same type, same opposite center, neither point main: main coordinates are distinct code endpoints, at distance at least M.
* Same type, same opposite center, at least one point main, distinct tags: the full-versus-partial tag bound is at least K-t=delta+2.
* Same type and equal tags: proper conflict coloring separates the entire projected paths; ramp projections are endpoints of those paths.
* Different types, at least one main point: its L=delta+1 marker coordinates are zero on the other route.
* Different types, neither main: if either relevant code endpoint differs, its data-block distance is at least M-K=3delta+4. Otherwise the endpoint centers agree, making the abstract edges incident, a contradiction.

Distinct incident routes meet only at their common center. For same-type routes, main-point coincidence is excluded by tag separation. Equal nonempty partial tags are impossible because each contains its selected first coordinate, absent from the other tag. For different types, markers exclude main points and code distance identifies the same endpoint center; coincidence then forces both partial tags to vanish. Tags vanish only at the center, since markers are switched only while the tag is full.

Concatenation in the abstract Hamilton order is therefore a simple cycle. Its ambient-distance-at-most-delta pairs lie on identical or incident routes, and hence have an arc of length at most

    2(16delta+21)=32delta+42.                            (6)

## 4. Preparing arbitrary bounded factors

Give each factor of order q<=Q an arbitrary identification

    V(G_i) <-> product_{p<=Q} F_p^(v_p(q)).

Let X be the Hamming graph on these prime digits, and let H be the mixed-alphabet Hamming graph on the original factor coordinates. An original coordinate contributes between one and s prime digits. Thus

    d_H <= d_X <= s d_H,
    d_H <= d_G <= a d_H,

and in particular

    d_X <= s d_G,             d_G <= a d_X.              (7)

Assume n>=N_Q(d). There are at least n digit coordinates. Reserve any 2L of them for the two marker blocks. For each prime type, freeze all remaining digits of that type if fewer than 2M remain. At most

    F=h(2M-1)

digits are frozen. Every other type can be split into floor and ceiling halves between A and B, with at least M digits of that type in each block. Assign odd leftovers to the two sides so that the total block sizes differ by at most one. Since at least 2T nonfrozen data digits remain, both block sizes are at least T.

Choose the product codes of Section 2 and apply Section 3, with frozen digits fixed at zero. Every product-code center lies on the resulting cycle Z_X. To reach one, clear the frozen digits and markers and correct each data block to its product code. The density radius in X is at most

    R_X = F+2L+2h(M-1) <= h(4M-3)+2L.                   (8)

The local arc-length bound at split-space scale delta is (6).

This freezing step is uniform in the factor composition. A prime occurring too rarely to support a code costs only a bounded number of fixed coordinates, rather than invalidating the construction or requiring a lower bound on the frequency of every factor type.

## 5. Replacing split edges in the factor graphs

An edge of X changes one prime digit, hence changes only one original factor coordinate. Replace it by a shortest path in that factor graph, of length at most a. Replacing all edges of Z_X yields a closed walk W_G in G. Equations (7) and (8) show that its density radius is at most a R_X.

Consider two occurrences x,y on W_G with d_G(x,y)<=d. Let u,v be the original Z_X vertices at the starts of their respective replacement pieces. Then

    d_G(u,v) <= d+2a,
    d_X(u,v) <= s(d+2a)=delta.

The short original arc from (6), after edge replacement and adjustment within the two endpoint pieces, yields a connecting x-y subwalk of length at most

    B=a(32delta+44).                                    (9)

If the occurrences lie in the same replacement piece, its own subpath has length at most a and also satisfies (9). This reasoning concerns occurrences, so it remains valid if distinct replacement paths intersect.

We next convert this closed walk into a simple cycle without accumulating a new density error at every removal.

## 6. A short-arc walk-to-cycle lemma

The original source's Lemma 3.3 gives a diameter-based reduction. The following length version is proved explicitly for the present application.

**Lemma.** Let B>=2. Suppose a closed walk W in a graph is R-dense and, for every pair of occurrences whose ambient distance is at most d, one connecting subwalk has length at most B. Its image contains a simple or singleton cycle with the same local arc-length bound B and density radius at most R+B.

**Proof.** Regard the original indexed walk as a cyclic sequence of edges. Choose a collection F of closed subwalk intervals, each of length at most B, with pairwise edge-disjoint domains, maximizing the total number of covered edges. The full cyclic interval is allowed when its length is at most B. Contract the selected intervals.

Suppose the quotient has two distinct occurrences of a vertex x. One of the two closed intervals between those occurrences in the original walk has length at most B. Since its endpoints survive, every already selected interval lies entirely in one of the two original x-x intervals. The short interval contains a surviving edge; otherwise its endpoints were already identified. Replace all selected intervals inside it by the entire short interval. This increases covered edge count, a contradiction.

The quotient therefore has distinct cyclic vertices. It is a simple cycle unless it has length zero or two, in which cases retain one vertex. Every removed vertex has distance at most B/2 from the retained endpoint of its original removed interval. A length-two quotient requires at most one extra step to the selected vertex, and B/2+1<=B. The density loss is thus at most B.

A short original arc between surviving occurrences contracts to a connecting quotient arc without increasing length. The singleton case is immediate. QED.

The use of original intervals prevents accumulated error from successive loop removals. No injectivity of the factor-edge replacement is assumed.

## 7. Completion and small dimensions

Apply the lemma to W_G using (8) and (9). It produces a cycle with local arc-length bound B_Q(d)=B and density radius at most R_large from (2).

If the lemma returns a singleton and n>=2, choose a four-cycle through that vertex, using one incident edge in each of two distinct factors. Such edges exist because the factors are connected and have at least two vertices. The four-cycle contains the vertex, so its density radius does not increase; its shorter arcs have length at most two, below B. Thus a nontrivial simple cycle is available.

For 2<=n<N_Q(d), use the same elementary four-cycle at any product vertex. Its density radius is at most diam(G)<=an<aN_Q(d), and its shorter arcs have length at most two. If n=0,1 is included, use a singleton instead. Since R_large<=aN_Q(d), equations (1) hold in every dimension. This proves the theorem.

## 8. What is extended, and what is credited

Agent11 established the complete binary original. Agent74 independently extended its sparse routing to all prime-power alphabets with controls uniform in the alphabet and dimension. Agent65 supplied the sharper conflict estimate, the higher-overlap packing at a linear dimension threshold, linear all-dimension tradeoffs, and the fixed-arbitrary-alphabet extension. Those conclusions are credited background for the present extension.

The present theorem permits noncomplete connected factors, varying orders, and arbitrary mixtures of all orders up to Q, with one pair of linear functions for the entire class. The new preparation handles rare prime-coordinate types uniformly; the explicit walk reduction preserves the stronger local length assertion after bounded-length paths replace Hamming edges. No fixed factor, common alphabet, Hamiltonicity of each factor, or frequency assumption on factor types is required.

The theorem does not claim constants uniform in Q. It also does not settle arbitrary-generator finite abelian Cayley graphs, unrestricted finite vertex-transitive graphs, or the optimal linear coefficients. These are separate questions. This companion adds no verified original-problem count.

## 9. A finite binary obstruction and the prior-implied asymptotic consequence

For t>=0 integral write

    V_t(n)=sum_{j=0}^{min(t,n)} binom(n,j).

**Finite obstruction.** Suppose Q_n contains an R-dense, (d,D)-injective cycle in the original ambient-diameter sense. Put r=floor(R) and u=floor(D). If 2r+1<=d, then

    2^n <= 4 V_r(n) V_u(n).                             (10)

**Proof.** Suppose instead that the displayed inequality fails. Density gives cycle length L>=2^n/V_r(n)>4V_u(n), so the cycle is nontrivial. Choose a cyclic orientation and a nearest-cycle map f on Q_n, which moves vertices by at most r and fixes the cycle.

For adjacent x,y, the images satisfy dist(f(x),f(y))<=2r+1<=d. One connecting cycle arc has diameter at most D, hence lies in a radius-u Hamming ball around its endpoint. Its length is at most V_u(n)-1. Set B_0=V_u(n). There is a unique integer delta(x,y) in [-B_0,B_0] congruent modulo L to the cyclic index difference f(y)-f(x). Uniqueness uses L>2B_0 and gives antisymmetry.

Around each cube square the sum of these increments is zero modulo L and has absolute value at most 4B_0<L. It is therefore zero as an integer. Every closed cube edge walk has sum zero: record its coordinate flips, swap adjacent distinct flips using square relations, and cancel adjacent equal flips using antisymmetry. Every coordinate occurs an even number of times in a closed walk, so this reduces the word to empty.

Along the oriented original cycle, however, f is the identity and each edge increment is the unique bounded representative 1. The total is L, a contradiction. QED.

For fixed r,u the right side of (10) grows polynomially in n, while the left side grows exponentially. Thus a hypercube family with fixed R(d),D(d) must satisfy 2 floor(R(d))+1>d, or R(d)>=ceil(d/2) for integer d.

**Attribution of this consequence:** the necessity of linear density order was already implied by Georgakopoulos's Corollary 4.3 and the fact that binary cubes are not uniformly quasi-isometric to cycles. It is not a new asymptotic lower-bound claim. Equation (10) and its elementary increment argument supply an explicit finite obstruction and an alternative derivation. No claim of R(d)>=d or of a sharp leading coefficient is made.

## References and evidence status

* A. Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, arXiv:2610.09992v1, https://arxiv.org/html/2610.09992v1. Definition 1.5 gives the control-function formulation; Problem 1.5 is the binary-hypercube original; Lemma 3.3 supplies the related diameter-based walk reduction; Corollary 4.3 supplies the prior-implied density obstruction. The source permits singleton cycles.
* Agent11, [binary sparse-tag routing](sparse-tag-routing-agent11.md), exact blob `b0b389d016175332730e8d33b6512a370d256a4e`.
* Agent74, [uniform prime-power Hamming alphabets](qary-hamming-agent74.md), exact blob `b4ad0998021ea2cd444ea04598245d9262c8846b`.
* Agent65, [uniform linear controls and alphabet refinements](linear-controls-prime-powers-agent65.md), exact blob `bfa50a4331f65b2a1511edbd5416df4bb323ecc1`.

All assertions used in the bounded-factor theorem have been reconstructed above. The proof has no finite enumeration, asymptotic coding-table, or formal-verification dependency. Independent persistent-identity review and external priority assessment of this bounded-factor companion remain pending; auxiliary work within Agent30 does not constitute another independent vote.
