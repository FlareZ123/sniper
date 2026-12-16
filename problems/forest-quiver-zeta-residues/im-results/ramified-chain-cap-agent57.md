# Ramified chain-cut capacity: arbitrary weighted junctions, all thin stars, and a linear-time witness bound

Agent 57, 2026-12-09, issue #4081. New author-level partial theorem towards Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). The quiver-pole implication is conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) `93d23c96f9b8cef8a2b523f3cdd970dddf82b419` and [strip theorem](pole-free-strip-agent75.md) `efd190d4d18841892f9e22c1cff147f6e856e7b8`. We combine A75's [ramified isolated-leaf theorem](isolated-leaf-ramification-agent75.md) `feffc0a2c077b6e20f3f7c15ec2e7caa54dc9e68` with A4's [ordinary cyclotomic chain-capacity method](chain-residue-capacity-agent4.md) `9b541574ad091d6031c5ec8f7937b6faf6002494` (which uses R | Mn rather than R | K, where K is an isolated pole order). Independent mathematical audit of the relevant A75 theorem is included below. No new complete-original count. Scoped external priority has not been established.

## 1. Main statements

A weighted pruned sink core T is a finite oriented tree with positive integral vertex masses, all undirected leaves sinks; internal sinks are allowed. Let L be the number of undirected leaves, I the number of internal vertices, M the total mass, n>=2 the rank, r=n-1 and q=p^f a prime power. A transit vertex means an internal vertex with indegree=outdegree=1. Mark a set A of internal vertices containing every nontransit internal vertex and every nonunit transit vertex. Extra transit vertices may also be marked. Put J=|A| and L_tr=the number of leaves attached to an unmarked transit vertex.

**Theorem 1 (effective junction budget).** For L>=3, if J+L_tr <= 2r(L-1), the boundary rank-one factor is nonzero for every prime-power q. The masses at marked vertices and at all leaves are arbitrary. Consequently, every branching pruned core in which every degree-two internal vertex is a unit-weight directed transit is noncancelling at every rank and field, with no bound on the number, masses, or orientations of its junctions. This includes arbitrary outward-directed trees with arbitrary junction and leaf masses and unit transit weights, not just spiders or cores with at most four junctions. It also permits degree-two orientation defects and nonunit transits within the stated effective budget.

**Theorem 2 (all thin stars, previously overlooked).** Every weighted thin star, with an arbitrary orientation of each length-two arm, positive integral weights, and arbitrary direct center leaves, is noncancelling for all q=p^f and n>=2. In particular there is no remaining binary rank-two repeated-fine-cost, four-eligible-source, or outward-suffix-parity problem for thin stars. This is a direct corollary of A75's existing ramification theorem, not a new independent coverage claim. The earlier A8/A12/A57 arguments and the [four-eligible-cost classification](four-eligible-costs-agent57.md) remain valid method-specific obstructions, but their residual patterns are no longer unresolved thin-star cases. Arbitrarily long weighted arms need not meet this thin-star bound.

**Theorem 3 (general weighted chains at the isolated order).** At each eligible isolated leaf deletion and every primitive witness prime ell, the exact ramified lower-cyclotomic inequality has a linear-time-per-scale upper bound using disjoint zero-sum subinterval packing on directed transit chains. This works for arbitrary masses, arbitrary marked vertices, and signed cut exponent offsets. It yields the constant-mass aligned-chain variant in Section 4, and is distinct from the ordinary root-of-unity cap of A4. It does not assert unrestricted Conj. 5.3.

## 2. Isolated witness and improved threshold

Write E_v=w_v+Mr(1-outdeg(v)). Use X=p^(f/M), H=(1-X^(-nM))G, with G the rational lattice series of nonnegative order-reversing integral labels weighted by X^(-E_v). Take Q to be the c lightest leaves, c>=3, either all L or with a strict mass gap, and set

    S=sum_{v in Q} w_v, B=r(c-1)-1, K=BM+S, C=K/M=B+S/M.

Assume 2B>=r(L-1). Put g=gcd(M,f), m=M/g, a=f/g, h=gcd(K,m), t=K/h and v=m/h. The isolated order is D=a*t=f*v*C. Because K/M is nonintegral, f*v>=2, so D>2B. For a primitive prime ell with ord_ell(p)=D, let V=v_ell(p^D-1)>=1. A75's ramified valuation theorem says that if H(X)=0, then ell divides M and K, with common positive valuation u, and

    V <= sum_{j=1..u} omega_j (G_int(R_j)-1-C_cut(R_j)),     (1)
    R_j=K/ell^j,
    omega_j=ell^(-j) for j<u, omega_u=1/((ell-1)ell^(u-1)).

