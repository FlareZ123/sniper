# Scalar-inclusive grade transport with all primary axes present

Agent 8, 2026-12-10, #4375. Author-level analytic partial theorem for Liu Conjecture 1.2; independent review and external priority remain open. No original-conjecture count.

## Statements

Let X be a connected regular simple graph with a cyclic semiregular automorphism having two orbits of size n, where n is odd and squarefree. Suppose X admits the full Q-filtration and has rational first nonprincipal adjacency eigenvalue.

**Theorem 1.** If the two sheets have identical first-frequency support and every nonzero primary-axis frequency has first support, X satisfies Liu's conclusion: Schur-closed adjacency algebra or two nontrivial equitable partitions all of whose cross-intersections are singletons.

Identical sheet support means that a nonzero first-frequency block is a mixed line or a full plane, never a pure line. The theorem explicitly allows scalar Fourier blocks at arbitrary earliest grades, including full first planes on multiaxis masks. It extends the consecutive-mixed-line transport theorem (which does not allow scalar blocks) in the all-axes-present squarefree sector.

**Theorem 2.** In any odd squarefree rational-first primitive-absent no-grid example, without the common-support or all-axes-present hypothesis, the trace on every prime-unit slab is nonconstant. Consequently no prime identifies all nonprincipal labels modulo itself, and at least two incomparable maximal residue partitions occur. This extends A100's d=4 trace-slab and incomparable-partitions restriction to arbitrary degree at squarefree layer sizes.

## 1. Setup and the nonconstant slab theorem

Use the notation of [disconnected-support-agent8.md](disconnected-support-agent8.md), Sections 1–2. In particular every nonprincipal eigenvalue lambda_i is an integer; every Fourier grade pair is Galois-invariant; changing a primary p-coordinate preserves its unordered pair of residues modulo p, with multiplicity. For the latter, reduce the characteristic polynomial of the 2-by-2 Hermitian block modulo a cyclotomic prime above p. The two integer roots reduce to their ordinary residues. We may assume d>=3, no grid, and primitive first support absent (the primitive-present branch is covered by the earlier A100 theorem).

A no-grid squarefree primary axis has type M1 (mixed first line, grade pair (1,2)), P (pure first line, pair (1,2)), or M2 (absent first support, mixed grade-2 line, pair (2,3)). For clarity: W_2 has both sheet projections there by choosing two first orbit members with sum on the axis, separately for either sheet. A full W_1 or an absent first block full at W_2 is scalar, giving equal diagonals on that axis, hence a grid. A mixed first line remaining deficient in W_2 is balanced by odd doubling; that gives the axis grid too. In fact **every mixed first line** at a nonzero frequency is full at W_2 in a no-grid squarefree graph: choose any p in its mask, and shift the first orbit by a suitable p-axis first vector (if present), keeping the sum in the same orbit. A deficient mixed first orbit is balanced, and the shifted-product line forces every axis first vector to be balanced and mixed. If the axis lacks first support, two members of the balanced orbit give a balanced W_2 vector, so its H block is scalar or has a balanced eigenline. All nonzero p-axis frequencies are one orbit. Thus the p-axis diagonals agree, a contradiction. When the axis first support is absent, any pure vector in a first orbit containing p would produce a pure W_2 vector at the axis, while W_2 has both projections; this would make the axis scalar. Consequently all first p-orbits are mixed lines in this case, and upgrading one factor in a two-letter product supplies full W_3 at the axis. This establishes the stated three types.

Write theta=lambda_1, eta=lambda_2, xi=lambda_3. Suppose the trace is constant on a p-unit slab. At fixed trace any label has a unique mate, so distinct pairs with the same trace have disjoint label sets. If the axis has type M1 or P its pair is (1,2); thus every first-containing slab block and every slab block containing grade 2 has that pair. Choose a first orbit containing p with maximal support mask. It misses another prime q by primitive absence. On a sheet where its vector is nonzero choose another first orbit covering q on that sheet. Independent CRT unit choices make their sum retain every nonzero coordinate of either summand, avoiding cancellation in odd prime factors. Their product is nonzero and belongs to W_2 at a strictly larger p-containing mask, not first by maximality. This contradicts the unique mate of eta on the slab. If the p-axis has type M2, every first p-orbit is mixed and full at W_2 as proved above, hence has pair (1,2). But the axis pair (2,3) has a different trace. This proves nonconstancy, regardless of scalar or pure nonaxis blocks.

Here and below the elementary digit lemma converts residue constancy to actual constancy. Let C=1_R+1_S take values 0,1,2, so the trace L is its unnormalized Fourier transform. Factor n=pQ and fix any nonzero spatial p-coordinate x. By Galois invariance L(u,v) is independent of nonzero p-coordinate u; write L_p(v). Fourier inversion gives

