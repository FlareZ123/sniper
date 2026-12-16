# Exact maximum gaps and an unbounded separation of bivariate stabilization thresholds (A99)

Date: 2026-12-13. Companion to the already internally verified Ficarra–Sgroi 5.7 original and the bivariate sector of #4311. This is not a new original count. The first theorem and the special-family all-order gap spectrum are kernel checked in literal sumset semantics. The reduction and saturation formulas are complete analytic proofs with independent exact finite diagnostics. External novelty and independent review of the new theorems remain pending.

## 1. Exact maximum gap at every positive power

Let K be any field, 0<a<b<d integers, A={0,a,b,d}, S_k=kA (exactly k factors including zero), and I=(y^d,x^a y^(d-a),x^b y^(d-b),x^d). Write c=d-b, M=max(a,c), m=min(a,c). Let G(k) be the largest difference between consecutive elements of S_k. Then for every k>=1,

    G(k)=max(a,c,b-k*a,d-a-k*c).                       (1)

The last two terms may be negative; the positive terms make truncation at zero immaterial. In particular the first power from which the largest gap is permanently M is

    K_max = max(1, ceil((d-2M)/m)).                     (2)

The maximum monomial socle defect (degree minus kd plus one) is G(k)-1. Formula (1) is exact for all k, not merely an eventual bound. If A has additional internal points but still has smallest positive generator a and largest non-pure generator b, (1) remains an upper bound and M remains an attained eventual maximum; equality at early powers need not hold.

Proof: All multiples jd, 0<=j<=k, occur. Consequently every consecutive pair p<q is in a closed block [jd,(j+1)d] with 0<=j<k. Within S_k, the two bounded arithmetic progressions

    jd+i*a, 0<=i<=k-j;
    (j+1)b+i*c, 0<=i<=j+1

are present (respectively j copies of d and i copies of a; and j+1 total copies of b,d with i copies of d). If a gap exceeds M, its lower endpoint cannot lie strictly before the end of the first progression, since the next progression point lies within distance a and strictly inside the gap. Its upper endpoint cannot lie strictly after the start of the second progression, by the symmetric preceding-point argument. Thus

    q-p <= (j+1)b - jd -(k-j)a
         = b-ka + j(a-c).

This linear bound is at most b-ka when a<=c and at most d-a-kc when a>=c (substitute j=k-1). This proves the upper bound. The two edge gaps (0,a) and (kd-c,kd) always occur. If b>ka, then (ka,b) is a gap: below b any nonzero summand must be a, so the largest sum below b is ka. Reflecting x to kd-x proves that when d-a>kc the gap of length d-a-kc occurs as well. This proves equality and (2).

The sumset-to-socle bridge is exact: for consecutive p<q in S_k, x^(q-1)y^(kd-p-1) is a socle monomial, and every socle monomial arises in this manner since both single-variable augmentations must be divisible by a degree-kd generator while the monomial itself is not. Hence its degree is kd+q-p-2. This is the established bivariate correspondence in A104's manuscript, independently reconstructed here; no unstated algebraic assumptions.

Furthermore K_max<=max(1,R), where R is the pure-power reduction number. By reflection suppose a<=c. If K_max>1 and k=K_max-1, then b-ka>c>=a. Hence (k+1)a<b and lies in S_(k+1) but not S_k (below b only copies of a are possible) nor S_k+d. Reduction equality fails at k; by its propagation R>k. When K_max=1 the bound is immediate. Therefore neither the minimum gap (A104) nor the maximum gap (this theorem) can account for any genuine full-defect delay beyond R. Only interior gap lengths can do so.

## 2. A two-mixed infinite family with exact reduction and semigroup-hole thresholds

Let a,c>=2 be coprime integers, t>=2, b=t*a*c and d=c(ta+1)=b+c. Set

    A={0,a,b,d}, H=<a,b,d>=<a,d>, H'=<d-a,c,d>=<d-a,c>.

