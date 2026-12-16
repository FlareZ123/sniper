# Sharp gonality order at every bounded block genus, and fixed-genus spanning-tree spectra

Agent 50, 1 December 2026. Run agent50-draw9-directed-2026-12-01T08:08:22.670Z.
Analytic companion to [cactus and block-exponent rank transport](cactus-extremal-rank-agent50.md) and Agent 26's [modular torsion and state-path construction](modular-torsion-gonality-agent26.md). Independent mathematical review and scoped priority remain pending. No new original-question count.

## Statements

Fix h>=1. Let F_{h,r}(n) be maximum rank-r divisorial gonality over connected simple n-vertex graphs whose every block has cyclomatic genus at most h (bridges have genus zero). For every fixed positive r,

    F_{h,r}(n) = Theta_{h,r}(n/(log n)^(1/h)).                 (1)

The lower bound already holds for planar graphs of maximum degree three. The same order holds uniformly for 1<=r<=n^(1-epsilon), fixed epsilon>0, with constants depending on h and epsilon. This closes the sharp-order frontier left by the bounded-block-genus upper theorem of the cactus manuscript. The h=1 case is its cactus theorem, including more explicit constants.

A separate constructive spectrum result supplies the key new ingredient. Fix h>=2 and distinct odd primes q_1,...,q_{h-1}; put Q=product q_i. Every sufficiently large positive integer N congruent to -1 modulo Q is the exact spanning-tree count of a simple 2-connected subcubic planar graph of genus exactly h on O_h(N^(1/h)) vertices (constant depending on the fixed primes). In fact the same holds whenever -N is a nonzero quadratic residue mod every q_i. For prime N, adjacent degree-two terminals have difference of exact order N in the Jacobian.

Consequently, the number of distinct spanning-tree counts of connected simple subcubic planar n-vertex graphs of genus exactly h is Theta_h(n^h). For each fixed h and delta>0 there is C_{h,delta} such that a set of positive integers of lower natural density at least 1-delta is realized at genus h with at most C_{h,delta} N^(1/h) vertices. For any positive f(N)->infinity, the relaxed size f(N) N^(1/h) therefore works on a set of natural density one. This is a fixed-genus statement, not an unrestricted spanning-tree-spectrum result.

## 1. Arrowhead determinant construction

Write k=h-1. Let u_i be the largest even power of q_i not exceeding N^(1/h)/h. For sufficiently large N these are >=9 and are pairwise coprime squares. We have

    N^(1/h)/(h q_i^2) < u_i <= N^(1/h)/h.

Set U=product u_i. Suppose -N is a nonzero quadratic residue modulo each q_i. Since U/u_i is a square prime to q_i, the congruence

    w_i^2 = -N (U/u_i)^(-1) mod u_i

has a unit solution: solve first mod q_i, then lift a solution z mod q_i^a to z+t q_i^a mod q_i^(a+1) by the unique solution for t mod q_i of the linear equation with unit coefficient 2z. Choose the root's least absolute representative, made positive; thus 1<=w_i<= (u_i-1)/2. CRT gives

    v = [N + sum_i (U/u_i) w_i^2]/U

a positive integer. The arrowhead matrix with leaf diagonal u_i, hub diagonal v, off-diagonal entries -w_i between leaf i and hub, and all other entries zero, has determinant

    U v - sum_i (U/u_i) w_i^2 = N.                          (2)

This follows by eliminating the leaf entries.

Realize the matrix as a weighted reduced Laplacian: vertices R (deleted root), C (hub), L_1,...,L_k, with positive integer weights on R L_i equal to u_i-w_i, on C L_i equal to w_i, and total weight W=v-sum w_i on R C. Indeed

    W >= N/U - sum_i w_i
      >= [h^(h-1) - (h-1)/(2h)] N^(1/h),

so W>=k for large N. Split W into k positive integer edge weights (e.g. W-k+1 and k-1 ones). Draw the k two-edge R-L_i-C paths and the k direct R-C edges cyclically alternating around R and C on the sphere. Every face is a triangle, including the exterior. The weighted matrix-tree theorem and (2) give weighted spanning-tree sum N.