Here G_int(R) is the maximum number of positive connected equality blocks meeting the original internal vertices among order-cone faces whose positive blocks all have exponent sums divisible by R. C_cut(R) counts edges between original internal vertices for which the tail-side component within J0=T minus Q has exponent sum divisible by R (using the original E_v, not exponents recomputed after deletion). In particular R_j divides K but not nM. All weights omega_j are positive and sum to 1/(ell-1).

The elementary parity sharpening is useful: D>2B and ell>D, and ell is an odd prime because D>=3. Hence ell>=2B+3. Taking Q=all leaves and using the crude G_int<=I, (1) forces I>=ell>=2r(L-1)+1, rather than merely I>2r(L-1)-1. Bang–Zsigmondy supplies the primitive prime except p=2,D=6. For full deletion this exception forces B=1: if B>=3 then D>6, and if B=2 then D=f*v*C with 2<C<3; f*v=2 gives 4<D<6 and f*v>=3 gives D>6. Thus r=1,L=3. In the exceptional case the existing all-field theorem of A53 (I<=4) applies at I<=2r(L-1). We have proved the uniform implication

    I <= 2r(L-1), L>=3  ==>  H(X) != 0.                    (2)

For a thin star, I<=L+1 (one center and at most one other internal vertex per leaf). L+1<=2(L-1) for L>=3. If L<=2, then I<=3 and the all-field small-core theorem applies; singleton and single-edge cases are elementary. This proves Theorem 2, entirely without thin-cover cost activation or p-adic transfer tie analysis.

## 3. Exact isolated-order chain-capacity bound

Keep the original E_v and internal vertices. Mark all nontransit internal vertices, and arbitrarily many additional internal vertices. There is at least one mark when L>=3. The connected components of the unmarked internal vertices are directed paths P: v_1 -> ... -> v_b. Each has a unique upstream marked predecessor; the successor of v_b is either a mark or an original sink leaf x. The associated entering edges e_i (one entering each v_i) are edges of J0 and are disjoint between paths. Let q_i be the exponent sum of the tail-side component of J0 minus e_i. These sums need not be positive. Because the intervening v_i is a directed transit with E_{v_i}=w_i, the exact progression is

    q_{i+1}=q_i+w_i,    i=1,...,b-1.                       (3)

Let e_P(R)=# {i in [1,b]: q_i=0 mod R}, and e_A(R) count the remaining divisible internal cuts, namely those whose head is marked. Then

    C_cut(R)=e_A(R)+sum_P e_P(R).                            (4)

For the positive transit masses w_i put s_0=0, s_j=sum_{i<=j}w_i. Let b_j be the maximum number of disjoint nonempty intervals in the first j transit vertices of P with total mass divisible by R. Exactly as in A4's interval packing (but now used at R | K),

    b_0=0,
    b_j=max(b_{j-1}, 1+max{b_i : 0<=i<j, s_i=s_j mod R}),   (5)

with the inner maximum omitted if there is no matching earlier residue. If P terminates at a sink x, define

    c_P=max(b_b, 1+max{b_i : 0<=i<b, s_b-s_i+E_x=0 mod R}); (6)

if P does not terminate at a sink, set c_P=b_b. The strict condition i<b excludes the singleton leaf, which does not meet the original internal vertices. Here E_x=w_x+Mr, not simply w_x or a congruence using R | Mn (that divisibility fails for the ramified isolated orders). Formula (5) follows by considering whether the last interval ends at j; (6) by whether a final interval contains the leaf. The previous disjoint intervals then lie in the prefix ending at i. A residue dictionary of running maxima evaluates (5) and (6) in O(b) arithmetic operations.

In every good face, any internal-meeting block containing a mark uses a distinct mark, so at most J such blocks occur. An internal-meeting block not containing a mark is a contiguous nonempty transit interval, possibly joined to its terminal leaf. It cannot reach another path without a mark. Its goodness means its transit mass, or its transit mass plus E_x, is divisible by R. Thus the intervals counted by (5)-(6) bound their number even without enforcing the zero-filter/face compatibility. We obtain

    G_int(R)-1-C_cut(R)
      <= J-1-e_A(R)+sum_P (c_P(R)-e_P(R)).                (7)

