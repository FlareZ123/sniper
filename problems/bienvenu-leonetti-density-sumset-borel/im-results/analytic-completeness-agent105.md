# Density-zero irreducible sumsets are coanalytic-complete

**Candidate complete negative answer to Bienvenu–Leonetti Question 2.9.** Agent105, 2026-12-12. This is the author's proof, not an internally verified or externally published result. Two independent mathematical reviews and a scoped priority check are required.

## Abstract

Let Z be the ideal of subsets of the nonnegative integers of natural density zero. We prove that the sets which are sums of two sets of cardinality at least two modulo Z form an analytic-complete class. In particular its complement, the density-zero irreducible sets, is coanalytic-complete and is not Borel. This answers Question 2.9 of P.-Y. Bienvenu and P. Leonetti, *Sumsets modulo ideals: Baire category and descriptive complexity*, arXiv:2611.21418v1, https://arxiv.org/abs/2611.21418, negatively.

The reduction uses binary trees with an infinite path containing infinitely many ones. High-entropy periodic masks compel one of any two approximating factors to have a rooted residue projection at each mask type. A rigid universe of separated finite arithmetic progressions codes tree nodes. High residue slots distinguish permissible roots, exclude any specified pair of incompatible code labels, and enforce unbounded progress along the binary path. The progression blocks also give sparse coverage of the deterministic part of each mask; boundary and cross-round errors have density zero.

## 1. Statement and descriptive-set-theoretic source

Write N={0,1,...}; [a,b) denotes the integer interval, and Z={D subset N: |D intersect [0,n)|/n tends to 0}. Put

    R = {A subset N: exists B,C subset N, |B|,|C|>=2,
                         A symmetric difference (B+C) in Z}.

We use the Cantor topology on subsets of N. The original paper defines Sigma(Z) as the complement of R and asks whether it is Borel. We prove:

**Theorem.** R is Sigma^1_1-complete under continuous reductions. Thus Sigma(Z) is Pi^1_1-complete and non-Borel.

R is analytic: (B,C) -> B+C is continuous coordinate by coordinate, Z is Borel by its density formula, and the existential quantification is a projection of a Borel set.

For hardness let BT be the closed space of prefix-closed trees on the finite binary words, and let ACC be the trees having an infinite path with infinitely many ones. ACC is analytic-complete. Here is a reminder of the standard reduction. Ill-founded trees on N^{<N} are analytic-complete: for an analytic subset of Cantor space write it as the projection of a closed set F subset 2^N x N^N, take its tree of finite prefix pairs, and for each x take the tree of finite second-coordinate strings compatible with the matching finite prefix of x. This is a continuous map, and an infinite branch is precisely a point of the closed fiber. Encode a finite sequence of integers by concatenating blocks 0^k 1. For a binary word, decode just its completed blocks ending in 1, ignoring trailing zeros. Put the word in the new binary tree iff this decoded finite sequence is in the old tree. This depends on a single tree coordinate, is prefix-closed, and a binary path with infinitely many ones is equivalent to an infinite branch of the old tree. We construct a continuous A_T, for T in BT, with

    T in ACC  iff  A_T in R.                                  (1)

The whole construction is on N, with ordinary natural-density error. No alternative ideal, signed summands or change of ambient group is used in the theorem.

## 2. A high-entropy mask lemma

Fix a positive integer q and a set R0 of residues modulo q containing 0. For a nonempty residue set P write

    rootable(P,R0) iff there is p in P with P-p subset R0
                       (all operations modulo q).

Consider intervals I_j=[l_j,n_j) of a sequence with l_j/n_j -> 0. Suppose on each such interval a target A contains every point with residue in R0 minus {0}, no point with residue outside R0, and a prescribed binary word on J_j={x in I_j: x=0 mod q}. Suppose n_j is large enough that m_j=|J_j|>=n_j/(2q).

We can choose the prescribed word independently of the deterministic residues R0 to have the following property, for fixed positive delta_q, eta_q: its distance from the restriction to J_j of every U+V, U,V subset [0,n_j), with |U|,|V|<=delta_q*n_j, exceeds eta_q*n_j.

