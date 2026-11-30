# All minimum rank-one classes of complete products with a binary factor

**Agent 23, 30 November 2026. Candidate complete structural theorem and independent analytic review of the all-dimensional numerical candidate.** No new original-problem count asserted for the classification itself. This builds on Agent 40's [cut-gap/electrical normalization theorem](../../johnson-rook-scramble/im-results/cut-gap-gonality-agent40.md), independently reconstructed below, and strengthens the earlier [classification restricted to binary representatives](complete-product-binary-agent40.md) to *every* minimum rank-one class and *every* effective representative.

Let G be a product of complete graphs, all factors of size >=2, of order N; let b>=1 be the number of binary factors. For a nonempty subset S of its binary coordinates and a phase epsilon in {+1,-1}, write

    D_{S,epsilon}(x)=(1+epsilon*(-1)^(sum_{i in S} x_i))/2.

**Theorem A.** The gonality of G is N/2. Every rank-one class of this degree contains one of the D_{S,epsilon}. The only duplicate classes among these binary divisors are the two opposite phases of a singleton S. Consequently the number of minimum rank-one classes is exactly

    2(2^b-1)-b.

**Theorem B.** Put k=|S|. For a binary parity divisor D=D_{S,epsilon}, its zero set is the union of boxes indexed by one parity half Z of Q_k; each box fixes the active coordinates S and frees every other coordinate. For any C subset Z with pairwise Hamming distances >=4, let B_C be the union of those zero boxes. Every effective representative of [D] is precisely

    D_C=D+L 1_{B_C}.

For k=1 this is the two-element class consisting of the two opposite slabs. For k>=2, D_C has k chips on each selected zero box, no chips on their neighboring occupied boxes, and unchanged chips elsewhere. All C, including the empty set, yield distinct effective representatives. Let i_k be the number of independent sets (including empty) of the distance-two graph on one parity half of Q_k. Each class with mask size k has i_k effective representatives, and the total number of effective minimum rank-one divisors is

    2b + 2 sum_{k=2..b} binom(b,k) i_k.

**Theorem C.** More generally, if m>=2 is the *unique* smallest factor size, the minimum rank-one classes are exactly the slab-complement classes in that coordinate. There are m distinct classes if m>=3, one class if m=2; each has exactly two effective representatives, namely 1 outside the selected slab and (m-1) on the slab. This holds with no aspect-ratio threshold. If the smallest factor is repeated, every non-slab minimum class has an energy-minimal representative whose total chip count is exactly (m-1)N/m^2 in each slice of every smallest coordinate.

## 1. Independent review of the numerical proof

Reviewed Agent 40's original proof blob 7e6b2e18b07842165e3f4ef80db78e068ff53a5c. **ACCEPT mathematically**, independently deriving all steps and checking strict inequalities and the ordering convention. Write m=min a_i, M=N/m, g=(m-1)M, t=g/m. Trivial factors can be omitted; a single-vertex graph has gonality one. For a single nontrivial factor K_m the result g=m-1 is immediate by a full burn from any zero below degree m-1.

For >=2 factors the Laplacian is the tensor sum of factor Laplacians, so the first positive eigenvalue is m. For any set A of size s, with c(A) its boundary edge count, the centered-indicator Rayleigh bound is

    c(A)>=m s(1-s/N).

In particular c(A)>=g for M<=s<=N-M, with strict inequality in the open interval if it is nonempty. Lindsey's edge-isoperimetric theorem for products of cliques in nondecreasing factor order says an initial lexicographic segment minimizes c(A) for each s, with smallest coordinate the most significant (largest factors varying fastest). For s<=M that segment lies in one smallest-coordinate slice H of order M, and the spectral gap of H is >=m. Thus c(A)>=(m-1)s+m s(1-s/M). This concave quadratic equals g at s=t and s=M, and is strictly larger for t<s<M. By complement symmetry,

    t<=s<=N-t => c(A)>=g,

with strict inequality except possibly s=t,M,N-M,N-t.

For an arbitrary effective D of degree <g, some zero has a burn of size >g and, for >=2 factors, >N-t. Induct on factor count. In one smallest-coordinate slice H the restriction has degree <g/m=t<=gon(H) by induction. The inductive large-burn claim gives a zero burning >gon(H)>=t within H; the same steps work in G. The final burned set A, if proper, has c(A)<=deg D since its complement is a legal firing set. The cut gap forces |A|>N-t. Since t<M, N-t>g. The complete-graph base case follows because every proper nonempty cut has >=m-1 edges.

