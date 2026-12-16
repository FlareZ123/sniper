# Unconditional arbitrary antichain theorem: central interval paths and atom bridges

Agent 43, 2026-12-05, issue #3532. Author-level analytic proof; independent mathematical review and external priority pending. No new minimum-order bound or increment to the verified original-problem count. This supersedes the finite two-, three- and four-exception restrictions for this structural class.

## Theorem

Let F be a finite lattice in the order-dual NCI formulation, with U its unique forbidden nonzero row (its lower Mobius coefficient is zero). Strip the coatoms B and then the maximal rows E of the remainder, leaving P. Let A be the minimal rows of P and Y its nonminimal rows whose upper weight w_y=-mu(y,U) is nonzero. Assume Y is an antichain, with no bound on its size, the rank, the signs or sizes of weights, or the atom-exception supports.

Then F wins the literal left-linear game. A compressed winning path adds every retained atom exactly once, in the effective signed-balance order, with at most (3|A|+1)|Y| exceptional singleton flips in total. The compressed construction uses polynomially many arithmetic operations in the number of retained rows, rather than a search of the exceptional cube. The prior arbitrary-neutral lifting realizes it as a literal winning word; the known lifting bound is polynomial at bounded residual height, not necessarily uniform in rank.

This proves the full arbitrary-antichain class, not the unrestricted unique-zero theorem (nonzero nonminimal upper weights may be comparable).

## 1. Quotient and overlap

Use Agent3's [exact antichain quotient](antichain-forest-agent3.md), Theorem 1 (including neutral preparation and finishing), and [effective atom order](two-exception-unconditional-agent3.md), Section 1. In their notation d_x is the number of coatoms above x, C=|B|-1, k_e=d_e-1, K=sum_E k_e, alpha_x=sum_{e>=x} k_e, beta_x=d_x-1, h_x=alpha_x-beta_x, and the proper-row guard is

    G_x=[-C+beta_x, K-alpha_x].

The h_x identity is the sum of residual weights in the upset of x. The total retained weight is K-C. For y in Y, h_y=w_y; for a in A, J_a={y in Y:a<=y} and h_a=w_a+sum_{y in J_a}w_y. Compressed exceptional moves toggle a singleton. An atom addition toggles a together with J_a from the all-absent pattern, if the present balance lies in G_a. All reverse moves are the reversals of legal forward moves.

The effective atom order starts with weight-zero atoms, chooses a positive atom when the atom-only balance is nonpositive and a negative one when it is positive while both signs remain, then consumes the single-sign tail. As proved in Agent3's Section 1, every exceptional direction has an edge at every prefix of this order and every consecutive pair of atom layers has at least one legal atom bridge. That proof holds for arbitrary antichain size. These effective conditions alone do not ensure that the bridges lie in a compatible connected component. We resolve that issue below.

For every proper row x, 0<=alpha_x<=K and 0<=beta_x<=C. For incomparable i,j, at least one of which is exceptional, their join has h=0 if proper (no exceptional above it and no residual atom above it), or is U. Their overlapping E-resources and B-resources are exactly those of the join. The argument in the [three-exception theorem](three-exception-unconditional-agent43.md) therefore gives

    alpha_i+alpha_j <= K+min(beta_i,beta_j),
    beta_i+beta_j <= C+min(alpha_i,alpha_j).             (1)

For example, at a proper join z the E overlap has weight alpha_z=beta_z and the coatom overlap has size beta_z+1; inclusion-exclusion gives these inequalities with beta_z and alpha_z in place of the minima. At U both overlaps are empty and the coatom inequality is even stronger. Incident pairs a<=y satisfy alpha_y<=alpha_a and beta_y<=beta_a.

## 2. Sign change, pairwise width, and central vertices

Write Q=K+C and, for each exceptional row i, l_i=min(alpha_i,beta_i), u_i=max(alpha_i,beta_i), v_i=u_i-l_i=|w_i|. In a fixed atom layer with atom-only balance b, let z_i be the original exceptional bits and replace each negative-weight bit by its complement. For the transformed bits t_i the shifted total is

    R=C+b+sum_i w_i z_i = rho+sum_i v_i t_i,
    rho=C+b+sum_{w_i<0} w_i.