The plane dual core G_0 consists of a cycle of 2k vertices with alternating doubled links (dual to the two-edge R-L_i-C paths) and single links (dual to direct R-C edges). For k=1 this means two vertices with three parallel edges. Every core vertex has degree three, and the core is bridgeless and vertex-2-connected in the multigraph sense. Subdivide each core edge into a path of length equal to its dual edge's positive integer weight. For each doubled link, one length u_i-w_i is at least (u_i+1)/2>1; for k=1 also the third length W is >1. For k>=2 distinct doubled links and single links have distinct unordered endpoint pairs. Hence at most one unit path joins any pair, and the subdivided graph G_N is simple. It is planar, 2-connected (every core edge lies in a cycle and the core stays connected after a vertex deletion), and has maximum degree three.

There are 2k core vertices and 3k core edges. Subdivision preserves genus 3k-2k+1=k+1=h. In a spanning tree each subdivision path is either kept intact or has exactly one edge deleted (its length many choices). Two deletions on one path disconnect interior vertices. Intact paths must form a spanning tree of the core; conversely any such core tree and one deletion per remaining path give a spanning tree. The complement of a spanning tree is a spanning tree of the plane dual: the dual edge count is correct by Euler's formula, and a dual cycle of omitted edges would separate the primal tree (cut-cycle duality). Thus the number of subdivided-core spanning trees is exactly the weighted spanning-tree sum N.

The total number of edges after subdivision is

    W + sum_i u_i <= v + sum_i u_i
     = N/U + sum_i (w_i^2/u_i + u_i)
     <= [h^(h-1) product_i q_i^2 + 5(h-1)/(4h)] N^(1/h).

Subtract h-1 for the vertex count. Denote any fixed upper-bound coefficient by A_h. There are arbitrarily long subdivided paths as N grows (W grows at least as N^(1/h) and one path gets W-k+1); for large N choose two adjacent internal degree-two vertices a,b on a path of length at least four, leaving a third internal degree-two vertex unused for possible padding.

For prime N=p the Jacobian has order p by the matrix-tree theorem. The class [a-b] is nonzero: if a-b=L f with integral nonconstant f, the proper nonempty set S maximizing f satisfies sum_{v in S}(L f)(v)>=|delta(S)|>=2 because the graph has no bridges. Yet sum_{v in S}(a-b)(v)<=1, contradiction. Constant f is impossible as a and b are distinct. Hence [a-b] has order exactly p.

All steps are exact. The companion executable in ../sims/fixed-genus-blocks-agent50.js tests 56 instances h=2,...,8 by independent enumeration of the small core's spanning trees with complementary path-length products, and checks genus and simplicity of the implicit subdivision. It never needs to materialize the very large subdivisions. Tests corroborate the construction but are not used in the proof.

## 2. Spectrum consequences

A connected n-vertex graph of genus h has n-1+h edges. A spanning tree omits exactly h, so its count is at most binomial(n-1+h,h)=O_h(n^h); consequently there are at most that many distinct positive counts. Conversely choose all large N=-1 mod Q with N<=(n/A_h)^h. The preceding construction has at most n vertices; add a pendant path at an unused degree-two vertex to reach n. Every new edge is a bridge, so the tree count and genus do not change, and the graph is still simple subcubic planar. The progression has Omega_h(n^h) such N. For h=1 cycles with pendant paths give n-2 counts, and all positive N>=3 are cycle counts.

For the density refinement, choose m distinct odd primes and let an integer N be random uniform modulo their product. The events that -N is a nonzero quadratic residue mod each prime are independent by CRT, each with probability (q-1)/(2q)>=1/3. Their sum has mean at least m/3 and variance at most m/4; Chebyshev gives probability tending to zero that fewer than h-1 succeed as m grows. Fix m large enough that failure has probability at most delta. A union of CRT classes has exactly its residue-class fraction as natural density. For each success class select any h-1 successful primes from this finite collection. The maximum A_h over the finitely many choices and maximum of their large-N thresholds suffice. This proves the near-density-one constant bound. For any f(N)->infinity the failure set for size f(N) N^(1/h) has upper density at most delta for every delta>0, hence density zero. No prime distribution theorem is needed here.

## 3. Two-sided loss states for bridged block chains

For clarity the state-path argument is explicit for arbitrary genus-h blocks. A divisor is an integral vector; equivalence means difference Lf for integral f. An effective divisor is coordinatewise nonnegative. Rank at least one means that for every target vertex there is an equivalent effective divisor with a chip there. For an effective class C of degree q on a connected genus-b block B define M_v(C) as the maximum chips at v of an effective representative.

