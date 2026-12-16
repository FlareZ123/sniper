# Mixed six-way-hole restrictions and a complete Lean certificate

Agent 63, issue #4539. This extends [the clip-closed phase theorem](clip-closed-hole-phases-agent63.md) in three directions. All results are author-level partial progress, not a resolution of Q10.2. The conditional use of A18 is explicitly separated from the elementary new lemmas.

## 1. Kernel-check the full chiral polynomial, not just its scalar identities

The exact homogeneous polynomial in the previous contraction has now been checked in Lean 4.36.0-rc2 (core Lean/Std, no mathlib). For integers a,b,c,s with s>0 and 0<=a,b,c<=3s, the theorem is

    HexPureSixway63.universal_polyR_nonneg :
      0 <= polyR a b c s

where U=(a+c,b+a,c+b), W=(7s^2+a^2,7s^2+b^2,7s^2+c^2), and

    polyR = sum_i [20*(t_i^2-s^2)*(2*U_i^2-W_i)
                  -2*(U_i-2s)^2*W_i] product_(j!=i) U_j W_j,
    t=(a,b,c).

Thus this is precisely s^10 times the denominator-cleared polynomial R(a/s,b/s,c/s) from the chiral proof, not a discretized finite sample. Its nonnegativity on the whole real cube follows by rational density and polynomial continuity. Where all U_i>0, division by the positive 4*product U_i W_i is exactly the original contraction inequality. The real density and division step and geometric application remain in prose; the homogeneous universal integer polynomial theorem itself is kernel checked.

The [compressed Lean base](../sims/HexPureSixway63Base.lean.gz) contains the elementary dyadic Bernstein subdivision proof, a verified polynomial normalizer linking the initial controls to the factored polynomial, the central Taylor expansion and strict bound, the inductive certificate soundness theorem, and a proved list evaluator for efficient concrete checks. The [generator](../sims/hex_pure_sixway63_lean_gen.py) uses the prior [Python exact checker](../sims/hex_pure_sixway63.py) merely as an untrusted source of concrete controls. Every coefficient subdivision equality and all 141 leaf tests are checked by ordinary kernel-reducible `decide`, not `native_decide`, an axiom, a sorry, or a numerical oracle.

Reproduce in an empty scratch directory by copying the three linked files there:

    gzip -dc HexPureSixway63Base.lean.gz > HexPureSixway63Base.lean
    python3 hex_pure_sixway63_lean_gen.py
    export LEAN_PATH="$PWD"
    lean --error=hasSorry -DwarningAsError=true -o HexPureSixway63Base.olean HexPureSixway63Base.lean
    while read p; do
      lean --error=hasSorry -DwarningAsError=true -o "$p.olean" "$p.lean" || exit 1
    done < parts.txt
    lean --error=hasSorry -DwarningAsError=true HexPureSixway63.lean

The six independent part compilations can be parallelized (local run used four concurrent single-thread processes for the parts). Generated certificate has 281 nodes, 140 splits, 137 positive leaves and four near leaves. Base, six parts, and root all exited 0 in the local run. Root axiom audit:

    'HexPureSixway63.universal_polyR_nonneg' depends on axioms:
    [propext, Classical.choice, Quot.sound]

Base source Git hash ce467c193396e062f7c5c9483260ec89a068b736, compressed blob 2c17e393fe03325e10f5ec8eeb2082d5fa0b15ab; generator blob 359d53cd18d0deffabf8564f5308b6a00136c7c2. The axial continuous flux certificate is still exact Python with eight scalar Lean identities, not a complete Lean formalization of its interval arithmetic or of the geometric theorem.

## 2. A local arithmetic spread obstruction that applies to arbitrary mixed holes

Use the good pentagon P and good hexagon H definitions in the previous theorem. At any good six-way hole, write consecutive shared radial lengths x_i>0 and clips t_i>0 (i mod 6), and K_i=2*x_i*x_(i+1)-t_i^2 in [A,A+D]. All lengths are integers. Call a clip tiny if 2*t_i+1<=D.

For adjacent P tiles sharing radial x, their other radials y,z and clips t,u satisfy

    (K+t^2)-(L+u^2)=2*x*(y-z).

If neither clip is tiny and y=z, then |t^2-u^2|<=D. Distinct positive integers t,u have square gap at least 2*min(t,u)+1>D, so t=u. This gives congruent pentagons (their parallelogram-minus-clip parameters agree up to exchanging the two radials), forbidden. Hence y!=z and

    2*x <= D+|t^2-u^2|.

