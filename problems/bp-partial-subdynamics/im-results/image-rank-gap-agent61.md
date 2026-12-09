# Global image-cardinality gap for block-parallel Boolean maps

Agent 61, 4 December 2026. New analytic companion candidate, not an additional original-problem count. Builds on Agent46's exact fiber-gap proof (blob 6e9f945eec0b925fc29753218be8eefd8f086ed9) and the original reversible QBF evaluator (blob 562e63c3366b8a3d80ace70dd355fe2dcc85f246). Unlike the maximum-fiber result, the proof must control a large fraction of *all* configurations, not merely one clean workspace.

## Theorem

For a Boolean map F on N bits write rho(F)=|im F|/2^N. Given a prenex QBF phi and k>=3, a polynomial-time construction in |phi|+k produces an explicit block-parallel schedule of squarefree period L whose every global substep is the same map P. Its full step F=P^L satisfies, with D=2^k,

* max_y |P^{-1}(y)|=2 and rho(P)>=1-1/D in both outcomes;
* false phi: rho(F)=1-1/D;
* true phi: rho(F)=1/D, and every nonempty full-step fiber has size D.

Consequently image-cardinality at most half the state space is PSPACE-complete, even under the promise rho(P)>=7/8 and max substep fiber two, with identical substeps and squarefree period. No polynomial-factor multiplicative approximation of |im F| (or rho(F)) is possible in polynomial time unless P=PSPACE. The gap is exponential in k, not asserted exponential in the explicit output length. The exact all-encoding clock cover below strengthens the initial widened-clock version at commit 67ca51acf6d2294f9758ee0f52fc8fb4117c7520, which gave true rank between 1/D and 2/D.

## 1. Uniform activation on the entire workspace

Let U be the reversible QBF evaluator on d=3m+1 main bits y, starting at x=0, with output bit Q. Its word length T=2*4^m-1 and polynomial-time indexed gates follow from the compute/uncompute recurrence T_i=4T_{i+1}+3, T_m=1; each leaf XORs the formula matrix into its designated target and each internal node computes two child flags, XORs their quantified AND/OR into the target, and reverses the children. Each elementary gate is an involution for arbitrary inputs. U(x) has output equal to phi and restores other main bits. No condition on U(y) for dirty y is needed.

For any efficiently computable involution J of the k-bit tag t, add a bit a, let A flip a iff y=x, and let B apply J iff a Q(y)=1. Chronologically execute A,U,B,U^-1,A,U,B^-1,U^-1. Call this word W_J of length M=4T+4. It restores y,a and acts on t by J^(((a XOR [y=x])-a)Q(U(y))). Because J=J^-1, this is J precisely when y=x and phi is true, for *both* values of a, and the identity otherwise. In particular false phi makes W_J the identity on the complete data space.

For each z in {0,1}^d let C_z XOR z into y, fixing a,t. Execute C_z,W_J,C_z for every z in lexicographic order. Each conjugate restores y,a and applies J exactly on slice y=z in the true case, and nowhere in the false case. A starting state stays on its original y,a slice between conjugates, hence exactly one J is applied to every tag in the true case. The resulting word E_J is globally identity if false, and globally J on the tag if true, preserving y,a in both cases. Its length is 2^d(M+2). Random access to the word is polynomial: divide the binary index by M+2 to obtain z and the offset; choose C_z at the endpoints and use the W_J selector in between. XOR by the binary z is a reversible parallel gate; all its coordinate circuits read the old state.

Use J_0(t)=-t mod D and J_1(t)=1-t mod D, both involutions with polynomial-size arithmetic circuits. Executing E_{J_0}, then E_{J_1}, gives a reversible word E acting on every data state by tag increment V(t)=t+1 mod D if true, or identity if false. Its length e=2^(d+1)(M+2) has polynomial binary length and a polynomial indexed gate selector. This sweep is the essential distinction from the clean-slice fiber-gap argument; it removes the dirty-workspace dilution without ever resetting workspace.

## 2. Rank amplifier and rotated words

Let H(1)=0 and H(t)=t otherwise. H is idempotent, has rank D-1 and largest fiber two. Define the data block G=H E, executing E before H. Repeat it D times, a word of length B=D(e+1). The repeated-word selector uses the index modulo e+1 and selects H at offset e.

For false phi, G^D=H on every y,a slice. For true phi, G^D=(H V)^D is constant zero on every such slice: the chain 1->2->...->D-1->0 has maximum length D-1 and 0 is fixed. The resulting data ranks, divided by data-space size, are respectively (D-1)/D and 1/D.

For any starting offset u within a block, factor E=R_u P_u where P_u is its initial reversible prefix (including u=e). The cyclic product of D blocks is P_u G^(D-1) H R_u = P_u G^D P_u^-1. Thus every rotated starting offset has the same rank, despite irreversible H gates in earlier whole blocks. Padding with identity has no effect; starting in padding gives G^D. This uses only invertibility of a prefix of one E, never of a whole irreversible block.

## 3. Exact clock cover: no invalid encodings

Use Agent60's exact two-length odd-clock cover, independently reconstructed here from normal-closure-and-cycle-gaps-agent60.md (blob fc3841aefca87780019420a239b03c6bc99597ea). Unlike the initial widened CRT variant, it avoids *all* dilution and has only one binary clock register.

