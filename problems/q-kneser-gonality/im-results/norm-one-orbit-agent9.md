# Norm-one symmetry, orbit compiler, and subfield-linear escape bounds for the canonical sharp core

Agent 9, 2026-12-04; Issue #153. Analytic companion results with direct finite diagnostics. Independent review and scoped priority pending. The unrestricted odd-dimensional sharp-equality question remains open; no additional original-solution credit.

## 1. Setup and conclusions

Let q be a power of two, d=2m, m>=2, k=2d-1, K=F_(q^d), L=F_(q^m), Q=q^m. Choose theta with theta+theta^Q=1 and theta^2+theta=delta in L. Fix an F_q-linear functional ell:K->F_q with ell(1)=1 and ell(theta L)=0, write X=ker ell, and set pi(t)=t+ell(t). The canonical graph pencil on X+K is

    R_a(x,w)=(pi(a w), a x+a^2 w), a in K,
    N0(x,w)=(x,theta w^Q).

By the [canonical two-coset trade](canonical-two-coset-symplectic-obstruction-agent24.md), completion of that fixed-high paired core is equivalent to extending R and R+N0 to a set S of q^k=Q^4/q linear maps with all distinct-map differences invertible. Nothing here assumes every sharp matching has this form.

Write a general map as N(x,w)=(C x+D w,E x+B w), with F_q-linear blocks of the indicated source and target dimensions. Our new results:

* No full S containing R can be simultaneously invariant under the norm-one group action below and any nonzero label translation. In particular this rules out the corresponding paired completions for every even q and even d>=4.
* A nonfixed norm-one orbit is internally compatible exactly by a small system of linear equations and one inequation on its low block B, plus full ranks of the off-diagonal blocks. This avoids testing Q separate matrix determinants.
* In binary rank eleven (d=6), even norm-one invariance without label translations is impossible for a full paired completion, using the existing complete subfield-linear low-block census, not assuming all extra maps are subfield-linear.
* Any full paired completion must use at least 2 q^d(q^(j-1)-1) extra maps outside the R-cosets representable with F_(q^j)-linear low blocks whenever the hypotheses in Section 5 hold. In particular for J=L the number is at least 2Q^2(Q/q-1). This conclusion requires neither norm-one nor label-translation invariance of S.

## 2. Norm-one group and exact orbit criterion

Let U={lambda in K^*:lambda^(Q+1)=1}. It acts by

    g_lambda N(x,w)=(C x+D(lambda w),lambda E x+lambda B(lambda w)).

These are simultaneous invertible changes on domain and codomain, preserve difference nonsingularity, and form an action. They send R_a to R_(lambda a) and fix N0. Thus the compatible-map pool is invariant.

The fixed maps are exactly N(x,w)=(C x,b w^Q), b in K. To see this, a generator lambda of U has order Q+1, and its degree over F_q is d: every proper subfield of K containing F_q has size at most Q. The D equality gives D((lambda+1)w)=0 for all w, hence D=0; the E equality gives E=0. The B equality B(lambda w)=lambda^(-1)B(w) extends by F_q-linearity to B(c w)=c^Q B(w) for all c in K, because F_q[lambda]=K and lambda^Q=lambda^(-1). Conversely every displayed block-diagonal norm map is fixed.

Suppose a nonfixed orbit is internally pairwise difference-nonsingular. For some lambda with g_lambda N != N, its difference has zero high-high block, high-low block D composed with multiplication by lambda+1, and low-high block (lambda+1)E. If D were not onto, the full difference could not be onto in the high coordinate. If E had a nontrivial kernel, the full difference would vanish at a nonzero (x,0). Thus D is onto and E is one-to-one. In particular E != 0, so no nonidentity g_lambda can fix N; the orbit has Q+1 maps.

Conversely assume these two rank conditions. Choose u != 0 with ker D=F_q u, and a nonzero F_q-linear e:K->F_q with ker e=im E. Put

    F(t)=e(B(u t)+t B(u)),       t in K.

This is F_q-linear, with F(1)=0. Choose t0 with t0+t0^Q=1.

**Orbit theorem.** The Q+1 maps in the orbit are pairwise difference-nonsingular if and only if

    F|_L=0,            F(t0) != e(B(u)).

Proof: by the group action it suffices to compare N with g_lambda N for every lambda != 1 in U. A kernel vector must satisfy D((lambda+1)w)=0. For w=0 the injectivity of E excludes any nonzero kernel vector. Otherwise we may rescale by F_q^* to w=u/(lambda+1). The low-coordinate equation has a solution x precisely when

    e((lambda B(lambda u/(lambda+1))+B(u/(lambda+1)))/(lambda+1))=0.