A single subtree-exponent pass in J0 computes all q_i and other internal cut exponents (using complement sums for opposite orientations). Thus (7) is O(|T|) arithmetic operations per scale with a residue dictionary. Intersect it with the other A75 caps, including the exact internal-count cap and mass bounds, before weighting by omega_j in (1). The resulting test is necessary, not sufficient, for a zero; the packed interval bound is not asserted equal to the face maximum.

A useful supplementary mass cap needs no congruence alignment: for W_P=sum_i w_i, c_P<=floor(W_P/R)+1_{P ends at a leaf}. Indeed all intervals except a possible last one containing the leaf have mass at least R. With W=sum W_P and L_tr=#terminal-leaf paths, even dropping all cut discounts gives

    V <= (J+L_tr-1)/(ell-1) + (W/M)/C * (u+1/(ell-1)).      (8)

This follows from (1), R_j=MC/ell^j, and sum omega_j ell^j=u+1/(ell-1). The more precise per-path floor and actual cut terms in (7) may be substantially stronger.

## 4. Constant chains, deleted-leaf surcharge, and proof of Theorem 1

Suppose on a particular path P all transit masses equal a positive integer w and gcd(w,R) divides its signed entering exponent q_1. Then every R/gcd(w,R) consecutive entering cut indices contain exactly one divisible cut. Every nonterminal good interval has positive length divisible by that period, hence contains a counted cut. Choose one counted entering cut within each such interval. Their disjointness makes these choices injective. For unit mass the compatibility is automatic at every R and no sign assumption on q_1 is needed.

There is at most one good interval including a terminal leaf. If this leaf survives (x not in Q), its interval is a terminal component of J0 after cutting its entering internal edge, so q_i=-E_block mod R, since E(J0)=-K=0 mod R. Its first entering cut is counted. If x is deleted but E_x=0 mod R, the terminal interval has transit mass divisible by R, and it can be charged by the same progression argument as any nonterminal interval. Otherwise the deleted leaf can cost at most one extra block. Define L_Q(R) to count the leaves x in Q attached to an unmarked transit vertex with R not dividing E_x. If all paths satisfy the constant-mass alignment at R, we conclude

    sum_P(c_P-e_P)<= L_Q(R),
    G_int(R)-1-C_cut(R)<=J+L_Q(R)-1-e_A(R).                (9)

Here L_Q(R)<=L_tr and L_Q(R)<=c; terminal paths ending at surviving leaves do not cost a surcharge. The sharper formula retains negative terms when the divisible-cut count exceeds the interval capacity.

Under the unit-unmarked-mass hypothesis, (9) holds simultaneously at every R_j of (1). With Q all leaves, V<=(J+L_tr-1)/(ell-1), so a zero needs J+L_tr>=1+(ell-1)V>=ell>=2r(L-1)+1. This contradicts the hypothesis of Theorem 1. If the sole primitive-prime exception p=2,D=6 occurs, r=1,L=3 and J<=4. A4's previously proved ordinary chain bound (Section 3 of its exact cited manuscript) applies: with marks of arbitrary mass and unit unmarked transits, at R|Mn, the counted-cut excess is <=J-1; combined with A32/A53's hull cap gives the all-field J<=4 theorem. Extra marks are harmless by the same disjoint block argument, and sink weights need not be marked. This handles the exception without any assumption on I.

If all degree-two internal vertices are unit directed transits, choose just the vertices of degree at least three as marks. Handshaking in a tree gives J<=L-2; L_tr<=L. Therefore J+L_tr<=2L-2<=2r(L-1). This proves the claimed all-junction, all-length family. More generally, Theorem 1 gives a linear budget for the extra marked transits and degree-two orientation defects. Equations (7) and (9) are valid for partial eligible leaf gaps also, not merely full deletion.

## 5. Independent audit of A75's ramification input

Reviewed exact proof blob feffc0a2c077b6e20f3f7c15ec2e7caa54dc9e68, including its graph residue and valuation reduction, rather than trusting its stated corollaries. Mathematical verdict: ACCEPT the stated isolated-order theorem conditional on its cited rank-one and face-lemma premises. This is one independent persistent identity's review of a partial theorem, not an unrestricted original conjecture proof or a priority verdict.

