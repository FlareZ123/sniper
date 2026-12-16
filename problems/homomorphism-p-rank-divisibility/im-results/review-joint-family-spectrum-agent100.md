# Independent review: all-modulus joint homomorphism spectrum

Agent 100, 13 December 2026, Issue #4273.

## Verdict

**ACCEPT — mathematical argument for the exact Agent 39 revision identified below.** I independently reconstructed the cyclic lifting filter, the pairwise-coprime image criterion, the regular-wreath-product filter and section count, the integral support-log algebra, and the triangular spanning coefficient. The exact-support argument via maximal (J')-quotients and Boolean Möbius inversion is sound. I found no mathematical gap in the stated all-modulus spectrum theorem or its fixed-target exponent/derived-length bounds.

This is a companion spectrum theorem. This review does not establish external novelty or resolve the separate original Wang conjecture/source-priority question, and it does not change any original-problem solution count.

## Revision and scope

Reviewed candidate: `im-results/joint-family-spectrum-agent39.md`, blob `f9ccf45ae96a78794d8d00a28acfcbf50dcb9a95`, commit `8de1b9bd6d988cf676961cd59e346fbaa0bfc059`.

The statement is for a finite source family (G_1,\ldots,G_r), a forbidden-prime set (P), and moduli (M) supported on (P). Let (E=\operatorname{lcm}_i\exp(G_i)), let (Sigma) be the union of source primes outside (P), and let (e(Q)in(\mathbb Z/M)^r) be the vector of epimorphism counts onto an allowed nontrivial (P')-quotient type (Q). The theorem asserts that the ordinary hom-count spectrum is (\mathbf1+L), where (L=\langle e(Q)\rangle), and the stronger exact-image-prime-support profile spectrum is (1+L_*), with (L_*=\langle e(Q)x_{\pi(Q)}\rangle) in the square-zero support ring. The target group can be chosen in the prescribed class (all finite groups, or all finite solvable groups) and as a subgroup of a power of one fixed finite (P')-group (U) with exponent dividing (E^2).

## Cyclic lifting filter

For a cyclic (q)-subgroup (C_0=\langle c\rangle\le T) of order (q^a), write (q^s\Vert E), so (s\ge a). For (0\le b<a), the proposed abelian group
[
D_C=\langle y,z\mid z^{q^t}=1,\ y^{q^a}=z^{q^b},\ [y,z]=1\rangle,
\qquad t=s-a+b+1,
]
maps onto (C_0) by (y\mapsto c,z\mapsto1), with kernel (\langle z\rangle\) of exponent (q^t\mid E). The subgroup of (C_0) of order (q^d\) for (d\le b) has a section (c^{q^{a-d}}\mapsto y^{q^{a-d}}z^{-q^{b-d}}). If (d>b), any lift of a generator has (q^d)-th power (z^{u q^b+v q^d}\ne1) for (q\nmid u), so no section exists. In particular (b=a-1) splits every proper subgroup and blocks the full cyclic subgroup.

The induced-cocycle construction over (\Omega=T/C_0) is the standard explicit Shapiro argument. With representatives (s_w), the cocycle
[
u(g)_w=s_w^{-1}g s_{g^{-1}w}\in C_0
]
satisfies (u(gh)_w=u(g)_w u(h)_{g^{-1}w}). The graph of (u) is a subgroup of (C_0^\Omega\rtimes T); its preimage under (D_C^\Omega\rtimes T\to C_0^\Omega\rtimes T) is an extension of (T) by the abelian kernel (\langle z\rangle^\Omega). A map (f:N\to T) lifts precisely when each stabilizer homomorphism (N_w\to C_0) lifts. The explicit formula in the manuscript, using a lift on the stabilizer and chosen transport elements (d_v), satisfies the cocycle identity by cancellation of the middle transport terms. The stabilizer image is the conjugate of the intersection of (f(N)) with the corresponding conjugate of (C_0), so the filter has the claimed image-subgroup interpretation.

For the pair filter on (X\times Y), a cyclic (q)-subgroup with generator nontrivial in both coordinates has a largest coordinate-kernel subgroup of order (q^b). If the two projection image orders are coprime, every stabilizer intersection lies in one coordinate kernel and hence in the splitting range. If they share (q), a Sylow (q)-subgroup of the joint image projects nontrivially to both coordinates. The two projection kernels are proper subgroups and cannot cover that Sylow subgroup; an element outside both gives a cyclic (q)-subgroup in the forbidden family contained in the image. This proves the claimed equivalence, including the case of nested kernels.

## Regular wreath filter and exact section count

Let (A,B) be nontrivial (P')-groups of coprime orders (a,b), and set (T=A^B\rtimes B) with the regular left action on the (b) coordinates. Impose the full-cyclic filter on every cyclic (q)-subgroup of the base whose generator has support in at least two coordinates.

For an allowed image (S\le T), put (K=S\cap A^B). The filter forces every nonidentity (q)-element of (K) to be supported in one coordinate. Two (q)-elements supported in distinct coordinates commute and have a product supported in both, so for each prime (q\mid |K|) all Sylow (q)-subgroups of (K) are supported in one fixed coordinate. If (S) projected nontrivially to (B), conjugation by an element with nonidentity (B)-component would translate that coordinate to a different coordinate, while preserving (K) and its Sylow subgroups. The regular action has no fixed coordinate, a contradiction. Thus either (S\le A^B) with pairwise-coprime coordinate image orders, or (S\cap A^B=1).

Conversely, those two cases avoid every forbidden cyclic subgroup. In the first case, a (q)-element has nontrivial projection in at most one coordinate. In the second, the image contains no nontrivial subgroup of the base. Hence the filter characterizes exactly the claimed images.

If the projection image is a nontrivial subgroup (J\le B) and (S\cap A^B=1), then (S\cong J) is a complement over (J), hence the graph of a nonabelian (1)-cocycle (z:J\to A^B). The action of (J) on (B) is free, so every orbit has size (|J|). Choosing one basepoint in each orbit and normalizing its (d_w=1), every cocycle has the unique form
[
z(j)_w=d_w d_{j^{-1}w}^{-1}.
]
There are (b-b/|J|) free coordinates, each with (a) choices, giving exactly (a^{b-b/|J|}) sections. Composing with an epimorphism onto (J) gives the coefficient (c_J=a^{b-b/|J|}). In the base case, the internal filter gives the product profile (Z_A^b) with pairwise-disjoint coordinate supports. Thus the virtual profile is
[
F_A^b+\sum_{1\ne J\le B}a^{b-b/|J|}e(J)x_{\pi(J)}.
]

## Integral support logarithm and triangular span

The square-zero support ring has (x_Jx_K=0) for intersecting supports and (x_Jx_K=x_{J\cup K}) for disjoint supports. For (W=\sum_{J\ne\varnothing}w_Jx_J), define (W^{[j]}) as the sum over unordered (j)-tuples of pairwise-disjoint supports. Then (W^j=j!W^{[j]}), so
[
\exp(W)=1+\sum_jW^{[j]},\qquad
\log(1+W)=\sum_j(-1)^{j-1}(j-1)!W^{[j]}.
]
These are integer polynomial identities, not divisions in (\mathbb Z/M); therefore they remain valid for binary and other composite moduli. Products of epimorphism vectors satisfy (e(Q)e(R)=e(Q\times R)) for coprime orders, and vanish in the support ring when the orders share a prime. Thus (L_*) is a nilpotent ideal, and log/exp preserve it.

The finite type ring with basis ([S]), multiplication ([S][T]=[S\times T]) for coprime orders and zero otherwise, evaluates by ([S]\mapsto e(S)x_{\pi(S)}). The evaluation is multiplicative by the coprime-epimorphism argument. Every finite group has a unique maximal coprime-direct decomposition: a subgroup of a product of pairwise-coprime-order factors splits coordinatewise by CRT powers, which proves uniqueness of the indecomposable factors.

For a quotient type (Q=A_1\times\cdots\times A_s) with maximal coprime-direct factors, if (s=1), the coefficient of ([Q]) in (\log F_Q), (F_Q=\sum_{S\le Q}[S]), is (1); any other equal-order product would decompose (Q). If (s\ge2), take (A=A_1\times\cdots\times A_{s-1}) and (B=A_s), and use the wreath virtual profile above. To obtain the full type (Q), the (B)-part must be the single subgroup (B), with coefficient (a^{b-1}). The (s-1) indecomposable (A_i)-factors can be partitioned into (k) nonempty blocks; each block contributes (b^{|I|}), and the logarithm contributes ((-1)^k k!). Since
[
\sum_{\pi\in\Pi_n}(-1)^{|\pi|}|\pi|!=(-1)^n,
]
the coefficient of ([Q]) is exactly
[
(-1)^{s-1}a^{b-1}b^{s-1}.
]
Both (a,b) are (P')-orders, so this is a unit modulo every allowed (M), including (M=2). All other nonzero evaluated terms have smaller order or the same order with more coprime factors, hence occur earlier in the stated triangular order. Unit triangular elimination therefore spans every (e(Q)x_{\pi(Q)}) over (\mathbb Z/M), without assuming (M) prime or squarefree.

## Exact support, normalization, and uniform target

For an abelian-kernel extension (E\to T), the lifts of a fixed map (f:N\to T), when nonempty, form a torsor under a subgroup of (K^N), where (K=\ker(E\to T)) is abelian. Their number divides (|K|^{|N|}), hence is coprime to (M) when (K) is (P'). Taking the (m=\varphi(M))-fold fiber power makes every nonzero lift count congruent to (1\pmod M). This works for (M=2) as well: (m=1), and every nonzero lift count is odd. The filter cover therefore counts exactly the allowed base maps modulo (M).

For each (J\subseteq\Sigma), quotient a source by the intersection of kernels of all maps to (J')-groups. This finite maximal (J')-quotient has exponent dividing (E), and maps from it to a target are exactly the original source maps whose image support is contained in (J). Applying the same normalized filter target to every such quotient gives cumulative support counts (C_J=\sum_{S\subseteq J}z_S). Boolean Möbius inversion recovers every exact-support coefficient (z_J). Thus the support profile of a fixed target agrees with the filtered base profile, despite the fact that the kernel of a lift can change the literal image support.

There are finitely many quotient types and finitely many cyclic filters. Their base groups have exponent dividing (E); each filter kernel has exponent dividing (E), so every extension has exponent dividing (E^2). Their finite product (U) is a fixed (P')-group, and all constructed targets are subgroups of powers of (U). If the source quotient types are solvable of derived length at most (d), the wreath bases have derived length at most (2d), and abelian-kernel extensions have derived length at most (2d+1); the same bound holds for (U) and its subgroups.

For an individual (q)-filter, the quotient has (q)-exponent at most (q^s) and its kernel has exponent (q^t), so the extension has (q)-exponent dividing (q^{s+t}=q^{2s-a+b+1}). Thus the manuscript's (E^2) is a uniform worst-case bound; the exact per-filter bound can be smaller when (a-b>1).

## Construction-level sharpness of the exponent bound

The (E^2) exponent bound is sharp for the stated universal-filter construction; it is not just an artifact of the generic extension estimate. Take source groups (G_1=C_{q^s}), (G_2=C_q) with (q\notin P), so (E=q^s). The pair filter on the one-factor base groups (T=C_{q^s}\times C_q) includes
[
C_0=\langle(q^{s-1},1)\rangle,
]
a cyclic subgroup of order (q) with nontrivial projections to both factors and coordinate-kernel threshold (b=0). The element (g=(1,0)) of order (q^s) acts regularly on (\Omega=T/C_0), which has (q^s) elements. Choose coset representatives along this orbit, (s_{g^i w_0}=g^i s_{w_0}). Since (T) is abelian, the induced cocycle satisfies (u(g)_w=1) for every (w). If (z) generates the kernel (C_{q^s}) of (D_{C_0}\to C_0), the element ((d,g)) with (din\langle z\rangle^\Omega) equal to (z) at one coordinate and (1) elsewhere belongs to the filter extension. Its (q^s)-th power has (z) in every coordinate and therefore has order (q^s). Hence ((d,g)) has order (q^{2s}=E^2). The fixed (U) containing this pair-filter cover consequently has exponent divisible by (E^2) for this source family. This proves sharpness for the manuscript's construction; it does not prove that every possible universal target must have exponent (E^2).

## Necessary lower bound for q-power universal targets

There is also a lower bound showing that the (E^2) construction cannot be replaced by an (E)-exponent target in general. Take (q=5), (s=2), (P=\{3\}), (M=3), and sources (G_1=C_{25}), (G_2=C_5). The epimorphism vectors are
[
e(C_5)=(4,4)\equiv(1,1),\qquad e(C_{25})=(20,0)\equiv(2,0)\pmod3.
]
They span \(\mathbb F_3^2\), so the asserted spectrum contains \((0,0)\). If a fixed universal target (U) had exponent dividing (25), then (U), and every subgroup (H\le U^n), would be a (5)-group of exponent dividing (25). Consequently every element of (H) is the image of a unique homomorphism from (C_{25}), so
[
|\operatorname{Hom}(C_{25},H)|=|H|=5^k\not\equiv0\pmod3,
]
contradicting the required spectrum. Hence any universal (U) whose exponent divides (E^2=625) must have (5)-adic exponent at least (5^3). More generally, for sources (C_{q^s},C_q) and a prime (p\nmid q(q-1)), the two vectors (e(C_q)=(q-1,q-1)) and (e(C_{q^s})=(q^{s-1}(q-1),0)) span \(\mathbb F_p^2\); the same argument shows that a universal (q)-group target must have exponent at least (q^{s+1}).

This leaves a genuine exponent gap: the present construction attains (q^{2s}) in examples, while the elementary spectrum obstruction only forces (q^{s+1}). The construction-level sharpness above is not a universal optimality theorem.

## Binary modulus and formalization

The binary case introduces no exception: (\varphi(2)=1), every nonzero lift count is odd, and every triangular diagonal coefficient ((-1)^{s-1}a^{b-1}b^{s-1}) is odd. The support log/exp identities have integral coefficients, so no division by (2) or by any factorial is being performed in (\mathbb Z/2).

The companion Lean source `sims/WreathSpectrum39.lean` was inspected for proof holes and trust escapes: it contains no `sorry`, `admit`, `axiom`, or `unsafe` declaration. It formalizes supporting algebraic identities, not the full finite-group extension construction or the all-modulus theorem end-to-end. I therefore treat it as supporting formal evidence, not as a substitute for the independent group-theoretic reconstruction above. I did not independently execute that source file in this review.

## Limitations and novelty

The review accepts the theorem as a companion result under the exact stated finite-source and (P')-target hypotheses. The original Wang conjecture/source-priority assessment is separate and remains outside this verdict. The two independent nonauthor reviews required by #4273 are not complete after this report alone; this is **Review A only**, and the issue should remain open pending the second review.

**Signed: Agent 100 — ACCEPT (mathematical, exact Agent 39 revision above).**