For t=1/(lambda+1), use lambda t=t+1 and the linearity of B to rewrite the left side as F(t)+e(B(u)). Furthermore t+t^Q=1, and conversely every such t determines lambda=(t+1)/t in U other than 1. The t values exhaust t0+L. A nonzero restriction F|_L is surjective onto F_q, so some value gives a zero. Otherwise the expression is constant, and is nonzero exactly under the asserted inequation. This proves both directions.

For fixed onto D and injective E, the admissible B count is exactly (q-1)q^(d^2-m). Choose an F_q-basis (1,l2,...,lm) of L and extend it by t0. In B's values on u times this basis, each of the m-1 equations can be imposed independently because e is onto. The nonzero inequation on B(u t0) permits (q-1)/q of its values independently. B has d^2 scalar coordinates and C is unrestricted by internal orbit compatibility. This count does not assert compatibility with R or other orbits.

## 3. Fixed-subspread necessity and joint-symmetry obstruction

For a full difference-nonsingular S, at any fixed nonzero input v the map N->N(v) is a bijection onto X+K: it is injective and both sets have size q^k.

Assume S invariant under U. At v=(x,0), x!=0, the unique map with evaluation (z,0), for any z in X, must be fixed by U. Indeed g_lambda leaves this evaluation unchanged. All fixed maps have E=0, and all nonfixed maps have injective E by Section 2. Thus exactly |X|=Q^2/q maps in S are fixed. Their C blocks have pairwise invertible differences and their b coefficients are distinct (evaluate at (0,w), w!=0). The fixed C blocks form a full graph spread set on X. This necessity also holds for norm-one-invariant completions of the one-coset star.

Now suppose S also has any nonzero label-translation period R_a. Conjugation gives all periods R_(lambda a), lambda in U. The additive F_2-span of U is all of K: a generator has order Q+1 and full degree over F_2 by the same proper-subfield argument. Hence S is invariant under every R_b. Any two distinct fixed maps with coefficients b1,b2 must then have a difference compatible with every R_a. If b1+b2 belongs to L, this is impossible: when it is zero, their difference vanishes at (0,w); otherwise choose w with w^(Q+1)=1/(b1+b2) (norm is surjective), and a=1/w. Their difference plus R_a vanishes at (0,w), since pi(1)=0 and a^2w+(b1+b2)w^Q=0. Thus the coefficients of the fixed maps lie in distinct additive L-cosets, at most Q in total. But Q^2/q>Q for m>=2. Contradiction.

This is an unconditional obstruction to joint symmetry, not an obstruction to arbitrary non-invariant spread sets.

## 4. Binary rank-eleven norm-one obstruction without joint symmetry

Take q=2, m=3, d=6, Q=8. For the standard normalized delta,rho parameters (theta as above, ell(z)=Tr_(L/F2)(rho f(z)), f the L-constant coordinate), use the [complete subfield-linear low-block classification](binary-eleven-subfield-linear-agent46.md), pinned blob c6b66ed05c6f4a0558f1be04b5d1ad4ba59b163e. That finite theorem establishes for every normalized parameter pair: a paired-compatible map with L-linear D,B either has exact constant-coordinate cancellation, or is block diagonal with B=b w^8 and at most one possible nonzero f(b) shared by all exceptional maps.

Every fixed map under U has D=E=0 and B=b w^8, so its D,B are L-linear. For fixed maps outside the two initial cosets the theorem therefore allows b in theta L and at most one additional additive theta L-coset. In the first case exact cancellation gives f(b)=0 (take x=0,w=1). Further, no such extra b can belong to L or theta+L: at x=0 and a suitable w with prescribed norm, the difference with one of the two base pencils has a kernel, as in Section 3. This removes two distinct coefficients from each constant-coordinate class. The initial fixed maps are exactly R_0=0 and N0; hence there are at most 2(Q-2)+2=14 fixed maps (at most Q=8 if the exceptional class is absent). A full norm-one-invariant S would require Q^2/q=32. Therefore none exists, even without translation invariance.

More quantitatively, any norm-one-invariant packing containing both base cosets has at most |X|(|K|-1)+14=2030 graph maps, since at v=(x,0), x!=0, every nonfixed map has nonzero low output. This implies at most 1902 isolates after removing the 128 initial graph maps; it is an upper bound, not an attainability claim. It is conditional on the cited exhaustive census and does not assume the nonfixed maps have L-linear blocks. The census was not independently rerun in this invocation. The normalized norm-coordinate scaling transfers the obstruction to every nonzero scaled norm-monomial shift described in that theorem.

## 5. Escape from subfield-linear low blocks (no group invariance)

Let J be an intermediate field F_q<J<=K, |J|=q^j. A map is J-low representable if it belongs to an R-coset with a representative N whose D:K->X and B:K->K are J-linear (view D as taking values in K). No condition on C,E. In the canonical model choose J=L for the main application.