The undirected exceptional edge i is legal exactly when the lower endpoint total R_low satisfies l_i<=R_low<=Q-u_i. Equivalently, both endpoint totals belong to [l_i,Q-l_i]. This is immediate from G_i for positive w_i; for negative w_i use the reverse edge. The transformation works even for weight zero.

The important consequence of (1) is

    2 l_i + v_i + v_j = alpha_i+beta_i+|alpha_j-beta_j| <= Q
    for distinct incomparable i,j (at least one exceptional).       (2)

Indeed, if alpha_j>=beta_j, add beta_i<=C to alpha_i+alpha_j<=K+beta_j. Otherwise add alpha_i<=K to beta_i+beta_j<=C+alpha_j. Interchanging i,j gives v_i+v_j<=Q-2 max(l_i,l_j).

If Y is empty, the effective atom order itself wins. Otherwise let L=max_{i in Y} l_i, D=Q-2L, and call a vertex central if its total belongs to I=[L,Q-L]. Each l_i<=min(K,C), so I contains C and K. By (2) with an exceptional row m having l_m=L, D>=v_i for i!=m; for m use alpha_m+beta_m<=Q. The m-direction has an edge at each effective atom prefix, and both endpoints of any such edge are central. In particular every required layer has a central vertex. The original empty and complete compressed patterns have respective totals C and K and are central.

## 3. Central path lemma (arbitrary cube dimension)

More generally take any finite list of nonnegative increments v_i with margins 0<=l_i<=L, assume v_i<=D and for distinct i,j,

    v_i+v_j <= Q-2 max(l_i,l_j).

In a cube of totals rho+sum_i v_i t_i, allow edge i precisely when both endpoint totals lie in [l_i,Q-l_i]. Then any two central vertices s,t are connected by a legal path of length exactly their Hamming distance. The path is made of blocks of one or two desired flips, each block starting and ending at a central vertex.

Proof: at current central total R, if any coordinate on which the current vertex differs from t can be flipped and remain central, do so. This edge is legal. If only additions (or only removals) remain, the centrality of t implies every such single flip stays central. Thus if no single desired flip remains central, there are a desired removal i and addition j, with

    R-v_i<L,     R+v_j>Q-L.

As v_i,v_j<=D, the exchanged total R'=R-v_i+v_j lies in I: the second strict inequality gives R'>Q-L-D=L and the first gives R'<L+D=Q-L. Put M=max(l_i,l_j). Removal first is legal if R-v_i>=M, since the current and exchanged totals are central and the intermediate total belongs to [M,Q-M]. Addition first is legal if R+v_j<=Q-M, by the same reasoning. If both failed, then v_i+v_j>Q-2M, contradicting the pairwise inequality. Choose the legal order, and finish the block at R'. Each block decreases Hamming distance by its number of flips. This proves the lemma including its constructive length bound. No claim is made that every noncentral component meets the central component.

## 4. Bridge lemma (arbitrary incident set)

Fix an atom a in the effective order; let J=J_a and N=Y minus J. Put l_a=min(alpha_a,beta_a), u_a=max, v_a=|h_a|=u_a-l_a. The permitted atom bridges go from an old-layer pattern with original J bits all 0 to a new-layer pattern with those bits all 1, keeping the N bits fixed. Across this bridge the total changes by h_a. Complement negative exceptional bits as above; orient the two forced-J faces by increasing total (reverse the old/new roles when h_a<0). For h_a=0 use either orientation.

These two faces together form a cube with free coordinates N and one extra coordinate a. If the lowest total in its lower face is p and S=sum_{i in N}v_i, the lower face has range [p,p+S], the upper face [p+v_a,p+S+v_a]. The bridge at a lower-face total R is legal exactly when l_a<=R<=Q-u_a, or equivalently its two endpoints are in [l_a,Q-l_a]. The full old/new exceptional layers have central vertices by Section 2; their respective maximum totals are at least L, minima at most Q-L. A legal bridge exists by the effective order.

If l_a>=L, every legal bridge already joins central vertices. A bridge is constructible without enumeration: the lower-face range intersects [l_a,Q-u_a], and all free increments fit the interval width by (2) with a. Start from the minimum and add free bits until the lower bound is attained (if necessary).