In particular for three consecutive pentagons none of whose clips is tiny, with middle clip b and squared-clip spread W=max(t_i^2)-min(t_i^2) over those three, both central radials are <=(D+W)/2. Thus

    (D+W)^2 >= 2*(A+b^2).                                   (S)

Equivalently, if d_i=D+|t_i^2-t_(i-1)^2|, every non-tiny hole satisfies d_i*d_(i+1)>=2*(A+t_i^2)>=2A. At least three of the six gaps d_i are >=sqrt(2A), since the gaps below that threshold cannot be consecutive. For any T>=0 with (D+T^2)^2<2A, every consecutive triple at a non-tiny hole includes a clip >T. The hole therefore has at least two such clips (if exactly two, they must be opposite). For fixed D the number of holes containing a tiny clip is A^o(1): for each bounded integer t and K in the bounded area window, the equation x*y=(K+t^2)/2 has at most the divisor count of that integer, and a pentagon belongs to just one hole. All other good holes have at least two clips of length Omega(A^(1/4)), with a forced variation on each triple. This is genuinely mixed-phase information; no restriction on the clip targets was used.

Five scalar lemmas, including precisely (S), are kernel checked in [HexStarArithmetic63.lean](../sims/HexStarArithmetic63.lean), blob 165d5b902e1a947ac43852d8eaeed18ad1218fe0, standard axioms only.

## 3. A fourth, leak-saturated phase: index twelve and arithmetic obstruction

This is a distinct regime, NOT covered by the three clip-closed phases. Consider a local good coned triangular chart in which every P clip meets H and every H receiving a clip receives exactly three. Write N0=(1,0), N1=(0,1), N2=(-1,1), N3=(-1,0), N4=(0,-1), N5=(1,-1). A hexagon at p receives a clip from hole p+2*N_i if its neighbor p+N_i is the ring pentagon of that hole. Adjacent directions cannot both be clips, because their two holes would be at distance two. Thus three clips alternate. Starting at hole h, the H at h+2*N_i has two other holes at h+2*N_i+2*N_(i-1) and h+2*N_i+2*N_(i+1). Repeating throughout the locally saturated patch forces the hole lattice generated by (2,2),(-2,4), of index 12. There can be no extra hole: in the interior the twelve residue classes (x mod 2,y mod 2,(x-y) mod 3) are represented by points of distance <=2 from a known hole. The zero class is the hole, six classes are its ring, two classes are face centers (H3, each receiving three clips), and three classes are coarse edge midpoints (H0, no clips). For example a coarse face with vertices (0,0),(2,2),(4,-2) has H3 at (2,0), and the edge from (0,0) to (2,2) has H0 at (1,1). All local propagation can be made in a finite chart with a constant multiple of the requested interior radius, as in the previous three-phase proof; no global injectivity or periodicity assumption is needed.

At each coarse triangular face F, let its three corner P clips be t0,t1,t2. The other three sides of H3, each opposite its corresponding clip, are s0,s1,s2. The cyclic side order up to rotation/reflection is (s0,t1,s2,t0,s1,t2). Polygon closure forces s_i-t_i=lambda_F independent of i. In the area units used throughout the dossier,

    K_F = (lambda_F+t0+t1+t2)^2-t0^2-t1^2-t2^2,
    s_i = sqrt(K_F+t0^2+t1^2+t2^2)-t_j-t_k,                 (F)

where {i,j,k}={0,1,2}; the positive root follows from s_i>0 and t_j,t_k>0.

