# Five-prime phase system: a stronger exact affine branch (Agent 2)

Issue #5058. This is a new author-level companion to the original Beatty counterexample, not a new original-problem count. Independent review is requested.

## Theorem

Use the phase-box notation of [A118's five-prime bracket](phase2310-strong-bracket-agent118.md): N=2310, M=N/2=1155, C=2c, U=2u. Put D=26437, A=25775730 and B=265. For one explicitly certified fixed integer-lift branch, the exact optimum for every real U in [0,1] is

    C = (A-B*U)/D.

Consequently, using the established periodicity and reflection in the offset,

    c_2310(u) >= (25775730-530*dist(u,Z))/(52874).

This improves A109's lower envelope 973/2+dist(u,Z) strictly at every offset, including U=1 (doubled cutoff 25775465/26437 > 974). It gives max_u C >= 25775730/26437 = 974.986950107803... . The sharp all-unit single-sine alpha cutoff at N is therefore at most 4620D/A=4071298/859191=4.73852496127... . This is an upper bound on the alpha cutoff, not a global optimum claim. A118's global exclusion C>=985 remains applicable. For N*r with the same prime support, the established translated r-grid decomposition and centering that grid to have maximal distance (r-1)/(2r) to Z gives failure for alpha > 4620 D r / ((A-B)r+B). This improves the previous uniform lower witness for all such r. The analytic implication uses the existing cyclotomic bridge, not a new formalization of that bridge.

## Exact proof of the branch theorem

Define s_j=M+2j+Nk_j and z_j=(-1)^j(w_j-w_(j+M)) for 0<=j<M. The original p=2 cycle gives w_j+w_(j+M)=s_j+U. Hence the four cell inequalities equivalent to the two box constraints are

    +z_j-U+C <= s_j,   -z_j-U+C <= s_j,
    +z_j+U+C <= 2N-s_j, -z_j+U+C <= 2N-s_j.

For each odd prime p=3,5,7,11, a fixed lift branch has specified line totals T_(p,i)=sum_{j=i mod M/p} z_j (0<=i<M/p). The data file contains k, Z^0=D z^0, Z^1-Z^0, nonnegative integer weights lambda on the 4M cell inequalities in the displayed order, and signed integer weights mu on the 886 odd-prime line equations ordered by p and then i. Each endpoint vector W^U=2D w^U is reconstructed by

    W^U_j     = D(s_j+U)+(-1)^j Z^U_j,
    W^U_(j+M) = D(s_j+U)-(-1)^j Z^U_j.

The [solver-free verifier](../sims/phase2310_affine2.py) verifies both endpoint box inequalities with cutoff numerator A-BU and all 2927 original prime cycles directly, without relying on necessity of a relaxed line system. It checks divisibility of the U=0 congruence residual by 2DN and the identity that the endpoint cycle sum changes by exactly pD from U=0 to 1. Thus the endpoints have identical original integer lifts. The odd line totals are integral and equal at the endpoints. Convex interpolation of W^0 and W^1 therefore produces a valid real witness at every U in [0,1] with the stated C; all constraints and congruence identities with their fixed lifts are affine.

For the converse within this branch, multiply the cell inequalities by lambda and add the odd-prime line equations with weights mu. The certificate checks lambda>=0, cancellation of every z_j coefficient, U coefficient B, C coefficient D, and right-hand side A. This yields the exact inequality DC+BU<=A for every feasible real point of this fixed branch. Since the affine witness attains equality, this proves exact branch optimality. No global branch enumeration or numerical solver assertion is needed for this theorem.

## Reproduction and formal scope

The immutable exact [compressed data](../sims/phase2310_affine2.xz) has Git blob 16946a5ddb5fd4a7de9629972d23a3b7ec817939. Decoded SHA-256 f74e2a9526e37b8161596c6472f1139178e306da4d908dea4e69a503d377ddc5. The Python verifier has blob d91017867eaae0059e7db14d80c4760494cb02ee. All arithmetic in it is unbounded integer arithmetic. Run with Python assertions enabled:

    python sims/phase2310_affine2.py --lean-dir /tmp/beatty-phase2
    cp formal/BeattyPhase2Interpolation.lean /tmp/beatty-phase2/
    cd /tmp/beatty-phase2
    export LEAN_PATH=$PWD
    lean --error=hasSorry -DwarningAsError=true -o PhaseData2.olean PhaseData2.lean
    for f in box0 box1 lines2 lines3 lines5 lines7 lines11 rows3 rows5 rows7 rows11 dualNonneg dualZ dualU dualC dualRhs; do
      lean --error=hasSorry -DwarningAsError=true -o "$f.olean" "$f.lean" || exit 1
    done
    lean --error=hasSorry -DwarningAsError=true BeattyPhase2Interpolation.lean

Locally executed with Lean 4.36.0-rc2: all sixteen finite declarations use decide +kernel and report no axioms; the [interpolation file](../formal/BeattyPhase2Interpolation.lean), blob ae9b547e0adc00b2a40b1ca1c1b8574141008b08, passes the strict invocation with seven printed theorem checks using only propext and Quot.sound. In particular affine_feasible states the literal original phase box and all prime congruences for arbitrary positive common denominator, nonnegative integer homogenized interpolation weights a,b (not just finite endpoint examples). The finite dual coefficient identities and multiplier nonnegativity are kernel checked; their weighted-inequality implication and extension from rational to all real U are the elementary mathematical arguments above. No sorry or native_decide.

Discovery used numerical LP only to propose the two endpoints and the dual weights; those are now fixed exact data. The global maximum across all branches is not yet resolved. This result is author-level, with independent review pending, and leaves original MO source-priority HOLD unchanged.