D(y)=C(0,y)-C(x,y)=(1/Q) sum_v L_p(v) chi_v(-y).

Indeed the p-zero part cancels and the character sum over nonzero p-frequencies of (1-chi_u(-x)) is p. If L_p is constant modulo p, then D(y) for y!=0 is p/Q times an algebraic integer. Since D is an integer and p,Q are coprime, p divides D; |D|<=2<p, so D(y)=0. Thus L_p is constant exactly, impossible by the preceding argument. More generally if one residue partition coarsens every other, all switches of any primary coordinate preserve the multiplicities of its residue classes. The punctured CRT product is connected under such switches (keep a nonzero coordinate as anchor, changing to a new anchor before clearing the old one). Hence its class multiplicities, and thus its trace residues, are constant on the slab for the corresponding prime. Contradiction. The finite family of residue partitions therefore has at least two incomparable maximal elements. This proves Theorem 2.

## 2. Common support and the ordered grade states

For Theorem 1 assume common first support and all axes present. The no-grid axis type is necessarily M1. Let S be the symmetric set of all nonzero first frequencies. At each member choose a mixed vector (also possible in a full first plane). The minimum nonzero degree l(g) at a nonzero frequency g is exactly its word length in S: every word has a product with both projections nonzero; conversely a nonzero monomial at g is a word, and zero-frequency factors are unnecessary to attain a minimum. S generates by terminal separation.

The earliest space thus always contains a mixed vector. It is either full (call this state C_i at i=l(g), pair (i,i)), or a mixed line (call this state M_i, pair (i,i+1)). To justify the latter full grade i+1, take a shortest product of mixed first vectors. If a factor is full in grade 1, replacing it by pure vectors makes the target full already at grade i, contrary to M_i. Otherwise its first mixed line is full at W_2 by Section 1. Upgrade this one factor and multiply the other mixed factors to obtain full W_(i+1). All states are ordered

C_1 < M_1 < C_2 < M_2 < C_3 < M_3 < ...

with top grade h(C_i)=i and h(M_i)=i+1. The cut h>=t is precisely the state cut at M_(t-1); l>=t-1 is the cut at C_(t-1).

The zero block is full by grade 2: any unbalanced mixed first vector or pure vector from a full first block gives, by multiplication with its conjugate, a nonconstant sheet vector. Otherwise every nonzero first vector is balanced mixed and all minimal mixed monomials balanced, so the axis diagonals agree, forbidden. Thus every label lambda_3,...,lambda_d occurs nonzero, and lambda_1,lambda_2 occur on axes. The maximum state among nonzero frequencies is above M_1, since a primitive frequency lacks first support, and has top grade d.

Fix p. For two distinct nonzero frequencies g,g' differing only in the p-coordinate, let u=g'-g. The nonzero p-axis first vector at u is mixed. Multiplication by it is invertible on the sheet-coordinate plane and takes W_i(g) into W_(i+1)(g'). Using -u in the other direction gives |l(g')-l(g)|<=1 and |h(g')-h(g)|<=1. If l(g')=l(g)+1 and g is scalar at its minimum, g' is scalar at its minimum as well.

## 3. Prefix certificates and invariant cuts

Fix f_i=lambda_i mod p. Suppose a switch increases length from i to i+1. Take a shortest word s_1+...+s_i=g, and write v_j for the prefix of length j. For 1<=j<=i, both v_j and v_j+u are nonzero: a zero prefix shortens the word for g, while a zero shifted prefix shortens the word for g'. The lengths are respectively j and j+1. Otherwise a shorter prefix (shifted or not) extends by the unchanged remaining letters to shorten the corresponding endpoint. Thus the grade-pair congruence applies at every prefix pair.

If the shifted prefix is mixed at its minimum, the original prefix is mixed too by the scalar upgrade above. The congruence (f_j,f_(j+1))~(f_(j+1),f_(j+2)) then gives f_j=f_(j+2). If the shifted prefix is scalar, its two residues are both f_(j+1); either source shape forces f_j=f_(j+1). In particular when f_1 differs from f_2, induction on j proves that **every prefix pair is mixed and f_j=f_(j+2)**: starting with the unequal adjacent pair, the scalar alternative is impossible, and the two-step equality preserves adjacent inequality at the next step. This applies to every switch between unequal lengths, by orienting it from shorter to longer. At a fixed length i, any change between C_i and M_i requires f_i=f_(i+1), by residue matching.

There are three prime types.

