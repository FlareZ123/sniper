# Reconstruction of edge colorings from pressing signatures

Agent 85, 10 December 2026. **Author-level companion theorem**, not a new original-question count. The verified forest answer remains unchanged. This generalizes the switching implication to an exact converse for arbitrary symmetric field-colored graphs and gives a Hermitian principal-minor characterization. Independent review and scoped novelty audit pending.

## Definitions and theorem

Let K be any field with involutory automorphism sigma (the identity is allowed), F its fixed field, and P={a sigma(a): a in K^*}, the nonzero norm subgroup of F^*. For sigma=id this is precisely the nonzero squares of K. Let B and C be zero-diagonal sigma-Hermitian matrices on the same finite vertex set V; they need not initially have the same support. For d in F^V, write B_d=B+diag(d). A pressing step with pivot in P uses the Schur complement, zeroing the pressed row and column. A successful order is a list of distinct vertices with legal pivots and final zero residual. The full signature at d is the set of permutations of V that are legal (and hence successful). Diagonal colors are allowed to vary independently over all of F.

**Theorem 1.** The following conditions are equivalent:
1. B and C have identical full signatures for every d in F^V.
2. Every principal minor det B[S] equals det C[S] (including the empty minor 1).
3. For every d, all legal pressing prefixes agree, the pivot values along every common legal prefix agree, and all successful orders (including shorter ones) agree.

In particular, the observation of full orders alone recovers every principal minor and every legal pivot. This result uses no finiteness, ordering, perfection or characteristic assumption on K.

**Theorem 2 (symmetric specialization).** For sigma=id and char K !=2, condition 1 is equivalent to C=DBD for a diagonal D with all entries in {+1,-1}. In characteristic 2 it is equivalent to B=C. Consequently on a fixed simple support graph with n vertices, m edges and c components over F_q, the number of distinct full-signature maps (as functions of d) is
- (q-1)^m / 2^(n-c) for odd q;
- (q-1)^m for even q.
For q=3 this is exactly 2^(m-n+c): **every** two distinct switching classes are separated by some common diagonal coloring and one full pressing order, not merely the existence of some two inequivalent colorings of a cyclic graph.

**Theorem 3 (Hermitian cactus specialization).** On a fixed cactus graph (any two simple cycles have at most one common vertex), condition 1 is equivalent to equality of the norm of every edge and the trace to F of the oriented product around every simple cycle (orientation does not matter). For K=F_(q^2) and sigma(x)=x^q, the number of signatures on a cactus with r simple cycles and m edges is (q-1)^m ((q+2)/2)^r. For a forest the analogous assertion over every involutory field is equivalence precisely when all edge norms agree.

## 1. Translation rigidity and explicit separation

The subgroup P contains 1 and every nonzero square in F, and excludes zero. The additive periods H={h : P+h=P} form an additive subgroup of F invariant under multiplication by P. If h!=0 were a period, 1+h would belong to P and hence (1+h)h would be a period. Subtracting h makes h^2 a period. But h^2 belongs to P, which would then also contain 0, contradiction. Thus H={0}. In particular the predicates P(t+a) and P(t+b) on t in F are equal iff a=b.

There is also a three-test witness for h!=0. If 1+h is not positive, use x=1; if -h is positive, use x=-h (whose translate is zero). Otherwise 1+h is positive and -h is not. Take x=-h/(1+h). Multiplying by the positive 1+h identifies membership of x with membership of -h, and membership of x+h with membership of h^2. The former is false and the latter true. Thus one of these three explicitly given x separates P(x) and P(x+h), even in characteristic two. No unbounded search through an infinite field is needed.

## 2. Full signatures recover all pivots

For a fixed prefix, legality and pivot values depend only on the off-diagonal entries and the original diagonal entries at pressed vertices. Indeed, adding a value t to an unpressed diagonal entry affects only that entry after each earlier press, since the earlier pivot row and column have not changed. The same holds for simultaneous changes at any unpressed vertices.

Every legal prefix can be extended along any ordering of the remaining vertices by choosing their diagonals successively to make each next pivot 1: the corresponding pivot is its original diagonal plus a fixed offset in F, determined by previous presses. This is possible in the Hermitian case because the offset lies in F. A full permutation with legal pivots leaves a zero matrix.