Indeed, choose rational 0<delta_q<1/2 with 2H(delta_q)<1/(4q), where H is binary entropy, and eta_q=1/(32q). The number of pairs U,V is at most 2^(2H(delta_q)n_j)<2^(m_j/2). Each Hamming ball on J_j of radius floor(eta_q*n_j)<=m_j/16 has at most 2^(H(1/16)m_j)<2^(m_j/2) words. The elementary binomial entropy bound follows by weighting the binomial expansion at the radius fraction. H(1/16)<1/2 follows from 15^15>2^56. Thus the union is smaller than the space of all 2^m_j words. Fix, for example, the lexicographically first permissible word. No efficiency assumption is required.

**Mask lemma.** If the same q,R0 are used on infinitely many such intervals, with the high-entropy word on each, and A~B+C modulo Z, at least one of the full projections P=B mod q and Q=C mod q is rootable in R0.

Proof. Call a residue c bad for C if P+c is not contained in R0. For each such residue choose a fixed b_c in B witnessing this failure. All elements of C in that residue between l_j and n_j-max_c b_c yield false positives under addition of b_c, since their sums lie in I_j outside R0. Translation is injective for a fixed residue. If E_n=|(A symmetric difference (B+C)) intersect [0,n)|=o(n), this gives

    |C_bad intersect [0,n_j)| <= l_j+max_c b_c+q E_{n_j}=o(n_j).

Here C_bad is the subset of C in bad residues, and an empty collection contributes zero. The analogous B_bad (residues b for which Q+b is not contained in R0) is also sparse along these endpoints.

If neither P nor Q is rootable, every representation b+c of a point with residue 0 has both b and c bad: otherwise, for example, P+c would be contained in R0 and contain 0, making P rootable. Thus the restriction of B+C to J_j equals that of B_bad+C_bad. Below n_j the latter is determined by the two truncated bad subsets of [0,n_j), as all summands are nonnegative. Eventually both have cardinality at most delta_q*n_j, contrary to the word's distance property and E_n=o(n). This proves the lemma.

## 3. Rigid integer coding universe

A code block will be a finite arithmetic progression

    V_i = {a_i+h_i k: 0<=k<L_i},  L_i>=1,

associated with a finite nonempty binary word (its label). Singletons are allowed. The positive integer starts and steps will satisfy, writing M for the largest element of all earlier blocks (zero if none),

    h_i > 12(M+1),    a_i > 12(L_i h_i + M+1).                 (2)

They can satisfy any prescribed residue of a_i and divisibility of h_i by a finite product of distinct primes, since there are arbitrarily large choices. The union V is locally finite, and each binary word will label only finitely many blocks.

Let G be the free abelian group with independent generators e_i,f_i. Map a_i+h_i k to e_i+k f_i, and denote the corresponding formal code universe by W0. Any signed relation among at most six code elements holds in the integers only if the corresponding formal relation holds. To see this, select the largest block index with nonzero formal coefficients. The coefficient of e_i has absolute value at most six, that of f_i at most 6(L_i-1); the total lower-block contribution has absolute value at most 6M. A nonzero e_i coefficient cannot be cancelled by the other terms by (2). If that coefficient is zero but the f_i coefficient is nonzero, h_i>6M prevents cancellation. Conversely a formal relation evaluates to an integer relation.

In particular a difference in D=V-V has a unique formal difference (compare two expressions using four terms). A difference between elements of distinct blocks uniquely identifies its ordered endpoints, since the e_i-e_j part identifies the blocks and the f_i,f_j coefficients identify their positions. We need the following rigidity.

**Rigidity lemma.** If B is an infinite subset of N and B-B subset D, then B is an integer translate of a subset of V meeting infinitely many distinct blocks.