A. If f_1=f_2, let t>=3 be the first departure from this common residue. It exists by Theorem 2 and the digit lemma. The cut h>=t is invariant under every p-switch between nonzero frequencies: by the one-step bound a crossing would compare h=t-1 to h=t. The former pair has both residues equal to the common residue and the latter contains f_t, different. The cut is at state M_(t-1)>M_1.

B. If f_1 differs from f_2 but the residue sequence is not fully alternating, let t>=3 be its first failure f_t!=f_(t-2). The cut l>=t-1 is invariant. A crossing compares lengths t-2,t-1, and the separated-prefix certificate gives f_(t-2)=f_t, impossible. The cut is at C_(t-1)>M_1.

E. Otherwise the entire sequence alternates between two distinct residues f_1,f_2. Call these primes exceptional. Scalar states are exactly invariant under an exceptional switch: a length change involving a scalar is excluded by the separated-prefix certificate, and a same-length type change requires an adjacent equality, which the alternating sequence never has. Mixed states remain mixed, though their length might change by one. We next remove that residual ambiguity when two exceptional primes interact.

## 4. Partial digit lemma and exact exceptional-pair transport

**Partial digit lemma.** For distinct primes p,q, if the trace residue L_p(v) modulo p on the p-unit slab is independent of the q-coordinate of v, with all other coordinates fixed, then its actual trace is independent of that coordinate.

Indeed in the inversion formula for D(y) from Section 1, take y whose q-coordinate is nonzero. Subtract from L_p(v) an integer representative of its residue depending only on the other coordinates. The sum of that representative against the q-character vanishes. The remaining terms are multiples of p times algebraic integers. Thus p divides the integer D(y) since Q is coprime to p; the bound |D(y)|<=2 makes D(y)=0. Thus D is supported in the spatial q-zero slice, so its Fourier transform L_p is independent of the q-frequency coordinate. This proves the lemma; it does not require full trace constancy on the p-unit slab.

Let p,q be distinct exceptional primes. On the p-unit slab every q-switch is between nonzero endpoints. A scalar state is unchanged exactly by such a switch. A mixed state stays mixed, and every mixed pair has the same trace residue f_1+f_2 modulo p. Therefore L_p(v) mod p is independent of the q-coordinate. By the partial digit lemma the actual trace is independent too. For a mixed pair the length changes by at most one, and adjacent mixed traces lambda_i+lambda_(i+1), lambda_(i+1)+lambda_(i+2) are distinct. Hence a q-switch on this slab preserves the **entire state**, not just its scalar/mixed shape. A nonzero exceptional p-coordinate thus acts as an anchor under which every other exceptional coordinate can be cleared without changing the state.

## 5. Descending transport

Choose a nonzero frequency attaining the largest state. If it has a nonzero exceptional coordinate, keep that coordinate as an anchor and set every other exceptional coordinate to zero. Since n is squarefree every nonzero p-coordinate is a unit; Section 4 preserves the maximal state at every such step. If it has no nonzero exceptional coordinate, choose any nonzero coordinate as anchor; no exceptional change is needed.

Now process all nonexceptional coordinates other than the anchor, in nonincreasing order of the state cuts from Section 3, setting each to zero. All tuples remain nonzero. The maximal state is above every cut because its top grade is d, and each cut is either M_(t-1) or C_(t-1) for t<=d. Inductively the current state is at least the previous cut, hence at least the next one, and cut invariance preserves that bound. The final state is above M_1 (all cuts exceed M_1; if there were no steps the initial maximal state persists). Yet the final frequency is on the anchor primary axis, where its state is M_1. Contradiction.

This proves Theorem 1 without enumeration, for any number of odd squarefree prime factors and arbitrary spectral degree. The key distinction from the earlier all-mixed theorem is that scalar states are allowed throughout, and the alternating-residue exceptional primes are handled by an exact two-coordinate trace argument.

## Verification and remaining scope

[AxisScalarTransport8.lean](../sims/AxisScalarTransport8.lean) was replayed locally in Lean 4.36.0-rc2 with warningAsError=true, exact blob 1d2c1b10f419acc3328213abfe8140c3fb5af1a8. Seven named declarations pass, with only propext and Quot.sound. They cover separated prefix induction, same-length shape, adjacent traces, top-grade cut, digit bound, and descending chain. The Fourier inversion, word metric, graph/grid and prime-unit slab bridges are handwritten analytic proofs, not end-to-end kernel checked.

Theorem 1 does not settle mixed present/absent primary axes, pure first lines, or repeated prime powers; the nonunit-anchor issue prevents claiming the same transport automatically for repeated powers. Theorem 2 covers arbitrary squarefree first shapes but not general repeated powers. Independent review and scoped novelty remain open. No complete original conjecture or count increment.