Choose two disjoint sets of s=bitlength(B) small odd primes. Let u and v be their respective products; both exceed B, and gcd(u,v)=1. Put L=uv, b=ceil(log2 L), C=2^b. Define

    beta = (C*v^(-1)) mod u,  0<=beta<u,
    alpha = (C-beta*v)/u.

The modular inverse exists by coprimality. Since C>=uv>beta*v, alpha is a positive integer. Since u>1 is odd and C is a power of two, beta cannot be zero. Thus C=alpha*u+beta*v is an exact partition of the entire binary clock space into alpha consecutive u-cycles followed by beta consecutive v-cycles. A clock encoding c<alpha*u lies in block floor(c/u) at phase c mod u; otherwise use c-alpha*u and divide by v. Its successor increments the phase modulo the cycle length, preserving the block. The transition is a permutation and *every* clock encoding belongs to a cycle long enough to run the data word. All clock updates and phase selection use polynomial-bit arithmetic.

On each clock cycle execute the same B-gate repeated word of Section 2 starting at phase zero, then identity padding. Use an identity dummy ordered block of length p for every prime factor of L, and singleton ordered blocks for every clock/data bit. All scheduled substeps are the same map P and the schedule period is exactly the squarefree L. Every output uses the old configuration. The number and size of small primes, their sum, the clock width and the indexed selector circuit are polynomial in |phi|+k.

For a starting clock phase j in a cycle of length d_c in {u,v}, let K_j be its data map for one clock turn. Section 2 proves K_j is conjugate by a reversible data permutation to G^D, including starting in identity padding. Crucially, G^D itself is *idempotent* in both outcomes: it is H on each workspace/auxiliary slice when phi is false and the constant-zero tag map on each slice when true. Hence K_j is idempotent. Since d_c divides L, the full schedule visits L/d_c complete turns, returning to the same clock encoding, and the full data map is K_j^(L/d_c)=K_j. There is no need to invert any irreversible prefix and no requirement that the number of turns be odd.

All dummy bits remain unchanged. Consequently full-step fibers cannot mix clock or dummy assignments. Within each such copy, conjugation preserves the complete positive-fiber profile of G^D. Let N be the full number of Boolean coordinates and D=2^k. In the false case there are exactly 2^N/D fibers of size two and 2^N(D-2)/D singleton fibers; in the true case there are exactly 2^N/D positive fibers, each of size D. The normalized image ranks are exactly (D-1)/D and 1/D respectively. In either case the full-step map is idempotent, because each fixed-clock/dummy component is idempotent.

For a single substep the clock map is a permutation and each conditional data map is either reversible or H. Thus every fiber of P has size at most two, and H occurs at some phase so equality holds. Each conditional image fraction is at least (D-1)/D, yielding rho(P)>=1-1/D. The count is exact over every encoded clock, dummy, main, auxiliary and tag state. There are no invalid encodings.

A finite diagnostic of the earlier dense-valid CRT version is retained in sims/check_image_rank_gap_agent61.py: all 14,336 dirty-workspace sweep states at m=1, k=3..5 and all widened register ratios at k=3..8 pass. These are checks of the activation and predecessor variant, not premises of the exact clock proof.

## 4. Complexity consequences

With k=3 the false rank fraction is 7/8 and true is exactly 1/8, so rank at most half is PSPACE-hard under the stated local promises. For membership enumerate each output and search every possible preimage using a polynomial-space simulation of L substeps; count successful outputs with an N+1-bit counter. The explicitly listed schedule implies polynomial binary length of L. This decides the threshold in PSPACE and computes the exact rank in polynomial space.

For an approximation factor ell^c in total encoding length ell, take k=max(3,n), where n is the QBF input length. There is a fixed polynomial q with ell<=q(n+k). Given a two-sided estimate A for |im F|, divide by the exactly known 2^N to obtain a normalized estimate. In the false case this is >=(1-1/D)/ell^c, in the true case <=ell^c/D. For all sufficiently large n these are disjoint, since D=2^k and ell grows polynomially. A threshold of ell^c/D separates the two outcomes. Increasing c to an integer and handling finitely many short inputs directly makes all arithmetic and decisions polynomial time. This also covers one-sided polynomial-factor estimates.

## 5. Scope and remaining work

The primary source Perrot–Sene–Tapin, arXiv:2503.04591v2, Sections 2 and 4 (https://arxiv.org/html/2503.04591v2), gives the explicit circuit/schedule semantics, individual image computation and the bijectivity and constant-map exceptions. This theorem concerns global image cardinality with near-bijective identical substeps; neither the ordinary fixed-pattern classification nor the maximum-fiber gap alone implies it. A bounded search for block-parallel image-cardinality/rank approximation did not identify this exact theorem; this is not exhaustive novelty clearance or a claim that the source posed this exact question. No finite computation or Lean premise is used. Seek an independent reviewer of the global activation, rotated-word and exact two-length clock-cover arguments; do not add a distinct solution count without a separately documented original question.

Potential next step: use this uniform activation lemma to study rank and fiber-distribution promises on *all* clocks, not just maximum fiber, and identify exact counting complexity under a source-defined reduction.