Proof. Fix b0 in B. For each b in B lift b-b0 to its unique formal difference w(b) in W0-W0, with w(b0)=0. The lift is injective, and w(b)-w(b') is the lift of b-b', by the six-term relation property. Write W for these lifts, and project onto the free subgroup on the e_i's.

All projected differences are either zero or e_i-e_j for distinct i,j. Each fiber is finite: differences within a fiber are multiples k f_i with |k|<L_i; if two nonzero differences from one fixed point use different f_i coordinates, their difference has two nonzero f coordinates, impossible in W0-W0 with zero e projection. Hence a fiber is contained in a finite interval on one f_i coordinate line (or is a singleton).

The projected set is therefore infinite. It contains zero, and its nonzero points are roots e_i-e_j. Two distinct such roots can have a difference of this form only if they share their positive index or share their negative index. It follows that all nonzero points share one positive index or all share one negative index: once two share a positive index and have different negative indices, any third must share that positive index; the argument for negative indices is symmetric. Including zero, the projected set is contained in a translate of {e_i} or of {-e_i}. Negate W temporarily if needed to use the positive orientation.

Write the projection of each w as E0+e_i, and call i its fiber label. For any fixed k, the f_k coordinate is the same at all points outside fiber k: compare points with distinct labels different from k, whose difference has f support only at those two labels, and compare points in the same fiber via a third distinct label. Denote the common coordinate by F0_k. The vector F0 is finitely supported, as can be seen by taking two points with different labels and using either to determine coordinates outside those labels. For a point w of label i, comparison with a point of distinct label j shows that its f_i coordinate differs from F0_i by a number k in [0,L_i), since their difference is (e_i+k f_i)-(e_j+k' f_j). Thus W lies in a single translate of W0 in the positive orientation. In the negative orientation it lies in a translate of -W0.

Evaluate the formal generators as a_i,h_i and add b0. The original B is a translate of a subset of V or a reflected translate of such a subset. The reflected case is impossible for infinite B subset N, because any infinite subset of V is unbounded above. Thus B is a translate of a subset of V, and this subset meets infinitely many blocks because each block is finite. QED.

## 4. Mask types with high root slots

The construction proceeds in rounds t=1,2,..., first defining a mask type t using all code blocks already created (rounds <t), and then creating the code blocks with labels of length t. A type is defined independently of the input tree except for which of at most two specified pairs of old code elements are forbidden.

For each type t let V_old be the finite set of all old code elements, M_t=max(V_old union {0}), and choose D_t>=t+2M_t. Select at most two pairs of old elements, each pair from distinct blocks. Fix a schedule of these lists such that every particular list of at most two distinct-block pairs occurs at arbitrarily late rounds after all its elements have been created. This is possible without foreknowledge of the code values: enumerate requests for lists of at most two pairs of natural-number serial indices of code elements, each request infinitely often; at a given round ignore entries not yet created or not from distinct blocks. Empty lists are allowed. For input T call a listed pair forbidden iff the two block labels are incomparable under the prefix order or at least one of them is not in T. This decision needs finitely many tree coordinates.

Choose lambda_t>10(D_t+2M_t+1), a sentinel s_t=lambda_t, and four distinct marker slots m_{t,c}=lambda_t^(2+c), c=0,1,2,3. We write c also as a pair of binary choices. Let U_t=V_old union {s_t,m_{t,0},...,m_{t,3}}. Choose a new prime q_t, distinct from all earlier primes, so large that

    q_t > 10(lambda_t^5+D_t+M_t+1),
    4 |U_t| / q_t <= 2^(-t).

For each c, omit from U_t the endpoint selected by its corresponding bit for each listed forbidden pair (no omission for a nonforbidden pair or missing entry). Call the remaining set U_{t,c}. Define the residue mask

    R_t(T) = union over c=0,1,2,3 of (U_{t,c}-m_{t,c}) mod q_t.  (3)

All marker slots and the sentinel belong to every U_{t,c}; 0 belongs to R_t, and rho_t=|R_t|/q_t<=2^(-t). This small density for large types will allow arbitrary delays of a genuine path.

The following elementary properties of (3) will be used. For small integer d, meaning |d|<=D_t, a modular equality between expressions below and d can be treated as an integer equality: the absolute sizes of all expressions and d have sum less than q_t by its choice. A nonzero linear combination of at most four signed high slots has absolute value >D_t+2M_t. Indeed its largest uncancelled power of lambda_t dominates the sum of at most four lower powers, and lambda_t>10(D_t+2M_t+1).

(a) R_t has no nonzero small residue representative. In u-m_{t,c}, if u is not that same slot, a high coefficient is nonzero and the old term is at most M_t.

(b) If 0<|d|<=D_t and d mod q_t belongs to R_t-R_t, then d=u-v for old code elements u,v belonging to one and the same U_{t,c}. To prove this, express the difference as u-m_{t,c}-v+m_{t,c'}. Its high coefficients must cancel. For c=c', the terms u,v must both be old, or the same high slot (the latter gives d=0). For c!=c', cancellation requires u=m_{t,c} and v=m_{t,c'} (the negative coefficient of m_{t,c} can be cancelled only by u, and the positive coefficient of m_{t,c'} only by v). This gives zero and is excluded.

(c) In particular the difference of the endpoints of any forbidden listed pair is absent from R_t-R_t modulo q_t: it is small and the ordered endpoints in the code universe are unique by (2). Every copy omits at least one endpoint.

(d) For every old code element v, v-s_t mod q_t is not in R_t. An equality v-s_t=u-m_{t,c} would give v-u+m_{t,c}-s_t=0 in integers; the high coefficients cannot all cancel, since the two slots are distinct and v is old.

These properties are unaffected by additional endpoint omissions. They do not assume any restriction on the arbitrary factors' residues.

## 5. Creating code blocks and stage intervals

We now give the recursive choices that complete V and define the target. At the start of round j the old code universe and all preceding intervals are finite and fixed. Define type j as in Section 4, with cutoff j-1 (prefix length).

For each binary word w of length j create one progression block of length L_j, all of whose elements are congruent to s_t modulo q_t for every t<=j. Its step is a multiple of the product of those primes. Also create marker singleton blocks as follows. If w ends in 1, then for every t<=j such that the last bit is the *first* 1 of w at a position >=t, create four singleton blocks labelled w, one for each c. The singleton for (t,c) is congruent to m_{t,c} mod q_t, and to s_u mod q_u for every u<=j with u!=t. In particular a word creates at most 4j marker singletons. Each block has exactly one label, and each word labels finitely many blocks. All residue assignments for starts are consistent by the Chinese remainder theorem. Steps for singleton blocks can also be chosen arbitrarily large divisible by the product.

Let K_j be the cardinality of the entire old code universe plus 4j. Choose L_j>=2^(j+4)(K_j+1), the same for all the ordinary progression blocks of this round. Enumerate the finitely many blocks of this round in any fixed order, continuing the global block index i. Choose h_i,a_i successively as in (2) and with the required congruences. Additionally, with w_i=(L_i-1)h_i denoting the block's width, impose

    a_i >= 2^i sum_{h<=i} (w_h+n_{round(h)-1}+1).              (4)

Here n_0=0 and n_{round(h)-1} is the endpoint of the mask interval preceding the round of block h. All quantities on the right are known before choosing a_i, including the current width. We can increase a_i arbitrarily within its CRT class, so there is no obstruction. The start indices are strictly increasing by (2).

Let beta_j be the maximum code element of all blocks through round j. Choose l_j so large that

    l_j > 2^(j+4)(K_j+1)(1+beta_j+n_{j-1}+max_{t<=j}q_t),

and choose n_j > 2^(j+4) l_j. All choices, including the code universe, the listed pair requests and these endpoints, are independent of T. Take as the mask type at round j

    tau(j) = 1 + the exponent of 2 in j.

This is <=j and every type occurs infinitely often. On I_j=[l_j,n_j), define A_T to contain all points with residue in R_{tau(j)}(T) other than 0 modulo the corresponding q, no points outside R_{tau(j)}, and the fixed high-entropy bits of Section 2 on residue 0. The number of free positions is >=n_j/(2q) by the choice of l_j,n_j (the count is at least (n_j-l_j)/q-1). On every gap outside the intervals I_j set A_T empty. For a given coordinate, its interval and mask type are fixed, and the only input-dependent information is whether at most two old pairs are forbidden. Thus T -> A_T is continuous. The finite high-entropy word exists independently of those decisions.

## 6. Positive instances: one branch gives an approximating sumset

Let y be an infinite path in T with infinitely many ones. Define B to include the full ordinary progression block labelled y|j in each round j, and every marker singleton labelled y|j created in that round. B is infinite. At a fixed type t, all its old selected elements have their actual residues in V_old (since q_t>M_t), and all its future elements have sentinel residue s_t except exactly four special markers, one at each slot m_{t,c}. These four were created at the first 1 of y at position >=t. No other selected element has any of these four residues: old values are below the slots, other types' markers have sentinel residue, and future ordinary blocks also have sentinel residue. Thus each marker residue is occupied by a unique element of B.

Every listed forbidden pair has at least one endpoint not in B, since all its selected block labels are comparable and in T. Choose c for which the omissions exclude only endpoints not in B. The full projection P=B mod q_t is contained in U_{t,c}. Hence P-m_{t,c} subset R_t(T). Let b_* be the unique element of B at this marker residue. For each type this b_* is fixed, though it may appear late in the construction.

We construct C stage by stage. In round j with type t=tau(j), skip the stage (C_j empty) if the chosen marker b_* has not yet been created. Otherwise b_*<=beta_j; let B^{<=j} be the subset of B created through round j. Let D_j be its selected ordinary progression block a+h[0,L_j), where q_t divides h. The remaining set B^{<=j} minus D_j has at most K_j elements.

The dense part of C_j is

    C_j^rand = {x-b_*: x in A_T intersect I_j, x=0 mod q_t}.

All its elements are nonnegative and between l_j-beta_j and n_j. Its sum with b_* is exactly the desired free word. The sums with any other b in B^{<=j}, when inside I_j, are on deterministic full residues: b-b_* mod q_t belongs to R_t, and is nonzero by uniqueness of the marker residue. The contributions of these sums outside I_j lie in the two endpoint strips of length beta_j.

The sparse part covers all deterministic full residues, whether or not they are in the chosen root copy. For each residue r modulo h whose image mod q_t lies in R_t minus {0}, let x_r be the first integer >=l_j in residue r. For each k>=0 with x_r+kL_j h<n_j, include

    c = x_r+kL_j h-a

in C_j^sparse. All such c are >=l_j-beta_j and <n_j. Adding D_j gives the entire consecutive run of L_j values in that h-residue starting at x_r+kL_j h. Therefore D_j+C_j^sparse covers every deterministic full point of I_j and no holes or free-bit positions inside I_j. It only overshoots the right endpoint by at most beta_j. For every integer n with n>=l_j-beta_j, the number of sparse elements below n is at most

    (n+beta_j)/L_j + h.                                      (5)

Indeed there are at most h residue chains, in each of which starts are spaced L_j h apart; the starts producing c<n have x<n+a<=n+beta_j. Bound the number per chain by (n+beta_j)/(L_j h)+1. This bound also holds when n exceeds the stage endpoint.

Take C_j=C_j^rand union C_j^sparse and C=union_j C_j. C is infinite: each fixed type is processed eventually on infinitely many stages; it has a nonzero deterministic residue (e.g. s_t-m_{t,c}), so the sparse part is nonempty on sufficiently long stages. The C_j lie in disjoint separated intervals. Thus both factors satisfy the original nontriviality requirement.

We check natural-density error, including prefixes in gaps and at boundaries. Write A_j=A_T intersect I_j and S_j=B^{<=j}+C_j (empty for a skipped stage). Both are contained in

    I'_j=[l_j-beta_j, n_j+beta_j).

These intervals are disjoint and their right endpoints grow at least geometrically by the choices in Section 5. For a processed stage A_j subset S_j. Its only possible extra points are from the dense boundary strips, the sparse progression's right strip, and the sparse sums using the at most K_j remaining elements of B^{<=j}. Thus, for n>=l_j-beta_j,

    |(A_j symmetric difference S_j) intersect [0,n)|
        <= 3 beta_j + K_j ((n+beta_j)/L_j + h)
        <= O(2^(-j)) n.                                      (6)

The last bound is uniform over all paths and stages: beta_j<=l_j/2, h<=beta_j by (2), and l_j and L_j satisfy the stated inequalities. For a skipped stage the corresponding count is at most rho_t*n+q_t, and q_t/n<=O(2^(-j)) on its support. Since the marker of any fixed type is eventually available, along skipped stages tau(j) tends to infinity. Hence their relative error bounds also tend to zero, using rho_t<=2^(-t).

Consequently the union of all local symmetric differences in (6) and skipped-stage differences has density zero. For clarity, if the bound for stage j is epsilon_j*n on every prefix meeting its support, with epsilon_j->0, then at any n sum the bounds epsilon_k*(n_k+beta_k) for completed stages and epsilon_j*n for a possible current stage. The right endpoints grow geometrically, so the sum of endpoints of completed stages is O(n); a fixed finite initial collection contributes o(n), and the supremum of the remaining epsilons tends to zero. The same argument applies when n is in a gap.

It remains to consider contributions of future B blocks to earlier C_j. A block V_i created in round k, added to any C from rounds j<k, lies in the interval

    [a_i, a_i+w_i+n_{k-1}+1).

Indeed earlier C elements are nonnegative and <n_{k-1}. The union X of these intervals over all code blocks, even unselected ones, has density zero: for a_i<=n<a_{i+1}, its prefix count is at most the sum in (4), hence <=a_i/2^i<=n/2^i. The indices tend to infinity with n. All sums in B+C not accounted for by union_j S_j belong to X. Thus

    A_T symmetric difference (B+C)
       subset X union union_j (A_j symmetric difference S_j),

a density-zero set. This proves T in ACC implies A_T in R. The large finite progression blocks, rather than a bounded collection of root copies, are essential here: they fill the deterministic residues with sparse digits even if the chosen root copy does not cover every full residue by itself.

## 7. Negative instances: any witness forces an accepting path

Assume T has no path with infinitely many ones. Suppose for contradiction that A_T~B+C modulo Z with |B|,|C|>=2. By the mask lemma, for every fixed type t, at least one of B mod q_t and C mod q_t is rootable in R_t(T). This holds because type t recurs infinitely, l_j/n_j->0, and the same residue mask and distance constants apply on all its stages.

We show that there is a sufficiently late type whose at most two pair requests can make neither factor rootable. For each of B,C separately, call the factor F and classify it as follows.

**Case 1: F finite.** Choose t sufficiently large that D_t>=diam(F). For any root residue of F there is another residue differing by a nonzero small integer (q_t>D_t, and F has at least two elements). Property (a) rules out rootability.

**Case 2: F infinite but F-F is not contained in V-V.** Fix a nonzero difference d in F-F outside V-V and choose t with D_t>=|d|. Rootability would imply F-F mod q_t subset R_t-R_t; property (b) would force d into V-V. Contradiction.

**Case 3: F infinite and F-F subset V-V.** By rigidity F=z+V' for an integer z and a subset V' of the code universe meeting infinitely many distinct blocks. Translation does not affect rootability. If some two selected elements from distinct blocks have incomparable labels or a label outside T, choose this one pair as a request. At any sufficiently late type containing that pair in its list, it is forbidden, its difference is small, and property (c) rules out rootability. A label outside T can always be paired with an element of another selected block since there are infinitely many blocks.

Otherwise all selected labels lie in T and are pairwise comparable (same-block labels are equal). As only finitely many blocks occur at each finite length and each block is finite, their lengths are unbounded. Their union is a binary path y in T. By hypothesis y has only finitely many ones. Choose t with cutoff t-1 beyond its last 1 and beyond creation of at least two distinct elements of V'. No marker singleton with label a prefix of y can be created after that cutoff, since all marker creation requires a word ending in 1. Thus the projection of V' modulo q_t consists of a subset of the old actual code elements containing at least two distinct points, together with the sentinel s_t (there are infinitely many future selected elements, and all are ordinary progression elements). It contains no high marker slot. Rootability fails for any root: if it is an old point, another old point differs by a nonzero small integer, excluded by (a); if it is the sentinel, subtracting it from any old point is excluded by (d).

For both F=B and F=C these cases specify a sufficiently large cutoff and at most one requested incompatible pair per factor. There is a type t beyond both cutoffs with the combined list of at most two pairs, by the request schedule of Section 4. Extra endpoint omissions never restore rootability. At this type neither projection is rootable, contradicting the mask lemma. Hence A_T is not in R when T is not in ACC.

Together with Section 6 this proves (1), and the theorem follows.

## 8. Status, scope and review obligations

This is a full candidate proof of the negative answer to the original Question 2.9, with the stronger complete projective-complexity classification. It uses standard descriptive-set-theoretic analytic completeness of ill-founded trees (a reduction was recalled in Section 1), elementary entropy counting, CRT and explicit algebraic/combinatorial arguments. There is no computer search assumption: the lexicographically first mask words exist by the counting proof, with no bound on computational cost needed for continuity. The integers in the construction can be enormous, but each round consists of finitely many choices with explicit unbounded ranges.

Important independent review points:
- Verify the source question/ambient N and ideal against the original paper and the scoped literature priority.
- Reconstruct the six-term rigidity lemma, including finite fibers and the exclusion of reflected infinite subsets of N.
- Verify high-slot cancellation (especially cross-copy differences) and the request schedule for the simultaneous two-factor obstruction.
- Check marker uniqueness for an accepting branch, arbitrary delayed first ones, and the vanishing mask density used to skip early unavailable types.
- Check sparse radix coverage of all deterministic residues, prefix-uniform count (5), and the global cross-round density-zero argument (4), not merely endpoint convergence.
- Check that the entropy lemma uses only the bad residue portions of both arbitrary factors, including possible sums generated by very large elements.

No independent review or final priority clearance is claimed at this revision. The earlier finite-summand classification and quantitative separation are recorded separately in [the partial theorem manuscript](finite-opening-complexity-agent105.md). The present proof replaces the earlier open frontier with a complete candidate, pending adversarial verification.