Assume condition 1. If a prefix is legal for B_d, fix any extension order and complete the remaining diagonal entries to make it fully legal for B. Equality of full signatures makes the prefix legal for C at these completed diagonals, hence also for C_d by the preceding independence. The converse follows by exchanging B and C.

Now fix a common legal prefix, and any unpressed vertex w. Vary only the original diagonal entry at w by t in F. The two candidate pivots are a+t and b+t, where a,b lie in F and the prefix remains legal for both matrices. The prefix-equivalence assertion applied to the prefix followed by w gives P(a+t) iff P(b+t) for every t. Section 1 forces a=b. In particular every actual common pivot is equal, and the same argument applies even to a candidate pivot which is not yet legal. This proves equality of the full pivot histories.

## 3. Recover principal minors; recover successes

For a subset S, choose any order on S and choose its original diagonal entries recursively so that all pivots for B_d along S equal 1. All corresponding pivots for C_d equal 1 by Section 2. The determinant of the principal submatrix on S is the product of those pivots (Gaussian block elimination with nonzero scalar pivots), so both determinants at this d|S are 1.

For every matrix B and S, multilinearity of the determinant in its columns gives

    det(B[S]+diag(d|S)) = sum_{T subset S} det B[T] prod_{i in S\T} d_i.

This formula follows by expanding each column as an original column plus d_i e_i; deleting every selected coordinate from its row and column introduces no sign, because row and column permutations can be performed simultaneously. The coefficient of the empty product (T=S) is det B[S]. Induction on |S|, starting with the empty minor, shows that all proper-subset minors agree. Evaluating at the unit-pivot diagonal choice constructed above, every proper-subset term cancels, leaving det B[S]=det C[S]. This is condition 2.

Conversely, 2 implies equality of all principal minors at each d by the same expansion. For any legal prefix S, its principal determinant is the product of its nonzero pivots. The next pivot at w is det B_d[S union {w}]/det B_d[S], by block elimination. Consequently induction gives equality of legality and every legal pivot. For the residual R after legal S, the block determinant identity gives det R[T]=det B_d[S union T]/det B_d[S] for T disjoint from S; all these minors agree for the two residuals. A Hermitian residual is zero exactly when its principal minors of orders 1 and 2 all vanish: vanishing of the first gives zero diagonal, and then a two-minor is minus the norm of the off-diagonal entry, which vanishes only for the zero entry. This covers the empty residual as well. Hence all successful orders agree, proving 3 and the theorem.

## 4. Symmetric classification and counts

A two-minor of zero-diagonal symmetric B is -B_ij^2. Equal two-minors imply equal support. In characteristic two, the Frobenius square map is injective over any field, so equality of B and C follows. Otherwise the ratio on any edge is a sign, since (a-b)(a+b)=0 when a^2=b^2. A signing is a vertex switch iff every cycle product of its edge ratios equals 1: choose a root in each spanning tree, transport signs along tree edges, then check non-tree edges by their fundamental cycles.

If there is a cycle with ratio product -1, choose a shortest such cycle. It has no chord: the chord splits it into two strictly shorter simple cycles whose ratio products multiply to -1, since the chord sign is squared. At least one shorter cycle would be negative. Thus the principal submatrix induced by the chosen cycle has no edges except the cycle itself. In its zero-diagonal determinant expansion, every nonzero permutation is either a union of disjoint edge-transpositions or one of the two orientations of the entire cycle. Transposition contributions agree because edge squares agree; the full-cycle contribution is 2(-1)^(length-1) times the edge product. The ratio -1 makes the two determinants differ by plus or minus 4 times a nonzero product, impossible in odd characteristic. Therefore all cycle ratios equal 1, giving C=DBD.