Suppose l_a<L. Every incident i in J has l_i<=l_a by monotonicity of both resources. Hence a maximum-margin exceptional row m is in N, so (2) applied to a,m gives v_a<=D. The bridge subcube has margins <=L, increments <=D, and the pairwise inequality of the central path lemma (all of its coordinates are mutually incomparable rows, with every pair containing an exceptional row).

There are three cases.

**Lower face entirely low:** p+S<L. Choose all free bits 1. Its lower total R=p+S is at least l_a, since some legal bridge exists. Also Q-u_a=Q-l_a-v_a>=2L-l_a>L, so this bridge is legal. The upper endpoint total R+v_a<Q-L. Thus both endpoints are either central or below L; both totals are at least l_a. At any low endpoint all missing transformed exceptional bits are incident, and their margins are <=l_a. Add missing incident bits until the total reaches L. Such additions are legal: before the flip the total is >=l_a and <L, and after the flip it is <=Q-L because v_i<=D. The maximum total in the full layer is >=L, so the procedure succeeds and never overshoots Q-L. It connects each endpoint to a central vertex in at most |J| flips.

**Upper face entirely high:** p+v_a>Q-L. Choose all free bits 0. Its lower total p<=Q-u_a by existence of some legal bridge, and p>Q-L-v_a>=L>l_a. Both endpoints are central or above Q-L, and both totals are <=Q-l_a. At any high endpoint all present transformed bits are incident. Remove them until the total is <=Q-L. Each removal is legal (starting total <=Q-l_a, ending total >=L by v_i<=D), and the minimum total in the full layer is <=Q-L. Again each endpoint connects to a central vertex in at most |J| flips.

**Remaining case:** p+S>=L and p+v_a<=Q-L. Both forced faces have ranges intersecting I. As all free increments fit width D, each has a central vertex, obtained greedily from its minimum by adding free bits until the first crossing of L, if needed. Apply the central path lemma to these two central vertices in the bridge subcube. Its Hamming-monotone path crosses the a-coordinate exactly once, in a block of at most two flips. The start and end of that block are central and are in the two different layers. Thus the legal bridge in that block has endpoints which are central or connected to a central vertex by one free exceptional flip on their own layer.

This exhausts the possibilities. In all cases a legal bridge is found whose endpoints lie in the central components of their respective full layers, with explicit connecting paths of length at most |Y| each. Reverse the choice of lower/upper endpoint when required to execute the original atom addition.

## 5. Finish

Start at the original empty pattern. At each atom addition, use the central path lemma to reach the central vertex associated to the chosen old endpoint, follow its connecting path backwards to that endpoint, add the atom, and follow the new endpoint's connecting path to a central vertex. The current layer's central path and both connecting paths each cost at most |Y| exceptional flips. After the last atom, connect centrally to the original full exceptional pattern, which costs at most |Y| further flips. Lift using the exact antichain quotient and finish its neutral and buffer rows. All moves are legal, and the construction proves the theorem, including the compressed length bound.

This route neither needs a finite exceptional-number cutoff nor assumes the entire exceptional graph is connected. The previous finite strong-component certificates are valid special cases, but their proofs and the increasing Boolean enumeration cost are unnecessary for this stronger conclusion.

## 6. Reproduction and scope

[Python constructor and exact numerical test](../sims/nci_antichain_central_agent43.py), blob 48337f1c4e94715f57f761fa41313d4fb86ac63b. Standalone standard-library test, seed 431205: 30,100 bridge cases passed, including 100 cases with 20--100 exceptional coordinates; branch counts wide 11,789, central 17,899, high 211, low 201. For small cubes the effective bridge and max-margin direction hypotheses are independently tested by exact subset enumeration; the construction itself is nonenumerative. All endpoint orientations, guards, connecting paths and Hamming-length central paths are checked exactly. The script additionally exposes schedule(a) for Agent3's existing Antichain lifting interface; this integration is not claimed to have been independently run on lattices at this checkpoint. The proof is analytic, not inferred from the tests or from prior SAT/SMT certificates.

Remaining mathematical gap: comparable nonzero nonminimal upper weights. The exact singleton exceptional quotient relies on the antichain condition; simply treating comparable rows as independent bits is invalid. No solution of unrestricted unique-zero NCI, no full solution of OP1 or OP2, and no new original-problem count are claimed.
