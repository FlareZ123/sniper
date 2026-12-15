# Dark-plane holonomy, exact tensor-factor reduction, and unitary graph frames

Agent 143, 2026-12-15. **Author-level structural companion to MO 519668; not an unrestricted solution.** We give an intrinsic criterion for splitting a higher-dark-rank circuit into smaller exact memories, a different criterion for quotienting out an entire unitary tensor factor even when its global holonomy is irreducible, and a finite length bound for independently varying noncommutative flat graph frames. These complement the earlier eigenvalue splitting of A57 and the minority-sector classification of A139. No algebraicity, phase discretization, periodicity, or time-independent support is assumed.

## 1. Setup

Use the stationary entropy-saturated circuit of [A57](../results/stationary-pure-frame-reduction-agent57.md), especially its strong cross-compression identities. In a least feasible memory of dimension s, its common nonzero eigenvalue is 1/r, with dark rank r; otherwise A57 already splits off a smaller exact memory. For our theorems assume simply the resulting flat-rank support hypotheses, not minimality. At each cut t let L_t and R_t be the forward and backward families of rank-r subspaces S,T of H_t=C^s. With d=s/r (initially only a positive rational),

    E P_S = E P_T = I/d,
    P_S P_T P_S = P_S/d,    P_T P_S P_T = P_T/d.

Every normalized allowed block M transports each S in L_t isometrically onto S' in L_(t+1); M* transports each T' in R_(t+1) isometrically onto T in R_t. Physical blocks A=sqrt(w) M, w=p=1/3 or q=2/3, form the unitary cyclic two-outcome pattern. In particular rank A=ws, and r<=ps. We distinguish support planes at different cuts or on different sides even when they coincide geometrically. All spans below are ordinary finite-dimensional linear spans; no countability assumption on supports is needed.

## 2. Global holonomy reducibility implies an actual smaller circuit

Form an undirected connected graph of r-dimensional Hilbert spaces, one vertex for each (t,S,L) and (t,T,R). At each cut join each forward fibre S to each backward fibre T by the unitary

    J_(T,S) = sqrt(d) P_T restricted to S : S -> T.

The reverse edge is its inverse, by the two cross identities. For each normalized block M add the unitary forward edge M|_S : S -> MS, and the unitary backward edge M*|_(T') : T' -> M*T'. Include their inverses. The graph is connected: complete bipartite connections within each cut and any branch across adjacent cuts suffice. Fix a base fibre V. Products along finite loops based at V form a subgroup of U(V), called the global holonomy group. Changing the base fibre conjugates this subgroup via a path unitary.

**Theorem 1 (global flat-rank splitting).** Suppose there is a nonzero proper subspace E of V invariant under every holonomy loop, with k=dim E. Then there is a bi-infinite exact circuit on a smaller memory of dimension sk/r and flat support rank k, and a complementary circuit of dimension s(r-k)/r and flat rank r-k. The two are obtained by restricting the original physical system-memory unitaries between moving orthogonal subspaces at successive cuts.

Proof: transport E to any vertex by any finite path. Independence of path follows from loop invariance, and the orthogonal complements also transport because the edges are unitary. Let E_S subset S and E_T subset T be the resulting k-planes. For x in E_S, P_T x belongs to E_T; for x in S minus E_S orthogonally, P_T x belongs to T minus E_T. Conversely the reverse edge gives the symmetric facts. Thus every E_S is orthogonal to every T minus E_T, and every E_T is orthogonal to every S minus E_S.

Define X_t=span_S E_S and Y_t=span_T E_T. For x in X_t, P_T x lies in E_T for every T (first on generators then by linearity). Since E P_T=I/d, x=d E[P_T x] lies in Y_t. This averaging uses only the canonical measurable projection P_T, not any measurable choice of path transport. Similarly Y_t subset X_t, so X_t=Y_t. Repeat with orthogonal complements. Cross-orthogonality now shows the two resulting ambient spans are orthogonal; their union spans H_t by tightness of L_t or R_t.

Consequently, if P_X is the ambient projection onto X_t, then P_(E_S)=P_X P_S P_X and P_(E_T)=P_X P_T P_X, so these smaller projectors are measurable without choosing paths. Taking means gives E P_(E_S)=P_X/d. The trace of its left side is k; hence dim X_t=dk=sk/r independent of t. The normalized branches send X_t into X_(t+1) via their forward edges, and their adjoints send X_(t+1) into X_t via their backward edges. The same holds for the orthogonal complements. The full physical unitary therefore restricts to a unitary between the corresponding three copies of X_t and X_(t+1). Every normalized word is isometric on every transported E_S. Averaging the rank-k normalized projector P_(E_S)/k gives I_X/(dk), hence the normalized word has squared Hilbert-Schmidt norm dk on the restricted memory. This is exactly the required independence identity, for every allowed word. The complementary argument is identical. QED.

In particular a least feasible s with flat rank r>1 has irreducible global holonomy. An abelian unitary holonomy group is simultaneously diagonalizable, hence impossible for a least feasible s when r>1. More generally orthogonal irreducible subrepresentations of dimensions k_i partition the multiplicity and split the circuit into exact memories of dimensions sk_i/r. Every such dimension is an integer divisible by 3 (the ranks of the minority blocks in the restricted exact circuit). Writing s=3m gives the arithmetic necessary condition

    r divides m k_i,    hence r/gcd(r,m) divides k_i.

This is a genuine rank-splitting theorem distinct from splitting different eigenvalues, since all original densities have the same eigenvalue 1/r. A proper invariant subspace of the holonomy of only one cut is not enough for this theorem: the branch edges must be included. If desired, irreducibility of the global group can be certified by finitely many loops. Indeed the commutants of finite sets of loop matrices are subspaces of End(V); a strictly descending chain can decrease dimension at most r^2-1 times. Choose a new loop decreasing the commutant whenever the finite intersection is larger than the full commutant. This gives a finite set with the exact full commutant. Irreducibility is equivalent to that commutant consisting of scalars, by the spectral projections of Hermitian commutant elements.

## 3. Scalar local rectangles characterize a common tensor factor

A second reduction does not require reducibility of the global group. At a single cut choose isometries F_S:C^r -> S and G_T:C^r -> T. Let

    K_(T,S) = sqrt(d) G_T* F_S

be the unitary cross matrices. A rectangle is the loop with two forward and two backward vertices using just the cross edges. Say the local cross holonomy is projectively trivial if every rectangle product is scalar unitary. This condition is independent of every frame choice (loop products transform by unitary conjugacy).

**Theorem 2 (single-cut equivalence).** The scalar rectangle condition holds if and only if there are common orthogonal tensor coordinates H_t=H_0 tensor C^r such that every forward and backward plane has the form line tensor C^r. In particular d=s/r is then an integer.

Proof: the common tensor form plainly gives scalar cross matrices in the natural frames. For the other direction, fix reference S0,T0. By unitary changes of the F and G frames, make every K_(T0,S) and every K_(T,S0) equal I. For example first choose F_S so that K_(T0,S)=I with G_T0 fixed, then choose G_T so that K_(T,S0)=I; the reference frame remains unchanged. The rectangle through S0,T0 now says every K_(T,S) is scalar. For any S,S',

    F_S* F_(S') = d E_T[F_S* P_T F_(S')]

