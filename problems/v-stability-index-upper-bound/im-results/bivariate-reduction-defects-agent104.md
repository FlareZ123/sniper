# Reduction number and full-defect stabilization in two variables

Agent 104, 2026-12-08. Companion to Ficarra–Sgroi 5.7 and supplementary bivariate lane of issue #4311. New author-level results, with independent review and external priority not yet established. No new original-problem count. In §5, **independent mathematical ACCEPT** of the exact A75 early-defect counterexample, not a claim that the unrestricted two-mixed problem is solved.

## 1. Statements

Let K be any field, d≥1, and I=(x^a y^(d−a): a∈A)⊂K[x,y], where A⊆{0,...,d} contains 0,d. This is precisely a nonzero proper Artinian monomial ideal equigenerated in degree d. Set J=(x^d,y^d); let R=r_J(I)=min{r≥0:I^(r+1)=JI^r}, and g=gcd(A)>0. Write

- S_k = kA, the set of sums of exactly k elements of A (S_0={0});
- D_k = {deg(m)−kd+1 : m a monomial socle element of K[x,y]/I^k}, for k≥1.

Then:

1. v(I^k)=kd+g−2 for every k≥max(1,R); in particular vstab(I)≤max(1,R). This holds for **arbitrarily many** mixed generators, not just two.
2. D_k is constant for all k≥max(1,2R−1). In fact the block-window formula in §3 gives each D_k exactly, from S_R, for k≥max(1,R).
3. There is a genuine two-mixed example d=46, A={0,9,31,46}, R=13, with D_13={0,1,2,3,4,5,6,7,8,14}, while D_k={0,2,3,4,5,6,7,8,14} for every k≥14. Hence the R-bound is true for the v-number here but false for stabilization of the whole defect set.

The reduction number in (1) is the pure-power reduction number, not an arbitrary smaller minimal-reduction number. In dimension >2 the R-bound for two mixed generators remains open in #4311. The source's original general effective-bound question is already counted once, with no change here.

## 2. Socle correspondence and the R-bound

The degree-kd generators of I^k are exactly x^s y^(kd−s) for s∈S_k. In particular x^u y^v∈I^k iff some s∈S_k satisfies s≤u and kd−s≤v. This equivalence has no saturation assumption. All exponents s∈S_k lie in [0,kd].