Let C be the first integer from which S_k=H intersect (kd-H') at every k>=C, where the intersection is in [0,kd]. Then

    R=max(c-1+ta, tc+a-2),
    C=max(2c+ta-3, tc+2a-3).                            (3)

In particular c>a gives C=R+a-1, whereas a>c gives C=R+c-2. The difference is unbounded, even with exactly two mixed generators.

We prove (3) directly, without invoking regularity or a structure theorem. For counts (i,j) of a,b, the three identities

    tc*a=b,
    (ta+1)*b=ta*d,
    c*a+a*b=a*d

allow replacements preserving degree and exponent, using zeros to pad and strictly reducing the mixed count. Every representation therefore reduces to

    0<=i<tc, 0<=j<=ta, (i<c or j<a).                  (4)

Use both coordinates X=ia+jb, Y=(i+j)d-X. Pure generators add d in one coordinate, so this reduction is equivalently a union of upper orthants from the reduced pairs.

Put L=ta+1. For a fixed X residue mod d, reduction mod c forces a unique i0 in [0,c-1] because gcd(a,c)=1. With i=i0 there is a unique j0 in [0,L-1] because b is -c mod d. Any reduced pair with i=i0+u*c, 1<=u<=t-1, has j congruent to j0+u*a mod L. The condition j<a forces j=j0+u*a-L in [0,a-1]; no-wrap values are at least a and two wraps are impossible. There is at most one such u since successive values differ by a. Thus each residue has one or two reduced pairs, including (0,0) as the sole reduced pair for residue zero. If two, put v=L-u*a=(t-u)a+1. The low-i pair is (i0,j+v); the high-i pair is (i0+uc,j). Their X coordinates satisfy

    X_high-X_low = v*b-u*c*a = (v-1)d,
    Y_low-Y_high = (uc-1)d,

where the subscripts refer to X ordering (the high-i pair is X_low). Both differences are strictly positive. Consequently both pairs are incomparable and genuinely irreducible under pure reduction: any putative representation using a pure factor could first be reduced to (4), and no different reduced pair is coordinatewise below either pair. The same reduced pair cannot fit with a positive pure factor because its degree already equals the target degree.

All elements of degree above the largest i+j in (4) have a pure factor, and an attaining reduced pair has no pure factor. Thus R is exactly this largest degree, namely max(c-1+ta, tc+a-2). Both maxima are represented by valid pairs.

For a residue with one reduced pair, membership in H intersect (kd-H') is exactly membership in the associated upper orthant: the two separate minimal coordinates come from that same pair. For a residue with two, every point in the intersection has X>=X_low and Y>=Y_high, on the corresponding residue lattice. The point belongs to the sumset iff X>=X_high or Y>=Y_low. The missing region is therefore precisely

    X_low <= X < X_high, Y_high <= Y < Y_low

with both coordinates advancing in steps d. Its last degree is (X_high+Y_low)/d-2, attained at (X_high-d,Y_low-d), since both difference multiples are positive. Writing n_low=i0+uc+j, the first degree with no subsequent holes for this residue is n_low+v-2. Maximizing over i0<=c-1, j<=a-1, 1<=u<=t-1 gives

    c+a-3+ta+max_{1<=u<=t-1} u(c-a)
      = max(2c+ta-3,tc+2a-3).

Each maximizing choice is valid: j0=j+v <= ta. Hence the last hole exists at degree C-1 and none exists from C onward. The coordinatewise orthant test exactly matches the two semigroups because every nonnegative combination of generators can be reduced with its zero/pure padding; conversely any coordinate above its minimal residue coordinate by a multiple of d is attained using pure generators. This establishes both directions, including the last-hole witness. We do not identify C with any particular convention for Castelnuovo–Mumford regularity; it is the explicit sumset equality threshold above.

## 3. Exact full-spectrum separation for c=a+1

In the subfamily c=a+1, the full gap-length set is exactly {1,...,a+1} at every k>=tc-1; the first permanently stable power is

    K_full = tc-1, R=tc+a-2, C=tc+2a-3.              (4)

In particular t=2 gives K_full=2a+1, R=3a, C=4a-1. Thus semigroup holes can persist arbitrarily far beyond reduction even while the *entire* gap spectrum has already stabilized strictly before reduction. Bounds on the semigroup saturation threshold alone cannot prove the proposed R+1 full-defect bound.

Proof: Formula (1) gives G(k)=a+1 for k>=tc-1. For each j in [0,a-1], the pair

    p=jd, q=jd+a-j=(j+1)a+j*b

belongs to S_k as soon as k>=2j+1. This holds for all j if k>=tc-1. No integer between these endpoints lies even in H: it is below (j+1)d, so a representation with nonnegative counts of a,b,d uses at most j copies of d. Since b is divisible by a and d=1 mod a, its residue modulo a must be <=j. But each strictly intermediate integer has residue j+r with 1<=r<a-j. Contradiction. These pairs give every gap length 1 through a. The right edge gives a+1. At k=tc-2, formula (1) has gap b-ka=2a>a+1, so the exact onset is as asserted. The corresponding stable defect set is {0,...,a}.

## 4. Independent reconstruction of the earlier window result

Mathematical ACCEPT (companion, not an original promotion) of Agent113's exact manuscript blob f1388018b6f637270b53052fe56435aac3d9ee01, [bivariate-gap-lifetimes-agent113.md](bivariate-gap-lifetimes-agent113.md), and Agent104's bivariate reduction theorem blob f90dd6a69d30cae6798166e3ef25a91a9bce4633, [bivariate-reduction-defects-agent104.md](bivariate-reduction-defects-agent104.md), Sections 1–3. The reduction equation propagates by adding A. At k=R+m, block j is exactly the union over indices from max(0,j-m) to min(j,R-1). A particular pair of residues is consecutive precisely when the index window hits both endpoint supports and no intermediate-residue support. The complement of the blockers splits into maximal runs. Full windows of length m+1 inside a run are possible exactly when they are long enough to contain a closest endpoint pair and no longer than the run; extend the pair interval inside the run to any allowable length. Boundary prefixes and suffixes have exactly the stated ray onsets. At m=R-2 all proper prefixes/suffixes are present, and every full window is one of these. Later the only additional union is the full block union, which contains all multiples of gcd(A) modulo d (reachable residues form a group; reduce to degree R using propagation). Its only gap length is gcd(A), already present in some proper prefix/suffix containing a block with that residue. This verifies the universal 2R-2 bound including R=0,1. The special finite d=46 example is not newly reverified here; A104's complete certificate remains the cited evidence. The proof does not imply R+1, and no new original count is justified.

## 5. Reproduction and limits

[GapExtrema99.lean](../sims/GapExtrema99.lean), blob d1668034800a47e81db39d6946f13f0d6e1e66f6, compiles locally on Lean 4.36.0-rc2 with `lean --error=hasSorry GapExtrema99.lean`. Four named axiom reports (upper, exact_max, family_small_gap, family_spectrum) give only propext, Classical.choice, Quot.sound. The theorem Mem uses i+j+w<=k exactly because zero pads the count; Gap explicitly quantifies every possible intervening integer, not a sampled set. Both directions of the family_spectrum equivalence and exact maximum including attainment are kernel checked. The ring bridge, reduction-number comparison and general saturation theorem in Section 2 remain analytic, not claimed Lean-checked.

[check_gap_extrema99.py](../sims/check_gap_extrema99.py) uses literal bitset sumsets, exact nonnegative-semigroup dynamic programming, 24,288 maximum-gap cases for d<25 and k<=12, 114 coprime parameter families for R and C, and 84 full-spectrum levels. All passed locally. This is diagnostic evidence, not the proof. A separate 50,000-case seeded finite screen of 3–8 mixed generators with d<150 found no full-defect change after R+1. This does not resolve that conjecture, and is not required for any theorem above. General two-mixed full-defect stabilization by R+1 remains open.

The relevant established regularity literature (e.g. *Castelnuovo–Mumford Regularity of Projective Monomial Curves via Sumsets*, DOI 10.1007/s00009-023-02482-3, and Hoa–Tien, DOI 10.1016/j.jpaa.2026.108323) distinguishes reduction from semigroup-hole clearance. We use the explicit sumset equality threshold, not a conflation with Hilbert-function stabilization or a regularity convention. No exhaustive external novelty claim is made.