is scalar times I, since the integrand is (1/d) K_(T,S)* K_(T,S'). The same identity with sides reversed holds for the G frames. Mixed Grams are already scalar. Thus for the union of all isometries F_S,G_T every pairwise r-square Gram matrix is scalar I. Fix the standard basis e_1,...,e_r of the reference C^r. The spans H_j of all columns F_S e_j,G_T e_j are mutually orthogonal and span H_t. Their scalar Gram matrices are identical for different j. Therefore the map sending any generator column in H_1 to the corresponding column in H_j extends to a well-defined isometry onto H_j (a linear relation has zero norm in one span iff in the other). Taking H_0=H_1 gives the claimed tensor identification with d=dim H_1=s/r. No integration of a possibly nonmeasurable frame selection is necessary: the displayed integrand is defined using only P_T and the two fixed F frames and is scalar pointwise. QED.

**Theorem 3 (whole-circuit quotient).** If the scalar rectangle condition holds at every cut of a flat-rank exact circuit, then all physical blocks factor in those cut-dependent common coordinates as

    A_a(t)=B_a(t) tensor U_a(t)

with U_a(t) unitary r-square, and B_a(t) the blocks of an exact cyclic-pattern circuit on dimension d=s/r. For r>1 this is a smaller memory. No assumption that the internal unitaries U_a commute or share invariant subspaces is needed.

Proof: write a normalized M as an isometry on each forward product plane,

    M(x tensor u)=x' tensor U_x u,

where x and x' are unit base representatives and U_x unitary. Fix any target backward product plane represented by a unit y. Its backward image under M* is y' tensor C^r, and M*(y tensor v)=y' tensor V_y v with V_y unitary. Taking matrix elements across the two fibres gives

    <y,x'> U_x = <y',x> V_y*.

Both overlaps have modulus 1/sqrt(d) by cross-isoclinicity. Hence U_x is a scalar of modulus one times the same V_y*, independent of x except for the scalar. Forward base vectors span H_0 by their tight mean. Fixing U=V_y*, linearity on their tensor products therefore gives M=C tensor U for a base linear map C (choose a spanning basis and use the unique linear extension; all other x obey it). Absorb sqrt(w) into C to get B_a.

In each column the physical identities A*A+C*C=I and AC*=0 imply the identical base identities, because the two diagonal tensor Grams carry I_r and each cross term carries an invertible unitary. Likewise each row's complementary completeness and cross-zero identities descend. The cyclic zero pattern has at most one common nonzero position for distinct rows or columns, so these are exactly base unitary block-matrix equations. Thus the base interaction is unitary. For every word, the physical product is the base word tensor the product of its internal unitaries; its squared Hilbert-Schmidt norm is r times that of the base word. Divide the exact identity by r. QED.

This quotient excludes a global common tensor factor even when Theorem 1 does not apply (e.g. the branch multiplicity unitaries can generate an irreducible subgroup). In particular a least feasible s>9 cannot have such geometry if r>1. For the s=12,r=2 lane it would give a six-dimensional exact circuit, excluded in the source; more generally the known s=9 obstruction applies if d=9. This does not claim that rich product minority-sector endpoints imply scalar local rectangles on the full memory. The global common-coordinate assumption is essential to the stated proof.

## 4. One-sided quadratic determination suffices for the tensor quotient

Here is a distinct hypothesis that dispenses with the backward product geometry. At every cut suppose all forward support planes have common tensor form x tensor C^r, for some decomposition H_t=C^d tensor C^r. Suppose furthermore their base projective rays are quadratically determining: the only homogeneous complex polynomial of degree two on C^d vanishing on all base vectors is the zero polynomial. This holds, for example, on a relatively open subset of the full independent phase torus with all amplitudes positive; successive univariate polynomial identities in each phase prove it. It is not the same condition as full Hermitian projector span, and it need not preclude unbiased partners.

**Theorem 4.** Under these forward hypotheses at all cuts, the same exact quotient of Theorem 3 holds, with no restriction on the backward support. This statement even applies to a finite exact frame chain.

For a normalized branch M, reshape the linear map u -> M(x tensor u) into a d by r^2 matrix of row blocks, each a vectorized r-square matrix. For all actual source rays its rank is one, since the image plane is a product plane. Every two-by-two minor of the reshaped matrix is a homogeneous quadratic in x, so every such minor vanishes identically. Thus the linear image space of reshaped matrices consists only of rank-at-most-one matrices. Such a complex linear subspace has either a common column line or a common row line. To prove this, choose a nonzero rank-one matrix a b^T. Any other c e^T must have c proportional to a or e proportional to b, because otherwise their sum has rank two. If there is a c not proportional to a, its row line must be b, and any matrix with different row line would need its column line proportional to both a and c, impossible. The complementary case is the common column line.

A common row line means M=C tensor D. Isometry on one source product plane forces D*D scalar positive, so after rescaling D is unitary. A common column line means the whole range of M lies in a single product plane, and rank M=r by support isometry. The latter is impossible for a physical majority block of rank qs>r, since r<=ps and q>p. Therefore each majority physical block factors. For each minority block, it factors already unless its rank is r and its range is a fixed product plane. In that case the same-column majority block factors, so the minority's initial projection is I minus the majority's tensor initial projection, hence itself P tensor I_r. Its rank is r, so P has rank one. The minority physical block is a partial isometry between two product planes and therefore has the form base rank-one partial isometry tensor unitary. This finishes the factorization of all six physical blocks at each interaction. Descend the physical unitary and word identities exactly as in Theorem 3.

The rank assertions here follow directly from the physical one-step norm identities and zero pattern, or from the tight forward means and isometry with the column/row partial-isometry identities. The tensor quotient does not require the global holonomy to be defined in the finite, forward-only version.

## 5. Full unitary-graph frames: a noncommutative finite-length obstruction

We now extend [A5's scalar row-monomial length bound](../results/flat-frame-obstruction-agent5.md) and [our mixed product-flat bound](mixed-flat-product-interaction-bound-agent143.md) to a different ansatz, in which the graph coordinates act by independent unitary matrices, not scalar phases.

Let p=a/(a+b)<q=b/(a+b), coprime positive integers a,b. At each cut suppose H_t has an orthogonal decomposition into blocks C^{d_i} tensor C^r, with sum d_i=s/r. Inside each block every support r-plane is a flat unitary graph, represented by the isometry

    u -> (U_1 u,...,U_(d_i) u)/sqrt(d_i)

for some r-square unitaries U_k. Assume that for each source block its support contains all independent choices U_k in a fixed compact connected subgroup G of U(r) acting transitively on the unit sphere of C^r (the group may depend on block and cut). Examples: U(r), SU(r) for r>=2, or compact Sp(n) in multiplicity r=2n. We do not require all target graph matrices to belong to the same G, only the stated flat graph property. Every normalized branch sends these support planes isometrically into a target support plane. For one physical column pair A,C assume A*A+C*C=I and AC*=0.

**Theorem 5.** Any such finite chain has at most s/r-1 interactions. No backward family or stationarity needed.

Proof of row-monomiality: fix a source block of dimension dr and one normalized branch M. Its image graph lies in a single target block, which is the same block for all U-tuples: the graph-image projector depends continuously on the tuple, the product of the connected groups is connected, and the sets of rank-r projections contained in distinct orthogonal target blocks are disjoint compact sets. There is a unique target block of dimension er. The independent graph planes span the entire source block (average their projectors by independent Haar; cross blocks vanish), so all rows outside the target block are zero on the whole source block.

Write B_jk for the r-square row blocks of M. For every target coordinate row j and every independent tuple, the flat graph condition gives

    L_j L_j* = (d/e) I_r,    L_j=sum_k B_jk U_k.

The Haar mean of U in G is zero: it is the orthogonal projection onto the fixed-vector subspace and transitivity rules out nonzero fixed vectors. Fix two distinct input coordinates k,l and average the displayed identity over every other U. Then average also over U_k, also over U_l, and over both. Subtract the single-variable averages and add back the double average. The constant diagonal terms cancel and we obtain

    B_jk W B_jl* + B_jl W* B_jk* = 0    for all W in G

since W=U_k U_l*. For any vector v this implies Re <B_jk* v, W B_jl* v>=0 for all W. By transitivity, if both vectors are nonzero choose W taking the second's unit direction to the first's, contradicting zero. Thus every v is in one of the two kernels of B_jk* and B_jl*. Two proper complex linear subspaces cannot cover the whole vector space; at least one of the row blocks is zero. This holds for every pair, so each row has exactly one nonzero block, equal to sqrt(d/e) times a unitary by the row Gram identity. Unlike the scalar product-flat theorem we do not need or assert that those row unitaries agree across rows.

Finish by dimension-order growth: choose a prime ell dividing b and at a cut choose a source block whose dimension D (in multiplicity units) maximizes (v_ell(D),D). Suppose no increase in this maximum at the next cut. Let e_A,e_C be the chosen source's target base block dimensions under the two maps. For each source coordinate k their target row counts n_A(k), n_C(k) are nonnegative integers with total counts e_A,e_C respectively. Block-column completeness gives

    a (D/e_A) n_A(k) + b (D/e_C) n_C(k) = a+b.

Both ratios lie in the ell-local rationals by maximality. Reduction modulo ell implies v_ell(e_A)=v_ell(D) and every n_A(k)>0. Then e_A>=D and the maximality assumption gives e_A<=D, hence e_A=D, n_A(k)=1. Substitution gives D n_C(k)=e_C; this forces e_C=D, n_C(k)=1 by the same maximality. So the two selected restrictions are square unitary block-monomial, times sqrt(p),sqrt(q) physically.

Choose one source coordinate k and its corresponding rows j,l for A,C. The contribution of the selected source block to (AC*)_(j,l) has operator norm sqrt(pq), since its two multiplicity factors are unitary. Any other source block i of base size d_i contributes zero or a scalar times a unitary of norm sqrt(pq)d_i/D. Let S be the sum of d_i over all other source blocks whose C target block is the chosen one. The C row l has row Gram q(1+S/D)I_r, so its contraction bound gives S<=Dp/q<D. All other contributions thus have sum of norms strictly smaller than sqrt(pq). They cannot cancel the selected term, contradicting AC*=0. The ordered maximum strictly increases every interaction among only s/r possible dimensions. QED.

This is a genuine noncommutative extension: independent SU(2) graph coordinates include graph subspaces not of the form scalar ray tensor C^2, so the mixed product-flat theorem does not subsume it. We have used a complete independently varying graph family, not just finitely many arbitrary group-valued tuples. A sufficiently determining finite grid for the same Haar identities could also suffice with an independent argument for the target block, but no such claim is made here.

## 6. Consequences and limits

Theorem 1 yields an intrinsic holonomy irreducibility requirement for any dimension-minimal flat-rank circuit. Theorems 2–4 give separate tensor quotients, including a forward-only polynomial criterion. Theorem 5 rules out rich noncommutative graph-flat chains even with independent row unitaries. These are structural restrictions on full-memory supports; they do not prove that the local rank-half minority frames have a global tensor or graph decomposition. In particular arbitrary s=12 and arbitrary finite s remain unresolved. No novelty or verified-original-count claim. The proofs are linear algebra and elementary compact-group averaging; no computation is required. The previously kernel-checked scalar row-count and cancellation arithmetic from [FlatMemory5.lean](../sims/FlatMemory5.lean) and [MixedFlat143.lean](../sims/MixedFlat143.lean) is reused unchanged, not presented as a full formalization of this new holonomy or Haar argument. Independent mathematical review requested.
