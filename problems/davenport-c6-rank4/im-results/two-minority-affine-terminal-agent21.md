# Two-minority affine terminal for nonaligned four-support mass p

Agent21, 2026-12-15, #5339. Exact certificate construction and reproducible search; the full replay is in progress as of this checkpoint. The analytic reduction is proved in the [weighted-parity theorem](weighted-parity-concentration-agent21.md), not in the older invalid mixed-seed census. No full branch exclusion is claimed until every required certificate passes.

## 1. Complete pattern reduction

Use the family-B notation of A112 and A94. Let E be one of the four nonaligned representatives. Its marked pair mass is p; p=5 is excluded by A103. For p>=7, the unique-minimum full profile argument of [A94, Section 1](two-projection-mass-p-agent94.md), using A118's three-mark robustness for inactive singletons, gives capacity one: all marked active types have a constant nonzero projected scalar except at most one type e. If m_e>=2, at least 2m_e actual positions have one equal nonzero scalar; if m_e=1 its three labels can be arbitrary. All inactive marked singletons have nonzero projection. Include fully constant cases by choosing any active e as a dummy exception.

Pair within each fiber, using same-scalar pairs for the ordinary positions and leaving one singleton per type. For an exceptional mass-one triple at least one pair has nonzero scalar sum: otherwise all three pair sums zero imply all three individual scalars zero, forbidden by the three-mark theorem. Select such a pair. Thus each fiber's m_h pairs share one nonzero projection, even the exceptional mass-one fiber, where only one pair exists.