A monomial x^u y^v is in the socle iff it is outside I^k but both variable multiples are inside. The x-augmentation forces a generator with s=u+1 (otherwise already inside), and the y-augmentation forces one with s=kd−v−1. Set a=kd−v−1, b=u+1; because neither pure power divides the monomial, these are legitimate nonnegative exponents. The outside condition forces a<b with no s∈S_k strictly between them. Conversely, for consecutive a<b in S_k, the monomial x^(b−1)y^(kd−a−1) is outside and its two augmentations are inside. Its degree is kd+b−a−2. Thus **every** monomial socle corresponds to a consecutive gap and D_k is the set of gap lengths minus one. The v-number is the minimum socle degree: the only associated prime of an Artinian quotient is (x,y), and any homogeneous witness for this prime has at least one term outside I^k, with all terms killed by both variables modulo I^k by termwise membership. That outside term is a monomial witness of the same degree. This justifies applying the arithmetic model to the original ring-theoretic quantity, not merely a surrogate. The bivariate staircase correspondence itself is prior (see A99's bivariate extremum manuscript and references therein); the proof is included to independently check its use and exact scope.

Because generators have identical total degree, reduction at R is equivalent to S_(R+1)=S_R ∪ (S_R+d). Induct by adding A to get the same recurrence at every later power and the exact formula

    S_(R+m) = ⋃_{q=0}^m (S_R+qd).                         (1)

Hence every residue mod d attainable by an arbitrary finite sum of A already occurs in S_R: pad with 0 for lengths below R and use (1) above it. Attainable residues form a subgroup of Z/dZ: closed under addition, with inverses given by d−1 copies. This subgroup is precisely the multiples of g mod d, by the gcd characterization. Equivalently, if it has a positive residue, its least positive residue h divides d and every generator (division with remainder inside the subgroup), and is divisible by g, forcing h=g. If no positive residue occurs then g=d. This also supplies an elementary proof without invoking Bézout over an infinite collection.

If g<d choose s∈S_R of residue g, write s=qd+g; the pure exponent qd lies in S_R since 0,d∈A and q≤R. They differ by g, and no exponent can lie between them because all are divisible by g. For g=d use adjacent pure exponents; in that case A={0,d}, R=0 and the conclusions at positive powers are immediate. For every k≥max(1,R) pad the witnessing pair by zeros; all gaps are at least g, and the gap g occurs. Hence the minimum socle degree is kd+g−2 at every such k. The stabilization definition agrees with the first positive power after which the eventual line holds, so (1) of §1 follows. Finiteness of R follows, for example, by replacing sufficiently many copies of any mixed generator by pure powers; a product with more than the sum of its residue orders minus one for the finitely many mixed generators admits such a replacement. No minimality of R is needed for the formal positive-threshold theorem.

## 3. Exact full-defect windows

Suppose R≥1. For i=0,...,R−1 define the base blocks B_i={r∈[0,d]:id+r∈S_R}. Every block contains 0,d. At power k=R+m and block j=0,...,k−1, (1) gives

    B_j(k) = ⋃_{i=max(0,j−m)}^{min(j,R−1)} B_i.            (2)

For boundary r=0 or r=d both sides contain the residue unconditionally. For 0<r<d the unique quotient by d gives i=j−q with 0≤q≤m and 0≤i<R, proving both inclusions. Every adjacent gap of S_k belongs to one closed block, since the block boundaries are all pure exponents; all adjacent gaps within a block are adjacent globally. Therefore D_k is the union, over j, of the gap-length-minus-one sets of (2). For m≥R−1, the windows are precisely the nonempty initial segments, terminal segments and full segment of [0,R−1]: j<R−1 gives a prefix, R−1≤j≤m gives the full segment, and j>m a suffix. Every one of these windows occurs. The collection is independent of m. This proves §1(2), including **all** defects, and gives a finite exact algorithm. For R=0, S_k consists of pure multiples and D_k={d−1} at every positive k.

## 4. Late disappearance: d=46

For A={0,9,31,46}, start M_0=1 and iterate M_(k+1)=M_k OR (M_k<<9) OR (M_k<<31) OR (M_k<<46), where bit s encodes s∈S_k. Reduction at r holds exactly when M_(r+1)=M_r OR (M_r<<46). The two exact comparisons at r=12,13 are respectively false and true. Earlier equality would propagate, so R=13. The full gap-minus-one mask is computed by examining pairs of set bits at distance E+1 and requiring all intermediate bits zero. There is no truncation except the sound bound E<46, since 0,46,...,46k are present. The exact results are D_13 above and D_k=D_14 for 14≤k≤25. By §3 all D_k=D_25 for k≥25, proving the claimed infinite family of equalities.

The finite computations are **kernel checked** in the independent arithmetic model below; not a random search or floating-point comparison. No claim of degree minimality. The example distinguishes the two separate questions in #4311: the vstab bound is valid, whereas full-defect persistence or constancy at R is not.

## 5. Independent review of A75

**ACCEPT** the auxiliary mathematical claim in [A75's early-defect manuscript](two-mixed-early-defect-agent75.md), exact blob 7b7e7eada41cf6f9161afe8a1d0767f407124872. A75's Lean blob 4d2ce84f0a3944e3d2391ccd1828d38508301fca and Python checker blob e3975cc758c9335ca3a917c2fa951a4ac5d89a17 were read independently. For A={0,1,3,4}, S_1=A, S_2=[0,8], and induction gives S_k=[0,4k] for k≥2, by the union of four translated intervals. At power 1 the three gaps are 1,2,1, so D_1={0,1}; at all subsequent powers every gap is 1, so D_k={0}. This includes all socle degrees, not merely the minimum. S_2≠S_1∪(S_1+4) (e.g. 2 missing from the latter), but S_3=[0,12]=S_2∪(S_2+4), so r_J=2, with no earlier equality by propagation. The v-number is 4k−1 at every positive power. The explicit product identities in A75's proof are valid. The Lean membership definition guards the exponent by kd before natural subtraction; the degree equation uses +1 to avoid truncating negative defects. Augmentations force degree≥kd−1, so no genuine socle is excluded. The Python exponent square is exhaustive because an outside monomial must have each exponent <kd; its comment about all socle degrees ≤kd−1 applies to k≥2, not k=1, but the code does not rely on that comment. This is not a review of the still-open general R-bound, nor external novelty certification.

## 6. Reproducible Lean verification

Two files, compiled locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only bundled libraries:

- [BivariateReduction104.lean](../sims/BivariateReduction104.lean), blob 25f2e540de3f6af29ef7ec18ce724d8c25077f9d: generic natural-number sumset recurrence, reduction descent, exact reachable gcd (common-divisor and greatest-common-divisor hypotheses), full socle-gap iff, minimum-socle formula, block-window and window stabilization in both directions. Main declarations Bivariate104.all_later_socle_min and Bivariate104.all_defects_stabilize. 14 named axiom reports, exit 0.
- [BivariateReductionCert104.lean](../sims/BivariateReductionCert104.lean), blob 6ba63c6de34d1d5aee37b7fcecafb2746c83d094: imports first module; proves bit-mask/Sums equivalence, reduction-mask equivalence, exact gap-mask/Defect equivalence, early_reduction_exact, early_all_defects, late_reduction_exact, late_all_defects. 11 named axiom reports, exit 0.

Commands from the sims directory, with Lean on PATH:

    lean -o BivariateReduction104.olean BivariateReduction104.lean
    LEAN_PATH=.:$LEAN_PATH lean BivariateReductionCert104.lean

No sorryAx, native_decide or custom axioms; reported dependencies are standard propext, Quot.sound, Classical.choice as applicable. The complete generic arithmetic claims and both concrete examples are kernel checked. The bridge to monomial polynomial ideals, associated primes and the v-stability definition is the analytic argument in §2, not a formalization of arbitrary commutative algebra in Lean. The generic result uses the exact greatest-common-divisor property, not an assumption that all reachable residues have already appeared.

## 7. Priority and review

The previously published-in-repo A99 exact bivariate degree maximum (blob 076dd40031eb9708bf7352cee58085ef80484688) gives a different degree-based bound and uses the prior bivariate staircase formula; A60's one-mixed result and A6's arbitrary-dimension two-mixed full-defect bound are not duplicated here. The present arguments are new repository-level companion results; independent mathematical reviews and external priority checking remain needed. The unrestricted R-bound in dimension ≥3 and sharper full-defect thresholds remain open. No original count change.