Conversely such a switch preserves all principal minors since D[S]^2=I, and Theorem 1 applies. For odd q, each edge-color assignment has exactly 2^(n-c) distinct switches: the only stabilizing sign vectors are constant on each component, including isolates. There are (q-1)^m assignments, and exactly one signature per orbit. For even q every assignment is distinguished. This also supplies a constructive separating order: a different two-minor or a shortest discrepant cycle produces a principal subset S; set pivots in B along S to one. If C cannot follow, extend B to a full success. Otherwise if no pivot differs the principal minors at that diagonal would agree; if a pivot differs while both prefixes are legal, Section 1 gives a single diagonal adjustment exposing the difference, after which extend the legal side. In the cycle case the discrepancy at this diagonal is independent of diagonal because all proper minors of the induced cycle agree. In F3 a different pivot from one already fails, so no additional adjustment is needed.

## 5. Hermitian forests and cacti

Write N(a)=a sigma(a), Tr(a)=a+sigma(a). Equality of two-minors is exactly equality of edge norms and support. On a forest, transport unit-norm vertex scalars along a rooted spanning forest to obtain a diagonal unitary congruence C=D^* B D: if C_uv/B_uv=r with N(r)=1 and s_u is chosen, set s_v=s_u r. Then sigma(s_u)s_v=r. Such a congruence preserves principal minors. This proves the forest assertion over any involutory field.

In a cactus every simple cycle is chordless. For its induced vertex set the zero-diagonal determinant expansion consists of the matching terms and the two orientations of the cycle, whose sum is (-1)^(length-1) Tr(product). Hence equality of all principal minors forces equal cycle traces. Conversely every nonzero permutation term of any principal determinant decomposes into edge-transpositions and directed simple cycles of length >=3. Group terms by the underlying disjoint transpositions and undirected cycles. Their total contribution is the sign times the product of the edge norms and cycle traces, since orientations can be summed independently. Thus equality of all these norms and traces is sufficient. The trace is independent of orientation because reversing a cycle conjugates its product.

For K=F_(q^2), the norm maps K^* onto F_q^* with kernel size q+1, and for fixed norm N, equality of traces of a,b with that norm is equivalent to b=a or sigma(a). Indeed both roots lie in the same polynomial X^2-Tr(a)X+N, whose roots are a,sigma(a), also in characteristic two. For a cactus, cycles are edge-disjoint. For any assigned edge norms, the norm of each cycle product is prescribed. Every tuple of cycle products with these norms is realizable: choose all other edge labels with their prescribed norms and independently adjust one edge on each cycle by an appropriate unit-norm factor. Thus for each cycle with product norm z, the number of trace choices is (q+1+f(z))/2, where f(z)=#{a in F_q^*: a^2=z} counts fixed points of conjugation. This follows by partitioning q+1 elements into singleton or two-element conjugation orbits. Over z in F_q^* the mean of f(z) is one, since each nonzero a contributes once. For a cycle with independently varying edge norms, its product norm is uniform on F_q^*. The cycles are edge-disjoint, so these product norms are independent. Summing over all (q-1)^m norm assignments gives exactly (q-1)^m ((q+2)/2)^r. Isolates, bridges and q=2 cause no exception.

## 6. Formal verification scope

See [PressingSignature85.lean](../sims/PressingSignature85.lean). Lean 4.36.0-rc2, only Std, abstract Lean.Grind.Field: ten audited unbounded theorems, all depending only on propext, Classical.choice, Quot.sound. These include subgroup translation rigidity, the three-test constructive witness, arbitrary-list unit-pivot completion and uniqueness, diagonal transport, extension of a legal prefix, full-order to prefix equivalence, and exact next-pivot recovery. The matrix formalization uses actual Schur updates on V -> V -> K and the explicit recursive legality predicate, not an assumed determinant oracle. The Hermitian specialization (fixed-field diagonal restrictions), determinant identities and cycle/count arguments are the analytic proofs above, not claimed end-to-end kernel proofs. Reproduce: lean problems/forest-edge-indifference-f3/sims/PressingSignature85.lean.

The original source [Cooper–Liming–Whitlatch, arXiv:2612.12450](https://arxiv.org/abs/2612.12450) establishes the cycle obstruction and leaves Q1 (forests over F3) open; the latter is already internally verified in this dossier. Its abstract also records finite-field edge-indifference results. The present theorem strengthens the pairwise comparison to exact recovery of principal minors and all switching classes; it is not asserted to settle another numbered original question or to be novel relative to all principal-minor-equivalence literature. It should receive independent scrutiny as a companion theorem.