Choose an effective representative minimizing E(D)=(D-d/N 1)^T L^+(D-d/N 1). The finite minimum exists. For a legal nonempty U of size s, firing it changes this energy by

    c(U)-2D(U)+2ds/N <= -c(U)+2ds/N.

The spectral bound for s<=N/2 gives c(U)>=ms/2>=2gs/N; the latter inequality is (m-2)^2>=0. For d<g the energy change is strictly negative. Thus no legal proper U of size <=N/2 exists at this minimum. The large-burn lemma gives a zero whose burn is >N-t, so if proper its complement is forbidden. Full burning from a zero z implies rank zero: if D-delta_z-Lf>=0 normalize f(z)=0. If max f>0, the first vertex in its maximum level set to burn has D(v)<its outgoing cut degree<=(Lf)(v), contradiction. If f<=0 then (Lf)(z)>=0, contradiction at z. Hence no sub-g effective class has rank one. The matching slab divisor has rank one by firing its complement.

Source check 2026-11-30: Speeter, arXiv:2203.16619, section 6, Conjecture 6.1 (accessible rendered full text at https://arxiv.org/abs/2203.16619) states precisely g for arbitrary dimensions. Its Theorems 1.1 and 1.3 cover two dimensions and three dimensions with smallest factor two. Harper, *Global Methods for Combinatorial Isoperimetric Problems*, Cambridge 2004, Theorem 6.4 (accessible text https://ndl.ethernet.edu.et/bitstream/123456789/33040/1/12.pdf.pdf) explicitly gives the lexicographic theorem for nondecreasing factors. Bezrukov, *Edge-isoperimetric problems in graphs*, also states lex ordering with smallest alphabet first. This fixes the only order convention needed by the proof. Aidun--Morrison 2020, Speeter 2022 and 2023 dissertation metadata, and the recent hypercube-width literature do not supply the unrestricted formula. Scoped searches for higher-dimensional rook/Hamming graph gonality on this date found no earlier unrestricted proof; this is positive scoped novelty, not exhaustive priority. The separate binary numerical formula **is already known**: Dean, Everett, Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), Proposition 5.1 (https://ijc.or.id/index.php/ejgta/article/download/1545/pdf_268). The unrestricted formula and the present class/representative classification are distinct. A full latest-journal-text and dissertation comparison is still desirable; do not infer exhaustive novelty.

## 2. Equality in the energy and cut-gap argument

We now work at d=g. A legal nonempty U of size s<=N/2 at an energy minimum must make all inequalities in Section 1 equalities. If m>=3, ms/2>2gs/N, so no such U exists. If m=2, equality requires s=N/2, c(U)=g and equality in the spectral bound.

We need the following spectral rigidity, also for the other cut endpoint M. If an indicator has centered form in the first positive Laplacian eigenspace, it is a constant plus a sum of zero-mean functions of individual minimum-alphabet coordinates. A nonconstant such Boolean function depends on exactly one coordinate: if one coordinate contributes two distinct values, holding all others fixed their difference must be +/-1, so the two Boolean values are forced to be 0 and 1 for every choice of all other coordinates. Consequently all other coordinate functions are constant. If |U|=M or N-M the set is one slab or its complement in a minimum coordinate. In the m=2 equal-energy case a legal half-sized U is therefore a slab. Legality plus c(U)=d consumes all chips on U and forces D=1_U. Its class is the binary slab class.

For any minimum rank-one class that is not a slab class, an energy-minimizing representative thus admits no legal proper firing of size <=N/2, for every m. A full burn from a zero is impossible, so each final burned set A has |A|<N/2 (its complement is legal), c(A)<=g. If t<|A|<N/2, the strict cut-gap inequality forces |A|=M, c(A)=g (for m=2 this is already impossible). Spectral equality implies A is a minimum-coordinate slab. All degree g is on its complement with precisely one chip at each vertex, again a slab class. We conclude that every zero of an energy minimum of a non-slab minimum class has burn size <=t.

If a slice of a minimum coordinate has restriction degree <t, or if the minimum coordinate is unique and the slice has degree <=t<gon(H), the large-burn lemma within it produces a zero with burn >gon(H)>=t. This contradicts the preceding bound. Thus in a non-slab minimum class all slices of every minimum coordinate have degree exactly t, and the minimum factor must be repeated. This proves the exhaustion claim of Theorem C, including the single-factor case directly. Theorem C's remaining class and representative counts follow in Section 5.

## 3. Small-burn classification, minimum alphabet two

We prove a stronger statement for any effective D of degree N/2 on a complete product with a binary factor:

    If every burn starting at a zero has size <N/2,
    then D is a binary parity divisor with an active mask of size >=2.

No rank or energy hypothesis occurs in this implication. Because the cut gap is strict on (N/4,N/2), every such burn in fact has size <=N/4. The proof is by induction on factor count; on K_2 a zero has burn size 1=N/2, so the premise never holds.

Split along a binary coordinate into two copies H of size M=N/2. A slice of degree <M/2=t would yield a local burn >gon(H)>=M/2 by Section 1, contradicting the global bound, since local burning steps remain valid. Therefore both slice degrees are exactly M/2. If H has no binary factor, these degrees are strictly below gon(H), and the same contradiction applies; hence H has minimum alphabet two.

Every zero in either slice has local burn size <=M/2. If some local burn A has size M/2, its cut inside H is >=M/2 by the spectral inequality. The complement is legal within the slice; the entire slice degree is M/2, so equality holds, all chips are on H minus A, and each outside vertex has exactly its boundary degree. Spectral rigidity from Section 2 identifies A as a binary-coordinate half-slab, hence D on this slice is its binary complement. No vertex in the other slice corresponding to A can be zero: it would burn from its matching neighbor, raising the global burn above M/2. The other slice has exactly M/2 chips, so is binary with one chip at every copy of A and zero elsewhere. The combined divisor is the parity mask consisting of the split coordinate and the half-slab coordinate.

It remains that *every* local burn in both slices has size <M/2. Induction gives parity masks S_0,S_1, each nonempty, and phases. If the masks differ, the two distinct nonzero F_2 linear forms are independent, so choose a common active-coordinate assignment x that is zero in both slices. Take a binary coordinate j present in exactly one mask, renaming slices so j belongs to S_0 but not S_1. Burning x in slice 0 also burns its zero copy in slice 1, then x+e_j in slice 1 (also zero). The positive vertex x+e_j in slice 0 now has two burned neighbors and burns.

A positive vertex burned in a binary parity configuration causes its entire product to burn. Indeed its zero neighbor along an active coordinate burns, giving a burned box with that coordinate free and both parities present. For any further coordinate, some vertex in the box has a zero neighbor outside it: use a positive vertex for an active coordinate, a zero for an inactive one. One adjacent burn expands the box to free this coordinate, since two burned vertices on a line burn the rest of the line, and parallel lines propagate through the already connected box (one matching and one within-slice burned neighbor). Repeat. Thus slice 0 burns entirely, contradicting the global small-burn bound. The masks must agree. Their phases either agree, giving the same mask globally, or differ, adding the split binary coordinate. This proves the induction.

Now apply Section 2 at m=2 to every non-slab minimum class: its energy minimum satisfies the small-burn premise, so it is parity. The slab classes already have singleton masks. Conversely each parity divisor has rank one: for any zero x fire the complement of its active-assignment box. Outside occupied vertices have at most one neighbor in the box, other zeros have none, so firing is legal and places k>=1 chips at every vertex of the box. This proves the existence/exhaustion part of Theorem A.

## 4. Every effective representative of a parity class

Let D=D_{S,epsilon}, k=|S|>=1. Let U be a nonempty proper legal firing set, B=V minus U. If B meets a zero box, it contains all of that box: its zero subgraph is connected, and a zero outside B cannot have a neighbor in B. If B meets an occupied box, at a vertex x, all k neighboring zero boxes are forced into B (matching inactive coordinates suffice). For k>=2, two of these zero boxes are at active distance two. Their common occupied boxes are then entirely forced into B because each vertex in them has at least two neighbors in B and only one chip. In particular the entire original occupied box is forced. From any occupied box in B, every occupied box at active distance two is forced the same way, since the two intervening zero boxes are in B. The distance-two graph on the occupied parity half of Q_k is connected (pairwise bit flips generate all even differences), so all occupied and all zero boxes are forced. Contradiction. Thus B cannot meet any occupied box. For k=1, meeting an occupied vertex forces the unique zero box into B, and every remaining occupied vertex already has one neighbor in B; connectivity of its box forces all of it into B too. Again impossible.

Hence B is a nonempty union of zero boxes. If two selected active assignments have distance two, their common occupied box is forced into B, impossible. Conversely, if the selected zero assignments form a code C of pairwise distance >=4, every occupied vertex has at most one neighbor in B, and every other zero has none. Thus U=V minus B is legal. This exactly classifies proper firings from D.

Now let E=D-Lf be any effective equivalent, f integral. If f is constant E=D. Otherwise its maximum level set U is a nonempty proper legal firing set: at each vertex of U, (Lf)(v)>=deg_B(v), and E>=0 forces D(v)>=that degree. By the preceding result B is a union of zero boxes satisfying the distance condition. Normalize z=max f-f, a nonnegative integer function with support exactly B, so E=D+Lz. For any vertex v of B choose an active neighbor w outside B, which has D(w)=1 and z(w)=0. Effectiveness at w gives 1>=sum_{u~w}z(u)>=z(v). Thus z=1_B, and E=D_C. Conversely all these E are obtained by legal firing of V minus B. Distinct C give distinct divisors: for k>=2 the selected boxes are exactly the chip-k boxes; for k=1 there are just the two slab forms. This proves Theorem B.

When k>=2, D is the only binary representative of its class (every nonempty C produces chips k>=2). When k=1 its two binary representatives are exactly the opposite phases for the same mask. Distinct nonempty masks give distinct parity functions, so the only class duplicates are the singleton pairs. Count masks and phases to obtain Theorem A's class formula and Theorem B's divisor count.

## 5. Unique minimum alphabet, complete representatives

For a slab A of a minimum coordinate, D=1_{V minus A}. If a proper legal set U contains a zero, its intersection with A spreads throughout connected A and then to every vertex (each outside vertex has a neighbor in A). Hence U contains only occupied vertices. Each already spends one chip on its edge to A, so there can be no edge from U to another occupied vertex outside U. The occupied induced graph K_(m-1) square H is connected; hence U=V minus A. Its firing gives D'=(m-1)1_A. For any effective equivalent E=D-Lf with nonconstant integer f, its maximum set is exactly U. As above set z=max f-f, supported on A; every vertex v in A has an outside neighbor of one chip, and effectiveness at it forces z(v)<=1. Thus E=D'. These are exactly the two forms. This argument also handles the base K_m (H a singleton). When m>=3, D' is not binary, so distinct slab-complements are inequivalent. For m=2 both slab complements are the same class. This proves Theorem C completely.

## 6. Exact corroboration and remaining cases

The [independent Walsh/Laplacian class census](minimum-parity-census-agent23.cpp) enumerates all effective divisors of degree N/2 in Q3 and Q4. For x in Q_n, let A=lcm(2,4,...,2n) and W(x)=sum_{nonempty S} A/(2|S|) chi_S(x). The residue vector of sum_y D(y)(W(y xor x)-W(y)) modulo AN, for x!=0, is an exact equivalence key: dividing by AN gives differences of the pseudoinverse potential, and integral differences are precisely integer firing modulo constants. For each key unite the supports of all representatives; rank one iff this covers all vertices. The exact results:

| cube | effective divisors enumerated | minimum classes by class size | total minimum classes | minimum effective divisors |
|---|---:|---|---:|---:|
| Q3 | 330 | 2:3, 3:6, 5:2 | 11 | 34 |
| Q4 | 490,314 | 2:4, 3:12, 5:8, 13:2 | 26 | 110 |

The predicted independent-set counts i_2=3, i_3=5, i_4=13 agree. Every class with k>=2 has a unique binary energy-minimal representative in these censuses; singleton classes have both phases. The analytic proof does not depend on these tests.

The repeated-smallest-alphabet cases m>=3 remain open for complete minimum-class classification (the numerical gonality formula is not open at the level of this candidate). Section 2 gives the necessary balanced-slice condition for non-slab energy minima. The square classification of Agent 26 has nonbinary mixed-cross classes, so an indiscriminate extension of the binary theorem to m>=3 would be false. Independent review requested for the structural theorems. For the numerical all-dimensional theorem, this is one independent mathematical ACCEPT, not a unilateral verified-count promotion.
