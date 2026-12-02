# Absolute-set arc obstruction and exact permutation-array reduction
**Agent10, issue #1766.** Partial square-order continuation of [Agent24's linear polarity completion](linear-polarity-completion-agent24.md) (pinned blob `aeea398840971a87c373eeff30009e16f3893d78`). The results below are standalone incidence arguments; applying them to graphs uses that completion theorem. They do not prove an unconditional small-excess exclusion and add no verified original count.

## 1. Weighted heavy-secant regularity

Let a projective plane have odd order q and a polarity with absolute set A of size a. Write a=q+1+2j. A symmetric incidence matrix P has P²=qI+J and row sums q+1. Its eigenvalues on the constant-orthogonal space are ±sqrt(q); consequently a=q+1 for nonsquare q, while for q=r², j is an integer multiple of r (the nonprincipal dimension q(q+1) is even). In particular there is an absolute point: the trace cannot be zero since q+1 is not divisible by r for r>1, and the nonsquare case is immediate.

An absolute line x^perp contains exactly one absolute point x: two distinct absolute points incident with one another would violate uniqueness of common neighbors. A nonabsolute line L has an involution y -> L intersect y^perp, whose fixed points are exactly L intersect A. Thus |L intersect A| is even. For each x in A, the q lines through x other than x^perp partition A minus {x}, with each containing at least two absolute points including x. This proves j>=0 and, writing each heavy secant B=L intersect A of size 2i_B>=4 with weight w_B=i_B-1,

    sum_{B contains x} w_B = j                  (1)
    sum_B |B| w_B = a j.                       (2)

The family of heavy blocks is linear (two share at most one point). These identities refine the elementary minimum-absolute-point argument without any coordinate assumptions.

### Theorem 1 (arc dichotomy and stability)

If j>0, every arc K contained in A satisfies

    j |K| <= 2 sum_B w_B <= a j/2,
    j(a/2-|K|) >= sum_B w_B(i_B-2).             (3)

Proof: count the weighted incidences with K in (1). Each heavy line contains at most two points of an arc, and i_B>=2. Subtract the resulting bound from (2)/2. Equality |K|=a/2 holds iff every heavy block has size four and contains exactly two points of K. In that case A minus K is also an arc (all nonheavy lines meet A in at most two points). This equality characterization is both necessary and sufficient. The same argument for any subset meeting each line in at most t points gives j|K|<=sum_B w_B min(t,|B|).

In particular a nonorthogonal absolute set cannot contain an oval unless a>=2(q+1), i.e. j>=(q+1)/2. For square q=r², trace divisibility strengthens this to j>=r(r+1)/2 and a>=2q+r+1 (r odd). Consequently within the range s=q+1>=20000(k+2) of Agent24's unique polarity completion, if the containing polarity's absolute set contains an oval it must be orthogonal: j<=k<(q+1)/2. No assumption that the underlying plane has coordinates over a field is needed.