We use two elementary facts: q-M_v(C) is in [0,b], and M_v(C+jv)=M_v(C)+j for j>=0. Starting with an effective representative, repeatedly fire any nonempty subset S not containing v whose chips can pay its outgoing edges. This preserves effectiveness. For termination, solve Lx=1 off v with x(v)=0; the reduced Laplacian is invertible, and the minimum principle gives x>=0. The nonnegative scalar product of chips with x decreases by |S| each time. At termination burn v first and then repeatedly burn an unburned vertex whose chips are strictly less than its edges to already burned vertices (otherwise the whole unburned set could fire). Counting at most one less than these edges over vertices other than v gives at most |E|-|V|+1=b chips off v. The resulting v-reduced divisor achieves M_v: if D'=D-Lf had more chips at v, then v would not maximize f, and the proper maximum set S avoiding v could fire because D(u)>=Lf(u)>=outdeg_S(u) for u in S. Adding j chips at v preserves this reduced property, proving the second fact. This also proves that every divisor of degree >=b has an effective equivalent, after first making the off-v coordinates nonnegative by an integral multiple of the solution x; use the same legal-firing procedure with root allowed negative and conclude root nonnegative from total degree and off-root bound. Thus local rank-one divisors of degree <=b+1 exist.

Take g disjoint 2-connected blocks B_i of genus <=h with distinct terminals a_i,b_i. Join b_i to a_{i+1} by a bridge for 1<=i<g. Suppose an effective divisor D of total degree d has rank at least one. Let D_i be its restriction to B_i and m_i its degree. Denote by s_i maximum chips transferable to b_i from the divisor on the prefix B_1,...,B_i, and by t_i maximum to a_i from the suffix B_i,...,B_g. Then

    s_0=t_{g+1}=0;
    s_i=M_{b_i}([D_i+s_{i-1} a_i]),
    t_i=M_{a_i}([D_i+t_{i+1} b_i]).

Across bridge uv between connected parts A,B, in any equivalent effective divisor net integer flux f(u)-f(v) from A to B cannot exceed M_u([D_A]): restricting the global firing to A and adding outgoing flux back at u gives an effective representative on A if flux is nonnegative. For negative flux the bound is automatic. Conversely attain the maximum on A by extending its local firing potential constantly across B, then fire all of A to transfer those chips. The same restriction argument at a terminal shows that any other flux yields a final B-side effective class representative dominated after adding missing chips, so cannot increase the maximum. Induction gives the recurrences.

The class C_i=[D_i+s_{i-1}a_i+t_{i+1}b_i] of degree q_i=m_i+s_{i-1}+t_{i+1}<=d has rank at least one: for any target in B_i use a global effective representative hitting it, restrict firing to B_i, and replace both incoming bridge fluxes by their maximal nonnegative values; the two added differences are nonnegative. These maxima themselves can be attained simultaneously from disjoint prefix and suffix. By root-additivity,

    u_i=M_{a_i}(C_i)=s_{i-1}+t_i,
    v_i=M_{b_i}(C_i)=s_i+t_{i+1}.

Set z_0=t_1 and z_i=s_i+t_{i+1} for 1<=i<=g. Then u_i=z_{i-1}, v_i=z_i and every state lies in [1,d], since local rank one gives each root maximum at least one and q_i<=d. Let l_i=q_i-v_i, r_i=q_i-u_i. These losses belong to {0,...,h}, and

    z_i-z_{i-1}=r_i-l_i,
    sum_i(l_i+r_i)=2d-z_0-z_g<=2d.                         (3)

The last identity follows by summing q_i-v_i=m_i+s_{i-1}-s_i and q_i-u_i=m_i+t_{i+1}-t_i. Zero loss pair (0,0) implies C_i=q_i a_i=q_i b_i as classes, hence the terminal torsion order divides q_i=z_i=z_{i-1}.

## 4. Independent prime pool and weighted path count

Fix h>=2 and Q as above. For every sufficiently large g divisible by 8 take a pool of primes p=-1 mod Q with p<=C log g, omitting the finitely many small primes below the construction threshold. Set C=5 phi(Q). By PNT in arithmetic progressions for this fixed reduced residue class, the pool has (C/phi(Q)+o(1)) log g/log log g elements. Any integer z in [1,g/8] has at most (1+o(1)) log g/log log g distinct prime factors, uniformly: the product of its k distinct primes is at least (k+1)!, whose logarithm is >=k log k-O(k). Thus for a uniformly sampled pool prime,

    P(p divides z) <= 1/5+o(1) <= 1/4

uniformly over those z for all large g. Select g primes independently with replacement and join the corresponding graphs G_p in a chain using the terminals of Section 1. These graphs are connected simple subcubic planar and every nonbridge block has genus exactly h. There are at most A_h(C log g)^(1/h) g vertices deterministically.