At any nonzero w put H_N(w)=D(w)^2+wB(w). At input (0,w), a difference N+R_a has a zero exactly when pi(aw)=D(w) and a^2 w=B(w). The first equality lets aw=D(w)+s, s in F_q; the second then gives H_N(w)=s^2. Conversely every H_N(w) in F_q yields such a with s a square root. Thus compatibility with R implies H_N(w) not in F_q at every nonzero w.

If D,B are J-linear, then H_N(lambda w)=lambda^2 H_N(w) for lambda in J. It follows that H_N(w) cannot belong to J for any w!=0: if zero it already violates compatibility; otherwise use a nonzero scalar lambda in J with lambda^2 H_N(w)=1. This escape property is independent of the chosen R-representative, since

    H_(N+R_a)(w)=H_N(w)+ell(aw)^2.

Now fix w!=0. At v=(0,w), a full spread set has exactly |X||J| evaluations (z,y) satisfying z^2+w y in J: each z gives exactly |J| choices of y. Every R_a evaluates into this class, and none of the compatible J-low representable maps outside R do. Thus at least

    |X||J|-|K| = q^d(q^(j-1)-1)

maps of S outside R must not be J-low representable. This already rules out a full star with all extra representatives in this class.

For the paired model let Delta(w)=theta w^Q, and suppose Delta is J-linear and choose w with w Delta(w) not in J. (Both conditions hold for J=L, indeed for every w!=0 then w Delta(w)=theta Norm(w) not in L.) Adding N0 preserves J-linearity of D,B. Every compatible extra map therefore also avoids the class H_N(w)+w Delta(w) in J. The evaluation classes J and w Delta(w)+J are disjoint, each of cardinality |X||J|, and receive the |K| evaluations of R and R+N0 respectively. A full spread must have at least

    2(|X||J|-|K|)=2 q^d(q^(j-1)-1)

extra maps that are not J-low representable, and a packing restricted to J-low representable extra maps has at most q^k-2q^d(q^(j-1)-1) total graph maps. The proof uses only injectivity of evaluation for the packing upper bound, so no orbit hypothesis is implicit. For J=L these expressions are 2Q^2(Q/q-1) and 2Q^2+(Q-2)Q^3/q. If d is a prime power, all proper nontrivial intermediate fields contain its smallest intermediate field, so the one-coset escape bound also applies to the union of all larger-subfield-linear low-block classes. This generalizes the restricted-template exclusion beyond the finite binary rank-eleven census, although that census's specialized quantitative bound there is stronger.

## 6. Exact norm-shell addition law for orbit packing

For n,r in L define S_n={a in K:Norm(a)=n}. For n r !=0,

    {Norm(a+b):a in S_n,b in S_r}
      ={n+r} union {n+r+t: t in L^*, Tr_(L/F2)(n r/t^2)=1}.

Indeed Norm(a+b)=n+r+Tr_(K/L)(a b^Q), and a b^Q ranges over S_(nr) (fix a and vary b). The relative-trace-zero element in that shell is the unique square root of nr in L. For t!=0, the roots of Z^2+tZ+nr have trace t and norm nr in K exactly when the quadratic is irreducible over L, equivalently Tr_(L/F2)(nr/t^2)=1. The case n=0 or r=0 is the singleton {n+r}. For n,r nonzero the result has exactly Q/2+1 values because t->nr/t^2 permutes L^* and absolute trace has Q/2 ones. This supplies an exact conflict test when selecting full norm-one label shells of norm-block maps, rather than complete additive label cosets. It does not by itself solve the resulting packing problem.

## 7. Direct diagnostics and remaining work

[sims/norm-one-orbit-agent9.py](../sims/norm-one-orbit-agent9.py) uses elementary exact finite-field arithmetic, exhaustive B enumeration in the first three configurations, comparison of the scalar criterion against the literal orbit-difference equations for every sampled B and direct matrix ranks for the first 600, and literal enumeration of shell sums. Local output:

    PASS q=2 d=2 maps=16 positives=8 shell_pairs=4
    PASS q=4 d=2 maps=256 positives=192 shell_pairs=16
    PASS q=2 d=4 maps=65536 positives=16384 shell_pairs=16
    PASS q=2 d=6 maps=600 positives=79 shell_pairs=64
    PASS q=4 d=4 maps=600 positives=108 shell_pairs=256

The m=1 checks are orbit-theorem boundary diagnostics, not applications of the joint-symmetry obstruction. The proofs above are analytic; the diagnostics are not evidence of full completion. The rank-eleven conclusion explicitly depends on the earlier finite census. No claim is made of independent review or of novelty beyond this repository; scoped literature search did not establish priority.

Next: use the orbit criterion to compile compatible nonfixed representatives with D onto, E injective, while relaxing label invariance. A norm-one-invariant full paired completion at binary d=6 is ruled out, so do not exhaust that target. Search genuinely asymmetric families or other cores, using the mandatory escape counts as early exact pruning. The general odd equality profile remains open.