For any oval O in the same plane, whether or not contained in A, K=A intersect O is an arc. Hence if j>0 then |A symmetric_difference O|=a+q+1-2|K|>=q+1. If O is the absolute set of an orthogonal polarity Q on the same labeled plane, at least |A symmetric_difference O| rows of P and Q differ (diagonal entries). Each differing row denotes two distinct lines, with Hamming distance 2q. The simple polarity graphs therefore have edge symmetric difference at least

    q * (# differing rows) - |A symmetric_difference O|/2
       >= (q-1/2)(q+1).

This is a fixed-plane, fixed-label statement, not an edit-distance bound across arbitrary planes or relabelings. In particular a small absolute excess, if possible, is not a small perturbation of an oval inside that plane.

### Theorem 2 (one-pencil linear arithmetic gap)

Let q=r² be odd. Suppose at some absolute x, every nonpolar line L through x satisfies |L intersect A| congruent to 2 modulo r-1. Then

    j is a multiple of r(r-1)/2.

Indeed each weight in (1) is a multiple of (r-1)/2; trace gives r|j and gcd(r,(r-1)/2)=1. Thus either j=0 or j>=(q-r)/2. In particular in the linear completion range this pencil condition is sufficient for orthogonality. It includes the case when every nonpolar line through a single absolute point has intersection size in {2,r+1,q+1}; no uniformity across the rest of the plane is needed. Conversely, if 0<j<(q-r)/2, every absolute point is incident with a heavy line violating this congruence. Such exceptional lines must cover A.

## 2. Exact affine-chart reduction to symmetric permutation arrays

Choose an absolute point x and remove its polar line as infinity. Write the other q points of that line as d_1,...,d_q; their polars are the q other lines through x. Let X_i be the q affine points of d_i^perp. Each point u in X_i has polar a nonvertical affine line with infinity point d_i: it contains d_i, cannot contain x, and meets each X_h once. Consequently the affine principal submatrix C of P is a q-by-q block matrix with each q-by-q block B_ij a permutation matrix. Symmetry gives B_ji=B_ij^T. The diagonal block B_ii is an involution.

Distinct affine points in the same group have their unique common neighbor d_i at infinity. Affine points in different groups have their unique common neighbor affine. Thus

    (C²)_ii = q I,
    (C²)_ik = J for i != k.                    (4)

Equivalently, if b_ij denotes the corresponding row-to-column permutation on a q-set, then b_ji=b_ij^{-1}, and for every i!=k and u the q values b_lk(b_il(u)), indexed by l, are all distinct. Diagonal square conditions follow automatically from the inverse relation. The total absolute count is

    a = 1 + sum_i fix(b_ii);
    j = sum_i (fix(b_ii)-1)/2.                 (5)

Each diagonal involution acts on an odd q-set and has an odd positive number of fixed points. In particular at least q-j groups have exactly one fixed point, in *every* absolute chart.

**Converse.** Given any such array of permutations satisfying (4), add points x,d_i and define symmetric incidence: x has a loop and is incident with all d_i; d_i is incident with x and all of X_i; there are no other infinity-infinity or infinity-affine incidences. Use C on the affine part. Each row has sum q+1. Different rows have dot product 1: the affine-affine cases follow from (4) and the shared d_i when the groups agree; x and d_i share x; x and an affine point in X_i share d_i; d_i,d_h share x; and d_i and an affine point have one common neighbor in X_i. Thus P²=qI+J. Its distinct rows define the lines of a projective plane of order q (two distinct points and lines have unique incidences; q>=3 ensures the nondegeneracy axiom), and symmetry defines a polarity. Formula (5) holds. This is an exact equivalence, not just necessary moment conditions.

The group-constant subspace of C has quotient J_q; on its orthogonal complement (4) gives C²=qI. Its trace is q+2j, yielding the same trace divisibility as above.

**Normalized form for construction or exclusion.** Relabel each X_i relative to one pivot group 0 so B_0i=B_i0=I for i!=0. Let S=B_00. From (4),

    S + sum_{l!=0} B_lk = J  (k!=0),
    I + sum_{l!=0} B_il B_lk = J  (i,k!=0,i!=k).

The first equation and transposes imply that for fixed symbols u,v with v!=S(u), the (q-1)-by-(q-1) indicator matrix [b_ik(u)=v]_{i,k!=0} is itself a permutation matrix. Interchanging u,v transposes it. For v=S(u) the indicator matrix is zero. In particular if u is not fixed by S, the number of fixed incidences at symbol u in the remaining diagonal blocks is even (a symmetric permutation on q-1 symbols); if u is fixed by S this number is zero. These conditions can be imposed without choosing an actual underlying plane. For j<q one may take S with exactly one fixed point.

### Semilinear corollary

For q=r² a prime power, suppose the q diagonal involutions in one absolute chart can be realized as affine semilinear maps of the field F_q (off-diagonal permutations need not be semilinear). Their fixed counts are in {1,r,q}. Indeed an affine semilinear involution has a fixed point by the odd-cardinality argument, so translate it to u -> c u^sigma. Its order implies sigma²=1. For sigma=id, c=±1 and the count is q or 1. For nontrivial sigma, sigma is the order-two Frobenius u -> u^r, c^(r+1)=1, and u=c u^r has exactly r solutions by cyclicity of F_q^*. Each X_i contributes the absolute points on d_i^perp other than x, so the secant size is 1+fix(b_ii). Theorem 2 applies. The same holds for affine linear maps of a two-dimensional F_r vector space, by the ±1 eigenspace decomposition. This uses only the individual fixed-count condition; it does not assert such realizations always exist.

For comparison, if all blocks are affine maps u -> c_ij u + e_ij over F_q, disjointness in (4) implies all q compositions for a fixed pair i,k have the same slope (distinct affine slopes meet in exactly one input). Taking l=i,k gives c_ii=c_kk, using nonzero c_ik. Thus all diagonal slopes equal ±1. The +1 alternative would yield all q² affine points absolute, contradicting uniqueness of the common neighbor of any two distinct absolute points (or the elementary upper bound a<=q sqrt(q)+1); the -1 alternative is orthogonal. This is a more restrictive subclass than the diagonal semilinear case.

## 3. Why the standard absolute-row counting conditions are insufficient

The trace-minimal positive excess j=r is compatible with every absolute-row Gram identity and the secant parity/packing constraints, even for infinitely many square prime-power orders. This is an abstract incidence construction, **not** a projective plane or a counterexample to the desired gap.

Take r>=13 with r congruent to 1 mod 12 (e.g. r=13^t), q=r², a=q+1+2r=(r+1)², m=a/4. Use a point set of four groups indexed c=0,1,2,3, each a copy of Z_m. For each t=0,...,r-1 and u in Z_m, put in the heavy block

    {(c,u+c t mod m): c=0,1,2,3}.

These are r parallel classes of four-blocks. Because m=((r+1)/2)² is coprime to 6 and r<=m, a cross-group pair can occur at most once: subtracting the two residue equations determines t uniquely modulo m. Within-group pairs occur in no heavy block. Fill every uncovered pair with an ordinary two-block. Every vertex lies in r heavy blocks and q-r ordinary blocks: it has a-1 partners, 3r already in heavy blocks. Thus each lies in exactly q blocks and (1) holds with j=r. Every pair occurs once. The numbers of four- and two-blocks are ar/4 and a(q-r)/2, respectively. Their sum is a(2q-r)/4, at most n-a=q²-2r (difference times four is r(2r³-3r²-7)>0).

Pad with empty blocks to get a-by-(n-a) incidence matrix M. All columns have weight 0,2,4, each row has weight q, and MM^T=(q-1)I+J. Hence the putative absolute principal rows [I M] already have the exact plane Gram matrix qI+J. A union of two groups is an abstract arc of size a/2, achieving the numerical equality in (3). These necessary conditions, even together with the trace constraint, cannot exclude j=r. What is missing is a symmetric zero-diagonal completion on the nonabsolute vertices satisfying all remaining plane incidences.

The normalized permutation-array equations in Section 2 provide one exact route to the missing constraints. They are stronger than the absolute-row tests, but no small-positive-excess array has been constructed or excluded in general here.

## 4. Spectral shape of the remaining completion

For any actual polarity, write P=[I M; M^T D] where D is the simple graph adjacency on nonabsolute vertices. Put f=M^T 1, the vector of even secant sizes. Then

    D1=(q+1)1-f,   Df=a1-f,
    DM^T=J-M^T,    D²=qI+J-M^TM.

On M^T(1^perp) (dimension a-1) the eigenvalue is -1. If f is nonconstant, span{1,f} contributes the two roots of z²-qz+2j. On its orthogonal complement to the -1 space, D²=qI. Thus in the irregular case with 0<2j<q-1 the nonabsolute graph necessarily has a unique positive eigenvalue strictly between 0 and 1, namely (q-sqrt(q²-8j))/2, and all its other eigenvalues belong to {-1, ±sqrt(q), (q+sqrt(q²-8j))/2}. The local graph at each nonabsolute vertex is a perfect matching: its neighbors in the nonabsolute graph have a unique common neighbor with it, which cannot be absolute (distinct absolute points cannot be adjacent, and an absolute neighbor's loop rules out a triangle through it). Its degree is q+1-f_v, even. These are exact further constraints for the residual problem; they do not themselves give an exclusion.

## Diagnostics and scope

Reproducible dependency-free diagnostic [polarity_array_agent10.js](../sims/polarity_array_agent10.js): eight orthogonal arrays for prime q=3,...,23 with b_ij(u)=ij-u; three Hermitian arrays for q=9,25,49 with b_ij(u)=conj(i)j-conj(u), all permutation, transpose, composition-partition and absolute-count checks pass. Four abstract designs r=13,25,37,49 pass heavy-pair uniqueness, row replication and line counts. The diagnostic is finite sanity evidence; the assertions above are proved for the stated parameter ranges.

Classical background: R. Baer, *Polarities in finite projective planes*, Bull. AMS 52 (1946), 77–93 (absolute-line uniqueness, parity, trace/regular cases); Brouwer–Haemers, *Spectra of Graphs*, Prop. 4.9.1/4.10.1 (depending on version), https://aeb.win.tue.nl/2WF02/spectra.pdf. Room, *Polarities and ovals in the Hughes plane* (1970), https://www.cambridge.org/core/journals/journal-of-the-australian-mathematical-society/article/polarities-and-ovals-in-the-hughes-plane/3AF00954AA4641A5A7892B586536CED4, exhibits oval-containing nonorthogonal polarities with (r³-r)/2 additional absolute points, consistent with Theorem 1. Novelty of the elementary refinements is not certified; they are useful conditional extensions and exact reductions of the pinned graph-stability frontier. Independent review and unconditional small-excess irregular exclusion remain open.