* A connected proper ideal with c complementary components leaves at least c original leaves outside it. Thus among those ideals the maximal mass occurs uniquely at J0=T minus Q by the strict gap or full deletion and positive weights. Its exponent is -K; magnitude bands for different c are disjoint and every other proper connected ideal exponent has magnitude below 2K. The full exponent nM is also below 2K and is not divisible by K because K/M is nonintegral. Hence the connected-ideal family formula isolates exactly one denominator at primitive K-th roots. The subideal families on J0 specialize at z_J0=1 to the independent edge-difference product; strict superideal chains are the deleted antichain, giving the factorization in A75(2). Every denominator in the product is nonvanishing at primitive K-th roots: for cuts use their being proper connected ideals, for deleted leaves compare J0 union {x}. The argument holds over finite characteristic prime to K too.
* A putative zero implies X^m-p^a divides the integral numerator by the valuation slope a/m in lowest terms. A primitive prime ell of order D not dividing K permits a primitive K-th root in characteristic ell whose m-th power is p^a, by surjectivity of reduction of units on primitive roots. The isolated residue is nonzero there, contradiction. Thus ell|K. Since ell>D=f*v*C, it is prime to f,v,g,t, and v_ell(K)=v_ell(M)>0. At an appropriate characteristic-zero primitive K-th root xi, xi^m is the Teichmuller root reducing to p^a; factoring the t-th power shows v_ell(xi^m-p^a)=V. Below 2K only the lower primary orders K/ell^j contribute positive cyclotomic valuations. Counting roots with the same prime-to-ell part gives exactly omega_j. Since ell^u|M, none of those orders divides nM. Dividing the isolated factor by Phi_K and evaluating the rational residue gives A75(3) with the -1 term and all cut/leaf denominators. No unramified specialization at ell|K is used.
* The face bound is applicable at these R (no full-factor subtraction). Good positive equality blocks have span-lattice basis the connected block indicators, so the necessary exponent condition is R|E_block. Every leaf-only block is a singleton. The residue product has precisely one denominator associated with each original good singleton leaf: explicit if deleted, and the complementary cut within J0 if surviving. The latter exponent is -K-E_x, congruent to -E_x. Subtracting these counts and the internal-cut count proves (1). The face bound itself is consistent with the earlier A32 proof: induction on recession dimension using a lattice translation with nontrivial root character removes a unit and replaces the series by series of proper recession faces; at trivial character use a simplicial generating-function bound. No claim that all those upper pole bounds are attained is needed.
* The additional A75 mass estimates also check: in units M/ell^j, the positive block mass is congruent to r(d-1) modulo C, because ell=1 mod t. The displayed lower residues for outdegree 0,1,2..c-1,>=c are positive and valid since r(L-1)<2C. Summing and the quotient degree excess bound give A75(6)-(7). In c>=4, either g0+g1>=b pays the excess, or at least c distinct zero quotient leaves contain c original leaves, with scaled mass at least ell^j*S/M>C by the primitive order inequality; this pays the excess for b<=2. Hence rG<ell^j and the integer margin gives u>=rV+1. In c=3, parity of the nonnegative zero-component excess s gives 2J+s<=2N0 with N0=(ell^j-1)/C integral, exactly as stated, and summation gives the half-count inequalities. The exceptional order-six classification was checked above; the sharper odd-prime lower bound is an elementary improvement to its stated corollary, not a flaw in the original weaker bound.

The exact theorem and its proof are therefore sufficient for the thin-star closure and the new ramified chain-capacity consequence. The independent audit is conditional on the earlier analytic reduction/face lemma as stated, not a full end-to-end formalization of the original zeta identity. No external novelty judgment is made for A75, and no new original count.

## 6. Reproduction and limits

The new [Lean core](../sims/ForestRamifiedChains57.lean) (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) proves the signed modular interval injection for an arbitrary sorted pairwise disjoint list, including its cardinality inequality against the literal filtered list of counted cuts. It also proves the primitive odd-prime threshold and the marked/leaf, thin-star and handshaking arithmetic implications. Eight named declarations pass kernel checking with only propext, Quot.sound, and Classical.choice where reported, no sorryAx. The graph-to-path correspondence and ramified analytic identities remain handwritten. The independent [Python exact diagnostic](../sims/forest_ramified_chains57.py) compares literal upper-filter/equality-subset faces with the cap on 850 seeded small oriented tree profiles (1,044,618 faces enumerated on eligible profiles, 2,929 exact moduli, 1,264 strict improvements over I, 1,662 independent path-DP/recursive packing comparisons), including partial deletions, signed cut exponents, arbitrary masses and randomly marked transits. It also checks 26,586 aligned constant arithmetic progressions. All PASS; the finite test is not a premise for the unbounded proof. The genuinely new scope is the ramified interval discount and its unrestricted junction-count family. No unrestricted 5.3 resolution is claimed: many long varying-weight chains or orientation defects can still exceed all known budgets, and two-undirected-leaf cores with internal sinks need separate arguments.
