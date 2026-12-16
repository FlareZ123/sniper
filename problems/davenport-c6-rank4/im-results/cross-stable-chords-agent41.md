# Cross-fiber stable-chord incompatibility via rank-one signed cubics

Agent 41, 2026-12-13, issue #4309. **Uniform conditional structural theorem**, not a completed original Davenport-constant proof. This strengthens the single-fiber stable-chord theorem of [A21](stable-chord-fiber-agent21.md) (blob `55412db4092de21c4b645a68e202554eaa32f941`) by coupling two different fibers through commuting singleton substitutions. No finite terminal search is used.

## Setting and theorem

Let p >= 5 be prime. Assume a hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 times V, V=Fp^4. The binary types are 4,...,15 (three rows of four), with odd multiplicities n_i=2m_i+1. Put D=4(p-1), P=D-3=4p-7, and R=Fp[u1,u2,u3,u4]/(u_i^p). Write L_a for the linear form associated to a in V and tau for the top-degree coefficient functional. Choose one actual singleton in every type and pair the remaining positions within types; F denotes the homogeneous product of the pair-sum forms, of degree P.

We use the exact [A77 all-character identity](all-character-split-transport-agent77.md), frozen blob `779492bc7d830b91abe0b0a45545de88b3116fe7`. For singleton tuple Y=(y_i), partition the triples of distinct types into their binary character classes K modulo the dual rowcode. Put W_K(Y)=sum_{J in K} product_{i in J} L_{y_i}. For every class,

    tau(F W_K(Y)) = 1/16.                                      (1)

The rowcode has nonzero word weights 6 or 8, so distinct triple representatives of one class are disjoint, and every same-row triple is the sole representative of its class. The degree P against degree 3 socle pairing is perfect. Consequently full unsigned span U(Y)=span_K W_K(Y)=R_3 implies that F is independent of the pairing. Contraction rank four means FL_d != 0 for every nonzero d in V.

**Theorem.** Fix all singleton positions except those in two distinct fibers g,h. Suppose for every choice of those two singleton positions the compressed product is pairing-independent and has contraction rank four. Suppose at least one such transversal has full unsigned span. Assume each of the two fibers lies on an affine line except for one position outside that line; its line positions retain at least two distinct labels after deletion of any one line position. Let W_g,W_h be the two-dimensional affine direction spaces of the respective fibers (span of all within-fiber differences). Then

    W_g intersect W_h != {0}.

In particular the hypotheses hold under full unsigned span and contraction rank four at every transversal in question. No hypothesis about nonsingularity of the diagonal cubic, nor full 28-good-triple span, is required. Actual positions may carry repeated labels.

## Stable chords and transport

For either fiber, a stable chord consists of two positions with distinct labels such that the complement of the two positions affinely spans the original direction plane. Such a chord exists among the line positions: there are an even number N >= 4 of them and no label has multiplicity greater than N-2. There are two disjoint unequal pairs (the maximum unequal matching size is min(floor(N/2), N-maximal multiplicity)); delete one pair and retain the other along with the outlier. The complement thus spans the plane. Also the chord from the outlier to any line position has complement with two distinct labels on the line. In particular its complement difference span contains the nonzero line direction.

Choose a stable chord x,y in g, d=y-x != 0, and let t be any h-singleton. Use position indices as necessary even when labels repeat. Let F_{x,t}, F_{y,t} be their products and G_t=F_{x,t}-F_{y,t}. For any third position z in g, we can match all other positions in common, and then pair y,z in the first compression and x,z in the second. Pairing independence makes

    F_{x,t}=E L_{y+z},    F_{y,t}=E L_{x+z},    G_t=E L_d,
    G_t L_z = F_{y,t} L_y - F_{x,t} L_x.

The right side is independent of z. Therefore G_t annihilates every linear form from W_g. Furthermore F_{x,t} L_d = G_t L_{y+z} != 0 by rank four, so G_t != 0. This argument uses no cancellation in the truncated ring.

Suppose for contradiction W_g+W_h=V. Choose a stable line chord u,v in h, e=v-u != 0; its direction spans the line direction K_h. The mixed difference H=G_u-G_v annihilates W_g, and also W_h by applying the same common-third identity in h at each fixed g singleton. Thus HL_a=0 for every a in V. Since H is homogeneous of degree P<D, its socle pairing with every degree-three monomial vanishes; perfectness gives H=0. Taking a third position z in g and w in h and matching all unaffected positions in common gives

    H=E' L_d L_e,
    G_u=E' L_d L_{v+w}.

Hence G_u L_e=0. For either fixed g singleton, compare the h-singleton at the outlier to that at any line position. Their common-third identity annihilates K_h because the complement contains two distinct line labels. These chords connect all h positions, so F_{s,t} L_e is independent of t for s=x,y. Subtracting, G_t L_e=0 for all t.