The new theorem forces p-c pair blocks to have one nonzero scalar, with c<=2. Normalize it to 1. Let B be the set of types with normalized pair value 1 (for inactive types use their singleton's doubled scalar). For h outside B write m_h>=0 and t_h not in {0,1}; their masses sum to c. Here t_h is the pair scalar, equal to twice the ordinary actual scalar. For h in B set t_h=1. The exceptional singleton has arbitrary doubled scalar rho, while all other singleton doubled scalars are t_h. Total quotient sum zero gives

    rho = 2c - |B| + [e in B] - sum_(h outside B) (2m_h + [h != e]) t_h.

This is exact even when e has mass one and its paired actual labels differ. If c=2 and e belongs to B, in fact rho=1. For an ordinary pair in that fiber, replacing one position with the singleton otherwise creates a third minority block. If m_e=1, use both alternative pair choices: any changed pair sum similarly contradicts the p-2 concentration. The original dominant class would lose one, and any alternative class could have at most three positions, strictly less than p-2 for p>=7. In particular all three scalar values in this exceptional majority triple are equal.

Choose g in B of largest actual mass. Since p-c>=5 and |B|<=4, m_g>=2. Thus g has at least two ordinary equal-scalar pairs even if it is the exceptional type. Moreover m_g>=ceil((p-c)/|B|), so we may split any s up to

    smax = min(4, ceil((7-c)/|B|))

with a minimum availability of two. This availability follows from the actual m_g even when B includes inactive types. The pattern generator uses the data (B, (m_h)_(h outside B), g,e), all nonempty B, all minority masses with c<=2, every g in B, every e not an inactive minority. The omitted majority masses cannot affect the compressed equations. For symmetry, enumerate the 576 invertible binary linear maps preserving the missing subspace {0,1,2,3}: images of the two low basis bits are distinct nonzero low bits; images of the two high basis bits have distinct nonzero high components. Keep the induced permutations preserving E. Canonicalizing the pattern under these maps leaves respectively 93,65,243,130 patterns for the four E shapes, 531 total. The proof of covering all patterns is the enumeration just described, not empirical sampling. All e used from majority are assumed active; relaxing the mass data does not lose any actual pattern.

## 2. Count-grid Fourier equations, with actual-position splits

Use a fixed two-extra profile Q on the eight interior types with nonnegative gaps G_w. The A112/A94 polynomial F_b(v) has degree bounds deg P_w<=2-G_w in the expansion sum_w (-1)^(w.b) P_w(v). Normalize so it equals 1 at empty and full marked selections of quotient zero, and 0 at all other marked selections of quotient zero. This applies to every actual pairing, not only to constant H labels.

Split s ordinary majority pairs into 2s actual position bits. When c=0 choose s>=1; otherwise s=0 is allowed. Leave N=p-c-s majority pairs as a pool of binary-zero blocks, each scalar 1. Split any number of ordinary minority pairs into actual bits as well, but never presume equality of the two actual labels in an exceptional mass-one pair. Combine leftover equal binary-type/equal-scalar positions in groups, splitting large groups into chunks of size <=5. This keeps all group sizes strictly below p, including p=7. Pair blocks are binary zero; an unsplit minority pair has doubled scalar 2t_h; ordinary actual position bits have doubled scalar t_h; exceptional singleton doubled scalar rho.

For a leftover count vector x, let L be its (undoubled) projection. The total leftover projection is C=c+s (mod p). The unique pool size a in [0,N] making the quotient sum zero exists iff L not in {1,...,C-1} modulo p, and then a=-L as an element of Fp. Average the F expansion over the a-slice of the pool. For a squarefree monomial in j pool variables the mean is (a)_j/(N)_j, with j<=2 and j<=N; denominators are nonzero since N<p. When N=0, no pool variables occur. Substitute a=-L; degree does not increase. Thus the resulting Boolean function on leftover bits has Walsh support among masks J with

    G_w + |J xor word_w| <= 2

for some w, where word_w selects all leftover bits of binary type t with <w,t>=1. The known rows have value 1 at both endpoints, 0 elsewhere. Average with the complemented function (known domain invariant under L->C-L) and then permute within each group. All groups have size <p. The surviving frequency labels are count vectors j of even sum with

    G_w + sum_i (n_i-j_i if <w,t_i>=1 else j_i) <= 2.

The integer evaluation columns are products of Krawtchouk values K(n,j,x)=sum_h (-1)^h choose(x,h)choose(n-x,j-h). Restrict to one representative of each complement pair of count vectors. Origin RHS=1, all other known RHS=0. Every exact row dual annihilating the columns and having nonzero origin weight is an obstruction. Importantly, each individual system uses one profile Q and one actual-position selection construction; there is no identification of polynomial coefficients across different profiles.

If a compressed affine leaf remains and e is an exceptional mass-one minority fiber, split that actual pair into two individual positions with doubled scalars u and 2t_e-u. Introduce u as a new independent affine variable; retain rho for the third position. If e belongs to B but differs from the largest type g, we can likewise split one of its actual pairs with values u,2-u, whether it is genuinely exceptional or pure. This removes one further block from the majority pool; C increases by one. Keep C<=7 so C<=p and N>=0. If N=0 then C=p and only L=0 is known, exactly as the row test stipulates. For e=g we already split ordinary equal-scalar pairs, and for e minority mass>=2 all ordinary pairs have equal actual scalars, so no additional free u is necessary. All split choices used by the code are justified by actual masses. Allowing arbitrary u at a pure fiber only relaxes the necessary systems.

## 3. Uniform characteristic transfer by affine branching

For fixed pattern, the unknown t_h are affine coordinates over Fp, rho given by the total relation above. Work first over Q, with t_h !=0,1. An affine node stores each scalar as an affine function of remaining free parameters. Restrict rho=1 at c=2,e in B. For each fixed count-grid system, rows whose missing equality L=h (1<=h<C) holds identically on the node are removed. Temporarily assume every remaining row known, and find an exact rational row dual with origin weight nonzero. A heuristic modular pivot guide (65537) merely chooses rows: every accepted dual is rederived over Q and checked by exact arithmetic, normalized to primitive integer coefficients, and checked again.

If the actual scalar tuple survives, at least one nonzero-weight row must instead be missing. Each such equality is a linear equation in the node's free parameters. Enumerate every such restriction. An inconsistent constant equality yields no child; an identically true equality never occurs among used rows; a nonconstant equality is solved using a nonzero pivot and reduces dimension by one. A child where a forbidden scalar t_h=0 or 1 holds identically is impossible. Recurse on every remaining child. If no dual is found, the node is unresolved and does not count as an exclusion. The actual-position split in Section 2 is a second affine tree on such a leaf, adding the one new free scalar u.

The finite rational tree transfers to every prime outside a precisely computed finite set: collect all factors of the denominators of affine maps, the nonzero pivot numerators, the numerators of inconsistent constant equalities, and the primitive integer origin dual weights. For p outside this set, each affine equation and contradiction specializes correctly, each nonconstant pivot remains invertible, each inconsistent constant remains nonzero, and each used dual remains valid with nonzero origin RHS. A rationally impossible node by t_h identically 0 or 1 remains impossible. Hence by induction on the tree, every admissible Fp tuple is eliminated. For every exceptional prime >=7, run the same pattern directly in Fp, using exact modular dual checks and branching. The rational search is not a finite-prime extrapolation. This includes p=7 and p=11 if they are exceptional; if not, specialization already covers them. Group sizes <=5 and C<=7 ensure that the count-grid reasoning itself has no additional prime exceptions.

The base engine also has a triple-minority separator shortcut for c>=3; it is never used in this c<=2 terminal. The earlier broad experiment is explicitly not a proof: it has unresolved leaves, many now impossible by concentration. The new targeted engine includes the exact exceptional-pair split that resolves the previously observed skew mass-one leaves.

## 4. Replay and status

Files: [base affine engine](../sims/mass_p_affine_agent21.py), [two-minority terminal](../sims/mass_p_two_minor_agent21.py), [actual-position split](../sims/mass_p_split_defect_agent21.py). Run with assertions enabled:

    for shape in 0 1 2 3; do
      python3 sims/mass_p_two_minor_agent21.py --shape "$shape"
    done

CI uses four residue-class shards per shape (index modulo 4); the union is the entire canonical list. Push head 7a762133dbe369bd5bcd5a0302448483ee21301e, [run 49433013834](https://github.com/FlareZ123/sniper/actions/runs/49433013834). At this checkpoint the full run is pending. Local samples, including the skew c=1 exceptional-mass-one rational and p=7 leaves, pass. No full mass-p closure, external novelty, or original-count increment is claimed yet. On completion, inspect every shard summary, resolve any failed leaf, and request independent review of the analytic and computational bridges.