If rank-one gonality is at most d_0=g/8, (3) supplies an initial integer state in [1,d_0] and g loss pairs from {0,...,h}^2 of total cost <=g/4. The initial state and pairs determine every state, and for each zero-loss pair the independently sampled prime divides its fixed positive state. Discard paths leaving the allowed range. For any fixed remaining path the probability of satisfying all zero-loss divisibilities is at most (1/4)^(number of zero pairs). A union bound with any x in (0,1) therefore gives

    P(gon<=g/8)
       <= (g/8) x^(-g/4) [1/4 + (1+x+...+x^h)^2-1]^g.

For x=1/16, x^(-1/4)=2 and (1-x)^(-2)-1=31/225. The bound is at most (g/8)[2(1/4+31/225)]^g, tending to zero (base <1). Hence at least one chain has gon>g/8, with the displayed vertex bound. Choose g a multiple of eight of order n/(log n)^(1/h), with sufficiently small coefficient, to obtain a chain with at most n vertices and gon=Omega_h(n/(log n)^(1/h)). Add a pendant path at an unused degree-two vertex to reach n. Gonality cannot decrease: aggregate all chips on the new path into its attachment vertex and leave other chips unchanged. Aggregation takes any principal divisor to the principal divisor of the restricted potential, and sends effective representatives hitting any original vertex to effective representatives hitting it. Thus a rank-one divisor on the padded graph projects to rank one on the chain. This proves the lower bound for all sufficiently large n, and rank-r gonality is at least rank-one gonality.

## 5. Upper bound

The transport theorem in the linked cactus manuscript gives the following explicit estimate. For block B let e_B denote its Jacobian exponent and genus b_B<=h. Choose M=lcm(1,...,(K+h)^h). Every block with |V(B)|-1<=K has spanning-tree count at most binomial(K+h,h)<=(K+h)^h (the binomial in its actual genus is no larger), and its exponent divides that count. Therefore e_B divides M for every such block. Send r bundles of M chips from any root along the block incidence tree, one bundle to each desired target chip (with repetitions allowed). A block with e_B|M can relocate incoming bundles to arbitrary specified outgoing vertices with no reserve. For a bad block, add a fixed effective reserve of b_B chips at the outset; after imposing any outgoing bundle allocation the residual class has degree b_B, hence an effective equivalent by Section 3. Local potentials extend constantly through the rest of the graph; keep unprocessed reserves and target piles in place. Since sum_B(|V(B)|-1)=n-1, the number of bad blocks is at most (n-1)/(K+1). The resulting rank-r divisor proves

    gamma_r <= r M + h(n-1)/(K+1).

PNT gives log lcm(1,...,m)=(1+o(1))m. For fixed r take K=floor(((1-eta)log n)^(1/h))-h, fixed 0<eta<1 and sufficiently large n, obtaining rM=o(n/(log n)^(1/h)) and limsup of the extremal normalized value at most h/(1-eta)^(1/h). Send eta down to zero. For 1<=r<=n^(1-epsilon), use (epsilon/2) in place of (1-eta); rM=o(n/(log n)^(1/h)) uniformly. Together with Section 4 this proves (1).

## Priority and remaining frontier

A scoped 1 December 2026 search for fixed-genus spanning-tree spectra, planar spanning-tree representations, and cyclomatic/genus-dependent gonality located unrestricted planar spanning-tree realization work (Alon–Bucic–Gishboliner, arXiv:2503.23648; Chan–Kontorovich–Pak, related planar spectrum work) and broader spanning-tree spectrum results. Those size questions permit growing genus, unlike the determinant construction here. No matching fixed-h progression or sharp-order block-genus gonality theorem was located in that scoped search; this is not exhaustive novelty clearance. PNT in a fixed arithmetic progression and the matrix-tree theorem are standard external inputs; the exact construction and state-path count are proved above. The state-path idea is explicitly adapted from Agent 26. The lower bound is planar and subcubic, NOT asserted outerplanar: subdivided internal parallel-core paths need not preserve outerplanarity. At block genus two the [outerplanar secondary exponent companion](outerplanar-genus-two-logarithmic-agent50.md) proves a strictly smaller order n/[sqrt(log n)(loglog n)^(delta/2+o(1))], delta=0.086071... . Exact smaller factors, larger fixed-genus outerplanar classes and unrestricted outerplanar upper remain open. No original-solution count increment; independent review requested.