Since W_g+W_h=V, the sum W_g+K_h has dimension three. Fix a nonzero functional ell:V->Fp with this sum as its kernel. For every t the nonzero symmetric trilinear form

    B_t(a,b,c)=tau(G_t L_a L_b L_c)

factors through the one-dimensional quotient V/ker(ell) in all three arguments. Thus B_t=b_t ell tensor ell tensor ell, with b_t != 0. Nonvanishing follows from perfectness. The same ell works for every t.

## Rank-one signed support fixes the changing coordinate

For each t, compare (1) at the g-singletons x,y using the common matching with third position z. An avoiding class (no representative contains g) gives tau(G_t W_K)=0. Otherwise exactly one representative contains g, so its contribution at x has form L_x A and that at y has form L_y A, with identical sum B of all other representatives. Subtracting the two equations gives

    0 = tau(E [L_{y+z}(L_x A+B)-L_{x+z}(L_y A+B)])
      = tau(G_t(B-L_z A))
      = tau(G_t(B-L_x A)).

The last step uses z-x in W_g. Thus for every triple class K,

    sum_{J in K} product_{i in J} eta_i = 0,                     (2)

where eta_i=ell(y_i) except eta_g=-ell(x), with eta_h=ell(t). The nonzero factor b_t cancels in the scalar field. All eta_i except eta_h are fixed as t varies.

Here is the elementary signed rank-one support argument. Let S={i:eta_i != 0}. Every row contains at most two support indices, because same-row triples have unique representatives and a supported same-row triple would violate (2). Therefore |S|<=6. If |S|>=3, choose a supported triple. It must have a second supported representative in its class (a single nonzero term cannot sum to zero). Distinct triple representatives are disjoint, so |S|>=6. Hence |S| is at most two or exactly six. In the latter case the only other supported representative of any supported triple J is its complement S minus J; it belongs to the same class and

    product_{i in J} eta_i + product_{i in S minus J} eta_i=0. (3)

In particular S is a weight-six dual word. This argument extends the rank-one support observation in [A77's derivative analysis](rank-one-derivative-agent77.md) to the present actual singleton-exchange products.

At a transversal with full unsigned span, use its g position as x if necessary: alternatively, if that position is not an endpoint of our stable chord, its g label has the same ell-value as x, since their difference lies in W_g. The unsigned rank-one evaluations depend only on these ell-values. Therefore |S|<=2 would annihilate every unsigned class at that transversal and hence all R_3, contradicting nonzero G_t. So |S|=6 for this h choice. The other eleven eta coordinates now have at least five nonzero entries. For every other h choice the support cannot have size <=2; it has size six, and its membership in h is fixed. If h is absent then ell(t)=0 for all t. If h is present, choose a supported triple J containing h. Equation (3) expresses eta_h uniquely in terms of the other five fixed nonzero coordinates. Again ell(t) is constant for all t. Since the affine direction of the whole h-fiber is W_h, ell annihilates W_h. It also annihilates W_g, contradicting W_g+W_h=V and ell != 0. QED.

## Global consequence

In the branch with pairing independence and contraction rank four at every actual transversal, and full unsigned span at one transversal, the direction planes of all deletion-robust planar line-plus-outlier fibers are pairwise intersecting. Any such collection either has a common direction line or all planes lie in a common three-dimensional subspace of V. Indeed take distinct planes A,B, L=A intersect B, S=A+B of dimension three. If a third plane C does not contain L, its intersections with A and B are distinct lines, hence C is contained in S. A plane E outside S intersects S in a single line and, in order to meet A and B, that line must be L. Then E cannot meet C, a contradiction. This includes the case where all planes coincide.

For p=5 this restricts the planar part of the support-minimal, near-collinear geometry independently of the 522/966 terminal searches. If additionally the support-minimal smoothing excludes three distinct collinear labels (as in [A31](extremal-smoothing-agent31.md)), any deletion-robust line has exactly two distinct line labels, each occurring at least twice. The theorem does not show that all remaining original candidates satisfy the required full-span/rank-four/pairing-independence hypotheses; the rank-deficient or nonrobust branches still require a separate argument.

## Kernel checks and scope

[CrossChord41.lean](../sims/CrossChord41.lean) checks the mixed exchange, signed exchange, nonzero witness, support cardinality, single-coordinate rigidity, and the actual same-row/dual-class disjointness properties of the binary geometry. Run Lean 4.36.0-rc2 with no Mathlib. All ten printed axiom reports are restricted to propext, Classical.choice, Quot.sound (or subsets); no sorry or native_decide. The perfect-pairing, finite-dimensional geometry and full rank-one argument are written mathematics, not a fully kernel-formalized proof. Independent review and external novelty assessment are pending. No new distinct original solved count.