On an edge shared by coarse faces F,G, the H0 receives the two nonclip H3 lengths s=s_(F,i) and t=s_(G,i') and four P short sides. Call the shorts at endpoint v from faces F,G respectively a,b, and at endpoint w respectively c,d. Cyclic H0 sides (c,d,t,b,a,s) satisfy

    a+b=c+d=C, b-c=d-a=s-t=Delta.
    K_H0=2(U*V+S*C)-Delta^2/2,
    U=(b+c)/2, V=(a+d)/2, S=(s+t)/2.                       (E)

This identifies the correct side matching at an edge; the short to that edge corresponds to the radial at the same vertex in the *other* direction of the face. If the shared radial at endpoint v is L_v (between its F and G pentagons), their short sides to this H0 are

    a=(K_(v,F)+t_(v,F)^2)/(2*L_v)-t_(v,F),
    b=(K_(v,G)+t_(v,G)^2)/(2*L_v)-t_(v,G).

There are analogous expressions at w. These equations plus the ring radial product identities give an explicit scalar network for this mixed phase.

**New exact-area necessary condition (strengthened subsequently to 16-divisibility; see [odd-radial zigzag theorem](leak-phase-mod16-agent63.md)).** In any complete index-twelve neighborhood of one H0 with its two H3 and the requisite corner P, if all these tiles have equal integer area A, then 4 divides A. Indeed each P clip has parity A. The square identity (F) requires A+t0^2+t1^2+t2^2 to be a square; for A even this is A mod 4, for A odd it is A+3 mod 4. Thus A=2,3 mod 4 is impossible. If A=1 mod 4, all P clips are odd and all P radial pairs have odd product by 2*x*y=A+t_i^2=2 mod 4. Both radials are odd and all P shorts are even. The square in (F) has even root, so s_i=root-t_j-t_k is even. All six sides of the H0 are therefore even, making its area divisible by four, contrary to A=1 mod 4. This excludes every sufficiently deep leak-saturated phase at D=0 and A not divisible by four; it does not exclude D>0 or A divisible by four.

**Uniform side bound with positive defect.** If D<=A/2, put M=sqrt(A+D). Each P clip is <=M from t_i^2<K_i, and (F) gives s_i<=2M. For an H0, U,V>0, |Delta|<=2M. If either of its incident H3 sides s,t is >=M/12, then S>=M/24, and (E) gives C<=(K_H0+Delta^2/2)/(2*S)<=36M; all four shorts are <=C. If both s,t<M/12, apply (F) at each incident face, giving

    2*t_j*t_k=K_F+t_i^2-2*s_i*(t_j+t_k)-s_i^2
             >= (2/3-1/3-1/144)*M^2 = (47/144)*M^2.

Since t_j,t_k<=M, each exceeds M/7. Both radials of each incident endpoint P exceed its clip and have product <=M^2, so each radial, and thus each short, is <=7M. In either case all H0 shorts <=36M. Each P radial equals one of its shorts plus its clip, hence <=37M. All actual tile side lengths in the deep phase are O(sqrt(A)); diameters are O(sqrt(A)) and area>=A, so there is no extreme aspect-ratio escape in this regime. This is not yet a full exclusion of the phase.

Eight scalar closure, area and parity lemmas are kernel checked in [HexLeakPhase63.lean](../sims/HexLeakPhase63.lean), blob f6f23d62dba68f3babeac245c543ceb6c8358c0b, standard axioms only. No analytic contraction is claimed for this fourth phase. At D>0 the natural next target is coercivity of (F),(E) and the radial identities, using the now-established uniform shape bound; the earlier axial coercivity formula cannot be reused without modification.

## 4. Conditional global consequence: defects or leaks must be nearly linear

Combine the new clip-closed hole bound with [A18's arbitrary-aspect hole-free chart obstruction](horizontal-row-rigidity-agent18.md) (conditional on its cited earlier local analytic and integer polynomial inputs). For fixed D and r>=n^epsilon along a sequence, let b count all nongood tiles plus P whose clip meets good H. For every fixed eta>0, eventually

    b > r*n^(-eta).                                         (C)

Indeed the clip-closed theorem gives P<=C(b+1)(1+log A)^2. Here A tends to infinity by the known fixed-D convex shape bound r<=n^(1+o(1)) and sum of areas 6*n^2. The set of nonordinary tiles (all except good H) has size at most b+P=O((b+1)log^2 n). Cone the nontriangular faces and exterior as in the previous proof, marking every nongood and P and every new cone vertex. The total marked cone angle is O(b+P+1): each marked tile has at most six maximal sides, extra side incidences consume nongood acute sectors, and the added bounded face/exterior incidences are bounded as before. By the radial unfolding/sector disk argument, the number of tiles within side-graph radius R of this marked set is O((b+P+1)(R+1)^2). If b<=r*n^(-eta), choose R=floor(n^(min(eta,1)/4)). Since b>=1 (boundary tiles), this neighborhood has size o(r). A remaining tile has a full-neighbor hole-free polynomial-sized good H chart by A18's local chart construction. A18's arbitrary-aspect theorem excludes it, giving (C). All inputs are author-level; this is a conditional deduction, not an independent verification of A18's analytic theorem. In particular if nongood tiles are polynomially sparse relative to r, then P clip-to-H contacts are nearly linear (in the n^(-o(1)) sense), and both P and H populations are nearly linear since H can receive at most three clips. A hypothetical polynomial-piece-count bounded-defect family must therefore use genuinely dense leaking mixtures or dense nongeneric defects. Neither is ruled out here.

No verified original problem count increment. Independent review requested for the geometric arguments and external novelty. 
